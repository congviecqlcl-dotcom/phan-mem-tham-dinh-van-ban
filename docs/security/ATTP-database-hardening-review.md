# ATTP database hardening — review only

**Status:** Draft for human review. These SQL files are not Supabase migrations and have not been executed.

**Repository:** `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`  
**Review branch:** `safety-review/attp-audit-hardening`  
**Supabase project:** `cong-chuc-tham-dinh-attp-dev` (`nresxqsvdhzqoetsvhhr`)  
**Scope:** Auth/API, RLS, Storage, table/function/sequence grants, default ACL, audit trail, RPC compatibility, index/FK performance and V1 security test readiness.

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
- A transaction-scoped test using `SET LOCAL ROLE authenticated` to invoke the helper failed with SQLSTATE `42501`: permission denied for function `has_app_role`. This affects policies that invoke the helper. The 59 dependent policies are on the assessment/legacy model not used directly by current V2 routes; this is a pre-integration blocker, not a blocker for current `attp_*` CRUD.
- The Supabase Security Advisor currently reports one warning (leaked-password protection disabled) and two performance notices (24 unindexed foreign keys; 50 unused indexes). The 24 public FKs were separately matched to catalog; their tables are currently very small.

## 2. Important interpretation of broad grants

The database ACL inspection found excessive direct privileges on `anon` and `authenticated`, including TRUNCATE on many tables. This is a least-privilege configuration problem.

Do **not** describe those TRUNCATE grants as a demonstrated public REST exploit. Supabase's Data API exposes ordinary table operations subject to grants and RLS; `anon` and `authenticated` do not authenticate as direct PostgreSQL connections, and TRUNCATE is not an ordinary PostgREST table operation. The practical objective here is to remove unnecessary database privileges and reduce the impact of future mistakes.

## 3. Migration draft boundaries

- Draft 01 revokes broad table/view privileges from `anon` and `authenticated`, then grants only the six SELECT tables and DML operations found in the current V2 source paths.
- Draft 02 keeps `has_app_role(text[])` closed to client roles in V1, pins its search path to the empty string (all referenced objects are schema-qualified), revokes anon access to `audit_events_id_seq`, and tightens default privileges for objects created by `postgres`.
- `service_role` privileges are not changed.
- Draft 02 proposes revoking all privileges on `audit_events_id_seq` from anon while preserving authenticated USAGE until a dedicated audit-insert path is designed and tested.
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

The inspected public sequence is `audit_events_id_seq`; `anon`, `authenticated` and `service_role` have USAGE according to `role_usage_grants`. Runtime privileges have not been changed. Draft 02 now proposes revoking anon only and preserving authenticated USAGE until the audit-event insert path and identity/sequence behavior have been tested.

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


## 8. Thiết kế kiểm soát audit trail nghiệp vụ — review-only

### 8.1. Hiện trạng đã xác minh

Catalog DEV ngày 04/12/2026:
- `audit_events` có 6 cột: `id bigint`, `entity_type text`, `entity_id uuid nullable`, `action text`, `detail jsonb`, `created_at timestamptz`.
- Không có cột actor chuyên biệt, role snapshot, request/correlation ID, reason chuyên biệt hoặc version reference chuyên biệt.
- Policy duy nhất trên `audit_events` là SELECT cho authenticated với điều kiện `has_app_role(['LANH_DAO','QUAN_TRI'])`.
- Không có policy INSERT/UPDATE/DELETE cho authenticated.
- Truy vấn `information_schema.triggers` không trả trigger nào trên schema `public`; do đó không có trigger audit tự động cho bảng nghiệp vụ public.
- DEV hiện có 10 dòng audit, từ 07/10/2026; số dòng này không chứng minh audit bao phủ các thao tác V2.
- Các mã V2 đã đọc (`server.ts`, `AttpDossierReview.tsx`, `DocumentAuditor.tsx`, `App.tsx`, `AdminUsers.tsx`, `ChatAssistant.tsx`) chưa cho thấy luồng ghi `audit_events` cho CRUD hồ sơ, tài liệu, liên kết, OCR, thẩm định, báo cáo hoặc quản trị tài khoản.

