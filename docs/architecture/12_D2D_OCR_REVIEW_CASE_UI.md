# DocuGuard AI – Giai đoạn D2d: tích hợp OCR theo trang, liên kết hồ sơ và nhật ký

**Nhánh:** `feature/attp-audit-trail-v4-d2d`  
**Nhánh nền:** `feature/attp-audit-trail-v3`  
**Phạm vi môi trường:** mã nguồn GitHub và Supabase DEV hiện hữu; không thay đổi Production.

## 1. Thay đổi giao diện

- Tách OCR PDF khỏi bước tải tệp lên. Tải lên chỉ lưu bản gốc vào Storage riêng tư và tạo bản ghi tài liệu.
- Bổ sung `AttpDossierProcessingPanel` để công chức chủ động xử lý PDF theo từng trang.
- Tệp PDF được tải lại từ bucket riêng tư bằng JWT của người dùng; PDF.js và Tesseract.js chạy trong trình duyệt, không gửi nội dung sang dịch vụ OCR bên thứ ba.
- Mỗi lượt OCR được lưu riêng qua RPC D2c; mỗi trang có nguồn trích xuất, nội dung nhận dạng, độ tin cậy, trạng thái kỹ thuật và trạng thái rà soát.
- Công chức có thể xác nhận, chỉnh sửa hoặc từ chối kết quả từng trang. Chỉnh sửa/từ chối bắt buộc có lý do.
- Chỉ gọi RPC hoàn tất khi tất cả trang đã được xác nhận hoặc chỉnh sửa; backend vẫn kiểm tra điều kiện trước khi cập nhật `extracted_text`.
- Có lịch sử các lượt xử lý, lựa chọn lượt để xem lại trang; lượt cũ không bị ghi đè.
- Tính SHA-256 bằng Web Crypto API. Nếu trình duyệt không hỗ trợ hoặc tính lỗi, lưu `NULL`, không tự sinh mã thay thế.

## 2. Liên kết hồ sơ thẩm định

- Bổ sung vùng giao diện chọn hồ sơ thẩm định và loại liên kết PRIMARY/RELATED.
- Không tự chọn hồ sơ. Lãnh đạo/quản trị phải chọn rõ ràng; RPC backend kiểm tra quyền.
- Hiển thị mã hồ sơ, thủ tục, trạng thái, phiên bản và lượt thẩm định từ RPC lineage.
- Hủy liên kết yêu cầu lý do; thao tác được lưu qua RPC và audit trigger.

## 3. Nhật ký

- Giao diện gọi `get_attp_dossier_audit_timeline` để hiển thị người thực hiện, thời điểm, đối tượng, thao tác và tên trường thay đổi.
- Nhật ký không hiển thị nội dung OCR hoặc dữ liệu nhạy cảm trong metadata.

## 4. Bảo vệ dữ liệu

- Không thêm quyền trực tiếp vào các bảng OCR; tiếp tục truy cập qua RPC có kiểm tra quyền dossier.
- Không đưa service_role key vào trình duyệt.
- Không coi confidence là bằng chứng đúng; người có trách nhiệm phải đối chiếu bản PDF gốc.
- Không tự động liên kết 02 case đang có trong DEV.

## 5. Kiểm thử và giới hạn

- Cần CI/build TypeScript và kiểm tra giao diện trên Vercel Preview sau khi PR được tạo.
- Kiểm thử RPC SQL rollback trước đó không thay thế kiểm thử HTTP bằng JWT thật.
- DEV hiện có 01 dossier, 07 tài liệu chưa gỡ, 02 cases, 02 case_versions và 02 assessment_runs; chưa có đủ tài khoản độc lập để xác minh kiểm soát chéo người dùng.
- Các policy đọc hiện hữu trên `cases`, `case_versions`, `assessment_runs` đang cho phép người dùng thuộc vai trò CONG_CHUC/LANH_DAO/QUAN_TRI đọc theo vai trò, chưa ràng buộc theo liên kết dossier. Không thu hẹp policy ở D2d khi chưa lập bản đồ toàn bộ phụ thuộc của mô-đun thẩm định; việc thay policy có thể làm mất khả năng truy cập các hồ sơ chưa liên kết. Đây là vấn đề bảo mật còn mở, không được coi là đã xử lý.
- Giao diện liên kết chỉ hiện thao tác cho vai trò lãnh đạo/quản trị; quyền cuối cùng vẫn do RPC kiểm tra ở máy chủ.

## 6. Phạm vi không thực hiện

- Không tạo hoặc áp dụng migration mới.
- Không sửa dữ liệu hồ sơ hiện hữu, không tự liên kết case.
- Không tạo tài khoản thử nghiệm hoặc thay đổi cấu hình Auth.
- Không merge PR, không deploy Production.
