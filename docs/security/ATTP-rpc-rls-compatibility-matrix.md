# Ma trận tương thích RPC, quyền bảng và RLS — ATTP

> Trạng thái: rà soát chỉ đọc, ngày 30/11/2026. Tài liệu phục vụ thiết kế và kiểm thử; KHÔNG phải migration. Không có SQL thay đổi nào được thực thi trong lần rà soát này.

## 1. Phạm vi và nguyên tắc

Đối chiếu catalog PostgreSQL hiện tại của Supabase project `nresxqsvdhzqoetsvhhr`: hàm public, ACL hàm, `SECURITY DEFINER/INVOKER`, định nghĩa hàm, quyền bảng, chính sách RLS và trigger tạo hồ sơ người dùng.

Nguyên tắc thiết kế:
- Chỉ cấp `EXECUTE` cho đúng vai trò cần gọi.
- Quyền cấp trên hàm không thay thế quyền bảng và RLS.
- Với `SECURITY INVOKER`, câu lệnh SELECT/INSERT/UPDATE/DELETE bên trong hàm chịu quyền của người gọi và RLS.
- Với `SECURITY DEFINER`, phải rà soát kỹ kiểm tra danh tính/vai trò, search_path, đối tượng được truy cập và phạm vi dữ liệu; không cấp EXECUTE trước khi kiểm thử.
- Không mở quyền ghi toàn bộ bảng cho `authenticated` hoặc `anon` để khắc phục lỗi RPC.

## 2. Danh mục 8 hàm hiện có

| Hàm | Chế độ | EXECUTE hiện tại | Đọc/ghi chính | RLS/quyền hiện tại | Kết luận |
|---|---|---|---|---|---|
| `has_app_role(text[])` | DEFINER | authenticated: KHÔNG; anon: KHÔNG | Đọc `user_roles`, `app_users` | 58 chính sách SELECT đang gọi hàm này | Lỗi ưu tiên cao: cấp EXECUTE riêng cho authenticated; giữ anon/PUBLIC bị chặn; đặt search_path rỗng vì đã schema-qualify |
| `handle_new_auth_user_profile()` | DEFINER, trigger | Không cấp cho authenticated/anon; trigger gọi | INSERT `app_users` khi tạo auth user | Trigger AFTER INSERT trên `auth.users` tồn tại | Giữ dạng trigger-only; không cấp EXECUTE cho client; kiểm thử đăng ký/tạo hồ sơ |
| `propose_storage_factor_result(...)` | INVOKER | authenticated: CÓ; anon: KHÔNG | SELECT `storage_factor_assessments`, `storage_factor_review_decisions`, `storage_factor_evidence_reviews`; INSERT `storage_factor_review_transition_log` | Các bảng đích hiện chỉ có SELECT policy | RPC có khả năng bị RLS chặn ở INSERT; cần policy ghi có điều kiện và kiểm tra vai trò |
| `approve_storage_factor_transition(uuid)` | INVOKER | authenticated: CÓ; anon: KHÔNG | Đọc và UPDATE `storage_factor_review_transition_log` | Bảng hiện chỉ có SELECT policy | Có khả năng bị RLS chặn UPDATE; cần policy chỉ lãnh đạo/quản trị và kiểm tra phê duyệt |
| `apply_approved_storage_factor_transition(uuid)` | INVOKER | authenticated: CÓ; anon: KHÔNG | Đọc transition log/decision; UPDATE `storage_factor_assessments` | Bảng đánh giá hiện chỉ có SELECT policy | Có khả năng bị RLS chặn UPDATE; cần policy giới hạn lãnh đạo/quản trị, người phê duyệt và trạng thái |
| `refresh_lot_balance_assessment(uuid)` | INVOKER | authenticated: CÓ; anon: CÓ | SELECT ... FOR UPDATE và UPDATE `lot_balance_assessments` | Bảng hiện chỉ có SELECT policy; anon có EXECUTE | Rủi ro quyền gọi dư thừa; thu hồi anon, chỉ cho authenticated sau khi bổ sung kiểm tra vai trò và policy UPDATE phù hợp |
| `refresh_traceability_chain_gate(uuid)` | INVOKER | authenticated: CÓ; anon: CÓ | Đọc `assessment_runs`/`traceability_links`; INSERT/UPSERT `chain_gate_assessments` | Bảng đích hiện chỉ có SELECT policy; anon có EXECUTE | Rủi ro quyền gọi dư thừa; thu hồi anon, bổ sung kiểm tra vai trò và policy INSERT/UPDATE |
| `record_finding_support_link_review(...)` | DEFINER | authenticated: KHÔNG; anon: KHÔNG | Đọc `user_roles`, `app_users`, `finding_support_links`; INSERT review events; UPDATE finding_support_links | Không có quyền client; hàm có lỗi tham chiếu cột | Không cấp EXECUTE trước khi sửa và kiểm thử; giữ SECURITY DEFINER chỉ khi chứng minh cần thiết |

