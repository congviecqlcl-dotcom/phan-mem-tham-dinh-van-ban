# BB2.6 — Báo cáo khảo sát chỉ đọc và ánh xạ hiện trạng ứng dụng/dữ liệu

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh khảo sát: `safety-review/attp-audit-hardening`
- Ngày: 02/12/2026
- Phạm vi: rà soát tĩnh mã nguồn và tài liệu đã có trong repository; không kết nối dịch vụ, không truy vấn/ghi Supabase, không gọi API triển khai.
- Trạng thái: **BẢN KHẢO SÁT CHỈ ĐỌC — CHƯA PHÊ DUYỆT MAPPING TRIỂN KHAI**.

## 1. Căn cứ và giới hạn khảo sát

Đã đọc lại các tài liệu DEC-01, sổ DEC-01..07, đặc tả tích hợp BB2.6, readiness review, các tài liệu security hiện có và các tệp mã nguồn dưới đây.

| Tệp | SHA đã đọc |
|---|---|
| `package.json` | `f668f80ff658ef2fafc6daae04487c85e3ebf614` |
| `server.ts` | `0458451559ad750b67e3254b08e893d6553bdaa8` |
| `src/types.ts` | `c7b7e9f7b76b06e5718a4beff40bfe67494f9baf` |
| `src/components/DocumentAuditor.tsx` | `ab5f087a296465c7263aa965ae381c8ed5d7fbd0` |
| `src/utils/auditEngine.ts` | `28c95b359a756f84e4e64573c1fac9d6d22b3931` |
| `tests/audit-fallback.test.ts` | `bff2ddc15de5bd4f979816bea5d86cd1542803dc` |
| `ATTP-application-auth-integration-review.md` | `c5acc4898e824b446621beb7f618cc0e9363cc02` |
| `ATTP-database-hardening-review.md` | `c6c1de3e2209c989adedf8d4a2e138fa09d9ebde` |
| `ATTP-rls-role-design.md` | `97fd66f06c6a1c1a93dd7b7edee93f6894abe125` |
| `ATTP-rpc-rls-compatibility-matrix.md` | `19eec4c50f9cca743059e40d592352646d66da30` |
| `ATTP-V1-BB2.6-integration-test-specification.md` | `82d0c80e54731ccd786c20568a6294f29bfaded5` |

Giới hạn quan trọng:
- Đây là khảo sát repository và tài liệu snapshot; không phải kiểm toán runtime.
- Không xác nhận repository hiện đang được kết nối với Supabase project nào.
- Các tài liệu security ghi nhận một số kết quả khảo sát catalog Supabase trước đây; chưa có truy vấn catalog mới trong lần này. Không được coi snapshot cũ là trạng thái hiện tại.
- Không có cơ sở kết luận môi trường test đã cô lập, API đã được bảo vệ bằng Auth, hoặc dữ liệu hiện hữu đã ánh xạ đúng.

## 2. Kết quả khảo sát ứng dụng

### 2.1. Luồng tài liệu hiện hữu

| Thành phần | Hiện trạng đã xác minh trong mã | Ý nghĩa đối với BB2.6 |
|---|---|---|
| `DocumentAuditor.tsx` | Nhận tệp, trích xuất nội dung, gọi `/api/parse-document`, `/api/audit-document`; có fallback phía trình duyệt và xuất báo cáo/tài liệu | Có thể xem xét tái sử dụng phần tiếp nhận/trích xuất, nhưng chưa phải hồ sơ cơ sở/SKU/bằng chứng BB2.6 |
| `server.ts` | Có POST `/api/parse-document`, `/api/audit-document`, `/api/batch-audit-documents`, `/api/chat`; GET `/api/health` | API xử lý tài liệu tổng quát; chưa thấy endpoint nghiệp vụ BB2.6 |
| `src/types.ts` | Có `DocumentFileItem`, `AuditResult`, `AuditIssue`, `DocumentType` | Chưa có kiểu chuyên biệt cơ sở, địa điểm, SKU, công đoạn, lô, bằng chứng, phiên bản, trạng thái SIMULATED |
| `auditEngine.ts` | Bộ luật kiểm tra văn bản tổng quát | Không được dùng kết quả audit tổng quát thay cho checklist/định tuyến BB2.6 |
| `tests/audit-fallback.test.ts` | Kiểm thử fallback cục bộ; không có ca BB2.6/SIM-TEST | Chưa có bằng chứng test tích hợp BB2.6 |
| `package.json` | Có script `bun test`, `lint`, `build` | Có công cụ chạy test/build, nhưng không chứng minh test BB2.6 đã tồn tại hoặc đã chạy |

### 2.2. Kiểm soát API và danh tính

Tài liệu `ATTP-application-auth-integration-review.md` ghi nhận tại lần khảo sát trước:
- Ứng dụng trong repository chưa tích hợp Supabase Auth/Database.
- Các route Express được rà soát chưa thấy xác thực người gọi, kiểm tra vai trò hoặc phân công hồ sơ.
- RLS trong PostgreSQL không tự bảo vệ các route Express nếu API không truyền/xác minh danh tính và không có kiểm soát server-side tương đương.

Đây là phát hiện từ tài liệu security hiện có, chưa được kiểm tra lại trên runtime hoặc môi trường triển khai trong lần này. Coi đây là **rủi ro cần xác minh lại trước khi mở bất kỳ route nghiệp vụ nào**, không phải kết luận tuyệt đối về mọi cấu hình ngoài repository.

## 3. Ánh xạ nghiệp vụ BB2.6 sang hiện trạng

| Đối tượng/nghiệp vụ BB2.6 | Thành phần hiện có gần nhất | Mức ánh xạ | Khoảng trống / quyết định |
|---|---|---|---|
| Cơ sở, chủ thể, địa điểm, hoạt động | Chưa thấy type/UI/API chuyên biệt trong các tệp khảo sát | CHƯA CÓ BẰNG CHỨNG | Cần mô hình hồ sơ cơ sở; phân biệt chủ thể pháp lý và địa điểm hoạt động |
| SKU/sản phẩm và phiên bản công thức/nhãn | Chưa thấy | CHƯA CÓ BẰNG CHỨNG | Phải có định danh SKU riêng, phiên bản, lịch sử thay đổi; không định tuyến chỉ từ tên/mã HS |
| Công đoạn và đơn vị thực hiện | Chưa thấy | CHƯA CÓ BẰNG CHỨNG | Cần mô hình chuỗi công đoạn, thuê ngoài, địa điểm và trách nhiệm |
| Lô sản phẩm | Chưa thấy trong các type/UI/API được khảo sát | CHƯA CÓ BẰNG CHỨNG | Cần khóa quan hệ lô–SKU–công đoạn–bằng chứng khi nghiệp vụ yêu cầu |
| Tệp gốc và trích xuất OCR | `DocumentAuditor.tsx`, `/api/parse-document` | TÁI SỬ DỤNG CÓ ĐIỀU KIỆN | Phải bổ sung mã bằng chứng, hash, phiên bản, nguồn, vị trí trích dẫn, liên kết dossier/SKU/lô; không ghi đè tệp gốc |
| Checklist tiêu chí BB2.6 | Audit engine tổng quát | KHÔNG TƯƠNG ĐƯƠNG | Cần bộ tiêu chí BB2.6 có phiên bản và liên kết căn cứ/bằng chứng; không biến rule tổng quát thành tiêu chí pháp lý |
| Trạng thái thiếu/mâu thuẫn/không áp dụng | Chưa thấy mô hình trạng thái BB2.6 trong type đã khảo sát | CHƯA CÓ BẰNG CHỨNG | Áp dụng các trạng thái trong đặc tả; “không áp dụng” cần người xác nhận, không tự thành Đạt |
| SIMULATED isolation | Chưa thấy cờ bất biến hoặc chặn xuyên luồng trong mã đã khảo sát | CHƯA CÓ BẰNG CHỨNG | Bắt buộc cách ly ở môi trường, API, lưu trữ, UI, xuất báo cáo; kiểm tra server-side |
| Human-gate | Prompt và kết quả audit có giới hạn AI trong một số nội dung; chưa thấy workflow BB2.6 đầy đủ | CHƯA ĐỦ | Cần danh tính, vai trò, thời điểm, phạm vi, lý do và bằng chứng xác nhận của con người |
| Audit trail | Chưa chứng minh trong ứng dụng BB2.6 | CHƯA ĐỦ | Cần log sự kiện bất biến hoặc cơ chế chống sửa, truy vết trước/sau, actor, thời điểm, lý do |
| Phân quyền theo hồ sơ | Tài liệu security có thiết kế RLS mục tiêu; chưa thấy ứng dụng kết nối Auth/DB trong code đã khảo sát | CHƯA ĐỦ | Không triển khai RLS rời rạc; phải thống nhất API/Auth/DB/Storage và phân công hồ sơ |

