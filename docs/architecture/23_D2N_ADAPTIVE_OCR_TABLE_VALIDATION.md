# D2n – Adaptive OCR table detection and numeric-cell checks

## Mục tiêu
Khắc phục một phần giới hạn của D2j trên ảnh scan có đường kẻ xám/đứt đoạn; bổ sung bộ kiểm tra cú pháp số để ưu tiên phát hiện lỗi OCR ở kết quả kiểm nghiệm.

## Thành phần
- `ocrTableAdaptiveDetection.ts`: chiếu mật độ điểm tối theo nhiều ngưỡng sáng; yêu cầu đường kẻ được hỗ trợ ở nhiều ngưỡng; cho phép một tỷ lệ gián đoạn nhỏ; kiểm tra kích thước ô và hình học trước khi trả lưới.
- `ocrNumericCellValidation.ts`: kiểm tra ô kết quả/LOD/LOQ có giá trị đơn nhất, dấu thập phân, dấu âm, toán tử so sánh và ký tự thừa. Toán tử so sánh được trả về riêng, không bị loại khỏi ngữ nghĩa của kết quả; khoảng trắng bên trong chữ số bị gắn cờ thay vì tự ghép.
- Bộ test tổng hợp: lưới xám nhạt, đường ngang đứt đoạn, trang không có lưới, dấu phẩy/chấm thập phân, giá trị âm, toán tử so sánh, nhiều cụm số, ô rỗng và khoảng trắng nằm giữa chữ số.

## Nguyên tắc an toàn
- Không dùng confidence để tự xác nhận.
- Không tự suy đoán đường biên bảng nếu không đủ bằng chứng hình học.
- Không tự sửa dấu thập phân, dấu âm, đơn vị hoặc giá trị.
- Không tự ghép chữ số có khoảng trắng bên trong; mọi trường hợp nghi vấn phải đối chiếu ảnh gốc.
- Mọi ô vẫn phải được người dùng đối chiếu ảnh gốc và xác nhận theo quy trình D2m.
- Không đưa PDF hồ sơ thật, ảnh trang, ảnh cắt hoặc dữ liệu định danh lên GitHub.

## Giới hạn đã biết
- D2n bổ sung detector thích nghi độc lập; chưa thay thế detector D2j trong giao diện D2l.
- Chưa xử lý nghiêng phối cảnh, bảng không đường viền, nền có hoa văn hoặc đường kẻ bị đứt trên tỷ lệ lớn.
- Bộ test hiện tại là fixture tổng hợp; chưa chứng minh độ chính xác trên tập PDF ATTP thực tế.
- Kiểm tra số là kiểm tra cú pháp, không đánh giá tính hợp lý chuyên môn, giới hạn định lượng, đơn vị quy chuẩn hoặc kết luận kiểm nghiệm.

## Nghiệm thu
1. TypeScript, unit test và production build phải đạt CI.
2. Không có migration, thay đổi Supabase hoặc Production.
3. Chỉ tích hợp UI sau khi xem xét false positive/false negative trên tập dữ liệu đã ẩn danh và có ground truth độc lập.
