-- D2c: persist OCR runs/pages/review history and explicitly link ATTP dossiers to cases.
-- Applied on DEV project nresxqsvdhzqoetsvhhr. Do not replay on that project.
begin;

create table if not exists public.attp_dossier_case_links (
 id uuid primary key default gen_random_uuid(),
 dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
 case_id uuid not null references public.cases(id) on delete restrict,
 link_type text not null default 'PRIMARY' check (link_type in ('PRIMARY','RELATED')),
 link_status text not null default 'ACTIVE' check (link_status in ('ACTIVE','REVOKED')),
 linked_by_user_id uuid not null, linked_at timestamptz not null default clock_timestamp(),
 revoked_by_user_id uuid, revoked_at timestamptz, note text, revoke_reason text,
 created_at timestamptz not null default clock_timestamp(),
 check ((link_status='ACTIVE' and revoked_at is null and revoked_by_user_id is null)
     or (link_status='REVOKED' and revoked_at is not null and revoked_by_user_id is not null))
);
create unique index if not exists attp_one_active_primary_case_per_dossier
 on public.attp_dossier_case_links(dossier_id) where link_type='PRIMARY' and link_status='ACTIVE';
create unique index if not exists attp_one_active_primary_dossier_per_case
 on public.attp_dossier_case_links(case_id) where link_type='PRIMARY' and link_status='ACTIVE';
create unique index if not exists attp_no_duplicate_active_case_link
 on public.attp_dossier_case_links(dossier_id,case_id,link_type) where link_status='ACTIVE';
create index if not exists attp_case_links_case_status_idx
 on public.attp_dossier_case_links(case_id,link_status,linked_at desc);

create table if not exists public.attp_document_processing_runs (
 id uuid primary key default gen_random_uuid(),
 dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
 document_id uuid not null references public.attp_dossier_documents(id) on delete restrict,
 run_no integer not null check (run_no>0),
 processing_type text not null check (processing_type in ('PDF_HYBRID_OCR','IMAGE_OCR','DOCX_TEXT','PLAIN_TEXT')),
 engine_name text not null, engine_version text, language_code text not null default 'vie',
 file_sha256 text check (file_sha256 is null or file_sha256 ~ '^[0-9a-fA-F]{64}$'),
 run_status text not null default 'PROCESSING' check (run_status in ('PROCESSING','COMPLETED','PARTIAL','FAILED','CANCELLED')),
 started_by_user_id uuid not null, started_at timestamptz not null default clock_timestamp(),
 completed_at timestamptz, total_pages integer not null check (total_pages between 1 and 100),
 text_layer_pages integer not null default 0 check (text_layer_pages>=0),
 ocr_pages integer not null default 0 check (ocr_pages>=0),
 needs_review boolean not null default true, error_code text, error_message text,
 is_current boolean not null default false, created_at timestamptz not null default clock_timestamp(),
 unique(document_id,run_no), check (text_layer_pages+ocr_pages<=total_pages),
 check ((run_status='PROCESSING' and completed_at is null) or (run_status<>'PROCESSING' and completed_at is not null))
);
create unique index if not exists attp_one_current_processing_run_per_document
 on public.attp_document_processing_runs(document_id) where is_current=true;
create index if not exists attp_processing_runs_dossier_time_idx
 on public.attp_document_processing_runs(dossier_id,started_at desc);
create index if not exists attp_processing_runs_document_no_idx
 on public.attp_document_processing_runs(document_id,run_no desc);

