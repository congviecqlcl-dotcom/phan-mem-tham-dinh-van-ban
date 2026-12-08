-- D2: assignment model, dossier authorization and Storage scope.
-- Applied to Supabase DEV project nresxqsvdhzqoetsvhhr.
-- No historical assignments are fabricated; existing dossier creators retain access.

begin;

create table if not exists public.attp_dossier_assignments (
  id uuid primary key default gen_random_uuid(),
  dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
  assignee_user_id uuid not null references public.app_users(user_id) on delete restrict,
  assignment_type text not null check (assignment_type in ('CHU_TRI','PHOI_HOP')),
  assignment_status text not null default 'ACTIVE' check (assignment_status in ('ACTIVE','COMPLETED','REVOKED')),
  assigned_by_user_id uuid not null,
  assigned_at timestamptz not null default clock_timestamp(),
  accepted_at timestamptz,
  due_at timestamptz,
  completed_at timestamptz,
  revoked_at timestamptz,
  note text,
  created_at timestamptz not null default clock_timestamp(),
  updated_at timestamptz not null default clock_timestamp(),
  check (assignee_user_id <> assigned_by_user_id or assignment_type = 'PHOI_HOP')
);

create unique index if not exists attp_one_active_primary_assignment_per_dossier
  on public.attp_dossier_assignments(dossier_id)
  where assignment_type = 'CHU_TRI' and assignment_status = 'ACTIVE';
create unique index if not exists attp_one_active_assignment_per_user_type
  on public.attp_dossier_assignments(dossier_id, assignee_user_id, assignment_type)
  where assignment_status = 'ACTIVE';
create index if not exists attp_assignments_assignee_status_idx
  on public.attp_dossier_assignments(assignee_user_id, assignment_status, due_at);
create index if not exists attp_assignments_dossier_status_idx
  on public.attp_dossier_assignments(dossier_id, assignment_status, assigned_at desc);

create table if not exists public.attp_dossier_assignment_events (
  id bigint generated always as identity primary key,
  dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
  assignment_id uuid references public.attp_dossier_assignments(id) on delete restrict,
  actor_user_id uuid,
  action_code text not null check (action_code in ('ASSIGN','TRANSFER','ACCEPT','COMPLETE','REVOKE','DUE_DATE_CHANGED')),
  assignment_type text not null check (assignment_type in ('CHU_TRI','PHOI_HOP')),
  from_user_id uuid,
  to_user_id uuid,
  due_at timestamptz,
  reason text,
  metadata jsonb not null default '{}'::jsonb,
  occurred_at timestamptz not null default clock_timestamp()
);
create index if not exists attp_assignment_events_dossier_time_idx
  on public.attp_dossier_assignment_events(dossier_id, occurred_at desc);

alter table public.attp_dossier_assignments enable row level security;
alter table public.attp_dossier_assignment_events enable row level security;
revoke all on table public.attp_dossier_assignments from public, anon, authenticated, service_role;
revoke all on table public.attp_dossier_assignment_events from public, anon, authenticated, service_role;

create or replace function private.is_active_attp_staff(p_user_id uuid)
returns boolean
language sql stable security definer set search_path = ''
as $function$
  select exists (
    select 1 from public.app_users au
    join public.user_roles ur on ur.user_id = au.user_id
    where au.user_id = p_user_id and au.is_active = true
      and ur.role_code in ('CONG_CHUC','LANH_DAO','QUAN_TRI')
  );
$function$;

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
                       and a.assignment_status = 'ACTIVE')
        )
    );
$function$;

create or replace function private.can_edit_attp_dossier(p_dossier_id uuid)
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
          or exists (select 1 from public.user_roles ur where ur.user_id = auth.uid() and ur.role_code = 'QUAN_TRI')
          or exists (select 1 from public.attp_dossier_assignments a
                     where a.dossier_id = d.id and a.assignee_user_id = auth.uid()
                       and a.assignment_status = 'ACTIVE')
        )
    );
$function$;

revoke all on function private.is_active_attp_staff(uuid) from public, anon, authenticated, service_role;
revoke all on function private.can_access_attp_dossier(uuid) from public, anon, authenticated, service_role;
revoke all on function private.can_edit_attp_dossier(uuid) from public, anon, authenticated, service_role;
grant usage on schema private to authenticated;
grant execute on function private.is_active_attp_staff(uuid) to authenticated;
grant execute on function private.can_access_attp_dossier(uuid) to authenticated;
grant execute on function private.can_edit_attp_dossier(uuid) to authenticated;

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
  v_action text := 'ASSIGN';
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
      v_action := 'TRANSFER';
    end if;
  end if;

  insert into public.attp_dossier_assignments
    (dossier_id, assignee_user_id, assignment_type, assigned_by_user_id, due_at, note)
  values (p_dossier_id, p_assignee_user_id, p_assignment_type, v_actor, p_due_at, nullif(trim(p_note), ''))
  returning id into v_assignment_id;

  insert into public.attp_dossier_assignment_events
    (dossier_id, assignment_id, actor_user_id, action_code, assignment_type, from_user_id, to_user_id, due_at, reason)
  values (p_dossier_id, v_assignment_id, v_actor, v_action, p_assignment_type,
          case when v_action = 'TRANSFER' then v_previous.assignee_user_id else null end,
          p_assignee_user_id, p_due_at, nullif(trim(p_note), ''));
  return v_assignment_id;