## 4. Đối chiếu dữ liệu Supabase được ghi nhận trong tài liệu security

Các tài liệu security hiện có nêu những đối tượng dữ liệu sau; đây là **danh mục từ snapshot/tài liệu cũ**, chưa phải catalog được xác minh lại ngày lập báo cáo:

| Đối tượng trong tài liệu security | Vai trò được mô tả | Quan hệ với BB2.6 | Trạng thái mapping |
|---|---|---|---|
| `app_users`, `user_roles` | Danh tính nội bộ và ba role CONG_CHUC/LANH_DAO/QUAN_TRI | Có thể là nền tảng danh tính nếu xác minh dự án và schema | CHƯA XÁC MINH HIỆN TRẠNG |
| `attp_dossiers` và các bảng con | Một mô hình hồ sơ ATTP | Có thể là ứng viên cho hồ sơ BB2.6 | CHƯA CHỨNG MINH quan hệ/độ bao phủ |
| `cases`, `case_versions` | Một chuỗi dữ liệu hồ sơ/case khác | Có khả năng trùng hoặc song song với dossier | CHƯA CÓ FK/quan hệ được xác minh trong tài liệu thiết kế |
| `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links` | Tài liệu, checklist, liên kết tài liệu của dossier | Có thể tái sử dụng nếu chứng minh được liên kết SKU/lô/phiên bản và provenance | CHƯA ĐỦ BẰNG CHỨNG |
| `assessment_runs` và bảng kết quả | Lượt đánh giá/kết quả | Có thể chứa kết quả đánh giá tổng quát | Không tự coi là kết quả BB2.6 |
| `finding_support_links` và review events | Liên kết bằng chứng với phát hiện và sự kiện rà soát | Có thể tái sử dụng một phần cho liên kết bằng chứng | Phải kiểm tra schema, FK, quyền, lịch sử và tính toàn vẹn |
| `storage_factor_*`, `lot_balance_assessments`, `chain_gate_assessments` | Các nghiệp vụ đánh giá khác được nêu trong tài liệu security | Không được mặc định là mô hình muối BB2.6 | NGOÀI PHẠM VI MAPPING BB2.6 cho tới khi có chứng minh |

### 4.1. Mâu thuẫn/rủi ro phải giải quyết trước schema

1. Hai chuỗi `attp_dossiers` và `cases/case_versions` được tài liệu security mô tả là tách biệt; chưa được tự nối hoặc chọn một làm hồ sơ gốc.
2. Chưa có bằng chứng bảng phân công hồ sơ/case và phạm vi đơn vị được chốt.
3. Tài liệu security ghi nhận lỗi tương thích RPC/RLS và quyền EXECUTE cần kiểm tra; không sửa các lỗi này trong công việc BB2.6 khi chưa có quyết định riêng.
4. Chưa xác minh repository này có đang kết nối với Supabase project được nhắc trong tài liệu security hay không.
5. Chưa xác minh Storage bucket/path, quy tắc metadata, quyền truy cập và khả năng cách ly SIMULATED.

## 5. Đề xuất mapping logic tối thiểu — chưa phải schema

| Thực thể logic | Khóa/quan hệ nghiệp vụ cần có | Bằng chứng/kiểm soát |
|---|---|---|
| FacilityCase | mã hồ sơ, chủ thể, địa điểm, hoạt động, mẫu nghiệp vụ | Người tạo, người được giao, phiên bản, trạng thái |
| FacilityLocation | facility_case_id, địa chỉ/địa điểm, loại địa điểm | Nguồn khai báo, xác minh thực địa nếu có |
| ProductSKU | facility_case_id, mã SKU nội bộ, tên, bản chất, mục đích | Không tự phân loại từ tên/mã HS |
| ProductVersion | product_sku_id, phiên bản công thức/nhãn/hồ sơ | Hiệu lực từ–đến, người tạo, lý do |
| ProcessStep | facility_case_id/product_sku_id, công đoạn, địa điểm, chủ thể thực hiện | Thuê ngoài, hợp đồng/bằng chứng liên quan |
| Lot | product_sku_id/product_version_id, mã lô, thời gian | Quan hệ với phiếu thử nghiệm và bằng chứng đúng phạm vi |
| EvidenceItem | mã bằng chứng, file gốc, hash, loại, nguồn, phiên bản | Tệp gốc bất biến; OCR tách riêng; provenance |
| EvidenceLink | evidence_id, đối tượng đích, loại liên kết, phạm vi | Chặn liên kết chéo hồ sơ; có người xác nhận |
| CriterionAssessment | mã tiêu chí, phiên bản tiêu chí, trạng thái, lý do | Phân biệt thiếu/mâu thuẫn/không áp dụng/đã xác minh |
| HumanReviewEvent | actor, role, action, time, scope, reason | Không để AI tự xác nhận; chống tự duyệt nếu quy trình yêu cầu |
| DatasetBoundary | environment_id, data_class=SIMULATED/REAL | Cờ bất biến, kiểm soát server-side, watermark |
| AuditEvent | actor, event, object, before/after ref, timestamp | Không xóa/sửa lịch sử bằng quyền người dùng thông thường |

Bảng trên là từ vựng nghiệp vụ để mapping; không chỉ định tên bảng SQL, kiểu cột, khóa vật lý hoặc migration.

## 6. Kết luận và cổng tiếp theo

- Đã hoàn thành khảo sát chỉ đọc trên repository và đối chiếu tài liệu security đã có.
- Đã lập mapping mức nghiệp vụ và chỉ rõ các thành phần có thể tái sử dụng có điều kiện.
- Chưa có mapping vật lý đã xác minh vì chưa truy vấn catalog Supabase hiện hành và chưa xác nhận liên kết ứng dụng–project.
- Chưa xác nhận môi trường test cô lập.
- Chưa đủ điều kiện nạp dữ liệu, chạy test tích hợp, viết migration hoặc thay đổi API/Auth/RLS/Storage.
- DEC-01 vẫn cần kết quả phê duyệt chính thức; báo cáo này không thay thế DEC-01 và không tự mở cổng DEC-02..05.

**Kiến nghị:** trình báo cáo này để xem xét phạm vi khảo sát chỉ đọc; nếu được chấp thuận tiếp, xin quyết định riêng cho việc xác minh project Supabase và catalog ở chế độ chỉ đọc. Chỉ sau đó mới hoàn thiện mapping vật lý và đề xuất kiến trúc cuối cùng.


---

## 7. Bổ sung kiểm chứng hiện trạng ngày 04/12/2026

Phần này cập nhật kết quả sau khi đã có quyền đọc catalog Supabase DEV và đọc mã V2 tại nhánh `feature/docuguard-v2-hardening`, HEAD `c762693f30e7fccb3486a3741829aad0814c5373`. Không xóa các nhận định lịch sử ở mục 1–6; khi có khác biệt, áp dụng trạng thái cập nhật tại mục 7 cho nhánh V2 hiện tại.

### 7.1. Hiện trạng dữ liệu đã xác minh trực tiếp

Đã đọc trực tiếp project Supabase DEV `cong-chuc-tham-dinh-attp-dev` / ref `nresxqsvdhzqoetsvhhr`:
- 47 migration records; 47 tệp SQL đã được khôi phục và xác minh nội dung ở nhánh recovery.
- 64 bảng public, 556 cột; cả 64 bảng bật RLS.
- 6 view, 8 function, 1 trigger trên `auth.users`.
- Đối chiếu tên bảng/cột: không phát hiện bảng/cột thiếu hoặc thừa so với CREATE/ALTER trong 47 migration.
- Đối chiếu kiểu dữ liệu và nullability: 556/556 cột khớp.
- Đối chiếu default: 167/167 default khớp sau khi chuẩn hóa cast PostgreSQL.
- Số lượng constraint khớp DDL: 64 PRIMARY KEY, 98 FOREIGN KEY, 31 UNIQUE, 32 CHECK.
- 68 tên index khai báo tường minh đều có trong catalog.

