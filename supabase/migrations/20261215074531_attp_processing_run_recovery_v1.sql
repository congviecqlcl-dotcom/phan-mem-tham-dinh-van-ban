-- D2f: controlled recovery for abandoned OCR processing runs.
-- This does not recover OCR text that was never persisted by the browser.
begin;

create or replace function private.mark_attp_document_processing_run_interrupted(p_run_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_run public.attp_document_processing_runs%rowtype;
  v_actor uuid := auth.uid();
  v_is_leader boolean;
begin
  if v_actor is null then
    raise exception 'Phiên đăng nhập không hợp lệ' using errcode = '42501';
  end if;

  select * into v_run
  from public.attp_document_processing_runs
  where id = p_run_id
  for update;

  if not found then
    raise exception 'Không tìm thấy lượt xử lý' using errcode = 'P0002';
  end if;

  if not private.can_access_attp_dossier(v_run.dossier_id) then
    raise exception 'Không có quyền truy cập hồ sơ chứa lượt xử lý này' using errcode = '42501';
  end if;

  select exists (
    select 1 from public.user_roles ur
    where ur.user_id = v_actor and ur.role_code in ('LANH_DAO','QUAN_TRI')
  ) into v_is_leader;

  if v_actor <> v_run.started_by_user_id and not v_is_leader then
    raise exception 'Chỉ người khởi tạo lượt xử lý hoặc lãnh đạo/quản trị viên được đánh dấu gián đoạn' using errcode = '42501';
  end if;

  if v_run.run_status <> 'PROCESSING' or v_run.completed_at is not null then
    raise exception 'Chỉ lượt đang xử lý mới được đánh dấu gián đoạn' using errcode = '22023';
  end if;

  if v_run.started_at > clock_timestamp() - interval '2 hours' then
    raise exception 'Lượt xử lý chưa quá ngưỡng 2 giờ; chưa đủ điều kiện đánh dấu gián đoạn' using errcode = '22023';
  end if;

  if exists (
    select 1 from public.attp_document_processing_pages p
    where p.processing_run_id = p_run_id
  ) then
    raise exception 'Lượt xử lý đã có dữ liệu trang; không tự động chuyển trạng thái. Cần kiểm tra thủ công' using errcode = '22023';
  end if;

  update public.attp_document_processing_runs
  set run_status = 'FAILED',
      completed_at = clock_timestamp(),
      needs_review = true,
      error_code = 'INTERRUPTED_BY_USER',
      error_message = 'Lượt xử lý được người có quyền đánh dấu gián đoạn sau ngưỡng 2 giờ; không phục hồi được nội dung OCR chưa lưu.'
  where id = p_run_id;
end;
$function$;

revoke all on function private.mark_attp_document_processing_run_interrupted(uuid) from public, anon, authenticated, service_role;
grant usage on schema private to authenticated;
grant execute on function private.mark_attp_document_processing_run_interrupted(uuid) to authenticated;

create or replace function public.mark_attp_document_processing_run_interrupted(p_run_id uuid)
returns void
language sql
security invoker
set search_path = ''
as $function$
  select private.mark_attp_document_processing_run_interrupted($1);
$function$;

revoke all on function public.mark_attp_document_processing_run_interrupted(uuid) from public, anon, service_role;
grant execute on function public.mark_attp_document_processing_run_interrupted(uuid) to authenticated;

commit;