**Kết luận:** hiện có bảng nhật ký ở mức khung dữ liệu, nhưng chưa có bằng chứng về audit trail nghiệp vụ có actor, phạm vi, nguyên nhân, dữ liệu trước/sau và bao phủ đầy đủ. Đây là khoảng trống nghiệm thu.

### 8.2. Mục tiêu audit

Audit phải trả lời được tối thiểu:
1. Ai thực hiện (user ID đã xác thực, vai trò tại thời điểm, đơn vị/phạm vi nếu áp dụng)?
2. Thực hiện hành động gì, lên hồ sơ/tài liệu/phiên bản/đối tượng nào?
3. Khi nào, qua API/UI/RPC/trigger nào, trong request/correlation nào?
4. Vì sao (lý do bắt buộc đối với thay đổi trạng thái, quyết định, gán/thu hồi phân công)?
5. Kết quả thao tác thành công/thất bại; nếu thay đổi dữ liệu, trường nào thay đổi?
6. Căn cứ/bằng chứng/phiên bản nào liên quan đến quyết định?

### 8.3. Phạm vi sự kiện tối thiểu

| Nhóm | Sự kiện cần ghi |
|---|---|
| Tài khoản và quyền | Tạo/kích hoạt/khóa tài khoản; cấp/thu hồi role; đổi thông tin phân quyền |
| Hồ sơ | Tạo, cập nhật trạng thái, tiếp nhận, chuyển xử lý, đóng/hủy/lưu trữ |
| Phân công | Giao, nhận, chuyển, phối hợp, thu hồi, hoàn tất phân công |
| Tài liệu | Upload, parse/OCR, xác nhận OCR, thay phiên bản, soft-remove, tải/xuất tài liệu |
| Checklist và liên kết | Thêm/sửa mục; gắn/bỏ liên kết document-checklist; ghi lý do thay đổi |
| Thẩm định | Tạo phiên bản đánh giá; chạy/hoàn tất/hủy lượt; ghi phát hiện; liên kết/duyệt chứng cứ |
| Kết quả | Đề xuất, yêu cầu bổ sung, phê duyệt, trả lại, áp dụng kết quả; người đề xuất/người duyệt |
| Báo cáo | Tạo, xem trước, xuất, tải báo cáo; mã phiên bản và phạm vi dữ liệu |
| Truy cập nhạy cảm | Từ chối truy cập, truy cập hồ sơ ngoài phạm vi, lỗi phân quyền; log bảo mật ở mức không lộ nội dung nhạy cảm |

Không cần ghi lại toàn bộ nội dung tài liệu hoặc mọi thao tác giao diện không có ý nghĩa nghiệp vụ. Tránh ghi mật khẩu, access/refresh token, API key, nội dung hồ sơ nhạy cảm đầy đủ hoặc dữ liệu cá nhân không cần thiết.

### 8.4. Mô hình dữ liệu mục tiêu (chưa phải migration)

Có thể giữ `audit_events` làm bảng trung tâm và mở rộng theo hướng:
- `actor_user_id`: UUID người thao tác; lấy từ `auth.uid()` hoặc identity đã xác minh ở backend, không nhận từ body.
- `actor_type`: USER/SYSTEM/SERVICE.
- `actor_role_snapshot`: tập role tại thời điểm thao tác, không suy diễn từ role hiện tại khi xem lịch sử.
- `actor_unit_snapshot` hoặc mã phạm vi đã được xác minh, nếu nghiệp vụ cần phân quyền theo đơn vị.
- `entity_type`, `entity_id`: đối tượng bị tác động.
- `action`: mã hành động ổn định, có danh mục.
- `reason`: lý do; bắt buộc với quyết định, chuyển trạng thái, thu hồi/giao phân công và sửa/xóa liên kết.
- `request_id`/`correlation_id`: liên kết các bước frontend/API/DB/AI trong một giao dịch nghiệp vụ.
- `source`: UI/API/RPC/DB_TRIGGER/SYSTEM.
- `outcome`: SUCCESS/REJECTED/FAILED, phân biệt lỗi xác thực với lỗi nghiệp vụ.
- `detail`: JSON có cấu trúc, chỉ lưu danh sách trường thay đổi hoặc before/after đã allowlist và redact; không lưu nguyên văn toàn bộ hồ sơ.
- `case_version_id`/mã phiên bản liên quan nếu sự kiện thuộc một phiên bản thẩm định cụ thể.
- `created_at`: do database ghi, không nhận timestamp client làm thời điểm tin cậy.

