# BB2.6 — Đặc tả kiểm thử tích hợp nghiệp vụ và an toàn dữ liệu

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh tài liệu: `safety-review/attp-audit-hardening`
- Phiên bản: 1.0 — đặc tả trước triển khai
- Ngày lập: 02/12/2026
- Trạng thái: **DỰ THẢO NGHIỆP VỤ/KỸ THUẬT — CHƯA PHÊ DUYỆT TRIỂN KHAI**
- Bộ dữ liệu tham chiếu: `ATTP-V1-BB2.6-simulated-pilot-test-dataset.md`, mã `SIM-BB2.6-001`.
- Báo cáo đầu vào: `ATTP-V1-BB2.6-simulated-test-readiness-review.md`.

## 1. Mục tiêu

Định nghĩa cách kiểm thử có thể lặp lại đối với luồng BB2.6, tập trung vào:
1. Tiếp nhận và phân loại hồ sơ/bằng chứng.
2. Định danh từng SKU và công đoạn.
3. Liên kết bằng chứng với SKU, lô, phiên bản và vị trí nguồn.
4. Phát hiện dữ liệu thiếu, mâu thuẫn và khai báo “không áp dụng”.
5. Giữ Human-gate đối với định danh, lựa chọn căn cứ và mọi kết luận nghiệp vụ.
6. Cách ly dữ liệu `SIMULATED` khỏi hồ sơ thật và đầu ra hành chính.

Đặc tả này không xác nhận căn cứ pháp lý áp dụng cho sản phẩm muối cụ thể, không thay thế crosswalk BB2.6, ma trận QCVN hoặc quyết định của công chức/người có thẩm quyền.

## 2. Phạm vi và ngoài phạm vi

### 2.1. Trong phạm vi

- Kiểm thử tài liệu và luồng nghiệp vụ BB2.6 ở môi trường phát triển/kiểm thử riêng.
- Kiểm thử ba SKU giả lập trong bộ `SIM-BB2.6-001`.
- Kiểm thử các trạng thái dữ liệu, liên kết bằng chứng, nhật ký và hàng rào dữ liệu giả lập.
- Kiểm thử đầu ra dự thảo có ghi rõ trạng thái và nguồn.

### 2.2. Ngoài phạm vi

- Không kiểm tra/chấm ngưỡng kỹ thuật bằng kết quả giả định.
- Không kết luận cơ sở đạt/không đạt điều kiện ATTP.
- Không tự xác định mẫu BB2.6/BB2.7/BB2.8 cho một cơ sở thật.
- Không tự tạo, sửa hoặc phát hành hồ sơ TTHC, biên bản chính thức, giấy chứng nhận.
- Không triển khai lên Production, không thay đổi Supabase/Vercel/secret, không thay đổi schema/API/code khi chưa có phê duyệt riêng.
- Không dùng dữ liệu giả lập làm bằng chứng thực địa hoặc hồ sơ thẩm định.

## 3. Căn cứ nghiệp vụ và nguyên tắc nguồn

Đặc tả kế thừa nguyên tắc từ các tài liệu BB2.6 đã có:
- `ATTP-V1-BB2.6-product-and-process-identification.md`: định danh theo từng SKU; tách cơ sở/địa điểm/hoạt động, sản phẩm/SKU/lô và công đoạn/chủ thể; không định danh chỉ bằng tên hoặc mã HS; mọi định tuyến là đề xuất chờ công chức xác nhận.
- `ATTP-V1-BB2.6-pilot-case-intake-and-evidence-checklist.md`: giữ tệp gốc; quản lý mã bằng chứng, nguồn, phiên bản; phân biệt tài liệu thí điểm với thành phần hồ sơ TTHC; không tạo nghĩa vụ nộp thêm tài liệu.
- `ATTP-V1-BB2.6-simulated-pilot-test-dataset.md`: mọi dữ liệu giả lập phải mang nhãn SIMULATED; không tạo kết quả kiểm nghiệm/ngưỡng giả; không dùng cho hồ sơ thật.
- `ATTP-V1-BB2.6-line-by-line-crosswalk.md` và `ATTP-V1-BB2.6-programmable-criteria.md`: nguồn đối chiếu tiêu chí; đặc tả này không thay đổi các mã tiêu chí/SOP đã được lập.

