# DocuGuard AI – D2e: tăng khả năng phục hồi lưu OCR và kiểm tra chất lượng

**Nhánh:** `feature/attp-audit-trail-v5-d2e`  
**Nhánh nền:** `feature/attp-audit-trail-v4-d2d`  
**Phạm vi:** mã nguồn và CI trên GitHub; không thay đổi schema, dữ liệu Supabase hoặc Production.

## 1. Vấn đề phát hiện ở D2d

Quy trình D2d tạo processing run ở trạng thái `PROCESSING`, sau đó mới gọi RPC lưu toàn bộ trang. Nếu RPC lưu trang gặp lỗi mạng hoặc lỗi máy chủ, run có thể còn ở `PROCESSING` và giao diện chưa có thao tác thử lưu lại kết quả.

## 2. Thay đổi D2e

- Giữ kết quả OCR chưa lưu trong bộ nhớ của component, chỉ trong phiên tab hiện tại.
- Bổ sung nút thử lưu lại kết quả OCR khi RPC lưu trang thất bại.
- Trước khi cho thử lại, nếu phản hồi RPC không rõ ràng, đọc lại lịch sử run. Nếu máy chủ đã ghi nhận run ở trạng thái kết thúc, không gửi lặp thao tác ghi.
- Phân biệt lỗi lưu dữ liệu với lỗi tải lại lịch sử/trang sau khi lưu thành công.
- Không lưu nội dung OCR chưa xác nhận vào localStorage/sessionStorage.
- Cập nhật GitHub Actions để chạy cài dependencies theo lockfile, TypeScript check, test và production build trên PR; pin các action theo commit SHA.

## 3. Giới hạn còn lại – không được hiểu nhầm là đã xử lý triệt để

- Kết quả OCR đang chờ lưu chỉ được giữ trong bộ nhớ tab. Nếu người dùng đóng tab, tải lại trang hoặc trình duyệt bị dừng trước khi lưu thành công, phần kết quả tạm có thể mất.
- Khi đó, run có thể vẫn ở trạng thái `PROCESSING`. Giao diện hiện chưa có RPC quản trị để đánh dấu run bị gián đoạn hoặc tiếp tục lưu sau khi mở phiên mới.
- Không tự động sửa trạng thái run bằng quyền client; không cấp quyền UPDATE trực tiếp vào bảng.
- Muốn phục hồi bền vững sau khi đóng tab cần một thiết kế backend riêng: RPC chuyển run sang FAILED/CANCELLED có kiểm soát, quy tắc hết hạn run PROCESSING, và/hoặc cơ chế lưu tạm kết quả mã hóa phía máy chủ. Việc này cần migration riêng và kiểm thử quyền; chưa thực hiện trong D2e.

## 4. Kiểm thử cần có trước nghiệm thu

- GitHub Actions phải chạy thành công cả TypeScript check, test và build.
- Kiểm thử lưu lần đầu thành công.
- Mô phỏng lỗi RPC trước khi máy chủ ghi nhận, sau đó thử lưu lại.
- Mô phỏng trường hợp máy chủ đã commit nhưng phản hồi HTTP bị mất; giao diện phải đọc lại run và không tạo ghi trùng.
- Kiểm thử ba loại PDF: có lớp văn bản, ảnh chụp và hỗn hợp.
- Kiểm thử HTTP với JWT thật của hai tài khoản độc lập và quyền truy cập chéo dossier.

## 5. Các việc không thực hiện

- Không tạo hoặc áp dụng migration Supabase.
- Không thay đổi dữ liệu hoặc chính sách RLS của DEV/Production.
- Không tạo tài khoản thử nghiệm.
- Không tự liên kết case, không tự xác nhận OCR.
- Không merge PR, không deploy Production.
