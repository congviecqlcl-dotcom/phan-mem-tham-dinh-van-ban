-- REVIEW ONLY — NOT A SUPABASE MIGRATION.
-- Do not execute until the pre-application checks in
-- docs/security/ATTP-database-hardening-review.md are complete.
--
-- Intended effect:
--   * anon: no direct table/view privileges in public.
--   * authenticated: SELECT on all current public tables/views,
--     plus only the currently policy-backed INSERT/UPDATE/DELETE paths.
--   * service_role: untouched.
--   * sequence privileges are handled separately in draft 02; this file does not claim to remove anon sequence access.
--
-- This uses the current observed policy inventory (64 SELECT policies,
-- 5 INSERT, 3 UPDATE, 1 DELETE). Re-audit policies before applying.

BEGIN;

-- Remove the unnecessary public-client table/view grants.
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM anon;

-- Reset authenticated to a read baseline, then restore only evidenced writes.
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM authenticated;

-- All 64 current public tables have SELECT policies for authenticated.
-- The six views inspected are security_invoker=true and inherit base-table RLS.
GRANT SELECT ON ALL TABLES IN SCHEMA public TO authenticated;

-- INSERT policies currently present.
GRANT INSERT ON TABLE
    public.attp_dossiers,
    public.attp_dossier_documents,
    public.attp_dossier_checklist_items,
    public.attp_dossier_document_links,
    public.finding_support_links
TO authenticated;

-- UPDATE policies currently present.
GRANT UPDATE ON TABLE
    public.attp_dossiers,
    public.attp_dossier_documents,
    public.attp_dossier_checklist_items
TO authenticated;

-- DELETE policy currently present.
GRANT DELETE ON TABLE
    public.attp_dossier_document_links
TO authenticated;

COMMIT;

-- Post-application verification (run separately):
-- 1. anon must have no table privileges in public.
-- 2. authenticated must have SELECT on current public tables/views.
-- 3. authenticated must have INSERT only on the five listed tables,
--    UPDATE only on the three listed tables, and DELETE only on the one listed table.
-- 4. authenticated must not have TRUNCATE, REFERENCES, or TRIGGER on public tables.
-- 5. RLS must remain enabled on all 64 tables.
-- 6. service_role grants must be unchanged.
-- 7. This draft does not change sequence privileges; see draft 02 and its separate sequence checks.
