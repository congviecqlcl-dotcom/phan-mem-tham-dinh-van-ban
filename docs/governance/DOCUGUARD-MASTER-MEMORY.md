# DOCUGUARD AI — BỘ NHỚ TỔNG THỂ

> Tài liệu đọc đầu tiên khi mở phiên chat mới. Bản khởi tạo 04/12/2026 từ bản ghi các phiên ATTP.1–ATTP.9 hiện truy xuất được, hồ sơ điều hành và dấu vết GitHub. Chưa có toàn văn đầy đủ cả chín cuộc trò chuyện; không được gọi đây là bản lưu nguyên văn.

## 1. Mục tiêu và vai trò
DocuGuard AI hỗ trợ công chức thẩm định hồ sơ an toàn thực phẩm (ATTP), giải phóng phần lớn thời gian/công sức khỏi thao tác đọc, rà soát, đối chiếu, tính toán và tổng hợp lặp lại. AI hỗ trợ; công chức kiểm tra, xác minh khi cần, kết luận và chịu trách nhiệm theo thẩm quyền. Phần mềm không tự quyết định cấp/từ chối giấy, không thay thế công chức, không kết luận điều kiện thực tế chỉ từ hồ sơ giấy.

## 2. Năng lực đích
Đọc hiểu PDF/Word/scan/bảng biểu; nhận diện đối tượng, hoạt động, sản phẩm, công đoạn; áp dụng đúng quy định pháp luật theo văn bản, điều khoản, hiệu lực, phạm vi, đối tượng, điều kiện, ngoại lệ và thời điểm; kiểm tra tài liệu có thực sự chứng minh yêu cầu; kiểm tra chữ, số, đơn vị, tỷ lệ, diện tích, công suất, nhân lực, thiết bị, nguyên liệu, thời gian, sản lượng; đối chiếu khoa học chuyên ngành (sinh học, hóa học, vật lý, vi sinh, công nghệ thực phẩm, môi trường, ATTP); phát hiện thiếu sót, mâu thuẫn, phi khoa học, bất hợp lý, dấu hiệu cần xác minh; giải thích bằng chứng → căn cứ → phương pháp → suy luận → nhận định → kiến nghị.

Không biến thành chatbot chỉ viết nhận xét. Không tìm thấy lỗi không đồng nghĩa hồ sơ đạt. Không suy diễn vượt dữ liệu.

## 3. Phân loại kết quả bắt buộc
- Thiếu tài liệu/bằng chứng.
- Có tài liệu nhưng không chứng minh được yêu cầu.
- Mâu thuẫn giữa tài liệu hoặc số liệu.
- Có dấu hiệu cần xác minh.
- Không phù hợp theo căn cứ áp dụng.
- Phù hợp trong phạm vi bằng chứng đã kiểm tra.

Thiếu chứng cứ không tự động là vi phạm. Phân biệt kết luận pháp lý với nhận định khoa học/chuyên môn. Nếu chưa đủ dữ liệu, phải nói rõ thiếu gì và không kết luận thay.

## 4. Phạm vi V1
V1 chỉ tập trung thẩm định hồ sơ; không thẩm định thực địa, không xác nhận cơ sở đủ điều kiện thực tế, không tự ra quyết định hành chính. Hậu kiểm, thanh tra, GIS/mobile, giám sát thực tế, theo dõi lô, thu hồi, tích hợp liên ngành/liên cấp là phạm vi mở rộng, không tự động đưa vào V1.

## 5. Mô hình nghiệp vụ đã xuất hiện
Lịch sử từng đề cập chuỗi mắt xích: sản xuất trồng trọt, chăn nuôi, nuôi trồng, khai thác, thu hoạch, giết mổ, thu mua, sơ chế, chế biến, bảo quản, vận chuyển, phân phối/bán hàng. Mỗi mắt xích phân tích theo địa điểm/đất đai → con người → thiết bị → đầu vào → quy trình → ATTP → năng lực/công suất → tài liệu/bằng chứng → đầu ra. Các khái niệm Condition, Hazard, Claim, Evidence, Rule Engine, Risk Engine, dossier-supported Fact, năng lực/cân đối và Dossier Conclusion Gate đã xuất hiện trong thiết kế lịch sử; cần xác minh thành phần nào còn thuộc V1 và đã được code.