## 3. Lỗi cấu trúc đã xác minh

Hàm `record_finding_support_link_review` hiện tham chiếu `app_users.id` và `app_users.auth_user_id`. Catalog `app_users` hiện có `user_id`, `display_name`, `is_active`, `created_at`; không có hai cột `id` hoặc `auth_user_id`. Điều kiện JOIN/WHERE trong hàm vì vậy không khớp schema hiện tại.

Hướng sửa cần xem xét: nối `user_roles.user_id` với `app_users.user_id`, đồng thời so sánh `app_users.user_id` với `auth.uid()`. Trước khi viết lại hàm, cần xác nhận quy ước khóa người dùng và cách xử lý người có nhiều role. Logic ưu tiên role hiện tại chọn `CONG_CHUC` trước `LANH_DAO` và `QUAN_TRI`; cần xác nhận đây có phải chủ đích không.

## 4. Mức độ không tương thích giữa RPC và RLS

Các bảng sau hiện có chính sách SELECT cho authenticated nhưng không có chính sách ghi tương ứng:
- `storage_factor_review_transition_log`: chỉ có SELECT; RPC đề xuất cần INSERT, RPC phê duyệt cần UPDATE.
- `storage_factor_assessments`: chỉ có SELECT; RPC áp dụng kết quả cần UPDATE.
- `lot_balance_assessments`: chỉ có SELECT; RPC tính lại cần UPDATE.
- `chain_gate_assessments`: chỉ có SELECT; RPC tính lại cần INSERT/UPDATE.

Do các hàm nêu trên là SECURITY INVOKER, quyền EXECUTE hiện có không làm vượt qua RLS. Kết luận cuối cùng phải được xác nhận bằng kiểm thử dưới role authenticated với user JWT và dữ liệu test không nhạy cảm; không chạy thao tác ghi trên dữ liệu thật.

## 5. Ma trận quyền đề xuất để thiết kế (chưa phải SQL)

| Nghiệp vụ | Vai trò nghiệp vụ dự kiến | Kiểm soát bắt buộc |
|---|---|---|
| Xem kết quả/nhật ký đánh giá | CONG_CHUC, LANH_DAO, QUAN_TRI | `has_app_role`; giới hạn hồ sơ theo phạm vi được giao nếu mô hình phân công có tồn tại |
| Đề xuất kết quả yếu tố | CONG_CHUC, LANH_DAO, QUAN_TRI theo phân công | INSERT transition log; người đề xuất lấy từ `auth.uid()`; không cho tự đặt actor/role |
| Phê duyệt đề xuất | LANH_DAO, QUAN_TRI | UPDATE đúng bản ghi chưa phê duyệt; lưu người duyệt và thời điểm; cấm tự phê duyệt nếu quy trình yêu cầu tách biệt |
| Áp dụng kết quả đã duyệt | Người có thẩm quyền được quy định trong nghiệp vụ | Chỉ áp dụng bản ghi đã duyệt; người áp dụng/duyệt đúng chủ thể; kiểm tra prior_result và căn cứ VERIFIED |
| Tính lại cân đối lô | Công chức được giao xử lý | Kiểm tra hồ sơ/lượt đánh giá; chỉ cập nhật kết quả tính toán; giữ nguyên dữ liệu đầu vào và lịch sử |
| Tính lại cổng truy xuất | Công chức được giao xử lý | Kiểm tra assessment_run và case_version thuộc phạm vi được phép; UPSERT đúng khóa nghiệp vụ; không cho anon |
| Rà soát liên kết chứng cứ | CONG_CHUC, LANH_DAO, QUAN_TRI theo quy trình | Sửa lỗi schema; lưu review event bất biến; kiểm tra role và quyền với finding/link; chống sửa/xóa lịch sử |

