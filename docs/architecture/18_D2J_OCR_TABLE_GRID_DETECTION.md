# D2j – Phát hiện lưới bảng từ ảnh trang PDF

## Mục tiêu
Bổ sung bước tiền xử lý ảnh để tìm các đường kẻ ngang/dọc liên tục, từ đó ước lượng tọa độ ô cho bảng có đường viền rõ.

## Phạm vi
- Nhận ImageData do trình duyệt/PDF.js tạo ra.
- Tính độ sáng pixel và tỷ lệ pixel tối theo từng hàng/cột.
- Chỉ công nhận đường kẻ khi tỷ lệ pixel tối vượt ngưỡng cấu hình.
- Gộp các đường kẻ liền kề và tạo hộp tọa độ ô.
- Trả về trạng thái không phát hiện khi thiếu đường kẻ; không tự suy đoán bảng không viền.

## Giới hạn
- Chỉ phát hiện lưới bảng có đường kẻ ngang/dọc tương đối liên tục.
- Không phát hiện đáng tin cậy bảng không viền, đường kẻ đứt, ảnh nghiêng, nền nhiễu hoặc bảng có đường kẻ không phủ phần lớn chiều rộng/chiều cao.
- Chưa OCR riêng từng ô; chưa nhận diện vai trò cột (chỉ tiêu/kết quả/đơn vị/LOD/LOQ).
- Chưa tích hợp vào luồng OCR giao diện. Tọa độ ô chỉ là gợi ý kỹ thuật, không phải nội dung đã xác minh.
- Phải đối chiếu ảnh gốc và yêu cầu công chức xác nhận nội dung từng trường trọng yếu.

## Hiệu chỉnh
Các ngưỡng hiện là mặc định kỹ thuật ban đầu, chưa được hiệu chuẩn trên tập ảnh ATTP đại diện. Không dùng kết quả này làm tiêu chí nghiệm thu sản phẩm trước khi đo trên tập dữ liệu được phép sử dụng.

## An toàn dữ liệu
Chỉ dùng ảnh tổng hợp tạo trong unit test. Không tải hồ sơ thật lên GitHub; không gọi dịch vụ OCR bên thứ ba.
