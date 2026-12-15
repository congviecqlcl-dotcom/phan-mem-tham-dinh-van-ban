# D2h – Bộ khung benchmark chất lượng OCR hồ sơ ATTP

## Mục đích
Đánh giá OCR theo mức độ ảnh hưởng nghiệp vụ, không chỉ theo confidence hoặc số lượng ký tự. Bộ khung này đo độ tương đồng bản chép và bảo toàn các token số liệu trọng yếu; không kết luận cơ sở đủ điều kiện ATTP.

## Phạm vi triển khai
- Hàm chuẩn hóa Unicode và khoảng trắng.
- CER (Character Error Rate): khoảng cách chỉnh sửa ký tự chia số ký tự bản chuẩn.
- WER (Word Error Rate): khoảng cách chỉnh sửa từ chia số từ bản chuẩn.
- Trích xuất token số có dấu thập phân và đơn vị thông dụng.
- So sánh token trọng yếu để phát hiện thiếu, thừa hoặc sai số.
- Bộ fixture tổng hợp, không chứa hồ sơ thật hoặc dữ liệu cá nhân/doanh nghiệp.

## Phân nhóm benchmark cần phát triển
1. Định danh: tên cơ sở, địa chỉ, mã số, người đại diện.
2. Thời gian: ngày cấp, ngày hết hạn, ngày lấy mẫu, ngày kiểm nghiệm.
3. Bảng kiểm nghiệm: tên chỉ tiêu, kết quả, đơn vị, giới hạn, LOD/LOQ.
4. Quy trình: nhiệt độ, thời gian, nồng độ, khối lượng, công suất.
5. Thành phần hồ sơ: số/ký hiệu, cơ quan cấp, hiệu lực.
6. Bảng biểu: đúng quan hệ hàng-cột, không gán nhầm kết quả sang chỉ tiêu khác.
7. PDF hỗn hợp: text-native, scan, trang có lớp text ẩn chỉ là chữ ký số.

## Nguyên tắc chấm
- CER/WER tính riêng từng trang và từng nhóm tài liệu; không chỉ lấy trung bình toàn bộ vì có thể che khuất lỗi nghiêm trọng ở một trang.
- Token số liệu và đơn vị là nhóm trọng yếu; một lỗi dấu thập phân, dấu âm, đơn vị hoặc ghép sai hàng/cột phải được báo riêng.
- Không đặt ngưỡng nghiệm thu cuối cùng khi chưa có bộ ảnh thực tế đã gán nhãn và thống nhất bản chép chuẩn.
- Confidence OCR chỉ dùng để ưu tiên rà soát, không được coi là độ chính xác.
- Với phiếu kiểm nghiệm, phải kiểm tra cả cặp (tên chỉ tiêu, kết quả, đơn vị), không chỉ so sánh danh sách số.

## Quy trình tạo dữ liệu chuẩn
1. Chọn hồ sơ được phép sử dụng; ưu tiên tài liệu đã ẩn danh hoặc có chấp thuận.
2. Lưu ảnh trang gốc vào kho kiểm thử nội bộ có phân quyền; không commit tài liệu thật lên GitHub.
3. Hai người độc lập chép chuẩn các trường trọng yếu; người thứ ba xử lý bất đồng.
4. Lưu bản chép chuẩn, vùng tọa độ trường (nếu có), loại lỗi và phiên bản công cụ OCR.
5. Tạo tập phát triển và tập kiểm thử tách biệt theo hồ sơ, không tách ngẫu nhiên trang cùng hồ sơ sang hai tập.
6. Chạy OCR và ghi kết quả, phiên bản engine, thời gian xử lý, confidence; tính CER/WER và đối chiếu trường trọng yếu.
7. Phân tích lỗi theo nhóm; sửa thuật toán; chạy hồi quy trên toàn bộ tập cố định.

## Điều kiện nghiệm thu đề xuất
Chưa chốt ngưỡng số học. Trước khi đưa vào vận hành cần có:
- Không bỏ sót trang do metadata chữ ký số hoặc lớp text ẩn không phản ánh nội dung.
- Không tự động xác nhận nội dung OCR.
- Báo riêng lỗi số liệu/đơn vị/hàng-cột.
- Truy xuất được nguồn trang và bản gốc để công chức đối chiếu.
- Có báo cáo CER/WER và tỷ lệ chính xác trường trọng yếu trên tập kiểm thử độc lập.

## Giới hạn D2h
Fixture hiện tại là dữ liệu tổng hợp để kiểm tra hàm đo, không phải ảnh scan để đánh giá năng lực Tesseract. Chưa có CER/WER thực nghiệm của engine trên tập hồ sơ đại diện. Các đơn vị và biểu thức số trong regex cần mở rộng có kiểm soát theo loại tài liệu ATTP.
