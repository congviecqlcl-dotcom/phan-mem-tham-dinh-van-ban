# Rà soát mã nguồn ứng dụng trước khi triển khai phân quyền ATTP

- Trạng thái: **Rà soát tĩnh mã nguồn; chưa sửa code, chưa chạy build/test**
- Repository: `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`
- Nhánh rà soát: `safety-review/attp-audit-hardening`
- Commit nguồn được đọc: `c1eaeb2727b7f105bb8db70745a6682497d26709`
- Đối chiếu thêm: `main` tại `695d3386b83cd7029ded4cadac193b56679ddb5f`
- Phạm vi: cây thư mục, `package.json`, `.env.example`, `src/main.tsx`, `src/App.tsx`, `src/components/Navbar.tsx`, `src/components/DocumentAuditor.tsx`, `src/components/ChatAssistant.tsx`, `server.ts`, `src/types.ts`
- Không truy cập hoặc thay đổi Production, Supabase schema/data, RLS, Storage, Vercel secrets.

## 1. Kết luận quan trọng

**Mã nguồn ứng dụng trong repository hiện chưa tích hợp Supabase Auth hoặc Supabase Database.** Vì vậy, chưa thể triển khai phân quyền RLS có hiệu lực đối với người sử dụng ứng dụng chỉ bằng cách tạo policy trong Supabase.

RLS chỉ bảo vệ các truy vấn đi vào PostgreSQL/Supabase theo role và JWT tương ứng. Các API Express hiện tại xử lý trực tiếp yêu cầu HTTP và gọi Gemini; trong mã đã đọc không thấy xác thực người gọi, kiểm tra vai trò, phân công hồ sơ hoặc truy vấn Supabase. Do đó, tạo thêm bảng phân công/RLS mà không kết nối ứng dụng với Auth và DB sẽ không tự bảo vệ các route Express này.

## 2. Phát hiện từ mã nguồn

### 2.1. Frontend

- `src/main.tsx` chỉ khởi tạo React và render `App`.
- `src/App.tsx` chỉ quản lý tab bằng React `useState`; không có bước khôi phục session hoặc kiểm tra quyền.
- `src/components/Navbar.tsx` hiển thị các tab Thẩm định, Trợ lý, Thư viện, Tạo mẫu; không thấy giao diện đăng nhập, đăng xuất hoặc tài khoản.
- `src/components/DocumentAuditor.tsx` quản lý tệp và kết quả bằng state phía trình duyệt; gọi các API Express để trích xuất/thẩm định. Không thấy gọi Supabase.
- `src/components/ChatAssistant.tsx` gọi `POST /api/chat` và có fallback cục bộ; không truyền access token hoặc thông tin session trong yêu cầu được đọc.
- `src/types.ts` mô tả tài liệu, kết quả thẩm định, hội thoại; không có kiểu dữ liệu người dùng, vai trò, đơn vị, hồ sơ được giao hoặc sự kiện phân công.

### 2.2. Backend Express

Trong `server.ts`, các route được khai báo trực tiếp:
- `POST /api/parse-document`
- `POST /api/audit-document`
- `POST /api/batch-audit-documents`
- `POST /api/chat`
- `GET /api/health`

Trong phần mã đã kiểm tra:
- Không thấy import hoặc khởi tạo Supabase client.
- Không thấy xác minh JWT/access token hoặc gọi Supabase Auth để xác thực người dùng.
- Không thấy middleware xác thực/phân quyền được gắn trước các route trên.
- Không thấy truy vấn `app_users`, `user_roles`, bảng phân công hoặc dữ liệu hồ sơ.
- Các route parse/audit/chat nhận dữ liệu từ `req.body`, xử lý và trả kết quả; chưa gắn kết quả với một người dùng, hồ sơ, phiên bản hoặc lịch sử nghiệp vụ có định danh.

Đây là kết luận từ mã nguồn đã đọc ở hai commit được nêu, không loại trừ lớp bảo vệ ngoài ứng dụng tại hạ tầng. Tuy nhiên, nếu có lớp bảo vệ ngoài, cần tài liệu cấu hình và kiểm thử độc lập để chứng minh.

### 2.3. Cấu hình và phụ thuộc

