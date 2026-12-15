-- D2m hardening: validate the semantic role mapping by distinct columns, not by cell count.
begin;
create or replace function private.save_attp_document_table_cell_events(
  p_page_id uuid,
  p_table_id uuid,
  p_submission_id uuid,
  p_page_image_width integer,
  p_page_image_height integer,
  p_cells jsonb
) returns jsonb
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_page public.attp_document_processing_pages%rowtype;
  v_run public.attp_document_processing_runs%rowtype;
  v_item jsonb;
  v_event_id uuid;
  v_cell_id uuid;
  v_previous_event_id uuid;
  v_row_index integer;
  v_column_index integer;
  v_role text;
  v_x integer;
  v_y integer;
  v_width integer;
  v_height integer;
  v_original text;
  v_reviewed text;
  v_confidence numeric;
  v_action text;
  v_reason text;
  v_existing public.attp_document_table_cell_events%rowtype;
  v_latest public.attp_document_table_cell_events%rowtype;
  v_saved_ids uuid[] := array[]::uuid[];
  v_count integer := 0;
  v_existing_count integer := 0;
begin
  if auth.uid() is null then
    raise exception 'Cần đăng nhập để lưu kết quả rà soát ô OCR' using errcode='42501';
  end if;
  if p_page_id is null or p_table_id is null or p_submission_id is null
    or p_page_image_width is null or p_page_image_height is null
    or p_page_image_width not between 1 and 16000
    or p_page_image_height not between 1 and 16000
    or jsonb_typeof(p_cells) is distinct from 'array'
    or jsonb_array_length(p_cells) not between 1 and 200 then
    raise exception 'Thông tin bảng hoặc danh sách ô không hợp lệ (tối đa 200 ô mỗi lần lưu)' using errcode='22023';
  end if;

  select * into v_page
  from public.attp_document_processing_pages
  where id=p_page_id
  for update;
  if not found then raise exception 'Không tìm thấy trang PDF cần rà soát' using errcode='P0002'; end if;

  select * into v_run
  from public.attp_document_processing_runs
  where id=v_page.processing_run_id;
  if not found or v_run.document_id<>v_page.document_id
    or v_run.dossier_id<>v_page.dossier_id then
    raise exception 'Liên kết trang và lượt OCR không hợp lệ' using errcode='22023';
  end if;
  if not private.can_edit_attp_dossier(v_page.dossier_id) then
    raise exception 'Không có quyền sửa dữ liệu OCR của hồ sơ này' using errcode='42501';
  end if;
  if v_run.run_status not in ('COMPLETED','PARTIAL')
    or v_page.extraction_source<>'OCR'
    or v_page.review_status<>'PENDING' then
    raise exception 'Chỉ được rà soát ô của trang OCR đang chờ công chức xác nhận' using errcode='22023';
  end if;

  if (select count(distinct value->>'cell_id') from jsonb_array_elements(p_cells))
      <> jsonb_array_length(p_cells)
    or (select count(distinct (value->>'row_index') || ':' || (value->>'column_index')) from jsonb_array_elements(p_cells))
      <> jsonb_array_length(p_cells)
    or (select count(distinct (value->>'column_index')) filter (where value->>'column_role'='parameter') from jsonb_array_elements(p_cells)) <> 1
    or (select count(distinct (value->>'column_index')) filter (where value->>'column_role'='result') from jsonb_array_elements(p_cells)) <> 1
    or (select count(distinct value->>'column_role') filter (where nullif(value->>'column_role','') is not null) from jsonb_array_elements(p_cells))
      <> (select count(distinct (value->>'column_index')) filter (where nullif(value->>'column_role','') is not null) from jsonb_array_elements(p_cells))
    or exists (
      select 1 from jsonb_array_elements(p_cells) e
      where nullif(e->>'event_id','') is null
         or nullif(e->>'cell_id','') is null
         or nullif(e->>'row_index','') is null
         or nullif(e->>'column_index','') is null
         or nullif(e->>'cell_x','') is null
         or nullif(e->>'cell_y','') is null
         or nullif(e->>'cell_width','') is null
         or nullif(e->>'cell_height','') is null
         or nullif(e->>'confidence','') is null
         or nullif(e->>'review_action','') is null
    ) then
    raise exception 'Danh sách ô có khóa trùng hoặc thiếu trường bắt buộc' using errcode='22023';
  end if;

  for v_item in select value from jsonb_array_elements(p_cells)
  loop
    v_event_id := (v_item->>'event_id')::uuid;
    v_cell_id := (v_item->>'cell_id')::uuid;
    v_previous_event_id := nullif(v_item->>'previous_event_id','')::uuid;
    v_row_index := (v_item->>'row_index')::integer;
    v_column_index := (v_item->>'column_index')::integer;
    v_role := nullif(v_item->>'column_role','');
    v_x := (v_item->>'cell_x')::integer;
    v_y := (v_item->>'cell_y')::integer;
    v_width := (v_item->>'cell_width')::integer;
    v_height := (v_item->>'cell_height')::integer;
    v_original := coalesce(v_item->>'original_text','');
    v_reviewed := coalesce(v_item->>'reviewed_text','');
    v_confidence := (v_item->>'confidence')::numeric;
    v_action := v_item->>'review_action';
    v_reason := nullif(btrim(v_item->>'reason'),'');
    if v_role is not null and v_role not in ('parameter','result','unit','lod','loq') then
      raise exception 'Vai trò cột không hợp lệ' using errcode='22023';
    end if;
    if v_row_index not between 0 and 999 or v_column_index not between 0 and 99
      or v_x<0 or v_y<0 or v_width<1 or v_height<1
      or v_x+v_width>p_page_image_width or v_y+v_height>p_page_image_height
      or v_confidence<0 or v_confidence>100
      or length(v_original)>10000 or length(v_reviewed)>10000 then
      raise exception 'Tọa độ, chỉ số hoặc nội dung ô vượt giới hạn cho phép' using errcode='22023';
    end if;
    if v_action is null or v_confidence is null
      or v_action not in ('CONFIRMED','CORRECTED')
      or (v_action='CONFIRMED' and v_reviewed<>v_original)
      or (v_action='CORRECTED' and (v_reviewed=v_original or v_reason is null)) then
      raise exception 'Mỗi ô phải được xác nhận đúng nội dung OCR hoặc chỉnh sửa kèm lý do' using errcode='22023';
    end if;

    select * into v_existing
    from public.attp_document_table_cell_events
    where event_id=v_event_id;
    if found then
      if v_existing.submission_id<>p_submission_id
        or v_existing.table_id<>p_table_id
        or v_existing.cell_id<>v_cell_id
        or v_existing.page_id<>v_page.id
        or v_existing.dossier_id<>v_page.dossier_id
        or v_existing.document_id<>v_page.document_id
        or v_existing.processing_run_id<>v_page.processing_run_id
        or v_existing.previous_event_id is distinct from v_previous_event_id
        or v_existing.source_file_sha256 is distinct from v_run.file_sha256
        or v_existing.actor_user_id<>auth.uid()
        or v_existing.row_index<>v_row_index
        or v_existing.column_index<>v_column_index
        or v_existing.column_role is distinct from v_role
        or v_existing.cell_x<>v_x or v_existing.cell_y<>v_y
        or v_existing.cell_width<>v_width or v_existing.cell_height<>v_height
        or v_existing.page_image_width<>p_page_image_width
        or v_existing.page_image_height<>p_page_image_height
        or v_existing.original_text<>v_original
        or v_existing.reviewed_text<>v_reviewed
        or v_existing.confidence<>v_confidence
        or v_existing.review_action<>v_action
        or v_existing.reason is distinct from v_reason then
        raise exception 'Mã sự kiện đã tồn tại nhưng nội dung gửi lại không khớp' using errcode='23505';
      end if;
      v_saved_ids:=array_append(v_saved_ids,v_event_id);
      v_count:=v_count+1;
      v_existing_count:=v_existing_count+1;
      continue;
    end if;

    if exists (
      select 1 from public.attp_document_table_cell_events
      where submission_id=p_submission_id and cell_id=v_cell_id
    ) then
      raise exception 'Lượt gửi đã được dùng cho ô này với mã sự kiện khác' using errcode='23505';
    end if;

    select * into v_latest
    from public.attp_document_table_cell_events
    where table_id=p_table_id and cell_id=v_cell_id
    order by occurred_at desc, event_id desc
    limit 1;
    if v_latest.event_id is distinct from v_previous_event_id
      or (v_latest.event_id is not null and (
        v_latest.page_id<>v_page.id
        or v_latest.dossier_id<>v_page.dossier_id
        or v_latest.document_id<>v_page.document_id
        or v_latest.processing_run_id<>v_page.processing_run_id
      )) then
      raise exception 'Lịch sử ô đã thay đổi, thuộc trang khác hoặc bị thiếu phiên bản trước; hãy tải lại lịch sử trước khi lưu' using errcode='40001';
    end if;

    insert into public.attp_document_table_cell_events(
      event_id,submission_id,table_id,cell_id,dossier_id,document_id,processing_run_id,page_id,
      previous_event_id,row_index,column_index,column_role,source_file_sha256,
      page_image_width,page_image_height,cell_x,cell_y,cell_width,cell_height,
      original_text,reviewed_text,confidence,review_action,reason,actor_user_id
    ) values (
      v_event_id,p_submission_id,p_table_id,v_cell_id,v_page.dossier_id,v_page.document_id,v_page.processing_run_id,v_page.id,
      v_previous_event_id,v_row_index,v_column_index,v_role,v_run.file_sha256,
      p_page_image_width,p_page_image_height,v_x,v_y,v_width,v_height,
      v_original,v_reviewed,v_confidence,v_action,v_reason,auth.uid()
    );
    v_saved_ids:=array_append(v_saved_ids,v_event_id);
    v_count:=v_count+1;
  end loop;

  return jsonb_build_object('saved_count',v_count,'idempotent_replays',v_existing_count,'event_ids',to_jsonb(v_saved_ids));
end;
$function$;


commit;
