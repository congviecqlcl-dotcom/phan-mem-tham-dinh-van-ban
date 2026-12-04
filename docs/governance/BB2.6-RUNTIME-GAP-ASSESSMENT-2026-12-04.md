# DOCUGUARD AI — RÀ SOÁT KHOẢNG CÁCH BB2.6 GIỮA ĐẶC TẢ VÀ MÃ NGUỒN

- Ngày rà soát: 04/12/2026
- Phạm vi: khảo sát tĩnh các tài liệu BB2.6 trên `safety-review/attp-audit-hardening`; đối chiếu các tệp runtime tương ứng trên `feature/docuguard-v2-hardening`, `safety-review/attp-audit-hardening` và một số tệp trên `main`.
- Mục đích: xác định phần nào đã được mô tả, phần nào có dấu vết trong mã nguồn được kiểm tra, phần nào chưa có bằng chứng thực thi.
- Giới hạn: đây là rà soát tĩnh theo đường dẫn/tệp nêu dưới đây; không chạy ứng dụng, không chạy test, không truy vấn Supabase, không kiểm tra Vercel deployment và không khẳng định toàn bộ repository không có thành phần khác ngoài phạm vi đã kiểm tra.

## 1. Kết luận điều hành

**Chưa có bằng chứng trong các tệp runtime đã kiểm tra rằng 89 tiêu chí BB2.6 được tích hợp thành bộ máy thẩm định hồ sơ có thể thực thi.** Đặc tả BB2.6 nằm trên nhánh rà soát; ba tệp runtime trọng yếu trên nhánh V2 được kiểm tra (`auditEngine.ts`, `DocumentAuditor.tsx`, `server.ts`) không chứa mã tiêu chí BB26, SIM-TEST hoặc logic liên kết hồ sơ BB2.6. Các tệp cùng tên BB2.6 cũng không được tìm thấy trên `feature/docuguard-v2-hardening` và `main` tại các đường dẫn đã kiểm tra.

Mã nguồn hiện được kiểm tra thể hiện một **bộ rà soát văn bản tổng quát**: quy tắc heuristic theo từ khóa/regex, lời nhắc Gemini rà soát một văn bản, và fallback cục bộ. Điều này có giá trị như một lớp hỗ trợ rà soát tài liệu, nhưng chưa tương đương quy trình thẩm định BB2.6 theo 6 nhóm tiêu chí, nhiều SKU, công đoạn, lô, bằng chứng, căn cứ theo phiên bản và logic định lượng/khoa học.

Kết luận này không có nghĩa toàn bộ dự án không có bất kỳ mã BB2.6 nào; nó có nghĩa **chưa tìm thấy bằng chứng trong phạm vi tệp/nhánh đã khảo sát**. Cần tiếp tục kiểm tra cây mã nguồn và các service/module khác trước khi đưa ra kết luận toàn repository.

## 2. Đặc tả BB2.6 đã có

Nguồn chính trên nhánh `safety-review/attp-audit-hardening`:

| Tài liệu | Blob SHA | Nội dung/trạng thái |
|---|---|---|
| `docs/product/ATTP-V1-BB2.6-programmable-criteria.md` | `01246c7f379b61daca68997c2159f38249261979` | 89 tiêu chí nguyên tử, 6 nhóm; 18 bước SOP; 60 tình huống BB26-T01..T60; dự thảo nghiệp vụ, chưa phê duyệt cấu hình chạy thật |
| `docs/product/ATTP-V1-BB2.6-line-by-line-crosswalk.md` | `8701c0ee19a408d7b0b201b9040a7f528e96dd4c` | Đối chiếu từng dòng mẫu/hướng dẫn; có phân biệt yêu cầu gốc với phân rã/bằng chứng hỗ trợ |
| `docs/product/ATTP-V1-BB2.6-integration-test-specification.md` | `82d0c80e54731ccd786c20568a6294f29bfaded5` | Đặc tả tích hợp và 10 ca SIM-TEST; trạng thái NOT_RUN |
| `docs/product/ATTP-V1-BB2.6-simulated-pilot-test-dataset.md` | `2902595c77e1caae60557353f40c0fb883528078` | Dataset giả lập 1 cơ sở, 3 SKU, 14 nhóm bằng chứng; chưa chạy trên phần mềm |
| `docs/product/ATTP-V1-BB2.6-decision-register-and-approval-pack.md` | `9bb6a207d9241608474f16df016a94781dc1226c` | Sổ DEC-01..07; chưa có quyết định phê duyệt đầy đủ |
| `docs/product/ATTP-V1-BB2.6-readonly-data-mapping-report.md` | `2db39b595b4b5c33f8bf1aee1ca31ca7636351ae` | Báo cáo mapping và khảo sát chỉ đọc; có phần catalog DEV được ghi nhận ngày 04/12/2026, không phải phê duyệt schema |

