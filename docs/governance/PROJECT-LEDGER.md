# DOCUGUARD AI — SỔ CÁI TRẠNG THÁI

> Khởi tạo 04/12/2026. Mọi trạng thái lịch sử chưa xác minh trực tiếp đều là CẦN XÁC MINH.

## Quy ước
ĐỀ XUẤT; ĐÃ CHẤP THUẬN; ĐÃ ĐẶC TẢ; ĐÃ LẬP TRÌNH; ĐÃ KIỂM THỬ; ĐÃ NGHIỆM CHỨNG; ĐÃ PHÊ DUYỆT; CẦN XÁC MINH. Một mức không tự động chứng minh mức tiếp theo.

| ID | Hạng mục | Trạng thái đã biết | Bằng chứng/ghi chú | Việc tiếp theo |
|---|---|---|---|---|
| L-001 | Mục tiêu hỗ trợ công chức, giải phóng thời gian; công chức chịu trách nhiệm | ĐÃ CHẤP THUẬN | User xác nhận nhiều phiên và 04/12 | Bảo toàn |
| L-002 | V1 chỉ thẩm định hồ sơ, không tự kết luận thực địa | ĐÃ CHẤP THUẬN | Bản ghi user 07/10, tổng hợp 30/11 | Rà soát prompt/UI/report |
| L-003 | Năm lớp đối chiếu | ĐÃ ĐẶC TẢ một phần | Có nhắc 5 lớp nhưng thiếu định nghĩa nguyên bản | Khôi phục transcript |
| L-004 | Evidence traceability | ĐÃ CHẤP THUẬN; code CẦN XÁC MINH | Bản ghi 06/11 | Kiểm tra runtime anchors |
| L-005 | Pháp luật versioning/effective date | ĐÃ CHẤP THUẬN; code CẦN XÁC MINH | Bản ghi dự án | Kiểm tra legal registry |
| L-006 | Khoa học, logic, tính khả thi | ĐÃ CHẤP THUẬN ở cấp định hướng | User 04/12 | Xây dựng method/source/benchmark |
| L-007 | Taxonomy thiếu chứng cứ/mâu thuẫn/cần xác minh/không phù hợp | ĐÃ CHẤP THUẬN | Bản ghi nhiều phiên | Kiểm tra runtime |
| L-008 | BB2.6 89 tiêu chí | ĐÃ ĐẶC TẢ theo bàn giao | File được nhắc, commit d51df1b… | Đọc file, map runtime |
| L-009 | Crosswalk | ĐÃ ĐẶC TẢ vòng 1; chưa khóa | Bản ghi ATTP.8/9 | Kiểm tra file, hoàn thiện |
| L-010 | 10 SIM-TEST | ĐÃ ĐẶC TẢ; CHƯA THỰC THI theo báo cáo 02/12 | Dataset/test report | Xác minh lại, chạy có kiểm soát |
| L-011 | Dataset 1 cơ sở, 3 SKU, 14 nhóm evidence | ĐÃ TẠO dữ liệu giả lập | Không chứng minh runtime | Kiểm tra isolation SIMULATED |
| L-012 | DEC-01..DEC-07 | ĐÃ TẠO/ĐỀ XUẤT; chưa phê duyệt hết | Decision register theo bàn giao | Đọc từng quyết định |
| L-013 | Benchmark AI–công chức | ĐÃ CHẤP THUẬN mục tiêu; spec cần hoàn thiện | User 04/12 | Gold set, rubric, blind test, adjudication |
| L-014 | OCR PDF/scan | Có triển khai một phần theo lịch sử; hiện CẦN XÁC MINH | V1 commits, 7 PDF/6 NEEDS_OCR | Kiểm tra pipeline/tests |
| L-015 | Gemini thật | Có status endpoint theo lịch sử; Vercel success CẦN XÁC MINH | /api/ai-status, key chưa xác minh ở mốc cũ | Kiểm tra runtime, không lộ secret |
| L-016 | Local fallback | Có commit lịch sử 695d3386…; ancestry cần xác minh | Commit search | Xác định fallback và nhãn kết quả |
| L-017 | Lưu dossier/7 PDF | Có hồ sơ thử/bucket theo lịch sử; đầy đủ CẦN XÁC MINH | ATTP-2026-0001, bucket attp-dossiers-private | Kiểm tra metadata/storage |
| L-018 | Persist audit vào assessment/audit log | CẦN XÁC MINH | Rà soát trước ghi nhận chưa persist đầy đủ | Kiểm tra DocumentAuditor và schema |
| L-019 | Nối attp_* với cases/assessment | Chưa thấy liên kết ở snapshot 18/11 | Bản ghi rà soát schema | Xác minh schema mới |
| L-020 | 47 migrations | ĐÃ PHỤC HỒI archive 47/47; không đồng nghĩa chạy | Commit bcd456638… | Đối chiếu DB; không chạy nếu chưa duyệt |
| L-021 | Schema/RLS/RPC review | Đã rà soát tĩnh theo snapshot; hiện CẦN XÁC MINH | Security review | Đọc lại và cập nhật |
| L-022 | Auth/session/role | Có code V2 theo lịch sử; còn issue cần xác minh | Application auth review | Chỉ ưu tiên nếu cản pilot/an toàn |
| L-023 | PR #6 | Đã ghi nhận Draft ở nhánh V1 | Bản ghi 30/11 | Lấy PR metadata |
| L-024 | PR #7 | Đã merge nhánh V2; chưa main/Production theo bàn giao | c762693f… | Xác minh PR/HEAD/CI |
| L-025 | Vercel Preview | READY ở các mốc lịch sử | Bản ghi phiên | Xác minh deployment hiện tại |
| L-026 | Production | Không tự ý triển khai | HUMAN-GATE | Chỉ làm khi user chấp thuận rõ |
| L-027 | Master Project Record | ĐÃ TẠO, đã fetch xác minh | Commit 8481a2e… | Liên kết các tài liệu |
| L-028 | Master Memory | ĐÃ TẠO | Commit hiện tại sẽ ghi trong changelog | Đối chiếu nguồn đầy đủ |
| L-029 | Transcript ATTP.1–.9 | CHƯA ĐỦ NGUỒN | Source archive index | Khôi phục nguyên bản |
| L-030 | Session update protocol | ĐÃ TẠO trong cùng đợt khởi tạo | File protocol | Áp dụng mọi phiên |

