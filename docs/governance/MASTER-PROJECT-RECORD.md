# DOCUGUARD AI — HỒ SƠ ĐIỀU HÀNH DỰ ÁN (MASTER PROJECT RECORD)

> **Mục đích:** Đây là điểm tiếp nối công việc chính thức giữa các phiên ChatGPT. Không dùng trí nhớ hội thoại làm nguồn sự thật duy nhất.
>
> **Quy tắc độ tin cậy:** Mọi trạng thái phải phân biệt rõ: `ĐÃ ĐẶC TẢ`, `ĐÃ LẬP TRÌNH`, `ĐÃ KIỂM THỬ`, `ĐÃ NGHIỆM CHỨNG`, `ĐÃ PHÊ DUYỆT`. Không suy diễn trạng thái sau từ trạng thái trước.
>
> **Tình trạng tài liệu:** Bản khởi tạo dựa trên thông tin bàn giao của các phiên trước ngày 04/12/2026; các trạng thái kỹ thuật lịch sử chưa được xác minh lại trực tiếp tại thời điểm tạo tài liệu này. Phải cập nhật sau khi kiểm tra GitHub, CI, Vercel và Supabase.

## 1. Sứ mệnh và kết quả cần đạt

DocuGuard AI là phần mềm hỗ trợ thẩm định hồ sơ an toàn thực phẩm (ATTP), nhằm giải phóng phần lớn thời gian và công sức của công chức khỏi các thao tác đọc, rà soát, đối chiếu, tính toán và tổng hợp lặp lại; đồng thời nâng cao khả năng phát hiện thiếu sót, sai phạm, mâu thuẫn và rủi ro.

Phần mềm không thay thế công chức, không thay thế thẩm quyền quyết định hành chính và không chuyển giao trách nhiệm pháp lý của người có thẩm quyền cho AI.

**Đích năng lực:** thực hiện được các thao tác chuyên môn có thể chuẩn hóa và kiểm chứng: đọc hiểu hồ sơ → xác định yêu cầu pháp lý → kiểm chứng bằng chứng → kiểm tra số liệu/đơn vị → đối chiếu khoa học chuyên ngành → kiểm tra logic và tính khả thi → phát hiện vấn đề → giải thích lập luận → đề xuất hướng xử lý.

Không được biến sản phẩm thành chatbot chỉ đọc hồ sơ rồi viết nhận xét. Không được thẩm định tùy tiện theo cảm tính của mô hình.

## 2. Nguyên tắc nghiệp vụ bất biến

1. **Có căn cứ pháp lý:** xác định đúng văn bản, điều khoản, hiệu lực tại thời điểm áp dụng, đối tượng, phạm vi, điều kiện và ngoại lệ. Không tự đặt thêm điều kiện.
2. **Có căn cứ chuyên ngành:** nhận định khoa học phải chỉ rõ nguồn tri thức, giả định, điều kiện áp dụng và giới hạn.
3. **Có bằng chứng truy xuất:** mỗi phát hiện gắn với tài liệu, trang, mục, đoạn, bảng hoặc trường dữ liệu cụ thể.
4. **Có phương pháp kiểm tra:** phép tính phải nêu công thức, dữ liệu đầu vào, đơn vị và kết quả có thể tái lập.
5. **Không suy diễn quá dữ liệu:** không tìm thấy lỗi không đồng nghĩa hồ sơ đạt; thiếu bằng chứng không tự động đồng nghĩa vi phạm.
6. **Phân loại đúng bản chất:** thiếu tài liệu; tài liệu không chứng minh được yêu cầu; mâu thuẫn; cần xác minh; không phù hợp; phù hợp trong phạm vi bằng chứng đã kiểm tra.
7. **Có giải thích:** trình bày chuỗi bằng chứng → căn cứ → phương pháp → suy luận → nhận định → kiến nghị.
8. **Con người chịu trách nhiệm:** công chức kiểm tra, đánh giá, xác minh khi cần, kết luận và chịu trách nhiệm theo thẩm quyền.
9. **Lưu vết và tái lập:** lưu phiên bản hồ sơ, nguồn pháp lý/tri thức, phiên bản mô hình/quy tắc, kết quả chạy và người kiểm tra.
10. **Không tự ý thay đổi môi trường thật:** không merge vào main, triển khai Production, thay đổi dữ liệu/quyền/cấu hình hoặc chạy SQL có tác động nếu chưa có chấp thuận rõ ràng.