## 6. Pháp luật và tri thức
Các văn bản từng được nhắc: Luật ATTP 55/2010/QH12; Nghị định 15/2018/NĐ-CP; Thông tư 38/2018/TT-BNNPTNT; Thông tư 17/2024/TT-BNNPTNT; VBHN 88/2026/VBHN-TT-BNNMT. Đây là danh sách lịch sử, không phải xác nhận hiệu lực/đầy đủ hiện tại; phải tra cứu văn bản chính thức trước khi áp dụng. Người dùng từng quy định tài liệu bắt đầu bằng “0.” là nguồn pháp lý bắt buộc; phải kiểm kê khi khôi phục repo. Kiến thức khoa học phải có nguồn, điều kiện áp dụng và giới hạn.

## 7. Phục dựng ATTP.1–ATTP.9 hiện có
**ATTP.1–.3:** mục tiêu hỗ trợ công chức; 5 lớp đối chiếu được nhắc trong bản tổng hợp nhưng cần khôi phục tên/trình tự chính xác; phát hiện phải truy xuất tài liệu/trang/nội dung/tiêu chí; thiếu bằng chứng khác với bằng chứng không đáp ứng. Nhánh V1 từng là feature/attp-dossier-review-v1; commit 8b95236 được nhắc; Preview READY ở một mốc; GEMINI_API_KEY có nhưng chưa xác minh hợp lệ; /api/audit-document từng timeout khoảng 300 giây; còn các việc has_app_role, lưu PDF, OCR scan, DB persistence, đối chiếu pháp lý. Không merge Production khi chưa chấp thuận.

**ATTP.4–.6:** V1 chỉ thẩm định hồ sơ; không kết luận thực địa. Định hướng phải xem xét cách thức/hoạt động bảo đảm thực phẩm an toàn, không chỉ danh mục giấy tờ. Lịch sử ghi nhận PR #6 Draft, Preview READY, Supabase DEV cong-chuc-tham-dinh-attp-dev, bucket attp-dossiers-private, dossier ATTP-2026-0001 có 7 PDF, 6 cần OCR; lỗi HTTP 413; Gemini/fallback chưa xác nhận hoàn toàn ở các mốc tương ứng. Commit được nhắc: c21751c, 9dd6f2e, 39c651f, 6f7fb8d6, 74a8bc20, b097ae1; một mốc 06/11 ghi commit tiến từ 984a3da đến b097ae1, có /api/ai-status và phân biệt Gemini/fallback nhưng chưa xác minh Gemini trên Vercel. Cần map từng commit/diff và khôi phục transcript.

**ATTP.7–.9:** trọng tâm BB2.6, 89 tiêu chí, crosswalk, SIM-TEST, decision register, runtime mapping và security review. Đặc tả 89 tiêu chí ở ATTP-V1-BB2.6-programmable-criteria.md, commit d51df1b…; crosswalk vòng 1 chưa khóa/phê duyệt. Dataset giả lập: 1 cơ sở, 3 SKU, 14 nhóm bằng chứng, 10 SIM-TEST; báo cáo 02/12 ghi cả 10 ca CHƯA THỰC THI, không PASS/FAIL; 6 khoảng trống: SKU/evidence, thiếu-mâu thuẫn, cách ly SIMULATED, automated test, audit log, human-gate. DEC-01..DEC-07 chưa được xác nhận phê duyệt hoàn toàn. Nhiệm vụ từng nêu: đối chiếu thiết kế gốc với 47 migrations; xem xét cầu nối attp_* với cases/assessment; nghiệm thu ATTP-SXTT-TEST-001 và ATTP-GOLDFRUIT-2026-001. 47/47 migrations được phục hồi trên nhánh recovery theo commit bcd456638fc49c6f7975e788d1fe97f8274bd754; chỉ xác minh archive, không có nghĩa an toàn để chạy. PR #7 được ghi nhận merge vào feature/docuguard-v2-hardening, commit c762693f30e7fccb3486a3741829aad0814c5373; chưa main/Production. Nhánh safety-review/attp-audit-hardening có tài liệu review, chưa chạy SQL/không sửa runtime theo bản ghi. User nhấn mạnh ưu tiên năng lực đọc hiểu, pháp luật, khoa học, logic, phản biện và giải thích.