create table if not exists public.attp_document_processing_pages (
 id uuid primary key default gen_random_uuid(),
 dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
 document_id uuid not null references public.attp_dossier_documents(id) on delete restrict,
 processing_run_id uuid not null references public.attp_document_processing_runs(id) on delete restrict,
 page_number integer not null check (page_number between 1 and 100),
 extraction_source text not null check (extraction_source in ('LOP_VAN_BAN','OCR')),
 recognized_text text not null default '', confidence numeric(5,2) not null check (confidence between 0 and 100),
 page_status text not null check (page_status in ('DAT','CAN_KIEM_TRA','KHONG_DOC_DUOC')),
 review_status text not null default 'PENDING' check (review_status in ('PENDING','CONFIRMED','CORRECTED','REJECTED')),
 reviewed_text text, reviewed_by_user_id uuid, reviewed_at timestamptz, correction_note text,
 created_at timestamptz not null default clock_timestamp(), updated_at timestamptz not null default clock_timestamp(),
 unique(processing_run_id,page_number),
 check ((review_status='PENDING' and reviewed_by_user_id is null and reviewed_at is null)
     or (review_status<>'PENDING' and reviewed_by_user_id is not null and reviewed_at is not null))
);
create index if not exists attp_processing_pages_run_page_idx
 on public.attp_document_processing_pages(processing_run_id,page_number);
create index if not exists attp_processing_pages_dossier_doc_idx
 on public.attp_document_processing_pages(dossier_id,document_id);

create table if not exists public.attp_document_page_review_events (
 id bigint generated always as identity primary key,
 dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
 document_id uuid not null references public.attp_dossier_documents(id) on delete restrict,
 processing_run_id uuid not null references public.attp_document_processing_runs(id) on delete restrict,
 page_id uuid not null references public.attp_document_processing_pages(id) on delete restrict,
 actor_user_id uuid not null,
 review_status text not null check (review_status in ('CONFIRMED','CORRECTED','REJECTED')),
 reviewed_text text, reason text, occurred_at timestamptz not null default clock_timestamp()
);
create index if not exists attp_page_review_events_page_time_idx
 on public.attp_document_page_review_events(page_id,occurred_at desc);
create index if not exists attp_page_review_events_dossier_time_idx
 on public.attp_document_page_review_events(dossier_id,occurred_at desc);

alter table public.attp_dossier_case_links enable row level security;
alter table public.attp_document_processing_runs enable row level security;
alter table public.attp_document_processing_pages enable row level security;
alter table public.attp_document_page_review_events enable row level security;
revoke all on table public.attp_dossier_case_links,public.attp_document_processing_runs,
 public.attp_document_processing_pages,public.attp_document_page_review_events
from public,anon,authenticated,service_role;

create or replace function private.start_attp_document_processing_run(
 p_dossier_id uuid,p_document_id uuid,p_processing_type text,p_engine_name text,
 p_engine_version text,p_language_code text,p_file_sha256 text,p_total_pages integer
) returns uuid language plpgsql security definer set search_path=''
as $function$
declare v_actor uuid:=auth.uid(); v_run_id uuid; v_run_no integer;
begin
 if v_actor is null or not private.can_edit_attp_dossier(p_dossier_id) then
  raise exception 'Không có quyền xử lý tài liệu thuộc hồ sơ này' using errcode='42501';
 end if;
 if p_processing_type not in ('PDF_HYBRID_OCR','IMAGE_OCR','DOCX_TEXT','PLAIN_TEXT')
   or nullif(trim(p_engine_name),'') is null
   or p_total_pages is null or p_total_pages<1 or p_total_pages>100
   or (p_file_sha256 is not null and p_file_sha256 !~ '^[0-9a-fA-F]{64}$') then
  raise exception 'Thông tin lượt xử lý tài liệu không hợp lệ' using errcode='22023';
 end if;
 perform 1 from public.attp_dossier_documents d
 where d.id=p_document_id and d.dossier_id=p_dossier_id and d.is_removed=false for update;
 if not found then raise exception 'Tài liệu không tồn tại, đã gỡ hoặc không thuộc hồ sơ này' using errcode='P0002'; end if;
 select coalesce(max(r.run_no),0)+1 into v_run_no from public.attp_document_processing_runs r where r.document_id=p_document_id;
 insert into public.attp_document_processing_runs(
  dossier_id,document_id,run_no,processing_type,engine_name,engine_version,language_code,
  file_sha256,run_status,started_by_user_id,total_pages
 ) values (
  p_dossier_id,p_document_id,v_run_no,p_processing_type,trim(p_engine_name),
  nullif(trim(p_engine_version),''),coalesce(nullif(trim(p_language_code),''),'vie'),
  p_file_sha256,'PROCESSING',v_actor,p_total_pages
 ) returning id into v_run_id;
 return v_run_id;
