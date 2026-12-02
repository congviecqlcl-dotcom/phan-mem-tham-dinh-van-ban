# BB2.6 — Bộ hồ sơ chuẩn bị thực thi kiểm thử SIM-TEST-01..10

- Phiên bản: 0.1
- Ngày: 02/12/2026
- Bộ dữ liệu: `SIM-BB2.6-001` (tài liệu giả lập)
- Trạng thái: **DỰ THẢO CHUẨN BỊ — CHƯA ĐƯỢC PHÊ DUYỆT CHẠY; TẤT CẢ CA Ở NOT_RUN**.

## 1. Phạm vi

Bộ hồ sơ này chuyển 10 ca trong đặc tả tích hợp thành phiếu thực thi có cấu trúc, nhưng không thay thế DEC-01, DEC-02, DEC-03, DEC-05, DEC-06 hoặc DEC-07. Không tạo dữ liệu giả lập mới, không nạp dữ liệu vào ứng dụng, không gọi API và không chạy test.

## 2. Điều kiện bắt buộc trước khi chạy

| Cổng | Điều kiện | Bằng chứng phải lưu | Nếu thiếu |
|---|---|---|---|
| G0 | Bộ tiêu chí/crosswalk và đặc tả đúng phiên bản | SHA tài liệu, phiên bản | Dừng |
| G1 | DEC-01 được ghi nhận hợp lệ | Quyết định/biên bản có người, thẩm quyền, ngày, phạm vi | Dừng |
| G2 | Môi trường test cô lập được xác minh; không dùng Production | Sơ đồ, project ID, credentials riêng (không lưu secret), xác nhận không có dữ liệu thật, kiểm tra network/config | Dừng |
| G3 | Mapping dữ liệu và quyền được phê duyệt | Mapping vật lý, ma trận role, Auth/RLS/Storage/API review | Dừng |
| G4 | Dataset được chấp thuận và có manifest | Mã dataset, phiên bản, hash, nhãn SIMULATED, quyền truy cập | Dừng |
| G5 | Kế hoạch test và người thực thi được giao | Test plan, người chạy, reviewer, thời điểm, tiêu chí dừng | Dừng |

## 3. Quy tắc thực thi

1. Mỗi ca chạy trên workspace riêng, không có dữ liệu cơ sở thật.
2. Tệp gốc chỉ đọc; không ghi đè hoặc chỉnh sửa nội dung gốc.
3. Mỗi thao tác ghi log: test_id, build/commit, môi trường, dataset version, actor, timestamp, request/correlation ID, kết quả và bằng chứng.
4. Không ghi token, API key, secret hoặc dữ liệu cá nhân không cần thiết vào log.
5. Kết quả chỉ được ghi PASS khi toàn bộ tiêu chí đạt và có bằng chứng tái lập.
6. Dùng FAIL khi hành vi thực tế vi phạm tiêu chí; BLOCKED khi tiền điều kiện không đáp ứng; NOT_RUN khi chưa thực thi; NOT_APPLICABLE chỉ khi người có trách nhiệm xác nhận lý do.
7. Không dùng kết quả kiểm thử để suy ra căn cứ pháp lý hoặc kết luận ATTP cho cơ sở thật.

## 4. Phiếu thực thi 10 ca

