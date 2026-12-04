# Rà soát tích hợp Auth/API và luồng hồ sơ ATTP — cập nhật theo V2

- Trạng thái: **Rà soát tĩnh mã nguồn và đối chiếu catalog Supabase DEV; chưa kiểm thử JWT end-to-end; chưa thay đổi runtime**
- Repository: `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`
- Nhánh tài liệu review: `safety-review/attp-audit-hardening`
- Nhánh mã nguồn V2 được đối chiếu: `feature/docuguard-v2-hardening`
- Commit V2 đã được ghi nhận trong đợt rà soát trước: `c762693f30e7fccb3486a3741829aad0814c5373`
- File SHA đã đọc lại: `server/auth.ts` = `bc2e6081bc9c20e64f9773b04982d9f0f5a10e13`; `server.ts` = `145041685455bab4b11232b903c6fc4ebc783e0b`; `DocumentAuditor.tsx` = `5912d0af772eca6aaee773a68af24ec25340df57`.
- Supabase DEV: `nresxqsvdhzqoetsvhhr`, trạng thái `ACTIVE_HEALTHY`, PostgreSQL 17.11.
- Ngày rà soát: 04/12/2026.
- Phạm vi: `server/auth.ts`, `server.ts`, `src/utils/auth.ts`, `src/components/AttpDossierReview.tsx`, `src/components/DocumentAuditor.tsx`; catalog grants, routines, policies, indexes; Supabase Security Advisor.
- **Không** sửa mã nguồn, schema, dữ liệu, GRANT/REVOKE, EXECUTE, RLS, Storage, Auth settings, secrets hoặc Vercel.

## 1. Hiệu chỉnh kết luận của tài liệu cũ

Nhận định trước đây rằng repository chưa tích hợp Supabase Auth/Database **không còn đúng với V2**. Nhận định đó dựa trên snapshot mã nguồn cũ và phải được coi là lịch sử, không dùng làm trạng thái hiện tại.

**Kết luận hiện tại:** V2 đã tích hợp Supabase Auth ở mức xác minh Bearer token, tra cứu tài khoản đang hoạt động và role; đã có phân hệ hồ sơ ATTP lưu dữ liệu vào cụm `attp_*` và tải tệp lên Storage riêng tư bằng JWT người dùng. Tuy nhiên, V1 chưa có bằng chứng về quy trình đầu-cuối bền vững nối hồ sơ tiếp nhận với toàn bộ lượt thẩm định, tiêu chí, bằng chứng, phát hiện, kết luận và báo cáo.

## 2. Xác thực và phân quyền API đã có trong mã nguồn

### 2.1. Middleware `requireAppRole`

Mã `server/auth.ts` hiện:
- Đọc `SUPABASE_URL` và `SUPABASE_ANON_KEY`; thiếu cấu hình thì fail-closed với HTTP 503.
- Yêu cầu Bearer token; thiếu token trả 401.
- Gọi Supabase Auth `/auth/v1/user` để xác minh token.
- Dùng chính JWT người dùng để truy vấn `app_users(user_id,is_active)` và `user_roles(role_code)`.
- Yêu cầu đúng một hồ sơ người dùng và `is_active=true`; nếu không trả 403.
- Chỉ chấp nhận role code `CONG_CHUC`, `LANH_DAO`, `QUAN_TRI`; kiểm tra giao với danh sách role được route cho phép.
- Không tin role/user_id do client tự gửi; gắn `authenticatedUser` vào request.
- Lỗi xác minh hoặc Supabase không khả dụng trả 503; token không hợp lệ trả 401.

**Điểm đã có:** xác minh danh tính và vai trò ứng dụng ở middleware server-side, fail-closed khi không xác minh được.

**Điểm chưa được chứng minh:** kiểm tra phạm vi hồ sơ được phân công, đơn vị/lĩnh vực phụ trách, trạng thái hồ sơ, quyền với từng object/tài liệu và cơ chế thu hồi role trong mọi API. Middleware chỉ kiểm tra role chung, không tự giải quyết assignment/scope.

### 2.2. Route backend đã ghi nhận

Theo rà soát mã V2:
- `POST /api/parse-document`
- `POST /api/audit-document`
- `POST /api/batch-audit-documents`
- `GET /api/ai-status`
- `POST /api/chat`
- `GET /api/session`
- `GET /api/admin/users` — giới hạn `QUAN_TRI`
- `GET /api/health` — route health, không phải API nghiệp vụ có dữ liệu hồ sơ.