## 8. Nhánh GitHub đã được thấy trong truy vấn 04/12/2026
main; feature/attp-dossier-review-v1; feature/docuguard-v2-hardening; feature/admin-role-management-v1; fix/docuguard-v2-ci-build-20261203; docs/project-consolidation-20261118; work/attp-ocr-integration-20261111; recovery/docuguard-original-migrations-20261204; safety-review/attp-audit-hardening; safety-review/legal-rule-warnings; security/supabase-auth-implementation; security/supabase-auth-integration-plan; test/docuguard-auth-runtime-validation; project-governance/master-record. Đây là danh sách theo thời điểm truy vấn, không phải khẳng định branch nào là nguồn sự thật cuối cùng.

## 9. Stack và định danh kỹ thuật đã biết
React 19, TypeScript, Vite 6, Tailwind CSS v4; Node.js/Express; Supabase/PostgreSQL/Storage; Vercel; Gemini. Supabase DEV ref từng ghi nresxqsvdhzqoetsvhhr; Vercel project phan-mem-tham-dinh-van-ban, ID prj_Hr9W88C9hproqcHfYwLS8plQQtRT. Không ghi secrets/API keys/token vào bộ nhớ hoặc GitHub.

## 10. Quy tắc bất biến
- UI tiếng Việt có dấu.
- Không bịa dữ liệu, căn cứ pháp luật, kết quả kiểm thử hoặc trạng thái triển khai.
- Tách rõ ĐỀ XUẤT / ĐÃ CHẤP THUẬN / ĐÃ ĐẶC TẢ / ĐÃ LẬP TRÌNH / ĐÃ KIỂM THỬ / ĐÃ NGHIỆM CHỨNG / ĐÃ PHÊ DUYỆT.
- Không tự ý merge main, Production, sửa DB/RLS/quyền/secrets hoặc chạy SQL có tác động.
- Dữ liệu giả lập phải gắn SIMULATED và cách ly.
- Mọi phát hiện phải truy xuất nguồn, trang/mục, điều khoản, phương pháp và giới hạn.
- Tập trung năng lực thẩm định; auth/security chỉ ưu tiên ở mức cần thiết để bảo vệ dữ liệu và cho phép thử nghiệm.
- Không hỏi lại thông tin đã có bằng chứng.
- Mỗi phiên phải cập nhật memory, ledger, changelog và register liên quan.

## 11. Ưu tiên
1. Khôi phục transcript ATTP.1–.9 và lưu nguyên bản nếu truy xuất được.
2. Kiểm kê 89 tiêu chí, crosswalk, DEC-01..07, 10 SIM-TEST.
3. Đối chiếu đặc tả với runtime code/prompts/services/DB/UI.
4. Xây dựng benchmark AI–công chức có gold-standard, blind evaluation và adjudication.
5. Chọn lát cắt end-to-end: hồ sơ → OCR/extraction có vị trí nguồn → luật đúng phiên bản → kiểm tra số liệu/logic/khoa học → phát hiện có chứng cứ → giải thích → công chức duyệt.
6. Duy trì bảo mật tối thiểu cần thiết; không để hạng mục thứ yếu lấn át năng lực thẩm định.

## 12. Liên kết bộ nhớ
- MASTER-PROJECT-RECORD.md: hồ sơ điều hành.
- SOURCE-CHAT-ARCHIVE-INDEX.md: nguồn ATTP.1–.9 và độ đầy đủ.
- PROJECT-LEDGER.md: trạng thái/bằng chứng.
- CHANGELOG.md: nhật ký cập nhật.
- CHAT-SESSION-UPDATE-PROTOCOL.md: quy trình mỗi phiên.


## 13. Kết quả rà soát BB2.6 đặc tả–runtime ngày 04/12/2026

- Báo cáo chi tiết: `BB2.6-RUNTIME-GAP-ASSESSMENT-2026-12-04.md`.
- Đặc tả BB2.6 trên nhánh `safety-review/attp-audit-hardening` có 89 mã tiêu chí duy nhất, phân bổ 6 nhóm: 18/13/13/17/15/13; 18 SOP; 60 tình huống BB26-T01..T60. Đây là dự thảo nghiệp vụ, chưa phải cấu hình chạy thật đã phê duyệt.
- Phân biệt 60 tình huống chấp nhận trong đặc tả với 10 ca SIM-TEST tích hợp. Theo tài liệu test pack, 10 ca vẫn NOT_RUN.
- Các tệp runtime V2 đã kiểm tra: `auditEngine.ts` có 12 quy tắc heuristic tổng quát; `server.ts` có prompt Gemini rà soát một văn bản, không có schema criterion BB26/SKU/process/lot; `DocumentAuditor.tsx` gọi API theo từng tài liệu; `types.ts` chưa có cấu trúc provenance BB2.6 đầy đủ.
- Không thấy mã BB26/SIM-TEST trong các tệp runtime V2 đã kiểm tra; tài liệu BB2.6 không có ở các đường dẫn tương ứng trên V2/main. Chỉ kết luận trong phạm vi tệp đã khảo sát; cần kiểm kê các module còn lại.
- Không chạy test, không kết nối Supabase, không nạp dataset, không sửa code/schema/RLS/secrets/Vercel/Production. DEC-01..07 vẫn là cổng phê duyệt riêng.
- Ưu tiên tiếp theo: kiểm kê toàn cây mã nguồn; lập ma trận từng tiêu chí → nguồn pháp lý/điều kiện → dữ liệu/bằng chứng → phương pháp → runtime rule → test → human review; sau đó mới thiết kế benchmark AI–công chức.