## 3. Phân vai

### DocuGuard AI
- Đọc, phân loại và trích xuất tài liệu.
- Xác định checklist pháp lý theo đúng đối tượng và thời điểm.
- Đối chiếu nội dung và bằng chứng.
- Kiểm tra số học, đơn vị, tỷ lệ, công suất, diện tích, sản lượng, thời gian và tính khả thi.
- Đối chiếu kiến thức khoa học/chuyên ngành có nguồn.
- Phát hiện thiếu sót, mâu thuẫn, bất hợp lý, dấu hiệu cần xác minh.
- Giải thích phát hiện và tạo dự thảo hỗ trợ công chức.

### Công chức
- Kiểm tra kết quả và căn cứ.
- Yêu cầu làm rõ hoặc xác minh thực tế khi cần.
- Đánh giá các tình tiết và yếu tố không thể xác minh bằng hồ sơ.
- Quyết định/kết luận theo thẩm quyền và chịu trách nhiệm theo quy định.

## 4. Phạm vi sản phẩm

- Phạm vi nền tảng đã xác định trong các phiên trước: hỗ trợ công chức thẩm định hồ sơ ATTP thuộc nhóm ngành nông nghiệp.
- Phần mềm hỗ trợ thẩm định hồ sơ; không tự quyết định cấp/từ chối giấy chứng nhận.
- Không kết luận thực địa chỉ bằng hồ sơ giấy.
- Các chức năng thanh tra, hậu kiểm, GIS/mobile, điều phối liên cấp, liên ngành hoặc mở rộng domain phải được xem là phạm vi riêng, không tự động đưa vào V1.
- Bảo mật, xác thực và phân quyền là điều kiện cần để sử dụng dữ liệu thật, nhưng không được để các hạng mục quản trị thứ yếu lấn át mục tiêu kiểm nghiệm năng lực thẩm định.

## 5. Bản đồ năng lực và cách xác nhận

| Năng lực | Bằng chứng cần có để xác nhận |
|---|---|
| Đọc hiểu PDF/Word/scan/bảng biểu | Bộ tài liệu chuẩn có ground truth; đo trích xuất đúng, bỏ sót, nhầm lẫn và định vị nguồn |
| Hiểu cấu trúc và quan hệ hồ sơ | Đồ thị tài liệu–yêu cầu–bằng chứng; phát hiện tài liệu sai đối tượng/thời kỳ/liên kết |
| Đối chiếu pháp luật | Phiên bản văn bản, điều khoản, hiệu lực, phạm vi áp dụng; kiểm thử tình huống chuyển tiếp và ngoại lệ |
| Kiểm tra bằng chứng | Phân biệt có tài liệu với tài liệu thực sự chứng minh yêu cầu |
| Kiểm tra số liệu | Phép tính tái lập, đơn vị chuẩn hóa, điều kiện biên và sai số |
| Suy luận khoa học chuyên ngành | Nguồn tri thức có thẩm quyền, điều kiện áp dụng, mức độ chắc chắn và giới hạn kết luận |
| Kiểm tra logic/tính khả thi | Bộ tình huống đối chiếu công suất–diện tích–nhân lực–thiết bị–nguyên liệu–thời gian–sản lượng |
| Phát hiện vấn đề/gian lận | Bộ ca kiểm thử có chủ đích, gồm lỗi hiển nhiên và lỗi tinh vi; có chuyên gia xác lập đáp án |
| Giải thích và truy xuất | Mỗi nhận định có bằng chứng, căn cứ, phương pháp, lập luận và đường dẫn nguồn |
| Tính ổn định | Chạy lặp, biến thể tài liệu/OCR, kiểm tra nhất quán và hiệu chỉnh mức độ từ chối kết luận |

**Không đánh dấu năng lực là đã nghiệm chứng chỉ vì đã có giao diện, prompt, tài liệu thiết kế hoặc một lần chạy thành công.**

## 6. Benchmark so sánh AI với công chức