## Ưu tiên
**P0:** Khôi phục transcript, xác minh tài liệu/commit, cập nhật memory và ledger.
**P1:** Kiểm kê 89 tiêu chí, crosswalk, DEC-01..07, SIM-TEST; đối chiếu runtime; benchmark AI–công chức.
**P2:** Bảo mật/auth/RLS ở mức cần thiết cho dữ liệu thật và pilot; không chạy SQL/Production khi chưa duyệt.

Mỗi dòng phải có ID, trạng thái, bằng chứng (file/commit/PR/test), thời điểm, quyết định người dùng và bước tiếp theo. Không có bằng chứng thì giữ CẦN XÁC MINH.


## Bằng chứng tạo bộ nhớ ngày 04/12/2026
- DOCUGUARD-MASTER-MEMORY.md: commit 4be65c0240662ed8fc9a173d8d214884c8482fcc.
- SOURCE-CHAT-ARCHIVE-INDEX.md: commit d467d30aa0e4a297f4324bbd2a4afa3ba7a355ed.
- PROJECT-LEDGER.md bản khởi tạo: commit 28068028c79e5d40d8b85eac48c3fe0b7e9677c7.
- CHAT-SESSION-UPDATE-PROTOCOL.md: commit 9060957ec9bf2b609b4c28f4264d2a511a4e9616.
- CHANGELOG.md cập nhật: commit 7a69f968e33211b79af9113e937d7f39db851b8d.
- MASTER-PROJECT-RECORD.md cập nhật liên kết: commit d664d8d497a9f27eb8fa1e76bd2649e19fed5c22.
- Các tài liệu đã được fetch lại từ GitHub và đọc được. Chưa khôi phục transcript nguyên văn ATTP.1–.9.