Đếm trực tiếp mã tiêu chí trong tệp đặc tả: **89 mã duy nhất**, phân bổ:
- Nhóm 1: 18 tiêu chí.
- Nhóm 2: 13 tiêu chí.
- Nhóm 3: 13 tiêu chí.
- Nhóm 4: 17 tiêu chí.
- Nhóm 5: 15 tiêu chí.
- Nhóm 6: 13 tiêu chí.

Đặc tả nêu rõ các giới hạn: không tự kết luận Đạt/Không đạt; không tự đặt ngưỡng kim loại nặng, i-ốt, độ ẩm, nước hoặc phụ gia; không tự lấy mẫu/chỉ định chỉ tiêu; không biến nội dung mẫu BB2.6 năm 2024 thành thành phần hồ sơ TTHC hiện hành nếu chưa xác minh căn cứ.

**Phân biệt hai bộ kiểm thử:** 60 tình huống BB26-T01..T60 là tình huống nghiệp vụ chấp nhận được mô tả trong đặc tả; 10 SIM-TEST-01..10 là gói kiểm thử tích hợp giả lập. Không được cộng gộp hoặc tuyên bố 60/10 ca đã chạy.

## 3. Kết quả đối chiếu runtime

### 3.1. `src/utils/auditEngine.ts` — V2

- Blob SHA: `ad9d841926847927cb99c94a505986b82dbd0d82`.
- Hàm chính: `runClientAuditEngine(content, docType, fileName)`.
- Có 12 điểm `issues.push(...)` trong phiên bản V2 được đọc.
- Quy tắc chủ yếu nhận diện loại văn bản và các mẫu từ khóa/regex về thể thức văn bản, viện dẫn pháp luật, nhãn/quảng cáo và một số dấu hiệu ATTP tổng quát.
- Không thấy mã BB26-xx, định danh 6 nhóm BB2.6, SKU, công đoạn, lô hoặc SIM-TEST.
- Mọi kết quả cục bộ được đặt `status = 'CAN_XAC_MINH'`; không tính điểm tuân thủ hợp lệ và giữ nguyên văn bản đầu vào.
- Bộ lọc bằng chứng cục bộ kiểm tra trích dẫn `currentContent` có xuất hiện trong văn bản nguồn sau chuẩn hóa khoảng trắng hay không. Đây là kiểm tra khớp trích dẫn, **không chứng minh** trích dẫn đó hỗ trợ kết luận pháp lý/chuyên môn, cũng không thay thế định vị tệp/trang/vùng ảnh.

### 3.2. `server.ts` — V2