end;
$function$;

create or replace function public.accept_attp_dossier_assignment(p_assignment_id uuid)
returns void language plpgsql security definer set search_path = ''
as $function$
declare
  v_actor uuid := auth.uid();
  v_assignment public.attp_dossier_assignments%rowtype;
begin
  if v_actor is null or not private.is_active_attp_staff(v_actor) then
    raise exception 'Tài khoản không đủ điều kiện nhận việc' using errcode = '42501';
  end if;
  select * into v_assignment from public.attp_dossier_assignments where id = p_assignment_id for update;
  if not found then raise exception 'Không tìm thấy nhiệm vụ' using errcode = 'P0002'; end if;
  if v_assignment.assignee_user_id <> v_actor then
    raise exception 'Chỉ người được phân công mới được xác nhận nhận việc' using errcode = '42501';
  end if;
  if v_assignment.assignment_status <> 'ACTIVE' then
    raise exception 'Nhiệm vụ không còn ở trạng thái đang phân công' using errcode = '22023';
  end if;
  if v_assignment.accepted_at is not null then
    raise exception 'Nhiệm vụ đã được xác nhận nhận việc' using errcode = '23505';
  end if;
  update public.attp_dossier_assignments set accepted_at = clock_timestamp(), updated_at = clock_timestamp()
  where id = p_assignment_id;
  insert into public.attp_dossier_assignment_events
    (dossier_id, assignment_id, actor_user_id, action_code, assignment_type, from_user_id, to_user_id, due_at)
  values (v_assignment.dossier_id, v_assignment.id, v_actor, 'ACCEPT',
          v_assignment.assignment_type, v_actor, v_actor, v_assignment.due_at);
end;
$function$;

create or replace function public.complete_attp_dossier_assignment(p_assignment_id uuid, p_note text default null)
returns void language plpgsql security definer set search_path = ''
as $function$
declare
  v_actor uuid := auth.uid();
  v_assignment public.attp_dossier_assignments%rowtype;
begin
  if v_actor is null or not private.is_active_attp_staff(v_actor) then
    raise exception 'Tài khoản không đủ điều kiện hoàn thành nhiệm vụ' using errcode = '42501';
  end if;
  select * into v_assignment from public.attp_dossier_assignments where id = p_assignment_id for update;
  if not found then raise exception 'Không tìm thấy nhiệm vụ' using errcode = 'P0002'; end if;
  if v_assignment.assignee_user_id <> v_actor
     and not exists (select 1 from public.user_roles ur where ur.user_id = v_actor and ur.role_code in ('LANH_DAO','QUAN_TRI')) then
    raise exception 'Không có quyền hoàn thành nhiệm vụ này' using errcode = '42501';
  end if;
  if v_assignment.assignment_status <> 'ACTIVE' then
    raise exception 'Nhiệm vụ không còn ở trạng thái đang thực hiện' using errcode = '22023';
  end if;
  update public.attp_dossier_assignments
  set assignment_status = 'COMPLETED', completed_at = clock_timestamp(),
      updated_at = clock_timestamp(), note = coalesce(nullif(trim(p_note), ''), note)
  where id = p_assignment_id;
  insert into public.attp_dossier_assignment_events
    (dossier_id, assignment_id, actor_user_id, action_code, assignment_type, from_user_id, to_user_id, due_at, reason)
  values (v_assignment.dossier_id, v_assignment.id, v_actor, 'COMPLETE',
          v_assignment.assignment_type, v_assignment.assignee_user_id, v_assignment.assignee_user_id,
          v_assignment.due_at, nullif(trim(p_note), ''));
end;
$function$;

create or replace function public.revoke_attp_dossier_assignment(p_assignment_id uuid, p_reason text)
returns void language plpgsql security definer set search_path = ''
as $function$
declare
  v_actor uuid := auth.uid();
  v_assignment public.attp_dossier_assignments%rowtype;
