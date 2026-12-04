# Thiết kế phân quyền RLS theo vai trò và phạm vi hồ sơ ATTP

- Trạng thái: **Tài liệu thiết kế để phản biện; chưa phải migration**
- Phạm vi: Supabase/PostgreSQL, schema `public`, ba vai trò `CONG_CHUC`, `LANH_DAO`, `QUAN_TRI`
- Nhánh: `safety-review/attp-audit-hardening`
- Dữ liệu kiểm tra: catalog, cột, khóa ngoại và `pg_policies` đọc trực tiếp từ project tại thời điểm lập tài liệu
- Nguyên tắc: không thay đổi dữ liệu, schema, RLS, Storage, Production hoặc quyền người dùng trong bước này

## 1. Kết luận thiết kế

**Chưa đủ điều kiện để viết chính sách RLS phân quyền theo hồ sơ một cách an toàn.** Cơ sở dữ liệu hiện có bảng vai trò và người dùng hoạt động, nhưng chưa phát hiện bảng phân công hồ sơ/case cho công chức hoặc phạm vi đơn vị/phòng ban.

Nếu chỉ dựa vào vai trò:
- Công chức chỉ nhìn thấy hồ sơ do chính mình tạo theo policy hiện tại; chưa có cơ chế để nhìn hồ sơ được lãnh đạo giao.
- Lãnh đạo và quản trị đang có khả năng xem/sửa hồ sơ ATTP do người khác tạo theo policy trên `attp_dossiers`; phạm vi chưa được giới hạn theo đơn vị hoặc quyết định phân công.
- Các bảng nghiệp vụ đánh giá như `assessment_runs`, `case_versions`, `traceability_links`, `storage_factor_assessments`, `lot_balance_assessments`, `chain_gate_assessments` đang dùng policy SELECT dựa chủ yếu vào việc có một trong ba vai trò, không kiểm tra hồ sơ/case được giao.
- Vì vậy, **không được triển khai policy mới theo kiểu “có vai trò là xem được tất cả”**. Cần hoàn thiện mô hình phân công và xác định ranh giới giữa hai mô hình dữ liệu `attp_dossiers` và `cases/case_versions` trước.

## 2. Hiện trạng đã xác minh từ catalog

### 2.1. Danh mục vai trò và người dùng

- `user_roles` có hai cột `user_id`, `role_code`.
- CHECK constraint của `user_roles.role_code` giới hạn đúng ba giá trị: `CONG_CHUC`, `LANH_DAO`, `QUAN_TRI`.
- `app_users` có `user_id`, `display_name`, `is_active`, `created_at`.
- `app_users` và `user_roles` có policy SELECT cho người dùng đọc chính hồ sơ/role của mình.
- Không thấy thuộc tính đơn vị, phòng ban, bộ phận, chức vụ hoặc phạm vi quản lý trong hai bảng này.

### 2.2. Mô hình hồ sơ ATTP

`attp_dossiers` có các trường chính:
- `id`, `code`, `facility_name`, `address`, `facility_type`, `procedure`, `status`
- `created_by`, `created_at`, `updated_at`

Chưa thấy trường `assigned_to`, `assigned_by`, `assigned_at`, `department_id`, `unit_id` hoặc bảng phân công riêng.

Các bảng con:
- `attp_dossier_documents`: có `dossier_id`, `created_by`, thông tin file/OCR.
- `attp_dossier_checklist_items`: có `dossier_id`, `created_by`.
- `attp_dossier_document_links`: có `dossier_id`, `checklist_item_id`, `document_id`, `created_by`.

Các policy SELECT của bảng con kiểm tra sự tồn tại của hồ sơ cha. Vì policy trên hồ sơ cha tiếp tục giới hạn theo người tạo hoặc vai trò lãnh đạo/quản trị, quyền trên bảng con hiện phụ thuộc vào phạm vi đọc của hồ sơ cha. Tuy nhiên, INSERT/UPDATE/DELETE của các bảng con cần được rà soát lại sau khi chốt mô hình phân công; không coi điều kiện “có hồ sơ cha” là bằng chứng đã kiểm tra đầy đủ vai trò, trạng thái và người được giao.