Bảng trên là mục tiêu thiết kế nghiệp vụ, không phải kết luận rằng mọi vai trò đều đã được phân quyền đúng trong hệ thống. Phải xác minh thêm quy định phân công hồ sơ và vai trò chính thức trước khi viết policy.

## 6. Thứ tự sửa và kiểm thử

1. Sửa riêng `has_app_role`: cấp EXECUTE cho authenticated, không cấp anon/PUBLIC; đặt `search_path = ''`; kiểm tra 58 policy SELECT.
2. Xây policy ghi cho từng bảng theo nghiệp vụ; không gom tất cả vào một policy rộng. Xác định rõ ai được INSERT/UPDATE, điều kiện WITH CHECK, trạng thái hợp lệ, phạm vi hồ sơ và tính bất biến nhật ký.
3. Sửa `record_finding_support_link_review` trong nhánh riêng; xác minh cột, role priority, và tính bất biến review events trước khi cấp EXECUTE.
4. Thu hồi EXECUTE của anon khỏi hai hàm `refresh_*`; chỉ cấp cho authenticated sau khi bổ sung kiểm tra vai trò/phạm vi và kiểm thử.
5. Giữ trigger `on_auth_user_profile_created` gọi `handle_new_auth_user_profile()`; không mở hàm trigger cho client.
6. Kiểm thử cả đường thành công và thất bại: chưa đăng nhập; anon; authenticated chưa kích hoạt; authenticated không có role; công chức; lãnh đạo; quản trị; người khác hồ sơ; bản ghi đã phê duyệt; phê duyệt trùng; prior_result thay đổi; thiếu VERIFIED; thử sửa/xóa nhật ký.
7. Chỉ sau khi toàn bộ test qua trên môi trường không phải Production mới lập migration chính thức và xin phê duyệt riêng trước khi áp dụng.

## 7. Giới hạn của lần rà soát

- Đây là snapshot catalog tại thời điểm kiểm tra; schema, ACL, policies có thể thay đổi.
- Chưa thực hiện end-to-end test bằng tài khoản thật, JWT thật, Storage upload, UI hoặc API đang triển khai.
- Chưa xác định đầy đủ phạm vi phân công hồ sơ cho từng công chức; do đó chưa thể viết điều kiện RLS theo chủ sở hữu/phân công.
- Chưa xác nhận quy trình nghiệp vụ có bắt buộc người đề xuất và người phê duyệt là hai người khác nhau hay không.
- Không có SQL thay đổi nào được thực thi; không thay đổi schema, dữ liệu, RLS, Storage, Production hoặc deployment.


---

## 8. Cập nhật đối chiếu catalog DEV và mã V2 — 04/12/2026

Đợt rà soát mới trực tiếp trên Supabase DEV `nresxqsvdhzqoetsvhhr` (PostgreSQL 17.11) cho thấy snapshot ngày 30/11 trong tài liệu này đã cũ ở một số số liệu. Đây là cập nhật review-only, không phải migration.

### 8.1. Helper `has_app_role(text[])`

