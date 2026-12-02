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