## Cập nhật rà soát BB2.6 ngày 04/12/2026

| ID | Hạng mục | Trạng thái đã biết | Bằng chứng/ghi chú | Việc tiếp theo |
|---|---|---|---|---|
| L-031 | Đối chiếu đặc tả BB2.6 với runtime V2 | ĐÃ KHẢO SÁT TĨNH MỘT PHẦN; TÍCH HỢP 89 TIÊU CHÍ CHƯA CHỨNG MINH | Báo cáo `docs/governance/BB2.6-RUNTIME-GAP-ASSESSMENT-2026-12-04.md`; 89 mã tiêu chí đếm được trong đặc tả; không thấy BB26/SIM-TEST trong các tệp runtime V2 đã kiểm tra | Kiểm kê toàn cây mã nguồn; lập ma trận từng tiêu chí → nguồn/dữ liệu/bằng chứng/phương pháp/rule/test |
| L-032 | 60 tình huống BB26-T01..T60 | ĐÃ ĐẶC TẢ; CHƯA CÓ BẰNG CHỨNG CHẠY | Tệp programmable-criteria; phân biệt với 10 ca SIM-TEST tích hợp | Chọn gold set và tổ chức adjudication |
| L-033 | 10 ca SIM-TEST-01..10 | NOT_RUN theo hồ sơ hiện có | Integration spec và test execution pack; không có log thực thi trong phạm vi đã kiểm tra | Chờ DEC-01/02/06 và môi trường cô lập |
| L-034 | Runtime audit model | ĐÃ KHẢO SÁT TĨNH MỘT PHẦN | V2 auditEngine 12 heuristic issue rules; server Gemini generic single-document prompt; AuditIssue thiếu provenance cấu trúc cho BB2.6 | Kiểm tra các module/service khác và thiết kế mapping trước mọi thay đổi |
| L-035 | BB2.6 docs branch parity | CẦN XỬ LÝ | BB2.6 docs được thấy trên safety-review; không thấy tại đường dẫn tương ứng trên V2/main | Quyết định nhánh nguồn và quy trình đưa tài liệu vào nhánh mục tiêu; không tự merge |

## Đính chính và kiểm kê toàn cây mã nguồn V2 — 04/12/2026

| ID | Hạng mục | Trạng thái | Bằng chứng | Việc tiếp theo |
|---|---|---|---|---|
| L-036 | Phân hệ tiếp nhận hồ sơ ATTP | ĐÃ CÓ UI VÀ CRUD | `src/components/AttpDossierReview.tsx`, `src/App.tsx`; tạo hồ sơ, checklist nội bộ, upload bucket riêng tư, metadata, liên kết thủ công | Đánh giá tính toàn vẹn, provenance, quyền RLS và nối vào pipeline thẩm định sau phê duyệt |
| L-037 | Luồng dossier → engine thẩm định | CHƯA CHỨNG MINH | Component AttpDossierReview gọi `/api/parse-document`, không thấy gọi `/api/audit-document`, batch audit hoặc rule engine | Thiết kế và kiểm chứng end-to-end; chưa sửa code |
| L-038 | OCR và trích xuất | ĐÃ CÓ MỘT PHẦN | PDF text/DOCX qua parse-document; PDF scan fallback OCR browser, yêu cầu xác nhận | Lưu provenance trang/confidence và kiểm thử độ chính xác; không coi OCR là bằng chứng đã xác minh |
| L-039 | Kho pháp lý | CÓ DỮ LIỆU TĨNH/DRAFT | `legalKnowledge.ts`; registry JSON tự ghi DRAFT_NOT_LEGAL_AUTHORITY | Xác minh nguồn chính thức, hiệu lực, phiên bản, điều khoản và quy trình duyệt |
| L-040 | Kiểm kê cây nguồn V2 | ĐÃ KIỂM KÊ TĨNH 55 TỆP | Commit `c762693f30e7fccb3486a3741829aad0814c5373`; báo cáo mục 10 | Kiểm tra CI/Preview và các nhánh liên quan bằng bằng chứng riêng |
| L-041 | Kiểm thử BB2.6 end-to-end | CHƯA THẤY TEST TRONG CÂY V2; CHƯA CHẠY | Có test auth/OCR guards/fallback; không thấy test BB26/dossier-to-assessment/SIM-TEST | Xây dựng test benchmark sau khi ma trận tiêu chí được chốt và DEC cho phép |

