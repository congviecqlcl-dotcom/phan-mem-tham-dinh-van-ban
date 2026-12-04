# Xử lý PDF chụp ảnh và PDF hỗn hợp — DocuGuard AI

- Nhánh triển khai: `feature/pdf-photo-ocr-hybrid`
- Trạng thái: mã nguồn đã qua GitHub Actions TypeScript check, unit tests và production build; chưa xác minh runtime/Vercel Preview.
- Mục tiêu: đọc được PDF có các trang là ảnh chụp, PDF scan và PDF trộn trang có lớp văn bản với trang ảnh.

## 1. Phân loại theo từng trang

Không phân loại toàn bộ tệp chỉ theo việc PDF có/không có text layer. Bộ xử lý duyệt từng trang:
1. Gọi PDF.js lấy text layer của trang.
2. Nếu trang có văn bản có ý nghĩa, trích xuất trực tiếp.
3. Nếu trang trống hoặc text layer quá thưa, render trang thành ảnh và OCR tiếng Việt bằng Tesseract.js.
4. Ghép kết quả theo thứ tự trang, gắn nhãn nguồn `lop_van_ban` hoặc `ocr`.
5. Báo số trang lấy từ text layer, số trang OCR ảnh và trang cần kiểm tra.

Điều này xử lý được PDF chỉ gồm ảnh và PDF hỗn hợp, trong đó một số trang là PDF điện tử còn một số trang được chụp/scan.

## 2. Quy trình nghiệp vụ

1. Tệp gốc được tải vào bucket riêng tư theo luồng tiếp nhận hiện có.
2. Trình duyệt xử lý PDF từng trang; OCR dùng worker, WASM và dữ liệu ngôn ngữ tiếng Việt tự lưu trữ trên cùng origin.
3. Không gửi nội dung hồ sơ tới dịch vụ OCR bên thứ ba.
4. Hiển thị bản xem trước và thống kê theo trang.
5. Người dùng phải xác nhận trước khi văn bản trích xuất/OCR được lưu vào trường nội dung phục vụ làm việc.
6. Trang có confidence thấp hoặc không nhận dạng được phải được đánh dấu kiểm tra thủ công; trích xuất không đồng nghĩa xác minh tính đúng đắn của giấy tờ.
7. Tệp PDF gốc tiếp tục được giữ riêng, không ghi đè bằng nội dung OCR.

## 3. Giới hạn kỹ thuật hiện tại

- Tệp tối đa 25 MiB.
- Tối đa 100 trang.
- Mỗi trang tối đa 10.000 px theo chiều và 20 triệu pixel tổng.
- Render scale hiện tại 2x.
- Ngôn ngữ OCR hiện cấu hình tiếng Việt.
- Đây là ngưỡng bảo vệ tài nguyên trình duyệt, không phải giới hạn pháp lý hoặc cam kết chất lượng OCR.
- Chưa có xử lý chuyên sâu ảnh nghiêng, bóng đổ, lóa sáng, cong gáy, chữ viết tay, dấu đóng chồng lên chữ, ảnh thiếu góc hoặc trang quá mờ.
- Ngưỡng phân loại text layer (30 ký tự/12 ký tự chữ-số) là heuristic kỹ thuật; cần hiệu chỉnh bằng bộ ảnh thật đã được phép sử dụng và bộ fixture chuẩn.

## 4. Rủi ro và kiểm soát

| Rủi ro | Kiểm soát |
|---|---|
| OCR sai dấu tiếng Việt, số, ngày tháng, số giấy tờ | Hiển thị kết quả theo trang; yêu cầu đối chiếu bản gốc |
| Bỏ sót trang ảnh trong PDF hỗn hợp | Phân tích từng trang, không chỉ dựa vào tổng text của tệp |
| Tài liệu quá lớn gây treo trình duyệt | Giới hạn kích thước, số trang, kích thước canvas; giải phóng canvas và worker |
| Lộ dữ liệu hồ sơ cho OCR ngoài | OCR chạy tại trình duyệt, assets tự lưu trữ cùng origin |
| Người dùng coi OCR là kết luận | Gắn nhãn nguồn; yêu cầu xác nhận; không tự kết luận đạt/không đạt |
| PDF lỗi/mã độc hoặc giả MIME | Giữ kiểm tra định dạng ở server, giới hạn dung lượng, không tin MIME từ client; cần tiếp tục rà soát bảo mật upload |

## 5. Bộ kiểm thử cần thực hiện trước khi nghiệm thu

- PDF scan toàn bộ trang ảnh, chữ in rõ.
- PDF hỗn hợp: trang đầu có text layer, trang sau là ảnh chụp.
- PDF điện tử có text layer tất cả trang.
- Ảnh chụp nghiêng, bóng đổ, lóa, độ phân giải thấp.
- Trang có bảng nhiều cột, số liệu, dấu phẩy thập phân, dấu tiếng Việt.
- Trang có con dấu/chữ ký đè lên nội dung.
- Trang bị cắt mép, thiếu trang, xoay 90/180 độ.
- PDF trên giới hạn dung lượng/số trang/kích thước pixel.
- Hủy xác nhận OCR: không đưa nội dung chưa xác nhận vào bước thẩm định.
- Xác minh tệp gốc không bị thay đổi và trang OCR có thể truy ngược về đúng trang.

## 6. Tiêu chí nghiệm thu tối thiểu

- Mỗi trang được phân loại đúng nguồn: text layer hoặc OCR.
- Không bỏ sót trang ảnh trong PDF hỗn hợp.
- Giữ thứ tự trang và ranh giới trang.
- Lưu trạng thái trang, nguồn trích xuất và cảnh báo chất lượng.
- Nội dung OCR chưa được xác nhận không được đưa vào thẩm định.
- Không dùng confidence OCR như bằng chứng nội dung đúng.
- Không tuyên bố OCR hoàn hảo; các trường trọng yếu như số giấy, mã số, ngày, số lô, kết quả thử nghiệm phải được người có trách nhiệm kiểm tra.

## 7. Trạng thái xác minh

Mã nguồn và unit test đã được cập nhật trên nhánh feature. GitHub Actions run 47312015343 đã hoàn tất thành công cả TypeScript check, unit tests và production build. Vercel Preview không được tạo do tài khoản chạm giới hạn triển khai trong ngày (api-deployments-free-per-day; thông báo yêu cầu thử lại sau 24 giờ). Chưa thử bằng trình duyệt thực tế, chưa kiểm thử OCR với bộ ảnh thực tế, chưa thay đổi Production hoặc Supabase schema.