end;
$function$;

create or replace function private.save_attp_document_processing_pages(
 p_run_id uuid,p_pages jsonb,p_run_status text,p_text_layer_pages integer,p_ocr_pages integer,
 p_error_code text default null,p_error_message text default null
) returns void language plpgsql security definer set search_path=''
as $function$
declare
 v_run public.attp_document_processing_runs%rowtype; v_item jsonb;
 v_page integer; v_seen integer[]:=array[]::integer[]; v_count integer:=0;
 v_text_count integer:=0; v_ocr_count integer:=0;
 v_source text; v_status text; v_confidence numeric; v_text text;
begin
 select * into v_run from public.attp_document_processing_runs where id=p_run_id for update;
 if not found then raise exception 'Không tìm thấy lượt xử lý OCR' using errcode='P0002'; end if;
 if auth.uid() is null or auth.uid()<>v_run.started_by_user_id
   or not private.can_edit_attp_dossier(v_run.dossier_id) then
  raise exception 'Không có quyền ghi kết quả cho lượt xử lý này' using errcode='42501';
 end if;
 if v_run.run_status<>'PROCESSING' then raise exception 'Lượt xử lý đã kết thúc' using errcode='22023'; end if;
 if jsonb_typeof(p_pages)<>'array' or jsonb_array_length(p_pages)<>v_run.total_pages
   or p_run_status not in ('COMPLETED','PARTIAL','FAILED')
   or coalesce(p_text_layer_pages,-1)<0 or coalesce(p_ocr_pages,-1)<0
   or p_text_layer_pages+p_ocr_pages>v_run.total_pages then
  raise exception 'Kết quả xử lý theo trang không hợp lệ hoặc chưa đủ trang' using errcode='22023';
 end if;
 for v_item in select value from jsonb_array_elements(p_pages) loop
  v_page:=(v_item->>'page_number')::integer; v_source:=v_item->>'extraction_source';
  v_status:=v_item->>'page_status'; v_confidence:=(v_item->>'confidence')::numeric;
  v_text:=coalesce(v_item->>'recognized_text','');
  if v_page<1 or v_page>v_run.total_pages or v_page=any(v_seen)
   or v_source not in ('LOP_VAN_BAN','OCR')
   or v_status not in ('DAT','CAN_KIEM_TRA','KHONG_DOC_DUOC')
   or v_confidence<0 or v_confidence>100 or length(v_text)>250000 then
   raise exception 'Dữ liệu trang OCR không hợp lệ' using errcode='22023';
  end if;
  v_seen:=array_append(v_seen,v_page); v_count:=v_count+1;
  if v_source='LOP_VAN_BAN' then v_text_count:=v_text_count+1; else v_ocr_count:=v_ocr_count+1; end if;
 end loop;
 if v_count<>v_run.total_pages or v_text_count<>p_text_layer_pages or v_ocr_count<>p_ocr_pages then
  raise exception 'Số trang hoặc thống kê phương thức trích xuất không khớp' using errcode='22023';
 end if;
 for v_item in select value from jsonb_array_elements(p_pages) loop
  insert into public.attp_document_processing_pages(
   dossier_id,document_id,processing_run_id,page_number,extraction_source,
   recognized_text,confidence,page_status
  ) values (
   v_run.dossier_id,v_run.document_id,p_run_id,(v_item->>'page_number')::integer,
   v_item->>'extraction_source',coalesce(v_item->>'recognized_text',''),
   (v_item->>'confidence')::numeric,v_item->>'page_status'
  );
 end loop;
 update public.attp_document_processing_runs set run_status=p_run_status,
  completed_at=clock_timestamp(),text_layer_pages=p_text_layer_pages,ocr_pages=p_ocr_pages,
  needs_review=true,error_code=nullif(trim(p_error_code),''),error_message=nullif(trim(p_error_message),'')
 where id=p_run_id;
