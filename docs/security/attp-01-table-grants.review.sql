-- REVIEW ONLY — NOT A SUPABASE MIGRATION.
-- Do not execute until the pre-application checks in
-- docs/security/ATTP-database-hardening-review.md are complete.
--
-- Intended effect based on the verified V2 code paths:
--   * anon: no direct table/view privileges in public.
--   * authenticated: only the SELECT and DML privileges currently used
--     by the V2 UI/auth middleware, not all policy-backed legacy features.
--   * service_role: untouched.
--
-- Verified V2 public-table access paths:
--   * Auth middleware: SELECT app_users, user_roles using the user's JWT.
--   * AttpDossierReview UI: SELECT/INSERT attp_dossiers.
--   * AttpDossierReview UI: SELECT/INSERT/PATCH attp_dossier_documents
--     (PATCH is_removed=true for soft removal).
--   * AttpDossierReview UI: SELECT/INSERT attp_dossier_checklist_items.
--   * AttpDossierReview UI: SELECT/INSERT/DELETE attp_dossier_document_links.
--   * No V2 code path found for direct CRUD on cases/assessment_*, audit_events,
--     finding_support_links, or the other legacy public tables.
--
-- This is a static source-to-catalog mapping, not an end-to-end test.
-- Re-audit source paths and policies before applying.
-- IMPORTANT: do not grant DELETE on document links or UPDATE for soft-remove
-- until database audit triggers/events record those actions atomically.
-- If audit is not ready, keep these UI actions disabled or change them to a
-- non-destructive state transition before applying this grant set.

BEGIN;

-- Remove broad public-client table/view grants.
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM anon;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM authenticated;

-- Auth middleware needs to verify the current user's active profile and roles.
GRANT SELECT ON TABLE
    public.app_users,
    public.user_roles
TO authenticated;

-- V2 dossier UI: read current dossiers, documents, checklist and links.
GRANT SELECT ON TABLE
    public.attp_dossiers,
    public.attp_dossier_documents,
    public.attp_dossier_checklist_items,
    public.attp_dossier_document_links
TO authenticated;

-- V2 dossier UI: create dossier, document metadata, checklist and links.
GRANT INSERT ON TABLE
    public.attp_dossiers,
    public.attp_dossier_documents,
    public.attp_dossier_checklist_items,
    public.attp_dossier_document_links
TO authenticated;

-- V2 dossier UI: soft-remove document metadata via PATCH is_removed=true.
GRANT UPDATE ON TABLE
    public.attp_dossier_documents
TO authenticated;

-- V2 dossier UI: remove/rebuild document-checklist links.
GRANT DELETE ON TABLE
    public.attp_dossier_document_links
TO authenticated;

COMMIT;

-- Post-application verification (run separately in an isolated test project):
-- 1. anon has no table/view privileges in public.
-- 2. authenticated SELECT is limited to the six listed tables.
-- 3. authenticated INSERT is limited to the four listed attp_* tables.
-- 4. authenticated UPDATE is limited to attp_dossier_documents.
-- 5. authenticated DELETE is limited to attp_dossier_document_links.
-- 6. authenticated has no TRUNCATE, REFERENCES, or TRIGGER on public tables.
-- 7. service_role grants remain unchanged.
-- 8. Existing RLS remains enabled; all 64 public tables must still have RLS.
-- 9. Cases/assessment_*, audit_events and finding_support_links are not granted
--    to authenticated until an actual V2 route/UI and test plan require them.
-- 10. Verify auth middleware and every dossier UI operation using JWTs.
-- 11. Verify audit event is written for document soft-remove and link DELETE;
--     otherwise do not grant those write privileges.
