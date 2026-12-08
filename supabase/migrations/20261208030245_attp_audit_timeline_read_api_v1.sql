-- D2b: authorization-checked read RPCs for dossier assignments and audit timeline.
-- Audit events remain inaccessible directly through the Data API.

begin;

create or replace function public.get_attp_dossier_audit_timeline(
  p_dossier_id uuid, p_before timestamptz default null, p_limit integer default 50
)
returns table (
  event_id bigint, occurred_at timestamptz, actor_user_id uuid,
  actor_display_name text, actor_roles text[], actor_source text,
  event_type text, entity_table text, entity_id text, operation text, changed_fields text[]
)
language plpgsql stable security definer set search_path = ''
as $function$
begin
  if auth.uid() is null or not private.can_access_attp_dossier(p_dossier_id) then
    raise exception 'Không có quyền xem lịch sử hồ sơ này' using errcode = '42501';
  end if;
  if p_limit is null or p_limit < 1 or p_limit > 100 then
    raise exception 'Số bản ghi mỗi trang phải từ 1 đến 100' using errcode = '22023';
  end if;
  return query
  select e.id, e.occurred_at, e.actor_user_id, au.display_name, e.actor_roles,
         e.actor_source, e.event_type, e.entity_table, e.entity_id, e.operation, e.changed_fields
  from public.attp_audit_events e
  left join public.app_users au on au.user_id = e.actor_user_id
  where e.dossier_id = p_dossier_id
    and (p_before is null or e.occurred_at < p_before)
  order by e.occurred_at desc, e.id desc
  limit p_limit;
end;
$function$;

create or replace function public.get_attp_dossier_assignments(p_dossier_id uuid)
returns table (
  assignment_id uuid, assignment_type text, assignment_status text,
  assignee_user_id uuid, assignee_display_name text,
  assigned_by_user_id uuid, assigned_by_display_name text,
  assigned_at timestamptz, accepted_at timestamptz, due_at timestamptz,
  completed_at timestamptz, revoked_at timestamptz, note text
)
language plpgsql stable security definer set search_path = ''
as $function$
begin
  if auth.uid() is null or not private.can_access_attp_dossier(p_dossier_id) then
    raise exception 'Không có quyền xem phân công hồ sơ này' using errcode = '42501';
  end if;
  return query
  select a.id, a.assignment_type, a.assignment_status,
         a.assignee_user_id, assignee.display_name,
         a.assigned_by_user_id, assigner.display_name,
         a.assigned_at, a.accepted_at, a.due_at, a.completed_at, a.revoked_at, a.note
  from public.attp_dossier_assignments a
  left join public.app_users assignee on assignee.user_id = a.assignee_user_id
  left join public.app_users assigner on assigner.user_id = a.assigned_by_user_id
  where a.dossier_id = p_dossier_id
  order by a.assigned_at desc, a.id desc;
end;
$function$;

create or replace function public.get_attp_dossier_assignment_events(p_dossier_id uuid)
returns table (
  event_id bigint, occurred_at timestamptz,
  actor_user_id uuid, actor_display_name text,
  action_code text, assignment_type text,
  from_user_id uuid, from_display_name text,
  to_user_id uuid, to_display_name text,
  due_at timestamptz, reason text
)
language plpgsql stable security definer set search_path = ''
as $function$
begin
  if auth.uid() is null or not private.can_access_attp_dossier(p_dossier_id) then
    raise exception 'Không có quyền xem lịch sử phân công hồ sơ này' using errcode = '42501';
  end if;
  return query
  select e.id, e.occurred_at, e.actor_user_id, actor.display_name,
         e.action_code, e.assignment_type,
         e.from_user_id, source_user.display_name,
         e.to_user_id, target_user.display_name,
         e.due_at, e.reason
  from public.attp_dossier_assignment_events e
  left join public.app_users actor on actor.user_id = e.actor_user_id
  left join public.app_users source_user on source_user.user_id = e.from_user_id
  left join public.app_users target_user on target_user.user_id = e.to_user_id
  where e.dossier_id = p_dossier_id
  order by e.occurred_at desc, e.id desc;
end;
$function$;

revoke all on function public.get_attp_dossier_audit_timeline(uuid,timestamptz,integer) from public, anon;
revoke all on function public.get_attp_dossier_assignments(uuid) from public, anon;
revoke all on function public.get_attp_dossier_assignment_events(uuid) from public, anon;
grant execute on function public.get_attp_dossier_audit_timeline(uuid,timestamptz,integer) to authenticated;
grant execute on function public.get_attp_dossier_assignments(uuid) to authenticated;
grant execute on function public.get_attp_dossier_assignment_events(uuid) to authenticated;

commit;