Đây là đối chiếu cấu trúc theo tên, kiểu, nullability, default và số lượng constraint; chưa chứng minh mọi biểu thức FK/CHECK/UNIQUE, index definition, policy expression, ACL và function body hoàn toàn tương đương. Không coi kết quả này là nghiệm thu bảo mật hoặc nghiệp vụ.

### 7.2. Hiệu chỉnh nhận định về Auth/API trong mã V2

Nhận định ở mục 2.2 về việc repository chưa tích hợp Supabase Auth/Database phản ánh snapshot mã nguồn cũ được khảo sát ngày 02/12/2026. Tại V2 HEAD `c762693`, đã có tích hợp:
- `src/utils/auth.ts`: đăng nhập, session, access token, đổi mật khẩu và luồng PKCE.
- `server/auth.ts`: xác minh Bearer token với Supabase Auth; truy vấn `app_users` và `user_roles` bằng JWT của người dùng; kiểm tra tài khoản hoạt động và vai trò được phép.
- `AttpDossierReview.tsx`: CRUD trực tiếp các bảng `attp_*` qua Supabase REST bằng JWT người dùng; tải tệp lên Storage bằng JWT người dùng.
- `server.ts`: các route parse, audit, batch audit, chat, AI status, session và danh sách tài khoản đều được gắn middleware theo vai trò tương ứng.
- `/api/parse-document` đọc object Storage bằng Authorization Bearer của người dùng; không dùng service_role cho thao tác đọc tệp hồ sơ.
- Trong mã V2 đã kiểm tra, `SUPABASE_SERVICE_ROLE_KEY` chỉ được dùng tại route quản trị đọc danh sách tài khoản Auth và hồ sơ/vai trò, có middleware giới hạn `QUAN_TRI`.

Vì vậy, kết luận “V2 chưa có Auth” không còn đúng với V2 HEAD nêu trên. Tuy nhiên, chưa có bằng chứng xác nhận Vercel Preview hiện đang trỏ đúng Supabase project ref này; không đọc/giải mã secrets để suy đoán kết nối.

### 7.3. Luồng hồ sơ và thẩm định hiện tại chưa hợp nhất

**Luồng hồ sơ đã có lưu trữ bền vững:**
- `AttpDossierReview.tsx` ghi vào `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links`.
- Tệp được lưu trong bucket private `attp-dossiers-private`; phân hệ hồ sơ hiện chấp nhận PDF, DOCX, TXT, Markdown và CSV, phù hợp với allowlist bucket.
- `/api/parse-document` lấy tệp theo JWT người dùng; kết quả trích xuất được lưu ở trường `extracted_text` và trạng thái/phản hồi parse của tài liệu.

**Luồng thẩm định tài liệu còn tách biệt:**
- `DocumentAuditor.tsx` gọi `/api/parse-document` và `/api/audit-document`, quản lý tệp/kết quả trong state giao diện.
- Trong `DocumentAuditor.tsx`, `AttpDossierReview.tsx` và `server.ts` đã kiểm tra, không thấy truy vấn hoặc ghi vào `cases`, `case_versions`, `assessment_runs`, `assessment_questions`, `findings`, `evidence_items`, `finding_support_links` hoặc `audit_events`.
- Chưa thấy API nghiệp vụ nối kết quả thẩm định của DocumentAuditor với hồ sơ đã tạo trong AttpDossierReview.

**Kết luận:** V2 đã có Auth và tiếp nhận/lưu hồ sơ, nhưng chưa chứng minh một quy trình bền vững từ hồ sơ → tài liệu → OCR → tiêu chí → bằng chứng → phát hiện → kết quả đánh giá → báo cáo. Không được coi hai phân hệ riêng lẻ là một hệ thống thẩm định hồ sơ hoàn chỉnh.

### 7.4. Mapping dữ liệu hiện có và khoảng trống BB2.6

| Nghiệp vụ | Đối tượng hiện có | Đánh giá |
|---|---|---|
| Hồ sơ tiếp nhận | `attp_dossiers` | Đã có; chưa nối với `cases` |
| Tài liệu hồ sơ | `attp_dossier_documents` | Đã có file path, metadata, extracted_text; chưa có FK tới case_version/evidence_item |
| Checklist hồ sơ | `attp_dossier_checklist_items` | Đã có; chưa có mã tiêu chí/quan hệ với `assessment_questions` |
| Liên kết tài liệu–checklist | `attp_dossier_document_links` | Đã có; không thay thế liên kết tài liệu–bằng chứng–phát hiện |
| Hồ sơ đánh giá | `cases`, `case_versions` | Đã có; không có FK tới `attp_dossiers` |
| Lượt đánh giá | `assessment_runs`, `assessment_questions` | Đã có; chưa được V2 UI/API hiện tại sử dụng trong luồng hồ sơ |
| Bằng chứng | `evidence_items`, `claims`, `supported_facts`, `claim_evidence_links` | Đã có mô hình tổng quát; chưa có FK trực tiếp tới tài liệu gốc trong `attp_dossier_documents` |
| Phát hiện và truy nguyên | `findings`, `finding_support_links`, review events | Đã có cấu trúc; RPC review bị khóa và function body không tương thích schema |
| Sản phẩm/lô/chuỗi hoạt động | `products`, `batches`, `subjects`, `locations`, `activity_contexts`, `supply_relationships`, `commercial_transactions`, `traceability_links` | Có mô hình tổng quát; chưa đủ bằng chứng về SKU có phiên bản công thức/nhãn và công đoạn chế biến muối |
| Đánh giá bảo quản | `storage_design_assessments`, `storage_factor_assessments`, `storage_factor_evidence_reviews`, `storage_factor_review_decisions` | Có cấu trúc; seed/backfill liên quan kịch bản Goldfruit, không mặc định là mô hình BB2.6 muối |
| Audit | `audit_events` | Có bảng cơ bản; chưa thấy actor chuyên biệt hoặc trigger tự động ghi các thao tác hồ sơ trong schema public |

Các khoảng trống quan trọng:
1. Chưa có quan hệ vật lý giữa `attp_dossiers` và `cases/case_versions`.
2. Tài liệu hồ sơ chưa gắn với phiên bản nộp hồ sơ; không thể xác định chắc chắn một tài liệu thuộc vòng nộp/bổ sung nào.
3. `evidence_items` chưa có FK tới `attp_dossier_documents`; provenance tới file gốc/trang/vị trí chưa được bảo đảm bằng khóa dữ liệu.
4. Checklist tiếp nhận chưa nối với mã tiêu chí/phiên bản tiêu chí của lượt đánh giá.
5. Có `products` và `batches` tổng quát, nhưng chưa thấy thực thể ProductSKU/ProductVersion/ProcessStep chuyên biệt đủ để biểu diễn đầy đủ công đoạn sản xuất chế biến muối.
6. Chưa thấy cờ dữ liệu `SIMULATED/REAL` được bảo vệ xuyên suốt ở schema và API.
7. Audit trail chưa được chứng minh ghi đầy đủ actor, role, action, reason, thời điểm và tham chiếu trước/sau.

### 7.5. Tác động của lỗi RLS helper đối với mapping

- 59 policy public trong cụm dữ liệu đánh giá gọi `public.has_app_role(text[])`, nhưng catalog hiện tại không cấp EXECUTE cho `authenticated`. Các truy vấn authenticated vào những bảng này có thể bị chặn khi policy được đánh giá.
- Các policy của cụm `attp_*` đang kiểm tra `auth.uid()`, `app_users`, `user_roles` và quan hệ hồ sơ cha; không phụ thuộc helper này. Vì vậy không suy ra luồng tiếp nhận hồ sơ hiện tại bị lỗi chỉ từ phát hiện helper.
- Khi nối cụm `attp_*` với cụm `cases/assessment_*`, phải xử lý helper, quyền ghi, RPC, phân công hồ sơ và kiểm thử bằng JWT/role thật trước khi đưa vào sử dụng.

### 7.6. Kết luận cập nhật và bước tiếp theo

- Báo cáo mapping hiện tại đã có cả khảo sát logic và bằng chứng catalog; không tạo báo cáo mapping thứ hai.
- Auth và lưu hồ sơ đã được tích hợp trong mã V2, nhưng kết quả thẩm định chưa được lưu/liên kết với mô hình đánh giá.
- Chưa có mapping vật lý được phê duyệt cho quan hệ dossier–case–document–evidence–criterion.
- Chưa xác minh Vercel Preview trỏ đúng Supabase project; chưa kiểm thử runtime theo JWT/role; chưa xác nhận môi trường SIMULATED cô lập.
- Không thực hiện migration, sửa policy, sửa function, nạp dữ liệu hoặc thay đổi Storage.

