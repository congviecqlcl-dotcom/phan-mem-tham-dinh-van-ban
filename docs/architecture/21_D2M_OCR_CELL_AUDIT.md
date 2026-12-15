# D2m – Nhật ký kiểm toán OCR bảng ở cấp từng ô

## Mục tiêu
Lưu vết có thể kiểm tra và giải trình cho từng ô trong bảng OCR ATTP. Không dùng nhật ký chung D1 để lưu nội dung OCR vì D1 chỉ ghi tên trường thay đổi và metadata không nhạy cảm.

## Dữ liệu được ghi
Mỗi lần công chức rà soát một bảng, hệ thống ghi một sự kiện cho từng ô:
- Mã sự kiện, mã nhóm bảng, mã ô và mã lần gửi.
- Hồ sơ, tài liệu, lượt OCR và trang PDF nguồn.
- Chỉ số dòng/cột và vai trò cột do công chức gán.
- SHA-256 của PDF lấy từ lượt OCR đã lưu; kích thước ảnh trang và tọa độ ô trên ảnh trang đầy đủ.
- Giá trị OCR nguyên bản, giá trị công chức xác nhận/chỉnh sửa, confidence kỹ thuật.
- Hành động CONFIRMED/CORRECTED, lý do chỉnh sửa, tài khoản thực hiện và thời điểm máy chủ ghi nhận.
- Liên kết previous_event_id tới sự kiện trước của cùng ô để tạo chuỗi lịch sử.

Không lưu byte ảnh cắt hoặc bản sao PDF. Có thể truy ngược trang gốc bằng tài liệu, SHA-256, số trang và tọa độ đã lưu.

## Luồng nghiệp vụ
1. Công chức tải ảnh trang PDF gốc và khoanh vùng bảng.
2. Hệ thống phát hiện lưới, OCR từng ô và hiển thị ảnh gốc bên cạnh kết quả.
3. Công chức gán vai trò cột, đối chiếu từng ô với ảnh gốc, xác nhận hoặc sửa.
4. Mọi ô phải được đánh dấu đã kiểm tra. Ô sửa phải có lý do.
5. Khi lưu, ứng dụng gửi toàn bộ sự kiện ô trong một giao dịch. Máy chủ kiểm tra quyền sửa hồ sơ, liên kết trang/lượt OCR, trạng thái OCR, vai trò cột, tọa độ, giới hạn số ô và chuỗi sự kiện trước đó.
6. Chỉ sau khi máy chủ ghi nhận thành công, bảng mới được chuyển vào bản nháp trang. Công chức tiếp tục lưu/xác nhận trang bằng quy trình rà soát cấp trang hiện có.

## Kiểm soát toàn vẹn và chống gian lận
- Bảng sự kiện bật RLS và không cấp quyền truy cập trực tiếp cho anon, authenticated hoặc service_role.
- Chỉ RPC có kiểm tra auth.uid() và private.can_edit_attp_dossier() mới được ghi; RPC đọc kiểm tra private.can_access_attp_dossier().
- Bảng có trigger chặn UPDATE, DELETE và TRUNCATE. Không có chức năng sửa/xóa lịch sử.
- Mỗi lần gửi có submission_id và từng ô có event_id duy nhất. Gửi lại đúng payload sau lỗi mạng là idempotent; dùng lại mã sự kiện với payload khác bị từ chối.
- Vai trò Chỉ tiêu/Kết quả được kiểm tra theo số cột khác nhau, không theo số ô; một cột có thể có nhiều dòng dữ liệu.
- Với cùng table_id/cell_id, sự kiện mới phải tham chiếu đúng previous_event_id mới nhất; RPC khóa bản ghi trang để tuần tự hóa các lần ghi cùng trang.
- Hệ thống kiểm tra duy nhất một cột Chỉ tiêu và một cột Kết quả, không trùng vai trò cột.
- Tọa độ ô phải nằm trong ảnh trang; SHA-256 được lấy từ processing run ở máy chủ, không tin giá trị hash do trình duyệt gửi.
- Nhật ký ô là bảng chuyên biệt, không gắn trigger D1 generic để tránh sao chép nội dung OCR vào metadata chung.

## Phục hồi khi mất phản hồi mạng
Ứng dụng giữ nguyên submission_id, event_id và payload trong bộ nhớ tab. Nút thử lại gửi đúng payload; máy chủ nhận diện các event đã ghi và không tạo bản sao. Nếu người dùng đóng/tải lại tab trước khi xác nhận kết quả, có thể phải mở lại trang và đối chiếu lịch sử trước khi gửi lần mới; không lưu OCR chưa xác nhận vào localStorage/sessionStorage.

## Giới hạn
- Chỉ hỗ trợ bảng có đường kẻ rõ mà bộ phát hiện D2j nhận diện được; vùng bảng do công chức khoanh thủ công.
- Tọa độ là pixel của ảnh trang được dựng ở scale hiện tại; muốn truy xuất chính xác phải dựng lại PDF cùng phiên bản, cùng cấu hình scale.
- Confidence chỉ để ưu tiên rà soát, không chứng minh độ chính xác.
- Lịch sử từng ô không thay thế nhật ký cấp trang, không tự động xác nhận trang và không quyết định hồ sơ đủ điều kiện ATTP.
- Chưa có benchmark độc lập trên tập PDF ATTP thật đã ẩn danh và gán nhãn.
- Chưa có kiểm thử HTTP JWT nhiều người dùng thật; kiểm thử SQL hiện tại dùng JWT claim mô phỏng trong giao dịch rollback-only.
- Migration DEV: `20261215084246_attp_table_cell_audit_v1` và `20261215084631_attp_cell_role_column_validation_v1`. Không áp dụng Production.

## Kiểm thử DEV
Kiểm thử rollback-only đã xác minh:
- Ghi bảng nhiều dòng (3 dòng × 2 cột), trong đó vai trò Chỉ tiêu/Kết quả lặp theo từng dòng nhưng chỉ ánh xạ tới đúng một cột.
- Từ chối cấu hình gán cùng vai trò nghiệp vụ cho hai cột khác nhau.
- Gửi lại cùng submission/event IDs không nhân đôi (idempotent replay).
- Ghi sự kiện chỉnh sửa mới nối previous_event_id.
- Truy vấn lịch sử trả đủ chuỗi sự kiện.
- UPDATE và TRUNCATE bị trigger từ chối.
- Toàn bộ dữ liệu thử nghiệm được ROLLBACK, không để lại hồ sơ/tài liệu/lượt OCR giả trong DEV.
