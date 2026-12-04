# Thiết kế phân quyền RLS theo vai trò và phạm vi hồ sơ ATTP

- Trạng thái: **Tài liệu thiết kế để phản biện; chưa phải migration**
- Phạm vi: Supabase/PostgreSQL, schema `public`, ba vai trò `CONG_CHUC`, `LANH_DAO`, `QUAN_TRI`
- Nhánh: `safety-review/attp-audit-hardening`
- Dữ liệu kiểm tra: catalog, cột, khóa ngoại và `pg_policies` đọc trực tiếp từ project tại thời điểm lập tài liệu
- Nguyên tắc: không thay đổi dữ liệu, schema, RLS, Storage, Production hoặc quyền người dùng trong bước này

## 1. Kết luận thiết kế

**Chưa đủ điều kiện để viết chính sách RLS phân quyền theo hồ sơ một cách an toàn.** Cơ sở dữ liệu hiện có bảng vai trò và người dùng hoạt động, nhưng chưa phát hiện bảng phân công hồ sơ/case cho công chức hoặc phạm vi đơn vị/phòng ban.

Nếu chỉ dựa vào vai trò:
- Công chức chỉ nhìn thấy hồ sơ do chính mình tạo theo policy hiện tại; chưa có cơ chế để nhìn hồ sơ được lãnh đạo giao.
- Lãnh đạo và quản trị đang có khả năng xem/sửa hồ sơ ATTP do người khác tạo theo policy trên `attp_dossiers`; phạm vi chưa được giới hạn theo đơn vị hoặc quyết định phân công.
- Các bảng nghiệp vụ đánh giá như `assessment_runs`, `case_versions`, `traceability_links`, `storage_factor_assessments`, `lot_balance_assessments`, `chain_gate_assessments` đang dùng policy SELECT dựa chủ yếu vào việc có một trong ba vai trò, không kiểm tra hồ sơ/case được giao.
- Vì vậy, **không được triển khai policy mới theo kiểu “có vai trò là xem được tất cả”**. Cần hoàn thiện mô hình phân công và xác định ranh giới giữa hai mô hình dữ liệu `attp_dossiers` và `cases/case_versions` trước.

## 2. Hiện trạng đã xác minh từ catalog

### 2.1. Danh mục vai trò và người dùng

- `user_roles` có hai cột `user_id`, `role_code`.
- CHECK constraint của `user_roles.role_code` giới hạn đúng ba giá trị: `CONG_CHUC`, `LANH_DAO`, `QUAN_TRI`.
- `app_users` có `user_id`, `display_name`, `is_active`, `created_at`.
- `app_users` và `user_roles` có policy SELECT cho người dùng đọc chính hồ sơ/role của mình.
- Không thấy thuộc tính đơn vị, phòng ban, bộ phận, chức vụ hoặc phạm vi quản lý trong hai bảng này.

### 2.2. Mô hình hồ sơ ATTP

`attp_dossiers` có các trường chính:
- `id`, `code`, `facility_name`, `address`, `facility_type`, `procedure`, `status`
- `created_by`, `created_at`, `updated_at`

Chưa thấy trường `assigned_to`, `assigned_by`, `assigned_at`, `department_id`, `unit_id` hoặc bảng phân công riêng.

Các bảng con:
- `attp_dossier_documents`: có `dossier_id`, `created_by`, thông tin file/OCR.
- `attp_dossier_checklist_items`: có `dossier_id`, `created_by`.
- `attp_dossier_document_links`: có `dossier_id`, `checklist_item_id`, `document_id`, `created_by`.

Các policy SELECT của bảng con kiểm tra sự tồn tại của hồ sơ cha. Vì policy trên hồ sơ cha tiếp tục giới hạn theo người tạo hoặc vai trò lãnh đạo/quản trị, quyền trên bảng con hiện phụ thuộc vào phạm vi đọc của hồ sơ cha. Tuy nhiên, INSERT/UPDATE/DELETE của các bảng con cần được rà soát lại sau khi chốt mô hình phân công; không coi điều kiện “có hồ sơ cha” là bằng chứng đã kiểm tra đầy đủ vai trò, trạng thái và người được giao.