- `package.json` không khai báo `@supabase/supabase-js` hoặc SDK Supabase khác.
- `.env.example` chỉ có `GEMINI_API_KEY` và `APP_URL`; không có URL/anon key Supabase hoặc cấu hình xác thực server.
- Cây thư mục ở `main` và nhánh review không có `supabase/`, migration, module client Supabase hoặc module auth riêng.

### 2.4. Đối chiếu main

Cây thư mục `main` tại commit `695d3386b83cd7029ded4cadac193b56679ddb5f` cũng là ứng dụng React/Vite + Express với các tệp chính tương tự; không có thư mục Supabase/migrations hoặc module Auth trong cây đã trả về.

Vì vậy, phát hiện thiếu tích hợp Supabase không chỉ nằm ở tài liệu review vừa thêm; nó cũng xuất hiện trong cấu trúc mã nguồn của `main` tại commit đã kiểm tra.

## 3. Rủi ro và hệ quả

| Mã | Rủi ro | Hệ quả |
|---|---|---|
| APP-AUTH-01 | Frontend chưa có session/login | Không xác định được người thao tác trong ứng dụng |
| APP-AUTH-02 | Express API chưa xác minh JWT trong mã đã đọc | Route có thể bị gọi trực tiếp nếu không có lớp bảo vệ hạ tầng khác |
| APP-AUTH-03 | Không có kiểm tra vai trò tại backend | Không phân biệt công chức, lãnh đạo, quản trị |
| APP-AUTH-04 | Không có kiểm tra phân công hồ sơ | Không giới hạn API theo hồ sơ người dùng được giao |
| APP-DATA-01 | Không thấy Supabase client hoặc luồng persist nghiệp vụ | Dữ liệu xử lý chưa được gắn với hồ sơ/phiên bản/người dùng trong DB qua mã nguồn này |
| APP-AUDIT-01 | Không thấy ghi nhật ký thao tác nghiệp vụ ở các route được rà soát | Khó truy xuất ai đã gửi, xem, xử lý hoặc tạo kết quả |
| APP-SECRET-01 | API gọi Gemini ở backend | Cần tiếp tục kiểm tra giới hạn tần suất, chống lạm dụng, chi phí và bảo vệ dữ liệu gửi ra ngoài |

**Mức độ ưu tiên:** xác thực và phân quyền API là điều kiện chặn trước khi đưa hệ thống xử lý hồ sơ nghiệp vụ thật hoặc mở công khai. Giới hạn kích thước đầu vào không thay thế xác thực và phân quyền.

## 4. Kiến trúc mục tiêu cần thiết kế

Không triển khai ngay trong bước rà soát này. Kiến trúc mục tiêu nên có:

1. **Frontend Auth:** đăng nhập/đăng xuất, khôi phục session, xử lý hết hạn session; giao diện hiển thị chức năng theo quyền chỉ để hỗ trợ trải nghiệm, không phải ranh giới bảo mật.
2. **Xác thực Express:** mọi route nghiệp vụ phải xác minh access token hợp lệ; từ chối mặc định nếu thiếu token, token sai/hết hạn hoặc người dùng không hoạt động.
3. **Phân quyền server-side:** lấy vai trò và phân công từ DB được bảo vệ; không tin role, user_id, assignee hoặc department do trình duyệt gửi.
4. **Supabase RLS:** các truy vấn từ client dùng JWT người dùng; truy vấn server phải truyền đúng danh tính người dùng hoặc có cơ chế kiểm soát server-side tương đương. Không dùng service role như cách bỏ qua RLS cho route nghiệp vụ thông thường.
5. **Dữ liệu hồ sơ:** thống nhất hoặc ánh xạ có kiểm soát giữa `attp_dossiers` và `cases/case_versions`; có bảng phân công và lịch sử phân công được chủ nghiệp vụ phê duyệt.
6. **Audit trail:** ghi nhận actor, hành động, đối tượng, thời điểm, kết quả, lý do, correlation/request ID; không ghi access token hoặc nội dung nhạy cảm không cần thiết vào log.
7. **Storage:** kiểm tra riêng policy trên `storage.objects`, đường dẫn object gắn hồ sơ và quyền tải/xem; RLS bảng nghiệp vụ không tự bảo vệ file.
8. **Gemini/data protection:** xác định loại dữ liệu được gửi đến mô hình, tối thiểu hóa dữ liệu, kiểm soát quyền gọi API, giới hạn tốc độ/chi phí, xử lý timeout và lưu dấu vết nguồn kết quả.