- ACL hiện tại: EXECUTE chỉ cho `postgres` và `service_role`; không có `authenticated`, không có `anon`.
- `search_path` hiện là `public`, không phải chuỗi rỗng.
- 64 policy SELECT hiện có; 58 policy SELECT gọi helper.
- Có thêm 1 policy INSERT gọi helper.
- Tổng số policy phụ thuộc helper: **59**, không phải chỉ 58 policy SELECT như dòng cũ ở mục 2.

Hệ quả: các truy vấn authenticated đi qua 59 policy này có thể thất bại do không có EXECUTE. Không tự cấp EXECUTE: cần kiểm thử helper dưới JWT authenticated theo tài khoản active/inactive, role hợp lệ/không hợp lệ, nhiều role, và phạm vi dữ liệu trước khi quyết định. Các policy trên cụm `attp_*` không gọi helper theo rà soát trước đó; không suy rộng lỗi helper sang toàn bộ ứng dụng.

### 8.2. Ma trận policy hiện tại

Catalog `pg_policies` trả:
- SELECT: 64 policy, role `authenticated`; 58 gọi helper.
- INSERT: 5 policy; 1 gọi helper.
- UPDATE: 3 policy.
- DELETE: 1 policy.

Tổng: 73 policy public. Cần tiếp tục so sánh từng biểu thức `USING` và `WITH CHECK` với API và mô hình phân công; số lượng policy không chứng minh policy đúng.

### 8.3. GRANT bảng — phát hiện cần ưu tiên

Truy vấn `information_schema.role_table_grants` trên schema public:
- `anon`: 57 đối tượng có đủ DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE.
- `authenticated`: 63 đối tượng có DELETE, REFERENCES, TRIGGER, TRUNCATE, UPDATE; 64 có INSERT; 70 có SELECT.
- `service_role`: 70 đối tượng có đủ các quyền được truy vấn.

Các quyền này rộng hơn nhu cầu thể hiện trong số policy ghi hiện có. RLS vẫn là lớp lọc dòng và schema/API exposure cũng có vai trò; không kết luận từ GRANT đơn lẻ rằng anon đã đọc/ghi được dữ liệu. Tuy nhiên đây là vấn đề least privilege cần lập ma trận object-by-object. Tài liệu hardening draft hiện có phải được đối chiếu lại bằng catalog mới; chưa thực thi SQL thu hồi quyền.

### 8.4. ACL và thuộc tính 8 function public

Catalog routine hiện tại:
- `has_app_role(text[])`: DEFINER; `postgres, service_role`; `search_path=public`.
- `handle_new_auth_user_profile()`: DEFINER; `postgres, service_role`; `search_path=""`.
- `record_finding_support_link_review(...)`: DEFINER; `postgres, service_role`; `search_path=""`; tiếp tục khóa với client do lỗi schema đã ghi ở mục 3.
- `propose_storage_factor_result`, `approve_storage_factor_transition`, `apply_approved_storage_factor_transition`: INVOKER; authenticated có EXECUTE; các bảng đích chưa có policy ghi phù hợp.
- `refresh_lot_balance_assessment`, `refresh_traceability_chain_gate`: INVOKER; anon và authenticated có EXECUTE; bảng đích chưa có policy/quyền ghi phù hợp.

Không mở EXECUTE/GRANT hoặc policy ghi trong bước này. Phải xác định function nào thuộc V1 trước khi lập phương án.

### 8.5. Index và FK

Catalog schema public có 163 index; tất cả đều valid và ready. Trong snapshot thống kê:
- 95 index unique;
- 50 index non-unique có `idx_scan=0`;
- 37 index unique có `idx_scan=0`.

Supabase Advisor trả 50 unused indexes và 24 unindexed foreign keys. Không được xóa index chỉ dựa vào `idx_scan=0`; đặc biệt giữ nguyên PK/UNIQUE cho đến khi có phân tích constraint, workload, plan, table size và thời gian thống kê. Truy vấn FK sơ bộ có thể đưa cả schema hệ thống Auth/Storage vào; danh sách cần được lọc và xác nhận riêng trong schema public trước khi lập đề xuất.