Policy hiện tại trên `attp_dossiers`:
- SELECT: người dùng đang hoạt động và (là người tạo **hoặc** có vai trò `LANH_DAO`/`QUAN_TRI`).
- INSERT: người dùng hoạt động, có một trong ba vai trò, `created_by = auth.uid()`.
- UPDATE: người dùng hoạt động và (là người tạo **hoặc** có vai trò `LANH_DAO`/`QUAN_TRI`); `WITH CHECK` hiện cũng cho phép cùng điều kiện.
- Không thấy policy DELETE trên bảng hồ sơ trong tập policy đã kiểm tra.

### 2.3. Mô hình case/đánh giá

- `cases`: `id`, `case_code`, `procedure_type`, `status`, `created_at`; không có trường người tạo/người được giao/đơn vị.
- `case_versions`: `id`, `case_id`, `version_no`, `submitted_at`, `version_type`, `note`, `created_at`; không có trường phân công.
- `assessment_runs` liên kết `case_versions` qua `case_version_id`.
- Các bảng kết quả/đánh giá liên kết tới `assessment_runs` hoặc `case_versions`.

Policy SELECT hiện tại trên một số bảng đánh giá (ví dụ `assessment_runs`, `case_versions`, `traceability_links`, `storage_factor_assessments`, `lot_balance_assessments`, `chain_gate_assessments`) dựa vào `has_app_role(ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI'])` hoặc điều kiện tương đương. Đây là kiểm tra tư cách nhân sự, không phải kiểm tra hồ sơ được giao.

Catalog các bảng không cho thấy bảng tên hoặc cột rõ ràng về phân công như `assign`, `staff`, `department`, `team`. Kết luận này giới hạn ở schema/catalog được truy vấn; cần đối chiếu thêm luồng nghiệp vụ và mã nguồn trước khi khẳng định không có phân công ở tầng ứng dụng.

### 2.4. Hai mô hình hồ sơ chưa được nối rõ

`attp_dossiers` và `cases/case_versions` là hai chuỗi dữ liệu riêng, không thấy khóa ngoại nối trực tiếp trong các quan hệ được kiểm tra. Không được tự giả định một `attp_dossier` tương ứng duy nhất với một `case`, hoặc lấy `created_by` của bảng này để suy ra quyền trên bảng kia.

Đây là điểm phải giải quyết trong thiết kế dữ liệu trước khi áp dụng RLS thống nhất.

## 3. Mô hình quyền nghiệp vụ đề xuất

Bảng dưới đây là **đề xuất kiểm soát**, không phải mô tả quyền pháp lý mặc định của mọi cơ quan. Cơ quan phải phê duyệt quy chế phân công, ủy quyền và trách nhiệm trước khi chuyển thành chính sách thực thi.

| Vai trò | Xem hồ sơ | Tạo/cập nhật nội dung thẩm định | Đề xuất thay đổi kết quả | Phê duyệt | Quản trị tài khoản |
|---|---|---|---|---|---|
| `CONG_CHUC` | Hồ sơ được giao hoặc được phân quyền tham gia | Trong phạm vi hồ sơ được giao và trạng thái cho phép | Được đề xuất, ghi rõ căn cứ và lý do | Không tự phê duyệt đề xuất của mình | Không |
| `LANH_DAO` | Hồ sơ thuộc phạm vi quản lý được giao/đơn vị phụ trách | Xem xét, yêu cầu bổ sung; sửa nội dung chuyên môn chỉ khi quy trình và phân quyền cho phép | Có thể trả lại hoặc yêu cầu làm rõ | Có thể phê duyệt theo thẩm quyền được cấu hình | Không mặc nhiên |
| `QUAN_TRI` | Chỉ truy cập dữ liệu cần thiết để quản trị kỹ thuật; quyền đọc nghiệp vụ phải được cấp riêng nếu có nhiệm vụ | Không mặc nhiên | Không mặc nhiên | Không mặc nhiên | Quản lý tài khoản/vai trò theo quy trình được phê duyệt |

