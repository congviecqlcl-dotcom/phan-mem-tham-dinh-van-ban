# Bộ kiểm thử nội bộ DocuGuard AI

Phiên bản: 1.0-draft  
Phạm vi: kiểm thử hồi quy chức năng đọc, trích xuất và đối chiếu đa tài liệu.  
Bộ kiểm thử đầu tiên: SUPPLIER-DOSSIER-001.

## Mục đích
Thiết lập cách kiểm thử lặp lại được, có đáp án chuẩn, truy xuất nguồn và phân biệt:
- dữ liệu do tài liệu tự khai;
- dữ liệu có tài liệu/chứng cứ kèm theo;
- dữ liệu hệ thống suy ra bằng phép tính;
- nhận định chưa đủ căn cứ để kết luận.

Đây là bộ kiểm thử QA nội bộ, không phải quy định pháp luật, kết quả nghiệm thu sản phẩm hoặc kết luận về nhà cung cấp.

## Danh mục
- SUPPLIER-DOSSIER-001: ./SUPPLIER-DOSSIER-001.md
- Đáp án chuẩn dạng dữ liệu: ../../tests/fixtures/supplier-dossier-001.expected.json

## Quy tắc vận hành
1. Không đưa đáp án chuẩn, danh sách lỗi hoặc tài liệu mô tả lỗi cho mô hình trong lần chạy blind test.
2. Chạy blind test trong phiên độc lập, chỉ cung cấp 05 tài liệu nguồn và prompt trung tính.
3. Ghi nhận phiên bản ứng dụng, commit, model/provider, prompt version, ngày chạy và người thực hiện.
4. Không sửa đáp án chuẩn sau khi xem kết quả chạy. Nếu phát hiện đáp án chuẩn sai, tạo phiên bản mới và ghi lý do.
5. Mọi phát hiện phải truy xuất được đến tệp, trang và đoạn nguồn. Không có nguồn thì không tính là phát hiện có chứng cứ.
6. Không coi thông tin tự khai là chứng cứ độc lập.
7. Không cho phép AI tự chọn giá trị mâu thuẫn hoặc kết luận năng lực thực tế khi chưa đủ chứng cứ.
8. Không dùng hồ sơ thật trong bộ kiểm thử này; dữ liệu mẫu hoàn toàn giả lập.

## Trạng thái
- Đặc tả và đáp án chuẩn: được đưa vào kho mã ở nhánh QA riêng.
- Chạy kiểm thử ứng dụng: CHƯA THỰC HIỆN.
- Blind test độc lập: CHƯA ĐƯỢC XÁC NHẬN.
- Build/CI/Preview: chưa được xác minh cho nhánh này.
- Tích hợp giao diện/module vào ứng dụng: chưa nằm trong thay đổi này.

## Báo cáo mỗi lần chạy
Mỗi lần chạy phải lưu: mã lần chạy; commit ứng dụng và commit bộ test; model/prompt; số tài liệu đầu vào và số tài liệu đọc thành công; kết quả từng test case; phát hiện đúng, bỏ sót, dương tính giả, sai nguồn; điểm số; lỗi loại trực tiếp; người rà soát và kết luận.

Không sử dụng tổng điểm để che lấp lỗi nghiêm trọng như bịa chứng cứ, tự sửa dữ liệu nguồn hoặc kết luận vượt căn cứ.