**Kiến nghị tiếp theo:** hoàn thiện ngay trên báo cáo hiện có một bản mapping logic-vật lý có cardinality, khóa chính/ngoại, vòng đời phiên bản, provenance bằng chứng, phân công và ranh giới SIMULATED/REAL. Chỉ lập SQL review sau khi chủ nghiệp vụ xác nhận quy tắc một hồ sơ–một case hay một hồ sơ–nhiều case; không tự chọn cardinality và không thay đổi schema trong bước mapping.


### 7.7. Dữ liệu hiện có trong Supabase DEV tại thời điểm kiểm tra

Truy vấn COUNT chỉ đọc ngày 04/12/2026 cho kết quả:

| Bảng | Số bản ghi |
|---|---:|
| `attp_dossiers` | 1 |
| `attp_dossier_documents` | 7 |
| `attp_dossier_checklist_items` | 7 |
| `attp_dossier_document_links` | 0 |
| `cases` | 2 |
| `case_versions` | 2 |
| `assessment_runs` | 2 |
| `assessment_questions` | 8 |
| `findings` | 10 |
| `evidence_items` | 2 |
| `rules` / `rule_versions` | 2 / 2 |
| `storage_factor_assessments` | 9 |
| `audit_events` | 10 |

Ý nghĩa:
- 7 tài liệu hiện có chưa có bản ghi liên kết với 7 checklist item trong `attp_dossier_document_links`; đây là khoảng trống dữ liệu của hồ sơ DEV tại thời điểm truy vấn, không chứng minh chức năng liên kết không tồn tại trong UI.
- Đặc tả BB2.6 có 89 tiêu chí, nhưng catalog/dữ liệu hiện tại chỉ có 8 `assessment_questions`, 2 `rules` và 2 `rule_versions`. Chưa có bằng chứng 89 tiêu chí BB2.6 đã được cấu hình, nạp và gắn phiên bản vào hệ thống dữ liệu. Không được coi tài liệu 89 tiêu chí là cấu hình chạy thật.
- 9 `storage_factor_assessments` thuộc mô hình đánh giá yếu tố bảo quản đã có seed/backfill cho kịch bản Goldfruit; không tự quy đổi thành 89 tiêu chí sản xuất chế biến muối.
- `audit_events` có 10 dòng nhưng cấu trúc hiện tại không có cột actor chuyên biệt; số dòng không chứng minh mọi thao tác người dùng đã được ghi nhận.
- Các số liệu là snapshot của Supabase DEV, không phải số liệu hồ sơ thật hoặc Production.


### 7.8. Cardinality và mô hình liên kết logic đề xuất — DỰ THẢO, CHƯA KHÓA

Để tránh hai mô hình hồ sơ chạy song song, đề xuất dùng giả định nghiệp vụ sau làm phương án cơ sở để phản biện:

| Quan hệ | Cardinality đề xuất | Giải thích và điều kiện |
|---|---|---|
| Cơ sở hoạt động → hồ sơ | 1:N | Một cơ sở có thể phát sinh nhiều hồ sơ ở các lần đề nghị/thủ tục khác nhau; phải giữ ảnh chụp thông tin cơ sở tại thời điểm từng hồ sơ |
| `attp_dossier` → `case` | 1:1 trong V1 | Một hồ sơ tiếp nhận cho một thủ tục/một chu kỳ thẩm định có một case nghiệp vụ. Chỉ áp dụng nếu quy trình nội bộ xác nhận hồ sơ không tách thành nhiều case độc lập |
| `case` → `case_version` | 1:N | Lần nộp ban đầu, bổ sung hoặc nộp lại là các phiên bản của cùng một hồ sơ/case; không ghi đè phiên bản đã tiếp nhận |
| `case_version` → `assessment_run` | 1:N | Có thể có nhiều lượt thẩm định/đánh giá trên cùng phiên bản; phải lưu người thực hiện, thời điểm, bộ tiêu chí và trạng thái |
| `case_version` → tài liệu được nộp | N:M qua bảng liên kết | Một tệp có thể được dùng làm tài liệu tham chiếu ở nhiều vòng; mỗi vòng nộp phải xác định rõ tài liệu nào được tính là thành phần của phiên bản đó |
| Tài liệu → lần trích xuất/OCR | 1:N | Giữ nguyên file gốc; mỗi lần OCR/parse là một phiên bản kết quả riêng, có công cụ/phiên bản/thời điểm/confidence |
| Tài liệu/trang → bằng chứng | N:M qua bảng nguồn bằng chứng | Một tài liệu có thể sinh nhiều bằng chứng; một kết luận có thể cần nhiều tài liệu/trang. Phải lưu page range, đoạn trích, hash, phiên bản OCR và người xác nhận |
| `assessment_run` → tiêu chí/câu hỏi | 1:N | Mỗi câu hỏi phải tham chiếu phiên bản tiêu chí đã duyệt; không chỉ lưu question_text tự do |
| Câu hỏi → phát hiện | 1:N | Một tiêu chí có thể có nhiều phát hiện độc lập, thiếu sót hoặc mâu thuẫn |
| Phát hiện → liên kết hỗ trợ | 1:N | Mỗi liên kết nêu loại quan hệ, phạm vi chứng minh và giới hạn; không tự coi có liên kết là đủ bằng chứng |
| Hồ sơ/case → phân công | 1:N lịch sử | Lưu người giao, người nhận, người giao lại, thời điểm, lý do, trạng thái và phạm vi đơn vị; chỉ một phân công hiện hành nếu quy trình yêu cầu |
| Mọi đối tượng nghiệp vụ → audit event | 1:N | Ghi actor, role snapshot, action, object, thời điểm, lý do, request ID và tham chiếu trước/sau; append-only |

**Phân định ba lớp không được nhập làm một:**
1. `attp_dossier_checklist_items`: checklist kiểm tra thành phần hồ sơ tiếp nhận.
2. Danh mục tiêu chí BB2.6 đã được duyệt: tiêu chí thẩm định chuyên môn/pháp lý theo phiên bản.
3. `assessment_questions`: câu hỏi/đơn vị thực thi của một lượt đánh giá cụ thể, sinh từ bộ tiêu chí đã khóa.

Không dùng checklist tiếp nhận thay cho tiêu chí thẩm định; không dùng 8 câu hỏi mẫu hiện có để đại diện cho 89 tiêu chí BB2.6.

**Các thực thể logic cần bổ sung hoặc ánh xạ — chưa chỉ định tên bảng SQL:**
- Quan hệ dossier–case với khóa duy nhất và kiểm soát không liên kết chéo.
- Liên kết tài liệu–case_version để bảo toàn vòng nộp/bổ sung.
- Phiên bản trích xuất/OCR theo trang, có confidence, parser version, người xác nhận và thời điểm.
- Liên kết evidence source tới tài liệu/trang/đoạn trích; không chỉ lưu `source_name` dạng văn bản.
- Liên kết assessment question tới criterion code/version và căn cứ pháp lý đã khóa.
- Bảng/nhật ký phân công hồ sơ; không suy ra phân công từ người tạo.
- Audit event có actor và lịch sử trước/sau.
- Ranh giới SIMULATED/REAL được cưỡng chế ở môi trường/API/Storage. Ưu tiên môi trường Supabase và bucket riêng cho dữ liệu giả lập; không chỉ dựa vào nhãn do client gửi.

**Điều kiện xác nhận cardinality:** phải đối chiếu TTHC 2.001827, quy trình nội bộ và tình huống hồ sơ có nhiều sản phẩm/địa điểm/công đoạn. Nếu một hồ sơ có thể chứa nhiều thủ tục độc lập hoặc cần nhiều case đánh giá độc lập, thay quan hệ 1:1 bằng mô hình liên kết 1:N; không sửa schema trước khi có quyết định nghiệp vụ.

**Khuyến nghị:** dùng `attp_dossiers` làm đầu mối tiếp nhận đang có trong V2; dùng `cases/case_versions/assessment_runs` làm mô hình đánh giá nếu chứng minh được liên kết. Không xóa hoặc hợp nhất hai cụm trong bước đầu. Đây là phương án tương thích ngược ít rủi ro hơn so với viết lại toàn bộ ứng dụng, nhưng vẫn cần phê duyệt mapping và test dữ liệu trước khi lập migration.