Quyết định có FK tới `auth.users` hay lưu actor UUID độc lập cần đánh giá vòng đời tài khoản và yêu cầu lưu trữ lịch sử. Không xóa actor snapshot khi tài khoản bị khóa hoặc thay đổi role.

### 8.5. Kiến trúc ghi audit

Ưu tiên kết hợp hai lớp, không chỉ dựa vào frontend:
1. **Database trigger** cho INSERT/UPDATE/DELETE/soft-delete trên các bảng nghiệp vụ có lưu dữ liệu. Trigger ghi audit cùng transaction với thay đổi; nếu ghi audit bắt buộc thất bại thì transaction nghiệp vụ phải rollback, trừ ngoại lệ được chủ nghiệp vụ phê duyệt.
2. **Backend event** cho hành động không tương ứng trực tiếp với DML, như OCR bắt đầu/hoàn tất/xác nhận, AI audit, tải/xuất báo cáo, từ chối truy cập và thao tác qua dịch vụ ngoài. Backend phải lấy actor từ `requireAppRole`, không tin user ID/role gửi từ client.
3. Nếu dùng SECURITY DEFINER/RPC để ghi, phải schema-qualify đối tượng, `search_path=''`, kiểm tra `auth.uid()`/actor, kiểm soát EXECUTE và không cho client truyền actor tùy ý.
4. Với direct Supabase REST của `AttpDossierReview`, trigger DB là lớp bắt buộc để không bỏ sót thao tác không đi qua Express.
5. Thiết lập request/correlation ID xuyên suốt frontend → Express → Supabase/AI; không dùng một ID client tự khai báo làm bằng chứng danh tính.
6. Phân biệt audit nghiệp vụ bền vững với log vận hành/monitoring. Log vận hành không thay thế audit event.

### 8.6. Tính bất biến và quyền

- Client không có UPDATE/DELETE trên audit events; không có chức năng xóa lịch sử từ UI.
- INSERT chỉ qua trigger hoặc RPC/backend được kiểm soát; không cấp INSERT rộng cho mọi authenticated.
- SELECT chỉ cho chủ thể có nhiệm vụ kiểm tra/audit theo phạm vi được duyệt; không mặc nhiên cho toàn bộ LANH_DAO/QUAN_TRI xem mọi dữ liệu.
- Actor và role snapshot phải do DB/backend xác định từ phiên đã xác thực.
- Ghi sự kiện thu hồi role/phân công trước hoặc cùng transaction với thay đổi quyền.
- Có cơ chế sao lưu/retention, cảnh báo khi audit write thất bại và kiểm tra khoảng trống sự kiện.
- Dữ liệu trước/sau phải giới hạn trường, redact PII, tránh lưu file gốc, OCR full text, token và secret.

### 8.7. Bộ kiểm thử nghiệm thu audit

| Mã | Kiểm thử | Tiêu chí |
|---|---|---|
| AUD-01 | Công chức tạo hồ sơ | Có event actor, role snapshot, object, request ID, timestamp |
| AUD-02 | Cập nhật hồ sơ/tài liệu/checklist | Có action và diff trường allowlist |
| AUD-03 | Upload, OCR và xác nhận OCR | Có sự kiện tách biệt, liên kết đúng dossier/document/version |
| AUD-04 | Xóa liên kết document-checklist | Có sự kiện lưu cả quan hệ trước khi xóa và lý do |
| AUD-05 | Tạo/hoàn tất lượt thẩm định | Có run/version/actor và trạng thái |
| AUD-06 | Đề xuất và phê duyệt kết quả | Phân biệt người đề xuất/người duyệt; chống tự duyệt nếu quy trình yêu cầu |
| AUD-07 | Thu hồi role/phân công | Lưu người thực hiện, đối tượng, thời điểm, lý do và hiệu lực |
| AUD-08 | Gọi REST trực tiếp bỏ qua UI | Trigger vẫn ghi event; actor lấy từ JWT |
| AUD-09 | Client giả mạo actor/role | Audit ghi đúng actor đã xác thực, bỏ qua dữ liệu giả |
| AUD-10 | Người dùng thử sửa/xóa audit | Bị từ chối |
| AUD-11 | Audit insert thất bại | Mutation quan trọng rollback hoặc theo ngoại lệ được phê duyệt |
| AUD-12 | Lỗi/denied API, Storage | Có security event tối thiểu, không ghi token/nội dung nhạy cảm |
| AUD-13 | Tài khoản bị khóa/thu hồi role | Không thể tạo event giả danh; lịch sử actor cũ vẫn giữ nguyên |
| AUD-14 | Kiểm tra tính đầy đủ | Đối chiếu số thao tác DML với số event tương ứng theo khoảng thời gian |