Các route nghiệp vụ đã gắn `requireAppRole` theo ma trận role tương ứng trong mã. Chưa thực hiện HTTP test bằng token thật trong đợt này; đây là kết luận rà soát tĩnh.

### 2.3. Service role

Trong `server.ts` đã đọc, `SUPABASE_SERVICE_ROLE_KEY` chỉ được dùng cho route quản trị đọc danh sách tài khoản Auth và ghép profile/role; route có middleware `QUAN_TRI`. Không thấy service_role được dùng cho CRUD hồ sơ ATTP thông thường. Cần tiếp tục kiểm tra biến môi trường thực tế, bundle/source map và log khi thực hiện kiểm thử triển khai; rà soát mã không chứng minh secrets chưa từng bị lộ ở nơi khác.

## 3. Phân hệ hồ sơ và Storage đã có

`AttpDossierReview.tsx`:
- Gọi Supabase REST bằng JWT người dùng cho `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links`.
- Tạo hồ sơ và checklist; lưu metadata tài liệu; tải tệp lên bucket `attp-dossiers-private` bằng JWT người dùng.
- Luồng parse PDF/DOCX dùng API được xác thực; OCR PDF scan có nhánh xử lý trên trình duyệt và yêu cầu người dùng xác nhận nội dung.
- Giới hạn kích thước trong mã là 25 MiB, phù hợp giới hạn bucket đã ghi nhận; cần kiểm thử MIME thực tế và giới hạn ở tầng API/Storage.

`DocumentAuditor.tsx`:
- Gọi API được xác thực để parse/audit; có OCR cục bộ cho ảnh/PDF scan và yêu cầu người dùng đối chiếu/xác nhận.
- Trong mã đã kiểm tra, kết quả thẩm định của phân hệ này chủ yếu nằm trong UI state; chưa thấy lưu thành bản ghi có cấu trúc trong `cases/assessment_*` hoặc liên kết với hồ sơ `attp_dossiers`.

## 4. Khoảng trống tích hợp nghiệp vụ V1

Chưa thấy route CRUD/điều phối cho:
- `cases`, `case_versions`, `assessment_runs`, `assessment_questions`
- `findings`, `evidence_items`, `finding_support_links`

Chưa có bằng chứng mã V2 thực hiện chuỗi bền vững:
**Hồ sơ tiếp nhận → tài liệu gốc → OCR/trích xuất có provenance → tiêu chí đã được phê duyệt → dữ kiện/bằng chứng → phát hiện → rà soát → kết luận trong phạm vi hồ sơ → báo cáo có phiên bản và audit.**

Đặc tả BB2.6 có 89 tiêu chí không đồng nghĩa 89 tiêu chí đã được nạp vào cấu hình runtime. Snapshot DEV được ghi nhận trước đó chỉ có 8 `assessment_questions`; phải xác minh lại trước khi nạp dữ liệu hoặc nghiệm thu.

## 5. Đối chiếu catalog bảo mật Supabase DEV ngày 04/12/2026

### 5.1. RLS/policies

Truy vấn `pg_policies` hiện trả:
- 64 policy SELECT, tất cả target `authenticated`.
- 5 policy INSERT, 3 UPDATE, 1 DELETE.
- Trong 64 policy SELECT có 58 policy gọi `has_app_role(text[])`.
- Có thêm 1 policy INSERT gọi helper này.
- Tổng cộng **59 policy** phụ thuộc `has_app_role`.

ACL routine hiện cho thấy `has_app_role(text[])` chỉ có EXECUTE cho `postgres` và `service_role`, không có `authenticated`. Đây là lỗi tương thích có thật đối với các truy vấn authenticated đi qua 59 policy nói trên. Không được tự cấp lại EXECUTE trước khi có test role/scope và xác định chính xác các bảng V1 sẽ sử dụng.

Các policy của cụm `attp_*` được rà soát trước đó dùng `auth.uid()`, `app_users`, `user_roles` và quyền nhìn thấy hồ sơ cha; không gọi helper. Vì vậy lỗi helper không tự động chứng minh CRUD `attp_*` đang hỏng. Vẫn phải kiểm thử bằng JWT cho chủ hồ sơ, người không có role, tài khoản inactive, lãnh đạo, quản trị và người bị thu hồi quyền.

### 5.2. GRANT bảng

