# Rà soát khoảng trống mã nguồn theo yêu cầu kiểm thử hồ sơ nhà cung cấp

- Ngày rà soát: 09/12/2026
- Nhánh: `qa/supplier-dossier-test-suite-v1`
- Phạm vi: đọc mã nguồn hiện có; không thay đổi chức năng ứng dụng.
- Căn cứ rà soát: `src/components/DocumentAuditor.tsx`, `src/types.ts`, `src/utils/auditEngine.ts`, `src/utils/browserPdfOcr.ts`, `src/utils/compositeDocument.ts`, `server.ts`, `server/audit-fallback.ts`.
- Lưu ý nguồn kiểm thử: báo cáo người dùng cung cấp là đầu ra từ phiên ChatGPT độc lập. Chưa có bằng chứng đó là kết quả xuất trực tiếp từ DocuGuard AI. Vì vậy, đây là rà soát mức độ đáp ứng mã nguồn với yêu cầu nghiệp vụ của bộ test, không phải kết luận ứng dụng đã thất bại trong một lần chạy thực tế.

## 1. Kết luận điều hành

Ứng dụng hiện có nền tảng tiếp nhận nhiều tệp, trích xuất văn bản, OCR PDF scan theo trang, thẩm định từng văn bản và xuất báo cáo. Tuy nhiên, luồng batch hiện chủ yếu gọi thẩm định riêng cho từng tài liệu. Chưa thấy bộ máy nghiệp vụ chuyên biệt để gom nhiều tài liệu thành một hồ sơ nhà cung cấp, chuẩn hóa thực thể và đối chiếu chéo các giá trị giữa các nguồn.

Khoảng trống quan trọng nhất không phải là “AI viết báo cáo chưa hay”, mà là thiếu tầng dữ liệu hồ sơ đa tài liệu có nguồn gốc và quan hệ chứng cứ.

## 2. Đối chiếu yêu cầu và mã nguồn

| Mã | Năng lực cần có | Dấu vết mã nguồn đã kiểm tra | Đánh giá |
|---|---|---|---|
| GAP-01 | Tiếp nhận nhiều tệp | `DocumentAuditor.tsx`: `processUploadedFiles` nhận danh sách tệp, xử lý tuần tự và lưu từng `DocumentFileItem` | Đã có |
| GAP-02 | Theo dõi trạng thái từng tệp | `DocumentFileItem.status`, `errorMessage`, `charCount`; giao diện hiển thị trạng thái và số ký tự | Đã có nền tảng; cần kiểm thử trạng thái OCR/parse kỹ hơn |
| GAP-03 | Đọc DOCX | Mammoth `extractRawText` ở client và server | Đã có trích xuất văn bản; không bảo đảm giữ cấu trúc bảng, tọa độ hoặc số trang |
| GAP-04 | Đọc PDF có lớp văn bản | `/api/parse-document` dùng `pdf-parse`; có cố gắng gắn nhãn `[Trang n]` nếu thư viện trả trang | Đã có |
| GAP-05 | OCR PDF scan và ảnh | `browserPdfOcr.ts` dùng PDF.js và Tesseract tiếng Việt, xử lý theo trang, có confidence và giới hạn tài nguyên | Đã có nền tảng |
| GAP-06 | Phân loại tài liệu nhà cung cấp | Bộ nhận diện hiện chủ yếu nhận diện một số loại văn bản hành chính/ATTP; chưa có loại chuyên biệt như giới thiệu NCC, danh mục, báo giá, năng lực, liên hệ | Chưa thấy đáp ứng |
| GAP-07 | Chuẩn hóa dữ liệu nhà cung cấp và hàng hóa | `AuditResult` và `DocumentFileItem` không có schema chuyên biệt cho supplier, product, quote, stock, capacity, contact | Chưa thấy đáp ứng |
| GAP-08 | Đối chiếu chéo tài liệu | `runBatchAuditAll` gọi `/api/audit-document` riêng cho từng tệp; API batch cũng gọi `performSingleAudit` riêng trên từng phần tử | Chưa đáp ứng đối chiếu chéo hồ sơ |
| GAP-09 | Bảo toàn nguồn và phân biệt giá trị | Có giữ nội dung gốc trong `fixedDocument` của kết quả thẩm định; tuy nhiên `DocumentFileItem` chỉ có một trường `content`, thao tác chỉnh sửa nội dung cập nhật trực tiếp trường này | Chưa đủ mô hình để chứng minh bản gốc bất biến xuyên suốt |
| GAP-10 | Truy xuất phát hiện đến tài liệu/trang/trích đoạn | AI schema có `currentContent`; server lọc phát hiện nếu trích dẫn không xuất hiện trong nội dung; `AuditIssue` chưa có sourceFileId, page, quote span hoặc evidence IDs | Mới kiểm tra trích dẫn trong văn bản đơn; chưa đủ truy xuất nguồn-trang |
| GAP-11 | Báo cáo tổng hợp hồ sơ | Có `downloadConsolidatedBatchReport` tổng hợp kết quả nhiều tệp, nhưng đầu vào là kết quả audit từng tài liệu | Đã có báo cáo batch, chưa phải báo cáo đối chiếu đa tài liệu |
| GAP-12 | Nhật ký kiểm toán | Chưa thấy trong các kiểu dữ liệu và luồng đang rà soát một chuỗi sự kiện bất biến ghi lại nguồn, phiên bản trích xuất, chỉnh sửa và người xác nhận | Cần kiểm tra sâu thêm các mô-đun lưu trữ/audit ngoài phạm vi tệp đã đọc |

