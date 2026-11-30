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