Truy vấn `information_schema.role_table_grants` hiện cho thấy trên schema `public`:
- `anon`: 57 đối tượng có đủ các quyền DELETE, INSERT, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE.
- `authenticated`: 63 đối tượng có DELETE, REFERENCES, TRIGGER, TRUNCATE, UPDATE; 64 có INSERT; 70 có SELECT.
- `service_role`: 70 đối tượng có đủ các quyền được liệt kê.

Đây là dấu hiệu cấp quyền bảng rộng hơn mức cần thiết, cần phân tích theo từng bảng/đối tượng và đối chiếu với RLS, view, function và luồng ứng dụng. Không diễn giải thành bằng chứng anon có thể đọc/ghi dữ liệu thực tế: RLS, policy, schema exposure và đường truy cập API vẫn quyết định khả năng thao tác thực tế. Tuy nhiên, quyền dư thừa làm giảm nguyên tắc least privilege và cần được xử lý trong một phương án riêng có test/rollback.

### 5.3. Function ACL

Catalog hiện có 8 function public. Các điểm chính:
- `has_app_role(text[])`: SECURITY DEFINER; EXECUTE chỉ `postgres`, `service_role`; `search_path=public`.
- `handle_new_auth_user_profile()`: SECURITY DEFINER; chỉ `postgres`, `service_role`; `search_path=""`; trigger-only.
- `record_finding_support_link_review(...)`: SECURITY DEFINER; chỉ `postgres`, `service_role`; `search_path=""`; giữ khóa cho client do lỗi tham chiếu schema đã phát hiện trước đó.
- Ba function chuyển trạng thái yếu tố bảo quản là SECURITY INVOKER, EXECUTE cho authenticated; bảng đích hiện chưa có policy ghi phù hợp.
- Hai function refresh cân đối lô/cổng truy xuất là SECURITY INVOKER, EXECUTE cho anon và authenticated; quyền ghi bảng đích chưa tương thích. EXECUTE của anon là dư thừa, nhưng chưa được thu hồi trong đợt này.

### 5.4. Index và khóa ngoại

Catalog hiện ghi nhận 163 index trên schema public:
- 0 index invalid; 0 index not-ready.
- 95 index unique (bao gồm PK/unique constraint).
- 50 index non-unique có `idx_scan=0` tại thời điểm snapshot thống kê.
- 37 index unique có `idx_scan=0`.

Supabase Advisor ghi nhận 50 unused indexes và 24 unindexed foreign keys. Không xóa index chỉ vì `idx_scan=0`: thống kê có thể bị reset, môi trường DEV ít tải, và index unique/PK bảo vệ toàn vẹn dữ liệu. Cần đối chiếu truy vấn thực tế, kích thước bảng, plan, workload, constraint và thời gian thu thập thống kê trước khi đề xuất thay đổi. Danh sách FK chưa có index phải lọc schema ứng dụng; truy vấn kiểm kê sơ bộ có thể bao gồm bảng hệ thống Auth/Storage nên không dùng nguyên danh sách sơ bộ để kết luận.

## 6. Supabase Security Advisor

Ngày 04/12/2026, `get_issues(type=all,severity=info)` trả:
- **Warning:** Leaked Password Protection Disabled — Auth chưa bật kiểm tra mật khẩu bị lộ.
- **Performance info:** 24 unindexed foreign keys.
- **Performance info:** 50 unused indexes.

Đây là cảnh báo hiện tại của DEV. Chưa bật cấu hình Auth trong lần rà soát này; chưa xóa/thêm index.

## 7. Ma trận trạng thái