## 5. Thứ tự công việc đề xuất

| Bước | Công việc | Sản phẩm nghiệm thu |
|---|---|---|
| 1 | Xác nhận đây là repository/ứng dụng sẽ kết nối Supabase thực tế | Sơ đồ kiến trúc được chủ dự án xác nhận |
| 2 | Thiết kế Auth và luồng session | Luồng đăng nhập/đăng xuất/khôi phục session, ma trận trạng thái |
| 3 | Thiết kế middleware xác thực Express | Đặc tả xác minh JWT và xử lý lỗi 401/403 |
| 4 | Thiết kế phân quyền API | Ma trận route × vai trò × phạm vi hồ sơ × trạng thái |
| 5 | Chốt mô hình dữ liệu phân công và liên kết hồ sơ | ERD và quy tắc toàn vẹn |
| 6 | Thiết kế RLS, GRANT, RPC và Storage | SQL review-only + test cases |
| 7 | Tích hợp trên nhánh thử nghiệm/môi trường test | Mã nguồn, migration review, báo cáo test |
| 8 | Kiểm thử bảo mật và nghiệm thu | Bằng chứng kiểm thử âm/dương, không có lỗi phân quyền nghiêm trọng |
| 9 | Trình phê duyệt triển khai | Kế hoạch release/rollback được duyệt |

## 6. Bộ kiểm thử API bắt buộc

- Không token: mọi route nghiệp vụ trả 401.
- Token sai/hết hạn: 401.
- Token hợp lệ nhưng tài khoản `is_active=false`: 403.
- Vai trò không phù hợp: 403.
- Công chức gọi API với dossier không được giao: 403 hoặc không trả dữ liệu theo thiết kế nhất quán.
- Công chức giả mạo `user_id`, `role_code`, `assignee_user_id` trong body: không làm thay đổi danh tính/phạm vi đã xác thực.
- Lãnh đạo ngoài phạm vi đơn vị: bị từ chối.
- Quản trị kỹ thuật gọi hành động phê duyệt chuyên môn khi không được cấp quyền nghiệp vụ: bị từ chối.
- Service role không xuất hiện trong bundle frontend, source map công khai, log hoặc response.
- Mọi lần truy cập hồ sơ và thao tác thay đổi có audit event phù hợp.
- Storage download/upload được kiểm thử với token của từng vai trò và hồ sơ ngoài phạm vi.

## 7. Phạm vi chưa xác minh

- Chưa kiểm tra cấu hình Vercel/Cloud Run/reverse proxy/WAF hoặc xác thực ngoài ứng dụng.
- Chưa kiểm tra toàn bộ mã nguồn của dự án khác hoặc repository khác có thể đang là ứng dụng Supabase thực tế.
- Chưa thực hiện request tấn công trực tiếp vào các API; không kết luận đã khai thác được.
- Chưa chạy build, lint, unit test hoặc integration test trong lần rà soát này.
- Chưa sửa bất kỳ tệp mã nguồn nào.

## 8. Kết luận và đề nghị quyết định

**Không nên tiếp tục viết SQL RLS phân công ở thời điểm này.** Trước hết cần xác nhận repository này có phải ứng dụng đang được kết nối với Supabase project `nresxqsvdhzqoetsvhhr` hay không. Nếu đúng, cần hoàn thiện Auth + middleware API + tích hợp DB trước, sau đó mới triển khai mô hình phân công và RLS.

Nếu đây chỉ là prototype/nhánh ứng dụng cũ, cần tìm đúng repository/nhánh chứa ứng dụng Auth hiện hành để rà soát; không áp thiết kế lên sai codebase.

Tất cả kết quả trong tài liệu này là rà soát tĩnh trên mã nguồn, không phải xác nhận hệ thống đang bị truy cập trái phép hoặc kết luận về lớp bảo vệ hạ tầng bên ngoài ứng dụng.
