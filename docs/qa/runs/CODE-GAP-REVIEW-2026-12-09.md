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