### 8.8. Quyết định còn mở

Chưa thể tạo migration audit cuối cùng trước khi chốt:
- Danh mục sự kiện bắt buộc theo SOP ATTP V1.
- Những thao tác đọc/tải/xuất nào phải audit và cách ghi khi truy cập trực tiếp Storage.
- Cách định danh actor SYSTEM/SERVICE và request ID xuyên suốt.
- Mức chi tiết before/after, danh mục trường nhạy cảm phải redact.
- Phạm vi người được đọc audit, retention và quy trình trích xuất phục vụ kiểm tra.
- Cơ chế trigger/RPC phù hợp với luồng direct REST hiện tại và yêu cầu transaction.

**Kết luận:** không cấp INSERT rộng vào `audit_events` để “làm cho có log”. Cần chốt event taxonomy, actor trust, trigger/backend write path và test bất biến trước khi thiết kế migration.

## 9. Hoàn tất phân loại policy RLS và FK theo workload — 04/12/2026

### 9.1. Phân loại đầy đủ 73 policy public

Catalog hiện tại:
- 64 SELECT, 5 INSERT, 3 UPDATE, 1 DELETE = 73 policy.
- 57 policy SELECT gọi `has_app_role(['CONG_CHUC','LANH_DAO','QUAN_TRI'])`.
- 1 policy SELECT trên `audit_events` gọi helper với `['LANH_DAO','QUAN_TRI']`.
- 1 policy INSERT trên `finding_support_links` gọi helper với ba role và kiểm tra trạng thái `NEEDS_REVIEW`, `reviewed_at IS NULL`, scope/limitation không rỗng, có ít nhất một nguồn và kiểm tra liên kết cùng case_version giữa finding với evidence/claim/supported_fact.
- 6 policy SELECT không dùng helper: `app_users`, `user_roles`, và SELECT của 4 bảng `attp_*` (documents, checklist, links, dossiers).
- Các policy write còn lại thuộc `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links`.

58 bảng dùng helper SELECT:
`activity_contexts`, `assessment_dimensions`, `assessment_questions`, `assessment_rule_runs`, `assessment_runs`, `audit_events`, `batches`, `canonical_entities`, `case_versions`, `cases`, `chain_gate_assessments`, `claim_evidence_links`, `claims`, `commercial_transactions`, `dimension_factors`, `document_fact_comparisons`, `dossier_gate_results`, `entity_names`, `entity_relations`, `entity_resolution_candidates`, `event_resource_usages`, `events`, `evidence_items`, `finding_support_link_review_events`, `finding_support_links`, `findings`, `knowledge_sources`, `legal_documents`, `legal_requirements`, `locations`, `lot_balance_assessments`, `method_data_requirements`, `method_versions`, `methods`, `observations`, `pesticide_registrations`, `products`, `reference_applicability_assessments`, `reference_datasets`, `reference_factor_checks`, `reference_observations`, `resources`, `rule_inputs`, `rule_run_inputs`, `rule_versions`, `rules`, `storage_design_assessments`, `storage_factor_assessments`, `storage_factor_evidence_reviews`, `storage_factor_review_decisions`, `storage_factor_review_transition_log`, `subjects`, `supply_relationships`, `supported_facts`, `temporal_checks`, `traceability_consistency_checks`, `traceability_links`, `transaction_consistency_results`.

**Phân tích rủi ro:** 57 policy đọc thuộc nhóm assessment/legacy chưa được V2 sử dụng trực tiếp. Không cần thiết kế assignment scope cho các bảng này trong V1 và không cấp GRANT authenticated cho chúng. Helper ACL mismatch là blocker trước khi tích hợp nhóm assessment/legacy; không phải blocker CRUD `attp_*` hiện tại. Không cấp EXECUTE helper trong V1.