end;
$function$;

create or replace function private.review_attp_document_processing_page(
 p_page_id uuid,p_review_status text,p_reviewed_text text default null,p_reason text default null
) returns void language plpgsql security definer set search_path=''
as $function$
declare v_page public.attp_document_processing_pages%rowtype;
 v_run public.attp_document_processing_runs%rowtype; v_text text;
begin
 select * into v_page from public.attp_document_processing_pages where id=p_page_id for update;
 if not found then raise exception 'Không tìm thấy trang cần kiểm tra' using errcode='P0002'; end if;
 select * into v_run from public.attp_document_processing_runs where id=v_page.processing_run_id;
 if auth.uid() is null or not private.can_edit_attp_dossier(v_page.dossier_id) then
  raise exception 'Không có quyền xác nhận nội dung trang này' using errcode='42501';
 end if;
 if v_run.run_status not in ('COMPLETED','PARTIAL')
   or p_review_status not in ('CONFIRMED','CORRECTED','REJECTED') then
  raise exception 'Trạng thái xử lý hoặc xác nhận trang không hợp lệ' using errcode='22023';
 end if;
 if p_review_status='CONFIRMED' then
  v_text:=coalesce(nullif(p_reviewed_text,''),v_page.recognized_text);
  if nullif(trim(v_text),'') is null then raise exception 'Trang rỗng không thể xác nhận' using errcode='22023'; end if;
 elsif p_review_status='CORRECTED' then
  v_text:=p_reviewed_text;
  if nullif(trim(v_text),'') is null or nullif(trim(p_reason),'') is null then
   raise exception 'Nội dung và lý do chỉnh sửa là bắt buộc' using errcode='22023';
  end if;
 else
  v_text:=null;
  if nullif(trim(p_reason),'') is null then raise exception 'Phải ghi rõ lý do từ chối nội dung OCR' using errcode='22023'; end if;
 end if;
 update public.attp_document_processing_pages set review_status=p_review_status,
  reviewed_text=v_text,reviewed_by_user_id=auth.uid(),reviewed_at=clock_timestamp(),
  correction_note=nullif(trim(p_reason),''),updated_at=clock_timestamp() where id=p_page_id;
 insert into public.attp_document_page_review_events(
  dossier_id,document_id,processing_run_id,page_id,actor_user_id,review_status,reviewed_text,reason
 ) values (v_page.dossier_id,v_page.document_id,v_page.processing_run_id,v_page.id,
  auth.uid(),p_review_status,v_text,nullif(trim(p_reason),''));
end;
$function$;

create or replace function private.finalize_attp_document_processing_run(p_run_id uuid)
returns void language plpgsql security definer set search_path=''
as $function$
declare v_run public.attp_document_processing_runs%rowtype;
 v_page_count integer; v_pending integer; v_rejected integer; v_combined_text text;
begin
 select * into v_run from public.attp_document_processing_runs where id=p_run_id for update;
 if not found then raise exception 'Không tìm thấy lượt xử lý OCR' using errcode='P0002'; end if;
 if auth.uid() is null or not private.can_edit_attp_dossier(v_run.dossier_id) then
  raise exception 'Không có quyền hoàn tất xử lý tài liệu này' using errcode='42501';
 end if;
 if v_run.run_status not in ('COMPLETED','PARTIAL') then raise exception 'Lượt xử lý chưa có kết quả để hoàn tất' using errcode='22023'; end if;
 select count(*),count(*) filter(where review_status='PENDING'),
  count(*) filter(where review_status='REJECTED')
 into v_page_count,v_pending,v_rejected
 from public.attp_document_processing_pages where processing_run_id=p_run_id;
 if v_page_count<>v_run.total_pages or v_pending>0 or v_rejected>0 then
  raise exception 'Phải kiểm tra đủ mọi trang và xử lý các trang bị từ chối trước khi hoàn tất' using errcode='22023';
 end if;
 select string_agg('[Trang '||page_number::text||']'||E'\n'||reviewed_text,E'\n\n' order by page_number)
 into v_combined_text from public.attp_document_processing_pages
 where processing_run_id=p_run_id and review_status in ('CONFIRMED','CORRECTED');
 if nullif(trim(v_combined_text),'') is null then raise exception 'Không có nội dung đã xác nhận' using errcode='22023'; end if;
 update public.attp_document_processing_runs set is_current=false
 where document_id=v_run.document_id and is_current=true;
 update public.attp_document_processing_runs set is_current=true,needs_review=false where id=p_run_id;
 update public.attp_dossier_documents set extracted_text=v_combined_text,parse_status='EXTRACTED',
  parse_message='Đã lưu nội dung sau khi công chức xác nhận từng trang; cần tiếp tục thẩm định.'
 where id=v_run.document_id and dossier_id=v_run.dossier_id;
