-- Correct default privileges observed after applying the initial audit migration.
-- The service role is intentionally read-only for the audit log.
revoke all on table public.attp_audit_events from public, anon, authenticated, service_role;
grant select on table public.attp_audit_events to service_role;
