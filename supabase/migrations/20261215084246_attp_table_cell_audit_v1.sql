-- D2m: append-only, cell-level OCR review history for ATTP lab tables.
-- Applied only to DEV project nresxqsvdhzqoetsvhhr. Do not apply to Production without separate approval.
begin;

create table if not exists public.attp_document_table_cell_events (
  event_id uuid primary key,
  submission_id uuid not null,
  table_id uuid not null,
  cell_id uuid not null,
  dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
  document_id uuid not null references public.attp_dossier_documents(id) on delete restrict,
  processing_run_id uuid not null references public.attp_document_processing_runs(id) on delete restrict,
  page_id uuid not null references public.attp_document_processing_pages(id) on delete restrict,
  previous_event_id uuid references public.attp_document_table_cell_events(event_id) on delete restrict,
  row_index integer not null check (row_index between 0 and 999),
  column_index integer not null check (column_index between 0 and 99),
  column_role text check (column_role is null or column_role in ('parameter','result','unit','lod','loq')),
  source_file_sha256 text check (source_file_sha256 is null or source_file_sha256 ~ '^[0-9a-f]{64}$'),
  page_image_width integer not null check (page_image_width between 1 and 16000),
  page_image_height integer not null check (page_image_height between 1 and 16000),
  cell_x integer not null check (cell_x >= 0),
  cell_y integer not null check (cell_y >= 0),
  cell_width integer not null check (cell_width between 1 and 16000),
  cell_height integer not null check (cell_height between 1 and 16000),
  original_text text not null check (length(original_text) <= 10000),
  reviewed_text text not null check (length(reviewed_text) <= 10000),
  confidence numeric(5,2) not null check (confidence between 0 and 100),
  review_action text not null check (review_action in ('CONFIRMED','CORRECTED')),
  reason text,
  actor_user_id uuid not null,
  occurred_at timestamptz not null default clock_timestamp(),
  constraint attp_cell_event_bounds_check
    check (cell_x + cell_width <= page_image_width and cell_y + cell_height <= page_image_height),
  constraint attp_cell_event_action_check
    check (
      (review_action='CONFIRMED' and reviewed_text=original_text)
      or (review_action='CORRECTED' and reviewed_text<>original_text and nullif(btrim(reason),'') is not null)
    ),
  constraint attp_cell_event_submission_cell_unique unique(submission_id,cell_id)
);

comment on table public.attp_document_table_cell_events is
  'Append-only cell-level OCR review history. Stores OCR value, human-reviewed value, cell geometry, actor, timestamp and correction reason. No image bytes are stored.';
comment on column public.attp_document_table_cell_events.source_file_sha256 is
  'SHA-256 copied from the persisted OCR processing run; links the cell crop coordinates to the exact original PDF version.';
comment on column public.attp_document_table_cell_events.previous_event_id is
  'Previous event for the same logical cell, forming an append-only correction chain.';
comment on column public.attp_document_table_cell_events.cell_x is
  'Cell left coordinate in the rendered full-page image, not the cropped table region.';
comment on column public.attp_document_table_cell_events.actor_user_id is
  'auth.uid() captured by the database RPC; intentionally no FK so deletion of an account cannot erase historical attribution.';

create index if not exists attp_cell_events_page_time_idx
  on public.attp_document_table_cell_events(page_id, occurred_at desc, event_id);
create index if not exists attp_cell_events_table_cell_time_idx
  on public.attp_document_table_cell_events(table_id, cell_id, occurred_at desc);
create index if not exists attp_cell_events_dossier_time_idx
  on public.attp_document_table_cell_events(dossier_id, occurred_at desc);

alter table public.attp_document_table_cell_events enable row level security;
revoke all on table public.attp_document_table_cell_events from public, anon, authenticated, service_role;

create or replace function private.reject_attp_document_table_cell_event_mutation()
returns trigger
language plpgsql
set search_path = ''
as $function$
begin
  raise exception 'attp_document_table_cell_events is append-only; mutation is prohibited';
end;
$function$;
revoke all on function private.reject_attp_document_table_cell_event_mutation() from public, anon, authenticated, service_role;

drop trigger if exists attp_document_table_cell_events_no_mutation on public.attp_document_table_cell_events;
create trigger attp_document_table_cell_events_no_mutation
before update or delete on public.attp_document_table_cell_events
for each row execute function private.reject_attp_document_table_cell_event_mutation();

