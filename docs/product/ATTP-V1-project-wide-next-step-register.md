# SỔ ĐIỀU PHỐI BƯỚC TIẾP THEO TOÀN DỰ ÁN DOCUGUARD AI — V1.0

- Ngày rà soát: 02/12/2026
- Repository: `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`
- Nhánh rà soát: `safety-review/attp-audit-hardening`
- HEAD tại thời điểm rà soát: `be4dd6fb3097593d7d52cdef2eddc8e5c9cd19df`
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