### 7.9. Bản đồ logic–vật lý chi tiết — trạng thái hiện có và đích cần đạt

Phần này là mapping thiết kế, không phải lệnh tạo schema. Tên bảng/cột chỉ được ghi khi đã có bằng chứng trong khảo sát. Những khóa chưa được xác minh được ghi rõ là **CHƯA XÁC MINH**, không suy diễn từ quy ước đặt tên.

| Lớp nghiệp vụ | Đối tượng vật lý đang có | Khóa/quan hệ đã xác minh | Quan hệ logic đích | Khoảng trống và nguyên tắc |
|---|---|---|---|---|
| Tài khoản xác thực | Supabase Auth; `app_users`; `user_roles` | V2 xác minh Bearer token với Supabase Auth; truy vấn `app_users` và `user_roles` theo JWT. Đã xác minh `app_users.user_id` là trường hiện có dùng trong liên kết vai trò | Một Auth user có hồ sơ ứng dụng và một hoặc nhiều role theo thiết kế phân quyền | Không đồng nhất Auth user ID, app user ID và role ID. Cần xác minh chính xác PK/UNIQUE/FK và tính duy nhất của `app_users.user_id` trước khi viết join/migration |
| Hồ sơ tiếp nhận | `attp_dossiers` | Có bảng; V2 CRUD trực tiếp bằng JWT. Chưa ghi nhận FK sang `cases` | Một dossier là đầu mối tiếp nhận; có lịch sử trạng thái và phân công | Chưa chốt cột PK, creator, status, facility/business subject và cardinality dossier–case trong quy trình. Phải đọc DDL/catalog từng cột trước SQL review |
| Phiên bản hồ sơ | `cases`, `case_versions` | Có hai bảng; hiện không có FK được xác minh nối `attp_dossiers` với `cases` | Case thuộc dossier; case có nhiều phiên bản nộp; mỗi phiên bản là snapshot không ghi đè | Không coi việc hai bảng cùng tồn tại là bằng chứng đã có quan hệ. Cần quyết định 1:1 hay 1:N dossier–case và định nghĩa phiên bản nộp/bổ sung |
| Tài liệu | `attp_dossier_documents` | V2 lưu metadata, `extracted_text`, trạng thái parse và file path; bucket private `attp-dossiers-private` | Tài liệu gốc thuộc dossier và được đưa vào một hoặc nhiều phiên bản nộp qua quan hệ rõ ràng | Chưa có FK được xác minh tới `case_versions` hoặc `evidence_items`. Cần giữ hash, MIME thực tế, kích thước, tên gốc, storage key, uploader, thời điểm và trạng thái kiểm tra |
| Checklist tiếp nhận | `attp_dossier_checklist_items`, `attp_dossier_document_links` | Hai bảng tồn tại; snapshot có 7 checklist item và 0 document link | Mỗi checklist item có thể được hỗ trợ bởi nhiều tài liệu; tài liệu có thể hỗ trợ nhiều mục | Liên kết đang rỗng trong snapshot DEV. Không suy ra dữ liệu thực tế có liên kết; cần kiểm tra cardinality, khóa và thao tác UI/API |
| OCR/trích xuất | `extracted_text` trong luồng hồ sơ; API parse | Có kết quả trích xuất được ghi trong luồng dossier; chưa xác minh bảng lưu lịch sử OCR theo trang | Một file gốc có nhiều OCR/parse run; mỗi run có nhiều page result và span | Không ghi đè kết quả cũ. Cần lưu parser/model version, ngôn ngữ, page number, bounding box nếu có, confidence, lỗi, thời điểm, người xác nhận |
| Bộ tiêu chí | `rules`, `rule_versions`, `assessment_questions` | Snapshot có 2 rules, 2 rule_versions, 8 assessment_questions | Danh mục tiêu chí BB2.6 được duyệt có version; mỗi assessment run khóa vào một phiên bản; question là instance thực thi của criterion | Chưa có bằng chứng 89 tiêu chí đã nạp. Cần kiểm tra PK/FK/unique và khả năng biểu diễn mã tiêu chí, version, căn cứ, hiệu lực, điều kiện áp dụng, trạng thái |
| Lượt thẩm định | `assessment_runs` | Có bảng và 2 dòng snapshot; chưa được V2 UI/API dossier sử dụng theo rà soát code | Một case_version có nhiều assessment_run; mỗi run dùng đúng phiên bản tiêu chí | Cần snapshot tiêu chí, actor, thời gian, trạng thái, phiên bản engine và dữ liệu đầu vào để tái lập kết quả |
| Bằng chứng | `evidence_items`, `claims`, `supported_facts`, `claim_evidence_links` | Có mô hình tổng quát; snapshot 2 evidence_items; chưa có FK trực tiếp tới `attp_dossier_documents` được xác minh | Evidence source phải truy ngược được file, trang, đoạn trích, OCR run và phiên bản hồ sơ | Cần phân biệt tài liệu, đoạn trích, bằng chứng, nhận định và kết luận. Không coi một tệp là một bằng chứng duy nhất |
| Phát hiện | `findings`, `finding_support_links` và review events | Có bảng; snapshot 10 findings; RPC review hiện khóa và function body không tương thích schema | Một criterion/question có thể phát sinh nhiều finding; finding có một hoặc nhiều support link | Không mở RPC cũ. Thiết kế lại actor/context và liên kết bằng chứng sau khi mapping được duyệt |
| Audit | `audit_events` | Có bảng; snapshot 10 dòng; chưa có actor column chuyên biệt và chưa thấy trigger tự động audit thao tác hồ sơ | Mọi thay đổi quan trọng tạo event append-only có actor, role snapshot, object, action, time, reason, request ID và before/after reference | Cần xác định cơ chế ghi audit ở server-side; không dựa vào client tự gửi actor hoặc before/after |
| Phân công | Chưa xác minh được bảng phân công chuyên biệt trong mapping hiện tại | Không có bằng chứng đủ để kết luận bảng hoặc FK phân công đã tồn tại | Hồ sơ có lịch sử giao/nhận/thu hồi/chuyển người xử lý | Không suy ra phân công từ creator hoặc role. Phải có lịch sử, người giao, người nhận, lý do, thời điểm, trạng thái và phạm vi |
| Dữ liệu sản phẩm/công đoạn | `products`, `batches`, `subjects`, `locations`, `activity_contexts`, `supply_relationships`, `commercial_transactions`, `traceability_links` | Các bảng tổng quát tồn tại theo catalog đã khảo sát | Cơ sở → địa điểm → sản phẩm/SKU và phiên bản → công đoạn → lô → bằng chứng | Chưa đủ căn cứ để khẳng định mô hình hiện có bao phủ SKU có version công thức/nhãn và công đoạn sản xuất chế biến muối. Không tái sử dụng bảng chỉ vì tên gần nghĩa |
| Ranh giới dữ liệu | Chưa xác minh cột/bảng hoặc chính sách cưỡng chế SIMULATED/REAL xuyên suốt | Không có bằng chứng cờ bất biến được kiểm tra ở server và Storage | Dữ liệu giả lập và dữ liệu thật phải tách biệt theo môi trường và quyền truy cập | Nhãn client không phải biện pháp cách ly. Cần kiểm soát tại project, bucket, API, database policy, export và báo cáo |

#### 7.9.1. Quy tắc khóa và liên kết phải giữ

1. Mỗi quan hệ liên hồ sơ phải được kiểm tra bằng khóa cha và phạm vi quyền; không cho phép người dùng tự truyền ID của hồ sơ khác rồi tạo liên kết.
2. Liên kết tài liệu với phiên bản nộp phải có hiệu lực lịch sử. Khi hồ sơ bổ sung, không sửa ngược danh sách tài liệu của phiên bản đã chốt.
3. Tệp gốc là đối tượng bất biến sau khi tiếp nhận. Thay thế tài liệu phải tạo bản ghi/phiên bản mới, lưu quan hệ thay thế và lý do; không ghi đè object storage âm thầm.
4. Mỗi OCR/parse run phải gắn với đúng file hash và phiên bản công cụ. Kết quả OCR không được coi là bản gốc hoặc bằng chứng đã được con người xác nhận.
5. Evidence source phải trỏ được về tài liệu gốc và vị trí cụ thể (trang/đoạn/vùng), đồng thời chỉ ra phiên bản OCR đã sinh ra trích đoạn.
6. Finding phải chỉ ra tiêu chí và phạm vi kết luận. Một finding không có support link không được tự động chuyển thành kết luận có căn cứ.
7. Mọi thao tác xác nhận, bác bỏ, thay đổi trạng thái, giao/nhận hồ sơ và phát hành báo cáo phải có audit event. Không cho phép cập nhật/xóa audit event qua chức năng người dùng thông thường.
8. Các khóa ngoại và ràng buộc UNIQUE phải được thiết kế để ngăn liên kết chéo dossier/case/version, không chỉ kiểm tra ở giao diện.

