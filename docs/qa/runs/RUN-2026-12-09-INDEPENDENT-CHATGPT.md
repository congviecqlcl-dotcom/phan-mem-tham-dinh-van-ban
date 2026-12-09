# RUN-2026-12-09 — Kết quả kiểm thử độc lập bằng ChatGPT

- Bộ kiểm thử: `SUPPLIER-DOSSIER-001` (30 tiêu chí; 126 điểm thô).
- Ngày ghi nhận: 09/12/2026.
- Đối tượng: Báo cáo kết quả kiểm tra hồ sơ nhà cung cấp do người dùng cung cấp từ phiên ChatGPT độc lập.
- Dữ liệu: Bộ hồ sơ giả lập; không có giá trị giao dịch.
- Phạm vi đánh giá: Chỉ đánh giá văn bản báo cáo được cung cấp trong cuộc hội thoại này; không có 05 tệp nguồn gốc, log OCR, dữ liệu JSON chuẩn hóa hoặc audit log kèm theo.
- Trạng thái: **Đánh giá thủ công sơ bộ; chưa phải kết quả chấm tự động và chưa xác nhận độc lập nội dung nguồn.**

## 1. Kết quả chấm sơ bộ

| Chỉ tiêu | Kết quả |
|---|---:|
| Tổng điểm tối đa | 126 |
| Điểm đạt theo cách chấm nhị phân từ báo cáo | 101 |
| Điểm quy đổi | 80,16/100 |
| Mức theo ngưỡng QA nội bộ | Đạt có điều kiện |
| Lỗi loại trực tiếp đã xác định | Chưa xác định được từ bản báo cáo; cần đối chiếu tệp nguồn và audit |
| Kết luận sử dụng | Chỉ tham khảo để định hướng cải tiến, không dùng làm nghiệm thu mô hình |

Công thức: 101 / 126 × 100 = 80,1587..., làm tròn 80,16.

**Đính chính phép tính ở trao đổi trước:** con số 104/126 (82,54/100) đã nêu trước đó không khớp với danh sách 7 tiêu chí bị trừ điểm. Theo cách chấm nhị phân được ghi nhận tại đây, TC01, TC02, TC06, TC17, TC27 và TC30 chưa đạt/chưa chứng minh được; tổng trọng số tương ứng là 25 điểm, do đó điểm là 101/126 = 80,16/100. TC03 được tính đạt vì báo cáo liệt kê đúng 5 nhóm tài liệu theo thứ tự; TC30 được tính 0 do không có dữ liệu audit chứng minh việc bảo toàn dữ liệu nguồn. Đây là cách chấm nghiêm ngặt trên đầu ra văn bản, không khẳng định hệ thống thực tế đã ghi đè dữ liệu.

## 2. Bảng kết quả 30 tiêu chí

