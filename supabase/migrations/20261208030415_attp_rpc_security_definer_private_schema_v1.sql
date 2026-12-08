-- Move privileged implementation behind the non-exposed private schema.
-- Public RPC entrypoints are SECURITY INVOKER wrappers with restricted EXECUTE grants.
begin;

alter function public.assign_attp_dossier(uuid,uuid,text,timestamptz,text) set schema private;
alter function public.accept_attp_dossier_assignment(uuid) set schema private;
alter function public.complete_attp_dossier_assignment(uuid,text) set schema private;
alter function public.revoke_attp_dossier_assignment(uuid,text) set schema private;
alter function public.change_attp_assignment_due_date(uuid,timestamptz,text) set schema private;
alter function public.get_attp_dossier_audit_timeline(uuid,timestamptz,integer) set schema private;
alter function public.get_attp_dossier_assignments(uuid) set schema private;
alter function public.get_attp_dossier_assignment_events(uuid) set schema private;

create function public.assign_attp_dossier(
  p_dossier_id uuid, p_assignee_user_id uuid, p_assignment_type text default 'CHU_TRI',
  p_due_at timestamptz default null, p_note text default null
) returns uuid language sql security invoker set search_path = ''
as $function$ select private.assign_attp_dossier($1,$2,$3,$4,$5); $function$;

create function public.accept_attp_dossier_assignment(p_assignment_id uuid)
returns void language sql security invoker set search_path = ''
as $function$ select private.accept_attp_dossier_assignment($1); $function$;

create function public.complete_attp_dossier_assignment(p_assignment_id uuid, p_note text default null)
returns void language sql security invoker set search_path = ''
as $function$ select private.complete_attp_dossier_assignment($1,$2); $function$;

create function public.revoke_attp_dossier_assignment(p_assignment_id uuid, p_reason text)
returns void language sql security invoker set search_path = ''
as $function$ select private.revoke_attp_dossier_assignment($1,$2); $function$;

create function public.change_attp_assignment_due_date(
  p_assignment_id uuid, p_due_at timestamptz, p_reason text
) returns void language sql security invoker set search_path = ''
as $function$ select private.change_attp_assignment_due_date($1,$2,$3); $function$;

create function public.get_attp_dossier_audit_timeline(
  p_dossier_id uuid, p_before timestamptz default null, p_limit integer default 50
)
returns table (
  event_id bigint, occurred_at timestamptz, actor_user_id uuid,
  actor_display_name text, actor_roles text[], actor_source text,
  event_type text, entity_table text, entity_id text, operation text, changed_fields text[]
)
language sql stable security invoker set search_path = ''
as $function$ select * from private.get_attp_dossier_audit_timeline($1,$2,$3); $function$;

create function public.get_attp_dossier_assignments(p_dossier_id uuid)
returns table (
  assignment_id uuid, assignment_type text, assignment_status text,
  assignee_user_id uuid, assignee_display_name text,
  assigned_by_user_id uuid, assigned_by_display_name text,
  assigned_at timestamptz, accepted_at timestamptz, due_at timestamptz,
  completed_at timestamptz, revoked_at timestamptz, note text
)
language sql stable security invoker set search_path = ''
as $function$ select * from private.get_attp_dossier_assignments($1); $function$;

create function public.get_attp_dossier_assignment_events(p_dossier_id uuid)
returns table (
  event_id bigint, occurred_at timestamptz,
  actor_user_id uuid, actor_display_name text,
  action_code text, assignment_type text,
  from_user_id uuid, from_display_name text,
  to_user_id uuid, to_display_name text,
  due_at timestamptz, reason text
)
language sql stable security invoker set search_path = ''
as $function$ select * from private.get_attp_dossier_assignment_events($1); $function$;

revoke all on function public.assign_attp_dossier(uuid,uuid,text,timestamptz,text) from public, anon;
revoke all on function public.accept_attp_dossier_assignment(uuid) from public, anon;
revoke all on function public.complete_attp_dossier_assignment(uuid,text) from public, anon;
revoke all on function public.revoke_attp_dossier_assignment(uuid,text) from public, anon;
revoke all on function public.change_attp_assignment_due_date(uuid,timestamptz,text) from public, anon;
revoke all on function public.get_attp_dossier_audit_timeline(uuid,timestamptz,integer) from public, anon;
revoke all on function public.get_attp_dossier_assignments(uuid) from public, anon;
revoke all on function public.get_attp_dossier_assignment_events(uuid) from public, anon;

grant execute on function public.assign_attp_dossier(uuid,uuid,text,timestamptz,text) to authenticated;
grant execute on function public.accept_attp_dossier_assignment(uuid) to authenticated;
grant execute on function public.complete_attp_dossier_assignment(uuid,text) to authenticated;
grant execute on function public.revoke_attp_dossier_assignment(uuid,text) to authenticated;
grant execute on function public.change_attp_assignment_due_date(uuid,timestamptz,text) to authenticated;
grant execute on function public.get_attp_dossier_audit_timeline(uuid,timestamptz,integer) to authenticated;
grant execute on function public.get_attp_dossier_assignments(uuid) to authenticated;
grant execute on function public.get_attp_dossier_assignment_events(uuid) to authenticated;

commit;