**Phân biệt vai trò với phạm vi:** vai trò xác định loại hành động có thể được thực hiện; phân công xác định trên hồ sơ nào; trạng thái hồ sơ xác định thời điểm hành động được phép.

Không mặc định `QUAN_TRI` có quyền quyết định chuyên môn. Tài khoản quản trị kỹ thuật không nên đồng thời trở thành tài khoản phê duyệt nghiệp vụ chỉ vì có quyền cao trong ứng dụng.

## 4. Mô hình dữ liệu phân công cần bổ sung hoặc xác nhận

### 4.1. Với `attp_dossiers`

Đề xuất bảng phân công riêng, ví dụ `attp_dossier_assignments`, với tối thiểu:

| Trường | Mục đích | Kiểm soát |
|---|---|---|
| `id` | Khóa chính | UUID |
| `dossier_id` | Hồ sơ được phân công | FK tới `attp_dossiers.id` |
| `assignee_user_id` | Công chức/người được giao | FK tới `app_users.user_id` |
| `assigned_by_user_id` | Người giao việc | FK tới `app_users.user_id` |
| `assigned_at` | Thời điểm giao | Do hệ thống ghi |
| `assignment_status` | Hiệu lực phân công | Ví dụ ACTIVE/REVOKED/COMPLETED, phải chốt danh mục |
| `ended_at` | Thời điểm kết thúc | Không xóa lịch sử |
| `assignment_note` | Nội dung/phạm vi giao | Bắt buộc nếu có giới hạn đặc thù |

Một hồ sơ có thể có nhiều bản ghi phân công theo thời gian; cần quy tắc xác định một người xử lý chính, người phối hợp và người thay thế. Không cho phép người dùng tự thêm mình vào phân công.

### 4.2. Với `cases/case_versions`

Cần thiết kế phân công riêng cho `cases` (ví dụ `case_assignments`) hoặc chứng minh bằng sơ đồ quan hệ rằng `cases` sẽ được hợp nhất/liên kết với `attp_dossiers`. Không dùng bảng phân công đa hình chứa `object_type + object_id` nếu không có cơ chế bảo đảm khóa ngoại và tính toàn vẹn tham chiếu.

Mọi bảng đánh giá cần suy ra phạm vi từ đối tượng gốc theo đường quan hệ đã xác nhận:
`assessment_run → case_version → case → assignment`.

Không tạo chính sách trên từng bảng con dựa trên một cột giả định chưa tồn tại.

### 4.3. Phạm vi đơn vị

Nếu lãnh đạo chỉ được xem hồ sơ trong phạm vi đơn vị, cần mô hình hóa:
- Danh mục đơn vị/phòng ban có mã định danh ổn định.
- Quan hệ người dùng – đơn vị và thời hạn hiệu lực.
- Quan hệ hồ sơ – đơn vị chịu trách nhiệm.
- Quan hệ lãnh đạo – đơn vị được giao quản lý.
- Lịch sử thay đổi đơn vị và thời điểm hiệu lực.

Không suy ra phạm vi đơn vị từ email, tên hiển thị, chuỗi địa chỉ hoặc metadata do người dùng tự sửa.

## 5. Ma trận chính sách RLS mục tiêu