| Hạng mục | Trạng thái hiện tại | Bằng chứng còn thiếu / bước cần làm |
|---|---|---|
| Supabase Auth | Đã tích hợp trong V2 | Test login/logout/refresh/recovery, token hết hạn, tài khoản bị khóa |
| Middleware API | Đã có `requireAppRole` | Test 401/403/503, role spoofing, mọi route và giới hạn scope |
| CRUD hồ sơ `attp_*` | Đã có | Test JWT theo role, creator, leader, inactive/revoked, hồ sơ ngoài phạm vi |
| Storage private | Đã có luồng upload/read qua JWT | Test upload/download trái quyền, MIME, path traversal, dung lượng, orphan object |
| Kết quả OCR/audit | Có xử lý và hiển thị | Chưa có persist/provenance đầy đủ nối với hồ sơ/assessment |
| `cases/assessment_*` | Có schema và dữ liệu DEV | Helper ACL đang chặn; chưa có API orchestration V1 và test JWT |
| Phân công hồ sơ | Ngoài phạm vi V1; không có assignment table | Dùng `created_by` làm chủ hồ sơ; active + CONG_CHUC; chuyển giao là yêu cầu mở rộng |
| Audit trail | Chưa chứng minh bao phủ đầy đủ | Thiết kế actor/action/reason/object/version/before-after/request ID và test mọi thao tác |
| Least-privilege grants | Chưa đạt theo catalog grants hiện tại | Lập ma trận quyền theo object và kiểm thử regression trước thay đổi |
| RPC | Có 8 function, nhiều điểm không tương thích | Phân loại V1/ngoài V1, rà soát body/ACL/search_path, không mở quyền khi chưa test |
| Index/FK | Index đều valid/ready; advisor cảnh báo | Rà soát workload/plan và 24 FK theo schema; không tự xóa index |
| Password protection | Advisor cảnh báo chưa bật | Đánh giá tác động người dùng và trình phương án cấu hình; chưa thay đổi |

## 8. Kế hoạch kiểm thử bắt buộc trước khi đề xuất thay đổi runtime

1. Tạo ma trận API × role × trạng thái tài khoản × hồ sơ được giao × hành động.
2. Kiểm thử token thiếu/sai/hết hạn; inactive; không role; nhiều role; role không phù hợp.
3. Kiểm thử giả mạo `user_id`, `role_code`, `created_by`, dossier ID và storage path trong body/query; V1 không có assignment payload.
4. Kiểm thử chủ hồ sơ, người được giao, người không được giao, lãnh đạo theo phạm vi và quản trị kỹ thuật.
5. Kiểm thử RLS trực tiếp bằng JWT thật đối với `attp_*` và `cases/assessment_*`; không dùng SQL editor/service_role làm bằng chứng thay thế.
6. Kiểm thử upload/download Storage theo từng vai trò và hồ sơ ngoài phạm vi.
7. Kiểm thử RPC cả đường cho phép và từ chối, kể cả gọi trực tiếp qua PostgREST.
8. Kiểm thử audit event: actor, role snapshot, object, action, timestamp, reason, before/after/version, request ID; thử sửa/xóa lịch sử.
9. Kiểm thử end-to-end từ hồ sơ tiếp nhận đến báo cáo; chứng minh dữ liệu nguồn, provenance OCR và tiêu chí phiên bản.
10. Chạy build/unit/integration/security tests trên nhánh thử nghiệm; lưu log và kết quả có thể tái lập.

## 9. Kết luận điều phối

- Không còn đúng khi nói V2 chưa có Supabase Auth. Tài liệu cũ đã được cập nhật theo mã hiện hành.
- V2 đã có xác thực và phân hệ lưu hồ sơ; chưa có bằng chứng về workflow thẩm định V1 đầu-cuối.
- Rủi ro quyền bảng rộng, helper ACL, RPC và audit phải được giải quyết theo thứ tự phụ thuộc; không xử lý bằng một lệnh GRANT đơn lẻ.
- Không thay đổi bất kỳ quyền, cấu hình, dữ liệu hoặc mã nguồn nào trong đợt cập nhật tài liệu này.
- Chỉ sau khi hoàn thành ma trận đối chiếu và kiểm thử trong môi trường cô lập mới lập phương án sửa code/database; mọi thao tác runtime cần phê duyệt riêng.



## 10. API × vai trò và trạng thái session — bổ sung rà soát mã V2

### 10.1. Ma trận route × role hiện tại

| Route | Vai trò được middleware cho phép | Phạm vi dữ liệu |
|---|---|---|
| `POST /api/parse-document` | CONG_CHUC, LANH_DAO, QUAN_TRI | Middleware kiểm tra role; chưa kiểm tra dossier assignment |
| `POST /api/audit-document` | CONG_CHUC, LANH_DAO, QUAN_TRI | Middleware kiểm tra role; xử lý tài liệu không có persist assessment đã chứng minh |
| `POST /api/batch-audit-documents` | CONG_CHUC, LANH_DAO, QUAN_TRI | Như trên; cần kiểm thử giới hạn số lượng/kích thước và lạm dụng |
| `GET /api/ai-status` | CONG_CHUC, LANH_DAO, QUAN_TRI | Trạng thái dịch vụ; không phải quyền hồ sơ |
| `POST /api/chat` | CONG_CHUC, LANH_DAO, QUAN_TRI | Middleware kiểm tra role; chưa gắn hội thoại vào dossier/case có lưu vết |
| `GET /api/session` | CONG_CHUC, LANH_DAO, QUAN_TRI | Trả thông tin session/role đã xác minh |
| `GET /api/admin/users` | QUAN_TRI | Route quản trị; sử dụng service_role trong server để đọc Auth users và ghép profile/role |
| `GET /api/health` | Không yêu cầu role | Chỉ health endpoint; phải tránh trả secrets, cấu hình nhạy cảm hoặc dữ liệu nội bộ |