### 6.1 Thiết kế bộ chuẩn
- Bộ hồ sơ được chuyên gia/công chức có kinh nghiệm xác lập ground truth.
- Mỗi phát hiện chuẩn phải có mức độ nghiêm trọng, căn cứ pháp lý/khoa học, bằng chứng gốc và vị trí chính xác.
- Có hồ sơ đạt, hồ sơ thiếu, hồ sơ mâu thuẫn, hồ sơ có lỗi pháp lý, lỗi số học/đơn vị, lỗi khoa học/công nghệ, lỗi logic, bằng chứng yếu và dấu hiệu cần xác minh.
- Có biến thể scan/OCR kém, tài liệu thiếu trang, tài liệu trùng, số liệu khác nhau giữa các biểu mẫu và trường hợp văn bản thay đổi hiệu lực.
- Ẩn đáp án khi thử nghiệm; cùng bộ hồ sơ và điều kiện đầu vào cho AI và người thẩm định.
- Có bước adjudication bởi chuyên gia khi người và AI bất đồng; quản lý phiên bản bộ dữ liệu.

### 6.2 Chỉ số đánh giá
- Precision, recall, false positive, false negative theo từng nhóm lỗi.
- Bỏ sót lỗi nghiêm trọng và mức độ nghiêm trọng có trọng số.
- Tỷ lệ nhận định có thể truy xuất đúng bằng chứng và căn cứ.
- Độ chính xác pháp lý theo thời điểm áp dụng.
- Độ đúng của phép tính và khả năng tái lập.
- Tính hợp lệ khoa học và điều kiện áp dụng.
- Khả năng từ chối kết luận đúng khi thiếu dữ liệu (calibrated abstention).
- Chất lượng giải thích, tính nhất quán và độ ổn định giữa các lần chạy.
- Thời gian công chức tiết kiệm được và khối lượng công việc phải sửa lại.

Ngưỡng đạt phải được chủ nghiệp vụ/chuyên gia thống nhất trước khi đánh giá chính thức; không tự đặt số liệu thành kết quả đã đạt.

## 7. Trạng thái kỹ thuật đã biết từ bàn giao trước

> Các mục dưới đây là **trạng thái lịch sử cần xác minh lại**, không phải xác nhận trạng thái hiện tại.

| Hạng mục | Thông tin bàn giao | Trạng thái cần dùng |
|---|---|---|
| Repository | `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban` | Cần xác minh HEAD hiện tại |
| Nhánh V2 | `feature/docuguard-v2-hardening` | Cần xác minh HEAD/CI/Preview |
| Nhánh rà soát | `safety-review/attp-audit-hardening` | Cần xác minh HEAD |
| PR #7 | Đã merge vào nhánh V2; commit được ghi nhận: `c762693f30e7fccb3486a3741829aad0814c5373` | Lịch sử; chưa Production theo bàn giao |
| BB2.6 | Đặc tả 89 tiêu chí, commit được ghi nhận `d51df1b…` | Đã đặc tả; chưa chứng minh tích hợp runtime |
| Crosswalk | Có vòng 1 | Chưa khóa/phê duyệt theo bàn giao |
| SIM-TEST | 10 ca có spec/dataset | Chưa xác nhận đã chạy |
| Decision register | DEC-01..DEC-07 | Chưa có mục nào được xác nhận phê duyệt hoàn toàn |
| Runtime criteria | Snapshot trước ghi nhận 8 assessment_questions, 2 rules/2 rule_versions | Chỉ là snapshot lịch sử; cần kiểm tra lại |
| Migration archive | 47/47 migration files đã được phục hồi trên nhánh review theo commit `bcd456638fc49c6f7975e788d1fe97f8274bd754` | Đã xác minh tính toàn vẹn archive tại thời điểm đó; không đồng nghĩa an toàn chạy lại |
| CI/Preview | Có các lần CI/Preview READY trên nhánh review và V2 | Phải kiểm tra run/deployment mới nhất trước mọi kết luận |

## 8. Tài liệu dự án đã được ghi nhận trong bàn giao

