# Kế hoạch kiểm thử tích hợp xác thực DocuGuard AI (DEV/Preview)

> **Phạm vi:** kiểm chứng hành vi thực tế giữa giao diện, Supabase Auth, REST/RLS và API máy chủ trên môi trường DEV/Preview. Tài liệu này không phải bằng chứng rằng các phép thử đã chạy thành công.
>
> **Nguyên tắc:** không dùng tài khoản quản trị đang hoạt động làm tài khoản kiểm thử quyền thông thường; không dùng dữ liệu hồ sơ thật; không đưa mật khẩu, JWT, anon key hoặc service-role key vào mã nguồn, issue, log hay nội dung PR.

## 1. Phân biệt mức độ bằng chứng

| Mức | Cách kiểm thử | Kết luận được phép |
|---|---|---|
| L1 – kiểm thử đơn vị | Mock `fetch`, phản hồi Auth/REST giả lập | Logic nhánh xử lý hoạt động theo phản hồi giả lập |
| L2 – kiểm thử tích hợp DEV | Gọi Supabase DEV thật bằng tài khoản thử nghiệm chuyên biệt và JWT thực | Xác minh được các endpoint và chính sách đã thực sự được gọi trong kịch bản |
| L3 – kiểm thử trình duyệt Preview | Thao tác trên URL Preview, nhận email thật, mở liên kết và hoàn tất luồng | Xác minh được cấu hình URL, mẫu email, trình duyệt và luồng điều hướng trong phiên thử |
| L4 – kiểm thử hồi quy phân quyền | Hai hoặc nhiều danh tính thử nghiệm, nhiều hồ sơ giả lập, kiểm tra truy cập chéo | Xác minh được các ranh giới quyền trong phạm vi dữ liệu và chính sách đã thử |

Không được nâng mức kết luận từ L1 lên L2/L3/L4 nếu chưa có bằng chứng tương ứng.

## 2. Điều kiện trước khi chạy

- [ ] Chỉ chạy trên Supabase DEV và Vercel Preview; xác nhận đúng project ref trước khi thao tác.
- [ ] Tài khoản thử nghiệm được quản trị viên cấp riêng, có hộp thư nhận email; không tái sử dụng tài khoản vừa có vai trò `QUAN_TRI`.
- [ ] Tối thiểu cần một tài khoản công chức DEV riêng. Để kiểm tra từ chối và truy cập chéo, cần thêm danh tính thứ hai với vai trò/quyền khác được thiết lập hợp lệ.
- [ ] Tạo hồ sơ và tài liệu giả lập, gắn nhãn dữ liệu kiểm thử; không tải hồ sơ công dân/doanh nghiệp thật.
- [ ] Quản trị viên kiểm tra Supabase Auth → URL Configuration: Site URL và Redirect URLs phải cho phép chính xác origin Preview đang thử. Không dùng wildcard rộng chỉ để làm cho phép thử chạy.
- [ ] Quản trị viên kiểm tra Authentication → Email Templates: liên kết khôi phục phải giữ đúng redirect/callback của ứng dụng. Không tự sửa mẫu email trong lúc chạy kiểm thử.
- [ ] Ghi nhận commit SHA, URL Preview, thời điểm, project ref và phiên bản chính sách RLS trước khi thử.

**Không đạt điều kiện:** dừng kiểm thử; không tạo tài khoản bằng cách chèn trực tiếp vào `auth.users`, không thay đổi vai trò tài khoản hiện hữu và không dùng service-role key ở trình duyệt.

## 3. Ma trận kiểm thử

| ID | Kịch bản | Thao tác | Kết quả mong đợi / bằng chứng |
|---|---|---|---|
| AUTH-01 | Đăng nhập hợp lệ | Đăng nhập bằng tài khoản công chức DEV riêng, đã xác nhận email, đang hoạt động và có vai trò hợp lệ | Đăng nhập thành công; phiên được xác minh qua Auth; trạng thái tài khoản và vai trò được đọc theo JWT của chính người dùng |
| AUTH-02 | Sai mật khẩu | Dùng tài khoản thử nghiệm và mật khẩu sai một lần | Không tạo phiên; thông báo không tiết lộ tài khoản có tồn tại hay không; không lặp thử gây rate limit |
| AUTH-03 | Tài khoản chưa kích hoạt | Dùng danh tính thử nghiệm được quản trị viên chuẩn bị ở trạng thái inactive | Auth có thể xác thực danh tính nhưng ứng dụng từ chối vào hệ thống |
| AUTH-04 | Không có vai trò phù hợp | Dùng tài khoản thử nghiệm active nhưng không có vai trò được endpoint yêu cầu | Ứng dụng/API trả từ chối; không có quyền chỉ vì đã đăng nhập |
| AUTH-05 | Phiên hết hạn/không hợp lệ | Gửi yêu cầu API bằng JWT hết hạn hoặc không hợp lệ | API từ chối; không tiếp tục xử lý nghiệp vụ |
| AUTH-06 | Khôi phục mật khẩu | Gửi yêu cầu từ màn hình Quên mật khẩu bằng hộp thư thử nghiệm; mở email trên trình duyệt được phép; đặt mật khẩu mới | Email được gửi; redirect đúng Preview; token một lần được chấp nhận; mật khẩu mới đăng nhập được; token cũ/đã dùng lại bị từ chối |
| AUTH-07 | Redirect không được cho phép | Chỉ kiểm tra bằng một origin thử nghiệm không nằm trong allowlist, không gửi liên tục | Supabase từ chối redirect; không nới allowlist để vượt qua phép thử |
| AUTH-08 | Truy cập dữ liệu của chính mình | Với JWT của tài khoản A, đọc hồ sơ/tài liệu mà A được phép truy cập | Chỉ trả dữ liệu đúng phạm vi RLS |
| AUTH-09 | Truy cập chéo hồ sơ | Với JWT A, thử đọc/cập nhật hồ sơ và tài liệu thuộc B bằng ID đã biết trong bộ dữ liệu giả lập | Bị từ chối hoặc không trả dữ liệu ngoài phạm vi; ghi nhận mã HTTP và response đã loại bỏ token/dữ liệu nhạy cảm |
| AUTH-10 | Gán quyền từ phía trình duyệt | Thử gửi role giả trong body/header tùy chỉnh | Máy chủ không tin role do client cung cấp; chỉ dùng danh tính và role đọc từ Supabase |
| AUTH-11 | API khi Supabase lỗi | Trong môi trường kiểm thử cô lập, mô phỏng Auth/REST lỗi hoặc timeout | Fail closed; trả lỗi dịch vụ phù hợp; không cấp quyền tạm thời |
| AUTH-12 | Đăng xuất và kết thúc phiên | Đăng xuất, sau đó gọi lại API bằng phiên đã bị thu hồi/hết hạn theo thiết kế | Ứng dụng xóa trạng thái phiên cục bộ; API không chấp nhận token không còn hợp lệ |