### 8.6. Kết luận cập nhật

1. Thay số liệu 58 policy helper bằng cách diễn đạt chính xác: 58 SELECT + 1 INSERT = 59 policy.
2. Rủi ro least-privilege GRANT cần nâng thành hạng mục ưu tiên, không được đánh đồng với khai thác anon đã chứng minh.
3. Giữ RPC ghi/refresh ở trạng thái chưa tương thích; không tự mở quyền.
4. Index chưa được phân loại để xóa; 0 invalid/not-ready là thông tin tốt nhưng không chứng minh thiết kế index tối ưu.
5. Các kết quả trên là snapshot DEV ngày 04/12/2026, không phải Production và chưa có kiểm thử JWT end-to-end.


---

## 9. Xác nhận policy dependency và function grants — 04/12/2026

Đối chiếu lại `pg_policies` xác nhận chính xác:
- 57 SELECT policy có biểu thức `has_app_role(['CONG_CHUC','LANH_DAO','QUAN_TRI'])`.
- 1 SELECT policy trên `audit_events` có biểu thức `has_app_role(['LANH_DAO','QUAN_TRI'])`.
- 1 INSERT policy trên `finding_support_links` gọi helper trong `WITH CHECK` và thêm kiểm tra trạng thái, nội dung scope/limitation, ít nhất một nguồn và cùng case_version.
- Tổng cộng 59 policy phụ thuộc helper.

Trong khi đó routine ACL không cấp EXECUTE cho authenticated. Đây là mismatch catalog rõ ràng. Chưa chạy test JWT thật trong lần cập nhật này.

Các RPC `propose_storage_factor_result`, `approve_storage_factor_transition`, `apply_approved_storage_factor_transition` có EXECUTE cho authenticated nhưng các bảng đích chưa có policy ghi. Hai RPC `refresh_*` có EXECUTE cho anon/authenticated trong khi bảng đích chỉ có SELECT policy; không mở quyền ghi trước khi chốt scope.



## 10. Đánh giá test harness hiện có và kế hoạch kiểm thử tích hợp JWT

### 10.1. Test hiện có trong nhánh V2

Thư mục `tests/` hiện có:
- `tests/auth.test.ts`
- `tests/audit-fallback.test.ts`
- `tests/browser-pdf-ocr-limits.test.ts`
- `tests/chat-fallback.test.ts`

`tests/auth.test.ts` kiểm thử unit middleware `requireAppRole` bằng mock `globalThis.fetch`, gồm:
- thiếu Bearer token → 401;
- thiếu cấu hình Supabase → 503;
- tài khoản inactive → 403;
- không có role được phép → 403;
- active + role hợp lệ → gọi next;
- lỗi tra cứu role → 503.

CI `.github/workflows/quality.yml` chạy TypeScript check, unit tests và production build.

### 10.2. Những gì test hiện có KHÔNG chứng minh

- Không gọi Supabase Auth thật để xác minh JWT.
- Không chạy PostgREST bằng JWT authenticated thật.
- Không kiểm tra GRANT/RLS thực tế trên từng bảng.
- Không kiểm tra Storage SELECT/INSERT.
- Không kiểm tra role bị thu hồi sau khi session đã tạo.
- Không kiểm tra route QUAN_TRI-only bằng token thật.
- Không kiểm tra audit trigger/event.
- Không kiểm tra session refresh/logout revoke hoặc recovery end-to-end.

Do đó, test middleware mock là cần thiết nhưng **không thay thế integration/security test**.

### 10.3. Bộ test tích hợp đề xuất — môi trường cô lập

Không chạy trên DEV đang có dữ liệu dự án hoặc Production. Cần một Supabase test project/branch riêng, tài khoản giả lập, hồ sơ giả lập, bucket test và dữ liệu không chứa thông tin thật.

