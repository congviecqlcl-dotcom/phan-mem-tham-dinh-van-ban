# CHANGELOG — BỘ NHỚ DOCUGUARD AI

Mỗi thay đổi thêm lên đầu, không xóa lịch sử. Hiệu chỉnh sai sót bằng mục mới.

## 2026-12-04 — Khởi tạo bộ nhớ hợp nhất
- Tạo nhánh project-governance/master-record từ safety-review/attp-audit-hardening.
- Tạo MASTER-PROJECT-RECORD.md; commit 8481a2e761dbd9fc6b697b29289dccd35a7bad45; fetch lại xác minh.
- Tạo DOCUGUARD-MASTER-MEMORY.md, SOURCE-CHAT-ARCHIVE-INDEX.md, PROJECT-LEDGER.md, CHAT-SESSION-UPDATE-PROTOCOL.md.
- Khôi phục được bản ghi/tóm tắt một phần ATTP.1–.9; chưa có transcript toàn văn của chín trang. Không tuyên bố đã archive toàn bộ.
- Ghi nhận các nhánh GitHub nhìn thấy ngày 04/12/2026; cần xác minh HEAD và ancestry từng nhánh.
- Chưa sửa runtime, DB, RLS, secrets, Vercel Production; chưa merge main.
- Việc tiếp theo: tìm transcript gốc; đối chiếu từng tài liệu BB2.6, code, PR, CI, Preview; cập nhật ledger bằng bằng chứng.


## 2026-12-04 — Liên kết và xác minh bộ nhớ
- DOCUGUARD-MASTER-MEMORY.md: commit 4be65c0240662ed8fc9a173d8d214884c8482fcc.
- SOURCE-CHAT-ARCHIVE-INDEX.md: commit d467d30aa0e4a297f4324bbd2a4afa3ba7a355ed.
- PROJECT-LEDGER.md: commit 28068028c79e5d40d8b85eac48c3fe0b7e9677c7.
- CHAT-SESSION-UPDATE-PROTOCOL.md: commit 9060957ec9bf2b609b4c28f4264d2a511a4e9616.
- CHANGELOG.md: commit khởi tạo 8e58b3f123f49150e030dc090d5cdecf49fa51b7.
- MASTER-PROJECT-RECORD.md được cập nhật để liên kết các tài liệu bộ nhớ.
- Đã fetch lại cả năm tài liệu và master record từ nhánh project-governance/master-record; xác nhận nội dung đọc được. Đây là xác minh lưu trữ, không phải kiểm thử phần mềm.


## 2026-12-04 — Rà soát khoảng cách BB2.6 giữa đặc tả và runtime

- Tạo `docs/governance/BB2.6-RUNTIME-GAP-ASSESSMENT-2026-12-04.md`; commit tạo báo cáo: `1d583fa56172d4ebc47ac6389124e671defe64c8`.
- Đếm trực tiếp 89 mã BB26 duy nhất trong đặc tả: nhóm 1–6 lần lượt 18/13/13/17/15/13; tài liệu cũng có 18 SOP và 60 tình huống BB26-T01..T60.
- Đối chiếu tĩnh các tệp runtime V2: auditEngine có 12 heuristic rules; server.ts dùng prompt Gemini rà soát văn bản tổng quát; DocumentAuditor gọi audit theo từng tài liệu; types chưa thể hiện provenance/criterion version đầy đủ.
- Không tìm thấy mã BB26/SIM-TEST trong các tệp runtime đã kiểm tra; BB2.6 docs không có ở đường dẫn tương ứng trên V2/main. Kết luận giới hạn trong phạm vi tệp/nhánh được khảo sát, không khẳng định toàn repo.
- 10 SIM-TEST vẫn NOT_RUN theo tài liệu; không chạy test, không kết nối Supabase, không sửa runtime/schema/RLS/secrets/Vercel/Production.
- Cập nhật PROJECT-LEDGER L-031..L-035. Bước tiếp theo: kiểm kê toàn cây mã nguồn và lập ma trận 89 tiêu chí trước khi đề xuất thay đổi.

## 2026-12-04 — Kiểm kê toàn cây mã nguồn V2 và đính chính báo cáo BB2.6

- Kiểm kê cây Git tree V2 tại commit `c762693f30e7fccb3486a3741829aad0814c5373`: 55 tệp, không bị truncated. Đối chiếu thêm nhánh review (81 tệp), ATTP dossier v1 (44 tệp), OCR integration (44 tệp), main (24 tệp).
- Phát hiện và đọc toàn bộ `src/components/AttpDossierReview.tsx`: đã có phân hệ tạo/quản lý hồ sơ, upload private bucket, trích xuất, OCR scan có xác nhận, checklist và gắn tài liệu thủ công.
- Đính chính: lượt rà soát đầu chỉ kiểm tra DocumentAuditor nên chưa đầy đủ. AttpDossierReview không gọi audit-document/batch-audit hoặc rule engine; luồng chứng minh được hiện tại là quản lý hồ sơ/tài liệu, chưa phải thẩm định BB2.6 end-to-end.
- Đọc kiến trúc 00–03, 05–08; phân biệt rõ tài liệu kiến trúc đích với runtime. Registry pháp lý JSON tự ghi DRAFT_NOT_LEGAL_AUTHORITY.
- Bổ sung mục 10 vào báo cáo `BB2.6-RUNTIME-GAP-ASSESSMENT-2026-12-04.md`; commit đính chính báo cáo: `7617c81b6806fee297172f88993ef6208a3d4665`.
- Cập nhật PROJECT-LEDGER L-036..L-041. Không chạy test, không kết nối Supabase, không thay đổi code/schema/RLS/secrets/Production.

