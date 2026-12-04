# SỔ ĐIỀU PHỐI BƯỚC TIẾP THEO TOÀN DỰ ÁN DOCUGUARD AI — V1.0

- Ngày lập ban đầu: 02/12/2026; cập nhật gần nhất: 04/12/2026
- Repository: `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`
- Nhánh rà soát: `safety-review/attp-audit-hardening`
- HEAD lịch sử trước đợt bổ sung mục 15: `aacc5acf8de5d75fe214c5f49a256b9431197c72`; HEAD snapshot trước lần cập nhật này: `9cee6b8241f71fd7de247db6c4b8ae4f610707bc`
- Phạm vi: toàn bộ cây repository (80 tệp tại thời điểm rà soát), nhóm tài liệu sản phẩm, 14 mẫu BB, SOP, hồ sơ pháp lý/TTHC, hồ sơ bảo mật, thiết kế dữ liệu/quyền và hồ sơ BB2.6.
- Trạng thái: **SỔ ĐIỀU PHỐI TỔNG HỢP — DỰ THẢO QUẢN TRỊ; KHÔNG PHẢI PHÊ DUYỆT TRIỂN KHAI**.

## 1. Mục đích và nguyên tắc đọc trạng thái

Tài liệu này hợp nhất các đề xuất bước tiếp theo đang nằm rải rác trong hồ sơ dự án. Nó không thay thế tài liệu nghiệp vụ chi tiết, quyết định của chủ dự án, phê duyệt pháp lý/nghiệp vụ, phê duyệt bảo mật hoặc quyết định triển khai.

Phân biệt bốn trạng thái:
- **ĐÃ CÓ TÀI LIỆU:** nội dung đã được mô tả/đặc tả; không có nghĩa đã được phê duyệt hoặc lập trình.
- **ĐÃ KHẢO SÁT TĨNH:** đã đọc mã nguồn/tài liệu hoặc snapshot catalog; không có nghĩa đã kiểm thử runtime.
- **CHƯA ĐỦ BẰNG CHỨNG:** chưa có bằng chứng cần thiết trong phạm vi hồ sơ đã kiểm tra.
- **BỊ KHÓA:** không được thực hiện khi chưa có quyết định/phê duyệt đúng phạm vi.

Không suy ra “đã hoàn thành” chỉ từ việc có tệp tài liệu. Không suy ra “chưa từng thực hiện ở nơi khác” chỉ vì repository không có bằng chứng. Mọi kết luận phải giới hạn theo phạm vi rà soát.

## 2. Kết luận điều hành toàn dự án

Dự án đã có nền tảng tài liệu nghiệp vụ tương đối rộng: định nghĩa sản phẩm V1.0, mô tả vị trí việc làm, SOP 14 nhiệm vụ, khung tiêu chí, bộ tài liệu 14 mẫu BB, ma trận điều hướng, hồ sơ pháp lý TTHC 2.001827, hồ sơ bảo mật và gói BB2.6.

Tuy nhiên, **chưa đủ căn cứ để đưa V1.0 vào xử lý hồ sơ nghiệp vụ thật hoặc triển khai công khai**. Các điểm chặn toàn hệ thống không chỉ nằm ở BB2.6:
1. Ứng dụng trong repository được rà soát chưa chứng minh tích hợp Supabase Auth/DB, xác thực JWT và phân quyền ở các route Express; chưa chứng minh gắn kết quả với người dùng/hồ sơ/phiên bản.
2. Hồ sơ bảo mật ghi nhận rủi ro API, rate limiting, kiểm soát chi phí AI, lưu trữ, audit trail và bảo vệ Preview cần được xác minh/khắc phục. Chưa có kiểm thử bảo mật end-to-end đủ để đóng các rủi ro này.
3. Thiết kế DB/RLS/RPC có các phát hiện cụ thể, nhưng tài liệu SQL là bản review, không phải migration; còn thiếu quyết định nghiệp vụ về phân công hồ sơ và ranh giới dữ liệu gốc.
4. Bộ nghiệp vụ/pháp lý và router có nhiều tài liệu dự thảo; phải xác minh bản chính thức, hiệu lực, phạm vi áp dụng và quy trình nội bộ Phú Thọ trước khi bật quy tắc chạy thật.
5. Có bộ tiêu chí và crosswalk cho các mẫu, nhưng phải phân biệt tài liệu đã lập với bộ cấu hình đã được người có trách nhiệm duyệt và được kiểm thử.
6. BB2.6 có các cổng DEC-01..07 riêng; DEC-01 vẫn chờ xem xét, 10 ca SIM-TEST vẫn NOT_RUN.

**Ưu tiên quản trị:** trước hết xác định đúng ứng dụng/repository và môi trường thực tế; giữ hệ thống ngoài phạm vi vận hành hồ sơ thật; xử lý các điều kiện chặn về danh tính/API/dữ liệu/bảo mật và pháp lý theo cổng được duyệt. Không bắt đầu bằng viết thêm tính năng hoặc sửa SQL rời rạc.

## 3. Bản đồ hiện trạng theo nhóm công việc

| Nhóm | Sản phẩm/tài liệu hiện có | Trạng thái thực tế | Khoảng trống chính |
|---|---|---|---|
| Định nghĩa sản phẩm V1.0 | Scope-fit-gap review | ĐÃ CÓ TÀI LIỆU | Chưa chứng minh ứng dụng hiện tại đáp ứng luồng hồ sơ ATTP end-to-end |
| Vị trí việc làm và SOP | Mô tả CEĐT; ma trận 14 nhiệm vụ/SOP | ĐÃ CÓ TÀI LIỆU | Cần khóa quy trình nội bộ, thẩm quyền, đầu vào/đầu ra và người chịu trách nhiệm theo quy định địa phương hiện hành |
| 14 mẫu BB | Ma trận so sánh; bộ programmable criteria và line-by-line crosswalk cho các mẫu BB1.1–BB2.8 | ĐÃ CÓ NHIỀU TÀI LIỆU | Rà soát nguyên văn/hướng dẫn, điều kiện áp dụng, tiêu chí nguyên tử, căn cứ và kiểm thử; không mặc định đã được duyệt cấu hình |
| Router loại hình cơ sở | Facility classification and template routing | ĐÃ CÓ BẢN DỰ THẢO | Chưa khóa pháp lý/nghiệp vụ địa phương, chưa có nghiệm thu đầy đủ 14 nhánh và tình huống biên |
| Pháp lý/TTHC 2.001827 | Legal and authority lock; SOP có danh mục căn cứ | ĐÃ CÓ RÀ SOÁT TÀI LIỆU | Cần xác minh bản ký, quy trình điện tử/nội bộ và phân cấp/ủy quyền còn hiệu lực tại thời điểm cấu hình |
| BB2.6 | Tiêu chí, crosswalk, ma trận muối, SKU/process ID, intake, dataset giả lập, readiness, test spec, decision pack, mapping, technical proposal, test pack | ĐÃ CÓ HỒ SƠ; CHƯA PHÊ DUYỆT TRIỂN KHAI | DEC-01 chờ xem xét; DEC-02/03/05/06 còn thiếu bằng chứng/quyết định; DEC-04 bị khóa; DEC-07 chưa đủ điều kiện |
| Kiến trúc dữ liệu | Mapping logic và các tài liệu security/database | ĐÃ KHẢO SÁT TĨNH/SNAPSHOT | Chưa xác nhận đầy đủ repository ↔ project đang chạy; chưa có mapping vật lý mới được duyệt cho BB2.6; phải chốt quan hệ hồ sơ gốc |
| Auth/API | Auth integration review; SAFETY_REVIEW | ĐÃ KHẢO SÁT TĨNH | Chưa chứng minh Auth/session/JWT/middleware và kiểm soát quyền ở runtime; cần kiểm tra lớp bảo vệ hạ tầng nếu có |
| DB/RLS/RPC/Storage | DB hardening review, RLS role design, RPC/RLS compatibility matrix, SQL review drafts | ĐÃ CÓ PHÁT HIỆN VÀ THIẾT KẾ | Không thực thi SQL; cần chốt phân công, GRANT/RLS/RPC/Storage và kiểm thử đúng role/JWT |
| Kiểm thử/chất lượng | Unit/CI lịch sử và bộ test nghiệp vụ/BB2.6 | CHƯA ĐỦ BẰNG CHỨNG | Cần kiểm tra trạng thái CI hiện tại; bổ sung test tích hợp, bảo mật, quyền, xuất Word, tải, lỗi OCR, hồi quy |
| Vận hành/triển khai | Có ghi nhận Preview và lịch sử CI trong SAFETY_REVIEW | CHƯA XÁC MINH ĐẦY ĐỦ | Chưa xác minh quyền bảo vệ Preview, cấu hình hiện hành, giám sát, backup/restore, rollback và kiểm soát secrets |

## 4. Các cổng công việc toàn dự án — thứ tự đề xuất

### G0 — Khóa phạm vi và xác định đúng hệ thống
**Mục tiêu:** không sửa nhầm repository/project hoặc môi trường.

Việc cần làm:
1. Chủ dự án xác nhận repository/branch nào là nguồn ứng dụng cần phát triển; xác nhận có repository khác đang chạy Auth hay không.
2. Đầu mối kỹ thuật xác nhận quan hệ giữa repository, Vercel/hosting, Supabase project và môi trường DEV/STAGING/PRODUCTION.
3. Lập sơ đồ thành phần và luồng dữ liệu; không đưa secret/token vào tài liệu.
4. Phân loại môi trường và xác nhận môi trường thử nghiệm không chứa hồ sơ thật.

Sản phẩm nghiệm thu:
- Sơ đồ repository → frontend → API → Auth → DB → Storage → Gemini → hosting.
- Danh mục project ID/môi trường/owner ở mức không bí mật.
- Bằng chứng môi trường thử nghiệm độc lập và không trỏ Production.

Điều kiện dừng: chưa xác định được đúng ứng dụng/project hoặc chưa chứng minh cô lập thì không truy vấn/ghi dữ liệu, không nạp dataset, không chạy test tích hợp.

### G1 — Chốt nghiệp vụ, pháp lý và cấu hình mẫu
**Mục tiêu:** chỉ lập trình những quy tắc có căn cứ và có người chịu trách nhiệm phê duyệt.

Việc cần làm:
1. Đối chiếu TTHC 2.001827, thành phần hồ sơ, thời hạn, cơ quan có thẩm quyền và quy trình nội bộ Phú Thọ theo văn bản chính thức còn hiệu lực.
2. Rà soát 14 mẫu BB theo nguyên văn biểu mẫu và hướng dẫn; ghi rõ điều kiện áp dụng, tiêu chí, bằng chứng, phương pháp, điểm dừng và hoạt động con người.
3. Rà soát QCVN/TCVN theo đúng sản phẩm/công đoạn; quản lý phiên bản và thời điểm áp dụng.
4. Chốt router loại hình cơ sở, quy tắc nhiều hoạt động/nhiều địa điểm/nhiều mẫu; không tự loại trừ hoặc tự chọn mẫu khi chưa đủ dữ kiện.
5. Chỉ định người rà soát pháp lý/nghiệp vụ và người phê duyệt cấu hình.

Sản phẩm nghiệm thu:
- Bảng căn cứ pháp lý có nguồn chính thức, hiệu lực, điều khoản, phạm vi, ngày áp dụng và người xác minh.
- Bộ cấu hình tiêu chí/mẫu được duyệt phiên bản.
- Ma trận router và test cases cho nhánh đúng/sai/thiếu/mâu thuẫn/không áp dụng.
- Biên bản phê duyệt nghiệp vụ.

Điều kiện dừng: căn cứ, thẩm quyền, mẫu hoặc tiêu chí chưa được xác minh thì giữ ở trạng thái dự thảo; không hard-code.

### G2 — Chốt mô hình dữ liệu và trách nhiệm hồ sơ
**Mục tiêu:** xác định một nguồn sự thật cho hồ sơ và mọi bằng chứng.

Việc cần làm:
1. Làm rõ quan hệ giữa `attp_dossiers` và `cases/case_versions`; chỉ định hồ sơ gốc và quy tắc đồng bộ/di trú nếu có.
2. Chốt mô hình phân công: người giao, người chủ trì, người phối hợp, lãnh đạo theo phạm vi đơn vị, thay thế/thu hồi.
3. Chốt liên kết Hồ sơ → Tài liệu → Phiên bản → Dữ kiện → Tiêu chí → Bằng chứng → Đánh giá → Báo cáo → Audit event.
4. Với BB2.6, bổ sung tầng Facility/Location/SKU/ProductVersion/ProcessStep/Lot/EvidenceLink và quan hệ với hồ sơ chung; không tạo hai nguồn dữ liệu cho cùng một trường.
5. Chốt chính sách lưu trữ, phiên bản, chống sửa/xóa lịch sử và thời hạn lưu theo quy định được xác minh.

Sản phẩm nghiệm thu:
- ERD/mapping vật lý có nguồn catalog và ngày khảo sát.
- Data dictionary, quy tắc khóa/quan hệ/toàn vẹn.
- Ma trận phân công và quyền nghiệp vụ được chủ nghiệp vụ duyệt.
- Kế hoạch migration/rollback chỉ ở dạng thiết kế review trước khi phê duyệt.

Điều kiện dừng: chưa chốt hồ sơ gốc/phân công thì không viết policy RLS cuối cùng và không tạo schema/migration.

### G3 — Khóa bảo mật và kiến trúc truy cập
**Mục tiêu:** mọi yêu cầu nghiệp vụ đều xác định được người gọi, quyền và phạm vi hồ sơ.

Việc cần làm:
1. Xác minh Auth/session ở frontend; xác minh JWT ở Express cho mọi route nghiệp vụ.
2. Thiết kế middleware 401/403, kiểm tra tài khoản hoạt động, vai trò từ DB, phân công và trạng thái hồ sơ.
3. Không tin user_id/role/assignee/department do client gửi; không đưa service_role vào frontend.
4. Đối chiếu GRANT + RLS + RPC + Storage; sửa lỗi helper/RPC chỉ sau khi có thiết kế được duyệt.
5. Xác minh leaked-password protection, rate limiting theo người dùng/IP, quota/chi phí Gemini, kích thước/tần suất batch, timeout và chống lạm dụng.
6. Xác minh Preview/hosting có bảo vệ phù hợp; kiểm tra secrets, log, backup/restore và dữ liệu gửi Gemini.
7. Thiết kế audit trail có actor, vai trò tại thời điểm, hành động, đối tượng, thời gian, lý do, dữ liệu trước/sau hoặc phiên bản, request ID.

Sản phẩm nghiệm thu:
- Sơ đồ luồng xác thực và ma trận route × role × dossier scope × state.
- Bằng chứng cấu hình môi trường và bảo vệ Preview.
- Bộ test API/Auth/RLS/GRANT/RPC/Storage âm/dương.
- Báo cáo security review và biên bản chấp thuận rủi ro còn lại.

Điều kiện dừng: chưa xác minh bảo vệ API và quyền truy cập thì không mở công khai, không xử lý hồ sơ thật.

### G4 — Thiết kế và thực hiện V1.0 theo luồng công việc
**Mục tiêu:** biến SOP thành một luồng hồ sơ ATTP thống nhất, không mở rộng thành hệ thống quản lý cơ quan.

Phạm vi chức năng theo thứ tự:
1. Tạo hồ sơ và gắn mã tiếp nhận.
2. Tải/lưu nguyên bản, hash, phiên bản và metadata tệp.
3. OCR/trích xuất; trạng thái đọc thành công/một phần/thất bại; chỉ ra trang/vị trí.
4. Phân loại tài liệu; công chức xác nhận loại chưa chắc chắn.
5. Kiểm tra thành phần hồ sơ theo đúng TTHC.
6. Trích xuất dữ kiện có provenance; không tự điền dữ liệu thiếu.
7. Chọn bộ tiêu chí theo mẫu/căn cứ/phiên bản đã duyệt.
8. Đối chiếu dữ kiện và bằng chứng từng tiêu chí; tách dữ kiện, suy luận AI, quy tắc và kết quả công chức.
9. Tiếp nhận bằng chứng thẩm định thực tế do Đoàn/công chức nhập và xác nhận.
10. Tổng hợp thiếu sót/mâu thuẫn/kiến nghị; lập dự thảo báo cáo Word.
11. Công chức kiểm tra, chỉnh sửa, xác nhận; lưu audit trail và gói hồ sơ.

Sản phẩm nghiệm thu:
- Một hồ sơ kiểm thử đi xuyên suốt luồng.
- Báo cáo Word có đầy đủ tiêu chí, nguồn, trang/vị trí, căn cứ, trạng thái và nhãn dự thảo.
- Kiểm tra không tự cấp/từ chối giấy; không tự lấy mẫu/chỉ định chỉ tiêu/kết luận thay con người.

### G5 — Kiểm thử, nghiệm thu và triển khai có kiểm soát
**Mục tiêu:** chứng minh hành vi thực tế, không nghiệm thu bằng đọc code.

Các nhóm kiểm thử:
- Unit/component/API/integration/end-to-end.
- Hồ sơ thiếu/sai/mâu thuẫn, PDF scan mờ, file lỗi, file nhiều trang, nhiều tệp.
- Đúng/sai/thiếu quyền, giả mạo user/role, truy cập chéo hồ sơ, thu hồi phân công.
- RLS/GRANT/RPC/Storage dưới role/JWT thực tế; không dùng service_role để kết luận RLS.
- SIMULATED/REAL boundary ở UI/API/DB/Storage/export.
- Xuất Word, định dạng, tiếng Việt, số liệu, nguồn trích dẫn.
- Tải, timeout, quota, rate limiting, log, backup/restore, rollback và hồi quy.

Sản phẩm nghiệm thu:
- Test plan, build/CI artifact, test log, bằng chứng, defect register.
- Báo cáo kiểm thử bảo mật và nghiệp vụ.
- Biên bản nghiệm thu của người có trách nhiệm.
- Kế hoạch release/rollback được duyệt.

Điều kiện dừng: còn lỗi nghiêm trọng/cao về xác thực, phân quyền, rò rỉ dữ liệu, sai căn cứ hoặc lẫn SIMULATED/REAL thì không triển khai công khai/không đưa hồ sơ thật vào.

## 5. Các quyết định và cổng chuyên biệt BB2.6

BB2.6 tiếp tục chịu các cổng DEC-01..DEC-07 trong:
- `ATTP-V1-BB2.6-DEC-01-submission-note.md`
- `ATTP-V1-BB2.6-decision-register-and-approval-pack.md`
- `ATTP-V1-BB2.6-integration-test-specification.md`

Trạng thái tại HEAD rà soát:
- DEC-01: CHỜ XEM XÉT; phiếu vẫn là dự thảo.
- DEC-02: chưa có bằng chứng môi trường test cô lập.
- DEC-03: mới có mapping logic/repository; chưa có mapping vật lý được duyệt.
- DEC-04: CHƯA ĐƯỢC PHÉP TRIỂN KHAI.
- DEC-05: chưa đủ bằng chứng Auth/API/RLS/GRANT/RPC/Storage/audit trail thực tế.
- DEC-06: dataset SIM-BB2.6-001 chưa có phê duyệt thực thi/manifest hoàn chỉnh.
- DEC-07: chưa đủ điều kiện; 10 ca SIM-TEST-01..10 vẫn NOT_RUN.

Không lấy việc người dùng yêu cầu tiếp tục rà soát làm thay thế phê duyệt nghiệp vụ/nội bộ. Không kết nối Supabase, nạp dataset hoặc chạy test tích hợp khi chưa có phạm vi cho phép và các cổng tương ứng.

## 6. Danh sách việc đã có — không tạo lại

| Tài liệu | Vai trò trong dự án |
|---|---|
| `ATTP-V1-scope-fit-gap-review.md` | Quyết định phạm vi sản phẩm V1.0 và khoảng cách hiện trạng |
| `ATTP-V1-electronic-officer-job-description.md` | Mô tả vị trí/nhiệm vụ CEĐT |
| `ATTP-V1-task-matrix-and-standard-operating-procedure.md` | 14 nhiệm vụ, thao tác, đầu vào/đầu ra, điểm dừng, test |
| `ATTP-V1-13-template-comparison-matrix.md` | Đối chiếu cấu trúc 14 mẫu BB |
| `ATTP-V1-BB*-programmable-criteria.md` và `*-line-by-line-crosswalk.md` | Bộ tiêu chí/crosswalk theo mẫu |
| `ATTP-V1-facility-classification-and-template-routing.md` | Điều hướng loại hình cơ sở và mẫu |
| `ATTP-V1-TTHC-2.001827-legal-and-authority-lock.md` | Khóa pháp lý/thẩm quyền TTHC mục tiêu |
| `ATTP-application-auth-integration-review.md` | Khoảng trống Auth/API ở ứng dụng |
| `ATTP-database-hardening-review.md` | Snapshot quyền bảng/helper và bản SQL review |
| `ATTP-rls-role-design.md` | Mô hình phân công và RLS mục tiêu |
| `ATTP-rpc-rls-compatibility-matrix.md` | Rủi ro RPC/GRANT/RLS và thứ tự kiểm thử |
| `ATTP-V1-BB2.6-*` | Hồ sơ nghiệp vụ, pháp lý, dữ liệu, test và quyết định riêng BB2.6 |

## 7. Các việc không được làm trong trạng thái hiện tại

- Không merge vào main hoặc deploy Production.
- Không thay đổi Supabase schema/data/RLS/GRANT/RPC/Storage.
- Không thay đổi Vercel secrets, domain, deployment protection hoặc cấu hình Production.
- Không nạp dữ liệu giả lập vào môi trường có hồ sơ thật.
- Không dùng hồ sơ cơ sở thật cho thử nghiệm trước khi có bảo vệ dữ liệu và phê duyệt.
- Không viết migration/policy chỉ để xử lý một lỗi RPC mà chưa chốt mô hình phân công và quyền.
- Không bật quy tắc pháp lý/tiêu chí chưa được xác minh và phê duyệt.
- Không tuyên bố PASS/hoàn thành từ rà soát tĩnh hoặc tài liệu dự thảo.
- Không để AI tự kết luận Đạt/Không đạt, tự lấy mẫu, chỉ định chỉ tiêu, ký, phát hành hoặc quyết định cấp giấy.

## 8. Hành động an toàn có thể thực hiện ngay

Trong lần rà soát này, hành động phù hợp là tạo sổ điều phối tổng thể này để gom các đề xuất đã tồn tại, xác định thứ tự phụ thuộc và tránh lặp lại công việc. Không có cơ sở để tự thực hiện thay đổi kỹ thuật hoặc kết nối dịch vụ.

**Bước làm việc kế tiếp sau tài liệu này:** chủ dự án/đầu mối kỹ thuật xác nhận G0 — đúng repository, đúng ứng dụng, đúng Supabase project và sơ đồ môi trường. Song song, đầu mối nghiệp vụ chuẩn bị xác nhận bộ căn cứ/quy trình địa phương. Chỉ sau khi G0 có bằng chứng mới mở các khảo sát chỉ đọc tiếp theo theo phạm vi được duyệt.

## 9. Nhật ký rà soát và giới hạn

- Đã kiểm tra cây repository gồm 80 tệp tại HEAD nêu trên và 100 commit gần nhất do API trả về.
- Đã đọc/đối chiếu các tài liệu chính về scope-fit-gap, SOP, router, ma trận 14 mẫu, Auth, DB hardening, RLS, RPC/RLS và BB2.6.
- Đây là rà soát repository và tài liệu, không phải kiểm toán toàn bộ runtime, không xác minh deployment hiện hành, không kiểm thử xâm nhập, không xác minh pháp lý độc lập toàn bộ văn bản.
- Các kết quả từ tài liệu security/database là snapshot theo thời điểm/commit ghi trong từng tài liệu; cần khảo sát lại trước mọi thay đổi.
- Không sửa mã nguồn, API, schema, dữ liệu, RLS, RPC, Storage, secrets, Vercel, Supabase hoặc Production trong bước tổng hợp này.

