-- REVIEW ONLY — NOT A SUPABASE MIGRATION.
-- Do not execute until the pre-application checks in
-- docs/security/ATTP-database-hardening-review.md are complete.
--
-- V1 scope decision:
--   * V2 does not use cases/assessment_*, finding_support_links or audit_events.
--   * Do NOT grant authenticated EXECUTE on has_app_role() merely to activate
--     59 legacy RLS policies. Those tables remain outside V1 client access.
--   * If a future approved workflow integrates those tables, create a separate
--     RPC/helper proposal and test it with real JWTs.
--
-- Current catalog:
--   * has_app_role is SECURITY DEFINER, search_path=public.
--   * EXECUTE is currently held by postgres/service_role only.
--   * anon and authenticated should remain unable to execute it in V1.
--   * postgres default ACL in public grants broad rights on future tables,
--     sequences and functions to anon/authenticated.

BEGIN;

-- Keep legacy helper inaccessible to all client roles in V1.
REVOKE EXECUTE ON FUNCTION public.has_app_role(text[]) FROM PUBLIC, anon, authenticated;

-- These legacy storage-factor RPCs have no V2 route/UI and their target tables
-- are outside V1. Remove unnecessary client EXECUTE surface; keep service_role
-- unchanged for any explicitly approved server-side maintenance path.
REVOKE EXECUTE ON FUNCTION public.propose_storage_factor_result(uuid, text, text, uuid[], uuid) FROM anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.approve_storage_factor_transition(uuid) FROM anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.apply_approved_storage_factor_transition(uuid) FROM anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.refresh_lot_balance_assessment(uuid) FROM anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.refresh_traceability_chain_gate(uuid) FROM anon, authenticated;

-- Harden the SECURITY DEFINER helper in case a privileged server-side
-- maintenance path uses it. All referenced relations/functions must remain
-- schema-qualified; re-review the function body before applying.
ALTER FUNCTION public.has_app_role(text[]) SET search_path = '';

-- Remove unnecessary anonymous access to the only inspected public sequence.
-- Preserve authenticated USAGE temporarily until the audit insertion path is
-- designed and tested; this sequence is not used by current V2 UI code.
REVOKE ALL PRIVILEGES ON SEQUENCE public.audit_events_id_seq FROM anon;

-- Tighten future objects created by postgres in public.
-- Existing objects are not changed by ALTER DEFAULT PRIVILEGES.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
    REVOKE ALL ON TABLES FROM anon, authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
    REVOKE ALL ON FUNCTIONS FROM anon, authenticated;

-- New sequences must not inherit client privileges. Any required sequence
-- access must be granted explicitly in the migration that creates the feature.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
    REVOKE ALL ON SEQUENCES FROM anon, authenticated;

-- PostgreSQL grants EXECUTE on new functions to PUBLIC by default.
-- This global change affects functions created by postgres in every schema.
-- Future functions used by RLS, RPC, or application code must receive
-- explicit EXECUTE grants in their creating migration.
ALTER DEFAULT PRIVILEGES FOR ROLE postgres
    REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC;

COMMIT;

-- Deliberately not changed:
--   * service_role grants.
--   * authenticated USAGE on audit_events_id_seq.
--   * supabase_admin default privileges (platform-managed).
--   * record_finding_support_link_review(...) permissions or implementation.
--   * EXECUTE grants for any future V1 RPC; none is approved by this draft.
--
-- Post-application verification (run separately in an isolated test project):
-- 1. anon and authenticated cannot execute public.has_app_role(text[]) in V1.
-- 2. The helper search_path is empty; every referenced object is schema-qualified.
-- 3. anon/authenticated cannot EXECUTE the five unused legacy storage-factor RPCs.
-- 4. Authenticated has no GRANT on cases/assessment_*, findings, evidence_items,
--    finding_support_links or audit_events in the V1 client model.
-- 5. anon has no USAGE/SELECT/UPDATE on audit_events_id_seq; authenticated
--    USAGE remains until its insert path is explicitly designed and tested.
-- 6. A newly created test table/view, function and sequence has no client
--    privileges until explicitly granted.
-- 7. Existing Auth hooks and server-side service_role routes still function.
-- 8. Re-run Security Advisor and application regression tests.