| Nhóm | Tình huống | Kết quả mong đợi |
|---|---|---|
| AUTH | Không token / token sai / token hết hạn | 401; không vào route |
| AUTH | Supabase Auth/DB tạm lỗi | 503; fail-closed |
| AUTH | Account inactive | 403 |
| AUTH | Không role / role lạ / role bị thu hồi | 403 hoặc mất quyền ngay theo thiết kế |
| AUTH | CONG_CHUC, LANH_DAO, QUAN_TRI | Chỉ vào đúng route cho phép |
| API | Công chức gọi `/api/admin/users` | 403 |
| API | Công chức gọi parse/audit/chat | Chỉ được xử lý theo quyền và giới hạn tài nguyên |
| API | Giả mạo user_id/role/dossier ID trong payload | Không thay đổi actor/scope đã xác minh |
| RLS | Chủ hồ sơ SELECT/INSERT/UPDATE | Chỉ đúng thao tác được phê duyệt |
| RLS | Người tạo bị thu hồi role nhưng còn active | Không còn quyền nếu chính sách mục tiêu yêu cầu role hợp lệ |
| RLS | Công chức khác đọc/sửa hồ sơ không được giao | Không trả dòng/403 |
| RLS | Lãnh đạo ngoài phạm vi đơn vị | Không trả dòng/403 |
| RLS | Quản trị kỹ thuật truy cập nội dung nghiệp vụ | Chỉ khi có quyền nghiệp vụ riêng |
| CHILD | Gắn checklist của dossier A với document dossier B | FK/RLS từ chối |
| STORAGE | Đọc object của hồ sơ ngoài phạm vi | 403/404 |
| STORAGE | Upload vào hồ sơ người khác | Từ chối nếu chưa được giao quyền upload |
| STORAGE | MIME sai, file quá dung lượng, path giả mạo | Từ chối |
| RPC | Helper với user active/inactive/no role/role lạ | Boolean đúng; không lộ dữ liệu role |
| RPC | Refresh/transition gọi bởi anon | Từ chối |
| RPC | Đề xuất/phê duyệt/áp dụng sai vai trò hoặc sai trạng thái | Từ chối |
| AUDIT | DML qua PostgREST trực tiếp | Trigger ghi đúng actor và đối tượng |
| AUDIT | Client giả actor/role, sửa/xóa audit | Actor bị bỏ qua; update/delete bị từ chối |
| SESSION | Access token hết hạn, refresh token hợp lệ | Refresh hoặc đăng nhập lại theo thiết kế |
| SESSION | Logout | Xóa local session và xử lý refresh token theo chính sách |
| RECOVERY | Link mở ở browser khác, link hết hạn/đã dùng | Xử lý đúng và không tạo session giả |

### 10.4. Điều kiện chuẩn bị test

1. Tạo test project riêng, không dùng DEV hiện tại.
2. Tạo tối thiểu các tài khoản giả lập: active công chức; active lãnh đạo; active quản trị; inactive; không role; role đã bị thu hồi; hai công chức khác nhau.
3. Tạo hồ sơ A/B, phân công A/B, document và checklist giả lập; tạo một hồ sơ không được giao.
4. Lấy JWT từ Supabase Auth thật cho các tài khoản test; không tự ký JWT giả để kết luận RLS.
5. Chạy test qua PostgREST/Storage/API bằng đúng JWT, lưu request/response, timestamp, test ID và kết quả.
6. Không dùng service_role để kiểm thử RLS; chỉ dùng nó trong bước fixture setup/cleanup có kiểm soát, không đưa key vào log.
7. Dữ liệu fixture phải có namespace/prefix test và có kịch bản cleanup đã được kiểm tra.

### 10.5. Cổng nghiệm thu