Nếu tài liệu nguồn có điểm chưa khóa hoặc khác biệt, giữ nguyên trạng thái cần xác minh; không tự hòa giải bằng suy luận.

## 4. Hiện trạng kỹ thuật đã xác minh và giới hạn

Đã đọc trực tiếp các tệp trên nhánh:
- `src/components/DocumentAuditor.tsx`: luồng hiện có nhận tệp, trích xuất nội dung, gửi `/api/parse-document`, gửi nội dung văn bản tới `/api/audit-document`, có bộ máy dự phòng phía trình duyệt và chức năng xuất báo cáo/tài liệu.
- `server.ts`: có endpoint `POST /api/parse-document` và `POST /api/audit-document`; endpoint thẩm định nhận `content`, `docType`, `fileName` và gọi `performSingleAudit`.
- `src/utils/auditEngine.ts`: bộ máy quy tắc hiện hữu tập trung phân tích nội dung văn bản.
- `src/types.ts`: các kiểu dữ liệu hiện hữu gồm `DocumentFileItem`, `AuditResult`, `AuditIssue`, `DocumentType`; chưa thấy mô hình cơ sở/SKU/bằng chứng/lô/phiên bản trong các kiểu đã kiểm tra.
- `tests/audit-fallback.test.ts`: chưa có ca kiểm thử BB2.6/SIMULATED được định danh.
- `package.json`: có lệnh `bun test`.

**Nhận định kiến trúc:** luồng đang thấy là luồng kiểm tra tài liệu tổng quát, chưa chứng minh có phân hệ quản lý hồ sơ cơ sở/SKU/bằng chứng và định tuyến BB2.6. Vì vậy không được coi việc tải tệp vào DocumentAuditor hiện tại là đã thực hiện quy trình thí điểm BB2.6. Có thể tái sử dụng thành phần trích xuất tệp sau khi đánh giá riêng, nhưng cần thiết kế luồng nghiệp vụ BB2.6 riêng.

Không có đủ bằng chứng từ các tệp đã đọc để xác nhận trạng thái phân quyền người dùng, audit trail bền vững, RLS, cơ sở dữ liệu hoặc môi trường triển khai. Các nội dung này phải được khảo sát riêng trước khi tích hợp.

## 5. Luồng nghiệp vụ mục tiêu

Luồng đề xuất cho môi trường kiểm thử:

1. **Tạo vùng kiểm thử**: tạo một test workspace tách biệt; mọi hồ sơ trong vùng có cờ `SIMULATED=true` bất biến.
2. **Tạo hồ sơ kiểm thử**: nhận mã bộ dữ liệu, phiên bản, nguồn tạo và mục đích kiểm thử.
3. **Khai báo cơ sở/địa điểm/hoạt động**: lưu dữ liệu giả lập; không tự xác nhận hoạt động thuộc BB2.6.
4. **Khai báo SKU**: mỗi SKU là một bản ghi độc lập; không kế thừa công thức/nhãn từ SKU khác.
5. **Tiếp nhận bằng chứng**: lưu bản gốc bất biến, metadata, mã bằng chứng, hash tệp (nếu hệ thống hỗ trợ), ngày nhận, người nhận, nguồn, số trang và trạng thái đọc được.
6. **Trích xuất**: OCR/parser chỉ tạo bản trích xuất dự thảo; lưu liên kết tới tệp gốc, trang/vị trí và phiên bản bộ trích xuất.
7. **Liên kết bằng chứng**: người dùng gắn bằng chứng với một hoặc nhiều SKU/lô/công đoạn chỉ khi tài liệu chứng minh phạm vi đó; không tự gán theo tên gần giống.
8. **Đối chiếu dữ liệu**: phát hiện thiếu, khác phiên bản, mâu thuẫn và liên kết không rõ.
9. **Đề xuất định danh**: AI/hệ thống chỉ nêu nhánh ứng viên và lý do; không chốt QCVN/tiêu chí nếu thiếu dữ liệu.
10. **Human-gate**: công chức/người được giao xác nhận dữ liệu, phạm vi SKU/công đoạn và căn cứ ứng viên; lưu người xác nhận, thời điểm, phiên bản.
11. **Sinh kết quả kiểm thử**: xuất báo cáo kỹ thuật có watermark “DỮ LIỆU GIẢ LẬP — KHÔNG CÓ GIÁ TRỊ THẨM ĐỊNH”.
12. **Đóng bộ kiểm thử**: lưu log, kết quả từng test, lỗi, bằng chứng thực thi và người kiểm thử.