| Nhóm bảng | SELECT | INSERT | UPDATE | DELETE |
|---|---|---|---|---|
| `attp_dossiers` | Công chức được giao; lãnh đạo trong phạm vi quản lý; quản trị chỉ khi có quyền nghiệp vụ riêng | Công chức/lãnh đạo được phép tiếp nhận hoặc tạo theo quy trình | Người được giao theo trạng thái; lãnh đạo xử lý bước kiểm soát | Mặc định không cho xóa vật lý; dùng trạng thái hủy/lưu trữ và lưu vết |
| `attp_dossier_documents` | Theo quyền đọc hồ sơ cha | Người được giao/được phép tiếp nhận tài liệu; gắn đúng hồ sơ | Hạn chế sửa metadata; không ghi đè file gốc | Không xóa vật lý; đánh dấu loại bỏ và lưu dấu vết |
| `attp_dossier_checklist_items` | Theo quyền đọc hồ sơ cha | Người được giao/được phép lập checklist | Người được giao; không sửa checklist đã khóa nếu không có lý do/phiên bản | Hạn chế; lưu lịch sử |
| `attp_dossier_document_links` | Theo quyền đọc hồ sơ cha | Người được giao; kiểm tra document và checklist cùng dossier | Chỉ qua quy trình sửa liên kết có audit | Hạn chế; ưu tiên vô hiệu hóa có lưu vết |
| `cases`, `case_versions` | Theo phân công case và phạm vi đơn vị | Theo quy trình tiếp nhận | Theo trạng thái, phân công và quyền nghiệp vụ | Không xóa vật lý hồ sơ/phiên bản |
| `assessment_runs` và bảng kết quả | Theo quyền trên case gốc | Chỉ dịch vụ/luồng tạo đánh giá được phép | Không cho sửa tùy tiện kết quả đã hoàn thành; tạo phiên bản mới | Không xóa vật lý |
| `storage_factor_review_transition_log` | Người được giao và lãnh đạo có quyền xem xét | Công chức có quyền đề xuất; bắt buộc ghi người đề xuất | Không sửa/xóa lịch sử; phê duyệt bằng sự kiện/transition có kiểm soát | Không |
| `finding_support_links` và review events | Theo quyền trên finding/case gốc | Người được giao lập liên kết; reviewer ghi nhận qua RPC đã sửa và kiểm thử | Chỉ cập nhật trạng thái theo luồng review | Không xóa sự kiện lịch sử |
| `user_roles`, `app_users` | Người dùng đọc thông tin của mình; người được giao quản trị xem theo nhiệm vụ | Chỉ quy trình quản trị được ủy quyền | Chỉ quy trình quản trị; ghi lịch sử cấp/thu hồi | Không xóa dấu vết phân quyền |

Đây là ma trận mục tiêu. Cần rà soát từng cột, từng policy hiện hữu và các quyền SQL GRANT trước khi viết SQL. RLS không thay thế quyền cấp bảng/cột của PostgreSQL.

## 6. Quy tắc chống xung đột lợi ích và chống sửa dấu vết

1. Người lập/đề xuất không tự phê duyệt chính đề xuất của mình, trừ trường hợp quy trình pháp lý được phê duyệt quy định rõ ngoại lệ và có kiểm soát tương đương.
2. Mỗi đề xuất phải lưu `actor_user_id`, vai trò tại thời điểm thao tác, dữ liệu trước/sau hoặc mã tham chiếu phiên bản, lý do, bằng chứng và thời điểm.
3. Phê duyệt phải lưu người phê duyệt và thời điểm; không chấp nhận giá trị `approved_by_user_id` do client tự gửi mà không xác thực ở DB.
4. Khi hồ sơ, bằng chứng hoặc kết quả nền thay đổi sau khi đề xuất được tạo, phải kiểm tra lại điều kiện trước khi phê duyệt/áp dụng; không áp dụng transition trên dữ liệu đã thay đổi.
5. Không xóa vật lý lịch sử phân công, quyết định, review event, phiên bản hồ sơ hoặc file gốc; dùng trạng thái và sự kiện bù trừ.
6. Thu hồi phân công phải có hiệu lực rõ ràng; người đã bị thu hồi không được tiếp tục truy cập chỉ vì từng là người tạo tài liệu con.
7. Vai trò và phân công phải lấy từ bảng được bảo vệ ở DB; không tin `user_metadata`, trường form, local storage hoặc giá trị role gửi từ trình duyệt.
8. Tài khoản ngừng hoạt động phải bị chặn ở mọi đường truy cập nghiệp vụ, kể cả RPC và Storage policy có liên quan.