### 9.2. 64/64 bảng có RLS nhưng không FORCE RLS

- 64 bảng public đều bật RLS.
- Không có bảng public nào trong kết quả có `FORCE ROW LEVEL SECURITY`.
- Chủ sở hữu bảng và role có đặc quyền cao có thể bypass RLS theo semantics PostgreSQL; vì vậy không dùng SQL Editor/service_role để thay thế test JWT.

### 9.3. FK thiếu index — đánh giá workload

- 98 FK public; 74 có index hợp lệ/ready với đúng leading key sequence; 24 chưa có.
- `pg_stat_database.stats_reset` là 02/10/2026 18:01 UTC; thống kê hoạt động tích lũy từ thời điểm này.
- Các bảng thuộc 24 FK hiện có ước lượng `n_live_tup` từ 0 đến 9; kích thước bảng khoảng 16–80 kB trong snapshot.
- Chưa có workload production, plan truy vấn hoặc khối lượng dữ liệu đủ lớn để chứng minh cần thêm index ngay.

**Quyết định review:** không tạo index trong DEV ở bước này. Giữ 24 FK trong danh sách theo dõi; ưu tiên xem xét khi bảng tăng trưởng, có DELETE/UPDATE parent thường xuyên hoặc EXPLAIN cho thấy sequential scan/chi phí join đáng kể. Với FK ghép, index phải bắt đầu đúng thứ tự các cột FK; không thêm index đơn lẻ thay thế cho index ghép nếu truy vấn nghiệp vụ cần cả khóa ghép.

### 9.4. Index chưa dùng

- 50 index non-unique và 37 index unique có `idx_scan=0` trong snapshot.
- Thống kê đã reset 02/10/2026, nhưng DEV vẫn có dữ liệu ít và workload không đại diện Production.
- Không xóa index nào; đặc biệt không xóa PK/UNIQUE index để xử lý Advisor warning.
- Chỉ xem xét index non-unique sau khi có workload đại diện, query plan, kích thước index, chi phí ghi và xác minh không phục vụ FK/constraint hoặc truy vấn định kỳ.


## 10. Source-to-object map: actual V2 runtime versus legacy schema — 04/12/2026

A recursive review of the V2 `src/`, `server/`, and `api/` source tree identified the following public database access paths:

| Object | Code path | Operation | Authentication context |
|---|---|---|---|
| `app_users` | `server/auth.ts`, `src/utils/auth.ts` | SELECT own active profile | User JWT |
| `user_roles` | `server/auth.ts`, `src/utils/auth.ts` | SELECT own roles | User JWT |
| `app_users` | `server.ts` admin route | SELECT account profiles | service_role, behind QUAN_TRI middleware |
| `user_roles` | `server.ts` admin route | SELECT role rows | service_role, behind QUAN_TRI middleware |
| `attp_dossiers` | `AttpDossierReview.tsx` | SELECT, INSERT | User JWT direct PostgREST |
| `attp_dossier_documents` | `AttpDossierReview.tsx` | SELECT, INSERT, PATCH is_removed | User JWT direct PostgREST |
| `attp_dossier_checklist_items` | `AttpDossierReview.tsx` | SELECT, INSERT | User JWT direct PostgREST |
| `attp_dossier_document_links` | `AttpDossierReview.tsx` | SELECT, INSERT, DELETE | User JWT direct PostgREST |
| `storage.objects` / `attp-dossiers-private` | `AttpDossierReview.tsx`, `server.ts` parse route | Upload/read | User JWT |
| `auth.users` | `server.ts` admin route | Admin list/read | service_role, behind QUAN_TRI middleware |

The reviewed V2 source tree did not show direct PostgREST/SQL access for `cases`, `case_versions`, `assessment_runs`, `assessment_questions`, `findings`, `evidence_items`, `finding_support_links`, or `audit_events`. `DocumentAuditor` calls parse/audit API routes and keeps results in UI state; no persistence into assessment tables was found.

### 10.1. Consequence for the existing table-grant draft

The earlier version of `attp-01-table-grants.review.sql` granted SELECT to authenticated on all public tables/views and restored all policy-backed writes. That was broader than the V2 code currently needs.