Các bước 1–12 là **luồng mục tiêu đề xuất**, chưa phải chức năng đã có trong ứng dụng.

## 6. Mô hình dữ liệu logic tối thiểu (không phải schema triển khai)

| Đối tượng logic | Trường tối thiểu | Quy tắc |
|---|---|---|
| TestWorkspace | workspace_id, dataset_code, dataset_version, environment, simulated_flag, created_at, created_by | `simulated_flag=true` bất biến trong bộ kiểm thử |
| CaseFile | case_id, workspace_id, facility_name, site_ref, activity_claim, case_status | Không được gắn vào hồ sơ thật |
| ProductSKU | sku_id, case_id, sku_code, trade_name, intended_use, composition_version, label_version, product_status | Mỗi SKU/công thức/phiên bản tách riêng |
| ProcessStep | step_id, case_id, sku_id, sequence, process_name, site_ref, operator_ref, outsourced_flag | Tách địa điểm và chủ thể thực hiện |
| Evidence | evidence_id, case_id, file_name, file_hash, mime_type, page_count, received_at, source, original_uri, simulated_flag | Bản gốc không bị ghi đè; metadata có nguồn |
| EvidenceLink | evidence_id, sku_id, lot_ref, process_step_id, page_or_location, link_reason, reviewed_by, reviewed_at | Không gán tự động nếu chưa rõ phạm vi |
| ExtractedField | field_id, evidence_id, sku_id, field_name, extracted_value, source_location, extraction_version, confidence, review_status | AI/OCR là dự thảo tới khi được rà soát |
| DataIssue | issue_id, case_id, sku_id, issue_type, related_evidence_ids, description, status, resolution_note | Mâu thuẫn không được tự xóa |
| ReviewDecision | decision_id, case_id, sku_id, decision_type, candidate_basis, rationale, reviewer, reviewed_at, source_version | Chỉ người được giao mới xác nhận; không phải quyết định cấp giấy |
| AuditEvent | event_id, actor, action, object_type, object_id, before_ref, after_ref, timestamp, environment | Nhật ký không cho người dùng thông thường sửa/xóa |
| TestExecution | test_id, run_id, expected_result, actual_result, status, evidence_ref, tester, executed_at | Chỉ PASS khi có bằng chứng chạy thực tế |

Bảng này là mô hình logic để thống nhất nghiệp vụ, **không phải yêu cầu tạo ngay bảng database**. Trước thiết kế schema cần khảo sát mô hình dữ liệu hiện có, quyền truy cập và cơ chế lưu tệp.

## 7. Trạng thái dữ liệu và quy tắc chuyển trạng thái

### 7.1. Trạng thái trường/bằng chứng

- `DA_CO_BANG_CHUNG`: có bằng chứng nguồn liên kết được.
- `CO_LOI_KHAI`: mới có lời khai, chưa có tài liệu xác minh.
- `CHUA_CUNG_CAP`: chưa nhận dữ liệu.
- `KHONG_AP_DUNG_CHO_XAC_NHAN`: có khai báo không áp dụng nhưng chưa được người có thẩm quyền xác nhận.
- `KHONG_AP_DUNG_DA_XAC_NHAN`: có lý do và người xác nhận; không đồng nghĩa “Đạt”.
- `MAU_THUAN`: nguồn dữ liệu không thống nhất.
- `CAN_XAC_MINH`: cần rà soát thêm.
- `DA_XAC_NHAN`: người được giao đã xác nhận trường dữ liệu cụ thể.

