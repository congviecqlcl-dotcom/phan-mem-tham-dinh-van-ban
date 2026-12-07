-- Non-destructive verification for attp_audit_trail_v1.
-- Run against a DEV database with at least one dossier and one app_user.
-- The functional probe is rolled back and leaves no checklist or audit row behind.

select
  (select relrowsecurity from pg_class where oid='public.attp_audit_events'::regclass) as audit_rls_enabled,
  has_table_privilege('anon', 'public.attp_audit_events', 'SELECT') as anon_can_select,
  has_table_privilege('authenticated', 'public.attp_audit_events', 'SELECT') as authenticated_can_select,
  has_table_privilege('service_role', 'public.attp_audit_events', 'SELECT') as service_role_can_select,
  has_table_privilege('service_role', 'public.attp_audit_events', 'INSERT') as service_role_can_insert,
  has_table_privilege('service_role', 'public.attp_audit_events', 'UPDATE') as service_role_can_update,
  has_table_privilege('service_role', 'public.attp_audit_events', 'DELETE') as service_role_can_delete;

select count(*) as capture_trigger_count
from pg_trigger t
join pg_class c on c.oid=t.tgrelid
join pg_namespace n on n.oid=c.relnamespace
where n.nspname='public' and t.tgname='attp_audit_capture' and not t.tgisinternal;

do $test$
declare
  v_dossier uuid;
  v_user uuid;
  v_checklist_id uuid;
  v_event_id bigint;
  v_sort_order integer;
  v_seen boolean;
  v_mutation_blocked boolean := false;
begin
  select id into v_dossier from public.attp_dossiers limit 1;
  select user_id into v_user from public.app_users limit 1;
  if v_dossier is null or v_user is null then
    raise exception 'AUDIT_TEST_FIXTURE_MISSING';
  end if;

  select coalesce(max(sort_order), 0) + 100000
    into v_sort_order
    from public.attp_dossier_checklist_items
    where dossier_id = v_dossier;

  perform set_config('request.jwt.claim.sub', v_user::text, true);
  perform set_config(
    'request.jwt.claims',
    jsonb_build_object('sub', v_user::text, 'role', 'authenticated')::text,
    true
  );

  begin
    insert into public.attp_dossier_checklist_items
      (dossier_id, group_label, requirement_label, is_required, sort_order, created_by)
    values
      (v_dossier, 'AUDIT_TEST', 'AUDIT_ROLLBACK_ONLY', false, v_sort_order, v_user)
    returning id into v_checklist_id;

    select exists (
      select 1 from public.attp_audit_events
      where entity_table = 'attp_dossier_checklist_items'
        and entity_id = v_checklist_id::text
        and operation = 'INSERT'
        and actor_user_id = v_user
        and actor_source = 'USER_JWT'
        and cardinality(actor_roles) > 0
        and changed_fields @> array['requirement_label']::text[]
    ) into v_seen;

    if not v_seen then
      raise exception 'AUDIT_TRIGGER_OR_ACTOR_ATTRIBUTION_FAILED';
    end if;

    insert into public.attp_audit_events
      (actor_source, event_type, entity_table, entity_id, operation, metadata)
    values
      ('SERVICE_OR_SYSTEM', 'AUDIT_TEST.synthetic', 'audit_test', 'rollback-only',
       'INSERT', jsonb_build_object('test', true))
    returning id into v_event_id;

    begin
      update public.attp_audit_events
      set event_type = 'tampered'
      where id = v_event_id;
    exception when others then
      if sqlerrm like '%append-only%' then
        v_mutation_blocked := true;
      else
        raise;
      end if;
    end;

    if not v_mutation_blocked then
      raise exception 'AUDIT_MUTATION_GUARD_DID_NOT_BLOCK_UPDATE';
    end if;

    raise exception 'AUDIT_TEST_ROLLBACK_SENTINEL';
  exception when others then
    if sqlerrm <> 'AUDIT_TEST_ROLLBACK_SENTINEL' then
      raise;
    end if;
  end;
end;
$test$;

-- Expected after the test: no synthetic test event is retained.
select count(*) as retained_audit_test_rows
from public.attp_audit_events
where entity_table = 'audit_test'
  and event_type = 'AUDIT_TEST.synthetic';