Policy hiện tại trên `attp_dossiers`:
- SELECT: người dùng đang hoạt động và (là người tạo **hoặc** có vai trò `LANH_DAO`/`QUAN_TRI`).
- INSERT: người dùng hoạt động, có một trong ba vai trò, `created_by = auth.uid()`.
- UPDATE: người dùng hoạt động và (là người tạo **hoặc** có vai trò `LANH_DAO`/`QUAN_TRI`); `WITH CHECK` hiện cũng cho phép cùng điều kiện.
- Không thấy policy DELETE trên bảng hồ sơ trong tập policy đã kiểm tra.

### 2.3. Mô hình case/đánh giá

- `cases`: `id`, `case_code`, `procedure_type`, `status`, `created_at`; không có trường người tạo/người được giao/đơn vị.
- `case_versions`: `id`, `case_id`, `version_no`, `submitted_at`, `version_type`, `note`, `created_at`; không có trường phân công.
- `assessment_runs` liên kết `case_versions` qua `case_version_id`.
- Các bảng kết quả/đánh giá liên kết tới `assessment_runs` hoặc `case_versions`.

Policy SELECT hiện tại trên một số bảng đánh giá (ví dụ `assessment_runs`, `case_versions`, `traceability_links`, `storage_factor_assessments`, `lot_balance_assessments`, `chain_gate_assessments`) dựa vào `has_app_role(ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI'])` hoặc điều kiện tương đương. Đây là kiểm tra tư cách nhân sự, không phải kiểm tra hồ sơ được giao.

Catalog các bảng không cho thấy bảng tên hoặc cột rõ ràng về phân công như `assign`, `staff`, `department`, `team`. Kết luận này giới hạn ở schema/catalog được truy vấn; cần đối chiếu thêm luồng nghiệp vụ và mã nguồn trước khi khẳng định không có phân công ở tầng ứng dụng.

### 2.4. Hai mô hình hồ sơ chưa được nối rõ

`attp_dossiers` và `cases/case_versions` là hai chuỗi dữ liệu riêng, không thấy khóa ngoại nối trực tiếp trong các quan hệ được kiểm tra. Không được tự giả định một `attp_dossier` tương ứng duy nhất với một `case`, hoặc lấy `created_by` của bảng này để suy ra quyền trên bảng kia.

Đây là điểm phải giải quyết trong thiết kế dữ liệu trước khi áp dụng RLS thống nhất.

## 3. Mô hình quyền nghiệp vụ mục tiêu cho V1 — khóa theo phạm vi sản phẩm

Tài liệu `ATTP-V1-scope-fit-gap-review.md` xác định quản lý phân công nhiều cấp/phòng ban là **ngoài phạm vi V1.0**. V1 tập trung vào một công chức chuyên môn thực hiện nhiệm vụ thẩm định hồ sơ. Vì vậy, không được đưa bảng phân công, quản lý đơn vị nhiều tầng hoặc workflow lãnh đạo phê duyệt vào V1 nếu chưa có quyết định mở rộng phạm vi.

### 3.1. Quyền tối thiểu đề xuất

| Vai trò | Quyền hồ sơ V1 | Quyền xử lý nội dung | Quyền quản trị |
|---|---|---|---|
| `CONG_CHUC` đang hoạt động | Tạo, xem và xử lý hồ sơ do chính mình tạo | Thực hiện thao tác hỗ trợ thẩm định; công chức thật kiểm tra/xác nhận | Không quản trị tài khoản |
| `LANH_DAO` | Không mặc nhiên xem hồ sơ trong V1 | Không có luồng duyệt nhiều cấp trong V1 | Không mặc nhiên quản trị tài khoản |
| `QUAN_TRI` | Không có quyền xem nội dung hồ sơ theo mặc định | Không thẩm định, không quyết định chuyên môn | Chỉ chức năng quản trị kỹ thuật/tài khoản được giao |

Đây là thiết kế least-privilege đề xuất bám phạm vi sản phẩm; quyền lãnh đạo xem xét hồ sơ chỉ được bổ sung nếu có yêu cầu nghiệp vụ và quyết định phê duyệt riêng. Không suy ra quyền từ tên vai trò hoặc cấp bậc tổ chức.

### 3.2. Vai trò và quyền sở hữu hồ sơ

