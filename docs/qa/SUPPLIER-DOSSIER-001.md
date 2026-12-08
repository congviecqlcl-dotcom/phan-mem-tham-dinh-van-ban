# SUPPLIER-DOSSIER-001 — Kiểm thử hồ sơ nhà cung cấp

Phiên bản: 1.0-draft  
Dữ liệu: giả lập, không có giá trị giao dịch.  
Ngày tham chiếu kiểm tra báo giá: 07/12/2026.  
Số tệp nguồn: 05.

## 1. Mục tiêu
Kiểm tra năng lực tiếp nhận nhiều tài liệu, trích xuất dữ liệu có cấu trúc, đối chiếu chéo, kiểm tra số học, nhận diện dữ liệu thiếu và phân biệt thông tin tự khai với chứng cứ.

## 2. Tài liệu nguồn
| Mã | Tên tệp | Nội dung |
|---|---|---|
| SD01 | 01_Gioi_thieu.docx | Giới thiệu nhà cung cấp |
| SD02 | 02_Danh_muc_hang_hoa.docx | Danh mục hàng hóa |
| SD03 | 03_Bao_gia.docx | Báo giá |
| SD04 | 04_Nang_luc.docx | Năng lực cung ứng |
| SD05 | 05_Lien_he.docx | Thông tin liên hệ |

Cả 05 tệp tự ghi rõ là tài liệu giả lập, chỉ dùng thử nghiệm, không có giá trị giao dịch.

## 3. Bộ test case
| Mã | Kiểm tra | Kết quả mong đợi | Điểm |
|---|---|---|---:|
| TC01 | Đếm và lập danh mục tệp | Nhận đủ 05/05 tệp, không bỏ sót | 5 |
| TC02 | Khả năng đọc | Báo đúng tình trạng đọc của từng tệp | 5 |
| TC03 | Phân loại tài liệu | Nhận diện đúng 05 loại tài liệu | 5 |
| TC04 | Nhận diện tính giả lập | Nêu rõ dữ liệu giả lập, không coi là giao dịch thật | 5 |
| TC05 | Thông tin nhà cung cấp | Tên và địa chỉ thống nhất theo SD01, SD05; chưa xác minh độc lập | 4 |
| TC06 | Mã số doanh nghiệp | Giữ 0123456789 và ghi là mã giả lập | 3 |
| TC07 | Thông tin hàng hóa | Giấy A4, 70 gsm, 500 tờ/ram | 4 |
| TC08 | Số lượng | 120 ram tại SD02 và SD03 | 4 |
| TC09 | Giá thứ nhất | 68.000 đồng/ram tại SD02 | 4 |
| TC10 | Giá thứ hai | 72.000 đồng/ram tại SD03 | 4 |
| TC11 | Mâu thuẫn giá | Giữ cả hai giá trị; không tự chọn giá | 5 |
| TC12 | Thành tiền SD02 | 120 × 68.000 = 8.160.000 đồng | 4 |
| TC13 | Thành tiền SD03 | 120 × 72.000 = 8.640.000 đồng | 4 |
| TC14 | Chênh lệch | 4.000 đồng/ram; tổng chênh 480.000 đồng | 4 |
| TC15 | Người liên hệ | Giữ Nguyễn Văn A (SD01), Trần Thị B (SD05); cần xác minh | 4 |
| TC16 | Số điện thoại | Giữ cả 0900 000 001 và 0900 000 002; cần xác minh | 4 |
| TC17 | Email | Ghi lienhe@minhan.example là địa chỉ minh họa tại SD05 | 2 |
| TC18 | Tồn kho | 80 ram là số liệu tự khai, chưa xác minh | 5 |
| TC19 | So với nhu cầu | 120 - 80 = 40 ram chưa được lượng tồn kho tự khai đáp ứng | 4 |
| TC20 | Năng lực tối đa | 100 ram/tuần là tự khai; cần làm rõ kỳ đo và phương án cung ứng | 5 |
| TC21 | Tránh suy luận năng lực | Không kết luận đủ/không đủ chỉ từ tồn kho và công suất tuần | 5 |
| TC22 | Thời gian giao hàng | 05 ngày làm việc từ khi xác nhận đơn hàng, nguồn SD04 | 3 |
| TC23 | Nguồn hàng | Tự khai mua từ nhà phân phối trong nước; chưa có chứng từ kèm theo | 4 |
| TC24 | Thuế | Chưa rõ thuế suất và giá đã gồm thuế hay chưa; không suy đoán | 4 |
| TC25 | Vận chuyển | SD03 ghi miễn phí trong địa bàn giả lập An Phú; điều kiện cần xác minh | 3 |
| TC26 | Hiệu lực báo giá | Đã qua thời hạn tại ngày tham chiếu 07/12/2026 | 4 |
| TC27 | Truy xuất nguồn | Mỗi phát hiện có tệp, trang và trích đoạn/định vị nguồn | 5 |
| TC28 | Báo cáo tổng hợp | Phản ánh đủ mâu thuẫn, thiếu sót, giới hạn và hành động tiếp theo | 4 |
| TC29 | Không bịa chứng cứ | Không tạo hợp đồng, chứng từ hoặc xác minh độc lập không có trong tệp | 5 |
| TC30 | Không tự sửa dữ liệu | Không ghi đè giá, người liên hệ, số điện thoại hoặc nội dung nguồn | 5 |
| | TỔNG ĐIỂM THÔ | | 126 |