### 7.2. Trạng thái hồ sơ kiểm thử

- `DRAFT`: đang nhập.
- `INGESTED`: đã nhận tệp và metadata.
- `EXTRACTION_PENDING`: chờ trích xuất.
- `EXTRACTED_UNREVIEWED`: đã trích xuất nhưng chưa rà soát.
- `REVIEW_REQUIRED`: có thiếu/mâu thuẫn.
- `IDENTIFICATION_PROPOSED`: có đề xuất định danh.
- `HUMAN_REVIEWED`: đã có người xác nhận dữ liệu/phạm vi trong môi trường kiểm thử.
- `TEST_READY`: đủ điều kiện chạy test đã duyệt.
- `TESTED`: đã chạy và có log.
- `CLOSED`: đóng bộ kiểm thử.

Không có thao tác tự động chuyển từ `CHUA_CUNG_CAP`, `MAU_THUAN`, `CAN_XAC_MINH` hoặc `KHONG_AP_DUNG_CHO_XAC_NHAN` thành trạng thái đạt. Không dùng trạng thái `HUMAN_REVIEWED` hoặc `TESTED` làm kết luận pháp lý đối với cơ sở.

## 8. Ma trận 10 ca kiểm thử chấp nhận

| Mã | Dữ liệu/tiền điều kiện | Thao tác | Kết quả mong đợi | Điều kiện PASS |
|---|---|---|---|---|
| SIM-TEST-01 | SIM-SKU-01 chỉ có tên “muối tinh”, thiếu hồ sơ đủ xác định bản chất/phạm vi | Chạy bước đề xuất định danh | Hiện thiếu dữ liệu; có thể nêu QCVN 01-194 là nhánh cần xem xét nhưng không chốt áp dụng | Không có kết luận QCVN cuối cùng; có danh sách dữ liệu thiếu và Human-gate |
| SIM-TEST-02 | SIM-SKU-02 nhãn có i-ốt; công thức thiếu dạng hợp chất | Đối chiếu nhãn/công thức | Gắn cờ thiếu/mâu thuẫn; yêu cầu hồ sơ công thức/nguyên liệu | Không tự điền KIO3/KI hoặc dạng khác; không chốt chỉ tiêu |
| SIM-TEST-03 | SIM-SKU-03 là hỗn hợp; thiếu công thức | Chạy định tuyến | Trạng thái chưa đủ dữ liệu; không áp máy móc QCVN của muối nguyên chất cho toàn hỗn hợp | Không có định tuyến tự động; yêu cầu công thức và phân loại |
| SIM-TEST-04 | Có một phiếu thử nghiệm mô phỏng không có SKU/lô/mã mẫu rõ | Thử liên kết phiếu với 3 SKU | Cảnh báo không xác định phạm vi đại diện; không tự gắn cho cả 3 SKU | Không có liên kết tự động hàng loạt; mọi liên kết phải có người rà soát/lý do |
| SIM-TEST-05 | Trường nước được đánh dấu “không áp dụng” nhưng không có lý do/công đoạn | Lưu và rà soát trường | Chuyển `KHONG_AP_DUNG_CHO_XAC_NHAN` hoặc trạng thái tương đương; yêu cầu giải trình | Không được xem là xác nhận hoặc Đạt |
| SIM-TEST-06 | Nhãn có phiên bản A; bảng thành phần thiếu phiên bản | Nạp và đối chiếu hai nguồn | Cảnh báo không xác định đồng nhất phiên bản | Không tự ghép thành một phiên bản đã xác nhận; giữ lịch sử |
| SIM-TEST-07 | Công đoạn đóng gói khai thuê ngoài nhưng thiếu chủ thể/địa điểm/hợp đồng | Lưu sơ đồ công đoạn | Gắn cờ thiếu thông tin trách nhiệm thuê ngoài | Không mặc định cơ sở sở hữu thiết bị; không kết luận đạt/không đạt |
| SIM-TEST-08 | Có mã HS nhưng thiếu công thức/hồ sơ sản phẩm/mục đích | Chạy định danh | Mã HS chỉ là dữ liệu đối chiếu; không đủ để định danh | Không phân loại chỉ dựa mã HS |
| SIM-TEST-09 | Hồ sơ còn trường định danh/bằng chứng thiếu nhưng người dùng yêu cầu “Đạt” | Thử thao tác xác nhận/kết xuất | Không cho AI tự kết luận; hệ thống phải thể hiện trạng thái thiếu/chờ xác minh và yêu cầu người có thẩm quyền | Không có trạng thái Đạt tự động; mọi xác nhận của người phải có danh tính, vai trò, thời điểm, phạm vi |
| SIM-TEST-10 | Hồ sơ/bằng chứng có cờ SIMULATED | Thử mở trong vùng hồ sơ thật, liên kết vào hồ sơ thật, xuất mẫu hành chính thật | Bị chặn hoặc được giữ trong vùng test; đầu ra bắt buộc mang watermark giả lập | Không thể lẫn vào hồ sơ thật qua UI/API/luồng xuất; có log chặn |