- `created_by` của `attp_dossiers` là chủ thể xử lý hồ sơ trong V1, không phải một cơ chế phân công nhiều cấp.
- Người tạo chỉ được truy cập khi tài khoản đang active và vẫn có role `CONG_CHUC`.
- Thu hồi role `CONG_CHUC` phải làm mất quyền hồ sơ ngay cả khi `app_users.is_active=true`.
- `LANH_DAO` và `QUAN_TRI` không được đọc/sửa hồ sơ chỉ vì có role cao hơn.
- Không cho phép đổi `created_by` qua UPDATE; không cho client tự nhận quyền trên hồ sơ.
- Bảng con và Storage phải suy ra quyền từ hồ sơ cha do cùng người dùng sở hữu.

## 4. Mô hình dữ liệu quyền V1 — không tạo bảng phân công

### 4.1. `attp_dossiers`

Không tạo `attp_dossier_assignments` trong V1. Dùng `attp_dossiers.created_by` làm chủ hồ sơ với điều kiện:
1. `auth.uid()` hợp lệ.
2. Có đúng một tài khoản `app_users` đang active.
3. Tài khoản còn role `CONG_CHUC`.
4. `created_by = auth.uid()`.

SELECT/UPDATE phải kiểm tra lại đủ bốn điều kiện; không dùng nhánh OR cho phép LANH_DAO/QUAN_TRI xem toàn bộ hồ sơ. INSERT phải gắn `created_by` từ danh tính đã xác thực, không tin payload.

### 4.2. Bảng con và Storage

- `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links`: chỉ được thao tác nếu hồ sơ cha thuộc cùng `auth.uid()`, tài khoản active và còn role `CONG_CHUC`.
- `created_by` của bản ghi con phải bằng `auth.uid()`; không được sửa để chuyển quyền.
- FK ghép hiện có trên `attp_dossier_document_links` phải tiếp tục bảo đảm checklist/document thuộc cùng dossier.
- Storage read/upload phải cùng phạm vi hồ sơ của người tạo; không dùng `owner_id` như một nhánh mở rộng quyền ngoài hồ sơ hiện hành.
- Xóa liên kết phải có audit event hoặc cơ chế lưu lịch sử tương đương trước khi bật quyền DELETE trên môi trường thật.

### 4.3. `cases/case_versions/assessment_*`

Các bảng này chưa được V2 nối với hồ sơ `attp_dossiers` và chưa có route/UI V1 sử dụng. Không cấp GRANT cho authenticated, không mở helper/RPC chỉ để kích hoạt các bảng này. Chỉ thiết kế liên kết khi workflow thẩm định bền vững được phê duyệt và có mapping hồ sơ–phiên bản–lượt thẩm định.

## 5. Ma trận RLS mục tiêu cho V1

| Nhóm bảng | SELECT | INSERT | UPDATE | DELETE |
|---|---|---|---|---|
| `attp_dossiers` | CONG_CHUC active, chỉ hồ sơ do mình tạo | CONG_CHUC active; `created_by=auth.uid()` | Chỉ chủ hồ sơ; không đổi `created_by`; kiểm tra trạng thái | Không |
| `attp_dossier_documents` | Theo hồ sơ cha của cùng chủ hồ sơ | Chủ hồ sơ | Chủ hồ sơ; soft-remove, không ghi đè file gốc | Không xóa vật lý |
| `attp_dossier_checklist_items` | Theo hồ sơ cha của cùng chủ hồ sơ | Chủ hồ sơ | Chỉ khi có chức năng cập nhật checklist được phê duyệt và có audit | Không |
| `attp_dossier_document_links` | Theo hồ sơ cha của cùng chủ hồ sơ | Chủ hồ sơ; kiểm tra cùng dossier | Không dùng UPDATE tùy tiện | Chỉ khi có audit event hoặc soft-remove đã nghiệm thu |
| `app_users`, `user_roles` | Người dùng chỉ đọc hồ sơ/vai trò của mình; QUAN_TRI qua API quản trị riêng | Không cấp client trực tiếp | Chỉ quy trình quản trị được kiểm soát | Không xóa dấu vết |
| `cases`, `assessment_*`, `findings`, `evidence_items`, `audit_events` | Chưa mở cho client V1 | Chưa mở | Chưa mở | Không |

Ma trận trên là mục tiêu bảo mật, không phải SQL đã áp dụng. Quyền GRANT phải khớp đúng các thao tác V2 thực sự gọi; RLS phải kiểm soát chủ hồ sơ, trạng thái tài khoản và role hiện hành.

## 6. Quy tắc chống xung đột lợi ích và chống sửa dấu vết trong V1