Cần kiểm tra tồn tại và cập nhật nội dung thực tế trên repository:
- `docs/product/ATTP-V1-BB2.6-programmable-criteria.md`
- `docs/product/ATTP-V1-BB2.6-integration-test-specification.md`
- `docs/product/ATTP-V1-BB2.6-simulated-pilot-test-dataset.md`
- `docs/product/ATTP-V1-BB2.6-decision-register-and-approval-pack.md`
- `docs/product/ATTP-V1-BB2.6-readonly-data-mapping-report.md`
- `docs/product/ATTP-V1-project-wide-next-step-register.md`
- `docs/security/ATTP-application-auth-integration-review.md`
- `docs/security/ATTP-rpc-rls-compatibility-matrix.md`
- `docs/security/ATTP-rls-role-design.md`
- `docs/security/ATTP-database-hardening-review.md`
- `docs/security/attp-01-table-grants.review.sql`
- `docs/security/attp-02-helper-and-default-privileges.review.sql`

## 9. Sổ quyết định cốt lõi

| ID | Quyết định | Trạng thái |
|---|---|---|
| GOV-001 | Mục tiêu là giải phóng phần lớn thời gian/công sức công chức bằng năng lực thẩm định thực chất | Đã thống nhất |
| GOV-002 | Công chức thật giữ thẩm quyền và trách nhiệm kết luận | Đã thống nhất |
| GOV-003 | AI không được suy đoán tùy tiện; mọi nhận định phải có căn cứ pháp lý/khoa học và bằng chứng | Đã thống nhất |
| GOV-004 | Không đồng nhất thiếu chứng cứ với vi phạm; không tìm thấy lỗi không đồng nghĩa hồ sơ đạt | Đã thống nhất |
| GOV-005 | Đánh giá bằng benchmark có ground truth và so sánh với công chức, không đánh giá bằng số chức năng/giao diện | Đã thống nhất |
| GOV-006 | Không tự ý triển khai Production, thay đổi dữ liệu/quyền/cấu hình hoặc merge main | Đã thống nhất |
| GOV-007 | Hồ sơ điều hành này là điểm bàn giao; mọi phiên làm việc phải đọc và cập nhật | Đã thống nhất về nguyên tắc; cần duy trì thực hiện |

## 10. Quy trình bắt đầu mỗi phiên chat mới

1. Đọc toàn bộ tài liệu này trước khi đề xuất công việc.
2. Kiểm tra repository, nhánh làm việc, HEAD commit, PR, CI và Preview hiện tại.
3. Đọc register và tài liệu liên quan trực tiếp đến nhiệm vụ tiếp theo.
4. Đối chiếu trạng thái tài liệu với mã nguồn và kết quả kiểm thử; ghi rõ đặc tả/lập trình/kiểm thử/nghiệm chứng/phê duyệt.
5. Tiếp tục từ công việc chưa hoàn thành; không hỏi lại thông tin đã có bằng chứng.
6. Không lặp lại việc đã hoàn tất; nếu cần làm lại phải nêu lý do và bằng chứng.
7. Trước khi kết thúc phiên, cập nhật tài liệu này và các register chuyên môn liên quan trên nhánh công việc; ghi commit SHA, thay đổi, kiểm thử, tồn tại và bước kế tiếp.
8. Nếu không truy cập được GitHub hoặc môi trường liên quan, nói rõ chưa xác minh; không giả định.

## 11. Ưu tiên công việc kế tiếp

**Ưu tiên số 1: Kiểm kê năng lực thẩm định thực tế.**
- Xác minh các tài liệu BB2.6 và register hiện có.
- Kiểm tra 89 tiêu chí: nhóm pháp lý, bằng chứng, logic, định lượng, khoa học; chỉ rõ tiêu chí nào có rule/method/source/threshold/edge cases.
- Đối chiếu đặc tả với runtime code, prompts, services, database và UI; lập bảng trạng thái từng năng lực.
- Xác minh 10 ca SIM-TEST có thể chạy được không; nếu chưa, xác định khoảng trống.
- Hoàn thiện benchmark AI–công chức, bộ đáp án chuẩn và quy trình chấm.
- Đề xuất một lát cắt end-to-end nhỏ nhưng có chiều sâu để chứng minh năng lực: nạp hồ sơ → trích xuất có định vị → áp dụng căn cứ có phiên bản → kiểm tra số liệu/logic → phát hiện có chứng cứ → giải thích → công chức duyệt.
- Chỉ xử lý auth/security ở mức cần thiết để bảo vệ dữ liệu và chạy thử nghiệm an toàn; không để các hạng mục này chiếm ưu tiên nếu không cản trở benchmark.