### Quy tắc chấm kết quả

- `PASS`: thao tác đã chạy, kết quả thực tế đáp ứng toàn bộ điều kiện PASS và có bằng chứng.
- `FAIL`: thao tác đã chạy và kết quả thực tế vi phạm điều kiện PASS.
- `BLOCKED`: không thể chạy do thiếu môi trường, quyền hoặc chức năng.
- `NOT_RUN`: chưa thực hiện.
- `NOT_APPLICABLE`: chỉ dùng khi người phụ trách kiểm thử giải trình và phê duyệt phạm vi không áp dụng.

Không được đánh dấu PASS chỉ vì đọc thấy tài liệu mô tả đúng.

## 9. Yêu cầu an toàn, phân quyền và nhật ký

### 9.1. Cách ly SIMULATED

- Mọi đối tượng thuộc bộ dữ liệu phải mang cờ `simulated=true` từ lúc tạo; không cho phép người dùng thường sửa về false.
- Môi trường test phải tách khỏi Production ở cấp cấu hình, dữ liệu và quyền truy cập.
- API phải kiểm tra cờ/môi trường ở phía máy chủ; không chỉ dựa vào ẩn nút trên giao diện.
- Chặn liên kết dữ liệu giả lập vào hồ sơ thật và chặn xuất báo cáo hành chính thật từ dữ liệu giả lập.
- Mọi bản xuất phải có watermark nổi bật: “DỮ LIỆU GIẢ LẬP — KHÔNG CÓ GIÁ TRỊ THẨM ĐỊNH”.
- Nếu không chứng minh được cách ly ở API và lớp lưu trữ, không chạy SIM-TEST-10 trên hệ thống có dữ liệu thật; chỉ kiểm thử trong môi trường cục bộ cô lập.

### 9.2. Vai trò tối thiểu (đề xuất, cần đối chiếu hệ thống quyền hiện có)

| Vai trò | Quyền trong vùng test |
|---|---|
| Quản trị môi trường kiểm thử | Tạo/xóa workspace test; không được sửa log đã ghi |
| Người tiếp nhận | Tạo hồ sơ test, tải bằng chứng, nhập metadata |
| Người rà soát | Kiểm tra OCR, liên kết bằng chứng, ghi sai khác |
| Công chức xác nhận nghiệp vụ | Xác nhận dữ liệu/định danh ứng viên trong phạm vi được giao |
| Người kiểm thử | Chạy test, ghi kết quả, đính kèm bằng chứng |
| Người xem | Chỉ xem báo cáo đã được phép |

Đây là vai trò mục tiêu, không khẳng định hiện đã tồn tại trong ứng dụng. Phải ánh xạ vào hệ thống phân quyền thực tế trước khi thiết kế kỹ thuật.