The draft has now been narrowed to:
- SELECT: `app_users`, `user_roles`, `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links`.
- INSERT: the four `attp_*` dossier tables above.
- UPDATE: `attp_dossier_documents` only, for soft removal.
- DELETE: `attp_dossier_document_links` only, for unlinking.
- No authenticated grants for legacy assessment tables, `audit_events`, or `finding_support_links` until an actual V2 route/UI and approved test require them.

This is a proposal based on static source mapping, not yet tested. The existing RLS policies for UPDATE on `attp_dossiers`/checklist and INSERT on `finding_support_links` remain in the database but would not be usable by authenticated clients after this narrower grant plan. Do not remove those policies until the product scope and future workflow are decided.

### 10.2. Remaining caveats

- `dossierApi(table, ...)` takes a dynamic table argument, but all call sites found in the reviewed component use the four literal `attp_*` tables listed above.
- `/api/parse-document` reads private Storage objects using the caller's Authorization header; it does not use service_role for ordinary dossier file access.
- `/api/admin/users` is the only reviewed route using `SUPABASE_SERVICE_ROLE_KEY`; middleware restricts it to `QUAN_TRI`.
- No code path for writing `audit_events` was found in the reviewed source tree.
- This mapping does not prove there are no hidden runtime paths outside the checked branch, deployment bundle, or external clients; verify all clients and environment before applying grants.


## 11. Hiệu chỉnh mô hình quyền theo phạm vi sản phẩm V1 — 04/12/2026

Đối chiếu `ATTP-V1-scope-fit-gap-review.md`, `ATTP-V1-electronic-officer-job-description.md` và `ATTP-V1-task-matrix-and-standard-operating-procedure.md` cho thấy:
- V1 chỉ có một công chức chuyên môn thực hiện nhiệm vụ hỗ trợ thẩm định hồ sơ.
- Quản lý phân công nhiều cấp/phòng ban được xác định rõ là ngoài phạm vi V1.
- SOP ghi công chức thật kiểm tra/xác nhận sản phẩm; không có workflow lãnh đạo duyệt nhiều cấp.
- QUAN_TRI là quản trị kỹ thuật/tài khoản, không mặc nhiên là người có thẩm quyền chuyên môn.

Do đó, các nội dung cũ trong tài liệu bảo mật về `attp_dossier_assignments`, `case_assignments`, đơn vị nhiều tầng và lãnh đạo duyệt nhiều cấp **không phải yêu cầu V1**; giữ làm hướng mở rộng tương lai, không tạo bảng hoặc migration trong V1.

### 11.1. Mô hình quyền tối thiểu V1 đề xuất

- `CONG_CHUC` active: tạo, đọc và xử lý hồ sơ do chính mình tạo; role phải còn hiệu lực tại mỗi thao tác.
- `LANH_DAO`: không mặc nhiên đọc/sửa hồ sơ trong V1; chỉ bổ sung read-only/review khi có yêu cầu nghiệp vụ được phê duyệt.
- `QUAN_TRI`: quản trị tài khoản/kỹ thuật; không mặc nhiên xem nội dung hồ sơ.
- `created_by` là quyền sở hữu hồ sơ trong V1; không cho thay đổi sau khi tạo.
- Bảng con và Storage kế thừa quyền từ dossier cha; không có assignment table.
- `cases/assessment_*`, `finding_support_links`, `audit_events` chưa được V2 dùng trực tiếp; giữ ngoài GRANT authenticated cho đến khi workflow bền vững được phê duyệt.

### 11.2. Hiệu chỉnh mức độ phát hiện helper

59 policy phụ thuộc `has_app_role` là mismatch ACL thật, nhưng hiện các bảng assessment/legacy tương ứng chưa có route/UI V2 trực tiếp sử dụng. Vì vậy:
- Không coi helper là blocker của CRUD `attp_*` hiện tại.
- Coi đây là blocker trước khi tích hợp/tra cứu trực tiếp các bảng assessment, audit và finding bằng JWT authenticated.
- Không cấp EXECUTE chỉ để làm hết lỗi; giữ các bảng ngoài V1 không có GRANT client.

### 11.3. Rủi ro V1 cần ưu tiên