## 3. Bằng chứng kỹ thuật quan trọng

### 3.1 Batch hiện tại không phải cross-document analysis

Trong `DocumentAuditor.tsx`, `runBatchAuditAll` lặp từng tệp và gửi riêng `content`, `docType`, `fileName` đến `/api/audit-document`. Trong `server.ts`, endpoint `/api/batch-audit-documents` cũng thực hiện `performSingleAudit` cho từng tài liệu qua `Promise.all`.

Điều này giúp xử lý nhiều tệp, nhưng từng lượt phân tích không nhận được một hồ sơ chuẩn hóa gồm toàn bộ tài liệu để phát hiện, ví dụ, hai mức giá khác nhau giữa danh mục và báo giá hoặc hai người liên hệ khác nhau giữa giới thiệu và phiếu liên hệ.

### 3.2 Trích dẫn chưa có cấu trúc nguồn-trang

`AuditIssue` hiện có `currentContent`, `expectedContent`, `legalBasis`, `explanation`, `location`. Server xác thực `currentContent` có xuất hiện trong nội dung nguồn. Đây là kiểm soát chống bịa trích dẫn ở mức chuỗi, nhưng không xác định được tệp nguồn nào, trang nào, vị trí nào hoặc đoạn OCR nào tạo ra phát hiện.

PDF OCR đã có `OcrPageEvidence` với số trang, văn bản, confidence và trạng thái. Nhưng dữ liệu trang này chưa được nối thành evidence reference bắt buộc trong từng `AuditIssue`. DOCX trích xuất qua Mammoth là raw text, không thấy tạo page map.

### 3.3 Mô hình dữ liệu chưa biểu diễn hồ sơ nhà cung cấp

`DocumentFileItem` lưu một tệp và nội dung; `AuditResult` lưu kết quả rà soát một văn bản. Chưa thấy kiểu dữ liệu hồ sơ gom các thực thể và giá trị đa nguồn như:
- Nhà cung cấp và nhiều phiên bản thông tin liên hệ;
- Hàng hóa, quy cách, đơn vị, số lượng;
- Các báo giá theo nguồn và thời điểm;
- Tồn kho, công suất, thời gian giao hàng;
- Điều khoản thuế, vận chuyển;
- Mâu thuẫn, trạng thái xác minh và yêu cầu bổ sung.

Do đó, các trường như mã số doanh nghiệp, email, giá, tồn kho và công suất không có nơi lưu chuẩn hóa chung ở cấp hồ sơ trong các mô-đun đã kiểm tra.

### 3.4 Bảo toàn dữ liệu cần mô hình rõ hơn

Một số luồng đang giữ nguyên nội dung đầu vào trong `fixedDocument`, và engine cục bộ không tự sửa văn bản. Tuy nhiên, thao tác sửa nội dung trên giao diện cập nhật trực tiếp `DocumentFileItem.content`. Không thấy ở kiểu dữ liệu đang kiểm tra trường riêng cho:
- bytes/hash của tệp gốc;
- văn bản trích xuất nguyên thủy;
- văn bản sau người dùng hiệu chỉnh;
- dữ liệu chuẩn hóa;
- phiên bản và người thực hiện thay đổi.

Chưa đủ căn cứ kết luận có ghi đè dữ liệu lưu trữ, nhưng thiết kế hiện thấy chưa chứng minh được chuỗi bảo toàn nguồn bất biến.