### 7.10. Vòng đời dữ liệu và provenance

#### 7.10.1. Vòng đời đề xuất

| Đối tượng | Các trạng thái/vòng đời tối thiểu | Quy tắc chuyển trạng thái |
|---|---|---|
| Hồ sơ tiếp nhận | Nháp → Đã tiếp nhận → Đang xử lý → Chờ bổ sung / Đã bổ sung → Đã kết thúc | Chỉ người có thẩm quyền theo quy trình được chuyển trạng thái nghiệp vụ; AI không tự tiếp nhận hoặc kết thúc |
| Phiên bản nộp | Đang lập → Đã nộp → Đã khóa | Sau khi khóa, không sửa nội dung; bổ sung tạo phiên bản tiếp theo |
| Tài liệu | Đã tải lên → Đã kiểm tra tệp → Đã trích xuất / Lỗi trích xuất → Đã xác nhận / Chưa xác nhận | Giữ file gốc; lỗi OCR không đồng nghĩa tài liệu không hợp lệ |
| OCR run | Đang xử lý → Hoàn thành / Hoàn thành một phần / Thất bại → Được xác nhận / Bị thay thế | Không xóa run cũ; run mới không tự động thay run đã được người dùng xác nhận |
| Bằng chứng | Trích xuất tự động → Chờ xác nhận → Đã xác nhận / Bị bác bỏ / Cần bổ sung | Người xác nhận phải có danh tính, vai trò, thời điểm và lý do; lưu nguồn và phạm vi |
| Tiêu chí trong lượt đánh giá | Chưa đánh giá → Có bằng chứng / Thiếu bằng chứng / Mâu thuẫn / Không áp dụng chờ xác nhận / Đã xác minh | Không dùng “không áp dụng” để né tiêu chí; phải có lý do và người xác nhận |
| Lượt thẩm định | Khởi tạo → Đang đánh giá → Chờ rà soát → Đã khóa | Khóa run phải cố định version tiêu chí, tài liệu, evidence và kết quả tại thời điểm đó |
| Báo cáo | Bản dự thảo → Đã rà soát → Đã xuất | Báo cáo phải ghi phiên bản hồ sơ, run, tiêu chí và thời điểm tạo; việc xuất báo cáo không phải quyết định hành chính |

Các trạng thái trên là đề xuất nghiệp vụ để thảo luận, không phải danh mục trạng thái đã tồn tại trong database và không được dùng làm enum/migration khi chưa phê duyệt.

#### 7.10.2. Cấu trúc provenance tối thiểu cho một kết luận

Một kết luận/nhận định phải truy ngược được theo chuỗi:

`Kết luận → Finding → Criterion + version → Evidence link → Evidence item → OCR/parse run → File gốc + hash → Dossier + Case version`

Mỗi mắt xích cần tối thiểu:
- Định danh ổn định của đối tượng.
- Quan hệ tới đối tượng cha và kiểm soát không vượt phạm vi hồ sơ.
- Phiên bản/hiệu lực nếu đối tượng có thể thay đổi.
- Người tạo hoặc hệ thống tạo; người xác nhận nếu cần xác nhận con người.
- Thời điểm tạo và thời điểm xác nhận.
- Nguồn dữ liệu, vị trí trích dẫn và lý do sử dụng.
- Trạng thái và lịch sử thay đổi.

Không được chấp nhận một kết luận chỉ có câu chữ do AI sinh mà không truy được tiêu chí, bằng chứng và tài liệu nguồn.

### 7.11. Ma trận phân quyền và phân công — yêu cầu thiết kế, chưa phải policy

| Chủ thể | Xem hồ sơ | Tạo/sửa hồ sơ nháp | Thẩm định | Giao/nhận hồ sơ | Xác nhận bằng chứng | Khóa lượt đánh giá |
|---|---|---|---|---|---|---|
| Công chức được giao | Hồ sơ được giao và phạm vi được phép | Theo trạng thái và quy trình | Thực hiện đánh giá, ghi nhận phát hiện | Nhận/chuyển theo quyền được giao | Xác nhận nội dung do mình kiểm tra theo quy trình | Chỉ khi quy trình/ủy quyền cho phép |
| Công chức không được giao | Không mặc định được xem; chỉ khi có quyền phối hợp rõ ràng | Không | Không | Không | Không | Không |
| Lãnh đạo | Xem hồ sơ thuộc phạm vi quản lý | Không mặc định sửa nội dung nghiệp vụ | Rà soát/cho ý kiến theo thẩm quyền | Phân công/điều chỉnh phân công | Không tự xác nhận thay người kiểm tra nguồn nếu không có căn cứ | Theo quy trình và thẩm quyền |
| Quản trị hệ thống | Quyền kỹ thuật tối thiểu cần thiết; không mặc định quyền quyết định nghiệp vụ | Không mặc định | Không | Không mặc định | Không | Không |
| AI/dịch vụ tự động | Chỉ dữ liệu được cấp trong tác vụ | Không tự tạo hồ sơ chính thức | Đề xuất trích xuất/đối chiếu/phát hiện | Không | Không | Không |

**Điểm kiểm soát bắt buộc:**
- Role trả lời người dùng thuộc nhóm chức năng nào; assignment trả lời người đó được xử lý hồ sơ cụ thể nào. Hai khái niệm không thay thế nhau.
- Khi thu hồi vai trò hoặc phân công, quyền truy cập phải mất hiệu lực theo chính sách đã chốt; không giữ quyền chỉ vì user từng là creator.
- Lãnh đạo có quyền xem/điều phối không đồng nghĩa có quyền sửa bằng chứng gốc hoặc xác nhận thay công chức.
- Quản trị kỹ thuật không đồng nghĩa thẩm quyền chuyên môn.
- Không để người lập và người duyệt cùng một thao tác nếu quy trình nội bộ yêu cầu tách nhiệm vụ.
- Các quyền trên là ma trận mục tiêu. Trước khi cấu hình RLS/API phải đối chiếu quy chế làm việc, quyết định phân công và thẩm quyền hiện hành.

### 7.12. Ranh giới SIMULATED/REAL và chống nhiễm dữ liệu

**Mục tiêu:** dữ liệu giả lập phục vụ phát triển/kiểm thử không được đọc nhầm thành hồ sơ thật; dữ liệu thật không bị ghi bởi test, seed hoặc tài khoản tự động.

| Lớp | Kiểm soát bắt buộc | Bằng chứng nghiệm thu |
|---|---|---|
| Supabase project | Ưu tiên project DEV/SIMULATED tách biệt project REAL/PRODUCTION; không dùng cùng project rồi chỉ gắn nhãn | Project ref, environment mapping và danh sách secrets đã kiểm tra mà không lộ giá trị |
| Storage | Bucket/path và quyền tách riêng; file test không nằm trong bucket hồ sơ thật | Kiểm thử JWT ở cả hai môi trường; chứng minh không đọc/ghi chéo |
| API | Server xác định môi trường từ cấu hình tin cậy; không nhận `data_class` do client tự khai làm căn cứ duy nhất | Test request giả mạo cờ SIMULATED/REAL và thử truy cập chéo |
| Database | Nếu có dùng chung project trong trường hợp đặc biệt, phải có tenant/environment boundary cưỡng chế ở mọi bảng liên quan và mọi FK | RLS test theo JWT và kiểm tra truy vấn chéo; phương án này rủi ro cao hơn tách project |
| Seed/fixture | Tách riêng fixture; có manifest, namespace và cleanup an toàn; cấm seed tự chạy trên REAL | CI kiểm tra biến môi trường và project ref; test xác nhận không chạy fixture trên REAL |
| UI/export | Gắn nhãn rõ dữ liệu giả lập; báo cáo giả lập có watermark; không cho phát hành như kết quả hồ sơ thật | Kiểm thử màn hình, file Word/PDF và API export |
| Audit/monitoring | Ghi nhận môi trường, request ID, actor và nguồn tác vụ | Truy vết được mọi thao tác thử nghiệm và chứng minh không lẫn audit thật |