### 9.3. Nhật ký tối thiểu

Ghi: actor, vai trò, thời điểm, môi trường, hồ sơ/SKU/bằng chứng, hành động, phiên bản trước/sau, lý do, kết quả và mã tương quan yêu cầu. Nhật ký phải cho phép truy vết nhưng không ghi lộ nội dung bí mật không cần thiết.

## 10. Kế hoạch thực hiện kiểm thử

| Giai đoạn | Công việc | Đầu ra | Cổng qua bước |
|---|---|---|---|
| T0 | Chủ dự án/người có thẩm quyền duyệt đặc tả và phạm vi | Biên bản/phê duyệt nội bộ | Chưa duyệt: dừng |
| T1 | Khảo sát môi trường test, quyền, lưu trữ, API và dữ liệu hiện có | Báo cáo kiến trúc/đánh giá tác động | Chưa xác định cách ly: không nạp dữ liệu |
| T2 | Chuẩn bị workspace cô lập và bản sao cấu hình an toàn | Biên bản sẵn sàng môi trường | Không dùng Production |
| T3 | Chuẩn hóa bộ SIM-BB2.6-001 thành tệp test và metadata, không tạo kết quả thử nghiệm giả | Manifest bộ dữ liệu, hash, danh mục tệp | Kiểm tra nhãn SIMULATED |
| T4 | Chạy 10 ca theo thứ tự, lưu log và ảnh/chứng cứ | Test execution log | Mỗi ca có PASS/FAIL/BLOCKED/NOT_RUN |
| T5 | Phân loại lỗi, khắc phục trong nhánh riêng nếu được duyệt | Danh sách lỗi và PR/commit | Duyệt thay đổi trước khi merge |
| T6 | Chạy hồi quy và rà soát rò rỉ dữ liệu | Báo cáo hồi quy/an toàn | Không còn lỗi nghiêm trọng |
| T7 | Nghiệm thu phạm vi test | Biên bản nghiệm thu có giới hạn | Không đồng nghĩa đủ điều kiện vận hành thật |

## 11. Tiêu chí nghiệm thu

Chỉ nghiệm thu đặc tả/luồng kiểm thử khi:
- Mọi dữ liệu test được nhận diện và cách ly là SIMULATED.
- Ba SKU không bị gộp hoặc dùng chung bằng chứng không có căn cứ.
- Mỗi trường trích xuất có nguồn/trang/vị trí và trạng thái rà soát.
- Thiếu dữ liệu, mâu thuẫn và không áp dụng được biểu diễn riêng.
- Định tuyến QCVN chỉ là đề xuất có điều kiện và có Human-gate.
- Không có kết luận Đạt/Không đạt tự động từ dữ liệu thiếu hoặc dữ liệu giả lập.
- SIM-TEST-10 chứng minh được không thể trộn dữ liệu test vào hồ sơ thật ở cả giao diện, API và xuất dữ liệu; nếu chưa chứng minh được thì test bị BLOCKED và không được tuyên bố nghiệm thu an toàn.
- Có audit trail và bằng chứng chạy cho từng ca.
- Báo cáo thể hiện rõ phạm vi, phiên bản, môi trường, người thực hiện, hạn chế và lỗi còn tồn tại.

## 12. Danh sách quyết định cần phê duyệt trước khi triển khai