## 14. Đính chính sau kiểm kê toàn cây V2 — 04/12/2026

- Commit V2 đã kiểm kê: `c762693f30e7fccb3486a3741829aad0814c5373`, 55 tệp. Báo cáo BB2.6 được bổ sung mục 10 để đính chính lượt rà soát ban đầu.
- V2 **có** `src/components/AttpDossierReview.tsx` và App đặt tab dossier làm tab mặc định. Component tạo/quản lý hồ sơ, checklist theo dõi nội bộ, tải tệp lên bucket `attp-dossiers-private`, lưu metadata, trích xuất PDF text/DOCX/text, OCR PDF scan tại trình duyệt có xác nhận, gắn tài liệu vào checklist.
- Tuy nhiên, AttpDossierReview không gọi `/api/audit-document`, `/api/batch-audit-documents` hoặc `runClientAuditEngine`; chưa thấy nối từ hồ sơ/tài liệu vào engine đánh giá. Checklist mặc định có `required:false` và UI cảnh báo không phải danh mục thành phần hồ sơ pháp lý.
- DocumentAuditor là phân hệ rà soát tài liệu riêng; auditEngine có heuristic tổng quát; Gemini prompt phân tích một văn bản. Không đồng nghĩa engine thẩm định hồ sơ BB2.6.
- LegalExplorer dùng `LEGAL_DOCUMENTS` tĩnh; `registry.json` tự ghi `DRAFT_NOT_LEGAL_AUTHORITY`, ngày cập nhật null. Không coi đây là nguồn luật chính thức/đã duyệt.
- Kiểm thử hiện có trong cây V2 gồm auth middleware, giới hạn OCR browser và fallback audit/chat; không thấy test BB2.6/dossier-to-assessment/10 SIM-TEST trong cây V2 được kiểm kê.
- Kết luận hiệu chỉnh: đã có phân hệ quản lý hồ sơ và một số năng lực tiếp nhận/trích xuất; chưa chứng minh pipeline thẩm định thực chất từ dossier tới kết quả theo tiêu chí, căn cứ, bằng chứng, phương pháp và human review.
- Không chạy test, không truy cập Supabase, không sửa code/schema/RLS/secrets/Vercel/Production.

## 15. Ma trận 89 tiêu chí BB2.6 — 04/12/2026

- Đã tạo `BB2.6-89-CRITERIA-RUNTIME-CROSSWALK-DRAFT.md` trên nhánh quản trị.
- Kiểm chứng file sau tạo: 89 dòng tiêu chí, 89 mã duy nhất; phân bổ nhóm 01–06 lần lượt 18/13/13/17/15/13.
- Mỗi dòng nối tiêu chí với dấu vết mẫu/hướng dẫn, phân loại yêu cầu gốc/phân rã hỗ trợ, điều khoản tham chiếu ghi trên mẫu, phương pháp/bằng chứng sơ bộ và trạng thái runtime/test.
- Đây là ma trận vòng 1, chưa được chuyên gia phê duyệt; phương pháp theo nhóm là phân loại sơ bộ, không thay thế SOP cụ thể từng tiêu chí. Các căn cứ kỹ thuật theo sản phẩm muối còn điểm chưa khóa; không tự cấu hình ngưỡng.
- Runtime status: chưa thấy tích hợp mã BB26 trong cây V2 đã kiểm kê; test status: chưa có bằng chứng chạy BB2.6/10 SIM-TEST.
- Bước tiếp theo: rà soát từng dòng về điều kiện áp dụng, phân biệt hồ sơ và hiện trường, bổ sung dữ liệu/bằng chứng/rule/test oracle và người xác nhận; giữ DEC gate.
## 2026-12-04 — BB2.6 ma trận điều kiện áp dụng và phương pháp xác minh
Đã tạo `docs/governance/BB2.6-APPLICABILITY-AND-VERIFICATION-METHOD-MATRIX-DRAFT.md` trên nhánh `project-governance/master-record`. Tài liệu bao phủ 89/89 tiêu chí, 6 nhóm (18/13/13/17/15/13), đối chiếu từng mã với crosswalk nguồn và bổ sung điều kiện áp dụng, bằng chứng/phương pháp xác minh sơ bộ, giới hạn AI và Human-gate. Blob SHA sau khi fetch xác minh: `2a5f9b963d75245daf11ab8a2675337e8f9c334a`. Đây là dự thảo nghiệp vụ, chưa khóa pháp lý, chưa được dùng làm cấu hình Rule Engine; không có thay đổi runtime/DB/Production.