- Blob SHA: `145041685455bab4b11232b903c6fc4ebc783e0b`.
- Hàm `performSingleAudit` nhận nội dung một tài liệu, loại tài liệu, tên tệp và dữ liệu tệp tùy chọn.
- Prompt Gemini yêu cầu rà soát sơ bộ văn bản theo nhóm pháp lý liên quan; nhắc mô hình không tuyên bố đã xác minh hiệu lực nếu không có nguồn gốc.
- Schema kết quả hiện dùng các nhóm `the_thuc`, `can_cu_phap_ly`, `chuyen_mon_attp`, `nhan_quang_cao`, `dia_gioi_hanh_chinh`; không có criterion code BB26, rule version, SKU, process step, lot hoặc trạng thái bằng chứng theo từng tiêu chí.
- Có lọc trích dẫn bằng chứng và fallback cục bộ. Kết quả Gemini cũng bị giữ ở trạng thái cần xác minh; điểm tổng hợp bị ghi đè bằng 0.
- Endpoint `/api/audit-document` và batch audit có middleware vai trò ở mã nguồn đã kiểm tra. Tuy nhiên, sự tồn tại của middleware không chứng minh kiểm thử JWT/RLS hoặc năng lực thẩm định BB2.6.

### 3.3. `src/components/DocumentAuditor.tsx` — V2

- Blob SHA: `5912d0af772eca6aaee773a68af24ec25340df57`.
- Luồng được đọc gọi `/api/audit-document` cho một tài liệu; nếu API không trả kết quả thì gọi `runClientAuditEngine` ở trình duyệt.
- Có chức năng batch trên danh sách tài liệu, nhưng đây là chạy rà soát từng tài liệu; không thấy trong đoạn luồng đã kiểm tra cơ chế hợp nhất một hồ sơ theo quan hệ tài liệu–SKU–lô–công đoạn–tiêu chí–bằng chứng.
- Không thấy tích hợp mã BB26 hoặc nhãn SIMULATED trong luồng này.

### 3.4. `src/types.ts` — V2

- Blob SHA: `a2dbc2b531a398e39b23a3b5a0ef1acc787377ba`.
- `AuditIssue` có id, category, severity, title, currentContent, expectedContent, legalBasis, explanation và location.
- Chưa thấy trường bắt buộc cho criterion ID/version, legal source ID/version/effective date, file ID/hash, page/region/OCR span, evidence ID, method/calculation, assumption/limitation, SKU/process/lot, human reviewer hoặc adjudication.
- Vì vậy, cấu trúc kiểu dữ liệu hiện được kiểm tra chưa thể hiện đủ provenance để tái lập một phát hiện BB2.6.

### 3.5. Kiểm tra chéo nhánh

- Các đường dẫn runtime nêu trên được đọc trên `feature/docuguard-v2-hardening`.
- Các tệp `docs/product/ATTP-V1-BB2.6-*.md` được kiểm tra không tồn tại ở các đường dẫn tương ứng trên `feature/docuguard-v2-hardening` và `main`; chúng tồn tại trên nhánh `safety-review/attp-audit-hardening`.
- Trên `safety-review/attp-audit-hardening`, các tệp runtime được đọc cũng không có dấu hiệu mã BB26/SIM-TEST trong phần tìm kiếm từ khóa và cấu trúc đã kiểm tra.
- Đây là phát hiện lệch nhánh/tài liệu so với runtime cần được giải quyết trong quy trình tích hợp; không tự ý merge hoặc chép code.

## 4. Khoảng trống năng lực theo yêu cầu BB2.6

