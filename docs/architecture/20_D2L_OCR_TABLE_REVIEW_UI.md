# D2l – Giao diện rà soát OCR bảng theo từng ô

## Mục tiêu
Tích hợp bộ phát hiện lưới bảng D2j và nhận dạng từng ô D2k vào giao diện rà soát trang PDF, đồng thời giữ nguyên cơ chế xác nhận trang hiện có.

## Luồng thao tác
1. Công chức mở một trang PDF đã OCR và chọn **Tải ảnh trang gốc**.
2. Ứng dụng tải PDF từ kho riêng tư bằng phiên đăng nhập hiện tại; PDF.js dựng ảnh trang trong trình duyệt.
3. Công chức nhập vùng bảng theo tọa độ pixel (x, y, chiều rộng, chiều cao). Mặc định là toàn trang; việc chọn vùng hẹp quanh bảng giúp detector đánh giá đường kẻ trong phạm vi phù hợp. Ảnh trang gốc và ảnh cắt vùng bảng được hiển thị cạnh nhau.
4. Chọn **Phát hiện bảng trong vùng chọn**. Chỉ chấp nhận lưới có đường kẻ rõ theo thuật toán bảo thủ; không phát hiện được thì không tự đoán.
5. Công chức tự gán vai trò cho từng cột: Chỉ tiêu, Kết quả, Đơn vị, LOD, LOQ hoặc Chưa gán. Phải gán duy nhất một cột Chỉ tiêu và một cột Kết quả; không cho phép trùng vai trò.
6. Chạy OCR tuần tự từng ô bằng một Tesseract worker tiếng Việt được tái sử dụng trong suốt lượt xử lý. Tối đa 200 ô/lượt để giới hạn tải trình duyệt.
7. Đối chiếu từng ô với ảnh gốc; đánh dấu đã kiểm tra. Nếu sửa giá trị, bắt buộc ghi lý do sửa ô.
8. Chuyển bảng đã rà soát vào bản nháp văn bản của trang. Công chức tiếp tục dùng thao tác **Lưu nội dung sửa** hiện có để ghi nhận nội dung và lý do ở cấp trang.
9. Chỉ khi tất cả trang trong lượt OCR được xác nhận/chỉnh sửa theo cơ chế hiện hành mới có thể hoàn tất lượt OCR.

## Kiểm soát
- Ảnh trang gốc được hiển thị cạnh khu vực kết quả; ảnh không bị ghi đè hoặc chỉnh sửa.
- OCR thực hiện trong trình duyệt, dùng worker và tài nguyên OCR nội bộ hiện có; không gọi dịch vụ OCR bên thứ ba.
- Vai trò cột do công chức chọn; không suy luận ngầm.
- Mọi ô đều phải được công chức đánh dấu đã đối chiếu, không phụ thuộc confidence.
- Confidence chỉ là chỉ báo kỹ thuật, không phải bằng chứng chính xác.
- Ô đã sửa phải có lý do; lý do được tổng hợp vào trường lý do chỉnh sửa của trang khi công chức lưu bản sửa.
- Không có thao tác tự động xác nhận, tự động hoàn tất hoặc tự động đưa dữ liệu OCR vào hồ sơ làm việc.
- Không thay đổi schema, migration, RPC, RLS, Storage policy hoặc dữ liệu Supabase.

## Giới hạn đã biết
- Detector hiện chỉ nhận diện bảng có đường kẻ rõ; công chức phải khoanh vùng bằng tọa độ pixel. Bảng không viền, nghiêng, nhiễu, đường kẻ đứt đoạn hoặc cấu trúc phức tạp có thể không được nhận diện.
- Không có nhận dạng tự động vai trò cột; không tự ghép dòng thiếu hoặc suy đoán ô trống.
- Giới hạn 200 ô/lượt; bảng lớn phải chia vùng.
- Nội dung từng ô và lý do sửa ô là trạng thái giao diện tạm thời. Khi áp dụng, hệ thống ghép thành nội dung bảng trong bản nháp trang; việc lưu bền vững và audit hiện vẫn theo sự kiện rà soát cấp trang đã có. Không tuyên bố có audit riêng cho từng ô.
- Chưa có bộ dữ liệu ATTP thực tế được gán nhãn độc lập để đo CER/WER; chưa đặt ngưỡng nghiệm thu chất lượng OCR trên dữ liệu thật.
- Chưa có kiểm thử trình duyệt end-to-end với hồ sơ thật đã ẩn danh.

## Phạm vi thay đổi
- Bổ sung hàm dựng ảnh trang PDF gốc và factory tái sử dụng Tesseract worker.
- Bổ sung giao diện rà soát OCR bảng theo từng ô và nối vào panel xử lý hồ sơ.
- Không có migration, không có thay đổi Supabase, không merge và không triển khai Production.