## 7. Kiến trúc kiểm tra quyền đề xuất

Mỗi chính sách cần đồng thời xác minh:

- **Danh tính:** `auth.uid()` tồn tại.
- **Tình trạng:** có bản ghi `app_users` và `is_active = true`.
- **Vai trò:** vai trò được cấp trong `user_roles`, không nhận từ client.
- **Phạm vi:** có phân công còn hiệu lực hoặc quan hệ quản lý đơn vị hợp lệ với hồ sơ gốc.
- **Hành động:** vai trò được phép thực hiện đúng loại thao tác.
- **Trạng thái:** hồ sơ/transition đang ở trạng thái cho phép.
- **Tính toàn vẹn:** các FK liên quan cùng trỏ về một hồ sơ/case; không thể ghép tài liệu của hồ sơ A với checklist của hồ sơ B.

Nên đóng gói các phép kiểm tra dùng chung bằng helper function có quyền EXECUTE tối thiểu, schema/search_path an toàn, không tạo vòng lặp RLS. Helper có đặc quyền cao phải được rà soát riêng, giới hạn đầu vào và không trở thành cổng bỏ qua phân quyền.

## 8. Bộ kiểm thử bắt buộc trước khi triển khai

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| RLS-01 | Công chức A đọc hồ sơ được giao cho A | Cho phép |
| RLS-02 | Công chức A đọc hồ sơ chỉ giao cho B | Từ chối/không trả dòng |
| RLS-03 | Công chức A tự sửa `assignee_user_id` để tự nhận hồ sơ | Từ chối |
| RLS-04 | Công chức A cập nhật hồ sơ đã bị thu hồi phân công | Từ chối |
| RLS-05 | Lãnh đạo đơn vị X đọc hồ sơ đơn vị Y không thuộc phạm vi | Từ chối |
| RLS-06 | Lãnh đạo đọc hồ sơ trong phạm vi được giao | Cho phép |
| RLS-07 | Quản trị kỹ thuật truy cập màn hình quản trị tài khoản | Cho phép theo nhiệm vụ |
| RLS-08 | Quản trị kỹ thuật tự phê duyệt kết quả chuyên môn khi không có quyền nghiệp vụ | Từ chối |
| RLS-09 | Người đề xuất tự phê duyệt transition của mình | Từ chối |
| RLS-10 | Người được giao tạo document link trỏ tới document thuộc hồ sơ khác | Từ chối |
| RLS-11 | Người dùng không hoạt động gọi RPC hoặc truy cập Storage | Từ chối |
| RLS-12 | Người dùng anon gọi RPC refresh/transition | Từ chối |
| RLS-13 | Đổi vai trò trong DB nhưng JWT cũ còn tồn tại | Quyền phải theo dữ liệu DB có hiệu lực, không tin claim cũ |
| RLS-14 | Cùng người dùng có nhiều vai trò | Áp dụng tập quyền đã được phê duyệt, không chọn vai trò theo thứ tự ngẫu nhiên |
| RLS-15 | Hồ sơ chuyển người xử lý | Người cũ mất quyền; người mới có quyền; lịch sử phân công còn nguyên |
| RLS-16 | Hồ sơ có thay đổi dữ liệu sau khi được duyệt | Không áp dụng transition cũ nếu điều kiện nền không còn đúng |

Cần chạy test dưới đúng vai trò PostgreSQL `authenticated` với JWT/claims tương ứng, không dùng `service_role` để kết luận RLS hoạt động. Kiểm thử cả SELECT, INSERT, UPDATE với `USING` và `WITH CHECK`, DELETE, RPC và Storage.

## 9. Trình tự triển khai an toàn