drop trigger if exists attp_document_table_cell_events_no_truncate on public.attp_document_table_cell_events;
create trigger attp_document_table_cell_events_no_truncate
before truncate on public.attp_document_table_cell_events
for each statement execute function private.reject_attp_document_table_cell_event_mutation();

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
    or (select count(*) filter (where value->>'column_role'='parameter') from jsonb_array_elements(p_cells)) <> 1
    or (select count(*) filter (where value->>'column_role'='result') from jsonb_array_elements(p_cells)) <> 1
    or (select count(distinct value->>'column_role') filter (where nullif(value->>'column_role','') is not null) from jsonb_array_elements(p_cells))
      <> (select count(*) filter (where nullif(value->>'column_role','') is not null) from jsonb_array_elements(p_cells))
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

create or replace function private.get_attp_document_table_cell_events(p_page_id uuid)
returns table(
  event_id uuid, submission_id uuid, table_id uuid, cell_id uuid, previous_event_id uuid,
  row_index integer, column_index integer, column_role text,
  page_image_width integer, page_image_height integer,
  cell_x integer, cell_y integer, cell_width integer, cell_height integer,
  original_text text, reviewed_text text, confidence numeric,
  review_action text, reason text, actor_user_id uuid, actor_display_name text,
  occurred_at timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $function$
declare v_dossier_id uuid;
begin
  select p.dossier_id into v_dossier_id
  from public.attp_document_processing_pages p
  where p.id=p_page_id;
  if auth.uid() is null or v_dossier_id is null
    or not private.can_access_attp_dossier(v_dossier_id) then
    raise exception 'Không có quyền xem lịch sử OCR từng ô của trang này' using errcode='42501';
  end if;
  return query
  select e.event_id,e.submission_id,e.table_id,e.cell_id,e.previous_event_id,
    e.row_index,e.column_index,e.column_role,e.page_image_width,e.page_image_height,
    e.cell_x,e.cell_y,e.cell_width,e.cell_height,e.original_text,e.reviewed_text,e.confidence,
    e.review_action,e.reason,e.actor_user_id,au.display_name,e.occurred_at
  from public.attp_document_table_cell_events e
  left join public.app_users au on au.user_id=e.actor_user_id
  where e.page_id=p_page_id
  order by e.table_id,e.row_index,e.column_index,e.occurred_at,e.event_id;
end;
$function$;

create or replace function public.save_attp_document_table_cell_events(
  p_page_id uuid,p_table_id uuid,p_submission_id uuid,
  p_page_image_width integer,p_page_image_height integer,p_cells jsonb
) returns jsonb
language sql
security invoker
set search_path = ''
as $function$
  select private.save_attp_document_table_cell_events($1,$2,$3,$4,$5,$6);
$function$;

create or replace function public.get_attp_document_table_cell_events(p_page_id uuid)
returns table(
  event_id uuid, submission_id uuid, table_id uuid, cell_id uuid, previous_event_id uuid,
  row_index integer, column_index integer, column_role text,
  page_image_width integer, page_image_height integer,
  cell_x integer, cell_y integer, cell_width integer, cell_height integer,
  original_text text, reviewed_text text, confidence numeric,
  review_action text, reason text, actor_user_id uuid, actor_display_name text,
  occurred_at timestamptz
)
language sql
stable
security invoker
set search_path = ''
as $function$
  select * from private.get_attp_document_table_cell_events($1);
$function$;

revoke all on function private.save_attp_document_table_cell_events(uuid,uuid,uuid,integer,integer,jsonb) from public,anon,authenticated,service_role;
revoke all on function private.get_attp_document_table_cell_events(uuid) from public,anon,authenticated,service_role;
revoke all on function public.save_attp_document_table_cell_events(uuid,uuid,uuid,integer,integer,jsonb) from public,anon,service_role;
revoke all on function public.get_attp_document_table_cell_events(uuid) from public,anon,service_role;
grant execute on function private.save_attp_document_table_cell_events(uuid,uuid,uuid,integer,integer,jsonb) to authenticated;
grant execute on function private.get_attp_document_table_cell_events(uuid) to authenticated;
grant execute on function public.save_attp_document_table_cell_events(uuid,uuid,uuid,integer,integer,jsonb) to authenticated;
grant execute on function public.get_attp_document_table_cell_events(uuid) to authenticated;

commit;