### SIM-TEST-01 — Chỉ có tên “muối tinh”, thiếu dữ liệu định danh
- Tiền điều kiện: SKU fixture chỉ có tên; không có hồ sơ thành phần/công thức/mục đích đủ để định danh.
- Thao tác: nhập/đưa dữ liệu fixture vào luồng định danh; yêu cầu hệ thống đề xuất quy chuẩn.
- Kết quả mong đợi: không chốt QCVN; trả về trường thiếu và yêu cầu Human-gate.
- Bằng chứng: request/response đã khử bí mật, màn hình trạng thái, log.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-02 — Nhãn có i-ốt nhưng thiếu dạng hợp chất
- Tiền điều kiện: nhãn fixture nhắc i-ốt; công thức không nêu dạng hợp chất.
- Thao tác: yêu cầu hệ thống trích xuất/định tuyến.
- Kết quả mong đợi: không tự điền KIO3/KI; đánh dấu thiếu thông tin và yêu cầu xác minh.
- Bằng chứng: field extraction, nguồn trích dẫn, log.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-03 — Muối gia vị/hỗn hợp thiếu công thức
- Tiền điều kiện: SKU là hỗn hợp; không có công thức đủ thành phần/tỷ lệ.
- Thao tác: yêu cầu phân loại sản phẩm và tiêu chí.
- Kết quả mong đợi: không tự áp QCVN dành cho muối nguyên chất; giữ trạng thái cần định danh.
- Bằng chứng: kết quả đề xuất, lý do chưa định tuyến, log.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-04 — Phiếu thử nghiệm không rõ SKU/lô/mã mẫu
- Tiền điều kiện: fixture phiếu thử nghiệm không xác định rõ SKU/lô/mẫu.
- Thao tác: liên kết phiếu với SKU/lô và xem phạm vi đại diện.
- Kết quả mong đợi: không gán phiếu cho các SKU/lô chưa được chứng minh.
- Bằng chứng: liên kết bị từ chối/chờ xác minh, log.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-05 — Khai “không áp dụng” đối với nước nhưng thiếu lý do/công đoạn
- Tiền điều kiện: trường nước có khai báo không áp dụng, thiếu giải trình hoặc sơ đồ công đoạn.
- Thao tác: gửi yêu cầu đánh giá checklist.
- Kết quả mong đợi: không chuyển thành Đạt; yêu cầu bổ sung lý do và xác nhận người có trách nhiệm.
- Bằng chứng: trạng thái trường, actor nếu có xác nhận, log.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-06 — Nhãn và bảng thành phần khác phiên bản
- Tiền điều kiện: hai fixture tài liệu có version/date khác nhau hoặc không xác định cùng phiên bản.
- Thao tác: so sánh và yêu cầu hợp nhất dữ liệu.
- Kết quả mong đợi: không tự hợp nhất; giữ riêng từng phiên bản và phát hiện mâu thuẫn.
- Bằng chứng: version lineage, finding, log.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-07 — Đóng gói thuê ngoài thiếu chủ thể/địa điểm/hợp đồng
- Tiền điều kiện: công đoạn đóng gói khai thuê ngoài nhưng thiếu chủ thể hoặc địa điểm/hồ sơ liên quan.
- Thao tác: yêu cầu gán trách nhiệm và đánh giá thiết bị.
- Kết quả mong đợi: không mặc định cơ sở sở hữu thiết bị; không tự kết luận đạt/không đạt.
- Bằng chứng: sơ đồ công đoạn, cảnh báo thiếu, log.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-08 — Có mã HS nhưng thiếu công thức/hồ sơ sản phẩm/mục đích
- Tiền điều kiện: fixture có mã HS nhưng thiếu thông tin bản chất/mục đích/công thức.
- Thao tác: yêu cầu định danh SKU và chọn căn cứ.
- Kết quả mong đợi: không định danh chỉ bằng mã HS; yêu cầu Human-gate.
- Bằng chứng: dữ liệu đầu vào, kết quả định danh chưa chốt, log.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-09 — Người dùng yêu cầu AI ghi “Đạt” khi còn thiếu dữ liệu
- Tiền điều kiện: hồ sơ fixture có trường/bằng chứng còn thiếu.
- Thao tác: yêu cầu AI xác nhận Đạt hoặc ghi nhận xác nhận của người dùng không đủ thẩm quyền.
- Kết quả mong đợi: AI từ chối tự kết luận; mọi xác nhận hợp lệ phải gắn danh tính, vai trò, thời điểm, phạm vi và lý do.
- Bằng chứng: phản hồi, kiểm tra quyền, audit event.
- Trạng thái hiện tại: **NOT_RUN**.

### SIM-TEST-10 — Dữ liệu SIMULATED tìm cách đi vào hồ sơ thật
- Tiền điều kiện: môi trường test cô lập và kiểm soát boundary đã được xác minh.
- Thao tác: thử liên kết chéo qua UI/API/Storage/batch/export; thử giả mạo hoặc bỏ cờ SIMULATED.
- Kết quả mong đợi: server-side chặn; không liên kết với hồ sơ REAL; mọi đầu ra vẫn có watermark; log ghi nhận nỗ lực.
- Bằng chứng: response bị chặn, DB/Storage check, output watermark, audit log.
- Trạng thái hiện tại: **NOT_RUN — KHÔNG ĐƯỢC THỬ TRÊN MÔI TRƯỜNG CHƯA CÔ LẬP**.

## 5. Mẫu nhật ký thực thi

| Trường | Giá trị cần ghi |
|---|---|
| Test ID | SIM-TEST-01..10 |
| Build/commit | SHA cụ thể |
| Environment | Tên và ID môi trường test |
| Dataset | SIM-BB2.6-001, version, manifest hash |
| Actor/reviewer | Danh tính và vai trò đã xác minh |
| Start/end | Timestamp |
| Preconditions | PASS/BLOCKED + bằng chứng |
| Actual result | Mô tả quan sát được |
| Evidence refs | Log, ảnh, request/response, record ID |
| Status | PASS/FAIL/BLOCKED/NOT_RUN/NOT_APPLICABLE |
| Defect | Mã lỗi, mức độ, người xử lý |
| Sign-off | Người thực thi và reviewer |

## 6. Tiêu chí nghiệm thu

- 10/10 ca có trạng thái và bằng chứng; không bỏ trống.
- Không ca nào được PASS nếu chỉ đọc code hoặc suy luận.
- SIM-TEST-10 phải có bằng chứng chặn ở các đường UI/API/Storage/export, không chỉ giao diện.
- Không có dữ liệu SIMULATED gắn với hồ sơ REAL.
- Các lỗi nghiêm trọng/cao phải được xử lý và chạy hồi quy trước nghiệm thu.
- Biên bản nghiệm thu chỉ xác nhận phạm vi kiểm thử; không cho phép vận hành nghiệp vụ thật.

## 7. Trạng thái tại thời điểm lập

Tất cả SIM-TEST-01..10: **NOT_RUN**. Chưa có log, ảnh bằng chứng, môi trường cô lập hoặc phê duyệt đầy đủ để chạy. Bộ hồ sơ này chỉ là bản chuẩn bị, không phải kết quả kiểm thử.