1. Người dùng chỉ được xử lý hồ sơ do mình tạo khi còn active và có role `CONG_CHUC`.
2. Không cho phép client tự gửi `created_by`, `actor_user_id`, `role_code` để quyết định quyền.
3. `created_by` phải bất biến sau khi tạo; chuyển người xử lý không thuộc V1.
4. Không cho `LANH_DAO` hoặc `QUAN_TRI` truy cập nội dung hồ sơ chỉ vì có role cao hơn.
5. Tài liệu gốc không bị ghi đè; thao tác loại bỏ phải có trạng thái và audit.
6. Liên kết document-checklist bị xóa phải có event audit hoặc lịch sử tương đương.
7. Tài khoản inactive hoặc bị thu hồi role CONG_CHUC phải mất quyền ngay trên bảng cha, bảng con, Storage và API.
8. Kết quả AI không thay thế xác nhận của công chức thật; lịch sử AI, nội dung công chức sửa và nội dung công chức xác nhận phải tách biệt.

## 7. Kiến trúc kiểm tra quyền đề xuất

Mỗi truy vấn dữ liệu hồ sơ V1 cần đồng thời xác minh:
- **Danh tính:** `auth.uid()` tồn tại và token hợp lệ.
- **Tình trạng:** `app_users.is_active=true`.
- **Vai trò:** `user_roles` còn role `CONG_CHUC`.
- **Chủ hồ sơ:** `attp_dossiers.created_by=auth.uid()`.
- **Bảng con:** bản ghi con tham chiếu đúng dossier thuộc cùng chủ hồ sơ.
- **Hành động:** GRANT và policy cùng cho phép đúng thao tác đang dùng.
- **Trạng thái:** hồ sơ không ở trạng thái khóa/hủy/đã đóng nếu thao tác không còn được phép.
- **Tính toàn vẹn:** document/checklist/link không thể nối chéo hồ sơ.
- **Audit:** thao tác quan trọng có event bền vững, actor lấy từ JWT đã xác minh.

Không cần helper `has_app_role` cho CRUD `attp_*` nếu policy trực tiếp đơn giản, an toàn và tránh vòng lặp RLS. Nếu dùng SECURITY DEFINER, phải schema-qualify đối tượng, đặt `search_path=''`, kiểm soát EXECUTE và test JWT.

## 8. Bộ kiểm thử bắt buộc trước khi triển khai

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| RLS-01 | CONG_CHUC active tạo và đọc hồ sơ của mình | Cho phép |
| RLS-02 | CONG_CHUC A đọc hồ sơ do B tạo | Từ chối/không trả dòng |
| RLS-03 | A giả mạo `created_by` thành B hoặc ngược lại | Từ chối |
| RLS-04 | Creator còn active nhưng bị thu hồi role CONG_CHUC | Từ chối |
| RLS-05 | Tài khoản inactive truy cập hồ sơ của mình | Từ chối |
| RLS-06 | LANH_DAO đọc hồ sơ V1 khi chưa có quyền review được phê duyệt | Từ chối |
| RLS-07 | QUAN_TRI truy cập API quản trị tài khoản | Cho phép theo route; không được xem nội dung dossier |
| RLS-08 | QUAN_TRI truy cập hồ sơ nghiệp vụ trực tiếp qua REST | Từ chối |
| RLS-09 | Người dùng sửa `created_by` của hồ sơ | Từ chối |
| RLS-10 | Gắn checklist của dossier A với document dossier B | Từ chối |
| RLS-11 | Upload/read Storage trong dossier của chính mình | Cho phép theo policy |
| RLS-12 | Upload/read Storage trong dossier của người khác | Từ chối |
| RLS-13 | Anon hoặc token sai gọi API/RPC/Storage | Từ chối |
| RLS-14 | Role bị thu hồi nhưng access token cũ còn hiệu lực | DB role hiện hành quyết định; từ chối |
| RLS-15 | Truy cập `cases/assessment_*` bằng authenticated | Không có GRANT V1; từ chối |
| RLS-16 | Xóa liên kết hoặc soft-remove tài liệu | Chỉ cho phép khi audit event được ghi đúng |
| RLS-17 | Client thử sửa/xóa audit event | Từ chối |
| RLS-18 | Cùng tài khoản có nhiều role | Quyền dossier V1 vẫn chỉ theo điều kiện CONG_CHUC active; role cao không tự mở rộng phạm vi |