| Năng lực cần có | Bằng chứng trong đặc tả | Bằng chứng runtime đã thấy | Đánh giá hiện tại |
|---|---|---|---|
| Phân loại BB2.6/BB2.7/BB2.8 theo hoạt động thực tế | Có | Chưa thấy router BB2.6 trong tệp runtime kiểm tra | Chưa chứng minh |
| Tách cơ sở/địa điểm/SKU/công đoạn/lô | Có mô hình và phiếu định danh | Chưa thấy trong luồng DocumentAuditor/types | Chưa chứng minh |
| Ánh xạ 89 tiêu chí và phiên bản | Có danh sách mã | Không thấy mã BB26 trong auditEngine/server/types V2 | Chưa tích hợp trong các tệp đã kiểm tra |
| Bằng chứng gắn tệp gốc, hash, trang/vùng, OCR | Có yêu cầu provenance | Kiểu AuditIssue không có cấu trúc này; mapping report ghi nhận nguồn tệp còn thiếu FK/provenance | Chưa đủ |
| Áp dụng căn cứ đúng sản phẩm/ngày/phiên bản | Có yêu cầu khóa căn cứ | Prompt yêu cầu công chức tự kiểm chứng; không thấy legal registry/version resolver trong các tệp kiểm tra | Chưa chứng minh |
| Kiểm tra số liệu/cân đối đầu vào–đầu ra | Có trong các tiêu chí/truy xuất | Không thấy engine tính toán SKU/lô/định mức trong các tệp kiểm tra | Chưa chứng minh |
| Đối chiếu khoa học chuyên ngành | Có định hướng và điều kiện | Chưa thấy knowledge source/method/assumption/uncertainty model trong các tệp kiểm tra | Chưa chứng minh |
| Xử lý thiếu/mâu thuẫn/không áp dụng | Có taxonomy và ca thử | Có trạng thái CAN_XAC_MINH chung; chưa thấy state machine theo từng tiêu chí | Một phần ở mức cảnh báo chung |
| Chặn SIMULATED đi vào REAL | Có yêu cầu và SIM-TEST-10 | Chưa thấy marker/isolation enforcement trong các tệp runtime kiểm tra | Chưa chứng minh |
| Human review và audit trail có actor | Có yêu cầu | Chưa thấy đầy đủ trong luồng DocumentAuditor/types; mapping report nêu audit actor chưa được chứng minh | Chưa đủ |
| Báo cáo có thể tái lập | Có yêu cầu chuỗi bằng chứng–căn cứ–phương pháp–nhận định | Báo cáo issue hiện có trường mô tả nhưng thiếu định danh nguồn và phiên bản cấu trúc | Chưa đủ |

## 5. Dữ liệu và tích hợp — các điểm chặn đã ghi nhận

Báo cáo mapping `ATTP-V1-BB2.6-readonly-data-mapping-report.md` ghi nhận các vấn đề cần tiếp tục xử lý bằng quyết định riêng:
- `evidence_items` có `case_version_id`, nhưng `source_name` là text; chưa thay thế liên kết bắt buộc tới file gốc, hash, trang/đoạn trích hoặc OCR run.
- `assessment_questions` chưa có FK khóa tới criterion code/version; `finding_support_links.rule_version_id` tùy chọn không đảm bảo mọi câu hỏi/đánh giá dùng đúng phiên bản tiêu chí.
- `audit_events` trong catalog được báo cáo chưa có actor field chuyên biệt.
- Mô hình `attp_dossiers` và `cases/case_versions/assessment_runs` chưa được chứng minh hợp nhất thành một luồng hồ sơ thống nhất.
- RLS helper/assignment và quyền truy cập hồ sơ có các điểm cần kiểm tra bằng JWT thật; khảo sát policy expression không phải nghiệm thu phân quyền.

Không tạo bảng hoặc migration mới trong bước này. Cần chủ nghiệp vụ và người quản trị kỹ thuật quyết định nguồn sự thật, assignment, provenance và audit trước khi thiết kế thay đổi.

## 6. Trạng thái kiểm thử và phê duyệt

Theo các tài liệu được đọc:
- 10 ca SIM-TEST-01..10: **NOT_RUN**; không có log/ảnh/response chứng minh thực thi.
- Bộ 60 tình huống BB26-T01..T60: mới là tình huống chấp nhận trong đặc tả; chưa có kết quả chạy.
- DEC-01: CHỜ XEM XÉT.
- DEC-02: chưa có bằng chứng môi trường kiểm thử cô lập.
- DEC-03: mapping logic/repository đã có; mapping vật lý được duyệt chưa có.
- DEC-04: chưa được phép triển khai thay đổi code/API.
- DEC-05: chưa đủ bằng chứng quyền/audit trail thực tế.
- DEC-06: chờ phê duyệt dataset/manifest.
- DEC-07: chưa đủ điều kiện nghiệm thu vì test chưa chạy.

