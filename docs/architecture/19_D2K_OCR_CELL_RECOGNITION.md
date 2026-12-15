# D2k – OCR từng ô trong bảng kết quả kiểm nghiệm

## Mục tiêu
Tạo lớp xử lý OCR độc lập cho từng ô dựa trên tọa độ do D2j phát hiện; cung cấp dữ liệu có cấu trúc để D2i kiểm tra dòng. Không thay thế bản ảnh gốc và không tự xác nhận nội dung.

## Thiết kế
- Đầu vào: ImageData của trang đã render và danh sách TableCellBox từ D2j.
- cropTableCell: cắt đúng pixel theo tọa độ; từ chối tọa độ sai/vượt biên; không sửa ảnh nguồn.
- recognizeTableCells: gọi adapter OCR tuần tự trên từng ảnh ô, tránh tạo nhiều tác vụ OCR đồng thời gây quá tải trình duyệt.
- columnRoles: ánh xạ chỉ số cột do cấu hình/người dùng xác định sang parameter/result/unit/lod/loq. Không tự suy luận vị trí cột.
- Kết quả: văn bản, confidence, trạng thái từng ô và dòng đã ghép theo chỉ số hàng.
- Mọi kết quả đều yêu cầu người dùng kiểm tra, kể cả confidence cao. Ô rỗng và confidence thấp được đánh dấu riêng.

## Luồng dự kiến
1. Render trang PDF thành ảnh và lưu giữ ảnh gốc để đối chiếu.
2. D2j phát hiện lưới bảng có đường kẻ rõ; nếu không phát hiện thì không tự đoán tọa độ.
3. Người dùng kiểm tra/cấu hình vai trò cột.
4. Adapter OCR xử lý từng ô; D2k trả về kết quả theo ô và dòng.
5. D2i đối chiếu dòng với dữ liệu tham chiếu đã được con người xác lập.
6. Công chức xem ảnh gốc cạnh kết quả OCR, sửa/ghi nhận lý do và xác nhận theo quy trình kiểm soát hiện có.

## Giới hạn và rủi ro
- D2k là lõi tiện ích và kiểm thử; chưa tích hợp giao diện xem ảnh cạnh từng ô, chưa tự động cấu hình cột.
- Phát hiện D2j chỉ phù hợp bảng có đường kẻ rõ; bảng không viền, lệch, nhiễu hoặc đường kẻ đứt có thể không phát hiện.
- OCR từng ô có thể làm mất ngữ cảnh ký hiệu, dấu thập phân hoặc đơn vị; không coi confidence là chứng cứ chính xác.
- Không đưa hồ sơ thật/dữ liệu cá nhân vào fixture hoặc GitHub.
- Không có migration, không gọi Supabase, không thay đổi trạng thái hồ sơ.
- Không tự động xác nhận OCR, kết luận đạt/không đạt hoặc ra quyết định hành chính.

## Kiểm thử
Dùng ảnh tổng hợp để kiểm tra crop đúng pixel, từ chối tọa độ ngoài ảnh, ánh xạ vai trò cột tường minh, xử lý tuần tự, đánh dấu confidence thấp/ô rỗng và giữ human-review gate.