## 10. Kiểm tra lại đề xuất bước tiếp theo — xác nhận trạng thái (02/12/2026)

Đã kiểm tra lại trực tiếp nhánh `safety-review/attp-audit-hardening`, cây repository và lịch sử commit; đồng thời đọc lại sổ điều phối này, sổ quyết định BB2.6, phiếu DEC-01, báo cáo kiểm toán tổng thể, `SAFETY_REVIEW.md` và báo cáo tích hợp Auth/API.

Kết quả tại thời điểm kiểm tra:
- HEAD hiện tại: `e12a076b87c283d1762f6e0fd15c18822ae37151`.
- Repository có 81 tệp; commit mới nhất vẫn là commit tạo sổ điều phối toàn dự án. Không thấy commit mới hơn ghi nhận phê duyệt hoặc thay đổi phạm vi triển khai.
- Sổ điều phối toàn dự án đã có G0–G5 và chỉ rõ G0 là bước tiếp theo; không cần tạo thêm một bản kế hoạch song song.
- Phiếu DEC-01 vẫn ghi DỰ THẢO TRÌNH XEM XÉT — CHƯA PHÊ DUYỆT; sổ DEC ghi DEC-01 CHỜ XEM XÉT. Không tìm thấy người phê duyệt, ngày, kết quả hoặc biên bản mới trong repository.
- DEC-02 chưa có bằng chứng môi trường kiểm thử cô lập; DEC-03 mới có mapping logic/repository, chưa có mapping vật lý được duyệt; DEC-04 vẫn chưa được phép triển khai; DEC-05 chưa đủ bằng chứng Auth/API/RLS/GRANT/RPC/Storage/audit trail; DEC-06 chưa có phê duyệt dataset/manifest; DEC-07 chưa đủ điều kiện và 10 ca SIM-TEST vẫn NOT_RUN.
- `SAFETY_REVIEW.md` vẫn ghi các điều kiện chặn về xác thực/phân quyền API, rate limiting/kiểm soát ngân sách AI, bảo vệ Preview, kiểm toán lưu trữ/log và xác minh căn cứ pháp lý. Các phát hiện này là rà soát tĩnh theo commit/thời điểm ghi trong tài liệu; chưa được coi là kiểm thử runtime mới.
- Báo cáo Auth integration tiếp tục chỉ ra repository đã rà soát chưa chứng minh có Supabase Auth/DB trong ứng dụng; chưa đủ cơ sở kết luận đây chắc chắn là ứng dụng đang chạy hoặc không có lớp bảo vệ ngoài nền tảng.

### Quyết định điều phối sau lần kiểm tra

**Không tạo lại tài liệu kế hoạch; giữ nguyên thứ tự G0–G5.** Bước tiếp theo vẫn là G0, nhưng có hai phần việc phải do đúng chủ thể cung cấp/xác nhận:

1. Chủ dự án/đầu mối kỹ thuật xác nhận repository và nhánh là nguồn ứng dụng cần phát triển; xác nhận ứng dụng nào đang chạy, quan hệ với hosting/Vercel, Supabase project và môi trường DEV/STAGING/PRODUCTION. Không suy đoán từ tên project hoặc tài liệu snapshot.
2. Đầu mối nghiệp vụ xác nhận bộ căn cứ, quy trình nội bộ, phân cấp/ủy quyền và người có trách nhiệm phê duyệt cấu hình hiện hành tại Phú Thọ.

Phần có thể tự thực hiện an toàn trong phạm vi phiên này đã hoàn thành: kiểm tra lại repository/tài liệu và xác nhận không có thay đổi trạng thái quyết định. Phần không thể tự xác nhận thay chủ dự án/đầu mối có thẩm quyền là danh tính hệ thống đang chạy, môi trường triển khai và phê duyệt DEC-01.

### Giới hạn hành động

Không kết nối hoặc truy vấn Supabase; không thay đổi Auth/RLS/GRANT/RPC/Storage; không thay đổi Vercel/secrets/deployment; không nạp dữ liệu, chạy test tích hợp, sửa code/API/schema, merge hoặc tác động Production. Việc người dùng yêu cầu rà soát/tiếp tục không thay thế quyết định DEC-01 hay phê duyệt kỹ thuật/nghiệp vụ riêng.

**Kết luận:** đề xuất bước tiếp theo đã có và đã được làm rõ. Không phát sinh một bước tài liệu mới. Giữ G0 làm điểm thực hiện kế tiếp; chờ xác nhận đúng hệ thống/môi trường và quyết định cần thiết trước khi mở các cổng sau.

## 11. Mở rộng rà soát toàn bộ các nhánh GitHub — hiệu chỉnh kết luận G0 (02/12/2026)

### 11.1. Lý do cập nhật

Lần rà soát trước chủ yếu kiểm tra nhánh `safety-review/attp-audit-hardening`. Cách kiểm tra đó chưa đủ để kết luận về toàn bộ repository vì repository còn nhiều nhánh phát triển khác. Đặc biệt, các nhánh triển khai Supabase Auth và DocuGuard V2 đã có mã nguồn xác thực/phân quyền mà nhánh safety-review không chứa.

Vì vậy, kết luận trước rằng “repository chưa chứng minh có Supabase Auth/DB” chỉ đúng với mã nguồn/nhánh đã khảo sát tại thời điểm đó; không được khái quát thành kết luận cho tất cả nhánh của repository.

### 11.2. Danh mục nhánh đã phát hiện và kiểm tra

| Nhánh | HEAD tại lần kiểm tra | Bằng chứng nội dung | Ý nghĩa và giới hạn |
|---|---|---|---|
| `main` | `695d3386b83cd7029ded4cadac193b56679ddb5f` | 24 tệp; mã nguồn ứng dụng cũ, không thấy module Auth/Supabase trong cây đã đọc | Không nên mặc định là nhánh phát triển mới nhất |
| `security/supabase-auth-implementation` | `ce84520f5012250af3b81be0d0edbab889910d83` | Có `server/auth.ts`, `src/utils/auth.ts`, `tests/auth.test.ts`; các route parse/audit/batch/chat gắn `requireAppRole` | Đã có triển khai Auth ở mức mã nguồn và unit test; chưa tự chứng minh runtime/CI/DB/RLS |
| `security/supabase-auth-integration-plan` | `2634d9de94f91d9e490fd112337272f12d687735` | Có `SECURITY_REMEDIATION_PLAN.md` | Là nhánh kế hoạch; không đồng nhất với nhánh đã triển khai Auth |
| `feature/docuguard-v2-hardening` | `417cd5233ac0ee8709d6cb33aa5d5a0d615a91bc` | 54 tệp; có `server/auth.ts`, `src/utils/auth.ts`, `tests/auth.test.ts`, `AttpDossierReview`, `AdminUsers`, 00–08 kiến trúc; các route chính gắn `requireAppRole` | Đây là nhánh được tài liệu `04_PROJECT_STATE_AND_HANDOVER.md` ghi nhận là nhánh phát triển; là ứng viên nhánh làm việc chính theo hồ sơ hiện có, chưa phải xác nhận deployment |
| `feature/attp-dossier-review-v1` | `f15b50b714a66d4e3ab7db5895e2423eff8f5dbb` | Có Auth, phân hệ hồ sơ ATTP, OCR và các route được bảo vệ | Nhánh tính năng nền; cần đối chiếu với V2 trước khi chọn cherry-pick/merge |
| `feature/admin-role-management-v1` | `2b798c132de32ccc5f705b1c5edae77e8ff69f0f` | Có Auth, endpoint quản trị người dùng | Nhánh tính năng chuyên biệt; không mặc định là nhánh chính |
| `work/attp-ocr-integration-20261111` | `579957b8bfe7a53d9da913a09bce114732e4791f` | Có Auth, hồ sơ ATTP/OCR và các route được bảo vệ | Nhánh công việc OCR; cần đối chiếu trước khi hợp nhất |
| `docs/project-consolidation-20261118` | `5f3bca3e18332bfa6b49e0f00adcde26079dca77` | 32 tệp; tài liệu tổng hợp dự án | Nhánh tài liệu, không tự xem là nhánh ứng dụng |
| `safety-review/attp-audit-hardening` | `2c780e133ae7a068df540659134ba68ee36bb2aa` | 81 tệp; có hồ sơ kiểm toán, BB2.6 và sổ điều phối | Nhánh rà soát/tài liệu hiện tại; không đại diện cho toàn bộ mã nguồn phát triển |
| `safety-review/legal-rule-warnings` | `8dc5b56cbbd16ca1df2a3e6507bec7c8ecd9be14` | Nhánh cảnh báo quy tắc pháp lý | Cần đối chiếu nội dung nếu chuẩn bị hợp nhất quy tắc |
 
Danh mục trên là các nhánh trả về từ GitHub tại thời điểm truy vấn; HEAD có thể thay đổi. Các SHA là mốc kiểm tra, không phải xác nhận đã triển khai.

### 11.3. Xác minh Auth ở các nhánh phát triển

Đã đọc trực tiếp `server.ts`, `server/auth.ts`, `src/utils/auth.ts`, `package.json` và `tests/auth.test.ts` ở các nhánh liên quan.

Trên `feature/docuguard-v2-hardening`:
- `server.ts` import `requireAppRole` và gắn middleware cho `/api/parse-document`, `/api/audit-document`, `/api/batch-audit-documents`, `/api/chat`, `/api/ai-status`, `/api/session` và `/api/admin/users`.
- `server/auth.ts` xác minh bearer token qua Supabase Auth, đọc trạng thái tài khoản và vai trò, fail-closed khi cấu hình/xác minh không khả dụng; không tin role do client gửi.
- `src/utils/auth.ts` có các luồng đăng nhập, phiên, đổi mật khẩu và thao tác xác thực phía trình duyệt.
- `tests/auth.test.ts` có unit tests cho thiếu token, thiếu cấu hình, tài khoản không hoạt động, vai trò không hợp lệ và trường hợp được phép.

Trên `security/supabase-auth-implementation`, `feature/attp-dossier-review-v1`, `feature/admin-role-management-v1` và `work/attp-ocr-integration-20261111`, cũng tìm thấy mã Auth và middleware ở các route chính theo từng phạm vi nhánh.

**Giới hạn:** đây là xác minh mã nguồn và sự hiện diện của test, không phải kết quả chạy test tại lần rà soát này. Chưa chứng minh được:
- biến môi trường Supabase của từng deployment đang trỏ đúng project;
- schema, RLS, GRANT, RPC, Storage thực tế tương thích với mã;
- tài khoản/role thực tế và phân công hồ sơ hoạt động đúng;
- các route được bảo vệ ở môi trường đang chạy;
- CI hiện tại pass cho đúng HEAD;
- Preview hiện hành được bảo vệ và không chứa dữ liệu nhạy cảm.

### 11.4. Hiệu chỉnh kết luận và quyết định G0

1. **Đã xác định được ứng viên nhánh phát triển theo tài liệu dự án:** `feature/docuguard-v2-hardening`, vì `docs/architecture/04_PROJECT_STATE_AND_HANDOVER.md` trên nhánh đó ghi rõ nhánh phát triển được ghi nhận là nhánh này; nhánh nền từng ghi nhận là `feature/attp-dossier-review-v1`.
2. **Chưa xác định được nhánh đang gắn với deployment thực tế:** không có bằng chứng deployment hiện hành tương ứng SHA/branch, cũng chưa xác minh Vercel/hosting runtime.
3. **Đã xác minh có triển khai Auth trong mã ở nhánh V2 và các nhánh tính năng:** vì vậy phải thay cách diễn đạt “chưa có Auth” bằng “đã có mã Auth ở các nhánh phát triển; chưa xác minh runtime và tích hợp với project/môi trường đang chạy”.
4. **Không được sửa nhánh safety-review để thay thế nhánh V2 hoặc tự merge/cherry-pick:** việc chọn nhánh chuẩn cần tuân theo sổ bàn giao, PR, CI và xác nhận của chủ dự án.
5. **G0 đã tiến thêm một phần:** đã nhận diện ứng viên nhánh phát triển và các nhánh có Auth; vẫn chưa đóng G0 vì thiếu xác nhận deployment/hosting, Supabase project thực tế, môi trường và quyền kiểm tra tương ứng.

### 11.5. Bước tiếp theo nhỏ nhất có giá trị

Không tạo thêm kế hoạch mới. Thực hiện theo trình tự sau khi xác định đúng phạm vi:

- Đối chiếu `feature/docuguard-v2-hardening` với các nhánh Auth/dossier/admin/OCR và `main`; lập bảng khác biệt theo tệp/commit/feature, xác định thay đổi nào đã nằm trong V2 và thay đổi nào còn phân nhánh.
- Kiểm tra trạng thái PR/CI gắn với HEAD của nhánh V2 và nhánh review; không suy ra CI pass từ commit cũ.
- Đối chiếu hồ sơ bàn giao với deployment/hosting hiện hành theo quyền được cấp; không truy cập hoặc vượt qua SSO protection.
- Chỉ sau khi chủ dự án xác nhận nhánh chuẩn và môi trường được phép khảo sát mới kiểm tra chỉ đọc Supabase schema/RLS/GRANT/RPC/Storage. Không dùng service_role để chứng minh RLS.

**Không thực hiện trong lần cập nhật:** không merge, cherry-pick, sửa code, chạy workflow, thay đổi Supabase/Vercel/secrets, nạp dữ liệu, truy cập Preview được bảo vệ hoặc triển khai Production.

**Kết luận G0 sau hiệu chỉnh:** không còn đúng nếu nói dự án chỉ có một nhánh review và chưa có mã Auth. Repository có nhiều nhánh, trong đó `feature/docuguard-v2-hardening` là ứng viên nhánh phát triển được sổ bàn giao ghi nhận và có Auth ở mức mã nguồn. G0 vẫn chưa hoàn tất vì chưa xác minh được nhánh/deployment thực tế và Supabase project đang vận hành.



## 12. Đối chiếu sâu các nhánh phát triển, PR và CI theo HEAD (02/12/2026)

### 12.1. Mốc repository/nhánh tại thời điểm kiểm tra

Đã truy vấn lại GitHub branches và pull requests. Repository có 10 nhánh; các HEAD được GitHub trả về:

| Nhánh | HEAD |
|---|---|
| `main` | `695d3386b83cd7029ded4cadac193b56679ddb5f` |
| `feature/docuguard-v2-hardening` | `417cd5233ac0ee8709d6cb33aa5d5a0d615a91bc` |
| `feature/attp-dossier-review-v1` | `f15b50b714a66d4e3ab7db5895e2423eff8f5dbb` |
| `feature/admin-role-management-v1` | `2b798c132de32ccc5f705b1c5edae77e8ff69f0f` |
| `security/supabase-auth-implementation` | `ce84520f5012250af3b81be0d0edbab889910d83` |
| `security/supabase-auth-integration-plan` | `2634d9de94f91d9e490fd112337272f12d687735` |
| `work/attp-ocr-integration-20261111` | `579957b8bfe7a53d9da913a09bce114732e4791f` |
| `safety-review/legal-rule-warnings` | `8dc5b56cbbd16ca1df2a3e6507bec7c8ecd9be14` |
| `safety-review/attp-audit-hardening` | `a239530d02eff55bd9ffc780cb071cc4b40b9c0f` |
| `docs/project-consolidation-20261118` | `5f3bca3e18332bfa6b49e0f00adcde26079dca77` |

HEAD là mốc kiểm tra, không phải bằng chứng triển khai. Mọi so sánh sau này phải truy vấn lại HEAD trước khi hành động.

### 12.2. Kết quả so sánh quan hệ commit và thay đổi còn phân nhánh

Đã dùng GitHub compare API để so sánh V2 với các nhánh liên quan:

| Nhánh so với V2 | Kết quả compare | Nhận định |
|---|---|---|
| Auth implementation | V2 chứa lịch sử mới hơn; nhánh Auth không có commit riêng đi trước V2 trong phép so sánh | Mã Auth ở nhánh chuyên biệt đã được kế thừa trong lịch sử V2; không cần cherry-pick lại theo trạng thái compare hiện tại |
| Dossier review | V2 chứa lịch sử mới hơn; nhánh dossier không có commit riêng đi trước V2 | Nhánh tính năng hồ sơ đã được kế thừa; không nhập lại toàn nhánh |
| Admin role management | V2 chứa lịch sử mới hơn; nhánh admin không có commit riêng đi trước V2 | Nhánh quản trị đã được kế thừa theo lịch sử commit; vẫn cần kiểm thử hành vi thực tế |
| Main | V2 có lịch sử mới hơn main | Main không phải bản có đầy đủ thay đổi V2 theo mốc hiện tại |
| OCR integration | Hai nhánh phân kỳ; nhánh OCR có 10 commit chưa nằm trong V2, V2 có 53 commit không nằm trong nhánh OCR | Có phần thay đổi OCR cần review chọn lọc; không merge/cherry-pick nguyên nhánh |
| Legal rule warnings | Hai nhánh phân kỳ; nhánh legal warnings có 9 commit chưa nằm trong V2, V2 có 163 commit không nằm trong nhánh này | Có thay đổi cảnh báo pháp lý và test riêng cần review chọn lọc |
| Safety review ATTP | Hai nhánh phân kỳ; nhánh safety review có 99 commit chưa nằm trong V2, V2 có 163 commit không nằm trong nhánh này | Chủ yếu là gói tài liệu kiểm toán/BB2.6 và hồ sơ quyết định; không nhập nguyên nhánh vào ứng dụng |

Lưu ý: số ahead/behind là quan hệ commit của GitHub compare tại thời điểm gọi, không phải số chức năng đã nghiệm thu. Kết luận “đã kế thừa” chỉ nói về quan hệ lịch sử commit; không chứng minh mọi hành vi của tính năng đã chạy đúng.

### 12.3. Phát hiện cụ thể ở hai nhánh còn phân kỳ

**OCR — `work/attp-ocr-integration-20261111`:**
- So sánh cho thấy thay đổi khác biệt tại `index.html`, `src/components/AttpDossierReview.tsx`, `src/components/DocumentAuditor.tsx`, `src/utils/browserPdfOcr.ts`.
- Bản OCR branch có các giới hạn xử lý kỹ thuật nhìn thấy trực tiếp trong `browserPdfOcr.ts`: tệp tối đa 25 MB; PDF tối đa 100 trang; giới hạn điểm ảnh/kích thước canvas; hủy tài nguyên trang/canvas/worker; sử dụng tài nguyên OCR phục vụ từ cùng origin.
- Bản V2 có phiên bản `browserPdfOcr.ts` khác và ngắn hơn; vì vậy không được kết luận các biện pháp giới hạn trên đã có trong V2.
- Cần đánh giá cả mặt lợi và rủi ro: giới hạn tài nguyên giúp giảm nguy cơ quá tải trình duyệt, nhưng ngưỡng 25 MB/100 trang/điểm ảnh là giới hạn kỹ thuật của ứng dụng, không phải chuẩn pháp lý hoặc ngưỡng chất lượng OCR đã hiệu chuẩn.

**Cảnh báo pháp lý — `safety-review/legal-rule-warnings`:**
- Khác biệt nằm ở `SAFETY_REVIEW.md`, `server.ts`, `src/utils/auditEngine.ts` và tệp test mới `tests/audit-legal-heuristics.test.ts`.
- Tệp test có các trường hợp kiểm tra rằng việc khớp từ khóa về hiệu lực văn bản, phân loại A/B/C, nhãn cảnh báo thực phẩm bảo vệ sức khỏe và cụm từ quảng cáo không được tự biến thành kết luận vi phạm; kết quả phải ở mức cảnh báo/xem xét ngữ cảnh.
- Đây là hướng kiểm soát an toàn phù hợp với nguyên tắc không suy luận kết luận pháp lý từ cụm từ đơn lẻ, nhưng chưa được chứng minh đã tích hợp vào V2 hoặc đã chạy test trên V2.
- Cần review diff và test trên nhánh tích hợp riêng sau khi xác định nhánh chuẩn; không cherry-pick trước khi kiểm tra xung đột logic với audit engine hiện tại.

### 12.4. Phát hiện nghiệp vụ cần lưu ý trong V2

Đọc trực tiếp `AttpDossierReview.tsx` trên V2 cho thấy:
- Màn hình hồ sơ có luồng tải danh sách hồ sơ và gọi Supabase REST trực tiếp bằng access token và anon key.
- Checklist mặc định hiện là danh sách cố định gồm thông tin/pháp lý cơ sở, địa điểm/mặt bằng, nhân sự, thiết bị, quy trình, kiểm soát ATTP và tài liệu khác.
- Điều này chưa chứng minh checklist được sinh động theo sản phẩm × hoạt động × cơ sở × phạm vi pháp lý như định hướng tài liệu kiến trúc.
- Việc gọi REST trực tiếp từ trình duyệt không tự chứng minh RLS/GRANT/Storage đã cấu hình đúng; cần kiểm thử bằng JWT của từng vai trò khi có phạm vi read-only/test được phê duyệt.
- Không truy vấn hoặc thay đổi Supabase trong lần rà soát này.

### 12.5. PR và trạng thái CI/checks theo HEAD

Đã truy vấn toàn bộ PR đang mở; hiện có 6 PR, cả 6 đều ở trạng thái `open` và `draft=true`:

| PR | Nội dung | Head → Base | Tình trạng |
|---|---|---|---|
| #1 | Giảm khẳng định tuyệt đối trong thẩm định AI | safety-review/attp-audit-hardening → main | Draft, cập nhật 02/12/2026 |
| #2 | Hạ mức kết luận của quy tắc pháp lý chưa xác minh | safety-review/legal-rule-warnings → main | Draft |
| #3 | Kế hoạch tích hợp Supabase Auth | security/supabase-auth-integration-plan → main | Draft |
| #4 | Tích hợp đăng nhập Supabase và bảo vệ API | security/supabase-auth-implementation → main | Draft |
| #5 | Quản trị tài khoản – danh sách chỉ đọc | feature/admin-role-management-v1 → main | Draft |
| #6 | Không gian thẩm định hồ sơ ATTP theo cơ sở | feature/attp-dossier-review-v1 → feature/admin-role-management-v1 | Draft |

PR #6 có base là nhánh admin, không phải V2 hoặc main. Không tự đổi base hoặc merge; cần quyết định lại cấu trúc PR sau khi xác nhận nhánh chuẩn.

Kiểm tra checks/status theo các HEAD:
- V2: có check `Vercel Preview Comments` thành công và status Vercel “Deployment has completed”; không thấy check TypeScript/build/test tại đúng HEAD V2 trong kết quả check-runs đã truy vấn.
- OCR branch: có Vercel Preview Comments và status Vercel thành công; không thấy check TypeScript/build/test tại đúng HEAD OCR.
- Legal warnings: có TypeScript lint and production build thành công tại HEAD ghi nhận; tuy nhiên không được suy ra test của nhánh này đã chạy nếu tên check chỉ xác nhận lint/build.
- Auth implementation: có TypeScript lint and production build thành công tại HEAD ghi nhận; không thay thế kiểm thử runtime/RLS.
- Dossier review: có Vercel Preview Comments và status Vercel thành công; không thấy check TypeScript/build/test tại đúng HEAD.
- Safety review ATTP: có hai check cùng tên TypeScript lint and production build hoàn tất thành công, cùng Vercel Preview Comments; check trùng cần được đối chiếu run ID nếu dùng làm hồ sơ nghiệm thu.

Đã đọc `.github/workflows/quality.yml` trên V2. Workflow hiện chỉ kích hoạt:
- `pull_request` vào `main`;
- `push` vào `safety-review/attp-audit-hardening`.

Do đó, push trực tiếp vào nhánh V2/OCR/legal warnings không tự kích hoạt workflow chất lượng này theo cấu hình hiện tại. V2 hiện chưa có PR mở hướng vào main trong danh sách PR; vì vậy thiếu bằng chứng CI quality tự động ở đúng HEAD V2 là khoảng trống cấu hình cần xử lý. Không tự sửa workflow khi chưa xác nhận chiến lược nhánh và quy trình CI mong muốn.