end;
$function$;

create or replace function private.link_attp_dossier_case(
 p_dossier_id uuid,p_case_id uuid,p_link_type text default 'PRIMARY',p_note text default null
) returns uuid language plpgsql security definer set search_path=''
as $function$
declare v_actor uuid:=auth.uid(); v_link_id uuid;
begin
 if v_actor is null or not private.can_access_attp_dossier(p_dossier_id) then
  raise exception 'Không có quyền liên kết hồ sơ ATTP này' using errcode='42501';
 end if;
 if not exists(select 1 from public.user_roles ur where ur.user_id=v_actor and ur.role_code in ('LANH_DAO','QUAN_TRI')) then
  raise exception 'Chỉ lãnh đạo hoặc quản trị viên được xác lập liên kết' using errcode='42501';
 end if;
 if p_link_type not in ('PRIMARY','RELATED') or not exists(select 1 from public.cases c where c.id=p_case_id) then
  raise exception 'Loại liên kết không hợp lệ hoặc không tìm thấy hồ sơ thẩm định' using errcode='22023';
 end if;
 insert into public.attp_dossier_case_links(dossier_id,case_id,link_type,linked_by_user_id,note)
 values(p_dossier_id,p_case_id,p_link_type,v_actor,nullif(trim(p_note),'')) returning id into v_link_id;
 return v_link_id;
end;
$function$;

create or replace function private.revoke_attp_dossier_case_link(p_link_id uuid,p_reason text)
returns void language plpgsql security definer set search_path=''
as $function$
declare v_link public.attp_dossier_case_links%rowtype; v_actor uuid:=auth.uid();
begin
 select * into v_link from public.attp_dossier_case_links where id=p_link_id for update;
 if not found then raise exception 'Không tìm thấy liên kết hồ sơ' using errcode='P0002'; end if;
 if v_actor is null or not private.can_access_attp_dossier(v_link.dossier_id)
  or not exists(select 1 from public.user_roles ur where ur.user_id=v_actor and ur.role_code in ('LANH_DAO','QUAN_TRI')) then
  raise exception 'Không có quyền hủy liên kết hồ sơ này' using errcode='42501';
 end if;
 if nullif(trim(p_reason),'') is null or v_link.link_status<>'ACTIVE' then
  raise exception 'Lý do hủy liên kết bắt buộc hoặc liên kết đã bị hủy' using errcode='22023';
 end if;
 update public.attp_dossier_case_links set link_status='REVOKED',revoked_by_user_id=v_actor,
  revoked_at=clock_timestamp(),revoke_reason=trim(p_reason) where id=p_link_id;
end;
$function$;

