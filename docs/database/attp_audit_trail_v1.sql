-- DocuGuard AI - ATTP audit trail V1
-- Applied to Supabase DEV as migration version 20261207100701. Do not reapply manually; reconcile with the canonical migration archive before Production.
-- Captures metadata/field names only; never stores document text, OCR content, tokens, or before/after values.

begin;

create schema if not exists private;
revoke all on schema private from public, anon, authenticated;

create table if not exists public.attp_audit_events (
  id bigint generated always as identity primary key,
  actor_user_id uuid,
  actor_roles text[] not null default '{}'::text[],
  actor_source text not null check (actor_source in ('USER_JWT', 'SERVICE_OR_SYSTEM')),
  event_type text not null,
  entity_table text not null,
  entity_id text,
  dossier_id uuid,
  operation text not null check (operation in ('INSERT', 'UPDATE', 'DELETE')),
  changed_fields text[] not null default '{}'::text[],
  metadata jsonb not null default '{}'::jsonb,
  occurred_at timestamptz not null default clock_timestamp()
);

comment on table public.attp_audit_events is
  'Append-only application audit trail for ATTP dossier data. Stores actor, event metadata and changed field names only; no document content or secrets.';
comment on column public.attp_audit_events.actor_user_id is
  'UUID from auth.uid() at the time of the database operation; intentionally has no FK so account deletion cannot erase attribution.';
comment on column public.attp_audit_events.actor_roles is
  'Application roles observed at event time; historical snapshot, not an authorization source.';
comment on column public.attp_audit_events.changed_fields is
  'Names of changed columns only. Values are deliberately not recorded.';
comment on column public.attp_audit_events.metadata is
  'Non-sensitive technical metadata only. Never put document text, OCR output, tokens, secrets or personal data here.';

create index if not exists attp_audit_events_dossier_time_idx
  on public.attp_audit_events (dossier_id, occurred_at desc);
create index if not exists attp_audit_events_actor_time_idx
  on public.attp_audit_events (actor_user_id, occurred_at desc);
create index if not exists attp_audit_events_entity_idx
  on public.attp_audit_events (entity_table, entity_id, occurred_at desc);

alter table public.attp_audit_events enable row level security;
revoke all on table public.attp_audit_events from public, anon, authenticated, service_role;
grant select on table public.attp_audit_events to service_role;

create or replace function private.capture_attp_audit_event()
returns trigger
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_old jsonb;
  v_new jsonb;
  v_row jsonb;
  v_actor uuid;
  v_actor_roles text[] := array[]::text[];
  v_dossier_id uuid;
  v_entity_id text;
  v_changed_fields text[] := array[]::text[];
  v_key text;
begin
  v_actor := auth.uid();

  if tg_op = 'DELETE' then
    v_old := to_jsonb(old);
    v_row := v_old;
  elsif tg_op = 'UPDATE' then
    v_old := to_jsonb(old);
    v_new := to_jsonb(new);
    v_row := v_new;
  else
    v_new := to_jsonb(new);
    v_row := v_new;
  end if;

  if v_actor is not null then
    select coalesce(array_agg(ur.role_code order by ur.role_code), array[]::text[])
      into v_actor_roles
      from public.user_roles as ur
      where ur.user_id = v_actor;
  end if;

  if tg_table_name = 'attp_dossiers' then
    v_dossier_id := nullif(v_row ->> 'id', '')::uuid;
  else
    v_dossier_id := nullif(v_row ->> 'dossier_id', '')::uuid;
  end if;

  if tg_table_name = 'attp_dossier_document_links' then
    v_entity_id := concat_ws(':', v_row ->> 'document_id', v_row ->> 'checklist_item_id');
  else
    v_entity_id := coalesce(v_row ->> 'id', v_row ->> 'document_id', v_row ->> 'checklist_item_id', v_row ->> 'dossier_id');
  end if;

  if tg_op = 'UPDATE' then
    for v_key in select jsonb_object_keys(v_new)
    loop
      if v_key not in ('updated_at') and (v_new -> v_key) is distinct from (v_old -> v_key) then
        v_changed_fields := array_append(v_changed_fields, v_key);
      end if;
    end loop;
  else
    select coalesce(array_agg(k order by k), array[]::text[])
      into v_changed_fields
      from jsonb_object_keys(v_row) as keys(k)
      where k not in ('created_at', 'updated_at');
  end if;

  insert into public.attp_audit_events (
    actor_user_id, actor_roles, actor_source, event_type,
    entity_table, entity_id, dossier_id, operation, changed_fields, metadata
  ) values (
    v_actor,
    v_actor_roles,
    case when v_actor is null then 'SERVICE_OR_SYSTEM' else 'USER_JWT' end,
    tg_table_name || '.' || lower(tg_op),
    tg_table_name,
    v_entity_id,
    v_dossier_id,
    tg_op,
    v_changed_fields,
    jsonb_build_object('capture', 'database_trigger', 'schema_version', 1)
  );

  if tg_op = 'DELETE' then
    return old;
  end if;
  return new;
end;
$function$;

revoke all on function private.capture_attp_audit_event() from public, anon, authenticated, service_role;

create or replace function private.reject_attp_audit_event_mutation()
returns trigger
language plpgsql
set search_path = ''
as $function$
begin
  raise exception 'attp_audit_events is append-only; UPDATE and DELETE are prohibited';
end;
$function$;

revoke all on function private.reject_attp_audit_event_mutation() from public, anon, authenticated, service_role;

drop trigger if exists attp_audit_events_no_mutation on public.attp_audit_events;
create trigger attp_audit_events_no_mutation
before update or delete on public.attp_audit_events
for each row execute function private.reject_attp_audit_event_mutation();

do $block$
declare
  v_table text;
  v_tables text[] := array[
    'attp_dossiers',
    'attp_dossier_documents',
    'attp_dossier_checklist_items',
    'attp_dossier_document_links',
    'finding_support_link_review_events',
    'storage_factor_review_transition_log',
    'cases',
    'case_versions',
    'assessment_runs',
    'assessment_rule_runs',
    'findings',
    'evidence_items',
    'finding_support_links'
  ];
begin
  foreach v_table in array v_tables
  loop
    if to_regclass(format('public.%I', v_table)) is not null then
      execute format('drop trigger if exists attp_audit_capture on public.%I', v_table);
      execute format(
        'create trigger attp_audit_capture after insert or update or delete on public.%I for each row execute function private.capture_attp_audit_event()',
        v_table
      );
    end if;
  end loop;
end;
$block$;

commit;
