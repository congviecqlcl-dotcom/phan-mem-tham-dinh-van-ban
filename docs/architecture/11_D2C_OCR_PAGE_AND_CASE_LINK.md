# DocuGuard AI – Giai đoạn D2c: lưu vết OCR theo trang và liên kết hồ sơ thẩm định

**Ngày triển khai:** 08/12/2026  
**Nhánh:** `feature/attp-audit-trail-v3`  
**Nhánh nền:** `feature/attp-audit-trail-v2`  
**Supabase DEV:** `nresxqsvdhzqoetsvhhr`  
**Trạng thái:** Đã áp dụng 02 migration D2c lên DEV; đã kiểm tra quyền, RLS, Advisor và chạy thử giao dịch rollback. Chưa tích hợp giao diện; chưa chạy OCR thật từ trình duyệt qua các RPC mới.

## 1. Kiểm kê trước D2c

- OCR PDF hybrid đã xử lý theo từng trang trong trình duyệt, kết hợp lớp văn bản và OCR tiếng Việt.
- Sau xử lý, `AttpDossierReview.tsx` gộp các trang thành một chuỗi và dùng `window.confirm` để xác nhận toàn bộ tài liệu. Chưa có lưu từng trang, chỉnh sửa từng trang, xác nhận từng trang hoặc lịch sử tái xử lý trong CSDL.
- `attp_dossiers` và `cases` tồn tại độc lập, chưa có bảng liên kết.
- DEV có 01 hồ sơ ATTP, 07 tài liệu chưa gỡ, 02 bản ghi `cases`, 02 `case_versions` và 02 `assessment_runs`. Một hồ sơ ATTP có nhiều hồ sơ thẩm định có thể là tình huống cần phân biệt; không thể tự suy ra case nào là hồ sơ chính chỉ từ dữ liệu hiện có.

Không tự động ghép các case đang tồn tại. Không thêm dữ liệu liên kết giả.

## 2. Mô hình OCR mới

### 2.1. `attp_document_processing_runs`

Mỗi lần trích xuất/OCR là một lượt riêng, có:
- Hồ sơ và tài liệu gốc.
- Số thứ tự lượt xử lý.
- Loại xử lý: PDF hybrid, ảnh, DOCX hoặc văn bản thuần.
- Tên/phiên bản bộ máy, ngôn ngữ.
- SHA-256 tệp (cho phép null nếu chưa tính).
- Người khởi tạo, thời điểm bắt đầu/kết thúc.
- Tổng trang, số trang text-layer, số trang OCR.
- Trạng thái: PROCESSING, COMPLETED, PARTIAL, FAILED, CANCELLED.
- Cờ cần rà soát và lượt xử lý hiện hành.

Một tài liệu có nhiều lượt xử lý; chỉ một lượt được đánh dấu hiện hành sau khi công chức hoàn tất kiểm tra trang.

### 2.2. `attp_document_processing_pages`

Lưu từng trang:
- Số trang.
- Nguồn: LOP_VAN_BAN hoặc OCR.
- Nội dung nhận dạng nguyên gốc.
- Độ tin cậy (0–100) do engine trả về; không coi đây là bằng chứng đúng.
- Trạng thái kỹ thuật: DAT, CAN_KIEM_TRA, KHONG_DOC_DUOC.
- Trạng thái công chức: PENDING, CONFIRMED, CORRECTED, REJECTED.
- Nội dung sau xác nhận/chỉnh sửa, người xác nhận, thời điểm và lý do.

Giới hạn cấu hình hiện tại: tối đa 100 trang/lượt; nội dung một trang tối đa 250.000 ký tự. Giới hạn này là kiểm soát kỹ thuật, không phải yêu cầu pháp luật.

### 2.3. `attp_document_page_review_events`

Lưu lịch sử từng lần công chức xác nhận, sửa hoặc từ chối một trang. Bảng append-only; không cho UPDATE/DELETE. Nội dung xác nhận/chỉnh sửa nằm trong bảng nghiệp vụ này, không nằm trong `attp_audit_events`.

Khi hoàn tất lượt xử lý:
- Phải có đủ kết quả của tất cả các trang.
- Không còn trang PENDING hoặc REJECTED.
- Nội dung tổng hợp được ghép theo thứ tự số trang.
- Chỉ sau đó mới cập nhật `attp_dossier_documents.extracted_text` bằng nội dung đã được công chức xác nhận.
- Lượt cũ vẫn được giữ để truy xuất lịch sử; không ghi đè dữ liệu nhận dạng gốc.

## 3. Liên kết hồ sơ ATTP với hồ sơ thẩm định

Bảng `attp_dossier_case_links` tạo quan hệ rõ ràng giữa `attp_dossiers` và `cases`:
- `PRIMARY`: liên kết chính; mỗi hồ sơ ATTP tối đa một liên kết chính đang hoạt động và mỗi case tối đa một liên kết chính đang hoạt động.
- `RELATED`: liên kết bổ trợ, không thay thế liên kết chính.
- Có trạng thái ACTIVE/REVOKED, người thiết lập, thời điểm và lý do hủy.
- Chỉ lãnh đạo/quản trị viên được xác lập hoặc hủy liên kết; hủy bắt buộc có lý do.
- Lịch sử thay đổi được ghi qua trigger audit.

Từ case đã liên kết, RPC dòng thời gian truy xuất chuỗi `cases → case_versions → assessment_runs`. Không thêm khóa ngoại trực tiếp từ hồ sơ ATTP vào một phiên bản cụ thể vì một case có thể có nhiều phiên bản nộp và nhiều lượt thẩm định.

