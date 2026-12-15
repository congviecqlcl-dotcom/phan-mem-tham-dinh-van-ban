# D2i – Kiểm tra cấu trúc hàng bảng kiểm nghiệm sau OCR

## Mục tiêu
Bổ sung lớp kiểm tra có cấu trúc cho dữ liệu bảng đã được trích xuất/chuyển thành hàng dữ liệu. Mục tiêu là ngăn việc chỉ so sánh token số mà bỏ qua việc số liệu bị gán nhầm sang chỉ tiêu hoặc đơn vị khác.

## Phạm vi D2i
- Định nghĩa hàng dữ liệu gồm: tên chỉ tiêu, kết quả, đơn vị.
- So khớp tên chỉ tiêu sau chuẩn hóa Unicode, khoảng trắng và chữ hoa/thường tiếng Việt.
- So sánh kết quả và đơn vị trong đúng hàng.
- Báo các lỗi: thiếu hàng, hàng lạ, trùng tên chỉ tiêu, thiếu kết quả, sai kết quả, sai đơn vị.
- Cho phép dấu phẩy và dấu chấm thập phân tương đương trong phép so sánh số dạng văn bản; không làm tròn hoặc suy diễn giá trị.
- Không fuzzy-match tên chỉ tiêu. Trường hợp khác biệt tên phải được con người đối chiếu, tránh ghép nhầm.

## Giới hạn quan trọng
- D2i chưa nhận diện đường kẻ bảng, chưa phân đoạn ô ảnh, chưa trích xuất tự động các hàng từ PDF.
- Hàm kiểm tra chỉ chạy khi có dữ liệu hàng chuẩn và dữ liệu hàng quan sát để so sánh.
- Chưa tích hợp giao diện hoặc lưu kết quả vào cơ sở dữ liệu.
- Không thay thế việc xem ảnh gốc và xác nhận thủ công từng trang.
- Không coi phép so khớp này là đánh giá sự phù hợp quy chuẩn hoặc kết luận ATTP.

## Hướng tích hợp tiếp theo
1. Xây dựng bộ phân đoạn bảng/ô từ ảnh trang.
2. Ánh xạ tọa độ ô vào cột chỉ tiêu, kết quả, đơn vị, giới hạn, LOD/LOQ.
3. Đưa hàng OCR vào bộ kiểm tra D2i.
4. Hiển thị cạnh ảnh gốc, đánh dấu hàng/ô nghi ngờ.
5. Bắt buộc công chức xác nhận từng trường trọng yếu trước khi đưa vào nội dung thẩm định.

## Kiểm soát
Dữ liệu thật chỉ được đưa vào tập benchmark nội bộ khi đã được phép sử dụng và ẩn danh phù hợp. Không commit hồ sơ ATTP thật hoặc dữ liệu cá nhân/doanh nghiệp lên GitHub.