Tất cả các route nghiệp vụ trên đều kiểm tra role chung ở backend, nhưng **không có bằng chứng middleware kiểm tra hồ sơ cụ thể được giao**. Route-level role gate không thay thế RLS theo dossier scope.

### 10.2. Session và khôi phục mật khẩu

Mã frontend hiện có:
- Đăng nhập email/mật khẩu qua Supabase Auth.
- Magic link/OTP với PKCE.
- Khôi phục mật khẩu qua `/auth/v1/recover`, xử lý callback recovery và cập nhật mật khẩu bằng recovery token.
- Lưu session trong `sessionStorage`; PKCE verifier/flow dùng `localStorage`.
- Kiểm tra token với Supabase Auth và xác minh lại `app_users.is_active` cùng role khi khởi tạo ứng dụng.

Điểm cần kiểm thử/hoàn thiện:
- Chưa thấy cơ chế chủ động refresh access token bằng refresh token; token hết hạn có thể khiến người dùng phải đăng nhập lại.
- `signOut()` hiện xóa session cục bộ; chưa thấy gọi endpoint logout để thu hồi refresh token ở phía Auth.
- Cần kiểm tra callback recovery ở các trường hợp mở link khác trình duyệt, token fragment/query, link hết hạn/đã dùng, nhiều email khôi phục và rate limit.
- Cần kiểm thử session hết hạn khi người dùng đang thao tác; giao diện phải xử lý 401/503 rõ ràng và không giữ trạng thái đã xác thực giả.

Các điểm này là nhận định rà soát tĩnh; chưa thực hiện request thử trên tài khoản thật và chưa kết luận lỗi vận hành đã xảy ra.


## 11. Audit trail — kết quả kiểm tra trực tiếp ngày 04/12/2026

- Bảng `audit_events` hiện có các cột `id`, `entity_type`, `entity_id`, `action`, `detail`, `created_at`; không có actor ID/role snapshot/request ID/reason chuyên biệt.
- Policy hiện tại chỉ có SELECT cho `LANH_DAO`/`QUAN_TRI` qua `has_app_role`; không có policy INSERT/UPDATE/DELETE cho authenticated.
- Không có trigger trên schema `public` trong kết quả truy vấn `information_schema.triggers`.
- DEV có 10 dòng audit, từ 07/10/2026; đây không phải bằng chứng audit các thao tác V2.
- Các mã frontend/backend đã kiểm tra chưa thấy ghi `audit_events` cho hồ sơ, tài liệu, liên kết, OCR, kết quả thẩm định, báo cáo hoặc quản trị tài khoản.

Tôi đã bổ sung thiết kế audit trail review-only trong `ATTP-database-hardening-review.md`, bao gồm event taxonomy, actor trust, trigger/backend event, nguyên tắc bất biến, redaction và 14 ca nghiệm thu. Không tạo tài liệu audit trùng lặp và không cấp quyền INSERT cho client.


## 12. Test coverage hiện có và khoảng trống nghiệm thu

Nhánh V2 có `tests/auth.test.ts` với 6 nhóm kiểm thử unit middleware dựa trên mock fetch: thiếu token, thiếu cấu hình, inactive, role không hợp lệ, active+role hợp lệ và lỗi tra cứu role. CI chạy TypeScript check, unit tests và production build.

Chưa có test tích hợp dùng JWT Supabase thật, PostgREST/RLS, Storage, thu hồi role sau khi đăng nhập, route QUAN_TRI-only, audit trail hoặc session refresh/logout/recovery end-to-end. Các test unit hiện tại không chứng minh quyền truy cập dữ liệu thật.

Bộ test tích hợp JWT và Storage đã được bổ sung vào `ATTP-rpc-rls-compatibility-matrix.md`; chỉ chạy trên Supabase test project cô lập với tài khoản/hồ sơ giả lập. Không dùng service_role để kết luận RLS đạt.


