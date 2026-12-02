# BB2.6 — Báo cáo rà soát khả năng thực thi bộ kiểm thử giả lập

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh rà soát: `safety-review/attp-audit-hardening`
- Bộ dữ liệu: `SIM-BB2.6-001`, phiên bản 1.0
- Ngày rà soát: 02/12/2026
- Loại rà soát: kiểm tra tĩnh tài liệu và mã nguồn được lưu trên nhánh; **không phải kiểm thử chạy thực tế**.
- Trạng thái: CHƯA ĐỦ ĐIỀU KIỆN CHẠY KIỂM THỬ BB2.6 TRÊN PHẦN MỀM.

## 1. Mục tiêu và giới hạn

Rà soát xem ứng dụng hiện tại đã có điểm tiếp nhận, định danh SKU, phân loại bằng chứng và bảo vệ nhãn `SIMULATED` để chạy bộ kiểm thử BB2.6 hay chưa.

Không thực hiện:
- Chạy ứng dụng hoặc bộ test trên môi trường thực thi.
- Thay đổi mã nguồn, cấu hình, API, database/schema, Supabase, Vercel hoặc Production.
- Nạp dữ liệu giả lập vào bất kỳ hồ sơ thật nào.
- Đưa ra kết luận pháp lý hoặc kết luận đạt/không đạt đối với cơ sở.

## 2. Tệp đã rà soát trên nhánh

| Tệp | Nội dung rà soát | Kết quả kiểm tra tĩnh |
|---|---|---|
| `src/utils/auditEngine.ts` | Bộ máy kiểm tra hồ sơ | Không tìm thấy mã định danh BB2.6, SIMULATED hoặc SIM-TEST trong nội dung đã rà soát |
| `src/data/presets.ts` | Bộ mẫu/cấu hình có sẵn | Không tìm thấy mã định danh BB2.6, SIMULATED hoặc SIM-TEST trong nội dung đã rà soát |
| `src/components/DocumentAuditor.tsx` | Màn hình kiểm tra hồ sơ | Không tìm thấy mã định danh BB2.6, SIMULATED hoặc SIM-TEST trong nội dung đã rà soát |
| `tests/audit-fallback.test.ts` | Kiểm thử bộ máy dự phòng | Không có ca kiểm thử BB2.6/SIMULATED |
| `package.json` | Lệnh kiểm thử | Có lệnh `bun test`; việc có lệnh test không chứng minh đã có test BB2.6 |

Kết quả này chỉ cho phép kết luận rằng **chưa tìm thấy tích hợp/ca kiểm thử BB2.6 được định danh rõ ràng trong các tệp nêu trên**. Không khẳng định ứng dụng không có bất kỳ chức năng dùng chung nào có thể tái sử dụng.

## 3. Bảng đánh giá 10 tình huống SIM-TEST

| Mã | Nội dung cần chứng minh khi chạy | Kết quả rà soát hiện tại | Trạng thái |
|---|---|---|---|
| SIM-TEST-01 | Thiếu dữ liệu định danh thì không tự chốt QCVN 01-194 | Chưa có ca kiểm thử BB2.6 được định danh; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-02 | Nhãn có i-ốt nhưng công thức thiếu dạng hợp chất phải cảnh báo | Chưa có ca kiểm thử; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-03 | Hỗn hợp gia vị thiếu công thức không bị định tuyến như muối nguyên chất | Chưa có ca kiểm thử; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-04 | Phiếu kiểm nghiệm không gắn SKU/lô không được gán cho mọi SKU | Chưa có ca kiểm thử; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-05 | “Không áp dụng” thiếu lý do phải chờ xác minh | Chưa có ca kiểm thử; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-06 | Nhãn và công thức khác/không rõ phiên bản phải được tách và đối chiếu | Chưa có ca kiểm thử; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-07 | Thuê ngoài thiếu chủ thể/địa điểm/hợp đồng phải cảnh báo | Chưa có ca kiểm thử; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-08 | Mã HS đơn độc không được dùng để định danh | Chưa có ca kiểm thử; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-09 | Không cho phép AI/người dùng biến dữ liệu thiếu thành kết luận Đạt tự động | Chưa có ca kiểm thử; chưa chạy | CHƯA THỰC THI |
| SIM-TEST-10 | Dữ liệu SIMULATED không được nhập/xuất lẫn hồ sơ thật | Chưa thấy cơ chế/ca kiểm thử được định danh trong các tệp đã rà soát | CHƯA THỰC THI — RỦI RO CAO |