## 2026-12-04 — BB2.6 đáp án tham chiếu và adjudication
Đã tạo `docs/governance/BB2.6-GOLD-STANDARD-ANNOTATION-AND-ADJUDICATION-DRAFT.md` cho 10 tình huống SIM-TEST-01..10. Tài liệu nêu dữ kiện được phép khẳng định, nội dung chưa được chứng minh, phát hiện mong đợi, bằng chứng cần yêu cầu, giới hạn AI và điều kiện đóng ca; đồng thời quy định hai người rà soát độc lập, người phân xử và phép thử mù AI–công chức. Blob SHA sau fetch xác minh: `681be448b5c75961503ea142e2b4c7bacccd127c`. Trạng thái chỉ là DRAFT_REFERENCE; chưa có chuyên gia adjudicate, chưa chạy test và chưa thay đổi runtime/DB/Production.


## 2026-12-04 — SIM-BB2.6-002 bộ hồ sơ tài liệu giả lập
Đã tạo 12 tệp fixture tại `docs/test-fixtures/SIM-BB2.6-002/`: manifest; thông tin cơ sở; nhãn 3 SKU; quy trình; công thức/tiêu chuẩn; nguyên liệu; hồ sơ lô/truy xuất; phiếu thử nghiệm mô phỏng; nước/vệ sinh; bao bì/thuê ngoài; và đáp án evaluator-only. Đã fetch xác minh 12/12 tệp đều có nhãn SIMULATED. Các mâu thuẫn có chủ đích tập trung vào định danh sản phẩm, phiên bản công thức, i-ốt, liên kết nguyên liệu/lô, phiếu thử nghiệm thiếu nhận diện mẫu, nước, thuê ngoài, bao bì và truy xuất. Đây mới là fixture văn bản; chưa có PDF scan/OCR benchmark, chưa chạy ứng dụng và đáp án chưa được chuyên gia adjudicate. Không sử dụng làm căn cứ pháp lý hoặc kết luận ATTP.


## 2026-12-04 — Bổ sung xử lý PDF chụp ảnh và PDF hỗn hợp
Người dùng yêu cầu DocuGuard đọc PDF do người dân chụp ảnh giấy tờ rồi ghép thành PDF. Kiểm tra code cho thấy OCR tiếng Việt tại trình duyệt đã tồn tại, nhưng chỉ chạy khi toàn tệp PDF không có text layer; vì vậy PDF hỗn hợp có thể bỏ sót trang ảnh. Đã tạo nhánh `feature/pdf-photo-ocr-hybrid`, draft PR #9 vào `feature/docuguard-v2-hardening`. Pipeline mới duyệt từng trang: trích xuất text layer nếu đủ nội dung, OCR tiếng Việt các trang trống/thưa chữ, lưu nguồn từng trang và thống kê. Đã cập nhật hai luồng AttpDossierReview và DocumentAuditor, thêm unit test và tài liệu kỹ thuật. GitHub Actions run 47312015343: TypeScript check, unit tests, production build đều thành công. Vercel Preview bị giới hạn số lần deploy trong ngày, chưa kiểm thử runtime/trình duyệt. Chưa merge, chưa thay đổi Production/Supabase schema/RLS/secrets. Giới hạn: 25 MiB, 100 trang, OCR tiếng Việt; chưa có tiền xử lý chuyên sâu cho ảnh nghiêng/lóa/bóng đổ/chữ viết tay.