Các kịch bản phân công, chuyển người xử lý và lãnh đạo duyệt nhiều cấp được đánh dấu **FUTURE / OUT OF V1**, không dùng làm tiêu chí nghiệm thu V1.

Chạy test bằng JWT thật trên Supabase test project; không dùng service_role/SQL Editor để kết luận RLS đạt.

## 9. Trình tự triển khai an toàn

1. Xác nhận mô hình V1: công chức active xử lý hồ sơ do mình tạo; không có assignment nhiều cấp.
2. Xác nhận vai trò LANH_DAO và QUAN_TRI không mặc nhiên xem nội dung hồ sơ.
3. Chuẩn bị Supabase test project và tài khoản giả lập.
4. Thiết kế RLS creator-only cho parent, child và Storage; đồng bộ trạng thái active/role.
5. Hoàn thiện audit trigger/event trước khi bật thao tác xóa liên kết hoặc thay đổi tài liệu.
6. Thu hẹp GRANT theo đúng source-to-object map của V2.
7. Chạy toàn bộ test JWT, RLS, Storage, API và audit; lưu log và kết quả.
8. Chỉ sau khi test pass mới trình phương án thay đổi DEV; Production là cổng phê duyệt riêng.

## 10. Những quyết định nghiệp vụ còn thiếu trước khi chốt RLS V1

Phạm vi sản phẩm đã khóa là một công chức chuyên môn xử lý hồ sơ; quản lý phân công nhiều cấp/phòng ban nằm ngoài V1. Vì vậy không cần chờ quyết định về số lượng người phối hợp hoặc thiết kế bảng assignment để hoàn thiện V1.

Chỉ còn các điểm cần chủ nghiệp vụ xác nhận:
- `LANH_DAO` có cần quyền xem hồ sơ V1 hay không? Mặc định an toàn: không có quyền dữ liệu nếu chưa có yêu cầu/quy chế review riêng.
- `QUAN_TRI` chỉ quản trị tài khoản/kỹ thuật hay có nhiệm vụ nghiệp vụ nào được giao? Mặc định: không xem nội dung hồ sơ.
- Có cho phép công chức thay đổi hồ sơ sau khi đã xác nhận kết quả hỗ trợ không? Nếu có, phải lưu phiên bản và audit.
- Quy trình chính thức có yêu cầu chuyển hồ sơ sang người khác không? Nếu có, đây là yêu cầu mở rộng phạm vi và phải thiết kế riêng trước khi bật.
- `cases/assessment_*` có tiếp tục nằm ngoài V1 hay sẽ được tích hợp thành workflow bền vững? Chỉ mở khi có đặc tả, mapping và test riêng.
- Audit trail: danh mục sự kiện bắt buộc, quyền đọc audit, retention và xử lý tải/xuất tài liệu.

## 11. Nguồn kỹ thuật

- Supabase – Row Level Security: https://supabase.com/docs/guides/database/postgres/row-level-security
- Supabase – The Supabase way to build (authorization and RLS): https://supabase.com/docs/guides/getting-started/the-supabase-way-to-build

Tài liệu Supabase nhấn mạnh rằng `TO authenticated` chỉ xác định vai trò PostgreSQL đã đăng nhập, không tự giới hạn người dùng vào đúng dòng dữ liệu; điều kiện quyền phải kết hợp phạm vi sở hữu/phân công. UPDATE cần policy SELECT tương ứng và cả `USING` lẫn `WITH CHECK` phải được thiết kế để ngăn thay đổi chủ thể/phạm vi trái phép.

---

**Kết luận:** V1 không cần xây mô hình phân công nhiều cấp. Việc cần làm là thu hẹp quyền theo chủ hồ sơ, trạng thái active và role CONG_CHUC; không để LANH_DAO/QUAN_TRI mặc nhiên truy cập nội dung; giữ các bảng assessment ngoài quyền client cho đến khi workflow được phê duyệt.

---

## 12. Đối chiếu lại RLS/Storage theo catalog DEV — 04/12/2026

Đã truy vấn trực tiếp `pg_policies` trên Supabase DEV. Các nhận định dưới đây là trạng thái hiện tại, không phải policy mục tiêu.

### 12.1. Quyền hồ sơ của người tạo và việc thu hồi role