## 2026-12-04 — Tạo ma trận đối chiếu 89 tiêu chí BB2.6

- Tạo `docs/governance/BB2.6-89-CRITERIA-RUNTIME-CROSSWALK-DRAFT.md`, commit `50ca3b8fcdd2d3599e8558f8bdae34fc53df0cc0`.
- Đối chiếu tự động số lượng dòng từ hai nguồn gốc: programmable criteria 89/89; line-by-line crosswalk 89/89; xác minh file mới sau tạo có 89 mã duy nhất, phân bổ 18/13/13/17/15/13.
- Mỗi dòng ghi mã, tiêu chí, dấu vết mẫu/hướng dẫn, phân loại yêu cầu gốc/phân rã, điều khoản tham chiếu theo nhóm mẫu, phương pháp/bằng chứng sơ bộ và trạng thái runtime/test.
- Ma trận ghi rõ căn cứ mẫu chưa thay thế xác minh hiệu lực; các ngưỡng muối/i-ốt/kim loại nặng/nước/phụ gia/bao bì/nhãn chưa khóa thì không cấu hình.
- Cập nhật PROJECT-LEDGER L-042..L-044. Chưa cấu hình rule, chưa chạy test, chưa sửa runtime/schema.
## 2026-12-04 — BB2.6 applicability and verification matrix
- Added `docs/governance/BB2.6-APPLICABILITY-AND-VERIFICATION-METHOD-MATRIX-DRAFT.md` (89 unique criteria; 6 groups: 18/13/13/17/15/13).
- Source snapshots: programmable criteria SHA `01246c7f379b61daca68997c2159f38249261979`; line-by-line crosswalk SHA `8701c0ee19a408d7b0b201b9040a7f528e96dd4c`.
- Verified fetched artifact: 49,351 characters; 89 unique criterion IDs; blob SHA `2a5f9b963d75245daf11ab8a2675337e8f9c334a`.
- Draft only: applicability/method suggestions require expert and competent-officer validation; no legal lock, runtime configuration, database, deployment, or Production changes.


## 2026-12-04 — BB2.6 reference answers and adjudication draft
- Added `docs/governance/BB2.6-GOLD-STANDARD-ANNOTATION-AND-ADJUDICATION-DRAFT.md` for all 10 existing SIM-TEST cases.
- Includes expected safe response, evidence gaps, prohibited conclusions, preliminary criterion references, expert adjudication workflow, blind AI-vs-officer comparison, and measurement definitions.
- Verified artifact: 10/10 cases; 22,181 characters; blob SHA `681be448b5c75961503ea142e2b4c7bacccd127c`.
- Status remains DRAFT_REFERENCE: no expert sign-off, no test execution, no runtime/database/deployment changes.


## 2026-12-04 — SIM-BB2.6-002 synthetic evidence pack
- Added 12 files under `docs/test-fixtures/SIM-BB2.6-002/`: manifest, facility profile, labels, process, formulas/specifications, raw materials, production/traceability, simulated lab report, water/sanitation, packaging/outsourcing, and evaluator-only answer key.
- All 12 files were fetched back and verified to contain the SIMULATED label.
- Deliberate gaps/conflicts cover product identity, formula/version, iodine compound, raw-material linkage, lab sample identity, water applicability, outsourced processing, packaging evidence, and traceability.
- Not a legal/technical benchmark; no legal limits invented; no real facility data; no app/runtime test, PDF OCR benchmark, or expert adjudication performed.
- Keep evaluator-only answer key separate from blind test input.


## 2026-12-04 — PDF photo OCR hybrid pipeline
- Created branch `feature/pdf-photo-ocr-hybrid` and draft PR #9 to `feature/docuguard-v2-hardening` (not main; not merged).
- Existing OCR path was partial: OCR ran only when whole PDF had no text layer; mixed PDFs could skip image-only pages. Dossier intake only OCR'd on parser HTTP 422.
- Updated PDF processing to inspect every page, extract meaningful text layers and OCR sparse/image-only pages in Vietnamese; preserve page order and source metadata.
- Updated dossier intake and DocumentAuditor; added routing unit tests and technical design note.
- GitHub Actions run 47312015343: TypeScript check, unit tests, production build all passed.
- Vercel Preview deployment blocked by daily deployment limit; no browser/runtime verification yet. No Production/Supabase schema/RLS/secrets changes.