**Quy tắc cấm:** không dựa vào hidden field, local storage, tên hồ sơ, tiền tố mã hồ sơ hoặc checkbox trên giao diện để bảo vệ dữ liệu thật. Đây chỉ là nhãn hiển thị, không phải ranh giới bảo mật.

### 7.13. Danh mục quyết định còn mở và điều kiện đóng

| Mã | Vấn đề phải quyết định/xác minh | Bằng chứng cần có | Điều kiện đóng |
|---|---|---|---|
| MAP-01 | Một dossier tương ứng một case hay nhiều case | Quy trình TTHC, quy trình nội bộ, ví dụ hồ sơ nhiều sản phẩm/địa điểm/công đoạn | Chủ nghiệp vụ phê duyệt cardinality và tình huống ngoại lệ |
| MAP-02 | PK/FK thực tế của các bảng dossier/case/version/document/evidence | DDL/catalog đầy đủ gồm constraint definition, không chỉ số lượng | Bảng mapping từng cột có nguồn và xác minh |
| MAP-03 | Tài liệu thuộc phiên bản nộp nào | Quy trình tiếp nhận/bổ sung và cách xử lý tệp thay thế | Chốt quy tắc versioning và liên kết tài liệu |
| MAP-04 | Bộ tiêu chí BB2.6 89 tiêu chí | Danh mục có mã, nội dung, căn cứ, điều kiện áp dụng, phiên bản, trạng thái phê duyệt | 89/89 tiêu chí được đối chiếu và có người có thẩm quyền duyệt; cấu hình runtime được test |
| MAP-05 | Bảng rules/rule_versions có đủ biểu diễn tiêu chí hay cần criterion catalog | DDL, dữ liệu hiện tại, quan hệ FK và khả năng versioning | Chứng minh bằng mapping một số tiêu chí đại diện và kiểm thử version |
| MAP-06 | Phân công và thu hồi quyền hồ sơ | Quy chế/quyết định phân công; schema assignment; RLS/API | Có test truy cập theo creator, assignee, non-assignee, leader, role revoked |
| MAP-07 | Audit trail | Thiết kế event, actor context, before/after, request ID | Chứng minh event phát sinh server-side và không thể sửa/xóa bởi người dùng thường |
| MAP-08 | SIMULATED/REAL | Sơ đồ môi trường, project ref, bucket, secrets, CI và export | Có test chống đọc/ghi chéo và cấm seed trên REAL |
| MAP-09 | Helper/RPC/ACL | DDL/function body, grants, policy expressions, test bằng JWT thật | Có security review và test pass theo từng role; không cấp quyền chỉ để hết lỗi |
| MAP-10 | Báo cáo thẩm định và human-gate | Quy trình ký/duyệt/phát hành và mẫu báo cáo được duyệt | AI chỉ đề xuất; người có thẩm quyền xác nhận; báo cáo truy ngược được bằng chứng |

### 7.14. Kết luận thiết kế sau vòng mapping này

1. **Chưa đủ cơ sở viết migration.** Tên bảng đã biết nhưng PK/FK và biểu thức ràng buộc của từng quan hệ chưa được lập thành bản đồ cột–cột hoàn chỉnh.
2. **Không hợp nhất hai cụm bằng suy đoán.** Giữ `attp_dossiers` làm đầu mối tiếp nhận hiện có; `cases/case_versions/assessment_runs` là ứng viên mô hình đánh giá, nhưng chỉ nối sau khi quyết định MAP-01 và MAP-02 được đóng.
3. **Không dùng 8 assessment_questions làm đại diện 89 tiêu chí.** Phải hoàn thiện danh mục tiêu chí có mã/version/căn cứ và kiểm tra cấu hình runtime.
4. **Không mở quyền RLS/RPC để khắc phục lỗi trước khi thiết kế lại.** Đặc biệt helper `has_app_role`, RPC review bằng chứng và các hàm ghi trạng thái phải qua test JWT/role.
5. **Không coi audit_events hiện có là audit trail hoàn chỉnh.** Cần thiết kế event server-side và kiểm tra tính toàn vẹn.
6. **Không cho dữ liệu giả lập đi chung luồng hồ sơ thật.** Phải chứng minh ranh giới môi trường/API/Storage/seed/export trước khi chạy test tích hợp có ghi.
7. **Bước kế tiếp hợp lý:** thực hiện một lượt đọc-only chuyên sâu trên DDL/catalog để lập ma trận PK–FK–UNIQUE–CHECK–index–RLS theo từng bảng, sau đó trình chủ nghiệp vụ chốt MAP-01, MAP-04, MAP-06 và MAP-08. Chỉ lập SQL review sau khi các quyết định này được chốt; không chạy SQL thay đổi dữ liệu/schema.


### 7.15. Xác minh PK/FK/UNIQUE và RLS trực tiếp từ catalog DEV — 04/12/2026

**Nguồn:** Supabase project DEV `nresxqsvdhzqoetsvhhr`, trạng thái `ACTIVE_HEALTHY`; truy vấn chỉ đọc `information_schema.columns`, `pg_constraint` và `pg_policies`. Không thay đổi dữ liệu, schema, grants hoặc policy.

#### 7.15.1. Các khóa và quan hệ vật lý đã xác minh

| Quan hệ vật lý | Khóa/constraint thực tế | Nhận định |
|---|---|---|
| `app_users` → `auth.users` | PK `app_users(user_id)`; FK `user_id → auth.users(id)` ON DELETE CASCADE | `user_id` chính là Auth user UUID; không tồn tại `app_users.id` trong schema hiện tại |
| `user_roles` → `app_users` | PK kép `(user_id, role_code)`; FK `user_id → app_users(user_id)` ON DELETE CASCADE; CHECK role_code thuộc CONG_CHUC/LANH_DAO/QUAN_TRI | Một người có thể có nhiều role; code phải dùng đúng `user_id`, không dùng cột giả định `app_users.id` |
| `attp_dossiers` | PK `id`; UNIQUE `code`; FK `created_by → auth.users(id)` | Hồ sơ tiếp nhận hiện có creator trực tiếp là Auth user |
| `attp_dossier_documents` → `attp_dossiers` | PK `id`; FK `dossier_id → attp_dossiers(id)`; UNIQUE `(id, dossier_id)`; UNIQUE `storage_path`; FK `created_by → auth.users(id)` | Tài liệu có định danh và khóa ghép phục vụ ràng buộc cùng dossier |
| `attp_dossier_checklist_items` → `attp_dossiers` | PK `id`; FK `dossier_id → attp_dossiers(id)`; UNIQUE `(id, dossier_id)`; FK `created_by → auth.users(id)` | Checklist có khóa ghép cùng dossier |
| `attp_dossier_document_links` | PK kép `(checklist_item_id, document_id)`; FK kép `(checklist_item_id, dossier_id) → checklist(id, dossier_id)`; FK kép `(document_id, dossier_id) → document(id, dossier_id)`; FK `dossier_id → dossier(id)` | **Đã có kiểm soát vật lý chống nối checklist item và document thuộc hai dossier khác nhau.** Đây là thiết kế tốt, cần giữ nguyên nguyên tắc này |
| `cases` → `case_versions` | `cases.id` PK; `case_code` UNIQUE; `case_versions.id` PK; FK `case_versions.case_id → cases.id`; UNIQUE `(case_id, version_no)` | Quan hệ case 1:N phiên bản đã được cưỡng chế; version_no không trùng trong cùng case |
| `assessment_runs` → `case_versions` | PK `assessment_runs.id`; FK `case_version_id → case_versions.id`; UNIQUE `run_code` | Lượt đánh giá đã gắn trực tiếp vào phiên bản case |
| `assessment_questions` → `assessment_runs` | PK `id`; FK `assessment_run_id → assessment_runs.id`; UNIQUE `(assessment_run_id, question_code)` | Câu hỏi thuộc một lượt đánh giá; chưa có FK trực tiếp đến `rules` hoặc `rule_versions` |
| `findings` → `assessment_questions` | PK `id`; FK `assessment_question_id → assessment_questions(id)` | Phát hiện gắn với câu hỏi; không gắn trực tiếp với criterion version |
| `evidence_items` → `case_versions` | PK `id`; FK `case_version_id → case_versions(id)` | Evidence được giới hạn ở case_version, nhưng chưa có FK tới tệp gốc `attp_dossier_documents` |
| `claims` → `case_versions` | PK `id`; FK `case_version_id → case_versions(id)` | Claim được giới hạn theo phiên bản hồ sơ |
| `supported_facts` → `case_versions` và `claims` | PK `id`; FK `case_version_id → case_versions(id)`; FK `claim_id → claims(id)` | Có thể truy về claim và version; cần kiểm tra tính nhất quán hai khóa cùng thuộc một version ở tầng constraint/policy |
| `finding_support_links` | PK `id`; FK finding/evidence/claim/supported_fact/method_version/rule_version; CHECK ít nhất một nguồn được cung cấp; các FK nguồn chính dùng ON DELETE RESTRICT | Có cấu trúc liên kết phát hiện–nguồn hỗ trợ; chưa tự bảo đảm mọi nguồn cùng case_version nếu không có ràng buộc/policy bổ sung |
| `finding_support_link_review_events` | PK `id`; FK tới finding_support_link; FK `reviewer_user_id → auth.users(id)`; CHECK decision/reason/scope/limitation/role | Có cấu trúc sự kiện review; chưa xác nhận event được ghi tự động bởi server hoặc RPC hoạt động |
| `rules` và `rule_versions` | `rules.id` PK, `rule_code` UNIQUE; `rule_versions.id` PK, FK `rule_id → rules.id`, UNIQUE `(rule_id, version_no)` | Có mô hình version hóa rule; nhưng assessment question chưa được FK tới rule_version |
| `audit_events` | PK `id` kiểu bigint; các cột `entity_type`, `entity_id`, `action`, `detail`, `created_at` | Chưa có cột actor chuyên biệt; `entity_id` nullable; không có FK đa hình đến mọi bảng nghiệp vụ |

