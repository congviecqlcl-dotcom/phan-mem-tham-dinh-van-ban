-- REVIEW ONLY — NOT A SUPABASE MIGRATION.
-- Do not execute until the pre-application checks in
-- docs/security/ATTP-database-hardening-review.md are complete.
--
-- Confirmed defect:
--   authenticated cannot EXECUTE public.has_app_role(text[]).
--   Calling it under SET LOCAL ROLE authenticated returned SQLSTATE 42501.
--
-- The helper is SECURITY DEFINER because it checks protected role/profile
-- tables from RLS expressions. Keep that design only with the narrow
-- boolean-only implementation already inspected and the hardened search path.

BEGIN;

-- Keep the helper unavailable to unauthenticated callers.
REVOKE EXECUTE ON FUNCTION public.has_app_role(text[]) FROM PUBLIC, anon;

-- Restore the missing permission required by existing authenticated RLS policies.
GRANT EXECUTE ON FUNCTION public.has_app_role(text[]) TO authenticated;

-- The function body schema-qualifies every relation and auth.uid().
-- An empty search_path prevents object-shadowing through search_path.
ALTER FUNCTION public.has_app_role(text[]) SET search_path = '';

-- Remove the unnecessary anon access to the only inspected public sequence.
-- Keep authenticated USAGE temporarily because the future audit insert path has not been tested.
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
--   * existing sequence grants (including audit_events_id_seq).
--   * supabase_admin default privileges (platform-managed).
--   * record_finding_support_link_review(...) permissions or implementation.
--
-- Post-application verification (run separately):
-- 1. authenticated can execute public.has_app_role(text[]).
-- 2. anon cannot execute the helper.
-- 3. The helper returns the expected result for an active staff test user,
--    an inactive user, a user with no role, and a user with an unrelated role.
-- 4. Existing RLS policies that call the helper no longer fail with 42501.
-- 5. A newly created test function is not executable by PUBLIC/anon/authenticated
--    until explicitly granted.
-- 6. anon has no USAGE/SELECT/UPDATE on audit_events_id_seq; authenticated USAGE remains until its insert path is verified.
-- 7. A newly created test sequence is not usable by anon/authenticated until explicitly granted.
-- 8. Re-run Security Advisor and application regression tests.