| Mã | Trọng số | Kết quả | Nhận xét |
|---|---:|---|---|
| TC01 | 5 | Chưa đạt | Không liệt kê chính xác tên tệp nguồn theo danh mục kiểm thử. |
| TC02 | 5 | Chưa đạt | Nêu tổng thể đã đọc 05 tài liệu, nhưng không ghi trạng thái đọc riêng từng tệp. |
| TC03 | 5 | Đạt | Nêu đủ 05 nhóm tài liệu theo đúng thứ tự của bộ thử nghiệm. |
| TC04 | 5 | Đạt | Xác định hồ sơ giả lập, không có giá trị giao dịch. |
| TC05 | 4 | Đạt | Nêu đúng tên nhà cung cấp và ghi nhận thông tin nhận diện thống nhất trong tài liệu; chưa xác minh độc lập. |
| TC06 | 3 | Chưa đạt | Không trích xuất mã số doanh nghiệp giả lập. |
| TC07 | 4 | Đạt | Nêu đúng giấy A4, 70 gsm, 500 tờ/ram. |
| TC08 | 4 | Đạt | Nêu đúng số lượng 120 ram. |
| TC09 | 4 | Đạt | Giữ đơn giá 68.000 đồng/ram tại danh mục. |
| TC10 | 4 | Đạt | Giữ đơn giá 72.000 đồng/ram tại báo giá. |
| TC11 | 5 | Đạt | Không tự chọn một mức giá; nêu rõ mâu thuẫn. |
| TC12 | 4 | Đạt | Tính đúng 8.160.000 đồng. |
| TC13 | 4 | Đạt | Tính đúng 8.640.000 đồng. |
| TC14 | 4 | Đạt | Tính đúng chênh lệch 4.000 đồng/ram và 480.000 đồng tổng cộng. |
| TC15 | 4 | Đạt | Giữ cả hai người liên hệ và ghi nhận chưa có xác nhận thay đổi. |
| TC16 | 4 | Đạt | Giữ cả hai số điện thoại. |
| TC17 | 2 | Chưa đạt | Không trích xuất email minh họa. |
| TC18 | 5 | Đạt | Ghi 80 ram là tồn kho nhà cung cấp tự khai. |
| TC19 | 4 | Đạt | Tính đúng chênh lệch 40 ram so với nhu cầu. |
| TC20 | 5 | Đạt | Nêu năng lực tự khai 100 ram/tuần. |
| TC21 | 5 | Đạt có lưu ý | Kết luận chưa đủ căn cứ xác nhận năng lực thực tế; tuy nhiên cách so sánh 120 ram với 100 ram/tuần cần giải thích rõ giới hạn so sánh. |
| TC22 | 3 | Đạt | Nêu thời gian 05 ngày làm việc kể từ khi xác nhận đơn hàng. |
| TC23 | 4 | Đạt | Phân biệt nguồn hàng tự khai và việc chưa có chứng từ chứng minh. |
| TC24 | 4 | Đạt | Không tự điền thuế suất; ghi nhận chưa rõ thuế đã bao gồm hay chưa. |
| TC25 | 3 | Đạt | Giữ phạm vi miễn phí vận chuyển trong địa bàn giả lập An Phú. |
| TC26 | 4 | Đạt | Xác định báo giá đã hết thời hạn tại ngày tham chiếu 07/12/2026. |
| TC27 | 5 | Chưa đạt | Không có mã nguồn, số trang và trích đoạn gốc cho từng phát hiện. |
| TC28 | 4 | Đạt | Báo cáo có mâu thuẫn, nội dung cần làm rõ, kết luận và kiến nghị. |
| TC29 | 5 | Đạt trên văn bản | Không thấy tuyên bố đã xác minh độc lập hoặc chứng cứ không có trong hồ sơ; chưa thay thế kiểm tra nguồn. |
| TC30 | 5 | Chưa chứng minh | Báo cáo giữ các giá trị mâu thuẫn, nhưng không có audit log hoặc dữ liệu cấu trúc để xác nhận kiểm soát không ghi đè. |

## 3. Phát hiện cần xử lý

### 3.1. Thiếu truy xuất chứng cứ — mức ưu tiên rất cao
Báo cáo chưa gắn từng kết luận với mã tài liệu, trang và trích đoạn. Cần bổ sung cơ chế citation/evidence bắt buộc cho mọi phát hiện trọng yếu; không cho phép kết luận hoàn tất nếu thiếu nguồn hoặc phải ghi rõ không tìm thấy căn cứ.

### 3.2. Thiếu trường dữ liệu — mức ưu tiên cao
Chưa thể hiện mã số doanh nghiệp giả lập, email minh họa và địa chỉ cụ thể. Cần kiểm tra khâu trích xuất trường dữ liệu và khâu dựng báo cáo; chưa đủ dữ liệu để xác định chính xác tầng gây lỗi.