1. Xác nhận nghiệp vụ phân công: ai giao, ai nhận, ai phối hợp, ai thay thế, ai quản lý phạm vi.
2. Chốt quan hệ giữa `attp_dossiers` và `cases/case_versions`; xác định đâu là hồ sơ gốc.
3. Thiết kế bảng phân công, lịch sử phân công, đơn vị và quan hệ lãnh đạo – đơn vị.
4. Viết ma trận quyền được chủ nghiệp vụ phê duyệt.
5. Viết SQL trên môi trường test/branch riêng; không chạy trực tiếp trên Production.
6. Kiểm thử âm/dương theo ma trận ở mục 8; kiểm tra cả RPC, Storage, API và giao diện.
7. Chạy Supabase Security Advisor, kiểm tra index cho các cột dùng trong policy, đánh giá hiệu năng.
8. Chỉ sau nghiệm thu mới tạo migration chính thức, review, phê duyệt và triển khai theo quy trình kiểm soát thay đổi.

## 10. Những quyết định nghiệp vụ còn thiếu

Chưa thể hoàn thiện SQL RLS cuối cùng nếu chưa chốt các điểm sau:
- Một hồ sơ có thể đồng thời có bao nhiêu công chức xử lý? Có một người chủ trì và nhiều người phối hợp hay chỉ một người?
- Lãnh đạo xem toàn Chi cục hay chỉ hồ sơ theo lĩnh vực/phòng/đơn vị được giao?
- Quản trị viên có được xem nội dung hồ sơ không, hay chỉ quản trị tài khoản/cấu hình?
- Ai được tạo hồ sơ: công chức, lãnh đạo, bộ phận tiếp nhận hay tài khoản doanh nghiệp?
- Có cho phép công chức sửa hồ sơ sau khi lãnh đạo đã duyệt không? Nếu có, có phải tạo phiên bản mới và duyệt lại không?
- `attp_dossiers` và `cases` là hai mô hình song song tạm thời hay sẽ hợp nhất? Nếu song song, mỗi mô hình có chủ thể phân công riêng nào?

## 11. Nguồn kỹ thuật

- Supabase – Row Level Security: https://supabase.com/docs/guides/database/postgres/row-level-security
- Supabase – The Supabase way to build (authorization and RLS): https://supabase.com/docs/guides/getting-started/the-supabase-way-to-build

Tài liệu Supabase nhấn mạnh rằng `TO authenticated` chỉ xác định vai trò PostgreSQL đã đăng nhập, không tự giới hạn người dùng vào đúng dòng dữ liệu; điều kiện quyền phải kết hợp phạm vi sở hữu/phân công. UPDATE cần policy SELECT tương ứng và cả `USING` lẫn `WITH CHECK` phải được thiết kế để ngăn thay đổi chủ thể/phạm vi trái phép.

---

**Kết luận:** việc cần làm trước không phải viết ngay 5 policy cho 5 RPC. Việc cần làm là bổ sung/chốt mô hình phân công và ranh giới dữ liệu gốc; nếu không, RLS chỉ phân biệt được “ai có vai trò gì” mà chưa trả lời được “người đó được xử lý hồ sơ nào”.

---

## 12. Đối chiếu lại RLS/Storage theo catalog DEV — 04/12/2026

Đã truy vấn trực tiếp `pg_policies` trên Supabase DEV. Các nhận định dưới đây là trạng thái hiện tại, không phải policy mục tiêu.

### 12.1. Quyền hồ sơ của người tạo và việc thu hồi role

Policy `attp_dossiers_select` và `attp_dossiers_update` yêu cầu `app_users.is_active=true`, sau đó cho phép nếu:
- `created_by = auth.uid()`; **hoặc**
- người dùng có role `LANH_DAO` hoặc `QUAN_TRI`.

Nhánh người tạo không yêu cầu người dùng còn bất kỳ role nào trong `user_roles`. Vì vậy, khi một người vẫn `is_active=true` nhưng bị thu hồi toàn bộ role, người đó có thể vẫn đọc/cập nhật hồ sơ do mình tạo. Đây là **khoảng trống thu hồi quyền theo role**, không phải bằng chứng tài khoản inactive vẫn truy cập được.

