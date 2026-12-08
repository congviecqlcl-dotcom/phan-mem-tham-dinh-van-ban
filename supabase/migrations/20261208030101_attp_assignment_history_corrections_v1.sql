-- D2 corrective migration: preserve completed assignee read access,
-- record transfer as one transfer event plus a new assignment event,
-- and require reasons for due-date changes.

begin;

create or replace function private.can_access_attp_dossier(p_dossier_id uuid)
returns boolean
language sql stable security definer set search_path = ''
as $function$
  select auth.uid() is not null
    and private.is_active_attp_staff(auth.uid())
    and exists (
      select 1 from public.attp_dossiers d
      where d.id = p_dossier_id
        and (
          d.created_by = auth.uid()
          or exists (select 1 from public.user_roles ur where ur.user_id = auth.uid() and ur.role_code in ('LANH_DAO','QUAN_TRI'))
          or exists (select 1 from public.attp_dossier_assignments a
                     where a.dossier_id = d.id and a.assignee_user_id = auth.uid()
                       and a.assignment_status in ('ACTIVE','COMPLETED'))
        )
    );
$function$;

create or replace function public.assign_attp_dossier(
  p_dossier_id uuid, p_assignee_user_id uuid, p_assignment_type text default 'CHU_TRI',
  p_due_at timestamptz default null, p_note text default null
)
returns uuid language plpgsql security definer set search_path = ''
as $function$
declare
  v_actor uuid := auth.uid();
  v_assignment_id uuid;
  v_previous record;
begin
  if v_actor is null or not private.is_active_attp_staff(v_actor) then
    raise exception 'Tài khoản không đủ điều kiện thực hiện phân công' using errcode = '42501';
  end if;
  if not exists (select 1 from public.user_roles ur where ur.user_id = v_actor and ur.role_code in ('LANH_DAO','QUAN_TRI')) then
    raise exception 'Chỉ lãnh đạo hoặc quản trị viên được phân công hồ sơ' using errcode = '42501';
  end if;
  if p_assignment_type not in ('CHU_TRI','PHOI_HOP') then
    raise exception 'Loại phân công không hợp lệ' using errcode = '22023';
  end if;
  if not exists (select 1 from public.attp_dossiers d where d.id = p_dossier_id) then
    raise exception 'Không tìm thấy hồ sơ' using errcode = 'P0002';
  end if;
  if not exists (
    select 1 from public.app_users au join public.user_roles ur on ur.user_id = au.user_id
    where au.user_id = p_assignee_user_id and au.is_active = true and ur.role_code = 'CONG_CHUC'
  ) then
    raise exception 'Người được phân công phải là công chức đang hoạt động' using errcode = '22023';
  end if;

  if p_assignment_type = 'CHU_TRI' then
    select a.* into v_previous from public.attp_dossier_assignments a
    where a.dossier_id = p_dossier_id and a.assignment_type = 'CHU_TRI'
      and a.assignment_status = 'ACTIVE' for update;
    if found then
      if v_previous.assignee_user_id = p_assignee_user_id then
        raise exception 'Công chức này đang là người chủ trì của hồ sơ' using errcode = '23505';
      end if;
      update public.attp_dossier_assignments
      set assignment_status = 'REVOKED', revoked_at = clock_timestamp(), updated_at = clock_timestamp()
      where id = v_previous.id;
      insert into public.attp_dossier_assignment_events
        (dossier_id, assignment_id, actor_user_id, action_code, assignment_type, from_user_id, to_user_id, due_at, reason)
      values (p_dossier_id, v_previous.id, v_actor, 'TRANSFER', 'CHU_TRI',
              v_previous.assignee_user_id, p_assignee_user_id, p_due_at, nullif(trim(p_note), ''));
    end if;
  end if;

  insert into public.attp_dossier_assignments
    (dossier_id, assignee_user_id, assignment_type, assigned_by_user_id, due_at, note)
  values (p_dossier_id, p_assignee_user_id, p_assignment_type, v_actor, p_due_at, nullif(trim(p_note), ''))
  returning id into v_assignment_id;

  insert into public.attp_dossier_assignment_events
    (dossier_id, assignment_id, actor_user_id, action_code, assignment_type, from_user_id, to_user_id, due_at, reason)
  values (p_dossier_id, v_assignment_id, v_actor, 'ASSIGN', p_assignment_type,
          null, p_assignee_user_id, p_due_at, nullif(trim(p_note), ''));
  return v_assignment_id;
end;
$function$;

create or replace function public.change_attp_assignment_due_date(
  p_assignment_id uuid, p_due_at timestamptz, p_reason text
)
returns void language plpgsql security definer set search_path = ''
as $function$
declare
  v_actor uuid := auth.uid();
  v_assignment public.attp_dossier_assignments%rowtype;
begin
  if v_actor is null or not private.is_active_attp_staff(v_actor) then
    raise exception 'Tài khoản không đủ điều kiện thay đổi hạn xử lý' using errcode = '42501';
  end if;
  if not exists (select 1 from public.user_roles ur where ur.user_id = v_actor and ur.role_code in ('LANH_DAO','QUAN_TRI')) then
    raise exception 'Chỉ lãnh đạo hoặc quản trị viên được thay đổi hạn xử lý' using errcode = '42501';
  end if;
  if nullif(trim(p_reason), '') is null then
    raise exception 'Phải ghi rõ lý do thay đổi hạn xử lý' using errcode = '22023';
  end if;
  select * into v_assignment from public.attp_dossier_assignments where id = p_assignment_id for update;
  if not found then raise exception 'Không tìm thấy nhiệm vụ' using errcode = 'P0002'; end if;
  if v_assignment.assignment_status <> 'ACTIVE' then
    raise exception 'Chỉ được thay đổi hạn của nhiệm vụ đang hoạt động' using errcode = '22023';
  end if;
  update public.attp_dossier_assignments set due_at = p_due_at, updated_at = clock_timestamp()
  where id = p_assignment_id;
  insert into public.attp_dossier_assignment_events
    (dossier_id, assignment_id, actor_user_id, action_code, assignment_type, from_user_id, to_user_id, due_at, reason, metadata)
  values (v_assignment.dossier_id, v_assignment.id, v_actor, 'DUE_DATE_CHANGED',
          v_assignment.assignment_type, v_assignment.assignee_user_id, v_assignment.assignee_user_id,
          p_due_at, trim(p_reason), jsonb_build_object('previous_due_at', v_assignment.due_at));
end;
$function$;

revoke all on function public.change_attp_assignment_due_date(uuid,timestamptz,text) from public, anon;
grant execute on function public.change_attp_assignment_due_date(uuid,timestamptz,text) to authenticated;

commit;
