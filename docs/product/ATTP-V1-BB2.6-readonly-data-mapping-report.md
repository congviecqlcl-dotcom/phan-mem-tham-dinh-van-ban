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
