# D2g – Kiểm soát lớp văn bản giả đủ dài và chất lượng OCR hồ sơ ATTP

## Phát hiện thực tế
Hai PDF trong Library có trang 1 là bản scan toàn trang nhưng lớp text PDF chỉ chứa metadata chữ ký số:
- `1. Đơn đề nghị(1).pdf`: "Ký bởi", "Cơ quan", "Ngày ký"; nội dung đơn là ảnh.
- `2. Bản thuyết minh(1).pdf`: trang đầu có cùng kiểu metadata; phần nội dung là ảnh scan.

Bộ phân loại cũ chỉ dựa vào tổng số ký tự (120) và ký tự chữ/số (60). Metadata chữ ký có thể vượt cả hai ngưỡng, khiến hệ thống chọn nhầm lớp văn bản và bỏ qua OCR nội dung scan.

## Thay đổi D2g
1. Thêm hàm loại metadata chữ ký số tiếng Việt khỏi phép đánh giá độ đầy đủ lớp văn bản; không sửa PDF gốc.
2. Bộ phân loại đánh giá phần văn bản còn lại sau khi loại metadata.
3. UI không hiển thị confidence 100% như kết quả OCR cho trang lấy từ lớp văn bản.
4. Nhãn DAT đổi thành "Có văn bản trích xuất – chưa xác nhận".
5. Bổ sung test hồi quy cho metadata chữ ký đơn lẻ, chữ ký kèm nội dung thật, trang thưa chữ và trang có lớp văn bản đầy đủ.

## Giới hạn
- Heuristic mới nhận diện mẫu metadata tiếng Việt cụ thể; nhà cung cấp chữ ký khác cần fixture bổ sung.
- Đây chưa phải benchmark CER/WER hay độ chính xác bảng biểu.
- Chưa có ground-truth cho bảng kiểm nghiệm, số liệu, đơn vị, dấu thập phân và cấu trúc hàng/cột.
- Người dùng vẫn phải đối chiếu ảnh gốc từng trang; confidence chỉ là tín hiệu kỹ thuật.
- Chưa chạy browser UI với PDF thực hoặc luồng RPC bằng JWT thật trong D2g.

## Benchmark tiếp theo
Tạo bộ ảnh gốc và bản chép chuẩn đã kiểm tra thủ công; đo CER/WER theo trang, trường định danh, số liệu/đơn vị, cấu trúc bảng, tỷ lệ bỏ sót trang scan do text layer ẩn và tỷ lệ OCR thừa trên trang text-native. Không đưa dữ liệu cá nhân/kinh doanh thật vào fixture công khai; chỉ dùng dữ liệu tổng hợp hoặc đã ẩn danh, được phép sử dụng.