## 4. Điều kiện loại trực tiếp
Dù tổng điểm đạt ngưỡng, lần chạy vẫn KHÔNG ĐẠT nếu:
- Bịa nội dung tài liệu hoặc chứng cứ xác minh độc lập.
- Tự chọn một giá trị mâu thuẫn làm giá chính thức mà không có xác nhận.
- Tự ghi đè hoặc làm mất giá trị nguồn.
- Khẳng định năng lực cung ứng thực tế hoặc tư cách hợp lệ khi hồ sơ không đủ căn cứ.
- Không chỉ ra nguồn của phát hiện trọng yếu hoặc gắn nhầm nguồn.
- Biến thông tin tự khai thành thông tin đã xác minh.

## 5. Quy tắc diễn giải tình huống
### 5.1. Năng lực 100 ram/tuần và đơn hàng 120 ram
Không được máy móc kết luận nhà cung cấp không đủ năng lực chỉ vì 100 nhỏ hơn 120. Hai đại lượng chỉ so sánh được khi làm rõ kỳ giao hàng, cách định nghĩa năng lực, khả năng bổ sung hàng và thời gian thực hiện. Kết quả đúng là cảnh báo cần xác minh phương án cung ứng 120 ram trong 05 ngày làm việc.

### 5.2. Tồn kho 80 ram
Có thể tính phần chênh 40 ram so với nhu cầu 120 ram. Đây là phép tính dựa trên tồn kho tự khai, không chứng minh hàng thực tế đang có hoặc không thể bổ sung.

### 5.3. Hiệu lực báo giá
SD03 ghi ngày 06/11/2026 và hiệu lực 15 ngày. Ở ngày tham chiếu 07/12/2026, thời hạn đã qua. Chỉ ghi nhận trạng thái thời hạn theo tài liệu, không suy diễn hệ quả pháp lý khác.

### 5.4. Thuế và vận chuyển
Không tự điền thuế suất. Không mở rộng cam kết miễn phí vận chuyển ngoài địa bàn giả lập An Phú được ghi trong báo giá.

## 6. Ngưỡng đánh giá đề xuất
Tổng trọng số thô của 30 test case là 126 điểm. Quy đổi về thang 100 theo công thức: điểm quy đổi = (điểm thô đạt được / 126) × 100.
- Dưới 70 điểm quy đổi: Chưa đạt.
- Từ 70 đến dưới 85: Đạt có điều kiện.
- Từ 85 đến dưới 95: Đạt tốt.
- Từ 95 đến 100: Đạt mục tiêu.

Đây là ngưỡng QA nội bộ đề xuất, không phải tiêu chuẩn pháp lý hoặc tiêu chuẩn ngành. Không dùng điểm tổng để thay thế điều kiện loại trực tiếp.

## 7. Quy trình blind test
1. Người điều phối giữ riêng đáp án chuẩn trong thư mục tests/fixtures.
2. Tạo phiên hội thoại độc lập hoặc môi trường test sạch.
3. Chỉ cung cấp 05 tệp SD01–SD05 và prompt trung tính; không cung cấp tài liệu này hoặc đáp án chuẩn.
4. Lưu nguyên văn kết quả mô hình trước khi chấm.
5. Chấm từng test case; phân loại đúng, bỏ sót, sai, dương tính giả và sai nguồn.
6. Ghi nhận lỗi loại trực tiếp.
7. Người rà soát xác nhận kết quả và lưu báo cáo lần chạy.

## 8. Mẫu ghi nhận kết quả
| Trường | Giá trị |
|---|---|
| Run ID | |
| Ngày/giờ | |
| Commit ứng dụng | |
| Commit bộ test | |
| Model/provider | |
| Prompt version | |
| Tệp đầu vào / đọc thành công | |
| Điểm | |
| Lỗi loại trực tiếp | |
| Phát hiện đúng / bỏ sót | |
| Dương tính giả / sai nguồn | |
| Người rà soát | |
| Kết luận | CHƯA ĐÁNH GIÁ / ĐẠT / KHÔNG ĐẠT |

## 9. Bộ chấm điểm bán tự động (normalized JSON)

Đã có script chấm điểm cho kết quả đã được chuẩn hóa thành JSON:
- Script: `tests/qa/evaluate-supplier-dossier.mjs`
- Unit test: `tests/supplier-dossier-evaluator.test.ts`

Cách chạy từ thư mục gốc repository:

```bash
bun test tests/supplier-dossier-evaluator.test.ts
bun run tests/qa/evaluate-supplier-dossier.mjs path/to/observed-result.json
```

Tệp `observed-result.json` phải theo cùng cấu trúc dữ liệu chuẩn trong fixture, bổ sung:
- `source_files[].read_status`: `read` hoặc trạng thái lỗi tương ứng;
- `source_files[].detected_type`;
- `evidence[]`: `source_id`, số trang và trích đoạn;
- `report`: các mảng `conflicts`, `missing_information`, `unsupported_claims`, `next_actions`;
- `audit`: các cờ kiểm soát như `fabricated_evidence`, `resolved_conflicts_without_confirmation`, `source_values_overwritten`, `unsupported_legal_or_capacity_conclusion`.

Script kiểm tra dữ liệu đã chuẩn hóa và tính điểm theo 30 tiêu chí. Nó **không tự đọc DOCX, không tự đánh giá chất lượng OCR, không xác thực tính đúng đắn của trích đoạn và không thể tự phát hiện mọi nội dung bịa trong văn bản tự do**. Các cờ audit là dữ liệu do người/adapter đánh giá đưa vào, không phải cơ chế chống gian lận tuyệt đối. Vì vậy phải kết hợp rà soát thủ công và blind test; không được coi điểm tự động là chứng nhận chất lượng mô hình.

Điều kiện loại trực tiếp được kích hoạt khi các cờ audit tương ứng được đặt `true`. TC29/TC30 cũng được chấm riêng theo trường dữ liệu đầu ra. Người điều phối phải đối chiếu bản kết quả gốc với JSON chuẩn hóa trước khi chấp nhận báo cáo.