Policy INSERT có kiểm tra tài khoản active và một trong ba role hợp lệ. Cần thiết kế semantics thống nhất giữa trạng thái tài khoản, role và quyền lưu trữ hồ sơ khi người dùng chuyển công tác/nghỉ việc/bị thu hồi vai trò.

### 12.2. Bảng con

- SELECT trên `attp_dossier_documents`, `attp_dossier_checklist_items`, `attp_dossier_document_links` dựa vào việc nhìn thấy hồ sơ cha.
- INSERT/UPDATE trên documents và checklist yêu cầu `created_by=auth.uid()` và tồn tại hồ sơ cha; không có kiểm tra assignment cụ thể.
- DELETE trên `attp_dossier_document_links` cho phép người tạo liên kết xóa liên kết khi nhìn thấy hồ sơ cha.
- UI hiện có thao tác DELETE vật lý đối với liên kết document-checklist; thao tác này chưa được chứng minh có audit event riêng.
- Tài liệu hồ sơ có thao tác PATCH `is_removed=true` (soft remove) thay vì xóa vật lý bản ghi tài liệu.

Không kết luận các policy này có thể bị khai thác nếu chưa chạy JWT test; nhưng chúng chưa đáp ứng mô hình phân công hồ sơ và audit bất biến mà thiết kế mục tiêu yêu cầu.

### 12.3. Storage

Bucket `attp-dossiers-private` hiện private, giới hạn 26,214,400 bytes (25 MiB), allowlist:
- `application/pdf`
- `application/vnd.openxmlformats-officedocument.wordprocessingml.document`
- `text/plain`
- `text/markdown`
- `text/csv`

Policy `attp_staff_read_documents` cho authenticated đọc object khi:
- `bucket_id='attp-dossiers-private'`; và
- `owner_id=auth.uid()` **hoặc** folder đầu tiên trong object name trùng ID của hồ sơ mà người dùng nhìn thấy.

Policy `attp_staff_upload_documents` chỉ cho upload nếu folder đầu tiên trùng hồ sơ có `created_by=auth.uid()`.

Hệ quả:
- Lãnh đạo/quản trị có thể đọc hồ sơ người khác theo policy cha và vì vậy có thể đọc object trong thư mục hồ sơ đó.
- Lãnh đạo/quản trị không phải người tạo hồ sơ không thể upload vào thư mục đó theo policy upload hiện tại.
- Object do chính user sở hữu có thể thỏa nhánh owner_id của policy đọc; cần kiểm tra vòng đời và trường hợp object mồ côi/đã chuyển quyền.
- Không có policy UPDATE/DELETE trên `storage.objects` trong hai policy được trả về.

Đây là bất đối xứng quyền có thể là chủ ý hoặc lỗi nghiệp vụ; phải chốt trước khi sửa. Không tự mở quyền upload cho lãnh đạo hoặc người được giao.

### 12.4. Phân công và thu hồi

Catalog và mã V2 đã đọc chưa cho thấy bảng assignment runtime hoặc route quản lý phân công. Role middleware xác minh tư cách, còn RLS creator/leader/admin quyết định một số quyền hồ sơ. Không được xem hai lớp này là cơ chế phân công.

**Kết luận:** thiết kế mục tiêu ở các mục 3–8 của tài liệu vẫn đúng hướng, nhưng cần bổ sung một yêu cầu chặn: quyền creator phải được xem xét cùng trạng thái role; mọi policy con/Storage phải suy ra quyền từ hồ sơ gốc và assignment còn hiệu lực; xóa liên kết phải có sự kiện audit hoặc cơ chế lưu lịch sử tương đương.


## 13. Bảng phân loại policy RLS theo phạm vi thực tế — 04/12/2026

Catalog `pg_policies` đã được đối chiếu toàn bộ 73 policy public:
- 64 SELECT, 5 INSERT, 3 UPDATE, 1 DELETE.
- 57 SELECT policy dùng helper cho cả ba role nghiệp vụ.
- 1 SELECT policy của `audit_events` chỉ dành LANH_DAO/QUAN_TRI qua helper.
- 1 INSERT policy của `finding_support_links` dùng helper và có điều kiện dữ liệu/bằng chứng/cùng case_version.
- 6 SELECT policy trực tiếp: `app_users`, `user_roles`, 4 bảng `attp_*`.