## 4. RPC và an toàn

Các RPC công khai:
- `start_attp_document_processing_run`
- `save_attp_document_processing_pages`
- `review_attp_document_processing_page`
- `finalize_attp_document_processing_run`
- `get_attp_dossier_processing_runs`
- `get_attp_document_processing_pages`
- `link_attp_dossier_case`
- `revoke_attp_dossier_case_link`
- `get_attp_dossier_case_lineage`

Phần thực thi đặc quyền nằm trong schema `private` dưới SECURITY DEFINER và `search_path` rỗng; public chỉ là wrapper SECURITY INVOKER. Đã thu hồi EXECUTE khỏi PUBLIC, anon và service_role; chỉ authenticated được gọi. Hàm nội bộ tự lấy actor từ `auth.uid()`, kiểm tra quyền hồ sơ và kiểm tra document thuộc đúng dossier.

Bốn bảng mới bật RLS và không cấp SELECT/INSERT/UPDATE/DELETE trực tiếp cho anon, authenticated hoặc service_role. Dữ liệu chỉ được truy cập qua RPC có kiểm tra quyền.

Audit trigger chỉ ghi tên bảng, ID đối tượng, thao tác và tên trường thay đổi; không sao chép nội dung OCR vào `attp_audit_events`.

## 5. Migration đã áp dụng

| Version DEV | Tên | Nội dung |
|---|---|---|
| `20261208030738` | `attp_ocr_page_persistence_and_case_link_v1` | Tạo bảng OCR run/page/review history, liên kết dossier-case, RPC và trigger audit |
| `20261208030901` | `attp_ocr_case_rpc_grants_and_indexes_v1` | Siết quyền EXECUTE với service_role và bổ sung chỉ mục FK cho các bảng mới |

Tên file trong nhánh GitHub đã được căn chỉnh theo đúng version migration DEV. Không chạy lại trên DEV hoặc Production.

## 6. Kiểm thử đã thực hiện

- Xác minh 04 bảng mới bật RLS.
- Xác minh anon/authenticated/service_role không có quyền SELECT trực tiếp trên 04 bảng.
- Xác minh public RPC: anon=false, authenticated=true, service_role=false; private implementation: anon=false, authenticated=true, service_role=false.
- Chạy thử trong một giao dịch rollback: tạo run 2 trang, lưu text-layer và OCR, xác nhận trang 1, chỉnh sửa trang 2 kèm lý do, hoàn tất lượt OCR, kiểm tra nội dung tổng hợp, tạo liên kết case và đọc case lineage.
- Tất cả giao dịch thử rollback; sau rollback: 0 case link, 0 processing run, 0 page, 0 review event và 0 audit event được giữ lại.
- Security Advisor: INFO `rls_enabled_no_policy` trên 7 bảng audit/assignment/OCR là chủ đích vì không cấp quyền bảng trực tiếp; còn WARN Auth leaked-password protection disabled (cấu hình Auth hiện hữu, ngoài phạm vi).
- Performance Advisor: các FK mới của bảng OCR được bổ sung chỉ mục; còn 24 cảnh báo FK thiếu chỉ mục thuộc các bảng cũ khác. Các chỉ mục mới hiện chưa được sử dụng vì chưa có tải thực tế; không xóa chỉ mục chỉ dựa vào cảnh báo unused khi chưa đo tải.

**Giới hạn kiểm thử:** JWT context mô phỏng trong SQL Editor, không phải kiểm thử HTTP bằng JWT ký thật. Chưa kiểm thử OCR runtime trên file PDF thật qua giao diện.

## 7. Việc còn thiếu – D2d

1. Sửa `AttpDossierReview.tsx`: tạo processing run, lưu từng trang qua RPC, hiển thị nội dung nhận dạng từng trang, cho công chức xác nhận/chỉnh sửa/từ chối từng trang, gọi finalize khi đủ điều kiện.
2. Tính SHA-256 của file trong trình duyệt trước khi bắt đầu lượt xử lý; nếu không tính được phải để null, không tự tạo giá trị.
3. Tạo màn hình lịch sử OCR và tái xử lý, cho phép so sánh các lượt.
4. Tạo giao diện lãnh đạo chọn case đúng để liên kết PRIMARY/RELATED; hiển thị mã case, thủ tục, phiên bản, lượt thẩm định và cảnh báo nếu có nhiều ứng viên.
5. Kiểm thử với hai tài khoản thật và hồ sơ khác nhau; kiểm tra RPC, Storage, quyền sửa, người đã bị thu hồi phân công.
6. Rà soát RLS hiện hữu của `cases`, `case_versions`, `assessment_runs`: hiện các bảng này còn policy đọc theo vai trò nhân sự, chưa được thu hẹp theo liên kết dossier. Không tuyên bố toàn bộ chuỗi case đã được phân quyền theo dossier.

## 8. Phạm vi an toàn

- Chỉ thay đổi Supabase DEV và nhánh GitHub D2c.
- Không liên kết tự động 02 case hiện hữu với hồ sơ ATTP; cần lãnh đạo xác định đúng quan hệ nghiệp vụ.
- Không tự động xác nhận nội dung OCR; công chức phải kiểm tra từng trang.
- Không merge, không deploy Vercel, không thay đổi Production.
- Chưa coi D2c là hoàn thành toàn bộ Giai đoạn D.