create or replace function private.get_attp_dossier_processing_runs(p_document_id uuid)
returns table (
 run_id uuid,run_no integer,processing_type text,engine_name text,engine_version text,
 language_code text,run_status text,started_by_user_id uuid,started_by_name text,
 started_at timestamptz,completed_at timestamptz,total_pages integer,text_layer_pages integer,
 ocr_pages integer,needs_review boolean,is_current boolean,error_message text
) language plpgsql stable security definer set search_path=''
as $function$
declare v_dossier_id uuid;
begin
 select d.dossier_id into v_dossier_id from public.attp_dossier_documents d where d.id=p_document_id;
 if auth.uid() is null or v_dossier_id is null or not private.can_access_attp_dossier(v_dossier_id) then
  raise exception 'Không có quyền xem lịch sử xử lý tài liệu này' using errcode='42501';
 end if;
 return query select r.id,r.run_no,r.processing_type,r.engine_name,r.engine_version,r.language_code,
  r.run_status,r.started_by_user_id,au.display_name,r.started_at,r.completed_at,r.total_pages,
  r.text_layer_pages,r.ocr_pages,r.needs_review,r.is_current,r.error_message
 from public.attp_document_processing_runs r left join public.app_users au on au.user_id=r.started_by_user_id
 where r.document_id=p_document_id order by r.run_no desc;
end;
$function$;

create or replace function private.get_attp_document_processing_pages(p_run_id uuid)
returns table (
 page_id uuid,page_number integer,extraction_source text,recognized_text text,confidence numeric,
 page_status text,review_status text,reviewed_text text,reviewed_by_user_id uuid,
 reviewer_name text,reviewed_at timestamptz,correction_note text
) language plpgsql stable security definer set search_path=''
as $function$
declare v_dossier_id uuid;
begin
 select r.dossier_id into v_dossier_id from public.attp_document_processing_runs r where r.id=p_run_id;
 if auth.uid() is null or v_dossier_id is null or not private.can_access_attp_dossier(v_dossier_id) then
  raise exception 'Không có quyền xem kết quả xử lý trang này' using errcode='42501';
 end if;
 return query select p.id,p.page_number,p.extraction_source,p.recognized_text,p.confidence,
  p.page_status,p.review_status,p.reviewed_text,p.reviewed_by_user_id,au.display_name,p.reviewed_at,p.correction_note
 from public.attp_document_processing_pages p left join public.app_users au on au.user_id=p.reviewed_by_user_id
 where p.processing_run_id=p_run_id order by p.page_number;
end;
$function$;

create or replace function private.get_attp_dossier_case_lineage(p_dossier_id uuid)
returns table (
 link_id uuid,link_type text,link_status text,linked_at timestamptz,linked_by_user_id uuid,
 case_id uuid,case_code text,procedure_type text,case_status text,
 case_version_id uuid,version_no integer,version_type text,submitted_at timestamptz,
 assessment_run_id uuid,run_code text,run_status text,run_started_at timestamptz,run_completed_at timestamptz
) language plpgsql stable security definer set search_path=''
as $function$
begin
 if auth.uid() is null or not private.can_access_attp_dossier(p_dossier_id) then
  raise exception 'Không có quyền xem liên kết hồ sơ thẩm định' using errcode='42501';
 end if;
 return query select l.id,l.link_type,l.link_status,l.linked_at,l.linked_by_user_id,
  c.id,c.case_code,c.procedure_type,c.status,cv.id,cv.version_no,cv.version_type,cv.submitted_at,
  ar.id,ar.run_code,ar.status,ar.started_at,ar.completed_at
 from public.attp_dossier_case_links l join public.cases c on c.id=l.case_id
 left join public.case_versions cv on cv.case_id=c.id
 left join public.assessment_runs ar on ar.case_version_id=cv.id
 where l.dossier_id=p_dossier_id order by l.linked_at desc,cv.version_no desc,ar.started_at desc;
end;
$function$;