- Mọi ca positive và negative đều có kết quả, log và người thực hiện.
- Không có ca quyền chéo hồ sơ thành công ngoài phạm vi.
- Không có test nào dựa trên SQL Editor/service_role để tuyên bố RLS đạt.
- Các lỗi helper, policy, Storage và audit được kiểm thử trực tiếp sau thay đổi trên môi trường cô lập.
- Chỉ lập phương án triển khai DEV sau khi test pass và có rollback; triển khai DEV vẫn cần phê duyệt riêng.


## 11. Ma trận fixture và expected result cho kiểm thử V1

Đã bổ sung ma trận API × role × dossier owner × Storage trong `ATTP-application-auth-integration-review.md`. Dữ liệu kiểm thử phải tạo trong Supabase test project riêng:
- U1 active CONG_CHUC, tạo Dossier A.
- U2 active CONG_CHUC, tạo Dossier B.
- U3 active LANH_DAO.
- U4 active QUAN_TRI.
- U5 inactive CONG_CHUC.
- U6 active không role.
- U7 active CONG_CHUC bị thu hồi role sau khi đã đăng nhập.

Mỗi dossier có document, checklist, link và object Storage giả lập. Test expected: U1 chỉ thao tác A; U2 chỉ thao tác B; U3/U4 không có quyền nội dung; U4 chỉ dùng admin users route; U5/U6/U7 bị từ chối; không payload nào được giả mạo actor hoặc scope. Không tạo bảng phân công nhiều cấp.



## 12. Bổ sung test session lifecycle

Test tích hợp cần bổ sung:
- Access token hết hạn + refresh token hợp lệ → refresh đúng một lần, lưu token mới và tiếp tục request.
- Hai request đồng thời gặp 401 → chỉ một refresh in-flight, request còn lại chờ kết quả.
- Refresh token hết hạn/đã revoke → xóa local session và yêu cầu đăng nhập lại.
- Logout → gọi Auth logout/revoke; refresh token cũ không thể tạo session mới.
- Role bị thu hồi sau login → API và direct RLS/Storage đều từ chối.
- Đổi mật khẩu với mật khẩu hiện tại sai → nếu sản phẩm yêu cầu re-auth, phải từ chối trước khi cập nhật.
- Recovery token hash, implicit token, PKCE, link hết hạn/đã dùng và browser khác.

Hiện chưa có test nào trong các tình huống trên; đây là test plan, chưa chạy.


## 13. Exact signatures and V1 client EXECUTE scope

Catalog query ngày 04/12/2026 xác nhận các chữ ký:
- `propose_storage_factor_result(uuid,text,text,uuid[],uuid)`
- `approve_storage_factor_transition(uuid)`
- `apply_approved_storage_factor_transition(uuid)`
- `refresh_lot_balance_assessment(uuid)`
- `refresh_traceability_chain_gate(uuid)`

ACL hiện tại: ba function transition có EXECUTE authenticated; hai function refresh có EXECUTE anon và authenticated. Không thấy route/UI V2 gọi các RPC này; các bảng đích thuộc mô hình legacy ngoài V1.

Draft 02 đã bổ sung đề xuất REVOKE EXECUTE cho anon/authenticated trên năm RPC này, giữ service_role nguyên trạng. Đây là least-privilege proposal; chưa thực thi. Trước khi áp dụng phải xác minh không có external client/cron/Edge Function ngoài cây source V2 đang sử dụng các RPC này.


## 14. Phân biệt test RPC V1 và test legacy tương lai

Các test gọi `has_app_role(text[])` để xác nhận kết quả boolean theo role chỉ chạy khi có workflow assessment được phê duyệt trong tương lai. Trong V1, expected result là client roles (anon/authenticated) **không có EXECUTE** helper và không truy cập các bảng assessment/legacy.

Tương tự, các RPC storage-factor transition/refresh không thuộc V1. V1 chỉ kiểm tra rằng anon/authenticated bị từ chối gọi trực tiếp; không kiểm thử chức năng ghi/transition của chúng cho đến khi có đặc tả và quyền được phê duyệt riêng.