begin
  if v_actor is null or not private.is_active_attp_staff(v_actor) then
    raise exception 'Tài khoản không đủ điều kiện thu hồi phân công' using errcode = '42501';
  end if;
  if not exists (select 1 from public.user_roles ur where ur.user_id = v_actor and ur.role_code in ('LANH_DAO','QUAN_TRI')) then
    raise exception 'Chỉ lãnh đạo hoặc quản trị viên được thu hồi phân công' using errcode = '42501';
  end if;
  if nullif(trim(p_reason), '') is null then
    raise exception 'Phải ghi rõ lý do thu hồi phân công' using errcode = '22023';
  end if;
  select * into v_assignment from public.attp_dossier_assignments where id = p_assignment_id for update;
  if not found then raise exception 'Không tìm thấy nhiệm vụ' using errcode = 'P0002'; end if;
  if v_assignment.assignment_status <> 'ACTIVE' then
    raise exception 'Chỉ được thu hồi phân công đang hoạt động' using errcode = '22023';
  end if;
  update public.attp_dossier_assignments
  set assignment_status = 'REVOKED', revoked_at = clock_timestamp(), updated_at = clock_timestamp()
  where id = p_assignment_id;
  insert into public.attp_dossier_assignment_events
    (dossier_id, assignment_id, actor_user_id, action_code, assignment_type, from_user_id, to_user_id, due_at, reason)
  values (v_assignment.dossier_id, v_assignment.id, v_actor, 'REVOKE',
          v_assignment.assignment_type, v_assignment.assignee_user_id, null,
          v_assignment.due_at, trim(p_reason));
end;
$function$;

revoke all on function public.assign_attp_dossier(uuid,uuid,text,timestamptz,text) from public, anon;
revoke all on function public.accept_attp_dossier_assignment(uuid) from public, anon;
revoke all on function public.complete_attp_dossier_assignment(uuid,text) from public, anon;
revoke all on function public.revoke_attp_dossier_assignment(uuid,text) from public, anon;
grant execute on function public.assign_attp_dossier(uuid,uuid,text,timestamptz,text) to authenticated;
grant execute on function public.accept_attp_dossier_assignment(uuid) to authenticated;
grant execute on function public.complete_attp_dossier_assignment(uuid,text) to authenticated;
grant execute on function public.revoke_attp_dossier_assignment(uuid,text) to authenticated;

drop policy if exists attp_dossiers_select on public.attp_dossiers;
create policy attp_dossiers_select on public.attp_dossiers
for select to authenticated using (private.can_access_attp_dossier(id));
drop policy if exists attp_dossiers_update on public.attp_dossiers;
create policy attp_dossiers_update on public.attp_dossiers
for update to authenticated
using (private.can_edit_attp_dossier(id)) with check (private.can_edit_attp_dossier(id));

drop policy if exists attp_documents_select on public.attp_dossier_documents;
drop policy if exists attp_documents_insert on public.attp_dossier_documents;
drop policy if exists attp_documents_update on public.attp_dossier_documents;
create policy attp_documents_select on public.attp_dossier_documents
for select to authenticated using (private.can_access_attp_dossier(dossier_id));
create policy attp_documents_insert on public.attp_dossier_documents
for insert to authenticated with check (created_by = auth.uid() and private.can_edit_attp_dossier(dossier_id));
create policy attp_documents_update on public.attp_dossier_documents
for update to authenticated
using (private.can_edit_attp_dossier(dossier_id)) with check (private.can_edit_attp_dossier(dossier_id));

drop policy if exists attp_staff_read_documents on storage.objects;
drop policy if exists attp_staff_upload_documents on storage.objects;
create policy attp_staff_read_documents on storage.objects
for select to authenticated using (
  bucket_id = 'attp-dossiers-private'
  and (storage.foldername(name))[1] ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
  and private.can_access_attp_dossier(((storage.foldername(name))[1])::uuid)
);
create policy attp_staff_upload_documents on storage.objects
for insert to authenticated with check (
  bucket_id = 'attp-dossiers-private'
  and (storage.foldername(name))[1] ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
  and private.can_edit_attp_dossier(((storage.foldername(name))[1])::uuid)
);

drop trigger if exists attp_audit_capture on public.attp_dossier_assignments;
create trigger attp_audit_capture after insert or update or delete on public.attp_dossier_assignments
for each row execute function private.capture_attp_audit_event();
drop trigger if exists attp_audit_capture on public.attp_dossier_assignment_events;
create trigger attp_audit_capture after insert or update or delete on public.attp_dossier_assignment_events
for each row execute function private.capture_attp_audit_event();

create or replace function private.reject_attp_assignment_event_mutation()
returns trigger language plpgsql set search_path = ''
as $function$
begin
  raise exception 'attp_dossier_assignment_events is append-only; UPDATE and DELETE are prohibited';
end;
$function$;
revoke all on function private.reject_attp_assignment_event_mutation() from public, anon, authenticated, service_role;
drop trigger if exists attp_assignment_events_no_mutation on public.attp_dossier_assignment_events;
create trigger attp_assignment_events_no_mutation
before update or delete on public.attp_dossier_assignment_events
for each row execute function private.reject_attp_assignment_event_mutation();

commit;