## 12. Nhật ký phiên làm việc

Mỗi lần cập nhật, thêm dòng mới nhất lên đầu bảng. Không xóa lịch sử.

| Ngày | Phiên/nhánh/commit | Việc đã làm | Bằng chứng kiểm thử | Việc còn lại |
|---|---|---|---|---|
| 2026-12-04 | Khởi tạo hồ sơ điều hành trên nhánh `project-governance/master-record` | Tạo điểm bàn giao ban đầu từ thông tin các phiên trước; chưa xác minh lại toàn bộ repo/runtime | Commit được ghi nhận khi thao tác hoàn tất; chưa có kiểm thử phần mềm | Kiểm tra HEAD và đối chiếu các tài liệu BB2.6; hoàn thiện hồ sơ điều hành bằng bằng chứng repo thực tế |

---
**Quy tắc cập nhật:** Hồ sơ này là tài liệu sống. Mọi thay đổi trạng thái phải kèm nguồn kiểm chứng (đường dẫn file, commit, CI run, deployment, test report hoặc quyết định của người dùng).


## 13. Bộ tài liệu bộ nhớ dự án

- [DOCUGUARD-MASTER-MEMORY.md](DOCUGUARD-MASTER-MEMORY.md) — bộ nhớ tổng hợp.
- [SOURCE-CHAT-ARCHIVE-INDEX.md](SOURCE-CHAT-ARCHIVE-INDEX.md) — chỉ mục và mức độ khôi phục ATTP.1–ATTP.9.
- [PROJECT-LEDGER.md](PROJECT-LEDGER.md) — sổ cái trạng thái/bằng chứng.
- [CHANGELOG.md](CHANGELOG.md) — lịch sử thay đổi.
- [CHAT-SESSION-UPDATE-PROTOCOL.md](CHAT-SESSION-UPDATE-PROTOCOL.md) — quy trình bắt đầu/kết thúc phiên.

**Lưu ý:** Chín transcript gốc chưa được khôi phục đầy đủ; xem SOURCE-CHAT-ARCHIVE-INDEX.md. Không được coi bản memory tổng hợp là bản lưu nguyên văn.


## 14. Nhật ký rà soát BB2.6 ngày 04/12/2026

Đã thực hiện khảo sát tĩnh một phần đặc tả BB2.6 và runtime trên các nhánh review/V2. Kết quả chi tiết tại [BB2.6-RUNTIME-GAP-ASSESSMENT-2026-12-04.md](BB2.6-RUNTIME-GAP-ASSESSMENT-2026-12-04.md).

Kết luận giới hạn: đặc tả có 89 tiêu chí, 18 SOP, 60 tình huống; 10 SIM-TEST vẫn NOT_RUN theo hồ sơ. Các tệp runtime V2 đã kiểm tra hiện thể hiện bộ rà soát văn bản tổng quát, chưa có bằng chứng tích hợp 89 tiêu chí BB2.6. Chưa thể kết luận toàn repository không có module khác; cần kiểm kê toàn cây mã nguồn.

Không chạy test, không kết nối Supabase, không nạp dataset, không sửa code/API/schema/RLS/secrets/Vercel/Production. Các cổng DEC-01..07 không được tự động coi là đã phê duyệt.

## 15. Đính chính kết quả rà soát BB2.6 sau kiểm kê cây mã nguồn

Sau khi kiểm kê toàn bộ cây V2 (55 tệp), xác nhận có phân hệ `AttpDossierReview` là giao diện quản lý hồ sơ, tải/lưu tài liệu, trích xuất/OCR và checklist nội bộ. Lượt rà soát trước đây chưa đọc component này; báo cáo BB2.6 đã được bổ sung mục 10 để đính chính.