### 12.6. Kết luận điều phối và việc đã thực hiện

1. Không cherry-pick lại Auth, dossier review hoặc admin role management vào V2 theo compare hiện tại; lịch sử commit cho thấy các nhánh đó đã được kế thừa.
2. Không merge nguyên nhánh OCR; lập danh sách diff để review chọn lọc bốn tệp và các commit liên quan.
3. Không merge nguyên nhánh legal warnings; review chọn lọc các thay đổi audit engine, server và test để bảo đảm không làm sai luồng hiện tại.
4. Giữ PR #1–#6 ở trạng thái hiện tại; không đổi base, không chuyển draft thành ready, không merge.
5. Bổ sung yêu cầu kiểm soát CI: workflow chất lượng phải chạy trên nhánh phát triển chuẩn và các PR tích hợp vào nhánh đó; trước khi sửa cần xác nhận chiến lược nhánh.
6. Không coi Vercel status thành công là bằng chứng build/test nghiệp vụ hoặc xác minh runtime Auth/DB/RLS.
7. Đã hoàn tất bước rà soát compare, PR và check-runs theo các HEAD được GitHub trả về; chưa chạy test cục bộ hoặc test tích hợp, không truy cập Preview được bảo vệ và không khảo sát Supabase.

### 12.7. Bước tiếp theo đề xuất sau lần rà soát này

Thứ tự nhỏ nhất có giá trị:
- **G0-A:** Chủ dự án/đầu mối kỹ thuật xác nhận `feature/docuguard-v2-hardening` có tiếp tục là nhánh phát triển chuẩn hay không; xác nhận Vercel project/deployment và Supabase project/môi trường tương ứng.
- **G0-B:** Sau khi xác nhận nhánh chuẩn, review diff OCR và legal warnings theo từng commit/tệp; lập quyết định tích hợp có kiểm soát, không merge tự động.
- **G0-C:** Thiết kế sửa workflow CI để chạy trên nhánh phát triển chuẩn và PR vào nhánh đó; chỉ thực hiện sau khi chốt chiến lược nhánh.
- **G0-D:** Chỉ sau khi có phạm vi read-only được xác nhận mới đối chiếu Supabase schema/RLS/GRANT/RPC/Storage với các truy vấn của V2.
- **G1/G3:** Kiểm thử các rủi ro nghiệp vụ checklist cố định, OCR resource limits, legal warning heuristics, Auth và quyền theo role trước khi mở luồng hồ sơ thật.

**Trạng thái G0:** đã hoàn tất thêm phần đối chiếu GitHub branch/PR/CI tĩnh; chưa đóng G0 tổng thể vì chưa xác nhận được ứng dụng/deployment đang vận hành, project Supabase và nhánh chuẩn cuối cùng.

**Giới hạn hành động:** không merge/cherry-pick, không sửa code/workflow, không chạy workflow, không thay đổi Supabase/Vercel/secrets, không nạp dữ liệu, không truy cập/bypass Preview SSO và không triển khai Production.


## 13. Review nội dung diff OCR và legal warnings ở mức mã nguồn (02/12/2026)

### 13.1. OCR — các thay đổi có giá trị và các thay đổi không được nhập nguyên trạng

Đã đọc các phiên bản đối chiếu của `index.html`, `AttpDossierReview.tsx`, `DocumentAuditor.tsx` và `browserPdfOcr.ts`.

**Những điểm có giá trị cần đưa vào backlog xem xét:**
- Giới hạn kích thước tệp, số trang PDF, kích thước canvas và tổng điểm ảnh nhằm tránh cấp phát bộ nhớ quá lớn.
- Giải phóng canvas, page và worker trong các nhánh lỗi/thành công.
- Hỗ trợ OCR ảnh và PDF scan có giới hạn tài nguyên rõ ràng.
- Metadata trang, confidence và trạng thái cần kiểm tra phải được bảo toàn xuyên suốt luồng thẩm định.

**Những điểm không được sao chép từ OCR branch sang V2:**
- `DEFAULT_CHECKLIST` trong OCR branch đặt `required: true` cho sáu nhóm tài liệu chung (thông tin pháp lý, địa điểm, nhân sự, thiết bị, quy trình, kiểm soát ATTP). Chưa có căn cứ để coi tất cả các nhóm này là thành phần hồ sơ TTHC bắt buộc cho mọi loại cơ sở/hoạt động. V2 hiện đặt `required: false`, an toàn hơn về mặt không tự phát sinh nghĩa vụ nộp tài liệu. Không nhập thay đổi required=true.
- `DocumentAuditor.tsx` trên V2 đã có `OcrPageEvidence`, `detectCompositeDocument`, `compositeSegments`, cảnh báo rà soát OCR và cơ chế yêu cầu đối chiếu lại khi người dùng chỉnh sửa nội dung sau OCR. OCR branch cũ hơn thiếu một phần các cấu trúc này. Không thay toàn bộ tệp V2 bằng phiên bản OCR branch.
- `browserPdfOcr.ts` của V2 đã có nhận dạng trang, confidence và trạng thái trang, nhưng thiếu giới hạn tài nguyên tệp/trang/pixel/canvas nhìn thấy ở OCR branch. Hướng phù hợp là thiết kế một thay đổi nhỏ, giữ nguyên mô hình kết quả và vòng đời OCR của V2, bổ sung guard/cleanup có kiểm thử; không thay toàn bộ module.
- OCR branch thay metadata HTML thành tiếng Việt (`lang=vi`, tiêu đề/mô tả DocuGuard AI), trong khi V2 hiện còn `lang=en` và nội dung mặc định “My Google AI Studio App”. Đây là khoảng trống rõ ràng so với yêu cầu giao diện tiếng Việt. Tuy nhiên, chưa sửa trực tiếp vì cần xác nhận V2 là nhánh chuẩn trước.

**Điểm cần kiểm thử trước khi tích hợp guard OCR:**
- Tệp sát ngưỡng và vượt ngưỡng; PDF 0 trang, 1 trang, 100 trang, 101 trang; trang kích thước bất thường; ảnh quá lớn; worker/script lỗi; hủy xử lý giữa chừng.
- Xác minh giới hạn 25 MB/100 trang/20 triệu pixel/10.000 pixel mỗi chiều là lựa chọn kỹ thuật có căn cứ tải thực tế, không phải ngưỡng pháp luật hoặc cam kết chất lượng.
- Không dùng confidence 65 làm kết luận OCR chính xác nếu chưa hiệu chuẩn theo tập tài liệu tiếng Việt có nhãn.

### 13.2. Legal warnings — nội dung an toàn hơn nhưng có xung đột tích hợp

Đã đọc `src/utils/auditEngine.ts` của V2 và legal warnings, cùng `tests/audit-legal-heuristics.test.ts` ở nhánh legal warnings.

**Các thay đổi có giá trị:**
- Chuyển phát hiện số hiệu văn bản cần kiểm tra từ `severity: error` sang `warning`; không khẳng định hết hiệu lực chỉ do khớp số hiệu.
- Chuyển phát hiện từ khóa A/B/C từ lỗi sang cảnh báo cần xác minh ngữ cảnh.
- Chuyển phát hiện thiếu cụm cảnh báo trên văn bản OCR/trích xuất thành cảnh báo cần kiểm tra toàn bộ nhãn, ảnh và phạm vi sản phẩm.
- Cụm từ quảng cáo như “chữa khỏi hoàn toàn” được xử lý như tín hiệu xem xét ngữ cảnh, tránh kết luận khi câu đang phủ định hoặc phản bác.
- Có bốn test thể hiện các tình huống này.

**Xung đột kỹ thuật cần xử lý trước khi tích hợp:**
- V2 có bước lọc `evidenceBackedIssues`: chỉ giữ issue nếu `currentContent` là đoạn trích nguyên văn có trong nội dung nguồn sau chuẩn hóa.
- Legal warnings branch dùng `currentContent` dạng mô tả tổng quát như “Phát hiện số hiệu văn bản thuộc danh sách cần rà soát” hoặc “Phát hiện nội dung có nhắc đến xếp loại A/B/C”; các chuỗi này không phải trích dẫn nguyên văn của tài liệu.
- Vì vậy, nếu chỉ chép các rule legal warnings vào V2 mà không thiết kế lại provenance/evidence, các cảnh báo có thể bị bộ lọc của V2 loại bỏ. Không thể chỉ cherry-pick `auditEngine.ts` rồi cho rằng các cảnh báo sẽ hoạt động.
- `server.ts` của legal warnings có lịch sử/tệp khác đáng kể và ngắn hơn V2; không thay toàn bộ `server.ts` của V2 bằng bản nhánh legal warnings.
- Cần tách rõ: `matchedText` (đoạn nguồn thật), `reviewSignal` (loại tín hiệu), `legalConclusion` (nếu có căn cứ đã xác minh) và `humanDisposition`. Một cảnh báo không được giả làm bằng chứng trích dẫn.

**Phương án tích hợp đề xuất:**
1. Giữ nguyên kiểm soát evidence/provenance hiện có của V2.
2. Thiết kế kiểu dữ liệu cảnh báo có đoạn nguồn thực, vị trí/trang và giải thích vì sao chỉ là tín hiệu.
3. Khi không có đoạn nguồn trích xuất đáng tin cậy, trả về trạng thái “cần kiểm tra tài liệu gốc”, không giả tạo trích dẫn.
4. Áp dụng mức warning/review cho các heuristics có nguy cơ false positive.
5. Viết test tích hợp trực tiếp trên phiên bản V2, bao gồm trường hợp văn bản gốc, trích dẫn lịch sử, phủ định, phản bác, tài liệu ghép và OCR thiếu trang.
6. Kiểm tra nội dung pháp lý cụ thể với văn bản chính thức trước khi chuyển một cảnh báo thành quy tắc kết luận.

### 13.3. Phát hiện backlog bổ sung trên V2

| Mã | Phát hiện | Mức ưu tiên | Hành động đề xuất |
|---|---|---|---|
| V2-UI-01 | `index.html` đang khai báo `lang=en` và tên ứng dụng mặc định Google AI Studio | Cao | Chuyển metadata sang tiếng Việt sau khi xác nhận nhánh chuẩn |
| V2-OCR-01 | OCR PDF chưa có guard kích thước tệp/trang/pixel/canvas tương đương OCR branch | Cao | Thiết kế patch tối thiểu, giữ OcrPageEvidence và cleanup, thêm test |
| V2-OCR-02 | Confidence OCR chưa có bằng chứng hiệu chuẩn trên bộ tài liệu có nhãn | Cao | Lập tập chuẩn, đo precision/recall hoặc chỉ số phù hợp theo từng loại tài liệu; không coi ngưỡng hiện tại là chuẩn |
| V2-ATT-01 | Checklist hồ sơ có nhóm mặc định chung; cần phân biệt yêu cầu TTHC và bằng chứng hỗ trợ thẩm định | Cao | Dùng router/căn cứ đã duyệt; không tự đặt required=true |
| V2-LEGAL-01 | Một số heuristic ở V2 vẫn dùng `severity: error` cho các dấu hiệu từ khóa về hiệu lực, A/B/C, nhãn và quảng cáo | Cao | Review giảm mức kết luận và thêm test ngữ cảnh; không kết luận pháp lý tự động |
| V2-LEGAL-02 | Evidence filter của V2 không tương thích trực tiếp với currentContent mô tả chung ở legal branch | Cao | Chuẩn hóa provenance và schema cảnh báo trước tích hợp |
| V2-CI-01 | Workflow quality không kích hoạt push trên nhánh V2; hiện chỉ PR vào main và push vào safety-review | Cao | Chốt branch strategy rồi cập nhật trigger và required checks |
| V2-SEC-01 | Gọi Supabase REST trực tiếp từ trình duyệt; chưa có bằng chứng kiểm thử RLS/GRANT theo role thực tế | Chặn vận hành hồ sơ thật | Chỉ xác minh read-only/test trong môi trường được duyệt |

### 13.4. Quyết định sau review diff

- Không nhập nguyên nhánh OCR vào V2.
- Không nhập `required: true` của checklist OCR branch.
- Không thay toàn bộ `DocumentAuditor.tsx` hoặc `server.ts` bằng phiên bản ở nhánh cũ.
- Chỉ xem xét bổ sung giới hạn tài nguyên OCR theo patch tối thiểu, sau khi xác nhận nhánh chuẩn và có test.
- Chỉ xem xét áp dụng legal warnings sau khi giải quyết xung đột provenance/evidence và có test trên V2.
- Có thể đưa metadata tiếng Việt vào backlog sửa nhỏ; chưa sửa vì chưa có xác nhận nhánh chuẩn.
- Không thực hiện thay đổi mã nguồn trong lần review này.

### 13.5. Trạng thái và việc tiếp theo

**Đã hoàn thành:** review tĩnh các khác biệt cốt lõi của OCR và legal warnings, xác định cụ thể thay đổi nên giữ, thay đổi không nên nhập và xung đột kỹ thuật.

**Chưa thể thực hiện an toàn:** sửa V2, cập nhật workflow CI, truy vấn Supabase hoặc kiểm thử tích hợp, vì chưa có xác nhận nhánh chuẩn và môi trường được phép.

Bước tiếp theo sau xác nhận G0-A là tạo một PR thay đổi nhỏ trên nhánh chuẩn đã xác nhận, tách thành các phạm vi độc lập:
1. Metadata/UI tiếng Việt.
2. OCR resource guards và cleanup.
3. Legal warning/provenance + tests.
4. CI triggers/required checks.

Không gộp bốn nội dung vào một thay đổi lớn; mỗi PR phải có test và điều kiện nghiệm thu riêng.

**Giới hạn:** đây là review mã nguồn tĩnh, không phải kết quả chạy test. Không merge/cherry-pick, không sửa code/workflow, không truy vấn/thay đổi Supabase/Vercel và không triển khai.


## 14. Đối chiếu Vercel project và deployment thực tế (02/12/2026)

### 14.1. Project liên kết GitHub

Đã dùng quyền đọc Vercel để tra cứu Git-linked project; tìm thấy project:
- Project: `phan-mem-tham-dinh-van-ban`
- Project ID: `prj_Hr9W88C9hproqcHfYwLS8plQQtRT`
- Team: `Tuan981's projects` (Hobby)
- Repository liên kết: `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`
- Framework: Vite
- Node runtime cấu hình: 24.x
- SSO protection: enabled, deployment type `all_except_custom_domains`.
- Password protection: disabled.
- Trường `live` trong phản hồi project là `false`; chưa diễn giải trường này thành trạng thái pause/hoạt động nếu chưa có định nghĩa API được xác minh.
- Các domain được project liệt kê: `phan-mem-tham-dinh-van-ban.vercel.app`, `phan-mem-tham-dinh-van-ban-tuan-s-projects19.vercel.app`, `phan-mem-tham-dinh-van-ban-git-main-tuan-s-projects19.vercel.app`.

Đây là bằng chứng project Vercel có liên kết đúng repository GitHub. Nó không chứng minh project này là hệ thống nghiệp vụ duy nhất đang được người dùng/cơ quan sử dụng.

### 14.2. Production hiện hành theo bản ghi Vercel

Đã lọc deployment có target `production` và đọc chi tiết deployment mới nhất:
- Deployment ID: `dpl_GHcx8tq59AR5YZq3ZF6vgdn4orU8`
- State: `READY`
- Target: `production`
- Branch: `main`
- Commit: `695d3386b83cd7029ded4cadac193b56679ddb5f`
- Thời điểm tạo: 25/08/2026 10:40:11 UTC (17:40:11 giờ Việt Nam).
- Alias production gắn với deployment gồm domain dự án .vercel.app và hai alias project/team.

**Kết luận có căn cứ:** bản Production được Vercel ghi nhận hiện gắn với nhánh `main` và commit nêu trên, không phải commit V2 `417cd5233ac0ee8709d6cb33aa5d5a0d615a91bc`. Đây là phát hiện quan trọng: không được coi các tính năng Auth/dossier/OCR trong nhánh V2 là đã được đưa vào Production.

### 14.3. Preview V2 và Preview của nhánh rà soát

**V2 Preview:**
- Deployment ID: `dpl_AM84KuWveHpgMzSZu7d94K83EKwr`
- State: `READY`
- Target: null (Vercel record không đánh dấu production).
- Branch: `feature/docuguard-v2-hardening`
- Commit: `417cd5233ac0ee8709d6cb33aa5d5a0d615a91bc`
- Thời điểm tạo: 12/11/2026 04:24:12 UTC (11:24:12 giờ Việt Nam).
- Alias: `phan-mem-tham-dinh-van-ban-git-feature-9a940b-tuan-s-projects19.vercel.app`.

**Review Preview mới nhất:**
- Deployment ID: `dpl_3SrWwxU5DoZTRTQ4pcZEnHh7Say1`
- State: `READY`
- Target: null.
- Branch: `safety-review/attp-audit-hardening`
- Commit: `cc79e3a970f4c5a132172c492f2cea4124162b96`
- Thời điểm tạo: 02/12/2026 10:18:50 UTC (17:18:50 giờ Việt Nam).
- Đây là Preview của nhánh tài liệu rà soát, không phải bản V2 và không phải Production.

### 14.4. Bảo vệ deployment và giới hạn kiểm chứng

- Project có SSO protection bật với deployment type `all_except_custom_domains`; Preview cần tiếp tục được coi là tài nguyên được bảo vệ. Không thử bypass.
- Việc deployment có state `READY` chỉ chứng minh Vercel ghi nhận deployment hoàn tất ở trạng thái sẵn sàng; không chứng minh người dùng đã đăng nhập được, Auth/role/RLS đúng, dữ liệu an toàn, chức năng nghiệp vụ đúng hoặc đã nghiệm thu.
- Không mở URL Preview được bảo vệ trong lần rà soát này; không kiểm thử giao diện/runtime.
- Không có bằng chứng Production hiện đang dùng V2; bằng chứng Vercel chỉ ra Production đang dùng main.
- Chưa xác minh biến môi trường Vercel, giá trị Supabase URL/anon key theo môi trường, secrets, domain protection thực tế ở từng alias hoặc liên kết Supabase project.
- Chưa truy vấn Supabase; do đó chưa xác định project Supabase đang được Production hoặc V2 Preview sử dụng.

### 14.5. Hiệu chỉnh G0 và hành động tiếp theo

G0 được chia thành hai kết luận riêng:

1. **Đã xác định được liên kết GitHub → Vercel:** project Vercel nêu trên liên kết đúng repository.
2. **Đã xác định được deployment Production theo Vercel:** Production đang gắn `main@695d3386...`; V2 có Preview riêng ở `feature/docuguard-v2-hardening@417cd523...`.
3. **Chưa xác định được V2 là nhánh chuẩn cuối cùng:** handover ghi V2 là nhánh phát triển, nhưng chủ dự án chưa có xác nhận mới trong repository.
4. **Chưa xác định được Supabase project/môi trường:** chưa có bằng chứng liên kết từ biến môi trường hoặc cấu hình được phép đọc.

Việc tiếp theo:
- Chủ dự án xác nhận có chủ đích giữ Production ở main trong khi phát triển V2 trên Preview hay không.
- Xác nhận V2 tiếp tục là nhánh phát triển chuẩn và quy tắc tạo PR/CI cho nhánh này.
- Chỉ sau khi được cho phép, thực hiện khảo sát chỉ đọc Vercel env metadata (không đọc/ghi lộ secret) và Supabase project/schema/RLS để xác định quan hệ môi trường.
- Không promote V2 lên Production hoặc đổi alias/domain chỉ dựa trên việc Preview READY.

**Không thực hiện:** không mở/bypass Preview SSO; không sửa Vercel project/env/domain/protection; không deploy/promote/rollback; không truy vấn Supabase; không thay đổi Production.


## 15. Rà soát chỉ đọc Supabase và đối chiếu môi trường (02/12/2026)

### 15.1. Phạm vi và nhận diện dự án

Đã khảo sát danh sách Supabase projects, project đang hoạt động, catalog PostgreSQL, migrations, RLS policies, grants, views, functions, Storage bucket, Edge Functions và security/performance issues. Chỉ sử dụng truy vấn đọc; không đọc nội dung hồ sơ/tệp nghiệp vụ, không sửa dữ liệu, schema, policy, secrets hoặc cấu hình.

Các dự án Supabase trả về trong tổ chức:
- `cong-chuc-tham-dinh-attp-dev`: project ref `nresxqsvdhzqoetsvhhr`, khu vực `ap-southeast-1`, trạng thái `ACTIVE_HEALTHY`, PostgreSQL 17.11.
- `chicuc-ttbvtv-phutho-dev`: project ref `otcrfmcivouxzdyqpeph`, trạng thái `INACTIVE`.
- `doanh-nghiep-dien-tu-dev`: project ref `gbhobsuefwzftfzlysbo`, trạng thái `INACTIVE`.
- Project cũ `congviecqlcl-dotcom's Project`: ref `ntzasmbneppshhijecyw`, trạng thái `INACTIVE`.

Project `cong-chuc-tham-dinh-attp-dev` có cấu trúc bảng, migrations và nhóm bảng hồ sơ ATTP phù hợp với phạm vi DocuGuard V2. Đây là **ứng viên Supabase DEV có khả năng liên quan cao**, nhưng chưa xác nhận tuyệt đối là database mà V2 Preview đang kết nối: các biến `SUPABASE_URL`, `VITE_SUPABASE_URL`, key tương ứng trên Vercel chỉ được đọc metadata ở chế độ không giải mã; không lấy/ghi lộ giá trị secret để so sánh. Metadata hiện thấy các biến Supabase ở target Preview, không có bằng chứng tương đương về Production. Không được suy luận Production đang dùng project DEV.

### 15.2. Đối chiếu Vercel và nhánh

- Vercel project `phan-mem-tham-dinh-van-ban`, ID `prj_Hr9W88C9hproqcHfYwLS8plQQtRT`, liên kết repository `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`.
- Metadata biến môi trường Supabase đang hiển thị các target Preview; giá trị được giữ kín. Không giải mã service-role key.
- Production vẫn ở `main@695d3386b83cd7029ded4cadac193b56679ddb5f`, deployment `dpl_GHcx8tq59AR5YZq3ZF6vgdn4orU8`, trạng thái READY.
- V2 Preview ở `feature/docuguard-v2-hardening@417cd5233ac0ee8709d6cb33aa5d5a0d615a91bc`, deployment `dpl_AM84KuWveHpgMzSZu7d94K83EKwr`, trạng thái READY.
- Preview mới nhất của nhánh rà soát là `safety-review/attp-audit-hardening@aacc5acf8de5d75fe214c5f49a256b9431197c72`, deployment `dpl_5g7M4Srw5xheALZUyfgauMeYkr4x`, trạng thái READY. Đây là Preview tài liệu, không phải V2.

### 15.3. Snapshot cấu trúc cơ sở dữ liệu

Trên project `nresxqsvdhzqoetsvhhr`:
- 64/64 bảng trong schema `public` đã bật RLS.
- 73 policy trên 64 bảng.
- 47 migration records.
- 8 hàm trong schema `public`; 3 hàm có `SECURITY DEFINER`.
- 6 view; cả 6 có `security_invoker=true`, không cấp SELECT cho `anon`.
- 1 bucket `attp-dossiers-private`, private, giới hạn tệp 25 MiB.
- 2 Storage policies được ghi nhận: authenticated SELECT và INSERT có điều kiện theo hồ sơ; không thấy policy UPDATE/DELETE.
- Không có Edge Function; không có Supabase development branch.

Bật RLS trên tất cả bảng là điểm tích cực nhưng không đủ kết luận an toàn; phải xét đồng thời GRANT, policy, function execution và quyền Storage.

### 15.4. Phát hiện bảo mật cần xử lý trước kiểm thử tích hợp