## 4. Kiến trúc đích đề xuất — chưa triển khai

Đề xuất bổ sung một tầng “Hồ sơ đa tài liệu” độc lập, không phá bỏ luồng thẩm định văn bản đơn hiện có:

1. **Tệp nguồn bất biến:** lưu file gốc, tên, loại MIME, kích thước, hash, người tải, thời điểm tải.
2. **Lần trích xuất:** lưu engine/phiên bản, trạng thái, văn bản thô, trang, confidence, lỗi và thời điểm.
3. **Tài liệu trong hồ sơ:** phân loại tài liệu, vai trò, trang/phạm vi, trạng thái người dùng xác nhận.
4. **Bản ghi dữ kiện:** mỗi giá trị có entity/field/value/unit, source document, page, quote, extraction method, confidence, verification status.
5. **Đối chiếu đa nguồn:** so sánh các giá trị cùng trường; giữ nguyên mọi giá trị nguồn; tạo conflict record thay vì ghi đè.
6. **Quy tắc tính toán:** tính tiền, chênh lệch, tồn kho và năng lực với công thức, đơn vị, đầu vào và lịch sử tính.
7. **Báo cáo:** mọi kết luận liên kết về evidence; thiếu chứng cứ phải hiện “chưa có căn cứ/chưa xác minh”.
8. **Human review và audit trail:** ghi nhận người xác nhận, nội dung trước/sau, thời điểm và lý do; không cho AI tự xác nhận thay con người.

## 5. Thứ tự ưu tiên triển khai

| Ưu tiên | Hạng mục | Lý do |
|---|---|---|
| P0 | Evidence reference theo tệp/trang/trích đoạn | Nếu không truy xuất được nguồn, báo cáo không thể kiểm chứng |
| P0 | Tách bản gốc, bản trích xuất, bản hiệu chỉnh và bản chuẩn hóa | Ngăn mất dấu dữ liệu gốc |
| P1 | Schema hồ sơ đa tài liệu và phân loại tài liệu | Tạo nền tảng cho việc gom và hiểu hồ sơ |
| P1 | Đối chiếu chéo, lưu mâu thuẫn không ghi đè | Đáp ứng yêu cầu nghiệp vụ chính của bộ test |
| P1 | Kiểm tra số học và đơn vị có thể tái lập | Tránh kết luận dựa trên phép tính không có dấu vết |
| P2 | Báo cáo Word tổng hợp hồ sơ | Chỉ triển khai sau khi evidence và dữ liệu chuẩn hóa ổn định |
| P2 | Bộ kiểm thử hồi quy end-to-end | Đo khả năng đọc, trích xuất, đối chiếu và báo cáo thực tế |

## 6. Những việc chưa làm và giới hạn

- Chưa sửa bất kỳ mã nguồn ứng dụng nào.
- Chưa thay đổi Supabase, dữ liệu, secrets hoặc cấu hình Vercel.
- Chưa chạy end-to-end với 05 tệp nguồn trong ứng dụng.
- Chưa rà soát toàn bộ schema/database, các màn hình lưu trữ hồ sơ và mọi endpoint khác; GAP-12 cần kiểm tra sâu hơn.
- Không thể xác định chính xác thiếu sót của phiên ChatGPT độc lập thuộc DocuGuard AI khi chưa có bằng chứng đó là đầu ra của ứng dụng.

## 7. Kiến nghị bước tiếp theo

Trước khi viết code, rà soát schema Supabase và các luồng lưu hồ sơ hiện có để tránh tạo bảng/chức năng trùng lặp. Sau đó chốt thiết kế dữ liệu và luồng nghiệp vụ hồ sơ đa tài liệu, lập test trước, rồi mới triển khai P0 trên nhánh QA. Mọi thay đổi tiếp tục phải kiểm tra SHA/PR/CI trước khi thực hiện; không merge hoặc triển khai Production nếu chưa được người dùng cho phép.


---

# PHỤ LỤC ĐÍNH CHÍNH SAU KHI KIỂM TRA SUPABASE THỰC TẾ — 10/12/2026

Phụ lục này cập nhật các nhận định ở mục 3.3, GAP-12 và mục 6 của phần rà soát ban đầu. Phần rà soát ban đầu mới đọc các mô-đun frontend/backend đã nêu, chưa kiểm tra schema Supabase; vì vậy một số kết luận “chưa có” về dữ liệu hồ sơ và audit là quá rộng. Không dùng các kết luận cũ đó làm căn cứ thiết kế thêm bảng mới.