Phân hệ hồ sơ chưa gọi engine rà soát tài liệu hoặc rule engine trong component đã đọc. Do đó, dự án đã có **quản lý hồ sơ điện tử**, nhưng chưa có bằng chứng luồng **hồ sơ → phân loại sản phẩm/hoạt động → áp dụng tiêu chí → phân tích chứng cứ → kiểm tra logic/khoa học → phát hiện có căn cứ → công chức xác nhận**.

Xem [báo cáo rà soát BB2.6 đã đính chính](BB2.6-RUNTIME-GAP-ASSESSMENT-2026-12-04.md). Không có thay đổi runtime hoặc kiểm thử tích hợp trong đợt này.

## 16. Ma trận 89 tiêu chí BB2.6

Đã tạo bản đối chiếu vòng 1 [BB2.6-89-CRITERIA-RUNTIME-CROSSWALK-DRAFT.md](BB2.6-89-CRITERIA-RUNTIME-CROSSWALK-DRAFT.md). File đã được fetch kiểm tra: 89 mã duy nhất, phân bổ 18/13/13/17/15/13 theo sáu nhóm.

Ma trận chưa phải bản được duyệt và chưa phải cấu hình runtime. Cần tiếp tục khóa điều kiện áp dụng, căn cứ kỹ thuật theo SKU, bằng chứng, phương pháp, dữ liệu, test oracle và human gate từng tiêu chí.
## BB2.6 — bước rà soát điều kiện áp dụng và phương pháp xác minh
- Ma trận 89 tiêu chí: `BB2.6-APPLICABILITY-AND-VERIFICATION-METHOD-MATRIX-DRAFT.md`.
- Phạm vi: 89 mã duy nhất; 6 nhóm 18/13/13/17/15/13; mỗi dòng nêu điều kiện áp dụng, phương pháp xác minh sơ bộ, giới hạn AI/Human-gate và phân loại theo crosswalk.
- Trạng thái: dự thảo nghiệp vụ; chuyên gia ATTP/công chức/pháp chế phải xác nhận trước khi cấu hình. Không đồng nhất ma trận với kết luận pháp lý hoặc bằng chứng runtime.


## BB2.6 — đáp án tham chiếu và chuẩn vàng
- Tài liệu: `BB2.6-GOLD-STANDARD-ANNOTATION-AND-ADJUDICATION-DRAFT.md`.
- Bao phủ 10 ca SIM-TEST-01..10, kèm dữ kiện, phát hiện tham chiếu, chứng cứ, giới hạn AI, Human-gate, quy trình rà soát độc lập và đo lường AI–công chức.
- Chưa phải Gold Standard đã phê duyệt: cần hai người rà soát độc lập và người phân xử xác nhận; các ca vẫn NOT_RUN theo execution pack.


## Bộ hồ sơ kiểm thử tài liệu giả lập BB2.6
- Dataset: `docs/test-fixtures/SIM-BB2.6-002/` (12 tệp, 3 SKU, các nguồn bằng chứng liên kết chéo).
- Có manifest và tệp đáp án riêng cho evaluator; không cung cấp đáp án cho AI/người tham gia thử nghiệm mù.
- Chỉ dùng để kiểm thử trích xuất, so sánh nguồn, phát hiện thiếu/mâu thuẫn và truy nguyên. Mọi dữ liệu là giả lập; không có ngưỡng kỹ thuật/pháp lý thực.
- Chưa có scan/PDF benchmark, chưa chạy phần mềm, chưa adjudicate; chưa đủ điều kiện kết luận năng lực AI.


## Năng lực đọc PDF chụp ảnh — trạng thái 04/12/2026
- Có sẵn OCR tiếng Việt tại trình duyệt trước thay đổi; thiếu xử lý theo từng trang đối với PDF hỗn hợp.
- Nhánh `feature/pdf-photo-ocr-hybrid`, draft PR #9 vào nhánh V2 hardening.
- Pipeline cập nhật: text layer theo trang + OCR ảnh cho trang không có/ít text layer; ghi nguồn trang và cảnh báo.
- CI: TypeScript, unit tests, production build đều PASS tại run 47312015343.
- Vercel Preview: BLOCKED do giới hạn deployment theo ngày; chưa runtime verify, chưa nghiệm thu OCR thực tế.
- Không merge/Production/Supabase schema changes.