### 13.1. 58 bảng đọc theo helper role chung

Các bảng: `activity_contexts`, `assessment_dimensions`, `assessment_questions`, `assessment_rule_runs`, `assessment_runs`, `audit_events`, `batches`, `canonical_entities`, `case_versions`, `cases`, `chain_gate_assessments`, `claim_evidence_links`, `claims`, `commercial_transactions`, `dimension_factors`, `document_fact_comparisons`, `dossier_gate_results`, `entity_names`, `entity_relations`, `entity_resolution_candidates`, `event_resource_usages`, `events`, `evidence_items`, `finding_support_link_review_events`, `finding_support_links`, `findings`, `knowledge_sources`, `legal_documents`, `legal_requirements`, `locations`, `lot_balance_assessments`, `method_data_requirements`, `method_versions`, `methods`, `observations`, `pesticide_registrations`, `products`, `reference_applicability_assessments`, `reference_datasets`, `reference_factor_checks`, `reference_observations`, `resources`, `rule_inputs`, `rule_run_inputs`, `rule_versions`, `rules`, `storage_design_assessments`, `storage_factor_assessments`, `storage_factor_evidence_reviews`, `storage_factor_review_decisions`, `storage_factor_review_transition_log`, `subjects`, `supply_relationships`, `supported_facts`, `temporal_checks`, `traceability_consistency_checks`, `traceability_links`, `transaction_consistency_results`.

57 bảng dùng điều kiện `has_app_role(['CONG_CHUC','LANH_DAO','QUAN_TRI'])`; riêng `audit_events` dùng `has_app_role(['LANH_DAO','QUAN_TRI'])`. Không bảng nào trong 58 policy này thể hiện điều kiện assignment theo hồ sơ/case. Đây là read scope rộng theo role, không phải theo phân công.

### 13.2. Nhóm policy trực tiếp

| Bảng | Quyền hiện tại | Điều kiện thực tế |
|---|---|---|
| `app_users` | SELECT | Chỉ đọc dòng có `user_id=auth.uid()` |
| `user_roles` | SELECT | Chỉ đọc role của chính mình |
| `attp_dossiers` | SELECT/INSERT/UPDATE | Người active; creator hoặc LANH_DAO/QUAN_TRI; INSERT cần role hợp lệ |
| `attp_dossier_documents` | SELECT/INSERT/UPDATE | SELECT theo parent dossier; ghi theo creator và parent tồn tại |
| `attp_dossier_checklist_items` | SELECT/INSERT/UPDATE | SELECT theo parent dossier; ghi theo creator và parent tồn tại |
| `attp_dossier_document_links` | SELECT/INSERT/DELETE | SELECT theo parent; INSERT/DELETE theo creator và parent tồn tại |

`finding_support_links` có SELECT và INSERT qua helper. INSERT bắt buộc trạng thái NEEDS_REVIEW, chưa reviewed, scope/limitation không rỗng, ít nhất một nguồn evidence/claim/supported_fact và các nguồn phải cùng case_version với finding.

### 13.3. Hệ quả đối với mô hình phân quyền

- Lỗi EXECUTE helper chặn 59 policy, nhưng không trực tiếp chặn nhóm CRUD `attp_*` đang dùng điều kiện trực tiếp.
- Khi khắc phục helper, không được coi là hoàn thiện phân quyền: 57 policy đọc vẫn chưa giới hạn theo assignment/case scope.
- Creator branch trên `attp_dossiers` cần ràng buộc với role hiện hành; nếu không, user active bị thu hồi role vẫn giữ quyền đọc/cập nhật hồ sơ do mình tạo.
- Không FORCE RLS trên 64 bảng; kiểm thử phải dùng đúng role authenticated/JWT và không dùng owner/service_role.