## A. Xác định dự án và tình trạng trước khi thao tác

- Dự án Supabase đang hoạt động, phù hợp với phân hệ hồ sơ ATTP: `cong-chuc-tham-dinh-attp-dev`.
- Project ref: `nresxqsvdhzqoetsvhhr`.
- Trạng thái: `ACTIVE_HEALTHY`.
- Dự án cũ `chicuc-ttbvtv-phutho-dev` đang `INACTIVE`; không truy cập/khôi phục dự án này.
- Chỉ thực hiện truy vấn đọc; không chạy DDL, không sửa dữ liệu, không thay đổi RLS hoặc Storage.

## B. Những thành phần đã tồn tại trong Supabase

### B1. Hồ sơ và tài liệu

Đã có các bảng:
- `attp_dossiers`: hồ sơ theo cơ sở, mã hồ sơ, tên cơ sở, đại diện, địa chỉ, loại hình, thủ tục, trạng thái, người tạo.
- `attp_dossier_documents`: tài liệu, tên tệp, MIME, kích thước, đường dẫn kho riêng tư, trạng thái/thông báo trích xuất, văn bản trích xuất, cờ gỡ khỏi danh sách.
- `attp_dossier_checklist_items`: đầu mục kiểm soát tài liệu.
- `attp_dossier_document_links`: liên kết tài liệu với đầu mục kiểm soát.

Giao diện `src/components/AttpDossierReview.tsx` đã đọc/ghi trực tiếp các bảng này, tải tệp lên bucket riêng tư `attp-dossiers-private`, trích xuất nội dung và quản lý danh mục kiểm soát. Do đó, **không được tạo thêm bảng hồ sơ, bảng tài liệu, bảng checklist hoặc bảng liên kết tài liệu trùng chức năng** trước khi đánh giá khả năng mở rộng các bảng hiện hữu.

### B2. OCR và lưu bằng chứng theo trang

Đã có:
- `attp_document_processing_runs`: phiên xử lý tài liệu, loại xử lý, engine/phiên bản, mã SHA-256, trạng thái, tổng trang, số trang có lớp văn bản/OCR, cờ cần rà soát và lỗi.
- `attp_document_processing_pages`: từng trang, nguồn trích xuất, văn bản nhận dạng, confidence, trạng thái trang, trạng thái xác nhận, văn bản hiệu chỉnh, người và thời điểm rà soát.
- `attp_document_page_review_events`: sự kiện xác nhận/hiệu chỉnh/từ chối nội dung trang.

Tuy nhiên, trong `AttpDossierReview.tsx` đã đọc, luồng tải PDF scan hiện gọi OCR trình duyệt, sau đó chỉ lưu văn bản tổng hợp vào `attp_dossier_documents.extracted_text`. Chưa thấy component ghi dữ liệu vào `attp_document_processing_runs`, `attp_document_processing_pages` hoặc `attp_document_page_review_events`. Số bản ghi hiện tại của ba bảng lần lượt là 0, 0, 0. Vì vậy, **schema đã có nhưng luồng ứng dụng chưa được chứng minh là đã nối vào schema lưu OCR theo trang**.

### B3. Mô hình dữ kiện, chứng cứ và đối chiếu

Đã có các bảng miền nghiệp vụ:
- `cases`, `case_versions`;
- `subjects`, `products`, `locations`, `activity_contexts`, `batches`;
- `claims`, `claim_evidence_links`, `evidence_items`, `supported_facts`, `finding_support_links`;
- `document_fact_comparisons` và các bảng đánh giá/đối chiếu chuyên ngành khác.

`document_fact_comparisons` đã có hai nguồn so sánh, hai giá trị, liên kết evidence hai phía, phương pháp chuẩn hóa, kết quả, giải thích và giới hạn chứng cứ. Đây là nền tảng gần với yêu cầu đối chiếu đa tài liệu; không nên tạo thêm bảng so sánh song song trước khi xác định cách tái sử dụng.

Nhưng có khoảng trống tích hợp: `attp_dossier_case_links` hiện có 0 bản ghi, trong khi `cases` có 2 bản ghi và `document_fact_comparisons` có 8 bản ghi. Chưa có bằng chứng các phép so sánh đó được gắn vào hồ sơ ở phân hệ `attp_dossiers`. Bảng `evidence_items` cũng chưa có trực tiếp các cột `document_id` hoặc `page_number`; việc liên kết đến trang cần được thực hiện qua thiết kế liên kết chứng cứ rõ ràng, có thể dùng bảng trang đã có, không được giả định đã tồn tại.