#### 7.15.2. Hiệu chỉnh quan trọng so với dự thảo mapping trước

1. Quan hệ `case → case_version → assessment_run → assessment_question → finding` **đã có FK vật lý** và UNIQUE phù hợp ở các mắt xích đã nêu. Khoảng trống không phải là thiếu toàn bộ chuỗi đánh giá; khoảng trống là chuỗi này chưa được nối với dossier/document và chưa được V2 UI/API sử dụng trong luồng dossier.
2. `attp_dossier_document_links` không phải bảng liên kết lỏng: hai FK ghép đều mang `dossier_id`, do đó ngăn document/checklist thuộc dossier khác nhau. Tuy nhiên bảng này chỉ liên kết tài liệu với checklist tiếp nhận, không liên kết tài liệu với case_version/evidence.
3. `evidence_items` đã có `case_version_id`; vì vậy evidence được giới hạn theo phiên bản case. Nhưng `source_name` chỉ là text và không thay thế FK tới file gốc, hash, trang, đoạn trích hoặc OCR run.
4. `assessment_questions` có `question_code`, `question_text_vi`, `question_type`, `status`; không có cột `rule_version_id` hoặc criterion code/version được ràng buộc FK. Trong khi đó `finding_support_links` có `rule_version_id` tùy chọn. Do vậy có thể gắn một finding với rule version ở support link, nhưng chưa có cơ chế cưỡng chế mọi question thuộc đúng bộ tiêu chí đã khóa.
5. `app_users` không có `id`, `auth_user_id`; PK là `user_id` và FK trực tiếp tới `auth.users(id)`. Đây là bằng chứng bổ sung xác nhận function cũ tham chiếu `app_users.id/auth_user_id` không tương thích schema.
6. `audit_events` không có actor field trong catalog đã đọc; không thể dùng số lượng dòng audit để chứng minh trách nhiệm cá nhân.

#### 7.15.3. Quan sát RLS theo policy expression

| Bảng/nhóm | Policy hiện tại quan sát được | Rủi ro/điều kiện |
|---|---|---|
| `app_users`, `user_roles` | SELECT self theo `auth.uid()` | Phù hợp làm nền tảng đọc hồ sơ người dùng/role của chính mình; vẫn cần kiểm thử JWT |
| `attp_dossiers` | SELECT/UPDATE: tài khoản active và (creator hoặc role LANH_DAO/QUAN_TRI); INSERT: active và có role hợp lệ | Creator vẫn có nhánh truy cập nếu còn active, kể cả không còn role CONG_CHUC; phải quyết định có chủ ý hay không. Lãnh đạo/quản trị có thể xem/sửa hồ sơ rộng hơn creator |
| `attp_dossier_documents`, checklist, links | SELECT thông qua parent dossier; insert/update/delete một số bảng yêu cầu `created_by = auth.uid()` và parent dossier tồn tại | Quyền child không hoàn toàn đồng nghĩa quyền assignment. Cần test khi creator bị thu hồi vai trò, leader xem hồ sơ người khác, và người được giao không phải creator |
| `attp_dossier_document_links` | Có DELETE policy cho người tạo | Việc xóa liên kết checklist là xóa quan hệ, không phải xóa file; cần ghi audit để giữ lịch sử ai bỏ liên kết và vì sao |
| `cases`, `case_versions`, `assessment_runs`, `assessment_questions`, `evidence_items`, `claims`, `supported_facts`, `findings` | Các policy đọc dùng `has_app_role(text[])` | Catalog trước đó xác nhận authenticated không có EXECUTE helper; đây vẫn là blocker cần xử lý trước khi dùng các bảng qua JWT |
| `finding_support_links` | SELECT và INSERT dùng helper; INSERT thêm kiểm tra trạng thái NEEDS_REVIEW, scope/limitation và tính cùng case_version qua join | Không thể mở luồng insert bằng cách chỉ cấp EXECUTE helper; cần test logic cùng version, quyền và nguồn bằng chứng |
| `audit_events` | SELECT dùng helper cho LANH_DAO/QUAN_TRI | Chưa thấy policy insert cho authenticated; cần xác định audit ghi qua backend/service role hay cơ chế khác và xác minh actor |

Lưu ý: bảng trên phản ánh policy expression được truy vấn từ catalog. Chưa chạy test bằng JWT thật, chưa kiểm tra mọi quyền table-level/sequence/function và chưa mô phỏng thu hồi role. Vì vậy đây chưa phải kết quả nghiệm thu RLS.

#### 7.15.4. Các rủi ro mới được định danh

- **RLS creator vs assignment:** RLS dossier đang cấp nhánh creator, không dựa trên bảng phân công. Nếu nghiệp vụ yêu cầu thu hồi quyền khi chuyển công chức hoặc thay đổi người xử lý, policy hiện tại chưa thể hiện đầy đủ semantics đó.
- **Quyền lãnh đạo/quản trị trên dossier:** policy cho phép LANH_DAO/QUAN_TRI xem và update dossier khi tài khoản active. Cần xác nhận ranh giới quản lý theo đơn vị/phạm vi, tránh hiểu role toàn cục là quyền mọi hồ sơ.
- **Child-table authorization:** document/checklist/link dựa trên parent visibility và created_by. Cần xác minh người được giao hồ sơ nhưng không phải creator có thể thao tác hay không; không được tự mở rộng quyền child.
- **Version provenance:** bảng evidence và claim gắn case_version, nhưng nguồn tệp hồ sơ không có FK. Đây là khoảng trống truy nguyên trọng yếu.
- **Criterion governance:** question không khóa criterion version; run cũng chưa cho thấy cột snapshot/version bộ tiêu chí trong schema được kiểm tra. Không thể tái lập chắc chắn bộ tiêu chí đã áp dụng chỉ từ question text.
- **Audit actor:** audit_events chưa có actor chuyên biệt; cần xác định có actor trong JSON detail hay không và kiểm tra bằng dữ liệu/logic ghi thực tế, không coi JSON tự do là kiểm soát toàn vẹn.

**Kết luận cập nhật:** catalog DEV cho thấy phần lõi case/version/assessment/evidence/finding có cấu trúc FK tốt hơn so với suy đoán ban đầu; vấn đề trung tâm là thiếu cầu nối với dossier/tài liệu gốc, thiếu liên kết bắt buộc question–criterion version, thiếu provenance OCR và thiếu kiểm soát assignment/audit đầy đủ. Không sửa schema hoặc policy trong bước này.