Policy `attp_dossiers_select` và `attp_dossiers_update` yêu cầu `app_users.is_active=true`, sau đó cho phép nếu:
- `created_by = auth.uid()`; **hoặc**
- người dùng có role `LANH_DAO` hoặc `QUAN_TRI`.

Nhánh người tạo không yêu cầu người dùng còn bất kỳ role nào trong `user_roles`. Vì vậy, khi một người vẫn `is_active=true` nhưng bị thu hồi toàn bộ role, người đó có thể vẫn đọc/cập nhật hồ sơ do mình tạo. Đây là **khoảng trống thu hồi quyền theo role**, không phải bằng chứng tài khoản inactive vẫn truy cập được.

Policy INSERT có kiểm tra tài khoản active và một trong ba role hợp lệ. Cần thiết kế semantics thống nhất giữa trạng thái tài khoản, role và quyền lưu trữ hồ sơ khi người dùng chuyển công tác/nghỉ việc/bị thu hồi vai trò.

### 12.2. Bảng con

- SELECT trên `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links` dựa vào việc nhìn thấy hồ sơ cha.
- INSERT/UPDATE trên documents và checklist yêu cầu `created_by=auth.uid()` và tồn tại hồ sơ cha; không có kiểm tra assignment cụ thể.
- DELETE trên `attp_dossier_document_links` cho phép người tạo liên kết xóa liên kết khi nhìn thấy hồ sơ cha.
- UI hiện có thao tác DELETE vật lý đối với liên kết document-checklist; thao tác này chưa được chứng minh có audit event riêng.
- Tài liệu hồ sơ có thao tác PATCH `is_removed=true` (soft remove) thay vì xóa vật lý bản ghi tài liệu.

Không kết luận các policy này có thể bị khai thác nếu chưa chạy JWT test; nhưng chúng chưa đáp ứng mô hình phân công hồ sơ và audit bất biến mà thiết kế mục tiêu yêu cầu.

### 12.3. Storage

Bucket `attp-dossiers-private` hiện private, giới hạn 26,214,400 bytes (25 MiB), allowlist:
- `application/pdf`
- `application/vnd.openxmlformats-officedocument.wordprocessingml.document`
- `text/plain`
- `text/markdown`
- `text/csv`

Policy `attp_staff_read_documents` cho authenticated đọc object khi:
- `bucket_id='attp-dossiers-private'`; và
- `owner_id=auth.uid()` **hoặc** folder đầu tiên trong object name trùng ID của hồ sơ mà người dùng nhìn thấy.

Policy `attp_staff_upload_documents` chỉ cho upload nếu folder đầu tiên trùng hồ sơ có `created_by=auth.uid()`.

Hệ quả:
- Lãnh đạo/quản trị có thể đọc hồ sơ người khác theo policy cha và vì vậy có thể đọc object trong thư mục hồ sơ đó.
- Lãnh đạo/quản trị không phải người tạo hồ sơ không thể upload vào thư mục đó theo policy upload hiện tại.
- Object do chính user sở hữu có thể thỏa nhánh owner_id của policy đọc; cần kiểm tra vòng đời và trường hợp object mồ côi/đã chuyển quyền.
- Không có policy UPDATE/DELETE trên `storage.objects` trong hai policy được trả về.

Đây là bất đối xứng quyền có thể là chủ ý hoặc lỗi nghiệp vụ; phải chốt trước khi sửa. Không tự mở quyền upload cho lãnh đạo hoặc người được giao.

### 12.4. Phân công và thu hồi

Catalog và mã V2 không có bảng assignment runtime; điều này phù hợp phạm vi V1 vì quản lý phân công nhiều cấp đã được xác định ngoài phạm vi. Tuy nhiên, RLS hiện cho creator active truy cập dù đã mất role CONG_CHUC, và cho LANH_DAO/QUAN_TRI truy cập rộng. Đây là các điểm cần thu hẹp theo mô hình creator-only, không phải lý do tạo bảng assignment.

**Kết luận:** thiết kế mục tiêu ở các mục 3–8 của tài liệu vẫn đúng hướng, nhưng cần bổ sung một yêu cầu chặn: quyền creator phải được xem xét cùng trạng thái role; mọi policy con/Storage phải suy ra quyền từ hồ sơ gốc và assignment còn hiệu lực; xóa liên kết phải có sự kiện audit hoặc cơ chế lưu lịch sử tương đương.


## 13. Bảng phân loại policy RLS theo phạm vi thực tế — 04/12/2026