### B4. Nhật ký kiểm toán

Đã có `attp_audit_events`, trigger `private.capture_attp_audit_event()` trên các bảng hồ sơ, tài liệu, checklist, liên kết, phiên OCR, trang OCR và sự kiện phân công. Bảng sự kiện có trigger chặn UPDATE/DELETE; đây là nền tảng audit trail đã tồn tại.

Tại thời điểm kiểm tra:
- `attp_audit_events`: 0 bản ghi;
- `attp_document_processing_runs`: 0;
- `attp_document_processing_pages`: 0;
- `attp_document_page_review_events`: 0;
- `attp_dossiers`: 1;
- `attp_dossier_documents`: 7;
- `attp_dossier_case_links`: 0;
- `cases`: 2;
- `case_versions`: 2;
- `evidence_items`: 2;
- `claims`: 2;
- `document_fact_comparisons`: 8.

Đây chỉ là số lượng bản ghi tại thời điểm đọc, không khẳng định dữ liệu demo hay dữ liệu nghiệp vụ thật; không đọc nội dung hồ sơ để tránh truy cập dữ liệu không cần thiết. Số audit events bằng 0 cần được điều tra bằng kiểm thử tạo/cập nhật hồ sơ ở môi trường thử nghiệm; không tự kết luận trigger hỏng vì có thể các bản ghi đã tồn tại trước khi cài trigger hoặc được nạp bằng cơ chế khác.

## C. Rà soát RLS và toàn vẹn quan hệ — phát hiện cần xử lý có trọng tâm

Chính sách của `attp_dossiers` và `attp_dossier_documents` gọi `private.can_access_attp_dossier` / `private.can_edit_attp_dossier`. Hai hàm phân biệt quyền xem và quyền sửa: người được phân công ở trạng thái `COMPLETED` có thể xem nhưng không còn quyền sửa; người được phân công ở trạng thái `ACTIVE` có quyền sửa; người tạo, lãnh đạo và quản trị được xử lý theo vai trò tương ứng.

Đối với `attp_dossier_checklist_items` và `attp_dossier_document_links`, policy đang dùng truy vấn `EXISTS` tới `attp_dossiers` thay vì gọi trực tiếp hai hàm quyền. Cần diễn giải thận trọng: truy vấn tới bảng cha trong policy của người dùng authenticated thông thường cũng chịu RLS của bảng cha, nên chưa đủ căn cứ kết luận mọi người dùng đều đọc được mọi checklist/liên kết. Tuy nhiên, policy ghi hiện không kiểm tra rõ quyền sửa bằng `private.can_edit_attp_dossier`. Với người có quyền xem nhưng không còn quyền sửa (ví dụ assignment `COMPLETED`), điều kiện `EXISTS` có thể vẫn đúng theo quyền SELECT của bảng cha, trong khi người đó vẫn có thể:
- INSERT checklist item nếu tự đặt `created_by = auth.uid()`;
- UPDATE checklist item do chính mình tạo;
- INSERT hoặc DELETE các document links do chính mình tạo.

Đây là nguy cơ **vượt quyền từ xem sang thực hiện một số thao tác ghi ở bảng phụ**, cần kiểm thử bằng hai tài khoản và sửa policy theo nguyên tắc quyền sửa hồ sơ. Không kết luận có lộ toàn bộ dữ liệu chỉ từ biểu thức policy hiện tại.

Về toàn vẹn liên kết, đã kiểm tra khóa ngoại ghép:
- `(checklist_item_id, dossier_id)` tham chiếu `attp_dossier_checklist_items(id, dossier_id)`;
- `(document_id, dossier_id)` tham chiếu `attp_dossier_documents(id, dossier_id)`.

Do đó cơ sở dữ liệu đã có kiểm soát để ngăn liên kết tài liệu và checklist khác hồ sơ. Nhận định trước đó rằng có thể tạo liên kết chéo hồ sơ không được các khóa ngoại hiện tại ủng hộ và được rút lại.

Các bảng `attp_document_processing_runs`, `attp_document_processing_pages`, `attp_document_page_review_events`, `attp_audit_events` đang bật RLS nhưng truy vấn policy hiện tại không trả policy authenticated tương ứng. Điều này có thể là chủ ý chỉ cho backend/service-role hoặc RPC truy cập; cần kiểm tra toàn bộ RPC/grants trước khi kết luận là lỗi. Không mở quyền trực tiếp chỉ để làm cho frontend gọi được.

