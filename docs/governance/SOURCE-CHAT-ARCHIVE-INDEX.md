# CHỈ MỤC KHÔI PHỤC ATTP.1–ATTP.9

## Kết luận về nguồn
Tại ngày 04/12/2026, dữ liệu truy xuất hiện có chỉ chứa các bản ghi/tóm tắt chọn lọc, không có toàn văn đầy đủ của cả chín trang. Vì vậy chưa thể tuyên bố đã chuyển toàn bộ hội thoại. Không dựng transcript từ trí nhớ.

| Trang | Mức độ nguồn hiện có | Nội dung có thể khôi phục | Còn thiếu |
|---|---|---|---|
| ATTP.1 | Một phần | Mục tiêu, nguyên tắc thẩm định hỗ trợ | Transcript, toàn bộ quyết định |
| ATTP.2 | Một phần | Dấu vết qua bản tổng hợp ATTP.1–.3 | Nội dung riêng từng phiên |
| ATTP.3 | Một phần | Commit 8b95236, Preview READY, timeout audit, lỗi auth/OCR/storage | Transcript và diff đầy đủ |
| ATTP.4 | Chưa đủ | Scope V1 và bản phục dựng gộp | Transcript riêng |
| ATTP.5 | Chưa đủ | Scope V1 và bản phục dựng gộp | Transcript riêng |
| ATTP.6 | Một phần | Bản ghi 06/11, 30/11; PR #6 Draft; 7 PDF/6 OCR; HTTP 413 | Transcript, commit mapping |
| ATTP.7 | Một phần | Dấu vết BB2.6 và tích hợp/kiểm thử | Transcript và kết quả từng bước |
| ATTP.8 | Một phần | 89 tiêu chí, crosswalk, SIM-TEST, decision register | Transcript, nội dung quyết định chi tiết |
| ATTP.9 | Một phần | PR #7, V2, migration recovery, security review, định hướng năng lực | Transcript và bằng chứng theo từng hạng mục |

## Các mốc nguồn đã khôi phục
- **07/10/2026:** User xác định V1 chỉ thẩm định hồ sơ, không thực địa, không kết luận cơ sở đủ điều kiện; phải xem cách thức làm thực phẩm an toàn, không chỉ danh mục giấy tờ. Thiết kế lịch sử nhắc Condition/Hazard/Claim/Evidence/Rule Engine/Risk Engine, dossier-supported Fact, năng lực/cân đối; phải xác minh thành phần nào giữ trong V1.
- **06/11/2026:** User chấp thuận kế hoạch ưu tiên xác minh Gemini thật trước OCR; không thay Production khi chưa xác nhận. V1 branch Preview READY; 7 PDF trong bucket riêng; OCR, legal evidence comparison, auto-report, Production merge chưa hoàn tất ở mốc đó.
- **09/11/2026:** User yêu cầu khôi phục ATTP.1–.3 theo nguồn, giữ trình tự và phân biệt trạng thái. ATTP.3 ghi commit 8b95236, Preview READY, Gemini key chưa xác minh, audit timeout 300s, còn has_app_role, PDF persistence, OCR, DB persistence và legal comparison.
- **18/11/2026:** Ba nhiệm vụ chưa hoàn tất: đối chiếu thiết kế gốc–47 migrations; nối attp_* với cases/assessment; nghiệm thu ATTP-SXTT-TEST-001 và ATTP-GOLDFRUIT-2026-001. Snapshot: hai assessment IN_PROGRESS, dossier ATTP-2026-0001 có 7 PDF NEEDS_OCR. Quyết định kế thừa, không dựng lại; chưa đưa truy xuất, cân bằng lô, rule chưa phê duyệt vào lõi V1.
- **30/11/2026:** User yêu cầu phục dựng ATTP.1–.9 theo trình tự, không chệch hướng và không thay đổi kỹ thuật trước khi đối chiếu. Bản tổng hợp nêu 5 lớp, evidence traceability, pháp luật versioning, hoạt động→sản phẩm→điều kiện→bằng chứng→đánh giá.
- **02/12/2026:** Dataset giả lập 1 cơ sở, 3 SKU, 14 nhóm bằng chứng, 10 SIM-TEST; chưa chạy phần mềm. Tất cả 10 ca CHƯA THỰC THI; 6 khoảng trống về SKU/evidence, thiếu-mâu thuẫn, SIMULATED isolation, automated test, audit log, human-gate.
- **04/12/2026:** 47/47 migration archive phục hồi ở commit bcd456638…; không có nghĩa chạy migration an toàn. PR #7 merge vào nhánh V2 commit c762693f…; chưa main/Production. 89 tiêu chí đã đặc tả, runtime chưa chứng minh đã nạp đủ. User nhấn mạnh năng lực đọc hiểu, luật, khoa học, logic, phản biện, giải thích.

## Cách khôi phục tiếp
1. Tìm tệp export hội thoại hoặc tệp người dùng tải lên; tìm qua kho Files nếu có.
2. Truy xuất đúng các cuộc trò chuyện có tiêu đề ATTP.1…ATTP.9.
3. Lưu nguyên bản riêng, không biên tập; ghi nguồn, ngày export, độ đầy đủ, phần bị thiếu.
4. Sau đó trích quyết định, việc, lỗi, bằng chứng, trạng thái và việc tiếp theo vào master memory/ledger.
5. Đối chiếu GitHub commit/diff/PR/CI để xác minh thực thi.
6. Liên kết mỗi nội dung tổng hợp tới transcript/commit/tài liệu.

## Quy ước lưu transcript khi có nguồn
docs/governance/chat-archive/ATTP-01-transcript.md đến ATTP-09-transcript.md. Mỗi file phải ghi nguồn và tình trạng đầy đủ. Không tạo transcript giả từ bản tóm tắt.