1. Policy `attp_dossiers` hiện cho creator active tiếp tục truy cập dù đã mất role CONG_CHUC.
2. Policy `attp_dossiers` hiện cho LANH_DAO/QUAN_TRI đọc và cập nhật toàn bộ hồ sơ; rộng hơn mô hình một công chức.
3. Route parse/audit/batch/chat hiện cho phép cả ba role; nên thu hẹp các route xử lý nội dung hồ sơ về CONG_CHUC, trừ khi có quyết định cho phép vai trò khác.
4. Storage read hiện có nhánh owner_id; cần bảo đảm object phải gắn với dossier còn quyền truy cập, tránh object mồ côi.
5. Audit trail chưa có trigger/event; thao tác soft-remove và unlink cần được ghi dấu trước khi nghiệm thu.

Không sửa policy/API trong lần rà soát này. Mọi điều chỉnh phải qua test JWT trên môi trường cô lập.



## 12. Điều chỉnh SQL helper draft theo phạm vi V1

Sau khi đối chiếu phạm vi sản phẩm, không nên cấp EXECUTE `has_app_role(text[])` cho authenticated chỉ để làm hoạt động 59 policy trên các bảng assessment/legacy mà V2 chưa sử dụng.

Đã cập nhật `attp-02-helper-and-default-privileges.review.sql`:
- Giữ helper không thể EXECUTE bởi PUBLIC, anon và authenticated trong V1.
- Giữ hướng hardening `search_path=''` cho SECURITY DEFINER sau khi xác minh mọi tham chiếu đã schema-qualify.
- Giữ đề xuất thu hồi anon sequence access và siết default ACL cho object mới do postgres tạo trong public.
- Không sửa default ACL của supabase_admin.
- Không cấp EXECUTE helper cho authenticated trong V1; nếu tích hợp assessment sau này phải có proposal/test JWT riêng.

Như vậy helper ACL mismatch được phân loại **pre-integration blocker cho nhóm assessment/legacy**, không phải blocker của CRUD `attp_*` hiện tại. Không áp dụng SQL.


## 13. Kết luận đối chiếu và thứ tự khắc phục đề xuất — 04/12/2026

### 13.1. Bảng hiện trạng so với mục tiêu V1

| Hạng mục | Hiện trạng đã xác minh | Mục tiêu V1 | Mức ưu tiên |
|---|---|---|---|
| Auth identity | Supabase Auth + middleware `requireAppRole` đã có | Giữ xác minh token, active, role mỗi request | Đạt một phần |
| Session lifecycle | Có login/PKCE/recovery; không refresh; logout chỉ xóa local | Refresh, revoke logout, recovery end-to-end | P1 |
| API role scope | Route parse/audit/batch/chat cho cả 3 role | Nội dung hồ sơ chỉ CONG_CHUC; admin route riêng | P1 |
| Dossier RLS | Creator OR LANH_DAO/QUAN_TRI; creator không cần role CONG_CHUC | Active CONG_CHUC, owner-only | P1 |
| Child RLS | Parent visibility + creator; chưa có role owner enforcement thống nhất | Kế thừa parent owner và active role | P1 |
| Storage | Private; read có owner_id OR visible parent; upload creator | Object phải thuộc dossier còn quyền; owner không bypass parent | P1 |
| Table GRANT | anon/authenticated có quyền rộng trên nhiều object | Chỉ 6 bảng SELECT và DML hiện được V2 gọi | P1 |
| Default ACL | postgres tạo object mới có thể cấp quyền rộng | Least privilege, explicit grants | P1 |
| Audit trail | 6 cột, 10 rows, không trigger public, không actor, không write policy client | Trigger + backend events, append-only, actor/request/reason | P1 |
| Assessment workflow | Schema legacy, chưa có route/UI/persist V2 | Ngoài V1 cho tới khi có quyết định mở rộng | FUTURE |
| Helper/RPC legacy | 59 policy helper không EXECUTE authenticated; RPC ghi không tương thích | Giữ ngoài quyền V1; sửa riêng khi tích hợp | FUTURE/P1 trước tích hợp |
| FK indexes | 24 FK thiếu index, bảng nhỏ 0–9 rows | Theo dõi workload; chưa thêm index | P2 |
| Unused indexes | 50 non-unique + 37 unique idx_scan=0 | Không xóa nếu chưa có workload/plan | P2 |
| Password protection | Security Advisor cảnh báo chưa bật | Đánh giá và bật sau test/communication | P2 |
| CI/Preview | CI review branch chạy; Vercel Preview READY theo commit được kiểm tra | Giữ preview-only, không Production | Đạt về build |
| JWT/RLS/Storage test | Chưa có integration test | Test project riêng, JWT thật | P0 trước khi cho hồ sơ thật |

