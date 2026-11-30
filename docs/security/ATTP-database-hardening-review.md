# ATTP database hardening — review only

**Status:** Draft for human review. These SQL files are not Supabase migrations and have not been executed.

**Repository:** `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`  
**Review branch:** `safety-review/attp-audit-hardening`  
**Supabase project:** `cong-chuc-tham-dinh-attp-dev` (`nresxqsvdhzqoetsvhhr`)  
**Scope:** least-privilege table grants, the `has_app_role(text[])` helper, and PostgreSQL default privileges.

## 1. Verified observations

Read-only inspection of the connected Supabase database found:

- 64 public tables; RLS is enabled on all 64.
- 64 SELECT policies, all targeted to `authenticated`.
- Write policies: 5 INSERT, 3 UPDATE, and 1 DELETE. All are targeted to `authenticated`.
- The write-policy tables are:
  - INSERT: `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links`, `finding_support_links`.
  - UPDATE: `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`.
  - DELETE: `attp_dossier_document_links`.
- No table-level privileges were found granted to PostgreSQL `PUBLIC` on the inspected public tables.
- All six public views inspected use `security_invoker = true`.
- The function `public.has_app_role(text[])` is SECURITY DEFINER, owned by `postgres`, and uses `search_path = public`. Its body schema-qualifies `public.user_roles`, `public.app_users`, and `auth.uid()`.
- The function currently has EXECUTE for `postgres` and `service_role`, but not for `authenticated`.
- A transaction-scoped test using `SET LOCAL ROLE authenticated` to invoke the helper failed with SQLSTATE `42501`: permission denied for function `has_app_role`. This is a confirmed defect affecting any RLS policy that invokes this helper.
- The Supabase Security Advisor currently reports one warning: leaked-password protection is disabled.

## 2. Important interpretation of broad grants

The database ACL inspection found excessive direct privileges on `anon` and `authenticated`, including TRUNCATE on many tables. This is a least-privilege configuration problem.

Do **not** describe those TRUNCATE grants as a demonstrated public REST exploit. Supabase's Data API exposes ordinary table operations subject to grants and RLS; `anon` and `authenticated` do not authenticate as direct PostgreSQL connections, and TRUNCATE is not an ordinary PostgREST table operation. The practical objective here is to remove unnecessary database privileges and reduce the impact of future mistakes.

## 3. Migration draft boundaries

- Draft 01 revokes all table/view privileges from `anon`; resets `authenticated` to SELECT plus only the existing INSERT/UPDATE/DELETE operations evidenced by current RLS policies.
- Draft 02 grants `authenticated` EXECUTE on `has_app_role(text[])`, pins its search path to the empty string (all referenced objects are schema-qualified), and tightens default privileges for objects created by `postgres`.
- `service_role` privileges are not changed.
- Existing sequence privileges are not changed in this pass. The `audit_events_id_seq` is an identity sequence; preserve current authenticated behavior until a dedicated insert-path test confirms whether it is needed.
- Do not attempt to alter default privileges for Supabase's internal `supabase_admin` role. Supabase documents these as platform-managed; the supported customer-side default-privilege controls target `postgres`.
- Revoking default function EXECUTE from PostgreSQL `PUBLIC` is a global change for functions created by `postgres`; every future function intended for Data API/RLS use must receive an explicit grant. Review all application and Auth hooks before applying.
- The database currently reports 47 migration records, but the expected `supabase/migrations` source directory was not found on this review branch. These files therefore remain review drafts, not migration-history entries.

## 4. Required pre-application checks

1. Compare the full current repository tree and local Supabase migration sources with the 47 remote migration records.
2. Confirm all application read/write paths against the privilege matrix.
3. Confirm whether any `postgres`-owned functions created by migrations rely on default EXECUTE grants.
4. Test the helper as `authenticated`; it must execute and return the correct role result without exposing role-table rows.
5. Test each listed INSERT/UPDATE/DELETE path, plus denied writes to every other table.
6. Test the audit-event insert path before any future sequence privilege change.
7. Run Supabase Security Advisor and regression tests after applying in a non-production environment.

## 5. Explicit non-actions

No SQL in this review package has been executed. No Supabase schema, RLS policy, Storage object, data row, GitHub default branch, PR merge, Vercel deployment, or Production resource has been changed by these drafts.