-- All privileged implementations are in private; exposed RPCs are SECURITY INVOKER wrappers.
revoke all on function private.start_attp_document_processing_run(uuid,uuid,text,text,text,text,text,integer) from public,anon,authenticated,service_role;
revoke all on function private.save_attp_document_processing_pages(uuid,jsonb,text,integer,integer,text,text) from public,anon,authenticated,service_role;
revoke all on function private.review_attp_document_processing_page(uuid,text,text,text) from public,anon,authenticated,service_role;
revoke all on function private.finalize_attp_document_processing_run(uuid) from public,anon,authenticated,service_role;
revoke all on function private.link_attp_dossier_case(uuid,uuid,text,text) from public,anon,authenticated,service_role;
revoke all on function private.revoke_attp_dossier_case_link(uuid,text) from public,anon,authenticated,service_role;
revoke all on function private.get_attp_dossier_processing_runs(uuid) from public,anon,authenticated,service_role;
revoke all on function private.get_attp_document_processing_pages(uuid) from public,anon,authenticated,service_role;
revoke all on function private.get_attp_dossier_case_lineage(uuid) from public,anon,authenticated,service_role;
grant usage on schema private to authenticated;
grant execute on function private.start_attp_document_processing_run(uuid,uuid,text,text,text,text,text,integer) to authenticated;
grant execute on function private.save_attp_document_processing_pages(uuid,jsonb,text,integer,integer,text,text) to authenticated;
grant execute on function private.review_attp_document_processing_page(uuid,text,text,text) to authenticated;
grant execute on function private.finalize_attp_document_processing_run(uuid) to authenticated;
grant execute on function private.link_attp_dossier_case(uuid,uuid,text,text) to authenticated;
grant execute on function private.revoke_attp_dossier_case_link(uuid,text) to authenticated;
grant execute on function private.get_attp_dossier_processing_runs(uuid) to authenticated;
grant execute on function private.get_attp_document_processing_pages(uuid) to authenticated;
grant execute on function private.get_attp_dossier_case_lineage(uuid) to authenticated;

create function public.start_attp_document_processing_run(
 p_dossier_id uuid,p_document_id uuid,p_processing_type text,p_engine_name text,
 p_engine_version text,p_language_code text,p_file_sha256 text,p_total_pages integer
) returns uuid language sql security invoker set search_path=''
as $function$ select private.start_attp_document_processing_run($1,$2,$3,$4,$5,$6,$7,$8); $function$;
create function public.save_attp_document_processing_pages(
 p_run_id uuid,p_pages jsonb,p_run_status text,p_text_layer_pages integer,p_ocr_pages integer,
 p_error_code text default null,p_error_message text default null
) returns void language sql security invoker set search_path=''
as $function$ select private.save_attp_document_processing_pages($1,$2,$3,$4,$5,$6,$7); $function$;
create function public.review_attp_document_processing_page(
 p_page_id uuid,p_review_status text,p_reviewed_text text default null,p_reason text default null
) returns void language sql security invoker set search_path=''
as $function$ select private.review_attp_document_processing_page($1,$2,$3,$4); $function$;
create function public.finalize_attp_document_processing_run(p_run_id uuid)
returns void language sql security invoker set search_path=''
as $function$ select private.finalize_attp_document_processing_run($1); $function$;
create function public.link_attp_dossier_case(
 p_dossier_id uuid,p_case_id uuid,p_link_type text default 'PRIMARY',p_note text default null
) returns uuid language sql security invoker set search_path=''
as $function$ select private.link_attp_dossier_case($1,$2,$3,$4); $function$;
create function public.revoke_attp_dossier_case_link(p_link_id uuid,p_reason text)
returns void language sql security invoker set search_path=''
as $function$ select private.revoke_attp_dossier_case_link($1,$2); $function$;

create function public.get_attp_dossier_processing_runs(p_document_id uuid)
returns table (
 run_id uuid,run_no integer,processing_type text,engine_name text,engine_version text,
 language_code text,run_status text,started_by_user_id uuid,started_by_name text,
 started_at timestamptz,completed_at timestamptz,total_pages integer,text_layer_pages integer,
 ocr_pages integer,needs_review boolean,is_current boolean,error_message text
) language sql stable security invoker set search_path=''
as $function$ select * from private.get_attp_dossier_processing_runs($1); $function$;
create function public.get_attp_document_processing_pages(p_run_id uuid)
returns table (
 page_id uuid,page_number integer,extraction_source text,recognized_text text,confidence numeric,
 page_status text,review_status text,reviewed_text text,reviewed_by_user_id uuid,
 reviewer_name text,reviewed_at timestamptz,correction_note text
) language sql stable security invoker set search_path=''
as $function$ select * from private.get_attp_document_processing_pages($1); $function$;
create function public.get_attp_dossier_case_lineage(p_dossier_id uuid)
returns table (
 link_id uuid,link_type text,link_status text,linked_at timestamptz,linked_by_user_id uuid,
 case_id uuid,case_code text,procedure_type text,case_status text,
 case_version_id uuid,version_no integer,version_type text,submitted_at timestamptz,
 assessment_run_id uuid,run_code text,run_status text,run_started_at timestamptz,run_completed_at timestamptz
) language sql stable security invoker set search_path=''
as $function$ select * from private.get_attp_dossier_case_lineage($1); $function$;