**Không có ca nào được đánh dấu PASS hoặc FAIL**, vì chưa chạy ứng dụng và chưa có bằng chứng thực thi. “Chưa thực thi” không đồng nghĩa phần mềm đã thất bại; đó là trạng thái chưa có kết quả kiểm chứng.

## 4. Các khoảng trống cần xử lý trước khi chạy

| Mã khoảng trống | Khoảng trống | Rủi ro | Điều kiện cần có |
|---|---|---|---|
| GAP-01 | Chưa xác định màn hình/luồng tiếp nhận SKU và bằng chứng cho BB2.6 | Không biết đưa dữ liệu kiểm thử vào đâu | Xác định điểm vào và luồng nghiệp vụ |
| GAP-02 | Chưa có cấu trúc liên kết bằng chứng với SKU, lô, phiên bản, trang nguồn | Gán nhầm bằng chứng hoặc mất khả năng truy nguyên | Có mô hình liên kết và kiểm soát nguồn |
| GAP-03 | Chưa tìm thấy trạng thái dữ liệu chuẩn cho thiếu dữ liệu, mâu thuẫn, không áp dụng | Có thể biến thiếu dữ liệu thành kết quả hợp lệ | Định nghĩa trạng thái và quy tắc chuyển trạng thái |
| GAP-04 | Chưa tìm thấy cơ chế bảo toàn nhãn SIMULATED qua hồ sơ và đầu ra | Nhiễm dữ liệu giả lập vào hồ sơ thật | Cách ly dữ liệu kiểm thử, chặn xuất/nhập chéo |
| GAP-05 | Chưa có bộ test tự động BB2.6 | Không thể lặp lại kiểm thử hồi quy | Bổ sung test theo từng tình huống sau khi được duyệt |
| GAP-06 | Chưa chứng minh được audit trail và Human-gate cho xác nhận SKU/căn cứ | Không rõ ai xác nhận và ai chịu trách nhiệm | Có nhật ký, quyền và bước xác nhận người dùng |

## 5. Kết luận và quyết định chuyển bước

1. Bộ dữ liệu giả lập đã có ở mức tài liệu, nhưng chưa được thực thi trên phần mềm.
2. Rà soát tĩnh chưa tìm thấy tích hợp hoặc test BB2.6/SIMULATED được định danh trong các tệp mã nguồn chính đã kiểm tra.
3. Vì vậy, **không được tuyên bố 10 tình huống đã kiểm thử thành công**.
4. Chưa đủ cơ sở để nạp bộ dữ liệu vào ứng dụng hoặc tự sửa code/schema để tạo chức năng.
5. Trạng thái hồ sơ cơ sở thực tế vẫn là G0; bộ dữ liệu giả lập không làm thay đổi trạng thái này.

## 6. Đề xuất bước tiếp theo — không trùng lặp tài liệu

Bước tiếp theo hợp lý là lập và duyệt **đặc tả kiểm thử tích hợp BB2.6**, gồm:
- Sơ đồ luồng thao tác trên ứng dụng, xác định rõ chức năng hiện có và chức năng còn thiếu.
- Bản đồ dữ liệu đầu vào/đầu ra cho cơ sở, SKU, bằng chứng, lô, phiên bản và nhãn SIMULATED.
- Ma trận phân quyền, Human-gate, audit trail và cách ly dữ liệu kiểm thử.
- Tiêu chí chấp nhận cho 10 tình huống SIM-TEST-01..10.
- Kế hoạch kiểm thử trên môi trường riêng, không dùng Production.
- Danh sách thay đổi code/API/schema (nếu cần) để trình duyệt riêng trước khi thực hiện.

**Cổng phê duyệt:** Chỉ sau khi đặc tả được duyệt mới triển khai thay đổi kỹ thuật hoặc chạy kiểm thử tích hợp. Không tự động thực hiện các thay đổi này trong báo cáo rà soát hiện tại.

## 7. Dấu vết rà soát

Các tệp nguồn đã đọc trực tiếp trên nhánh:
- `src/utils/auditEngine.ts`
- `src/data/presets.ts`
- `src/components/DocumentAuditor.tsx`
- `tests/audit-fallback.test.ts`
- `package.json`

Báo cáo này ghi nhận kết quả rà soát tĩnh tại thời điểm lập; không phải log chạy test, không phải báo cáo nghiệm thu phần mềm và không chứng minh trạng thái triển khai trên Vercel/Supabase.