**Không chạy test tích hợp, không nạp dataset, không kết nối Supabase hoặc thay đổi code/API/schema** trong phiên rà soát này. Yêu cầu tiếp tục rà soát không thay thế quyết định DEC-01..07.

## 7. Kiến nghị thứ tự công việc tiếp theo

1. **Hoàn tất kiểm kê cây mã nguồn trên đúng nhánh mục tiêu:** xác định mọi service, prompt, route, database adapter, component và test có liên quan ATTP; không chỉ dựa vào 5 tệp đã kiểm tra.
2. **Lập ma trận 89 tiêu chí → nguồn pháp lý → điều kiện áp dụng → dữ liệu → bằng chứng → phương pháp → rule/method → test → người xác nhận.** Với từng tiêu chí, ghi rõ loại: hồ sơ có thể kiểm tra; chỉ có thể đánh giá tại hiện trường; điều kiện; không áp dụng có xác nhận; hoặc cần chuyên gia.
3. **Xác định lát cắt BB2.6 đầu tiên có thể kiểm chứng:** định danh cơ sở/SKU/công đoạn → tài liệu và trích xuất có vị trí → một số phép đối chiếu có dữ liệu đủ → phát hiện có bằng chứng → công chức xác nhận. Không triển khai hết 89 tiêu chí cùng lúc.
4. **Tạo gold set nhỏ có đáp án chuyên gia:** bao gồm ca đúng, thiếu, mâu thuẫn, không áp dụng, sai định danh, sai đơn vị/số liệu, sai phiên bản pháp luật và ca không đủ căn cứ phải từ chối kết luận.
5. **Thiết kế rubric so sánh AI–công chức:** recall lỗi nghiêm trọng, precision, false positive/negative, đúng nguồn/trang, đúng căn cứ theo ngày, tái lập phép tính, xử lý không chắc chắn và thời gian công chức phải sửa.
6. Chỉ sau khi các cổng DEC liên quan được phê duyệt mới trình diff kỹ thuật và kế hoạch test tích hợp trong môi trường cô lập.

## 8. Nguồn đã khảo sát

Nhánh `safety-review/attp-audit-hardening`:
- `docs/product/ATTP-V1-BB2.6-programmable-criteria.md` — `01246c7f379b61daca68997c2159f38249261979`.
- `docs/product/ATTP-V1-BB2.6-line-by-line-crosswalk.md` — `8701c0ee19a408d7b0b201b9040a7f528e96dd4c`.
- `docs/product/ATTP-V1-BB2.6-integration-test-specification.md` — `82d0c80e54731ccd786c20568a6294f29bfaded5`.
- `docs/product/ATTP-V1-BB2.6-simulated-pilot-test-dataset.md` — `2902595c77e1caae60557353f40c0fb883528078`.
- `docs/product/ATTP-V1-BB2.6-decision-register-and-approval-pack.md` — `9bb6a207d9241608474f16df016a94781dc1226c`.
- `docs/product/ATTP-V1-BB2.6-readonly-data-mapping-report.md` — `2db39b595b4b5c33f8bf1aee1ca31ca7636351ae`.
- `src/utils/auditEngine.ts` — `28c95b359a756f84e4e64573c1fac9d6d22b3931`.
- `server.ts` — `0458451559ad750b67e3254b08e893d6553bdaa8`.

Nhánh `feature/docuguard-v2-hardening`:
- `src/utils/auditEngine.ts` — `ad9d841926847927cb99c94a505986b82dbd0d82`.
- `src/components/DocumentAuditor.tsx` — `5912d0af772eca6aaee773a68af24ec25340df57`.
- `server.ts` — `145041685455bab4b11232b903c6fc4ebc783e0b`.
- `src/types.ts` — `a2dbc2b531a398e39b23a3b5a0ef1acc787377ba`.