Catalog `pg_policies` đã được đối chiếu toàn bộ 73 policy public:
- 64 SELECT, 5 INSERT, 3 UPDATE, 1 DELETE.
- 57 SELECT policy dùng helper cho cả ba role nghiệp vụ.
- 1 SELECT policy của `audit_events` chỉ dành LANH_DAO/QUAN_TRI qua helper.
- 1 INSERT policy của `finding_support_links` dùng helper và có điều kiện dữ liệu/bằng chứng/cùng case_version.
- 6 SELECT policy trực tiếp: `app_users`, `user_roles`, 4 bảng `attp_*`.

### 13.1. 58 bảng đọc theo helper role chung

Các bảng: `activity_contexts`, `assessment_dimensions`, `assessment_questions`, `assessment_rule_runs`, `assessment_runs`, `audit_events`, `batches`, `canonical_entities`, `case_versions`, `cases`, `chain_gate_assessments`, `claim_evidence_links`, `claims`, `commercial_transactions`, `dimension_factors`, `document_fact_comparisons`, `dossier_gate_results`, `entity_names`, `entity_relations`, `entity_resolution_candidates`, `event_resource_usages`, `events`, `evidence_items`, `finding_support_link_review_events`, `finding_support_links`, `findings`, `knowledge_sources`, `legal_documents`, `legal_requirements`, `locations`, `lot_balance_assessments`, `method_data_requirements`, `method_versions`, `methods`, `observations`, `pesticide_registrations`, `products`, `reference_applicability_assessments`, `reference_datasets`, `reference_factor_checks`, `reference_observations`, `resources`, `rule_inputs`, `rule_run_inputs`, `rule_versions`, `rules`, `storage_design_assessments`, `storage_factor_assessments`, `storage_factor_evidence_reviews`, `storage_factor_review_decisions`, `storage_factor_review_transition_log`, `subjects`, `supply_relationships`, `supported_facts`, `temporal_checks`, `traceability_consistency_checks`, `traceability_links`, `transaction_consistency_results`.

57 bảng dùng điều kiện `has_app_role(['CONG_CHUC','LANH_DAO','QUAN_TRI'])`; riêng `audit_events` dùng `has_app_role(['LANH_DAO','QUAN_TRI'])`. Không bảng nào trong 58 policy này thể hiện điều kiện assignment theo hồ sơ/case. Đây là read scope rộng theo role, không phải theo phân công.

### 13.2. Nhóm policy trực tiếp

| Bảng | Quyền hiện tại | Điều kiện thực tế |
|---|---|---|
| `app_users` | SELECT | Chỉ đọc dòng có `user_id=auth.uid()` |
| `user_roles` | SELECT | Chỉ đọc role của chính mình |
| `attp_dossiers` | SELECT/INSERT/UPDATE | Người active; creator hoặc LANH_DAO/QUAN_TRI; INSERT cần role hợp lệ |
| `attp_dossier_documents` | SELECT/INSERT/UPDATE | SELECT theo parent dossier; ghi theo creator và parent tồn tại |
| `attp_dossier_checklist_items` | SELECT/INSERT/UPDATE | SELECT theo parent dossier; ghi theo creator và parent tồn tại |
| `attp_dossier_document_links` | SELECT/INSERT/DELETE | SELECT theo parent; INSERT/DELETE theo creator và parent tồn tại |

`finding_support_links` có SELECT và INSERT qua helper. INSERT bắt buộc trạng thái NEEDS_REVIEW, chưa reviewed, scope/limitation không rỗng, ít nhất một nguồn evidence/claim/supported_fact và các nguồn phải cùng case_version với finding.

### 13.3. Hệ quả đối với mô hình phân quyền

- Lỗi EXECUTE helper chặn 59 policy, nhưng không trực tiếp chặn nhóm CRUD `attp_*` đang dùng điều kiện trực tiếp.
- Khi khắc phục helper, không được coi là hoàn thiện phân quyền: 57 policy đọc vẫn chưa giới hạn theo assignment/case scope.
- Creator branch trên `attp_dossiers` cần ràng buộc với role hiện hành; nếu không, user active bị thu hồi role vẫn giữ quyền đọc/cập nhật hồ sơ do mình tạo.
- Không FORCE RLS trên 64 bảng; kiểm thử phải dùng đúng role authenticated/JWT và không dùng owner/service_role.