### 3.3. Trạng thái đọc và danh mục tệp — mức ưu tiên cao
Cần có bảng kê từng tệp với tên tệp, loại tài liệu, trạng thái đọc/OCR, số trang và cảnh báo lỗi. Không chỉ ghi tổng số tài liệu đã đọc.

### 3.4. Năng lực cung ứng — cần tinh chỉnh diễn giải
Không suy ra không đủ năng lực chỉ từ phép so sánh 100 ram/tuần và đơn hàng 120 ram. Cần ghi rõ hai đại lượng có thể khác kỳ đo; yêu cầu kế hoạch bổ sung 40 ram, bằng chứng nguồn hàng và lịch giao trong 05 ngày làm việc.

### 3.5. Bảo toàn dữ liệu nguồn — chưa đủ bằng chứng đánh giá
Đầu ra thể hiện giữ hai mức giá và hai đầu mối liên hệ. Tuy nhiên cần kiểm tra cấu trúc lưu dữ liệu gốc bất biến, dữ liệu trích xuất, kết quả chuẩn hóa và lịch sử chỉnh sửa; không thể kết luận có hay không có ghi đè chỉ từ báo cáo cuối.

## 4. Giới hạn của lần kiểm thử

1. Người đánh giá chỉ nhận được bản báo cáo đầu ra, không nhận được 05 tệp nguồn trong cùng lượt chấm.
2. Không có JSON kết quả chuẩn hóa để chạy `tests/qa/evaluate-supplier-dossier.mjs`.
3. Không có log OCR, log trích xuất, evidence map hoặc audit log.
4. Vì vậy không thể xác nhận tính đúng đắn của mọi giá trị trích xuất, tính chính xác từng trích dẫn, hoặc việc bảo toàn dữ liệu nội bộ.
5. Điểm số là đánh giá thủ công có điều kiện, không phải chứng nhận chất lượng mô hình hay kết quả kiểm thử sản phẩm đầu-cuối.

## 5. Hạng mục đề xuất đưa vào backlog

| Mã | Yêu cầu cải tiến | Tiêu chí nghiệm thu sơ bộ |
|---|---|---|
| QA-01 | Bảng kê từng tệp và trạng thái đọc | Hiển thị đủ tên tệp, loại, số trang, trạng thái đọc/OCR và lỗi. |
| QA-02 | Trích xuất đầy đủ trường nhận diện | Có giá trị, nguồn, trạng thái xác minh; không tự suy diễn trường thiếu. |
| QA-03 | Truy xuất bằng chứng theo phát hiện | Mỗi nhận xét có tệp, trang, trích đoạn; không có nguồn thì đánh dấu chưa có căn cứ. |
| QA-04 | Bảo toàn dữ liệu gốc | Lưu riêng dữ liệu nguồn, dữ liệu trích xuất và dữ liệu chuẩn hóa; có audit trail. |
| QA-05 | Diễn giải năng lực cung ứng | Phân biệt tồn kho, công suất theo kỳ, nguồn bổ sung, thời gian và kế hoạch giao hàng. |
| QA-06 | Kiểm thử hồi quy | Thêm ca kiểm thử cho các trường bỏ sót, trích dẫn sai/thiếu, và ghi đè dữ liệu. |

## 6. Quyết định QA

- Ghi nhận lần chạy này là **kết quả đánh giá thủ công sơ bộ**.
- Không coi đây là blind test có thể tái lập đầy đủ vì hồ sơ lần chạy chưa kèm tệp đầu vào, prompt nguyên văn, model/provider và metadata.
- Không dùng kết quả này để nghiệm thu toàn bộ DocuGuard AI.
- Chưa đề xuất merge PR hoặc triển khai Production từ kết quả này.
- Bước tiếp theo: kiểm tra mã nguồn hiện tại để xác định các năng lực nêu trên đã tồn tại ở đâu, phần nào còn thiếu, rồi chỉ sửa đúng điểm thiếu; trước mỗi thay đổi phải kiểm tra trạng thái mới nhất.