## 9. Kết luận trạng thái

- Đặc tả BB2.6: **ĐÃ CÓ TÀI LIỆU / DỰ THẢO**, chưa được xác nhận phê duyệt cấu hình.
- Mã runtime BB2.6: **CHƯA TÌM THẤY BẰNG CHỨNG trong các tệp runtime đã kiểm tra**.
- Tích hợp 89 tiêu chí: **CHƯA CHỨNG MINH**.
- 10 SIM-TEST: **NOT_RUN**.
- Nghiệm thu năng lực thẩm định BB2.6: **CHƯA ĐỦ ĐIỀU KIỆN**.
- Thay đổi kỹ thuật: **KHÔNG THỰC HIỆN**.

Đây là kết quả khảo sát tĩnh, không phải kết quả kiểm thử phần mềm hoặc phê duyệt nghiệp vụ.


## 10. BỔ SUNG SAU KHI KIỂM KÊ TOÀN BỘ CÂY MÃ NGUỒN V2 — ĐÍNH CHÍNH PHẠM VI KẾT LUẬN

**Đính chính quan trọng:** Sau rà soát ban đầu, đã kiểm kê toàn bộ cây mã nguồn của commit V2 `c762693f30e7fccb3486a3741829aad0814c5373` (55 tệp, cây không bị đánh dấu truncated). Phát hiện có `src/components/AttpDossierReview.tsx` — phân hệ tiếp nhận và quản lý hồ sơ ATTP — mà lượt rà soát ban đầu chưa kiểm tra. Vì vậy, nhận định trước đây rằng phạm vi runtime chỉ có DocumentAuditor là chưa đầy đủ. Kết luận đúng phải phân biệt **đã có phân hệ hồ sơ** với **chưa có bằng chứng phân hệ hồ sơ được nối vào engine thẩm định BB2.6**.

### 10.1. Những phần runtime thực sự đã có

| Phân hệ | Bằng chứng trong mã nguồn V2 | Ý nghĩa và giới hạn |
|---|---|---|
| Giao diện hồ sơ | `src/App.tsx` đặt tab mặc định là `dossier` và render `AttpDossierReview` | Đây là màn hình đầu tiên sau đăng nhập; không phải chỉ có màn hình rà soát văn bản độc lập |
| Tạo hồ sơ | `AttpDossierReview.tsx` tạo `attp_dossiers` và 7 đầu mục checklist mặc định | Có tạo hồ sơ và danh mục theo dõi nội bộ; toàn bộ đầu mục mặc định có `required: false` |
| Lưu tài liệu | Tải tệp lên bucket `attp-dossiers-private`, tạo bản ghi `attp_dossier_documents` | Có lưu tệp riêng tư và metadata; không thấy checksum/hash, chống trùng nội dung hoặc phiên bản tài liệu trong component |
| Trích xuất | Gọi `/api/parse-document` cho PDF có text layer và DOCX; văn bản thuần đọc tại trình duyệt | Có bước trích xuất, không đồng nghĩa thẩm định |
| OCR PDF scan | Khi server trả 422 cho PDF, gọi OCR trên trình duyệt; yêu cầu người dùng xác nhận trước khi dùng text | Có kiểm soát xác nhận OCR; component lưu chuỗi `extracted_text` và thông báo, không lưu đầy đủ cấu trúc từng trang/confidence/khung trích dẫn vào bản ghi tài liệu ở luồng đã đọc |
| Liên kết checklist | Tạo/xóa `attp_dossier_document_links` giữa tài liệu và đầu mục | Có liên kết thủ công; chưa chứng minh nội dung tài liệu đáp ứng đầu mục |
| Gỡ tài liệu | Đặt `is_removed=true`, xóa liên kết checklist; thông báo tệp gốc vẫn giữ trong kho | Là soft removal khỏi danh sách làm việc, không phải xóa bản gốc |