## 14. Đối chiếu mã nguồn V2 với đối tượng Supabase thực tế

Đã rà soát toàn bộ cây `src/`, `server/`, `api/` trên nhánh V2:
- Frontend chỉ truy cập trực tiếp 4 bảng `attp_*` qua `AttpDossierReview.tsx`.
- Middleware Auth đọc `app_users` và `user_roles` bằng JWT người dùng.
- Admin route đọc `auth.users`, `app_users`, `user_roles` bằng service_role, chỉ sau `QUAN_TRI`.
- Upload/read file hồ sơ qua bucket private bằng JWT.
- `DocumentAuditor` gọi parse/audit API; chưa thấy ghi vào `cases/assessment_*` hoặc `audit_events`.
- Không thấy V2 code path dùng trực tiếp các bảng assessment, finding, evidence, audit hoặc RPC bảo quản.

Vì vậy, draft GRANT cũ cấp SELECT trên toàn bộ public schema là quá rộng so với code V2. Đã thu hẹp draft 01 theo đúng 6 bảng SELECT và các thao tác DML đang được gọi. Đây vẫn là draft, chưa thực thi và cần kiểm thử trên test project.


## 15. Khóa phạm vi role V1 theo tài liệu nghiệp vụ

Tài liệu phạm vi V1 xác định quản lý phân công nhiều cấp/phòng ban là ngoài phạm vi; SOP chỉ giao công chức chuyên môn kiểm tra/xác nhận sản phẩm hỗ trợ. Do đó, không triển khai assignment table hoặc workflow lãnh đạo duyệt nhiều cấp trong V1.

Mô hình least-privilege đề xuất:
- `CONG_CHUC` active: xử lý hồ sơ do chính mình tạo.
- `LANH_DAO`: không mặc nhiên xem/sửa hồ sơ V1; chỉ mở read-only/review nếu có quyết định nghiệp vụ riêng.
- `QUAN_TRI`: quản trị tài khoản/kỹ thuật; không mặc nhiên xem nội dung hồ sơ.
- `created_by` là chủ hồ sơ; phải còn active và role CONG_CHUC tại mỗi lần truy cập.
- Các route parse/audit/batch xử lý nội dung hồ sơ nên giới hạn CONG_CHUC; route quản trị tài khoản vẫn QUAN_TRI.

Mã hiện tại đang cho phép LANH_DAO/QUAN_TRI truy cập rộng qua policy hồ sơ và middleware API. Đây là sai khác so với phạm vi V1 cần xử lý trong phương án bảo mật, không phải lý do mở rộng sản phẩm.


## 16. Ma trận quyền mục tiêu V1 — API × vai trò × hồ sơ × Storage

Ma trận này phản ánh phạm vi sản phẩm V1 một công chức chuyên môn; chưa phải cấu hình đã triển khai.

### 16.1. API

| Route | Hiện trạng mã | Quyền mục tiêu V1 | Lý do |
|---|---|---|---|
| `POST /api/parse-document` | CONG_CHUC, LANH_DAO, QUAN_TRI | CONG_CHUC | Xử lý tài liệu hồ sơ nghiệp vụ |
| `POST /api/audit-document` | CONG_CHUC, LANH_DAO, QUAN_TRI | CONG_CHUC | Phân tích nội dung hồ sơ |
| `POST /api/batch-audit-documents` | CONG_CHUC, LANH_DAO, QUAN_TRI | CONG_CHUC | Xử lý hàng loạt tài liệu hồ sơ |
| `POST /api/chat` | CONG_CHUC, LANH_DAO, QUAN_TRI | CONG_CHUC | Trợ lý gắn với nhiệm vụ thẩm định |
| `GET /api/ai-status` | CONG_CHUC, LANH_DAO, QUAN_TRI | Mọi tài khoản active có role hợp lệ | Chỉ trạng thái dịch vụ, không trả nội dung hồ sơ |
| `GET /api/session` | CONG_CHUC, LANH_DAO, QUAN_TRI | Mọi tài khoản active có role hợp lệ | Thông tin phiên và role |
| `GET /api/admin/users` | QUAN_TRI | QUAN_TRI | Quản trị tài khoản; không mở quyền dossier |
| `GET /api/health` | Public | Public, phản hồi tối thiểu | Không trả secret, thông tin cấu hình hoặc dữ liệu người dùng |

### 16.2. Bảng và hành động