revoke all on function public.start_attp_document_processing_run(uuid,uuid,text,text,text,text,text,integer) from public,anon,service_role;
revoke all on function public.save_attp_document_processing_pages(uuid,jsonb,text,integer,integer,text,text) from public,anon,service_role;
revoke all on function public.review_attp_document_processing_page(uuid,text,text,text) from public,anon,service_role;
revoke all on function public.finalize_attp_document_processing_run(uuid) from public,anon,service_role;
revoke all on function public.link_attp_dossier_case(uuid,uuid,text,text) from public,anon,service_role;
revoke all on function public.revoke_attp_dossier_case_link(uuid,text) from public,anon,service_role;
revoke all on function public.get_attp_dossier_processing_runs(uuid) from public,anon,service_role;
revoke all on function public.get_attp_document_processing_pages(uuid) from public,anon,service_role;
revoke all on function public.get_attp_dossier_case_lineage(uuid) from public,anon,service_role;
grant execute on function public.start_attp_document_processing_run(uuid,uuid,text,text,text,text,text,integer) to authenticated;
grant execute on function public.save_attp_document_processing_pages(uuid,jsonb,text,integer,integer,text,text) to authenticated;
grant execute on function public.review_attp_document_processing_page(uuid,text,text,text) to authenticated;
grant execute on function public.finalize_attp_document_processing_run(uuid) to authenticated;
grant execute on function public.link_attp_dossier_case(uuid,uuid,text,text) to authenticated;
grant execute on function public.revoke_attp_dossier_case_link(uuid,text) to authenticated;
grant execute on function public.get_attp_dossier_processing_runs(uuid) to authenticated;
grant execute on function public.get_attp_document_processing_pages(uuid) to authenticated;
grant execute on function public.get_attp_dossier_case_lineage(uuid) to authenticated;

drop trigger if exists attp_audit_capture on public.attp_dossier_case_links;
create trigger attp_audit_capture after insert or update or delete on public.attp_dossier_case_links
for each row execute function private.capture_attp_audit_event();
drop trigger if exists attp_audit_capture on public.attp_document_processing_runs;
create trigger attp_audit_capture after insert or update or delete on public.attp_document_processing_runs
for each row execute function private.capture_attp_audit_event();
drop trigger if exists attp_audit_capture on public.attp_document_processing_pages;
create trigger attp_audit_capture after insert or update or delete on public.attp_document_processing_pages
for each row execute function private.capture_attp_audit_event();
drop trigger if exists attp_audit_capture on public.attp_document_page_review_events;
create trigger attp_audit_capture after insert or update or delete on public.attp_document_page_review_events
for each row execute function private.capture_attp_audit_event();

create or replace function private.reject_attp_page_review_event_mutation()
returns trigger language plpgsql set search_path=''
as $function$
begin raise exception 'attp_document_page_review_events is append-only; UPDATE and DELETE are prohibited'; end;
$function$;
revoke all on function private.reject_attp_page_review_event_mutation() from public,anon,authenticated,service_role;
drop trigger if exists attp_page_review_events_no_mutation on public.attp_document_page_review_events;
create trigger attp_page_review_events_no_mutation before update or delete
on public.attp_document_page_review_events for each row
execute function private.reject_attp_page_review_event_mutation();

commit;