### 13.2. Thứ tự khắc phục đề xuất

**Giai đoạn A — xác nhận phạm vi và test environment**
1. Giữ V1 theo mô hình một CONG_CHUC active xử lý dossier do mình tạo; không có assignment table.
2. Xác nhận LANH_DAO không mặc nhiên xem hồ sơ và QUAN_TRI không xem nội dung nghiệp vụ. Nếu có yêu cầu ngoại lệ, phải mô tả rõ nhiệm vụ và quyền.
3. Tạo Supabase test project/branch riêng; đây là thao tác tài nguyên ngoài hệ thống hiện tại, cần phê duyệt và kiểm tra chi phí trước khi tạo.

**Giai đoạn B — sửa nền tảng Auth/RLS/Storage**
1. Hoàn thiện refresh/logout/recovery/password change.
2. Thu hẹp route xử lý nội dung về CONG_CHUC.
3. RLS parent: active + role CONG_CHUC + `created_by=auth.uid()`; loại bỏ nhánh mở rộng LANH_DAO/QUAN_TRI.
4. RLS child: parent thuộc cùng owner; không cho role revoked truy cập.
5. Storage read/upload theo dossier owner; loại bỏ owner_id bypass nếu không gắn dossier.
6. Kiểm thử toàn bộ negative cases bằng JWT thật.

**Giai đoạn C — audit và least privilege**
1. Triển khai audit schema/event và DB triggers cho DML direct PostgREST; backend events cho OCR/API/export.
2. Chỉ bật soft-remove/unlink sau khi event audit ghi đúng trong cùng transaction hoặc có cơ chế bù trừ được phê duyệt.
3. Áp dụng GRANT draft 01 theo 6 bảng SELECT, 4 INSERT, 1 UPDATE, 1 DELETE; không mở assessment legacy.
4. Áp dụng default ACL draft 02; không sửa supabase_admin; giữ helper đóng với client trong V1.
5. Kiểm thử service_role, Auth hooks, sequence và tất cả thao tác UI.

**Giai đoạn D — nghiệm thu và triển khai**
1. Chạy CI/unit/integration/security test; lưu logs, fixtures, kết quả.
2. Kiểm tra build Preview và UAT nghiệp vụ.
3. Chỉ khi pass mới trình phương án thay đổi Supabase DEV.
4. Production/merge main là cổng phê duyệt riêng; không tự triển khai.

### 13.3. Những việc không làm ở thời điểm này

- Không chạy SQL draft trên DEV/Production.
- Không thay đổi GRANT/REVOKE, RLS, Storage, Auth settings, sequence, default ACL.
- Không thêm bảng assignment, index, trigger hoặc migration.
- Không sửa mã nguồn V2.
- Không merge review branch vào feature/main.
- Không promote Preview thành Production.



## 14. Legacy RPC EXECUTE — bổ sung vào draft 02

Catalog routine ACL xác nhận:
- `propose_storage_factor_result(uuid,text,text,uuid[],uuid)`: authenticated EXECUTE.
- `approve_storage_factor_transition(uuid)`: authenticated EXECUTE.
- `apply_approved_storage_factor_transition(uuid)`: authenticated EXECUTE.
- `refresh_lot_balance_assessment(uuid)`: anon + authenticated EXECUTE.
- `refresh_traceability_chain_gate(uuid)`: anon + authenticated EXECUTE.

Không tìm thấy route/UI V2 gọi các RPC này; các bảng đích không thuộc V1. Draft 02 đã bổ sung REVOKE EXECUTE khỏi anon/authenticated cho cả năm RPC, giữ service_role. Trước khi áp dụng phải kiểm tra external clients, scheduled jobs hoặc Edge Functions ngoài source tree; không giả định repository là toàn bộ caller universe.