Component tự cảnh báo rằng checklist chỉ là danh mục theo dõi nội bộ, chưa tự xác định thành phần bắt buộc theo ngành hàng, công đoạn, loại hình, thủ tục và thẩm quyền; không dùng số liệu thiếu tài liệu để kết luận hồ sơ không hợp lệ hoặc yêu cầu doanh nghiệp bổ sung. Đây là kiểm soát đúng hướng, nhưng đồng thời xác nhận checklist hiện chưa phải bộ tiêu chí pháp lý tự động.

### 10.2. Khoảng cách trọng yếu: màn hình hồ sơ chưa gọi engine thẩm định

Đã đọc toàn bộ `src/components/AttpDossierReview.tsx` (361 dòng). Trong component này:
- Có gọi các bảng `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links` qua REST API trực tiếp từ trình duyệt.
- Có gọi `/api/parse-document` để trích xuất tài liệu.
- **Không thấy gọi** `/api/audit-document`, `/api/batch-audit-documents`, `runClientAuditEngine` hoặc bất kỳ hàm Gemini/rule engine nào.
- Không thấy tạo kết quả theo mã BB26-xx, 6 nhóm tiêu chí, SKU, công đoạn, lô, phép tính cân đối, căn cứ pháp lý phiên bản hoặc kết quả người thẩm định.

Do đó, luồng đang chứng minh được ở component là:

`Tạo hồ sơ → tải tệp → lưu kho riêng tư → trích xuất/OCR có xác nhận → tạo checklist theo dõi → gắn tài liệu thủ công`.

Luồng **chưa được chứng minh** là:

`Hồ sơ → định danh cơ sở/sản phẩm/hoạt động → xác định căn cứ áp dụng → sinh tiêu chí BB2.6 → phân tích bằng chứng → kiểm tra logic/số liệu/khoa học → phát hiện → công chức xác nhận`.

Đây là khoảng cách chính giữa tên gọi “phân hệ thẩm định hồ sơ” và năng lực thẩm định thực tế hiện được chứng minh từ mã nguồn.

### 10.3. Kiến trúc đích đã mô tả sâu hơn runtime

Đã kiểm kê và đọc các tài liệu kiến trúc V2:
- `00_DOCUGUARD_MASTER_SPEC.md`: nguyên tắc tách sản phẩm–hoạt động–cơ sở, năm lớp thẩm định, trạng thái từng tiêu chí, human gate.
- `01_BUSINESS_DOMAIN_MAP.md`: sản phẩm × hoạt động × cơ sở, chín nhóm mô tả mắt xích, cân đối dòng vật chất.
- `02_LEGAL_SCIENCE_KNOWLEDGE.md`: quản trị tri thức pháp lý/khoa học có nguồn, phiên bản và người duyệt.
- `03_TECHNICAL_ARCHITECTURE.md`: kiến trúc 10 lớp và mô hình logic CaseFile, Evidence, RuleVersion, CriterionResult, Finding, HumanReview, AuditLog.
- `05_PRODUCT_ACTIVITY_ASSESSMENT_MATRIX.md`: ma trận tổ hợp, sinh checklist, trạng thái áp dụng, kiểm tra năng lực và chống gian lận.
- `06_PRODUCT_DATA_DICTIONARY.md`, `07_ACTIVITY_DATA_DICTIONARY.md`: từ điển sản phẩm SP01–SP16 và hoạt động HD01–HD20.
- `08_LEGAL_APPLICABILITY_MATRIX.md`: quản lý hiệu lực, phạm vi điều khoản, thời điểm, chuyển tiếp và thẩm quyền.

Các tài liệu này tự xác định là kiến trúc/đặc tả đích hoặc draft; không được lấy sự tồn tại của chúng làm bằng chứng rằng các lớp tương ứng đã chạy trong runtime.

### 10.4. Kho pháp lý và trợ lý chat

