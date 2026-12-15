# DocuGuard AI – D2f: phục hồi trạng thái lượt OCR bị gián đoạn

**Nhánh:** `feature/attp-audit-trail-v6-d2f`  
**Nhánh nền:** `feature/attp-audit-trail-v5-d2e`  
**Phạm vi:** migration DEV, RPC có kiểm soát và giao diện thao tác phục hồi trạng thái; không thay đổi Production.

## 1. Mục tiêu và ranh giới

D2e giữ kết quả OCR chưa lưu trong bộ nhớ tab. Khi tab bị đóng hoặc trình duyệt dừng trước khi RPC lưu trang hoàn tất, phần văn bản chưa gửi lên máy chủ không thể được khôi phục. D2f không tuyên bố phục hồi nội dung chưa tồn tại trong cơ sở dữ liệu.

D2f chỉ giải quyết việc xử lý các bản ghi run bị bỏ lại ở trạng thái `PROCESSING`: người có quyền có thể đánh dấu run là `FAILED` sau khi quá ngưỡng 2 giờ, để người dùng nhận biết trạng thái và chủ động chạy lại OCR.

## 2. Quy tắc nghiệp vụ và an toàn

- Chỉ áp dụng với run đang `PROCESSING`, chưa có `completed_at`, và thời điểm bắt đầu đã quá 2 giờ.
- Chỉ người khởi tạo run hoặc người có vai trò `LANH_DAO`/`QUAN_TRI` và có quyền truy cập hồ sơ được thực hiện.
- RPC khóa bản ghi trong giao dịch trước khi kiểm tra và cập nhật, tránh hai yêu cầu phục hồi đồng thời.
- Nếu đã có bất kỳ bản ghi trang nào, RPC từ chối tự động chuyển trạng thái; yêu cầu kiểm tra thủ công.
- Chuyển sang `FAILED`, ghi mã `INTERRUPTED_BY_USER`, thời điểm kết thúc và giải thích rõ không thể phục hồi OCR chưa lưu.
- Giao diện chỉ hiện thao tác khi run PROCESSING đã quá 2 giờ; người dùng phải xác nhận và được cảnh báo kiểm tra tab khác trước khi thực hiện.
- Nhật ký audit hiện hữu ghi nhận thay đổi trạng thái qua trigger trên bảng processing runs.
- Không cấp quyền UPDATE trực tiếp cho người dùng; chỉ gọi RPC đã kiểm tra quyền.

## 3. Các thay đổi

- Migration `20261215074531_attp_processing_run_recovery_v1`.
- RPC `mark_attp_document_processing_run_interrupted(p_run_id)`, phần thực thi đặc quyền đặt trong schema `private`; wrapper `public` là SECURITY INVOKER.
- Giao diện lịch sử OCR hiển thị cảnh báo và nút đánh dấu gián đoạn cho run đủ điều kiện.
- Sau khi đánh dấu, lịch sử được tải lại; người dùng có thể chạy OCR mới từ tài liệu gốc.

## 4. Không nằm trong D2f

- Không lưu bản nháp OCR chưa xác nhận vào localStorage/sessionStorage.
- Không khôi phục văn bản OCR chưa từng được gửi lên máy chủ.
- Không tự động đánh dấu run chỉ dựa trên thời gian; cần thao tác xác nhận của người có quyền.
- Không tự chạy lại OCR, không tự xác nhận nội dung.
- Không thay đổi RLS rộng của `cases`, `case_versions`, `assessment_runs`.
- Không tạo tài khoản thử nghiệm, không merge, không triển khai Production.

## 5. Kiểm thử nghiệm thu

1. Run PROCESSING dưới 2 giờ: RPC từ chối.
2. Run PROCESSING quá 2 giờ, gọi bởi người khởi tạo có quyền dossier: chuyển FAILED và có error_code.
3. Người khác không phải người khởi tạo và không phải lãnh đạo/quản trị: bị từ chối.
4. Lãnh đạo/quản trị không có quyền truy cập dossier: bị từ chối.
5. Run đã COMPLETED/FAILED/CANCELLED: không được chuyển trạng thái.
6. Run có page row: RPC từ chối và không thay đổi dữ liệu.
7. Hai yêu cầu đồng thời: chỉ một yêu cầu được phép chuyển trạng thái; yêu cầu sau thấy run đã kết thúc.
8. Audit event được ghi; không có nội dung OCR hoặc dữ liệu nhạy cảm được chép vào metadata.
9. TypeScript, unit tests, build và kiểm thử UI với JWT thật trước nghiệm thu.