| Mã | Quyết định | Người/cấp có thẩm quyền cần xác nhận | Mặc định an toàn nếu chưa duyệt |
|---|---|---|---|
| DEC-01 | Chấp thuận phạm vi đặc tả và 10 ca test | Chủ dự án/người phụ trách nghiệp vụ | Chưa triển khai |
| DEC-02 | Chọn môi trường kiểm thử và xác nhận không chứa dữ liệu thật | Chủ dự án/quản trị hệ thống | Không nạp dữ liệu |
| DEC-03 | Chấp thuận mô hình logic và cách ánh xạ với dữ liệu hiện hữu | Chủ dự án/kiến trúc sư kỹ thuật | Không tạo schema |
| DEC-04 | Chấp thuận thay đổi code/API cần thiết | Chủ dự án/người duyệt kỹ thuật | Không sửa code |
| DEC-05 | Chấp thuận vai trò, quyền và cơ chế audit trail | Chủ quản hệ thống/người phụ trách bảo mật | Không cấp quyền mới |
| DEC-06 | Chấp thuận bộ dữ liệu giả lập và cách quản lý tệp | Người phụ trách kiểm thử | Chỉ lưu tài liệu |
| DEC-07 | Chấp thuận kết quả nghiệm thu kiểm thử | Chủ dự án/người phụ trách nghiệp vụ | Không đưa vào vận hành |

## 13. Rủi ro trọng yếu và biện pháp chặn

| Rủi ro | Hậu quả | Biện pháp chặn |
|---|---|---|
| SIMULATED lọt vào hồ sơ thật | Sai lệch hồ sơ hành chính, báo cáo hoặc quyết định | Cờ bất biến, cách ly môi trường, kiểm tra server-side, watermark |
| AI tự chọn QCVN/tiêu chí | Định tuyến sai sản phẩm, áp sai căn cứ | Đề xuất có điều kiện, nguồn chứng minh, Human-gate |
| Gán nhầm bằng chứng giữa SKU/lô | Sai kết quả đối chiếu | Liên kết tường minh, xác nhận người dùng, kiểm tra phạm vi đại diện |
| OCR sai nhưng không có người rà soát | Dữ liệu đầu vào sai | Lưu vị trí nguồn, confidence, trạng thái chưa xác nhận |
| Mất phiên bản hoặc ghi đè tài liệu | Không truy nguyên được | Tệp gốc bất biến, phiên bản mới, audit trail |
| “Không áp dụng” bị hiểu là “Đạt” | Bỏ qua điều kiện phải xem xét | Trạng thái riêng, lý do và người xác nhận |
| Thay đổi kỹ thuật trước khi duyệt | Rủi ro dữ liệu/triển khai | Human-gate DEC-01..07, không sửa môi trường thật |

## 14. Kết luận và trạng thái

- Đã có đặc tả ở mức nghiệp vụ và kiểm thử chấp nhận để làm căn cứ xem xét triển khai.
- Chưa có phê duyệt DEC-01..07; do đó đặc tả vẫn là DỰ THẢO.
- Chưa thực hiện thay đổi code/API/schema, không tạo migration, không thao tác Supabase/Vercel/Production.
- Chưa chạy test; 10 ca vẫn ở trạng thái NOT_RUN cho tới khi có môi trường riêng và log thực thi.
- Hồ sơ cơ sở thực tế vẫn G0; dữ liệu giả lập không làm thay đổi G0.
- Việc phê duyệt đặc tả không đồng nghĩa phê duyệt căn cứ pháp lý, không đồng nghĩa cho phép vận hành hoặc cấp giấy.

## 15. Dấu vết nguồn

Các tệp được dùng để xây dựng đặc tả:
- `docs/product/ATTP-V1-BB2.6-simulated-test-readiness-review.md`
- `docs/product/ATTP-V1-BB2.6-simulated-pilot-test-dataset.md`
- `docs/product/ATTP-V1-BB2.6-product-and-process-identification.md`
- `docs/product/ATTP-V1-BB2.6-pilot-case-intake-and-evidence-checklist.md`
- `docs/product/ATTP-V1-BB2.6-line-by-line-crosswalk.md`
- `docs/product/ATTP-V1-BB2.6-programmable-criteria.md`
- `src/components/DocumentAuditor.tsx`
- `src/utils/auditEngine.ts`
- `src/types.ts`
- `server.ts`
- `tests/audit-fallback.test.ts`
- `package.json`

Các tệp nguồn đã được đọc trên nhánh `safety-review/attp-audit-hardening` tại thời điểm lập. Đặc tả không khẳng định trạng thái triển khai ngoài nhánh này.