## Ma trận 89 tiêu chí BB2.6 — 04/12/2026

| ID | Hạng mục | Trạng thái | Bằng chứng | Việc tiếp theo |
|---|---|---|---|---|
| L-042 | Ma trận 89 tiêu chí → mẫu/hướng dẫn → căn cứ tham chiếu → phương pháp → runtime | ĐÃ TẠO BẢN ĐỐI CHIẾU VÒNG 1; DỰ THẢO | `BB2.6-89-CRITERIA-RUNTIME-CROSSWALK-DRAFT.md`, 89/89 mã duy nhất; phân bổ 18/13/13/17/15/13 | Rà soát từng dòng với chuyên gia; bổ sung mapping dữ liệu, rule, test oracle, người duyệt |
| L-043 | Khóa căn cứ kỹ thuật theo SKU muối | CHƯA KHÓA | Ma trận căn cứ muối nêu điểm mở về QCVN muối thực phẩm/muối tinh/i-ốt, kim loại nặng, nước, phụ gia, bao bì, nhãn | Xác minh văn bản gốc/hiệu lực/phạm vi theo ngày; không bật rule |
| L-044 | Phân loại tiêu chí hồ sơ vs hiện trường | ĐÃ ĐỀ XUẤT PHÂN NHÓM; CHƯA DUYỆT | Ma trận phân nhóm 01–03 cần hiện trường; 04–06 hỗn hợp hồ sơ/kỹ thuật; tiêu chí cụ thể vẫn phải đánh giá điều kiện | Chuyên gia/công chức xác nhận V1 dossier-only xử lý phần nào và chuyển phần nào sang checklist hiện trường |
### L-045 — Ma trận điều kiện áp dụng và phương pháp xác minh BB2.6
- Ngày: 04/12/2026.
- Tạo `docs/governance/BB2.6-APPLICABILITY-AND-VERIFICATION-METHOD-MATRIX-DRAFT.md` trên nhánh governance; commit `df9163d78bbf3cbb0cdad5003da3f8352158904f`.
- Ma trận bao phủ 89/89 mã BB26, 6 nhóm (18/13/13/17/15/13), truy vết từng dòng tới crosswalk; phân biệt điều kiện áp dụng, phương pháp hồ sơ/hiện trường/chuyên môn và giới hạn AI/Human-gate.
- File được fetch lại để xác minh: 89 dòng, 89 mã duy nhất; blob SHA `2a5f9b963d75245daf11ab8a2675337e8f9c334a`.
- Trạng thái: dự thảo nghiệp vụ vòng 1; chưa phê duyệt pháp lý, chưa được cấu hình Rule Engine; không thay đổi runtime/DB/Production.