Storage bucket `attp-dossiers-private` là private, giới hạn kích thước 25 MiB, cho phép PDF/DOCX/TXT/MD/CSV. Policy SELECT/INSERT kiểm tra bucket, cấu trúc đường dẫn có dossier UUID và gọi hàm quyền truy cập/sửa hồ sơ. Đây là nền tảng tốt hơn việc dùng bucket public.

Supabase Security Advisor tại thời điểm rà soát chỉ trả cảnh báo `auth_leaked_password_protection`; kết quả này không thay thế rà soát thủ công policy theo nghiệp vụ.

## D. Điều chỉnh kết luận khoảng trống

| Hạng mục | Kết luận đã hiệu chỉnh |
|---|---|
| Tạo/lưu hồ sơ và tài liệu | Đã có schema và component; cần kiểm thử luồng thực tế, không xây mới |
| Checklist và liên kết tài liệu | Đã có; cần sửa/kiểm thử RLS trước khi mở rộng |
| OCR lưu theo trang | Schema đã có; component hiện chưa nối vào các bảng run/page/event trong mã đã đọc |
| Dữ kiện và đối chiếu đa nguồn | Có mô hình `cases/claims/evidence/document_fact_comparisons`; thiếu/ chưa chứng minh tích hợp với `attp_dossiers` |
| Evidence đến tài liệu/trang | Chưa hoàn chỉnh: bảng evidence chưa có document/page FK trực tiếp; cần thiết kế liên kết dùng lại bảng page |
| Audit trail | Đã có bảng và trigger; hiện 0 event, cần kiểm thử đường đi thực tế |
| Phân loại tài liệu nhà cung cấp | Component hiện chưa thấy phân loại các nhóm giới thiệu, danh mục, báo giá, năng lực, liên hệ |
| Báo cáo đối chiếu hồ sơ nhà cung cấp | Chưa thấy luồng tổng hợp các so sánh và evidence xuyên tài liệu trong component đang rà soát |

## E. Trình tự triển khai đã hiệu chỉnh

1. **P0 — RLS:** sửa policy checklist và document links theo cùng mô hình quyền dossier; xác thực quan hệ checklist/document/dossier; viết test âm cho người ngoài hồ sơ, người được phân công, người đã thu hồi phân công, lãnh đạo và quản trị.
2. **P0 — Nối OCR persistence:** tích hợp component vào bảng processing runs/pages/review events hiện có; giữ văn bản OCR thô riêng với văn bản người dùng hiệu chỉnh; không ghi đè file gốc.
3. **P1 — Tích hợp case/evidence:** xác định quy tắc tạo hoặc liên kết `cases/case_versions` từ dossier; gắn evidence với document/page; dùng lại `document_fact_comparisons`, `claims` và các bảng hiện có.
4. **P1 — Phân loại và chuẩn hóa dữ liệu NCC:** xây lớp nghiệp vụ cho 5 nhóm tài liệu và các trường nhà cung cấp/hàng hóa/báo giá/năng lực/liên hệ; lưu mỗi giá trị kèm nguồn, trang, trích đoạn, phương pháp và trạng thái xác minh.
5. **P1 — Đối chiếu chéo:** chạy trên dữ liệu đã chuẩn hóa; mọi xung đột được lưu riêng, không tự chọn giá trị đúng.
6. **P2 — Báo cáo và kiểm thử đầu-cuối:** tạo báo cáo từ dữ liệu có evidence; chạy bộ 30 tiêu chí bằng dữ liệu JSON thực tế và 05 tệp nguồn; lưu log, phiên bản mô hình và kết quả có thể tái lập.

## F. Giới hạn và kiểm soát thay đổi

- Các truy vấn Supabase trong lần rà soát này đều là SELECT/đọc metadata; không có migration, DDL, DML, thay đổi RLS, bucket, secret hay dữ liệu.
- Chưa kiểm tra hết RPC/grants, mọi trigger, storage lifecycle, và test thực tế bằng các vai trò người dùng khác nhau.
- Chưa merge PR #10, chưa triển khai Production.
- Mọi sửa RLS cần kiểm thử trên nhánh/database thử nghiệm trước; không sửa trực tiếp production chỉ dựa trên rà soát tĩnh.