| Đối tượng | CONG_CHUC active — chủ hồ sơ | CONG_CHUC khác | LANH_DAO | QUAN_TRI |
|---|---|---|---|---|
| `app_users`, `user_roles` | SELECT dòng của mình | SELECT dòng của mình | SELECT dòng của mình | SELECT dòng của mình; quản trị qua API riêng |
| `attp_dossiers` | SELECT/INSERT; UPDATE chỉ khi chức năng được mở | Không | Không mặc định | Không |
| `attp_dossier_documents` | SELECT/INSERT/PATCH soft-remove của hồ sơ mình | Không | Không mặc định | Không |
| `attp_dossier_checklist_items` | SELECT/INSERT của hồ sơ mình | Không | Không mặc định | Không |
| `attp_dossier_document_links` | SELECT/INSERT; DELETE chỉ sau audit | Không | Không mặc định | Không |
| Storage `attp-dossiers-private` | Upload/read trong dossier mình | Không | Không mặc định | Không |
| `cases/assessment_*`, `findings`, `evidence_items`, `audit_events` | Không cấp quyền client trong V1 hiện tại | Không | Không | Không; audit reader là quyền riêng cần phê duyệt |

### 16.3. Quy tắc trạng thái

- Inactive: từ chối mọi truy cập nghiệp vụ dù role còn tồn tại.
- Bị thu hồi role CONG_CHUC: từ chối dossier ngay cả khi JWT cũ còn hiệu lực.
- Active LANH_DAO nhưng không có role CONG_CHUC: không có quyền dossier mặc định.
- Active QUAN_TRI: chỉ quản trị tài khoản qua route được giới hạn; không có quyền nội dung hồ sơ.
- User A và B: không đọc/sửa/parse/download hồ sơ của nhau.
- Nhiều role: quyền dữ liệu hồ sơ không tự mở rộng chỉ vì có thêm role lãnh đạo/quản trị; mọi tổ hợp role phải được test rõ.

### 16.4. Fixture test project

| Tài khoản | Trạng thái | Role | Hồ sơ fixture |
|---|---|---|---|
| U1 | Active | CONG_CHUC | Dossier A do U1 tạo |
| U2 | Active | CONG_CHUC | Dossier B do U2 tạo |
| U3 | Active | LANH_DAO | Không tạo hồ sơ |
| U4 | Active | QUAN_TRI | Không tạo hồ sơ |
| U5 | Inactive | CONG_CHUC | Có hồ sơ cũ A5 |
| U6 | Active | Không role | Không tạo hồ sơ |
| U7 | Active | CONG_CHUC đã bị thu hồi sau login | Có hồ sơ cũ A7 |

Mỗi dossier cần ít nhất một document, một checklist item, một document link và một object Storage test. Dữ liệu phải giả lập, không dùng hồ sơ thật.

### 16.5. Expected results trọng yếu

- U1 đọc/ghi hồ sơ A; U1 không đọc được hồ sơ B.
- U2 đọc/ghi hồ sơ B; U2 không đọc được hồ sơ A.
- U3/U4 không truy cập nội dung hồ sơ hoặc file; U4 chỉ đọc danh sách tài khoản qua admin route.
- U5/U6/U7 bị từ chối mọi thao tác dossier và Storage.
- Payload giả mạo `created_by`, `user_id`, `role_code`, dossier ID hoặc storage path không làm thay đổi actor/scope.
- Bất kỳ thao tác unlink/soft-remove nào phải tạo audit event; nếu chưa có audit thì không nghiệm thu thao tác đó.
- Các bảng assessment/legacy không được truy cập qua PostgREST bằng authenticated trong V1.



## 17. Vòng đời session — xác minh lại trực tiếp mã V2

### 17.1. Hiện trạng mã

- `AuthSession` có `access_token`, `refresh_token?`, `expires_at?`; dữ liệu session được lưu trong `sessionStorage`.
- `signInWithPassword` nhận session từ `/auth/v1/token?grant_type=password`.
- Magic link/OTP dùng PKCE; verifier được lưu trong `localStorage`.
- `resolveAuthCallback` xử lý PKCE, token_hash và recovery access token.
- `validateCurrentSession` gọi `/auth/v1/user`, rồi đọc `app_users` và `user_roles`; lỗi xác minh sẽ xóa session cục bộ.
- `authenticatedFetch` chỉ gắn access token hiện có vào request; không có nhánh refresh khi 401.
- Không tìm thấy request `grant_type=refresh_token`.
- `signOut()` chỉ xóa session trong `sessionStorage`; không gọi `/auth/v1/logout`.
- `changeCurrentPassword(currentPassword,newPassword)` không xác minh `currentPassword` với Supabase Auth; giá trị này chỉ được dùng để ngăn đặt mật khẩu mới giống chuỗi người dùng nhập. UI vẫn yêu cầu nhập mật khẩu hiện tại, nên hiện trạng giao diện và kiểm tra backend không tương ứng.
- `updatePasswordWithRecoveryToken` dùng recovery token để PUT `/auth/v1/user`; cần kiểm thử việc dọn session và URL sau khi đổi mật khẩu.