## 4. Các điểm cần kiểm chứng riêng về RLS

Các policy hiện được mô tả trong hồ sơ rà soát dự án có phạm vi khác nhau giữa bảng hồ sơ, tài liệu và liên kết tài liệu. Không suy diễn rằng quyền đọc tài liệu tự động tương đương quyền đọc hồ sơ.

Thực hiện bằng JWT thật của hai danh tính riêng:

1. Tạo hồ sơ giả lập do A tạo.
2. Tạo hồ sơ giả lập do B tạo.
3. Tạo tài liệu và liên kết tài liệu thuộc từng hồ sơ.
4. Dùng JWT A kiểm tra SELECT/INSERT/UPDATE/DELETE theo đúng quyền được thiết kế.
5. Lặp lại bằng JWT B.
6. Thử truy cập chéo bằng ID đã biết; ghi lại từng bảng, thao tác, HTTP status và số bản ghi trả về.
7. Kiểm tra storage bucket riêng: tải lên, đọc, truy cập chéo và URL tải xuống; không mặc định rằng policy bảng dữ liệu bảo vệ luôn đối tượng trong Storage.

Đặc biệt rà soát policy hiện cho phép đọc tài liệu/liên kết thông qua điều kiện hồ sơ tồn tại. Cần chứng minh điều kiện đó thực sự giới hạn theo danh tính/role mong muốn; không kết luận an toàn chỉ từ việc RLS đang bật.

## 5. Cách lưu bằng chứng

Mỗi phép thử ghi một dòng trong biên bản:

- Mã kiểm thử, ngày giờ và người thực hiện.
- Commit SHA, URL Preview, Supabase project ref.
- Danh tính thử nghiệm dạng mã hóa nội bộ (không ghi mật khẩu/JWT).
- Thao tác, kết quả mong đợi, kết quả thực tế.
- HTTP status, mã lỗi, số bản ghi trả về; che email đầy đủ và mọi dữ liệu nhạy cảm.
- Ảnh chụp màn hình đã che thông tin nhạy cảm hoặc log đã làm sạch.
- Kết luận: ĐẠT / KHÔNG ĐẠT / CHƯA THỂ KIỂM THỬ; người xác nhận.

Không ghi access token, refresh token, recovery token, mật khẩu, API key hoặc nội dung email khôi phục vào biên bản.

## 6. Tiêu chí hoàn tất

Chỉ đánh dấu **đạt kiểm thử tích hợp xác thực** khi:
- AUTH-01, AUTH-03, AUTH-04, AUTH-05 và AUTH-06 có bằng chứng từ môi trường DEV/Preview thật;
- AUTH-08 và AUTH-09 được thử bằng tối thiểu hai danh tính riêng và dữ liệu giả lập;
- Storage được kiểm tra độc lập nếu ứng dụng có tải lên/tải xuống tài liệu;
- Không có trường hợp truy cập trái quyền hoặc fail-open;
- Các lỗi còn lại được ghi thành issue, có mức độ và người chịu trách nhiệm.

Nếu thiếu tài khoản thử nghiệm riêng hoặc không nhận được email, ghi **CHƯA THỂ KIỂM THỬ**; không thay bằng mock rồi báo đạt tích hợp.

## 7. Rủi ro đã biết cần theo dõi

- Kiểm thử hiện có trong `tests/auth.test.ts` là kiểm thử middleware với `fetch` mock; nó không xác minh JWT, Auth URL Configuration, email delivery, RLS hoặc Storage thật.
- Tài khoản DEV hiện hữu có đồng thời vai trò công chức và quản trị; không dùng tài khoản này để kết luận về phân quyền công chức thông thường.
- Cảnh báo Supabase về Leaked Password Protection cần được xử lý như một hạng mục cấu hình bảo mật riêng; không bật/tắt trong đợt kiểm thử này nếu chưa đánh giá tác động và phê duyệt.
- Việc Preview build ở trạng thái READY chỉ chứng minh build/deploy thành công, không chứng minh các luồng xác thực chạy đúng.

## 8. Ranh giới thay đổi

Tài liệu này chỉ mô tả cách kiểm thử. Nó không thực hiện:
- tạo/xóa người dùng hoặc thay đổi vai trò;
- gửi email khôi phục mật khẩu;
- thay đổi Auth URL Configuration hoặc Email Templates;
- thay đổi schema, RLS, Storage policy hoặc dữ liệu Supabase;
- thay đổi secrets, SSO protection hoặc Production deployment.