### L-046 — Bộ đáp án tham chiếu và quy trình adjudication BB2.6
- Ngày: 04/12/2026.
- Tạo `docs/governance/BB2.6-GOLD-STANDARD-ANNOTATION-AND-ADJUDICATION-DRAFT.md`, commit tạo `af229d90944c4ff5275e9ec3ec548b9dc734ef25`.
- Bổ sung đáp án tham chiếu cho 10 ca SIM-TEST-01..10: dữ kiện được phép khẳng định, điều chưa chứng minh, phát hiện mong đợi, bằng chứng cần yêu cầu, giới hạn AI/Human-gate và điều kiện đóng ca.
- Quy định adjudication hai người rà soát độc lập và người phân xử; chưa có xác nhận nên trạng thái vẫn DRAFT_REFERENCE, không phải gold standard đã duyệt.
- Fetch xác minh: 10/10 ca có mặt; blob SHA `681be448b5c75961503ea142e2b4c7bacccd127c`; 22,181 ký tự.
- Không tạo fixture/giá trị kiểm nghiệm giả, không chạy test, không thay đổi runtime/DB/Production.


### L-047 — Bộ hồ sơ tài liệu giả lập SIM-BB2.6-002
- Ngày: 04/12/2026.
- Tạo thư mục `docs/test-fixtures/SIM-BB2.6-002/` gồm 12 tệp: README, manifest, hồ sơ cơ sở, 3 nhãn/SKU, quy trình, công thức/tiêu chuẩn, nguyên liệu, hồ sơ lô/truy xuất, phiếu thử nghiệm mô phỏng, nước/vệ sinh, bao bì/thuê ngoài và đáp án chỉ dành người đánh giá.
- Tất cả tệp được fetch lại xác minh; 12/12 đều có nhãn SIMULATED. Không chứa dữ liệu cá nhân/cơ sở thật.
- Cài đặt có chủ đích các điểm thiếu/mâu thuẫn để thử khả năng đọc chéo; không có ngưỡng pháp lý/kỹ thuật thật, không dùng để kết luận ATTP.
- Tệp evaluator-only phải giữ ngoài gói cung cấp cho AI/người được kiểm thử.
- Trạng thái: tài liệu fixture văn bản; chưa có PDF scan/OCR benchmark, chưa chạy phần mềm, chưa adjudicate đáp án.


### L-048 — PDF chụp ảnh và PDF hỗn hợp: OCR theo từng trang
- Ngày: 04/12/2026.
- Người dùng yêu cầu DocuGuard đọc PDF do người dân chụp ảnh giấy tờ rồi ghép thành PDF.
- Kiểm tra code trước thay đổi: đã có Tesseract.js/PDF.js và OCR tiếng Việt chạy tại trình duyệt, nhưng chỉ kích hoạt khi toàn tệp không có text layer; PDF hỗn hợp có thể bị bỏ sót trang ảnh. Phân hệ tiếp nhận dossier chỉ OCR khi API trả HTTP 422.
- Tạo nhánh `feature/pdf-photo-ocr-hybrid` từ `feature/docuguard-v2-hardening`; cập nhật pipeline phân tích từng trang: trích xuất text layer khi đủ nội dung, OCR ảnh tiếng Việt cho trang trống/thưa chữ; ghi nguồn từng trang và thống kê.
- Cập nhật AttpDossierReview và DocumentAuditor; bổ sung unit tests cho phân luồng trang và tài liệu kỹ thuật.
- Draft PR #9: https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/9; base là `feature/docuguard-v2-hardening`, không phải main.
- GitHub Actions run 47312015343: TypeScript check, unit tests và production build đều SUCCESS.
- Vercel Preview bị giới hạn triển khai trong ngày (`api-deployments-free-per-day`); chưa có Preview để kiểm thử trình duyệt. Không thay đổi Production/Supabase schema/RLS/secrets.
- Trạng thái: mã nguồn đã qua CI; chưa kiểm thử thực tế với ảnh chụp của người dân, chưa nghiệm thu OCR, chưa merge PR.
- Giới hạn hiện tại: 25 MiB, 100 trang, mỗi trang tối đa 20 triệu pixel/chiều 10.000 px; OCR tiếng Việt; chưa có tiền xử lý chuyên sâu nghiêng/lóa/bóng đổ/chữ viết tay.

