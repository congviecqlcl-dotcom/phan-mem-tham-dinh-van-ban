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


---

## 6. Catalog refresh — grants, default ACL, sequences and FK coverage (04/12/2026)

Read-only queries against DEV project `nresxqsvdhzqoetsvhhr`. No privilege, policy, schema, or data changes were made.

### 6.1. Object-level grants

Current `information_schema.role_table_grants` snapshot on schema `public`:
- `anon`: 57 objects have DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE.
- `authenticated`: privileges are present on 63–70 objects depending on privilege; SELECT appears on 70 objects. Most objects have broad DML/TRUNCATE/REFERENCES/TRIGGER privileges.
- `service_role`: 70 objects have all queried privileges.

No direct grantee `PUBLIC` row was returned by the earlier public-table ACL inspection. This does not remove the risk from explicit `anon` and `authenticated` grants.

These are SQL object privileges, not proof that an unauthenticated REST request can bypass RLS. Keep the distinction explicit. Build a per-object allowlist from actual frontend/backend access paths before changing grants.

### 6.2. Column grants

`information_schema.column_privileges` returned 6,935 rows across 70 public objects (including effective column-level privileges inherited from table-level grants). This result should not be interpreted as 6,935 separately designed column grants. The table-level ACL is the dominant issue; if column-only grants are intended, isolate them from inherited privileges before drafting revokes.

### 6.3. Sequences

The inspected public sequence is `audit_events_id_seq`; `anon`, `authenticated` and `service_role` have USAGE according to `role_usage_grants`. Do not revoke authenticated access until the actual audit-event insert path and identity/sequence behavior have been tested. No sequence privilege was changed.

### 6.4. Default privileges

`pg_default_acl` currently shows for objects created by role `postgres` in schema `public`:
- New tables/views (`defaclobjtype='r'`): `anon` and `authenticated` receive broad `arwdDxtm` privileges.
- New sequences (`S`): `anon` and `authenticated` receive `rwU`.
- New functions (`f`): `anon` and `authenticated` receive EXECUTE.

This means the issue is not limited to existing objects: future objects created by `postgres` may inherit broad client privileges unless default ACLs are deliberately tightened. The existing SQL draft should be re-reviewed against all current functions and application paths before use.

Default ACL entries owned by `supabase_admin` also appear in platform schemas, including public. Do not alter platform-managed `supabase_admin` defaults as part of customer hardening without explicit Supabase-supported guidance. Scope any future change to the application-owned role/schema and test it in an isolated environment.

### 6.5. RLS flags

All public ordinary/partitioned tables returned by the exception query have RLS enabled; none of the queried tables has FORCE ROW LEVEL SECURITY enabled. Table owners and privileged roles may bypass ordinary RLS semantics; application paths must not rely on owner/service_role access as proof that JWT RLS is correct.

### 6.6. Foreign-key index coverage

A catalog comparison of all 98 public foreign keys against valid/ready indexes with a matching leading key sequence returned:
- 74 FKs with leading-index coverage.
- 24 FKs without a matching leading index.

The 24 uncovered public FKs are:

| Table | Foreign-key columns |
|---|---|
| `attp_dossier_checklist_items` | `created_by` |
| `attp_dossier_document_links` | `checklist_item_id, dossier_id` |
| `attp_dossier_document_links` | `created_by` |
| `attp_dossier_document_links` | `document_id, dossier_id` |
| `attp_dossier_documents` | `created_by` |
| `chain_gate_assessments` | `case_version_id` |
| `document_fact_comparisons` | `case_version_id` |
| `document_fact_comparisons` | `left_evidence_id` |
| `document_fact_comparisons` | `right_evidence_id` |
| `entity_resolution_candidates` | `resolved_by` |
| `finding_support_link_review_events` | `finding_support_link_id` |
| `finding_support_link_review_events` | `reviewer_user_id` |
| `finding_support_links` | `claim_id` |
| `finding_support_links` | `method_version_id` |
| `finding_support_links` | `rule_version_id` |
| `lot_balance_assessments` | `case_version_id` |
| `storage_factor_assessments` | `dimension_factor_id` |
| `storage_factor_evidence_reviews` | `supported_fact_id` |
| `storage_factor_review_decisions` | `supersedes_decision_id` |
| `storage_factor_review_transition_log` | `decision_record_id` |
| `temporal_checks` | `end_event_id` |
| `temporal_checks` | `start_event_id` |
| `traceability_consistency_checks` | `case_version_id` |
| `transaction_consistency_results` | `case_version_id` |

This count matches the 24 unindexed-FK Advisor finding. An index is not automatically required on every FK: decide based on delete/update behavior of the referenced row, join/filter workload, table size, write overhead and query plans. Composite FKs must be assessed as a whole; a composite index only covers the FK when its leading key order matches.

### 6.7. Index usage snapshot

Catalog public schema has 163 indexes; all are valid and ready. 95 are unique. At the statistics snapshot, 50 non-unique and 37 unique indexes have `idx_scan=0`. This is not a drop list. Unique/PK indexes must be preserved for integrity unless constraints are intentionally redesigned. Statistics reset time and workload window are not yet established.

### 6.8. Security Advisor

Current DEV Advisor result includes:
- Warning: leaked-password protection disabled.
- Info: 24 unindexed foreign keys.
- Info: 50 unused indexes.

No Auth setting or index has been changed. Any password-protection change requires a compatibility review, user communication and test plan; index changes require query-plan/workload evidence.


## 7. Review of existing SQL drafts after catalog refresh

The existing drafts were reviewed against the current catalog and refined without execution:
- `attp-01-table-grants.review.sql`: clarified that it changes table/view privileges only and does not claim to remove sequence access.
- `attp-02-helper-and-default-privileges.review.sql`: added a proposed revoke of the unnecessary `anon` access to `public.audit_events_id_seq`, preserves authenticated USAGE pending an audit-insert test, and tightens default privileges for future sequences created by `postgres` in `public`.

Remaining blockers before any application:
1. The `has_app_role` EXECUTE grant must be tested with real JWT contexts and the 59 dependent policies; do not apply based solely on a SQL-editor role test.
2. Test every current write path after table-grant reset, including all `attp_*` operations and finding_support_links; confirm views remain readable through security-invoker semantics.
3. Confirm whether the `audit_events` identity sequence is used by a future or hidden insert path; authenticated sequence USAGE is intentionally preserved in the draft until then.
4. Test default ACL behavior for newly created table, view, function and sequence in an isolated database branch; verify explicit grants required by Auth hooks and application RPC.
5. Reconcile function-level EXECUTE with the global default revoke from PUBLIC. Every future RPC/RLS helper/trigger function must receive explicit, reviewed grants.
6. The drafts remain review-only and must not be executed against DEV or Production without a separate test environment, rollback plan and explicit approval.