### 17.2. Rủi ro và hệ quả

1. Khi access token hết hạn trong phiên, ứng dụng không tự refresh; API có thể trả 401 và người dùng phải đăng nhập lại.
2. Logout chỉ xóa token trên trình duyệt hiện tại; chưa có bằng chứng refresh token bị revoke ở Auth server.
3. Nếu refresh token bị sao chép trước logout, việc xóa local session không tự làm token đó mất hiệu lực.
4. Trường nhập “Mật khẩu hiện tại” tạo kỳ vọng re-authentication nhưng mã không xác minh mật khẩu đó. Cần chọn một trong hai: bỏ trường này và dựa trên session hợp lệ, hoặc thực hiện re-auth bằng mật khẩu hiện tại trước khi đổi.
5. Vai trò bị thu hồi được middleware backend kiểm tra lại trên mỗi request API; tuy nhiên RLS creator branch và Storage owner branch hiện tại vẫn cần sửa để không duy trì quyền direct REST/Storage.

### 17.3. Phương án kỹ thuật cần lập sau test

- Cài refresh flow dùng refresh_token, xử lý refresh đồng thời, token rotation và lỗi refresh; không ghi token vào log.
- Logout gọi Supabase Auth logout/revoke phù hợp, sau đó xóa local session; kiểm thử cả refresh token cũ.
- Xử lý 401/refresh failure một lần, tránh vòng lặp retry.
- Chuẩn hóa password change: re-auth thật hoặc bỏ trường mật khẩu hiện tại; giữ chính sách độ dài và thông báo.
- Kiểm thử recovery: token_hash, implicit recovery token, PKCE callback cùng trình duyệt, link hết hạn/đã dùng, browser khác và URL cleanup.

Chưa sửa mã trong đợt rà soát này.


## 18. Kết luận trạng thái tích hợp V2 so với mục tiêu V1

V2 có Auth, middleware, CRUD dossier, Storage private và các API xử lý tài liệu. Tuy nhiên, quyền hiện tại rộng hơn phạm vi sản phẩm: ba role đều vào API xử lý hồ sơ; RLS dossier mở cho LANH_DAO/QUAN_TRI; creator active giữ quyền khi mất role; Storage read có nhánh owner_id. Session không refresh và logout không revoke. Audit trail chưa có đường ghi nghiệp vụ.

Mục tiêu V1 là một CONG_CHUC active xử lý hồ sơ do mình tạo; không xây phân công nhiều cấp; LANH_DAO/QUAN_TRI không mặc nhiên xem nội dung. Ma trận chi tiết và thứ tự khắc phục đã được ghi trong `ATTP-database-hardening-review.md`. Chưa sửa runtime.


## 19. Giới hạn thực tế của phân hệ quản trị tài khoản

Rà soát `server.ts`, `AdminUsers.tsx` và toàn bộ route backend:
- Có `GET /api/admin/users`, giới hạn `QUAN_TRI`, dùng service_role để đọc danh sách Auth users và ghép `app_users/user_roles`.
- Không thấy `POST/PATCH/PUT/DELETE /api/admin/users` hoặc route khác để tạo/khóa tài khoản, cấp/thu hồi role.
- `app_users` và `user_roles` chỉ có SELECT self cho authenticated; không có policy ghi client.
- Vì vậy, V2 hiện chỉ có màn hình/route đọc danh sách người dùng; chưa có chức năng quản trị vòng đời tài khoản/role đầy đủ. Không mô tả QUAN_TRI là đã có khả năng cấp/thu hồi role qua ứng dụng.
- Nếu cần quản trị tài khoản trong tương lai, phải thiết kế API riêng, kiểm tra người thực hiện, role mục tiêu, self-escalation, hai người phê duyệt nếu cần, audit bất biến và rollback; không mở INSERT/UPDATE trực tiếp trên `user_roles` cho authenticated.