**DB-SEC-01 — Helper vai trò không có quyền EXECUTE cho authenticated (CHẶN kiểm thử nghiệp vụ có xác thực):**
- Hàm `public.has_app_role(text[])` là SECURITY DEFINER; catalog routine privileges chỉ ghi EXECUTE cho `postgres` và `service_role`, không có `authenticated`.
- Nhiều RLS policies của nhân sự gọi trực tiếp `has_app_role(...)`.
- Đây là dấu hiệu có khả năng gây lỗi quyền khi role authenticated truy vấn các bảng dùng helper. Cần kiểm chứng bằng test JWT thật trên môi trường cô lập; không tự cấp quyền hoặc sửa policy trong đợt kiểm toán.

**DB-SEC-02 — RPC làm mới dữ liệu có thể gọi bởi anon (CAO, cần xác minh ý định):**
- `refresh_lot_balance_assessment` và `refresh_traceability_chain_gate` là SECURITY INVOKER nhưng catalog ghi EXECUTE cho `anon` và `authenticated`.
- Chưa có bằng chứng đây là chủ đích công khai. RLS có thể tiếp tục hạn chế dữ liệu, nhưng việc để anon gọi RPC xử lý là quyền rộng không cần thiết nếu chức năng chỉ dành cho công chức/backend.
- Đề nghị rà soát mục đích, giới hạn tần suất và kiểm tra toàn bộ tác động phụ trước khi quyết định thu hẹp EXECUTE.

**DB-SEC-03 — Hàm review chứng cứ có tham chiếu cột không tồn tại (CAO, lỗi tiềm ẩn):**
- `record_finding_support_link_review` là SECURITY DEFINER; không cấp EXECUTE cho anon/authenticated (đang bị khóa phía client).
- Thân hàm JOIN `app_users au` bằng `au.id` và lọc `au.auth_user_id`; catalog hiện tại của `public.app_users` chỉ có `user_id, display_name, is_active, created_at`.
- Khi hàm được gọi theo đường backend/service role, phần truy vấn này có khả năng lỗi do tham chiếu cột không tồn tại. Phải thiết kế sửa và test trước khi mở RPC; không mở quyền hiện tại.

**DB-SEC-04 — GRANT rộng cho anon (CAO, cần thu hẹp theo least privilege):**
- Snapshot `has_table_privilege` ghi nhận role `anon` có SELECT và quyền ghi trên 57/64 bảng public.
- Tất cả 64 bảng đều bật RLS và không thấy policy public/anon trong danh sách policy đã khảo sát; vì vậy chưa có bằng chứng anon đọc/ghi được hàng dữ liệu chỉ từ GRANT này.
- Tuy nhiên GRANT rộng tạo bề mặt quyền thừa; cần lập ma trận GRANT tối thiểu và test âm/dương trước khi sửa. Không kết luận đã rò rỉ dữ liệu chỉ từ kết quả GRANT.

**DB-SEC-05 — Leaked Password Protection đang tắt (CẢNH BÁO):**
- Supabase Security Advisor báo `auth_leaked_password_protection` severity warning.
- Cần chủ dự án/đầu mối bảo mật quyết định bật trong môi trường được phép và kiểm tra tác động đăng nhập/đặt lại mật khẩu.

**DB-SEC-06 — Storage:**
- Bucket `attp-dossiers-private` là private, giới hạn 25 MiB; policy SELECT cho authenticated dựa trên owner hoặc hồ sơ theo thư mục; INSERT gắn với hồ sơ do người dùng tạo.
- Không thấy policy xóa vật lý/ghi đè trong snapshot. Đây phù hợp định hướng giữ bản gốc nhưng phải test đường tải lên, tải xuống, đổi tên/ẩn mềm, truy cập chéo dossier và kiểm soát đường dẫn. Chưa thử upload/download thật.

### 15.5. Điểm tốt và vấn đề hiệu năng

- 6/6 view đã dùng `security_invoker=true`; quyền SELECT chỉ thấy ở authenticated, không thấy anon.
- `handle_new_auth_user_profile` đặt `search_path` rỗng, tạo hồ sơ ứng dụng ở trạng thái `is_active=false`; đây là kiểm soát fail-closed đáng giữ.
- `has_app_role` kiểm tra `auth.uid()`, trạng thái active và role trong bảng ứng dụng; cần xử lý quyền EXECUTE và kiểm thử.
- Advisor báo 24 foreign key chưa có covering index và 50 index chưa được sử dụng. Đây là cảnh báo hiệu năng/quan sát hiện tại, không tự động xóa index; phải đo truy vấn và tải thực tế trước khi tối ưu.
- Có 47 migration records, nhưng chưa đối chiếu từng migration file trong repository với toàn bộ schema hiện tại; không kết luận migration history đồng bộ hoàn toàn.

### 15.6. Đánh giá tổng hợp G0-D

**Đã hoàn thành:** khảo sát read-only project Supabase, schema, migrations, RLS, policy, GRANT, view, function, Storage, Edge Functions và Advisor; đã xác định được một project DEV ứng viên có cấu trúc phù hợp.

**Chưa hoàn thành:** chưa xác minh chính xác Vercel V2 Preview trỏ tới project Supabase nào; chưa chạy kiểm thử JWT/role thật; chưa xác minh runtime Auth, luồng reset password, truy cập Storage, dữ liệu hồ sơ và tính đồng bộ migration.

**Điều kiện để đóng G0:**
1. Chủ dự án/đầu mối kỹ thuật xác nhận V2 là nhánh phát triển chuẩn và xác nhận quan hệ Vercel Preview ↔ Supabase DEV mà không cần chia sẻ secret trong chat.
2. Thiết lập phương thức kiểm chứng an toàn bằng đối chiếu URL project/ref trong môi trường quản trị, không xuất key.
3. Thực hiện test Auth/RLS/Storage bằng tài khoản thử nghiệm và JWT theo vai trò, trên môi trường cô lập, có dữ liệu giả lập.
4. Có phương án khắc phục DB-SEC-01..06, được review trước khi áp dụng.

**Không thực hiện:** không cấp/revoke GRANT; không sửa policy/function/view/bucket; không chạy migration; không giải mã/tiết lộ secrets; không tạo user hoặc dữ liệu; không mở/bypass Preview SSO; không thay đổi Vercel/Supabase/Production.



## 16. Cập nhật sau khi chủ dự án xác nhận chiến lược nhánh và rà soát V2 (03/12/2026)

### 16.1. Quyết định điều phối đã được chủ dự án xác nhận

- `main`: giữ Production hiện tại.
- `feature/docuguard-v2-hardening`: nhánh phát triển chuẩn.
- `safety-review/attp-audit-hardening`: chỉ dùng cho kiểm toán/tài liệu; không dùng làm nhánh triển khai ứng dụng.
- Không tự động merge PR, promote Preview hoặc thay đổi Production.

### 16.2. Đối chiếu lại GitHub và quan hệ nhánh

Tại lần kiểm tra 03/12/2026:
- V2 HEAD trước các cập nhật trong mục này: `417cd5233ac0ee8709d6cb33aa5d5a0d615a91bc`.
- `main`: `695d3386b83cd7029ded4cadac193b56679ddb5f`.
- So sánh main → V2: V2 ahead 244 commit, behind 0.
- So sánh V2 với OCR branch: hai nhánh phân kỳ; OCR branch có 10 commit riêng, V2 có 53 commit riêng so với merge base.
- So sánh V2 với legal warnings: hai nhánh phân kỳ; legal warnings có 9 commit riêng, V2 có 163 commit riêng so với merge base.
- So sánh V2 với nhánh kiểm toán: hai nhánh phân kỳ; nhánh kiểm toán có 103 commit riêng, V2 có 163 commit riêng so với merge base.
- PR #1–#6 vẫn Draft. PR #6 có head `feature/attp-dossier-review-v1` tại commit `f15b50b...`, base `feature/admin-role-management-v1`; commit head này là merge-base của nhánh OCR với V2, cho thấy dossier branch đã nằm trong lịch sử tổ tiên của V2. PR #6 có dấu hiệu không còn mang thay đổi mới so với V2, nhưng chưa đóng/chuyển base khi chưa rà soát PR đầy đủ và chưa có yêu cầu riêng về thao tác quản trị PR.
- Các nhánh đều không bật branch protection theo trường `protected=false` từ API branches. Chưa xác minh rulesets/required checks; cần cấu hình bảo vệ main và V2 sau khi xác nhận quyền quản trị repo.

### 16.3. Việc đã thực hiện trên V2 theo chiến lược đã duyệt

Đã cập nhật trực tiếp trên `feature/docuguard-v2-hardening`, không đụng `main`:
1. `.github/workflows/quality.yml`: PR trigger bao gồm `main` và V2; push trigger bao gồm V2 và nhánh rà soát. Giữ các bước TypeScript, unit tests và production build.
2. `index.html`: chuyển `lang=vi`, tiêu đề và mô tả sang tiếng Việt; mô tả rõ kết quả AI chỉ là hỗ trợ và cần công chức xác minh.
3. `src/utils/browserPdfOcr.ts`: thêm giới hạn kỹ thuật 25 MiB/tệp, 100 trang, 10.000 pixel mỗi chiều, 20 triệu pixel/trang; kiểm tra trước khi cấp phát canvas; giải phóng canvas và page trong `finally`; giữ worker/pdf cleanup hiện có.
4. Thêm `tests/browser-pdf-ocr-limits.test.ts` kiểm thử ranh giới và trường hợp vượt giới hạn.

Các thay đổi được ghi thành các commit riêng trên V2:
- CI trigger: `d41fcad6e8221eabdc2cbfde81e7f7e8485d59b3`.
- Metadata tiếng Việt: `ab68ff2284a6bf6daecb786b731dd6e7fba5dceb`.
- OCR resource guards: `2ba8b420af3d9e6c3fe217139a682bcbdffa1682`.
- OCR tests: `faafa5c89a207c7f492e42eb4a0c41a43401df4b`.

### 16.4. Kết quả CI — chưa đạt