- `src/data/legalKnowledge.ts` chứa danh sách văn bản/điều khoản tĩnh để hiển thị trong LegalExplorer; chưa phải bằng chứng có cơ chế truy xuất nguồn pháp luật trực tiếp theo thời điểm.
- `data/legal-registry/registry.json` tự ghi `registryStatus: DRAFT_NOT_LEGAL_AUTHORITY` và `registryUpdatedAt: null`; không được sử dụng như registry đã duyệt hoặc nguồn pháp lý thẩm quyền.
- `/api/chat` có gọi Gemini; fallback cục bộ trả lời thận trọng, yêu cầu cung cấp văn bản/nguồn chính thức. Không thấy trong route chat đã kiểm tra một pipeline RAG/tra cứu pháp luật chính thức có thể tự xác minh điều khoản.

### 10.5. Kiểm thử hiện có và chưa có

Cây mã nguồn V2 có test cho:
- middleware vai trò và tình huống fail-closed (`tests/auth.test.ts`);
- giới hạn tài nguyên OCR PDF trên trình duyệt (`tests/browser-pdf-ocr-limits.test.ts`);
- fallback rà soát văn bản, fallback chat.

Không thấy test BB2.6, 89 tiêu chí, luồng dossier-to-assessment, dữ liệu nhiều SKU/lô hoặc 10 SIM-TEST trong cây V2 đã kiểm kê. Sự tồn tại của test file không tự chứng minh test đã chạy thành công; chưa có CI run được kiểm tra trong phần rà soát này.

### 10.6. Cây nguồn và nhánh

- V2 `feature/docuguard-v2-hardening`: 55 tệp tại commit `c762693f30e7fccb3486a3741829aad0814c5373`.
- `safety-review/attp-audit-hardening`: 81 tệp tại commit `ade374a380083913c5072d4a7cb29885eaa6e2d8`; có các tài liệu BB1.1–BB2.8, BB2.6 và hồ sơ DEC/test/mapping.
- `feature/attp-dossier-review-v1`: 44 tệp tại commit `f15b50b714a66d4e3ab7db5895e2423eff8f5dbb`.
- `work/attp-ocr-integration-20261111`: 44 tệp tại commit `579957b8bfe7a53d9da913a09bce114732e4791f`.
- `main`: 24 tệp tại commit `695d3386b83cd7029ded4cadac193b56679ddb5f`.

Cây V2 đã kiểm tra không có thư mục migration/SQL schema trong repository snapshot này. Việc đó không chứng minh không tồn tại migration trong nhánh lưu trữ riêng hoặc Supabase; chỉ ghi nhận không có trong cây V2 được fetch.

### 10.7. Kết luận đã hiệu chỉnh

1. **Đã có:** giao diện và luồng quản lý hồ sơ; lưu tệp riêng tư; metadata; checklist theo dõi thủ công; trích xuất PDF text/DOCX/text; OCR PDF scan trên trình duyệt có xác nhận; phân hệ rà soát văn bản độc lập; chat Gemini; thư viện pháp lý tĩnh; bộ tài liệu kiến trúc đích.
2. **Chưa chứng minh:** tích hợp dossier với engine thẩm định; áp dụng 89 tiêu chí BB2.6; sinh checklist pháp lý đúng loại hình/hoạt động; truy xuất căn cứ chính thức theo phiên bản; phân tích liên kết SKU–công đoạn–lô; phép tính/cân đối vật chất; provenance đầy đủ đến trang/vùng nguồn; kết quả tiêu chí có human review; chạy 10 SIM-TEST.
3. **Chưa được phép suy ra:** hệ thống đã có năng lực thẩm định thực chất chỉ vì có màn hình “Thẩm định hồ sơ”, bảng attp_* hoặc tài liệu kiến trúc chi tiết.
4. **Không thay đổi kỹ thuật:** lượt kiểm kê chỉ đọc; không chạy test, không kết nối Supabase, không sửa code/schema/RLS/secrets/Vercel/Production.

Bản bổ sung này đính chính phạm vi báo cáo ban đầu và là phần không tách rời của báo cáo.