Workflow đã được kích hoạt trên V2 (run #340, ID `47012197221`) nhưng **FAILED tại bước cài phụ thuộc**, chưa chạy TypeScript, unit test hoặc production build.

Log xác định:
- Lệnh: `bun install --frozen-lockfile`.
- Lỗi: `lockfile had changes, but lockfile is frozen`.
- Nguyên nhân có bằng chứng: workspace dependency list trong `bun.lock` chưa phản ánh các dependency khai báo trong `package.json`, gồm `tesseract.js`, `pdfjs-dist`, `@tesseract.js-data/vie`, `tesseract.js-core`.
- Không được bỏ `--frozen-lockfile` để che lỗi. Cần chạy Bun đúng phiên bản CI trên nhánh V2, tái tạo `bun.lock`, review diff khóa phụ thuộc rồi commit; sau đó chạy lại CI. Chưa có kết quả kiểm thử cho các thay đổi metadata/OCR ở mục 16.3.

### 16.5. Vercel environment metadata — kết luận có giới hạn

Đã đọc metadata biến môi trường Vercel với chế độ không giải mã:
- Các biến `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`, `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`, `GEMINI_API_KEY` được đặt cho target Preview.
- `APP_URL` có target Production và Preview.
- Không thấy các biến Supabase/Gemini nói trên có target Production trong danh sách metadata được trả về.
- Không đọc/giải mã bất kỳ secret nào. Vì giá trị Supabase URL được mã hóa trong metadata, chưa thể so sánh project ref với `nresxqsvdhzqoetsvhhr`; do đó chưa chứng minh V2 Preview đang kết nối đúng project DEV ứng viên.
- Có `SUPABASE_SERVICE_ROLE_KEY` target Preview; phải xác minh server-only usage, không được dùng trong biến `VITE_*`, bundle frontend, source map hoặc response. Không đưa giá trị secret vào log/tài liệu.

### 16.6. Đối chiếu Auth và ứng dụng V2

Rà soát tĩnh V2 cho thấy:
- Các API nghiệp vụ `/api/parse-document`, `/api/audit-document`, `/api/batch-audit-documents`, `/api/ai-status`, `/api/chat`, `/api/session`, `/api/admin/users` có middleware `requireAppRole`; route admin yêu cầu `QUAN_TRI`.
- Middleware xác minh Bearer token qua Supabase Auth, đọc `app_users` và `user_roles` bằng JWT người dùng, kiểm tra `is_active`, không tin role do client gửi và fail-closed khi cấu hình/lookup lỗi.
- `/api/health` không gắn middleware; cần bảo đảm chỉ trả thông tin tình trạng tối thiểu, không tiết lộ biến môi trường, cấu hình, stack trace hoặc dữ liệu nội bộ.
- Unit tests Auth đã có nhưng run CI mới nhất chưa tới bước test do cài phụ thuộc thất bại; chưa có bằng chứng runtime JWT/RLS.
- V2 dùng Supabase REST trực tiếp ở một số đường frontend/server; phải kiểm thử RLS với JWT thật, không dùng service_role để chứng minh quyền của người dùng.
- Vercel metadata chỉ cho thấy target Preview; không đủ chứng minh giá trị URL trỏ đúng project hoặc runtime đang hoạt động.

### 16.7. Migration và đồng bộ schema — điều kiện chặn mới được củng cố

- Cây V2 tại commit `faafa5c...` có 73 entry, không có thư mục `supabase/` hoặc migration file.
- Supabase project ứng viên có 47 migration records.
- Tài liệu `ATTP-database-hardening-review.md` đã nêu thiếu `supabase/migrations` trên nhánh rà soát; đối chiếu V2 lần này xác nhận tình trạng tương tự.
- Vì vậy chưa có nguồn migration trong repo để tái tạo schema remote hoặc chứng minh schema hiện tại được kiểm soát phiên bản. Đây là rủi ro quản trị thay đổi: không được sửa DB trực tiếp; cần khôi phục/thiết lập migration history từ nguồn có thẩm quyền sau khi đối chiếu 47 migration records, không tự sinh migration giả từ snapshot.

### 16.8. Cập nhật Supabase findings

Tài liệu `docs/security/ATTP-rpc-rls-compatibility-matrix.md` đã có kết quả test transaction-scoped: `SET LOCAL ROLE authenticated` gọi `has_app_role` thất bại SQLSTATE `42501` (permission denied). Như vậy DB-SEC-01 không còn chỉ là suy luận từ ACL; có bằng chứng test quyền helper thất bại. Cần giữ nguyên kết luận chặn cho đến khi migration được review, chạy trên môi trường test và xác minh lại dưới JWT thật.

Lỗi `record_finding_support_link_review` tham chiếu `app_users.id/auth_user_id` vẫn cần sửa theo thiết kế; chưa cấp EXECUTE cho client. Hai hàm `refresh_*` vẫn cần rà soát EXECUTE anon và policy ghi. GRANT rộng vẫn phải thu hẹp theo ma trận least-privilege đã có trong tài liệu bảo mật; không áp dụng SQL review drafts trực tiếp.

### 16.9. Trạng thái cổng công việc sau lần cập nhật

| Cổng | Trạng thái | Bằng chứng còn thiếu |
|---|---|---|
| G0-A nhánh chuẩn | ĐÃ XÁC NHẬN | Không còn |
| G0-A Vercel ↔ Supabase | CHƯA ĐÓNG | Đối chiếu URL project ref an toàn; xác nhận môi trường |
| G0-B OCR/legal integration | ĐANG REVIEW | OCR CI pass; legal warning provenance/test trên V2 |
| G0-C CI | ĐÃ CẤU HÌNH, CI FAILED | Đồng bộ bun.lock; chạy lint/test/build thành công |
| G0-D DB read-only audit | ĐÃ KHẢO SÁT | Migration source, JWT test, RLS/Storage runtime test |
| G1 nghiệp vụ/pháp lý | CHƯA ĐÓNG | Nghiệm thu căn cứ và cấu hình 14 mẫu/BB2.6 |
| G2 dữ liệu/phân công | CHƯA ĐÓNG | Chốt hồ sơ gốc, phân công, mapping vật lý |
| G3 bảo mật | CHƯA ĐÓNG | Khắc phục DB-SEC, xác minh runtime, quota/rate limit, secret exposure |
| G4 tính năng V1 | CHƯA NGHIỆM THU | Luồng hồ sơ end-to-end |
| G5 triển khai | BỊ KHÓA | Không có bằng chứng nghiệm thu và phê duyệt |

### 16.10. Bước tiếp theo ưu tiên

1. Đồng bộ `bun.lock` với `package.json` bằng Bun 1.2.22; review diff, commit và chạy lại CI.
2. Sau CI, kiểm tra OCR tests và thực hiện test biên OCR thực tế trên tập PDF giả lập; hiệu chuẩn confidence riêng, không coi ngưỡng 65 là chuẩn.
3. Thiết lập nguồn migration có kiểm soát bằng cách đối chiếu 47 migration records với lịch sử migration thật; không áp dụng SQL sửa quyền khi chưa có test plan và rollback.
4. Chuẩn bị migration review cho helper `has_app_role`, lỗi cột `app_users`, EXECUTE anon của hai RPC và GRANT least-privilege; trình duyệt trước khi chạy.
5. Xác minh Vercel Preview URL project ref qua giao diện quản trị, không xuất secret; xác nhận server-only handling của service role.
6. Review legal warnings theo schema provenance; không tích hợp heuristic nếu không có đoạn trích nguồn và vị trí.
7. Chỉ sau các bước trên mới chạy test Auth/RLS/Storage bằng tài khoản thử nghiệm và dữ liệu SIMULATED.

**Giới hạn:** các thay đổi V2 ở mục 16.3 chỉ là commit trên nhánh phát triển; CI đang FAILED tại bước cài phụ thuộc. Không merge PR, không chạy migration, không thay đổi Supabase, không đổi secrets, không mở/bypass Preview SSO, không deploy/promote Production.


---

## 17. Tái kiểm kê toàn dự án trước khi tiếp tục triển khai (03/12/2026)

### 17.1. Phạm vi và phương pháp

Đã đối chiếu trực tiếp nhánh GitHub, toàn bộ cây tệp V2, PR, GitHub Actions, deployment Vercel, danh sách migration, Supabase Security Advisor và truy vấn SQL chỉ đọc. Không chạy DDL/DML, không sửa dữ liệu, không thay đổi cấu hình môi trường, không giải mã secret.

### 17.2. Kết quả kiểm kê mã nguồn và CI

- Nhánh chuẩn vẫn hiện diện: `main`, `feature/docuguard-v2-hardening`, `safety-review/attp-audit-hardening`; các nhánh chức năng/auth/OCR cũ vẫn còn. Không xóa nhánh hoặc đóng PR vì chưa có quyết định lưu trữ.
- Cây V2 tại `faafa5c89a207c7f492e42eb4a0c41a43401df4b` có 73 entry, không có `supabase/` và không có migration file. Đây là thiếu sót quản trị schema đã được ghi ở mục 16; tiếp tục xác nhận, không tạo migration giả.
- `package.json` khai báo trực tiếp `tesseract.js@6.0.1`, `pdfjs-dist@3.11.174`, `@tesseract.js-data/vie@1.0.0`, `tesseract.js-core@6.0.0`; phần workspace root trong `bun.lock` chưa khai báo các dependency này và lockfile không có package record cho ba gói Tesseract. Đây là nguyên nhân cụ thể cần xử lý bằng Bun 1.2.22; không thể chỉ thêm tên gói vào phần workspace vì cần Bun giải quyết và ghi đầy đủ graph/integrity.
- Workflow đã được cấu hình đúng hướng: Bun 1.2.22, `bun install --frozen-lockfile`, TypeScript, unit tests, production build; trigger PR vào `main`/V2 và push V2/review.
- CI run #340 (`47012197221`) thất bại tại bước cài phụ thuộc: `lockfile had changes, but lockfile is frozen`. TypeScript, unit tests và build đều bị skip. Không có căn cứ kết luận mã nguồn đã qua CI.
- Môi trường thực thi hiện tại không có Bun và không có khả năng tải gói để tái tạo lockfile đáng tin cậy. Vì vậy chưa ghi một lockfile thủ công hoặc bỏ `--frozen-lockfile`; cần chạy `bun install` bằng Bun 1.2.22 trong môi trường có kết nối, review toàn bộ diff rồi commit.

### 17.3. Kết quả đối chiếu Vercel

- Project Vercel vẫn là `phan-mem-tham-dinh-van-ban`, Node runtime cấu hình `24.x`, SSO protection bật cho deployment không dùng custom domain.
- V2 Preview mới nhất được đối chiếu: READY, commit `faafa5c...`, deployment `dpl_Aap6Y5KMXrRQDXrVV7fXm9hfCC2F`. READY chỉ xác nhận build/deployment được tạo; không chứng minh chức năng, Auth, RLS hoặc mapping Supabase đúng.
- Review Preview: READY tại commit `615b2d8...`.
- Production hiện vẫn là deployment READY từ `main@695d338...`; không có bằng chứng Production đã nhận V2.
- Thuộc tính project `live=false` được API trả về nhưng chưa đủ căn cứ diễn giải thành “dự án đã tắt” hoặc “không hoạt động”; không thay đổi trạng thái dự án.
- Chưa giải quyết được việc chứng minh biến `SUPABASE_URL` của Preview trỏ đúng project DEV; không đọc/giải mã giá trị bí mật.

### 17.4. Xác minh lại Supabase bằng truy vấn chỉ đọc

Project ứng viên `cong-chuc-tham-dinh-attp-dev` / ref `nresxqsvdhzqoetsvhhr` tiếp tục có 47 migration records. Truy vấn SQL chỉ đọc ngày 03/12/2026 xác nhận:
- 64 bảng public, cả 64 đều bật RLS.
- `public.app_users` hiện chỉ có các cột `user_id`, `display_name`, `is_active`, `created_at`; không có `id` hoặc `auth_user_id`.
- ACL của `has_app_role(text[])` chỉ thể hiện EXECUTE cho `postgres` và `service_role`; không có EXECUTE cho `authenticated`. Kết quả này phù hợp với kiểm thử trước đó: gọi helper dưới role authenticated thất bại SQLSTATE `42501`.
- Các hàm `record_finding_support_link_review(uuid,text,text,text,text)`, `refresh_lot_balance_assessment(uuid)`, `refresh_traceability_chain_gate(uuid)` vẫn tồn tại; không cấp thêm quyền và chưa thực thi để thay đổi dữ liệu.
- Security Advisor hiện trả 01 cảnh báo: Leaked Password Protection Disabled. Cần chủ dự án bật/đánh giá trong Auth settings sau khi kiểm tra tác động; chưa tự thay đổi.
- Performance Advisor trước đó trả các cảnh báo FK chưa có index bao phủ và index chưa được sử dụng. Không thêm/xóa index chỉ theo cảnh báo; phải đối chiếu truy vấn thực tế, kế hoạch thực thi và tải.

### 17.5. Kiểm kê PR và trùng lặp

Hiện tìm thấy 06 PR còn mở ở trạng thái Draft:
- #1 giảm khẳng định tuyệt đối trong thẩm định AI;
- #2 cảnh báo pháp lý chưa xác minh;
- #3 kế hoạch Supabase Auth;
- #4 tích hợp Supabase Auth và bảo vệ API;
- #5 quản trị tài khoản chỉ đọc;
- #6 không gian hồ sơ ATTP.

Các chủ đề #1–#5 đã có nội dung tương ứng trong nhánh V2 hoặc tài liệu rà soát; cần so sánh commit/patch trước khi nhập bất kỳ PR nào. PR #6 có dấu hiệu nội dung đã nằm trong lịch sử V2 nhưng vẫn cần đối chiếu ancestry/diff lần cuối trước khi quyết định đóng. Không tạo PR mới, không merge, không đóng PR trong đợt kiểm kê này.

### 17.6. Bảng quyết định: đã có / cần hoàn thiện / chưa được phép làm

| Hạng mục | Hiện trạng sau kiểm tra | Xử lý |
|---|---|---|
| Nguyên tắc kiến trúc và ranh giới AI–công chức | Đã có Master Spec 2.1-draft | Giữ nguyên; tiếp tục chuyển thành tiêu chí nghiệm thu |
| Ma trận miền nghiệp vụ, dữ liệu, pháp lý | Đã có các tài liệu 01–08 | Không tạo tài liệu trùng; rà soát tính nhất quán và nguồn pháp lý |
| OCR PDF giới hạn tài nguyên | Đã có guard và unit tests | Chờ CI; sau đó kiểm thử PDF giả lập và hiệu chuẩn riêng |
| CI workflow | Đã có | Giữ frozen lock; sửa lockfile đúng quy trình |
| Lockfile | Chưa đồng bộ, thiếu Tesseract package records | CHẶN CI; chưa thể tự tái tạo trong môi trường hiện tại |
| Migration history | Remote có 47 records, repo V2 không có migration source | CHẶN thay đổi DB; xác định nguồn gốc 47 migration và khôi phục lịch sử có kiểm chứng |
| RLS/helper role | Có lỗi EXECUTE đã xác nhận | CHẶN xác minh quyền runtime; chuẩn bị migration và test/rollback |
| RPC review | Có hàm tham chiếu sai cột `app_users` theo tài liệu rà soát | Chưa cấp EXECUTE; sửa sau khi xác định đúng mô hình định danh |
| Auth/API | Middleware đã có trong V2 | Chưa nghiệm thu nếu thiếu JWT thật, vai trò hợp lệ/không hợp lệ, tài khoản khóa và kiểm thử âm |
| Storage | Bucket riêng tư, có policy | Chưa nghiệm thu nếu thiếu test upload/download/cross-dossier bằng JWT |
| Vercel Preview | Deployment READY, SSO bật | Chỉ kiểm thử có kiểm soát; xác minh mapping Supabase, không bypass SSO |
| Production | Vẫn ở main commit cũ | Không triển khai/promote |
| Legal/ATTP | Master Spec và registry có khung; chưa đủ bằng chứng toàn bộ căn cứ hiện hành | Chưa nghiệm thu pháp lý; cần nguồn chính thức và kiểm tra phạm vi/thời điểm |
| Luồng hồ sơ end-to-end | Chưa có bằng chứng nghiệm thu đầy đủ | Chưa mở G4/G5 |

### 17.7. Kế hoạch thực hiện tiếp theo, tránh tạo việc trùng

1. **Ưu tiên 1 – khôi phục CI:** dùng Bun 1.2.22 chạy `bun install` trên đúng commit V2; review lockfile diff; xác nhận đủ dependency Tesseract/PDF.js; commit riêng; chạy lại CI đến khi lint, test, build đều PASS.
2. **Ưu tiên 2 – đóng nguồn schema:** thu thập migration SQL gốc/backup có thẩm quyền tương ứng 47 migration records; đối chiếu tuần tự với schema hiện tại; lập manifest/checksum và báo cáo chênh lệch. Không tạo migration từ suy đoán.
3. **Ưu tiên 3 – sửa DB có kiểm soát:** lập một gói migration review duy nhất cho helper role, RPC sai cột, EXECUTE của refresh RPC và GRANT least-privilege; kèm pre-check, test theo từng role, rollback và xác nhận chủ dự án trước khi áp dụng.
4. **Ưu tiên 4 – xác minh môi trường:** chứng minh Preview trỏ đúng Supabase DEV bằng project ref không tiết lộ secret; xác nhận service role chỉ nằm ở server runtime và không xuất hiện trong bundle/source map/log.
5. **Ưu tiên 5 – test tích hợp:** Auth, RLS, Storage và API bằng tài khoản SIMULATED theo từng vai trò; bao gồm truy cập chéo hồ sơ, token hết hạn/sai, user inactive, thiếu role, lỗi Gemini, fallback, OCR lỗi và giới hạn tải.
6. **Ưu tiên 6 – nghiệm thu nghiệp vụ/pháp lý:** rà soát các ma trận 01–08, 14 mẫu/BB2.6, nguồn pháp lý chính thức và hai tuyến thẩm quyền; chạy bộ hồ sơ chuẩn, tình huống biên và luồng end-to-end.
7. Chỉ trình cổng G4/G5 khi có bằng chứng kiểm thử, hồ sơ rủi ro đã đóng hoặc được chấp nhận, người phụ trách nghiệp vụ/pháp lý xác nhận và chủ dự án phê duyệt.

**Kết luận đợt kiểm kê 03/12/2026:** Không phát hiện lý do để tạo thêm một bộ tài liệu kiến trúc hoặc bảo mật trùng lặp. Các tài liệu nền tảng đã có; việc thiếu nằm ở tính đồng bộ lockfile, nguồn migration, quyền DB và bằng chứng kiểm thử tích hợp. Do đó giữ nguyên các tài liệu hiện có, cập nhật mục này làm nhật ký tổng hợp; chưa thực hiện thay đổi code/DB/deployment ngoài phạm vi an toàn.


---

## 18. Đối chiếu sâu nhánh, PR, tài liệu cũ và giao diện V2 (03/12/2026)

### 18.1. Quan hệ giữa các nhánh chức năng và V2

Đã dùng Git compare để đối chiếu nhánh nguồn với `feature/docuguard-v2-hardening`:
- `feature/attp-dossier-review-v1` có merge-base đúng bằng commit đầu nhánh `f15b50b714a66d4e3ab7db5895e2423eff8f5dbb`, và V2 đi trước 57 commit, không có commit riêng phía nhánh nguồn.
- `feature/admin-role-management-v1` có merge-base đúng bằng `2b798c132de32ccc5f705b1c5edae77e8ff69f0f`; V2 đi trước 115 commit.
- `security/supabase-auth-implementation` có merge-base đúng bằng `ce84520f5012250af3b81be0d0edbab889910d83`; V2 đi trước 132 commit.
- `security/supabase-auth-integration-plan` có merge-base đúng bằng `2634d9de94f91d9e490fd112337272f12d687735`; V2 đi trước 166 commit.

Do đó PR #3, #4, #5, #6 có head commit nằm trong lịch sử tổ tiên của V2; nội dung nhánh nguồn đã được đưa vào V2 về mặt lịch sử Git. Không tạo thêm PR thay thế và không cherry-pick các commit này lần nữa. Các PR vẫn đang mở Draft; không tự đóng vì việc đóng PR là thay đổi trạng thái quản trị cần chủ dự án quyết định.

PR #1 và #2 trỏ tới hai nhánh rà soát có lịch sử đã phân kỳ với V2. Không thể kết luận toàn bộ patch đã nằm trong V2 chỉ dựa vào tên PR hoặc chủ đề. Phải so sánh từng tệp/commit có giá trị còn thiếu trước khi chọn cherry-pick hoặc đóng PR. Không merge toàn bộ hai nhánh rà soát vào V2.

### 18.2. Tài liệu bảo mật cũ và trạng thái V2

Đã phát hiện `SECURITY_REMEDIATION_PLAN.md` và `SAFETY_REVIEW.md` còn mô tả API thiếu middleware xác thực như trạng thái hiện tại, trong khi V2 đã có `server/auth.ts`, middleware `requireAppRole` và giao diện Auth.

Đã bổ sung phần cập nhật có ngày 03/12/2026 vào cả hai tài liệu trên V2 để phân biệt phát hiện lịch sử với trạng thái mã hiện tại. Kết luận đã hiệu chỉnh:
- Middleware và giao diện Auth đã có trong V2.
- Chưa nghiệm thu runtime, JWT/RLS thật, Storage, rate limit dùng chung, ngân sách Gemini, session/XSS, log/dữ liệu và kết nối Preview–Supabase.
- Lỗi quyền EXECUTE `has_app_role` vẫn chặn xác minh RLS.
Không xóa nội dung lịch sử gốc.

### 18.3. Lỗi liên kết và ngôn ngữ giao diện

Đã phát hiện footer trong `src/App.tsx` dùng URL repository cũ không đúng tên repository hiện tại; cả liên kết “Kho mã nguồn” và liên kết “Triển khai trên Vercel” trước đó đều trỏ tới repository cũ. Đã sửa hai URL sang repository chuẩn `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban` và Việt hóa hai nhãn footer.

Các commit trên nhánh V2:
- `bb1fd7d3cd2ddfbe08304438d6b6ba71dfabffbb`: sửa link kho mã nguồn và Việt hóa nhãn.
- `dffd46d1082a4bbdc9fd9fadbc7fadca88f63d55`: sửa tiếp URL clone trên Vercel còn sót.
- `e39920682b729c66ad1fabb4f02be0a6f3de31af`: cập nhật kế hoạch khắc phục bảo mật.
- `f0dbf638fbf70b9073722e347eddbafa00aaed8d`: cập nhật báo cáo rà soát an toàn lịch sử.

Đã đọc lại mã sau cập nhật và xác nhận liên kết kho mã nguồn trỏ đúng repository; liên kết Vercel clone đã được sửa sang cùng repository. Cần kiểm tra trực quan trên Preview sau khi deployment mới hoàn tất.

### 18.4. Đối chiếu pháp lý giữa tài liệu và registry

- `docs/architecture/08_LEGAL_APPLICABILITY_MATRIX.md` có nội dung phân tích một số trạng thái pháp lý cụ thể (ví dụ Nghị định 46/2026/NĐ-CP và Nghị quyết 15/2026/NQ-CP).
- `data/legal-registry/registry.json` hiện đặt `registryStatus = DRAFT_NOT_LEGAL_AUTHORITY`; các bản ghi khởi tạo vẫn là `CHUA_XAC_MINH`, chưa có ngày kiểm tra, người kiểm tra, người phê duyệt hoặc danh sách điều khoản.
- `docs/legal-registry/README.md` quy định chỉ bản ghi đã xác minh và được duyệt mới được dùng làm căn cứ.

Đây là khoảng cách giữa tài liệu nghiên cứu và dữ liệu vận hành: nội dung trong tài liệu 08 chưa được chuyển thành bản ghi pháp lý được duyệt trong registry. Không tự động nâng trạng thái registry hoặc kích hoạt quy tắc. Cần rà soát nguồn chính thức, lưu bản gốc, lập quan hệ hiệu lực/chuyển tiếp và có người phụ trách pháp chế phê duyệt trước khi sử dụng.

### 18.5. Rủi ro kỹ thuật bổ sung cần đưa vào kiểm thử

Rà soát mã V2 cho thấy:
- `src/utils/auth.ts` lưu session trong `sessionStorage`; cần đánh giá nguy cơ truy cập token khi có XSS, chính sách CSP, bề mặt render HTML và luồng refresh/logout. Chưa đủ bằng chứng để kết luận có lỗ hổng khai thác, nhưng phải có test/security review.
- `server.ts` có các giới hạn kích thước và số lượng đầu vào; chưa tìm thấy bằng chứng đã có rate limit dùng chung hoặc quota theo người dùng cho Gemini. Cần kiểm tra sâu trước khi mở ra Internet.
- `/api/health` không gắn middleware; hiện trả trạng thái, tên service và thời điểm. Cần giữ nội dung tối thiểu, không thêm cấu hình hoặc thông tin nhạy cảm.
- `src/components/AttpDossierReview.tsx` có luồng hồ sơ/tệp; chưa chứng minh được kiểm soát phân công hồ sơ theo đơn vị/công chức, lịch sử không ghi đè và quyền truy cập chéo bằng JWT thực tế.
- Unit tests Auth hiện mô phỏng HTTP/fetch; không thay thế kiểm thử tích hợp Supabase thật.

### 18.6. CI và deployment sau cập nhật

- CI run #348 (`47024574035`) trên commit `f0dbf638...` tiếp tục thất bại tại bước `bun install --frozen-lockfile`; các bước lint, unit tests và build bị skip.
- CI run #347 (`47024534170`) được kích hoạt trên commit `f0dbf638...` trước đó và chưa được coi là bằng chứng pass.
- Sau các commit cập nhật giao diện, run #348 vẫn là kết quả chặn hiện tại; cần chạy lại sau khi lockfile được đồng bộ.
- Các deployment Vercel Preview được kích hoạt cho nhiều commit do cập nhật tuần tự; phải kiểm tra deployment gắn với HEAD cuối cùng, không chọn deployment READY cũ hơn làm bằng chứng cho mã mới.

### 18.7. Kết luận cập nhật và hành động

1. Không nhập lại PR #3–#6; các commit đầu nhánh đã là tổ tiên V2. Chưa đóng PR nếu chưa có xác nhận quản trị.
2. Rà soát patch PR #1–#2 riêng lẻ; không merge toàn nhánh phân kỳ.
3. Đã sửa link repository và nhãn footer; kiểm tra trực quan sau khi Preview HEAD READY.
4. Giữ registry ở trạng thái dự thảo; đối chiếu pháp lý chính thức và duyệt trước khi kích hoạt.
5. Bổ sung kiểm thử session/XSS, rate limit/quota, phân công và truy cập chéo hồ sơ.
6. Ưu tiên cao nhất vẫn là đồng bộ lockfile bằng Bun 1.2.22 trong môi trường có kết nối; không bỏ frozen lockfile.
7. Không có thay đổi Supabase, migration, secret, PR merge, SSO hoặc Production trong đợt này.


### 18.8. Kết quả kiểm tra hoàn tất sau các cập nhật (03/12/2026)

- GitHub Actions run #349 (`47024653777`) trên commit `f6252ae655088773eefb499ace3085de38f484f3` của nhánh `safety-review/attp-audit-hardening`: cài phụ thuộc, TypeScript, unit tests và production build đều PASS.
- Kết quả run #349 chỉ áp dụng cho nội dung nhánh rà soát; không được dùng làm bằng chứng CI của nhánh V2 vì V2 có `package.json` và `bun.lock` không đồng bộ.
- V2 CI run #348 (`47024574035`) tiếp tục FAIL tại `bun install --frozen-lockfile`; log xác nhận Bun 1.2.22 đã giải quyết dependency nhưng lockfile frozen phát hiện thay đổi. Lint/test/build bị skip.
- Vercel Preview deployment mới của V2 gắn với commit `dffd46d1082a4bbdc9fd9fadbc7fadca88f63d55` đang ở trạng thái BUILDING tại lần kiểm tra cuối; chưa ghi nhận READY.
- Vì vậy, link giao diện đã được sửa trong mã nguồn và các tài liệu lịch sử đã được hiệu chỉnh, nhưng chưa thể xác nhận bằng bản Preview cuối cùng cho đến khi deployment hoàn tất và được kiểm tra trực quan.


---

## 19. Tái kiểm tra toàn dự án sau các thay đổi ngày 04/12/2026

### 19.1. Phạm vi kiểm tra

Đợt này đối chiếu:
- Cây mã nguồn nhánh `feature/docuguard-v2-hardening` (73 mục tại mốc commit `dffd46d1082a4bbdc9fd9fadbc7fadca88f63d55` được truy vấn).
- Nhánh `safety-review/attp-audit-hardening` (94 mục tại thời điểm truy vấn), các nhánh Auth và tài liệu liên quan.
- Master Spec 00, bản đồ nghiệp vụ 01, ma trận pháp lý 08, từ điển dữ liệu 06–07, Legal Registry README/JSON.
- Sổ điều phối này, hồ sơ scope-fit-gap, SOP, bộ tiêu chí/crosswalk 14 mẫu, hồ sơ BB2.6, hồ sơ Auth/API, DB hardening, RLS/RPC, SAFETY_REVIEW và workflow CI.
- PR #7, PR #8, trạng thái nhánh và GitHub Actions theo commit được cung cấp.

Đây là rà soát repository và trạng thái GitHub có thể đọc được; không phải kiểm thử toàn bộ runtime, kiểm toán xâm nhập, kiểm tra trực quan giao diện hay xác minh pháp lý độc lập từng văn bản.

### 19.2. Trạng thái quản trị nhánh và PR hiện tại

- Repository mặc định `main`; V2 vẫn là nhánh phát triển chuẩn theo quyết định đã ghi tại mục 16.1; nhánh safety-review chỉ giữ vai trò kiểm toán/tài liệu.
- Production không được suy ra đã có V2. Snapshot lịch sử tại mục 14 ghi Production gắn `main`; lần rà soát này không thực hiện promote hoặc thay đổi Production.
- PR #7 `fix: restore DocuGuard V2 CI build`: open, Draft, base `feature/docuguard-v2-hardening`, head `fix/docuguard-v2-ci-build-20261203`, commit `e31a58298c0fb3afa78392839450a18bea77761d`. GitHub Actions run #354 / ID `47074111182` cho commit này kết thúc `success`. PR không được merge; kết quả CI chỉ xác nhận patch branch của PR #7, không phải bằng chứng nhánh V2 đã nhận thay đổi.
- PR #8 `docs(auth): add runtime integration validation plan`: open, Draft, base `security/supabase-auth-implementation`, head `test/docuguard-auth-runtime-validation`, commit `5c96a7b4ac862fc1ab199761792ca4a9f8a5f546`. Chưa có workflow run được trả về cho commit PR #8. PR chỉ bổ sung tài liệu kiểm thử, không thay đổi mã hoặc cấu hình.
- Không tự merge, đóng, đổi base hoặc chuyển Draft thành Ready đối với PR #1–#8. Cần rà soát trạng thái hiện tại từng PR trước khi có thao tác quản trị.

### 19.3. Hiệu chỉnh trạng thái CI và OCR

- V2 từng bị chặn tại `bun install --frozen-lockfile` do lockfile không đồng bộ với `package.json`.
- PR #7 đã bổ sung thay đổi lockfile bằng Bun 1.2.22 và chỉnh các lỗi build liên quan. CI run #354 đạt; hồ sơ trước đó ghi nhận sandbox chạy frozen install, lint, 15 unit tests, build và diff check đều đạt trên PR patch.
- Đây là tiến triển thực chất nhưng chưa phải trạng thái đã hợp nhất vào nhánh V2. Không bỏ `--frozen-lockfile` và không ghi nhận CI V2 đã đạt trước khi kiểm tra commit sau khi PR được xử lý.
- Tài liệu mục 16–18 đã ghi nhận metadata tiếng Việt, OCR resource guards và test biên OCR đã được commit ở V2 theo các SHA nêu tại các mục đó. Tuy nhiên, phải xác định chính xác các commit đó có nằm trong HEAD hiện hành hay không trước khi sửa tiếp; không tạo lại các guard hoặc test đã có.
- Các giới hạn OCR 25 MiB/tệp, 100 trang, 10.000 pixel mỗi chiều và 20 triệu pixel/trang là giới hạn kỹ thuật được cấu hình; chưa phải ngưỡng chất lượng OCR đã hiệu chuẩn. Cần kiểm thử bằng bộ tài liệu giả lập có nhãn và đo riêng theo loại tài liệu.

### 19.4. Kiểm kê nội dung đã có và khoảng trống còn lại

| Miền | Nội dung đã có | Kết luận rà soát | Việc còn thiếu có ý nghĩa |
|---|---|---|---|
| Kiến trúc sản phẩm | Master Spec 00 và tài liệu 01–08 | Đã có khung nguyên tắc tương đối đầy đủ; không tạo bộ kiến trúc song song | Chuyển từng nguyên tắc thành tiêu chí nghiệm thu và đối chiếu với mã V2 |
| Nghiệp vụ V1.0 | Scope-fit-gap, vị trí việc làm, 14 nhiệm vụ/SOP | Đã có đặc tả tài liệu; chưa đồng nghĩa luồng phần mềm hoàn chỉnh | Chứng minh một hồ sơ đi từ tiếp nhận đến báo cáo, có kiểm soát người xác minh |
| 14 mẫu/BB | So sánh, crosswalk và programmable criteria | Đã có tài liệu theo mẫu; chưa chứng minh cấu hình đã được duyệt và chạy đúng | Kiểm thử từng nhánh mẫu, tiêu chí nguyên tử, nguồn chứng cứ, điều kiện áp dụng |
| BB2.6 | Bộ hồ sơ DEC, dữ liệu mô phỏng, test spec, test pack | Đã có gói đặc tả; các DEC và ca SIM-TEST vẫn cần bằng chứng theo sổ quyết định | Không chạy dữ liệu/test tích hợp trước khi đủ phê duyệt và môi trường cô lập |
| Pháp lý | Ma trận 08, README và registry JSON | Registry vẫn `DRAFT_NOT_LEGAL_AUTHORITY`; các mục khởi tạo `CHUA_XAC_MINH` | Thu thập bản gốc chính thức, kiểm tra hiệu lực/điều khoản/chuyển tiếp, người rà soát và phê duyệt |
| Auth/API | Middleware, giao diện Auth, unit tests trên nhánh phát triển | Đã có mã nguồn; chưa có bằng chứng runtime đầy đủ | JWT thật, reset email, role, tài khoản inactive, truy cập chéo, Preview↔DEV |
| DB/RLS/RPC | Snapshot 64 bảng RLS, 73 policy, review GRANT/helper/RPC | Có phát hiện cụ thể; migration source trong V2 chưa được tìm thấy ở cây 73 mục | Khôi phục/đối chiếu migration có thẩm quyền; sửa theo gói review + rollback + JWT tests |
| Storage | Bucket riêng tư và policy được ghi nhận trong snapshot | Chưa có bằng chứng upload/download và truy cập chéo bằng JWT | Test riêng Storage theo từng danh tính/hồ sơ giả lập |
| OCR | PDF.js/Tesseract, giới hạn tài nguyên và test đã ghi nhận | Có guard kỹ thuật; chất lượng OCR chưa hiệu chuẩn | Bộ chuẩn tài liệu tiếng Việt có nhãn, kiểm thử trang thiếu/ghép/ảnh mờ, confidence calibration |
| Cảnh báo pháp lý | Có nhánh legal warnings riêng và phân tích xung đột provenance | Không được nhập nguyên nhánh; nguy cơ cảnh báo bị loại bởi evidence filter | Thiết kế schema matchedText/reviewSignal/provenance/vị trí; test ngữ cảnh trên V2 |
| Dữ liệu/audit | Từ điển dữ liệu và thiết kế nhật ký | Chưa có bằng chứng lịch sử bất biến và gắn actor/phiên bản end-to-end | Kiểm thử sửa/xóa/ghi đè, audit trail, phiên bản hồ sơ và tài liệu |
| CI/triển khai | Workflow quality và Vercel Preview | Có tiến triển ở PR #7; chưa chứng minh V2 HEAD nhận patch và CI pass | Kiểm tra CI đúng HEAD sau khi cập nhật V2; Preview đúng commit; không coi READY là nghiệm thu |
| Giao diện | Yêu cầu tiếng Việt; một số metadata/footer đã được sửa trong lịch sử V2 | Cần xác minh toàn bộ nhãn, thông báo lỗi, trang trống, email và tài liệu xuất | Kiểm tra trực quan trên Preview được cấp quyền; không bypass SSO |
| Quản trị vận hành | Có mô tả vai trò và hồ sơ bảo mật | Chưa có bằng chứng đầy đủ về giám sát, backup/restore, incident và rollback | Runbook vận hành, phục hồi, ứng cứu sự cố, quản lý secrets và phân quyền người vận hành |

### 19.5. Các phát hiện mới/được củng cố trong lần rà soát này

1. **Không thiếu kế hoạch tổng thể:** sổ điều phối đã có các cổng G0–G5 và nhiều lần cập nhật đến mục 18. Không tạo một tài liệu kế hoạch tổng quát khác; cập nhật sổ này làm nguồn điều phối.
2. **CI đã có bản sửa nhưng ở PR:** run #354 pass trên commit PR #7. Phải phân biệt patch branch và nhánh V2; không tự hợp nhất PR.
3. **Kế hoạch kiểm thử runtime Auth đã được bổ sung:** PR #8 có 12 kịch bản và nguyên tắc không dùng tài khoản quản trị hiện hữu. Chưa có runtime test hoặc CI evidence.
4. **Legal Registry vẫn khóa đúng nguyên tắc an toàn:** trạng thái dự thảo không phải lỗi cần tự động sửa thành VERIFIED. Khoảng trống là quy trình thu thập nguồn và phê duyệt thực tế.
5. **Rủi ro migration vẫn là điều kiện chặn:** không tìm thấy thư mục migration trong cây V2 được truy vấn; snapshot Supabase trước đó ghi 47 migration records. Không tái tạo lịch sử bằng SQL suy đoán.
6. **Đặc tả nghiệp vụ lớn hơn mức triển khai được chứng minh:** tài liệu mô hình nhiều sản phẩm/nhiều hoạt động/nhiều cơ sở, nhưng hồ sơ rà soát trước ghi nhận checklist UI còn cố định. Cần đối chiếu trực tiếp mã mới nhất trước khi kết luận thay đổi; không coi tài liệu kiến trúc là tính năng đã chạy.
7. **Chưa có cơ sở mở vận hành hồ sơ thật:** thiếu nghiệm thu pháp lý, Auth/RLS/Storage, audit trail, OCR quality, luồng end-to-end và runbook.

### 19.6. Thứ tự công việc cập nhật — không tạo trùng

| Thứ tự | Việc | Cách xử lý | Điều kiện đóng |
|---|---|---|---|
| P0 | Xác định commit/branch V2 hiện hành và trạng thái PR #7 | Đối chiếu ancestry, diff và CI sau khi PR được xử lý; không merge thay chủ dự án | Có SHA V2 mới, checks pass đúng SHA |
| P1 | Migration provenance và DB remediation | Chỉ thu thập/đối chiếu nguồn migration; chuẩn bị một gói migration review có pre-check, test, rollback | Có nguồn gốc 47 migration, mapping schema và phê duyệt riêng trước khi áp dụng |
| P2 | Auth/RLS/Storage runtime | Dùng tài khoản DEV riêng và dữ liệu giả lập; theo kế hoạch ở PR #8 | Có bằng chứng theo từng role, truy cập chéo và Storage |
| P3 | Pháp lý và 14 mẫu | Rà soát bản gốc chính thức, điều khoản, thời điểm áp dụng, TTHC địa phương; phê duyệt từng cấu hình | Registry và cấu hình được người có trách nhiệm xác minh/duyệt |
| P4 | OCR và legal warning | Hiệu chuẩn OCR; thiết kế provenance trước khi tích hợp legal warning | Test biên, test ngữ cảnh, evidence trace đạt |
| P5 | Nghiệp vụ end-to-end và audit | Chạy bộ hồ sơ mô phỏng đã duyệt, kiểm tra báo cáo và lịch sử | Có biên bản nghiệm thu theo vai trò và từng sản phẩm đầu ra |
| P6 | Vận hành và phát hành | Hoàn thiện giám sát, backup/restore, rollback, incident, bảo vệ dữ liệu | Có phê duyệt chủ dự án và các đầu mối nghiệp vụ/pháp lý/bảo mật |

### 19.7. Những việc đã thực hiện trong đợt này và giới hạn

- Đã đọc cây repository V2 và nhánh kiểm toán, đối chiếu các tài liệu kiến trúc, sản phẩm, pháp lý, bảo mật, kiểm thử, trạng thái PR/CI.
- Đã kiểm tra PR #7 và run #354; xác nhận CI success trên commit PR.
- Đã kiểm tra PR #8; xác nhận PR Draft, chưa có workflow run được trả về.
- Đã xác định nội dung đã có để tránh tạo tài liệu trùng.
- Chưa sửa mã nguồn V2, chưa chạy kiểm thử runtime, chưa truy cập/bypass Preview SSO, chưa truy vấn hoặc thay đổi Supabase, chưa thay đổi secrets, chưa merge PR và chưa tác động Production.

**Kết luận:** tiếp tục dùng sổ điều phối này làm nguồn quản trị duy nhất. Bước tiếp theo không phải viết thêm đề án; phải chốt trạng thái PR #7/commit V2, rồi triển khai theo P1–P6 với các cổng phê duyệt đã nêu. Không coi bất kỳ nội dung tài liệu hoặc trạng thái deployment READY nào là nghiệm thu nếu thiếu bằng chứng tương ứng.


---

## 20. Kết quả P0 và kiểm tra nguồn gốc migration sau merge PR #7 (04/12/2026)

### 20.1. P0 — đã đóng

- PR #7 đã được chuyển từ Draft sang Ready for review và squash merge thành công vào đúng nhánh `feature/docuguard-v2-hardening`.
- Merge commit: `c762693f30e7fccb3486a3741829aad0814c5373`; parent là V2 baseline `dffd46d1082a4bbdc9fd9fadbc7fadca88f63d55`.
- GitHub Actions run #357 / ID `47265268624` trên merge commit kết thúc `success`: locked dependency install, TypeScript check, unit tests và production build đều thành công.
- Vercel Preview deployment `dpl_rofQUwSDuoxQtY13iw4ppb4ozU27` đạt `READY`, đúng nhánh V2 và commit merge. URL: https://phan-mem-tham-dinh-van-5p0oxc8nm-tuan-s-projects19.vercel.app
- Chỉ merge vào nhánh phát triển V2. Không merge vào `main`, không promote Production, không thay đổi Supabase hoặc secrets.
- Kết luận P0: đủ điều kiện đóng về mặt tích hợp mã nguồn và CI. Chưa phải nghiệm thu runtime hay nghiệp vụ.

### 20.2. Đối chiếu migration registry Supabase DEV

Đã truy vấn chỉ đọc trực tiếp project `cong-chuc-tham-dinh-attp-dev` (`nresxqsvdhzqoetsvhhr`):

- Migration history có **47 bản ghi**, từ version `20261007101514` / `attp_v1_world_model` đến `20261106074057` / `attp_storage_scope_and_preserve_test_dossier`.
- Schema `public` hiện liệt kê **64 bảng**.
- Không có migration SQL nào được áp dụng trong đợt kiểm tra này; không chạy DDL/DML.

### 20.3. Truy vết repository và phân loại tệp SQL

Đã kiểm tra cây repository ở commit V2 sau merge và các nhánh `main`, `safety-review/attp-audit-hardening`, `security/supabase-auth-implementation`, `docs/project-consolidation-20261118`, `feature/attp-dossier-review-v1`:

- Cây V2 sau merge có 73 mục; không có thư mục `supabase/migrations`, không có tệp `.sql` và không có thư mục schema/migration.
- Các nhánh main, Auth, consolidation và dossier V1 được kiểm tra cũng không có migration SQL.
- Nhánh `safety-review/attp-audit-hardening` có đúng hai tệp mang hậu tố `.review.sql`: `docs/security/attp-01-table-grants.review.sql` và `docs/security/attp-02-helper-and-default-privileges.review.sql`. Tài liệu `ATTP-database-hardening-review.md` xác định rõ đây là bản rà soát, **không phải Supabase migration và chưa được thực thi**. Không được đưa hai tệp này vào bộ migration lịch sử hoặc chạy chúng như migration.
- Tài liệu DB hardening cũng ghi nhận 47 migration records và yêu cầu đối chiếu nguồn migration trước khi áp dụng bất kỳ remediation nào.

### 20.4. Kết luận P1 — chưa đóng, có điều kiện chặn

Hiện đã xác nhận được danh mục metadata của 47 migration và trạng thái schema 64 bảng, nhưng **chưa truy xuất được 47 tệp SQL gốc**. Vì vậy chưa thể xác nhận:
- Nội dung DDL/DML chính xác của từng migration;
- Thứ tự phụ thuộc, trigger, function, policy, grant và default privilege tại từng thời điểm;
- Khả năng dựng lại schema DEV từ repository sạch;
- Tính toàn vẹn giữa migration history và schema hiện tại, hoặc migration nào có thay đổi ngoài lịch sử đã ghi.

Không được suy đoán SQL từ tên migration, không tạo migration giả để khớp version history, không dùng schema hiện tại để viết ngược thành lịch sử, và không reset/rebase/restore Supabase DEV trong giai đoạn này.

### 20.5. Hành động P1 tiếp theo

1. Tìm nguồn lưu trữ có thẩm quyền của migration SQL: bản sao repo/local archive, backup/export có kiểm soát, lịch sử triển khai hoặc hồ sơ kỹ thuật của người tạo migration.
2. Thu thập từng tệp cùng checksum, version, tên, thời điểm, nguồn commit/người tạo; giữ nguyên bản gốc, không chỉnh sửa.
3. Lập bảng đối chiếu 47 dòng: migration registry ↔ tệp SQL ↔ commit/nguồn ↔ đối tượng DB được tạo/sửa ↔ kết quả xác minh.
4. Nếu không tìm được một hoặc nhiều tệp, đánh dấu `MISSING_SOURCE`; không tự tái tạo. Chỉ lập kế hoạch phục hồi riêng sau khi chủ dự án và người quản trị DB chấp thuận.
5. Sau khi có nguồn, mới thực hiện static review, dependency ordering, schema diff, pre-check, rollback design và test trên môi trường cô lập. Mọi thao tác DDL/privilege vẫn cần phê duyệt riêng.

### 20.6. Giới hạn và bảo toàn

- Chỉ thực hiện GitHub read và Supabase read-only metadata/schema inventory.
- Không chạy SQL sửa đổi, không áp dụng migration, không sửa RLS/GRANT/function, không tạo user, không sửa dữ liệu, không thay đổi bucket, secret hoặc cấu hình Auth.
- P1 vẫn mở cho đến khi có nguồn gốc SQL đủ tin cậy và bảng đối chiếu được kiểm tra.


### 20.7. Mở rộng truy tìm nguồn migration — kết quả 04/12/2026

Đã mở rộng tìm kiếm chỉ đọc ngoài cây HEAD:

- Kiểm tra lịch sử GitHub theo các đường dẫn thông dụng `supabase/migrations`, `supabase`, `migrations`, `database/migrations`, `db/migrations`, `sql/migrations`: API lịch sử commit không trả về commit nào cho các đường dẫn này.
- Tìm kiếm mã nguồn GitHub theo các dấu vết `attp_v1_world_model`, `CREATE TABLE public.attp_dossiers`, `supabase/migrations`, `record_finding_support_link_review`: không trả về kết quả mã nguồn trong repository.
- Tìm trong Library các nội dung liên quan migration SQL, bản backup/export Supabase và version đầu tiên. Tìm thấy báo cáo kiểm toán 30/11/2026 và hồ sơ bảo toàn ATTP.1–ATTP.7; các tài liệu này xác nhận tình trạng thiếu migration source, nhưng không chứa 47 tệp SQL gốc hoặc gói backup database có thể đối chiếu.
- Phân biệt rõ: tìm kiếm không tìm thấy trong các nguồn đã truy cập không chứng minh rằng không tồn tại bản sao ở máy cá nhân, máy của người triển khai, hệ thống lưu trữ khác hoặc lịch sử ngoài repository.

**Kết luận truy tìm:** các nguồn hiện được kết nối (GitHub branches/commit history/code search, Supabase migration metadata/schema inventory và Library) chưa cung cấp SQL gốc. Không có cơ sở tiếp tục suy đoán hoặc dựng lại 47 migration.

**Nguồn cần chủ dự án/người triển khai cung cấp để mở khóa P1:**
1. Bản ZIP repository hoặc thư mục dự án tại máy đã chạy Supabase CLI, đặc biệt `supabase/migrations/`.
2. Bản sao lưu thư mục migration từ máy/người tạo các migration, kèm lịch sử Git nếu có.
3. Hồ sơ triển khai hoặc tệp SQL đã dùng khi tạo schema, function, policy, grant và trigger.
4. Nếu chỉ còn database backup: bản backup/export đầy đủ kèm thông tin công cụ, thời điểm, project/ref và phạm vi; lưu ý backup schema hiện tại không tự thay thế lịch sử SQL của từng migration.

Khi nhận được nguồn, trước hết kiểm tra danh sách tệp, checksum và version; không chạy SQL. Nếu không có nguồn, P1 chuyển thành phương án quản trị phục hồi riêng: chụp schema hiện trạng, lập baseline mới có ngày hiệu lực và nguồn xác minh, đánh dấu rõ đây là baseline phục hồi chứ không phải lịch sử 47 migration; chỉ thực hiện sau phê duyệt riêng của chủ dự án và quản trị DB.


## 21. Phục hồi nguyên bản 47 migration từ Supabase DEV — 04/12/2026

- Đã truy xuất trực tiếp, chỉ đọc từ `supabase_migrations.schema_migrations` của project `nresxqsvdhzqoetsvhhr`.
- Xác nhận bảng có các trường `version`, `statements`, `name`, `created_by`, `idempotency_key`, `rollback`; đây là nơi lưu phần thân SQL, không chỉ danh sách phiên bản.
- Đã đọc đủ 47 hàng theo thứ tự `version`, lấy `statements` và `rollback`, đồng thời lấy dấu vân tay PostgreSQL `md5(statements::text)`.
- Đã tạo lại 47 tệp SQL bằng cách nối các phần tử `statements` theo đúng thứ tự; không chỉnh sửa nội dung SQL, không thực thi migration.
- Tạo nhánh lưu trữ riêng: `recovery/docuguard-original-migrations-20261204`, xuất phát từ commit V2 `c762693f30e7fccb3486a3741829aad0814c5373`.
- Commit lưu trữ: `7f1415bd9bd997508cd405fce8b22df521d75da8`.
- Đường dẫn: `supabase/migrations/` (47 tệp) và `docs/recovery/supabase-migrations/README.md`.
- Kiểm tra Git tree sau commit: có đúng 47 tệp `.sql` và README; đã tải kiểm tra nội dung tệp đầu `20261007101514_attp_v1_world_model.sql` (2.882 ký tự) và tệp cuối `20261106074057_attp_storage_scope_and_preserve_test_dossier.sql` (3.072 ký tự).
- README ghi rõ MD5 là `md5(statements::text)`, không phải checksum byte của tệp SQL sau nối; `rollback` là NULL ở các hàng đã trích xuất.
- Trạng thái: **ĐÃ KHÔI PHỤC VÀ LƯU TRỮ 47 TỆP SQL TỪ NGUỒN SUPABASE DEV**. Chưa xác nhận hash byte-to-byte bằng cách đọc lại toàn bộ 47 blob; cần kiểm tra tiếp theo theo từng nhóm và so sánh với dữ liệu nguồn.
- Không có DDL/DML, không chạy migration, không sửa schema/dữ liệu/RLS/Storage/Auth/Secrets; không thay đổi Vercel hoặc Production.
- Không merge nhánh lưu trữ vào V2 hoặc `main`; nhánh được giữ riêng để bảo toàn lịch sử và chờ kiểm tra tĩnh.

### Việc kế tiếp sau phục hồi

1. Tải đọc lại 47 tệp trên nhánh lưu trữ, đối chiếu version/name, độ dài và MD5 nguồn `statements::text` (ghi rõ giới hạn do biểu diễn mảng PostgreSQL).
2. Phân tích tĩnh từng migration theo thứ tự: DDL, DML/seed, function, trigger, RLS, grants, Storage, rollback.
3. So sánh trạng thái migration với schema hiện tại; lập drift report, không chạy SQL.
4. Chỉ sau khi hoàn tất kiểm tra và phê duyệt mới đề xuất bước tiếp theo.

### 21.1. Xác minh toàn vẹn 47/47 tệp — 04/12/2026

Đã hoàn tất kiểm tra đọc lại toàn bộ tệp lưu trữ trên nhánh `recovery/docuguard-original-migrations-20261204` và đối chiếu trực tiếp với 47 hàng nguồn trong `supabase_migrations.schema_migrations` của Supabase DEV:

- **47/47 tệp có nội dung khớp chính xác** với chuỗi `statements.join("\\n")` lấy từ hàng nguồn tương ứng.
- Đã đối chiếu tên tệp theo cặp `version_name.sql`, số lượng phần tử `statements`, độ dài nội dung nguồn/lưu trữ và giá trị `md5(statements::text)`.
- Không phát hiện tệp thiếu, sai tên, sai độ dài hoặc khác nội dung trong 47 trường hợp.
- Phép so sánh nội dung là so sánh trực tiếp chuỗi SQL nguồn đã nối với nội dung blob GitHub đọc lại; MD5 trong README là fingerprint của biểu diễn PostgreSQL `statements::text`, không được diễn giải thành SHA/MD5 của byte tệp.
- Kết quả xác nhận **tính toàn vẹn của bản lưu trữ so với dữ liệu nguồn hiện còn trong Supabase DEV**. Kết quả này không chứng minh các migration an toàn để chạy lại, không xác nhận schema hiện tại tương thích với toàn bộ lịch sử và không thay thế kiểm tra drift.

**Trạng thái P1:** Đã đóng được điểm nghẽn truy xuất và xác minh nguồn SQL. P1 vẫn mở đối với phần static review, phân tích phụ thuộc và schema drift; không được đánh dấu hoàn tất toàn bộ P1 ở thời điểm này.

**Bước tiếp theo:** phân loại và rà soát tĩnh đủ 47 tệp theo thứ tự version: DDL, DML/seed, function, trigger, RLS, GRANT/REVOKE, Storage và rollback; sau đó lập bảng đối chiếu migration history ↔ schema hiện tại. Chỉ đọc, không thực thi SQL và không thay đổi Supabase.


---

## 22. Rà soát tĩnh 47 migration và đối chiếu schema DEV — 04/12/2026

### 22.1. Phạm vi, nguồn và giới hạn

Đã rà soát chỉ đọc:
- 47 bản ghi trong `supabase_migrations.schema_migrations` của Supabase DEV `nresxqsvdhzqoetsvhhr`;
- 47 tệp SQL tương ứng trên nhánh `recovery/docuguard-original-migrations-20261204`;
- catalog hiện tại của schema `public`, các policy `storage.objects`, bucket `attp-dossiers-private`, function ACL và trigger.

Bản lưu trữ 47/47 đã được xác minh nội dung ở mục 21.1. Trong đợt này tiếp tục trích xuất toàn bộ SQL nguồn (khoảng 120.818 ký tự) và phân loại DDL, DML/seed, function, view, trigger, policy, index và quyền.

**Không chạy migration, không chạy DDL/DML, không thay đổi dữ liệu, schema, RLS, GRANT, Storage, Auth, Vercel, secrets, nhánh ứng dụng hoặc Production.**

### 22.2. Kết quả đối chiếu hiện diện đối tượng

| Hạng mục | SQL nguồn | Catalog hiện tại | Kết quả |
|---|---:|---:|---|
| Migration | 47 | 47 | Khớp |
| Bảng public | 64 | 64 | Khớp tên; không thiếu/thừa bảng |
| Tên cột của 64 bảng | Đã trích xuất từ CREATE/ALTER | Đã đối chiếu | Không phát hiện thiếu/thừa tên cột |
| View | 6 | 6 | Khớp tên |
| Function | 8 | 8 | Khớp tên |
| Trigger | 1 | 1 | Khớp; trigger trên `auth.users` |
| RLS | 64 bảng | 64 bảng bật RLS | Khớp |
| Policy | 73 policy public + 2 policy Storage | 73 policy public + 2 policy Storage | Khớp phạm vi |
| Index khai báo tường minh | 68 tên | Đều có trong catalog | Không phát hiện thiếu tên index |

Lưu ý:
- Catalog có 163 index tổng cộng; số lớn hơn 68 do có index tự sinh từ PRIMARY KEY và UNIQUE constraints. Cả 68 tên index khai báo tường minh trong migration đều có mặt trong catalog.
- 6 view hiện tại đều có `security_invoker=true`.
- Đã tiếp tục đối chiếu **556/556 cột**: kiểu dữ liệu và nullability khớp; **167/167 default** khớp sau khi chuẩn hóa các cast PostgreSQL như `::text` và `::uuid[]`.
- Số lượng ràng buộc trong DDL và catalog cũng khớp: 64 PRIMARY KEY, 98 FOREIGN KEY, 31 UNIQUE và 32 CHECK.
- Đây là kết quả đối chiếu cấu trúc sâu hơn nhưng chưa phải chứng nhận tương đương tuyệt đối: chưa so sánh từng biểu thức định nghĩa của mọi constraint/FK, định nghĩa index, toàn bộ policy expression/ACL và toàn bộ function body theo từng phiên bản. Không suy ra tính đúng nghiệp vụ hoặc quyền runtime từ việc cấu trúc khớp.
- Không có khóa ngoại trực tiếp nối cụm `attp_dossiers/attp_dossier_documents` với cụm `cases/case_versions/assessment_runs/evidence_items`. Đây là khoảng trống mô hình liên kết nghiệp vụ, không phải thiếu bảng hoặc cột trong migration.

### 22.3. P0 — Quyền EXECUTE của helper RLS bị thu hồi

Đối chiếu lịch sử:
1. Migration `20261007101737_attp_v1_rls_read_policies` tạo `public.has_app_role(text[])`, sau đó cấp EXECUTE cho `authenticated` và tạo các policy gọi hàm.
2. Migration kế tiếp `20261007101745_attp_v1_harden_role_helper` thu hồi EXECUTE của cả `anon` và `authenticated`.
3. Catalog hiện tại xác nhận EXECUTE chỉ còn cho `postgres` và `service_role`; `authenticated` không có quyền.
4. Có **59 policy public** đang gọi `has_app_role`.

**Tác động:** truy cập trực tiếp bằng JWT `authenticated` vào các bảng có policy gọi helper sẽ bị lỗi quyền thực thi hàm hoặc không thể đánh giá policy. Đây là lỗi chặn đã có bằng chứng, không phải suy luận từ tên migration. Hai policy Storage ban đầu gọi helper đã được migration cuối thay bằng policy kiểm tra đường dẫn hồ sơ nên không tính vào 59 policy public.

**Hướng xử lý đã có:** `docs/security/attp-02-helper-and-default-privileges.review.sql` đã đề xuất cấp lại EXECUTE cho `authenticated`, thu hồi `PUBLIC/anon`, đặt search_path rỗng và siết default privileges. Đây vẫn là SQL review, chưa được thực thi. Phải kiểm thử bằng tài khoản thử nghiệm theo các trạng thái: đang hoạt động/có vai trò, không hoạt động, không có vai trò, vai trò không phù hợp; đồng thời kiểm thử cả quyền đọc và truy cập chéo hồ sơ. Nếu V2 sử dụng server `service_role`, API phải tự xác minh danh tính/vai trò/phạm vi hồ sơ; không được lấy việc service_role bypass RLS làm bằng chứng RLS đã đúng.

### 22.4. P1 — RPC rà soát liên kết chứng cứ không tương thích schema

Function `record_finding_support_link_review(uuid,text,text,text,text)` trong migration `20261019094720` tham chiếu:
- `app_users.id`;
- `app_users.auth_user_id`.

Catalog hiện tại xác nhận `public.app_users` chỉ có `user_id`, `display_name`, `is_active`, `created_at`; không có hai cột mà function tham chiếu.

Migration `20261019094731` đã thu hồi EXECUTE của `PUBLIC`, `anon`, `authenticated`; catalog hiện tại chỉ còn `postgres/service_role`. Đây là trạng thái khóa RPC có chủ đích cho đến khi có backend phù hợp, không được tự cấp lại quyền.

**Kết luận:** function body hiện không tương thích schema. Trước khi dùng lại phải thiết kế lại phép nối vai trò theo `app_users.user_id = user_roles.user_id`, xác định cách truyền ngữ cảnh người dùng tới backend, kiểm soát quyền và kiểm thử audit event. Không thêm cột `id/auth_user_id` chỉ để làm cho function cũ chạy.

### 22.5. P1 — Các function chuyển trạng thái và tính toán chưa có quyền ghi tương ứng

Catalog hiện tại xác nhận:
- `propose_storage_factor_result`, `approve_storage_factor_transition`, `apply_approved_storage_factor_transition` có EXECUTE cho `authenticated`, nhưng các bảng `storage_factor_review_transition_log`, `storage_factor_review_decisions`, `storage_factor_evidence_reviews`, `storage_factor_assessments` chỉ có quyền đọc và policy đọc đối với `authenticated`; không có quyền ghi/policy ghi tương ứng cho các thao tác mà function thực hiện.
- Ba function trên là SECURITY INVOKER. Vì vậy EXECUTE function không làm tăng quyền ghi trên bảng; các thao tác INSERT/UPDATE sẽ bị chặn.
- `propose_storage_factor_result` ở phiên bản cuối không kiểm tra tài khoản hoạt động/vai trò trước khi ghi đề xuất; trường actor role được ghi là `SYSTEM_DRAFT`. Nếu sau này mở quyền ghi, phải thiết kế lại xác thực người gọi và quyền theo vai trò trước.
- `refresh_lot_balance_assessment` và `refresh_traceability_chain_gate` có EXECUTE cho `anon/authenticated`, nhưng là SECURITY INVOKER; bảng đích chỉ có policy đọc, không có quyền ghi phù hợp. Các function này không thể cập nhật/lưu kết quả qua luồng authenticated hiện tại.

Các comment trong migration `20261019091411` mô tả một số workflow là tùy chọn, không phải bước bắt buộc của quy trình công chức trực tiếp thẩm định. Vì vậy không tự mở quyền ghi để làm các function này chạy. Trước tiên phải quyết định chức năng nào thuộc V1; chức năng ngoài V1 giữ trạng thái không sử dụng hoặc khóa rõ ràng. Nếu cần dùng, lập thiết kế quyền riêng, kiểm thử theo JWT/role thực tế và kiểm soát phạm vi hồ sơ.

### 22.6. P1 — Migration chứa dữ liệu mẫu và thao tác backfill

Các migration không chỉ tạo cấu trúc. Có các thao tác seed/backfill gắn với dữ liệu thử nghiệm, nổi bật:
- `20261007103452`: tạo dữ liệu entity-resolution/audit mẫu;
- `20261016041256`, `20261019023423`, `20261019023440`, `20261019023623`: tạo/cập nhật dữ liệu đánh giá bảo quản và các bản ghi rà soát cho kịch bản thử nghiệm Goldfruit;
- `20261106074057`: chèn hồ sơ thử nghiệm `ATTP-2026-0001`, checklist mẫu và các bản ghi tài liệu lấy từ một đường dẫn Storage cố định.

Catalog DEV hiện ghi nhận 1 hồ sơ ATTP, 7 checklist item và 7 tài liệu; phù hợp với dấu vết dữ liệu mẫu trong migration. Migration cuối sử dụng UUID người dùng và đường dẫn Storage cố định.

**Rủi ro:** không được coi toàn bộ 47 tệp là gói migration có thể áp dụng nguyên trạng cho Production hoặc môi trường sạch. Dữ liệu mẫu/backfill phải được tách khỏi schema migration hoặc có điều kiện môi trường rõ ràng, manifest, kiểm soát đối tượng đích và tiêu chí dọn dữ liệu. Giữ nguyên 47 tệp lịch sử đã phục hồi; không sửa nội dung gốc. Khi chuẩn bị triển khai môi trường khác, phải lập gói migration triển khai riêng được review và phê duyệt.

Hai migration `20261019024744` và `20261019090232` có DO smoke test. Các test chạy trong ngữ cảnh thực thi migration; trong khối test không có `SET ROLE authenticated` hoặc thiết lập JWT người dùng. Vì vậy chúng không chứng minh quyền của JWT `authenticated`, RLS hay quyền ghi của người dùng thật. Do đó không dùng chúng làm bằng chứng kiểm thử tích hợp/phân quyền.

### 22.7. P1 — Phân quyền hồ sơ và Storage cần thống nhất

- Policy SELECT/UPDATE của `attp_dossiers` cho phép người tạo hồ sơ truy cập khi `app_users.is_active=true`; nhánh quyền của người tạo không kiểm tra họ còn vai trò nghiệp vụ trong `user_roles` hay không. Nếu quy tắc quản trị yêu cầu thu hồi vai trò đồng nghĩa thu hồi quyền hồ sơ, policy hiện tại chưa đáp ứng. Cần quyết định rõ cơ chế thu hồi vai trò, chuyển giao hồ sơ và quyền lưu trữ trước khi sửa.
- Policy INSERT/UPDATE của bảng con dựa vào `created_by=auth.uid()` và khả năng nhìn thấy hồ sơ cha. Trong khi đó policy Storage upload cuối cùng yêu cầu hồ sơ cha có `created_by=auth.uid()`. Lãnh đạo có thể nhìn thấy hồ sơ người khác theo policy cha nhưng không thể tải tệp vào hồ sơ đó theo policy Storage. Cần xác định đây là chủ ý hay thiếu sót của quy trình phân công.
- Bucket `attp-dossiers-private` hiện là private, giới hạn 25 MiB, allowlist PDF/DOCX/TXT/Markdown/CSV. Đã đối chiếu `AttpDossierReview.tsx`: phân hệ hồ sơ cũng chỉ chấp nhận các nhóm định dạng này, nên danh sách định dạng chức năng phù hợp với allowlist. Vẫn cần kiểm thử upload thực tế với MIME do trình duyệt gửi; OCR ảnh trong `DocumentAuditor` là luồng cục bộ riêng, không phải luồng lưu ảnh vào bucket hồ sơ.
- Storage hiện có policy đọc và tải lên; không có policy UPDATE/DELETE. Nếu hồ sơ cần quản lý phiên bản hoặc gỡ bỏ tài liệu, phải dùng quy tắc phiên bản/soft-delete và audit rõ ràng, không tự mở quyền xóa vật lý.

### 22.8. P1 — Audit trail chưa được chứng minh đầy đủ

Bảng `audit_events` hiện có cấu trúc cơ bản `entity_type/entity_id/action/detail/created_at`; không có cột actor chuyên biệt trong cấu trúc được kiểm tra. Không có trigger tự động ghi audit cho thay đổi hồ sơ, tài liệu hoặc đánh giá trong schema `public`; trigger duy nhất là `on_auth_user_profile_created` trên `auth.users`.

Do đó, audit trail nghiệp vụ phụ thuộc vào việc ứng dụng/backend chủ động ghi sự kiện. Chưa có bằng chứng migration bảo đảm mọi thao tác quan trọng đều được ghi với actor, vai trò tại thời điểm, đối tượng, thời gian, lý do và phiên bản/dữ liệu trước-sau. Cần đối chiếu mã V2 và thiết kế audit event trước khi nghiệm thu.

### 22.9. Kết luận P1 và thứ tự xử lý

**Đã hoàn thành:** khôi phục/đối chiếu toàn vẹn 47 SQL; đối chiếu hiện diện 64 bảng, tên cột, 6 view, 8 function, 1 trigger, RLS và tên index; xác định được các điểm mâu thuẫn quyền và function bằng catalog hiện tại.

**Chưa hoàn thành:** so sánh từng biểu thức constraint/FK/index definition và toàn bộ policy expression/ACL; xác minh luồng Auth/API V2; quyết định mô hình hồ sơ gốc; thiết kế audit trail; kiểm thử theo JWT và nghiệm thu runtime.

**Thứ tự tiếp theo:**
1. Hoàn thiện schema diff sâu: kiểu dữ liệu, nullability, default, PK/FK/UNIQUE/CHECK, index definition, function definition, policy và GRANT/REVOKE.
2. Chốt nguồn dữ liệu hồ sơ chuẩn và cầu nối `attp_dossiers` ↔ `cases/case_versions/assessment_runs`; không tạo thêm bảng trước khi chốt mô hình.
3. Rà soát và hoàn thiện hai SQL review hiện có `attp-01-table-grants.review.sql` và `attp-02-helper-and-default-privileges.review.sql`; không thực thi khi chưa có phê duyệt và kế hoạch test/rollback.
4. Phân loại function theo V1/ngoài V1; giữ RPC sai schema bị khóa; không mở quyền ghi cho các function SECURITY INVOKER khi chưa có policy và role design.
5. Chốt chính sách thu hồi vai trò, phân công hồ sơ và quyền upload của lãnh đạo/người được giao.
6. Đối chiếu audit trail với mã V2; bổ sung bằng chứng actor/action/reason/version trước khi nghiệm thu.
7. Tách dữ liệu Goldfruit/ATTP test fixture khỏi gói migration triển khai Production.

**Trạng thái:** P1 đã vượt qua điểm nghẽn nguồn SQL và kiểm tra hiện diện cấu trúc ban đầu; P1 chưa đóng. Không có thay đổi runtime hoặc database trong đợt rà soát này.


### 22.10. Đối chiếu mã V2 với mô hình dữ liệu — 04/12/2026

Đã đọc mã nguồn nhánh `feature/docuguard-v2-hardening` tại HEAD `c762693f30e7fccb3486a3741829aad0814c5373`, tập trung `server/auth.ts`, `server.ts`, `src/utils/auth.ts`, `src/components/AttpDossierReview.tsx` và `src/components/DocumentAuditor.tsx`.

**Luồng xác thực hiện có**
- `requireAppRole` xác minh Bearer token với Supabase Auth; sau đó truy vấn `app_users` và `user_roles` bằng chính JWT của người dùng.
- Hai bảng này có policy đọc hồ sơ/vai trò của chính người dùng, không gọi `has_app_role`. Do đó middleware này không phụ thuộc quyền EXECUTE đang thiếu của helper.
- Các route xử lý tài liệu, thẩm định, chat, AI status và session đều gắn `requireAppRole`; route danh sách tài khoản chỉ cho `QUAN_TRI`.
- `/api/parse-document` đọc tệp trong Storage bằng chính Authorization Bearer của người dùng, không dùng service_role.
- Trong mã V2 đã kiểm tra, `SUPABASE_SERVICE_ROLE_KEY` chỉ được dùng trong route quản trị đọc danh sách tài khoản Auth và ghép hồ sơ/vai trò; route này có kiểm soát `QUAN_TRI`. Chưa thấy service_role được dùng cho CRUD hồ sơ ATTP.

**Luồng hồ sơ ATTP hiện có**
- `AttpDossierReview.tsx` gọi trực tiếp Supabase REST bằng JWT người dùng để đọc/ghi `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links`; tải tệp trực tiếp lên bucket riêng tư bằng JWT người dùng.
- Phân hệ hồ sơ hiện chấp nhận PDF, DOCX, TXT, Markdown và CSV. Danh sách loại tệp này phù hợp với allowlist hiện tại của bucket. Ảnh có xử lý OCR cục bộ trong `DocumentAuditor`, nhưng không thuộc luồng tải tài liệu bền vững của `AttpDossierReview`.
- Các policy của cụm `attp_*` dựa trên `auth.uid()`, `app_users`, `user_roles` và quyền nhìn thấy hồ sơ cha; không gọi `has_app_role`. Vì vậy lỗi helper 59 policy không tự động làm hỏng luồng CRUD hồ sơ `attp_*` hiện tại. Vẫn phải kiểm thử runtime riêng quyền của chủ hồ sơ, lãnh đạo, tài khoản bị khóa và tài khoản bị thu hồi vai trò.

**Khoảng trống tích hợp V1**
- Các route backend hiện có gồm parse-document, audit-document, batch-audit-documents, ai-status, chat, session và admin/users. Chưa thấy route CRUD/điều phối cho `cases`, `case_versions`, `assessment_runs`, `assessment_questions`, `findings`, `evidence_items` hoặc `finding_support_links`.
- `DocumentAuditor.tsx` gọi API parse/audit và quản lý kết quả trong trạng thái giao diện; trong phần mã đã kiểm tra không thấy lưu kết quả thẩm định vào cụm `cases/assessment_*` hoặc liên kết kết quả với hồ sơ ATTP đã chọn.
- Chưa thấy cầu nối từ `attp_dossier_documents.extracted_text` sang dữ kiện/bằng chứng/tiêu chí/phát hiện của mô hình đánh giá. Không có luồng đầu-cuối đã được chứng minh từ hồ sơ tiếp nhận → tài liệu → OCR → tiêu chí → bằng chứng → phát hiện → báo cáo.
- Vì vậy, lỗi `has_app_role` là blocker đối với việc sử dụng trực tiếp cụm `cases/assessment_*` qua JWT authenticated; nhưng vấn đề lớn hơn ở V1 hiện tại là **hai phân hệ tiếp nhận hồ sơ và thẩm định tài liệu chưa được nối thành một quy trình nghiệp vụ có lưu vết**. Không giải quyết bằng cách chỉ cấp lại EXECUTE cho helper.

**Kết luận điều phối:** giữ nguyên hai cụm dữ liệu hiện tại trong giai đoạn review. Trước khi tạo migration hoặc sửa RLS, phải thiết kế một nguồn hồ sơ chuẩn và bản đồ liên kết hồ sơ–tài liệu–phiên bản–dữ kiện–tiêu chí–bằng chứng–đánh giá–báo cáo. Sau đó mới quyết định tiếp tục dùng `attp_dossiers` làm hồ sơ gốc, dùng `cases` làm phiên đánh giá liên kết, hay phương án khác. Mọi quyết định phải kèm migration plan, kiểm thử theo JWT/role và rollback; không thực hiện thay đổi schema trong bước này.


### 22.11. Cập nhật mapping dữ liệu V1 sau đối chiếu mã V2 — 04/12/2026

Báo cáo mapping hiện có `docs/product/ATTP-V1-BB2.6-readonly-data-mapping-report.md` đã được bổ sung mục 7.1–7.8, kế thừa tài liệu cũ và cập nhật theo catalog DEV cùng mã V2. Không tạo báo cáo mapping thứ hai.

Snapshot DEV:
- `attp_dossiers`: 1; `attp_dossier_documents`: 7; `attp_dossier_checklist_items`: 7; `attp_dossier_document_links`: 0.
- `cases`: 2; `case_versions`: 2; `assessment_runs`: 2; `assessment_questions`: 8; `findings`: 10; `evidence_items`: 2.
- `rules/rule_versions`: 2/2; `storage_factor_assessments`: 9; `audit_events`: 10.

Kết luận:
1. 7 tài liệu hồ sơ hiện chưa có bản ghi liên kết checklist trong bảng `attp_dossier_document_links`.
2. Đặc tả BB2.6 có 89 tiêu chí nhưng chưa có bằng chứng 89 tiêu chí đã được nạp/cấu hình chạy thật; không coi tài liệu Markdown là cấu hình thực thi.
3. V2 đã có Auth và CRUD hồ sơ ATTP qua JWT trên cụm `attp_*`; phân hệ DocumentAuditor vẫn tách biệt, chưa lưu kết quả vào cụm `cases/assessment_*`.
4. Dự thảo mapping đề xuất: một hồ sơ tiếp nhận ↔ một case đánh giá trong V1; một case có nhiều case_version; mỗi phiên bản có nhiều lượt đánh giá. Đây là **giả định để phản biện**, chưa được chủ nghiệp vụ phê duyệt.
5. Cần giữ riêng checklist tiếp nhận, tiêu chí thẩm định đã duyệt và assessment question của từng lượt đánh giá.

**Bước kế tiếp:** hoàn thiện bản mapping logic-vật lý trên tài liệu hiện có, đối chiếu quy trình nội bộ và các trường hợp nhiều sản phẩm/địa điểm/công đoạn; xin xác nhận cardinality trước khi viết migration. Không thay đổi schema hoặc dữ liệu trong bước này.


---

## 22.12. Cập nhật rà soát Auth/API, GRANT, RPC, RLS và index — 04/12/2026

Đã đọc lại tài liệu Auth cũ, mã V2 và catalog Supabase DEV. Đã cập nhật hai tài liệu hiện có:
- `docs/security/ATTP-application-auth-integration-review.md`: thay kết luận Auth cũ bằng trạng thái V2; bổ sung ma trận phần đã có/chưa có và kết quả catalog.
- `docs/security/ATTP-rpc-rls-compatibility-matrix.md`: cập nhật 58 SELECT + 1 INSERT = 59 policy gọi helper; cập nhật ACL function, GRANT bảng, index/FK và giới hạn bằng chứng.

### Kết quả xác minh mới
- Supabase DEV `nresxqsvdhzqoetsvhhr` đang `ACTIVE_HEALTHY`, PostgreSQL 17.11.
- V2 đã có Supabase Auth middleware `requireAppRole`; CRUD hồ sơ `attp_*` và upload Storage bằng JWT người dùng.
- Chưa có luồng API bền vững nối hồ sơ tiếp nhận với `cases/assessment_*`; kết quả DocumentAuditor chưa thấy được persist vào mô hình đánh giá.
- 64 SELECT policies; 5 INSERT; 3 UPDATE; 1 DELETE. 59 policy gọi `has_app_role` (58 SELECT + 1 INSERT).
- `has_app_role` hiện không cấp EXECUTE cho authenticated; 3 RPC transition có EXECUTE authenticated nhưng thiếu policy ghi tương ứng; 2 RPC refresh còn EXECUTE cho anon/authenticated trong khi bảng đích không có policy ghi phù hợp.
- GRANT trên public schema đang rộng: anon có 7 nhóm quyền trên 57 đối tượng; authenticated có các quyền DML/TRUNCATE trên phần lớn đối tượng; phải phân tích least privilege theo object. Chưa thay đổi quyền.
- 163 index public đều valid/ready; 50 non-unique và 37 unique có idx_scan=0 tại snapshot. Advisor báo 50 unused indexes, 24 unindexed FKs. Không xóa index tự động.
- Advisor cảnh báo leaked-password protection đang tắt. Chưa đổi cấu hình Auth.

### Trạng thái
- Hoàn thành cập nhật tài liệu Auth stale và ma trận RPC/RLS hiện có.
- Chưa hoàn tất đối chiếu từng biểu thức policy, từng bảng/sequence/function privilege, index theo workload và toàn bộ API × role × hồ sơ.
- Chưa kiểm thử JWT thật, Storage end-to-end hoặc audit trail.
- Không sửa code, database, grants, RLS, Storage, Auth settings hoặc Vercel.

### Nhiệm vụ tiếp theo — không tạo tài liệu trùng
1. Rà soát toàn bộ `role_table_grants`, column grants, sequence privileges, routine privileges và default ACL; lập danh sách dư quyền theo object, không chỉ tổng số.
2. Đối chiếu toàn bộ 73 policy: bảng, command, role, `USING`, `WITH CHECK`, quan hệ cha/con, creator/assignment và API gọi tương ứng.
3. Lọc 24 cảnh báo FK của Advisor theo schema public; xác minh index hiện có bao phủ đúng thứ tự cột FK, đánh giá các index chưa dùng theo workload và constraint.
4. Hoàn thiện ma trận API × role × account state × dossier scope × action; đánh dấu rõ hiện trạng code và policy.
5. Kiểm tra audit trail và Storage theo từng thao tác, xác định lỗ hổng bằng chứng.
6. Chỉ sau khi các đối chiếu trên hoàn tất mới lập phương án code/database có test, migration riêng, rollback và HUMAN-GATE. Không thực thi thay đổi runtime trong giai đoạn rà soát.



---

## 22.13. Hoàn thiện rà soát policy hồ sơ, Storage, default ACL và SQL drafts — 04/12/2026

Đã kiểm tra trực tiếp catalog RLS/Storage, mã frontend và các SQL review draft hiện có. Đã cập nhật tài liệu hiện hữu:
- `ATTP-rls-role-design.md`: bổ sung lỗ hổng thu hồi role theo nhánh creator, quyền bảng con và bất đối xứng upload/read Storage.
- `ATTP-database-hardening-review.md`: bổ sung object grants, default ACL, sequence, 24 FK thiếu index và rà soát SQL draft.
- `ATTP-application-auth-integration-review.md`: bổ sung ma trận route × role, vòng đời session và giới hạn kiểm thử.
- `attp-01-table-grants.review.sql`, `attp-02-helper-and-default-privileges.review.sql`: hoàn thiện ranh giới draft; bổ sung xử lý sequence theo hướng review-only, chưa thực thi.

### Phát hiện RLS/Storage
- `attp_dossiers_select/update`: người tạo được phép truy cập nếu `is_active=true`, kể cả khi đã bị thu hồi hết role. Đây là khoảng trống thu hồi quyền theo role.
- Lãnh đạo/quản trị đọc hồ sơ người khác; policy Storage upload chỉ cho hồ sơ có `created_by=auth.uid()`. Quyền đọc và upload chưa đồng nhất.
- Bảng con dùng quyền nhìn thấy hồ sơ cha và `created_by`, chưa có assignment scope.
- UI xóa vật lý liên kết document-checklist; chưa chứng minh audit event tương ứng. Tài liệu có thao tác soft-remove.
- Bucket private 25 MiB, đúng allowlist PDF/DOCX/TXT/Markdown/CSV. Storage chỉ có policy SELECT/INSERT trong catalog được kiểm tra.

### Phát hiện default ACL/sequence
- Default ACL cho role `postgres` tại schema public đang cấp quyền bảng, sequence và EXECUTE function cho anon/authenticated đối với đối tượng mới.
- Sequence public duy nhất kiểm tra được là `audit_events_id_seq`; anon/authenticated/service_role có USAGE. Draft 02 đã bổ sung đề xuất thu hồi anon, giữ authenticated đến khi kiểm thử đường ghi audit.
- Không sửa default ACL của `supabase_admin` vì đây là role nền tảng; mọi thay đổi phải giới hạn role sở hữu ứng dụng và được kiểm thử riêng.

### Audit trail
- `audit_events` có policy SELECT gọi helper, không có policy INSERT/UPDATE/DELETE authenticated trong catalog hiện tại.
- Chưa thấy trigger audit tự động trên bảng nghiệp vụ public; trigger đã biết là trigger tạo profile trên auth.users.
- Mã V2 đã đọc chưa thể hiện luồng ghi audit event cho CRUD hồ sơ, thao tác tài liệu, liên kết, OCR hoặc kết quả thẩm định.
- Vì vậy chưa có bằng chứng audit trail nghiệp vụ đủ actor/action/reason/object/version/before-after. Đây là blocker nghiệm thu, không giải quyết bằng cách cấp quyền INSERT rộng cho authenticated.

### Trạng thái
- Đã hoàn thiện cập nhật tài liệu và hai SQL review draft hiện có.
- Chưa chạy JWT end-to-end; chưa test Storage thực tế; chưa test session expiry/revocation; chưa nghiệm thu audit.
- Chưa áp dụng bất kỳ SQL, GRANT/REVOKE, RLS, Storage, Auth setting hoặc cấu hình nào.

### Việc tiếp theo
1. Hoàn thiện kiểm kê audit trail theo từng thao tác và đối chiếu toàn bộ code path có persist; xác định event schema tối thiểu và luồng ghi an toàn.
2. Kiểm tra toàn bộ 73 policy còn lại theo bảng, USING/WITH CHECK, parent-child, helper dependency và role scope; ghi rõ policy nào chưa có assignment.
3. Phân loại 24 FK chưa có index theo workload, kích thước bảng, xóa/cập nhật parent và query plan; không thêm index tự động.
4. Đối chiếu chi tiết các quyền từng đối tượng và default ACL với luồng V2; xây dựng test cho draft 01/02 trên môi trường cô lập.
5. Xây dựng bộ test Auth/session (refresh token, logout revoke, recovery link), API, Storage, RLS và audit.
6. Chỉ khi có đủ kết quả mới trình phương án can thiệp code/database. Không thực thi thay đổi runtime trong giai đoạn này.


---

## 22.14. Kiểm tra và thiết kế audit trail — 04/12/2026

Đã kiểm tra thư mục `docs/security`, `docs/product`, các mã nguồn V2 liên quan và catalog Supabase DEV. Không tìm thấy tài liệu thiết kế audit trail hệ thống độc lập; `ATTP-V1-cross-template-audit-report.md` là báo cáo audit mẫu biểu, không phải audit log phần mềm.

Không tạo tài liệu trùng. Đã bổ sung thiết kế audit trail review-only vào `docs/security/ATTP-database-hardening-review.md` và cập nhật trạng thái trong `ATTP-application-auth-integration-review.md`.

### Bằng chứng hiện trạng
- `audit_events` chỉ có `id/entity_type/entity_id/action/detail/created_at`; thiếu actor, role snapshot, request ID, reason và version reference chuyên biệt.
- Chỉ có policy SELECT cho LANH_DAO/QUAN_TRI qua helper; không có policy INSERT/UPDATE/DELETE authenticated.
- Không có trigger trên schema public theo truy vấn catalog.
- DEV có 10 audit rows, từ 07/10/2026; không chứng minh mức bao phủ thao tác.
- Mã V2 đã kiểm tra chưa thấy đường ghi audit event cho CRUD hồ sơ/tài liệu, liên kết, OCR, thẩm định, báo cáo hoặc quản trị.

### Thiết kế đã bổ sung
- Danh mục sự kiện theo tài khoản/quyền, hồ sơ, phân công, tài liệu/OCR, checklist/liên kết, thẩm định, kết quả, báo cáo và truy cập nhạy cảm.
- Mô hình actor, role snapshot, request/correlation ID, source, outcome, reason, object/version.
- Kết hợp database trigger cho DML và backend event cho hành động không phải DML.
- Không cho client UPDATE/DELETE audit; không cấp INSERT rộng; actor phải lấy từ JWT/backend đã xác minh.
- Quy tắc redact dữ liệu nhạy cảm và 14 ca kiểm thử audit.

### Trạng thái
- Thiết kế audit trail đã có trong tài liệu hiện hữu, nhưng chưa triển khai và chưa nghiệm thu.
- Đây là blocker trước khi đưa hồ sơ thật vào quy trình có yêu cầu truy xuất trách nhiệm.
- Không thay đổi schema, quyền, policy, code hoặc cấu hình.

### Nhiệm vụ tiếp theo
1. Hoàn thiện bảng đối chiếu từng policy RLS với bảng, API, role, assignment và test case.
2. Chốt các quyết định nghiệp vụ audit còn mở (sự kiện bắt buộc, quyền xem, retention, đọc/tải/xuất, actor system).
3. Rà soát 24 FK và 50 unused indexes theo workload/EXPLAIN, không tự thêm/xóa.
4. Hoàn thiện test plan cho SQL drafts 01/02 trên môi trường cô lập; không thực thi tại DEV/Production.
5. Sau khi hoàn tất ma trận và test plan, lập phương án sửa code/database riêng có rollback và xin HUMAN-GATE.


---

## 22.15. Hoàn tất phân loại 73 policy và đánh giá workload 24 FK — 04/12/2026

Đã đối chiếu đầy đủ 73 policy theo catalog, phân loại 59 policy phụ thuộc helper, 14 policy còn lại và phạm vi role/creator/parent. Đã cập nhật:
- `ATTP-database-hardening-review.md`
- `ATTP-rls-role-design.md`
- `ATTP-rpc-rls-compatibility-matrix.md`

### Kết quả RLS
- 57 SELECT policy trên các bảng nghiệp vụ dùng helper ba role chung.
- 1 SELECT policy audit chỉ cho lãnh đạo/quản trị.
- 1 INSERT policy finding_support_links dùng helper và ràng buộc nguồn bằng chứng/cùng case_version.
- 6 SELECT policy trực tiếp trên app_users, user_roles và 4 bảng attp_*.
- 8 policy ghi cho CRUD attp_*; gồm 4 INSERT, 3 UPDATE, 1 DELETE trên các bảng tương ứng (5 INSERT tổng bao gồm finding_support_links).
- 64/64 bảng bật RLS; không bảng nào FORCE RLS.
- 57 bảng helper read chưa có assignment scope.

### Kết quả FK/index theo workload
- 98 FK public: 74 được index bao phủ, 24 chưa.
- Stats reset ngày 02/10/2026; các bảng trong danh sách thiếu index hiện chỉ ước lượng 0–9 dòng, kích thước 16–80 kB.
- Quyết định: không thêm index ở DEV lúc này; theo dõi khi có dữ liệu/workload thực tế.
- 50 index non-unique và 37 index unique có idx_scan=0; không xóa index trong môi trường DEV ít tải.

### Trạng thái
- Phân loại tĩnh toàn bộ policy và đánh giá sơ bộ FK đã hoàn thành.
- Chưa chạy JWT/RLS tests, chưa đo EXPLAIN trên workload đại diện, chưa có test assignment.
- Chưa thay đổi runtime.

### Nhiệm vụ tiếp theo
1. Hoàn thiện ma trận object-level GRANT × route/API × policy × role; đặc biệt xác định rõ những view và bảng nào thực sự được V2 gọi.
2. Thiết kế test harness JWT và dữ liệu giả lập để test creator, leader/admin, role revoked, inactive, no role, cross-dossier, Storage upload/read.
3. Rà soát session refresh/logout/recovery và xác định có cần sửa code sau khi test.
4. Chuẩn bị test plan cho audit trail và hai SQL review drafts trong môi trường cô lập.
5. Sau khi test plan được kiểm chứng mới lập phương án can thiệp runtime.


---

## 22.16. Kiểm tra test harness V2 và chuẩn bị test JWT tích hợp — 04/12/2026

Đã kiểm tra toàn bộ thư mục `tests/`, workflow CI và mã Auth:
- Có 4 file test: auth middleware, audit fallback, browser OCR limits, chat fallback.
- `tests/auth.test.ts` có 6 nhóm unit test middleware với mock fetch.
- CI chạy lint/TypeScript, unit test và build.
- Chưa có test Supabase JWT thật, PostgREST/RLS, Storage, audit trigger, role revocation, session refresh/logout/recovery end-to-end.

Đã cập nhật:
- `ATTP-rpc-rls-compatibility-matrix.md`: bổ sung bộ test tích hợp JWT/Storage/API/Audit, setup môi trường cô lập và cổng nghiệm thu.
- `ATTP-application-auth-integration-review.md`: phân biệt unit tests hiện có với integration test chưa có.

### Trạng thái
- Test harness hiện có: đủ kiểm tra một phần middleware ở cấp unit; chưa đủ kiểm toán bảo mật.
- Bộ test tích hợp đã được đặc tả; chưa có test project/tài khoản fixture và chưa chạy.
- Không thêm test runtime vào mã nguồn vì cần test project và credentials cô lập; không dùng DEV hiện tại để thử quyền ghi hoặc thay đổi RLS.

### Nhiệm vụ tiếp theo
1. Đối chiếu object-level GRANT với toàn bộ API/REST paths và bảng thực sự được dùng; tách object runtime V1 khỏi schema nghiệp vụ cũ/ngoài V1.
2. Chuẩn bị fixture schema/data cho test project riêng; không lấy dữ liệu thật.
3. Chốt quyết định phân công hồ sơ và quyền lãnh đạo/quản trị trước khi viết RLS test expected results.
4. Hoàn thiện ma trận Auth/session và test refresh/logout/recovery.
5. Sau khi các điều kiện trên rõ ràng, trình phương án code/database; chưa thực thi thay đổi runtime.


---

## 22.17. Hoàn tất đối chiếu object-level GRANT với toàn bộ V2 source tree — 04/12/2026

Đã duyệt cây thư mục `src/`, `server/`, `api/` và rà soát các file mã nguồn TypeScript/TSX liên quan.

### Kết quả đối chiếu
- Bảng trực tiếp dùng bởi V2 UI: `attp_dossiers`, `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links`.
- Auth middleware đọc `app_users`, `user_roles` bằng JWT.
- Admin route đọc `auth.users`, `app_users`, `user_roles` bằng service_role sau QUAN_TRI.
- Storage dùng bucket private với JWT.
- Không thấy V2 path ghi/đọc trực tiếp `cases/assessment_*`, `findings`, `evidence_items`, `finding_support_links`, `audit_events` hoặc các RPC cũ.
- Không thấy code path ghi audit_events.

### Điều chỉnh đã thực hiện
- Thu hẹp `attp-01-table-grants.review.sql` từ “SELECT toàn bộ public + tất cả policy-backed writes” xuống đúng 6 bảng SELECT, 4 bảng INSERT, 1 bảng UPDATE và 1 bảng DELETE theo code V2 hiện tại.
- Cập nhật hardening review và Auth integration review để ghi rõ nguồn mã, đối tượng, phương thức truy cập và giới hạn.
- Không xóa policy legacy trong DB; policy không có GRANT không tạo đường truy cập cho authenticated. Chưa áp dụng SQL.

### Trạng thái
- Source-to-object mapping tĩnh đã hoàn thành cho toàn bộ cây mã nguồn hiện có trên nhánh V2.
- Chưa có kiểm thử PostgREST bằng JWT thật, Storage test, hoặc xác minh external client.
- Cần test trên Supabase test project trước khi áp dụng draft.

### Nhiệm vụ tiếp theo
1. Chốt với nghiệp vụ mô hình phân công hồ sơ và phạm vi lãnh đạo/quản trị; đây là điều kiện để viết expected results cho RLS.
2. Chuẩn bị test project cô lập và fixture accounts/dossiers/documents; không dùng dữ liệu thật.
3. Kiểm tra xem Vercel deployment có cùng commit/nhánh với source được đối chiếu; không lấy Preview READY thay cho test RLS.
4. Chạy thử draft 01/02 trong test project, đo và kiểm tra các thao tác V2, rollback sau test.
5. Chỉ sau khi test pass mới trình phương án thay đổi DEV.


---

## 22.18. Kiểm tra CI và Vercel sau cập nhật tài liệu — 04/12/2026

### GitHub Actions
- Commit review branch: `bc506f272326efd7ee0cf750b0999f79343b93f5`.
- Workflow `Quality checks`, run #423: `completed / success`.
- Combined status Vercel: `success`.
- Đây là CI của commit tài liệu review, không phải test JWT/RLS hoặc nghiệm thu nghiệp vụ.

### Vercel
- Project: `phan-mem-tham-dinh-van-ban`, ID `prj_Hr9W88C9hproqcHfYwLS8plQQtRT`.
- Project metadata hiện `live=false`.
- Preview deployment mới nhất của nhánh `safety-review/attp-audit-hardening`: READY, commit `bc506f272326efd7ee0cf750b0999f79343b93f5`.
- V2 branch `feature/docuguard-v2-hardening`: deployment READY trên commit `c762693f30e7fccb3486a3741829aad0814c5373`.
- Các deployment Production gần nhất thuộc nhánh `main`, commit `695d3386b83cd7029ded4cadac193b56679ddb5f`; không có deployment Production mới cho V2 trong snapshot kiểm tra.
- Các cập nhật review branch tự động tạo Preview qua Git integration; không có thao tác promote/deploy Production được thực hiện.

### Kết luận
- CI và Preview cho tài liệu review đã READY.
- Điều này chỉ chứng minh build/deploy Preview thành công; không chứng minh quyền Auth/RLS/Storage, test nghiệp vụ hay audit trail đã đạt.
- Không thay đổi domain, environment variables, project settings hoặc Production.


---

## 22.19. Điều chỉnh mô hình phân quyền theo đúng phạm vi V1 — 04/12/2026

Đối chiếu lại tài liệu sản phẩm cho thấy quản lý phân công nhiều cấp/phòng ban đã được xác định **ngoài phạm vi V1.0**. Vì vậy, các đề xuất trước đây về `attp_dossier_assignments`, `case_assignments`, đơn vị nhiều tầng và workflow lãnh đạo duyệt nhiều cấp được chuyển thành FUTURE, không triển khai trong V1.

Đã cập nhật:
- `ATTP-rls-role-design.md`: thay mô hình assignment bằng quyền sở hữu dossier theo `created_by`, yêu cầu active + role CONG_CHUC; cập nhật RLS test cases và quy trình triển khai.
- `ATTP-database-hardening-review.md`: phân biệt helper mismatch trên bảng legacy với CRUD V2 hiện tại; bổ sung rủi ro leader/admin access rộng.
- `ATTP-application-auth-integration-review.md`: chốt target role V1 và route scope.

### Mô hình quyền mục tiêu đề xuất
- CONG_CHUC active: tạo/đọc/xử lý hồ sơ của chính mình.
- LANH_DAO: không mặc nhiên xem/sửa hồ sơ V1; chỉ mở nếu có quyết định review riêng.
- QUAN_TRI: quản trị kỹ thuật/tài khoản; không mặc nhiên xem hồ sơ.
- Không có bảng phân công nhiều cấp trong V1.
- Các bảng cases/assessment/finding/audit chưa có route/UI V2; giữ ngoài quyền authenticated cho tới khi workflow được phê duyệt.

### Phát hiện cần xử lý
- RLS hiện cho creator active giữ quyền dù mất role CONG_CHUC.
- RLS hiện cho LANH_DAO/QUAN_TRI đọc/cập nhật toàn bộ dossier.
- API parse/audit/batch/chat hiện cho phép cả ba role.
- Storage cần bảo đảm object không tồn tại ngoài vòng đời dossier.
- Audit trail chưa được triển khai.

### Trạng thái
- Đã chỉnh tài liệu mục tiêu và test plan; chưa sửa policy/API.
- Không tạo bảng assignment, không thay đổi schema.
- Quyết định cuối cùng về quyền lãnh đạo xem hồ sơ vẫn cần chủ nghiệp vụ xác nhận; mặc định an toàn là từ chối cho đến khi có yêu cầu rõ ràng.

### Nhiệm vụ tiếp theo
1. Hoàn thiện ma trận V1 role × API × dossier owner × Storage.
2. Chuẩn bị test fixture cho công chức A/B, lãnh đạo, quản trị, inactive và revoked-role.
3. Đối chiếu quyền Vercel preview/test với target role; không thay đổi cấu hình.
4. Chốt expected results trước khi lập phương án policy/API.


---

## 22.20. Hoàn thiện ma trận V1 role × API × dossier × Storage — 04/12/2026

Đã bổ sung vào `ATTP-application-auth-integration-review.md`:
- Ma trận từng route và role mục tiêu.
- Ma trận từng bảng/Storage theo chủ hồ sơ.
- Quy tắc inactive/revoked role/multi-role.
- 7 tài khoản fixture U1–U7 và hai hồ sơ giả lập A/B.
- Expected results cho truy cập chéo hồ sơ, giả mạo actor, Storage và admin route.

Đã cập nhật `ATTP-rpc-rls-compatibility-matrix.md` để tham chiếu fixture và expected results.

### Kết luận hiện tại
- Mô hình V1 đã được đặc tả theo owner-based, không cần assignment table.
- Mã hiện tại vẫn rộng hơn mục tiêu: route xử lý hồ sơ cho phép cả ba role; RLS dossier cho LANH_DAO/QUAN_TRI xem/sửa mọi hồ sơ; creator active bị thu hồi role vẫn còn quyền.
- Đây là sai lệch cần kiểm thử và lập phương án sửa; chưa sửa code/policy.
- Chưa có test project và JWT thật; fixture chỉ là đặc tả.

### Nhiệm vụ tiếp theo
1. Rà soát chính xác session refresh/logout/recovery trong mã và xác định test cases.
2. Kiểm tra latest CI/Preview của review branch sau các cập nhật tài liệu.
3. Hoàn thiện bản đối chiếu tổng thể hiện trạng vs target V1, liệt kê các thay đổi code/database cần thiết nhưng chưa triển khai.
4. Trình HUMAN-GATE cho các quyết định quyền lãnh đạo/quản trị nếu cần khác với mặc định least-privilege.


---

## 22.21. Hoàn tất rà soát session refresh/logout/recovery — 04/12/2026

Đã đọc trực tiếp `src/utils/auth.ts`, `src/App.tsx`, `src/components/LoginScreen.tsx`.

### Phát hiện
- Session có refresh_token nhưng không có luồng `grant_type=refresh_token`.
- `authenticatedFetch` không refresh khi 401.
- `signOut()` chỉ xóa sessionStorage; không gọi Auth logout/revoke.
- Form đổi mật khẩu yêu cầu mật khẩu hiện tại nhưng function không xác minh mật khẩu hiện tại với Supabase Auth.
- Recovery có PKCE, token_hash và implicit token; cần kiểm thử end-to-end các nhánh.

### Đã cập nhật
- `ATTP-application-auth-integration-review.md`: ghi hiện trạng, rủi ro và phương án.
- `ATTP-rpc-rls-compatibility-matrix.md`: bổ sung test session lifecycle.

### Trạng thái
- Rà soát tĩnh hoàn thành.
- Chưa sửa code, chưa tạo JWT thật, chưa test refresh/logout/recovery.
- Chưa thay đổi Auth settings.

### Nhiệm vụ tiếp theo
1. Kiểm tra CI/Preview của review branch ở commit mới nhất.
2. Hoàn thiện bản đối chiếu tổng thể hiện trạng vs target V1, bao gồm quyền, API, Storage, audit, session.
3. Lập phương án code/database theo thứ tự phụ thuộc, không thực thi.
4. Trình các quyết định quyền lãnh đạo/quản trị còn mở để chốt trước khi thay đổi runtime.


---

## 22.22. Hiệu chỉnh draft helper theo phạm vi V1 — 04/12/2026

Đã đọc lại toàn bộ `attp-02-helper-and-default-privileges.review.sql`. Draft cũ có GRANT EXECUTE `has_app_role` cho authenticated để sửa 59 policy legacy. Điều này không cần thiết cho V1 vì V2 chưa sử dụng `cases/assessment_*`, `finding_support_links` hoặc `audit_events`.

Đã sửa draft:
- Không cấp EXECUTE helper cho authenticated; giữ helper đóng với client trong V1.
- Giữ đề xuất hardening `search_path=''`.
- Giữ thu hồi anon sequence và siết default ACL.
- Chỉ xem xét mở helper khi có workflow assessment được phê duyệt và JWT test riêng.

### Kết luận
- Tránh mở quyền cho 59 policy legacy khi chưa có route/UI V1.
- Không thay đổi database.
- Draft vẫn review-only; không chạy trên DEV/Production.


---

## 22.23. Tổng hợp đối chiếu toàn diện và phương án khắc phục V1 — 04/12/2026

Đã tổng hợp kết quả rà soát từ:
- Mã nguồn V2: Auth, API, frontend, Storage, test suite.
- Supabase DEV: GRANT, default ACL, RLS/policies, functions/ACL, sequences, triggers, audit_events, FK/index.
- Tài liệu nghiệp vụ: scope-fit-gap, job description, task matrix/SOP, legal/authority lock.
- GitHub Actions, Vercel Preview và Production deployment history.

Đã cập nhật:
- `ATTP-application-auth-integration-review.md`
- `ATTP-rpc-rls-compatibility-matrix.md`
- `ATTP-rls-role-design.md`
- `ATTP-database-hardening-review.md`
- `ATTP-V1-scope-fit-gap-review.md`
- `ATTP-V1-project-wide-next-step-register.md`
- Hai SQL review drafts 01/02.

### Kết luận tổng thể
- Auth, dossier CRUD và private Storage đã có trong V2.
- RLS/API/Storage đang rộng hơn mục tiêu V1.
- Audit trail nghiệp vụ chưa được triển khai.
- Session refresh/logout chưa hoàn thiện.
- GRANT/default ACL rộng; draft 01 đã thu hẹp theo code paths; draft 02 không còn cấp helper cho authenticated trong V1.
- 59 policy helper thuộc nhóm assessment/legacy chưa được V2 sử dụng trực tiếp; không mở quyền chỉ để kích hoạt.
- 24 FK thiếu index nhưng bảng DEV rất nhỏ; không thêm index ngay.
- 50 unused non-unique và 37 unique idx_scan=0; không xóa.
- Test unit có nhưng chưa có JWT/RLS/Storage integration.
- V1 không có assignment nhiều cấp; owner-based là mô hình mục tiêu.

### Phương án khắc phục đã được soạn
Đã ghi thứ tự A–D trong `ATTP-database-hardening-review.md`: xác nhận scope/test environment → Auth/RLS/Storage → audit/least privilege → nghiệm thu/triển khai.

### Ranh giới thực hiện
Đợt này chỉ cập nhật tài liệu review trên nhánh `safety-review/attp-audit-hardening`. Không sửa code, database, GRANT/REVOKE, RLS, Storage, Auth settings, secrets, Vercel settings hoặc Production. Không merge review branch.

### Cổng cần người dùng quyết định
Hai quyết định nghiệp vụ trực tiếp ảnh hưởng expected results của ma trận role:
1. Có cho LANH_DAO quyền xem hồ sơ V1 hay giữ mặc định không có quyền?
2. QUAN_TRI có cần quyền xem nội dung hồ sơ hay chỉ quản trị kỹ thuật/tài khoản?

Khuyến nghị least-privilege: cả hai mặc định không xem hồ sơ; chỉ mở ngoại lệ khi có nhiệm vụ được giao và audit tương ứng. Các quyết định kỹ thuật còn lại về danh mục audit event, retention, đọc/tải/xuất và session policy đã được liệt kê trong tài liệu thiết kế; sẽ được hoàn thiện thành đặc tả trước khi lập migration/code change.

### Bước tiếp theo
- Hoàn tất CI/Preview hiện đang chạy trên commit review mới nhất.
- Sau đó trình bản tổng kết và chờ HUMAN-GATE cho hai quyết định trên trước khi lập thay đổi runtime.


---

## 22.24. Xác nhận CI/Preview cuối đợt rà soát — 04/12/2026

Snapshot commit review ngay trước lần ghi nhận này:
- Commit: `06780269d16bf5221fbd54dc06c36d45eaee0159`.
- GitHub Actions Quality checks run #469: `completed / success`; TypeScript check, unit tests và production build đều success.
- Vercel Preview deployment: READY; target=null (Preview), commit đúng `06780269d16bf5221fbd54dc06c36d45eaee0159`.
- V2 branch Preview `feature/docuguard-v2-hardening` vẫn là deployment READY tại commit `c762693f30e7fccb3486a3741829aad0814c5373`.
- Project metadata `live=false`; các deployment Production gần nhất vẫn thuộc `main` với commit `695d3386b83cd7029ded4cadac193b56679ddb5f`. Không có V2 Production release trong snapshot.
- Không có thao tác promote, merge main, thay đổi environment variables hoặc Production.

**Ý nghĩa:** CI và Preview cho nhánh review đạt về build/test tự động. Chưa có JWT/RLS/Storage integration test; không coi trạng thái READY là nghiệm thu bảo mật/nghiệp vụ.


---

## 22.25. Bổ sung kiểm kê EXECUTE cho RPC legacy — 04/12/2026

Truy vấn catalog routine ACL theo đúng identity arguments xác nhận năm RPC không có V2 route/UI:
- `propose_storage_factor_result(uuid,text,text,uuid[],uuid)`
- `approve_storage_factor_transition(uuid)`
- `apply_approved_storage_factor_transition(uuid)`
- `refresh_lot_balance_assessment(uuid)`
- `refresh_traceability_chain_gate(uuid)`

Hiện ba RPC transition có EXECUTE authenticated; hai RPC refresh có EXECUTE anon/authenticated. Đã bổ sung đề xuất REVOKE EXECUTE client cho năm RPC này vào draft 02 và cập nhật ma trận RPC. Không thực thi; trước khi áp dụng phải xác minh external clients/cron/Edge Functions ngoài repository.


---

## 22.26. Xác minh phạm vi chức năng quản trị tài khoản — 04/12/2026

Rà soát `server.ts` và `AdminUsers.tsx` xác nhận chỉ có `GET /api/admin/users` cho QUAN_TRI, đọc Auth users/profile/roles bằng service_role. Không có API tạo/khóa tài khoản hoặc cấp/thu hồi role; bảng `user_roles` không có policy ghi client.

Đã ghi rõ trong Auth integration review: V2 hiện chỉ đọc danh sách tài khoản, chưa phải phân hệ quản trị vòng đời tài khoản đầy đủ. Nếu cần mở rộng, phải có API và audit riêng; không cấp INSERT/UPDATE trực tiếp cho authenticated.


---

## 22.27. CI/Preview xác nhận sau cập nhật cuối — 04/12/2026

- Commit được kiểm tra: `f26bb0883cfa413b56726f0cb798cd17d7d4643b`.
- GitHub Actions Quality checks run #483: `completed / success`.
- Các bước TypeScript check, unit tests và production build đều success.
- Vercel Preview deployment `dpl_DaYuH7MGhZNpDATHk1kJh3TQ7M1c`: `READY`, `target=null`, commit khớp `f26bb088`.
- Đây là build của nhánh review; không phải Production deployment và không phải kiểm thử JWT/RLS/Storage.
- Không có thay đổi trên main/Production.
