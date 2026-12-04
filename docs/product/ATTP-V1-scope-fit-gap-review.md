# Rà soát phạm vi sản phẩm V1.0 — Công chức điện tử thẩm định hồ sơ ATTP

Ngày rà soát: 30/11/2026  
Phạm vi: đọc mã nguồn nhánh `safety-review/attp-audit-hardening`; chỉ lập tài liệu đánh giá, không sửa mã nguồn, không thay đổi Supabase, Vercel hoặc Production.

## 1. Quyết định sản phẩm

V1.0 chỉ xây dựng **một công chức điện tử thực hiện nhiệm vụ thẩm định hồ sơ ATTP**. Phần mềm tiếp nhận một bộ hồ sơ, đọc và phân loại tài liệu, kiểm tra thành phần, đối chiếu nội dung với căn cứ pháp lý và bằng chứng, phát hiện thiếu sót/mâu thuẫn, lập báo cáo thẩm định để công chức thật kiểm tra.

Không xây dựng V1.0 thành hệ thống quản lý điều hành cơ quan, hệ thống nhiều cấp phê duyệt, chatbot pháp luật tổng quát hoặc nền tảng dữ liệu đa nghiệp vụ.

Nguyên tắc: AI hỗ trợ thẩm định; công chức thật kiểm tra và chịu trách nhiệm; phần mềm lưu lại tài liệu, căn cứ và kết quả.

## 2. Hiện trạng mã nguồn đã kiểm tra

Các tệp đã đọc:
- `package.json`
- `src/App.tsx`
- `src/components/DocumentAuditor.tsx`
- `src/components/ChatAssistant.tsx`
- `src/types.ts`
- `src/utils/auth.ts`
- `server/auth.ts`
- `server.ts`
- `src/components/AttpDossierReview.tsx`

Hiện trạng quan sát được:
- Ứng dụng React có các khu vực: thẩm định, trợ lý, thư viện, tạo mẫu.
- `DocumentAuditor` đã có tải tài liệu, trích xuất nội dung, phân loại sơ bộ, chạy kiểm tra và xuất báo cáo Word.
- Có bộ máy kiểm tra cục bộ và tích hợp Gemini ở phía máy chủ.
- `ChatAssistant` là một giao diện hỏi đáp riêng.
- Kiểu dữ liệu hiện tập trung vào `DocumentType`, `AuditIssue`, `AuditResult`, `LegalDocument`, `ChatMessage`, `DocumentFileItem`; chưa thể hiện đầy đủ cấu trúc một hồ sơ ATTP gồm hồ sơ, tài liệu thành phần, tiêu chí thẩm định, bằng chứng và kết luận theo từng tiêu chí.
- `DocumentAuditor` có trạng thái xử lý nhiều tệp và xử lý hàng loạt. Một số trạng thái và kết quả đang được giữ trong React state; chưa đủ căn cứ từ các tệp đã xem để xác nhận có lưu hồ sơ bền vững vào cơ sở dữ liệu.
- V2 đã tích hợp Supabase Auth, middleware `requireAppRole`, xác minh tài khoản active và role ở backend; có CRUD hồ sơ `attp_*` và Storage private bằng JWT. Tuy nhiên, chưa có workflow bền vững nối hồ sơ → OCR/provenance → tiêu chí → bằng chứng → phát hiện → kết quả → báo cáo; kết quả `DocumentAuditor` vẫn chủ yếu ở UI state. Session refresh/logout cũng còn khoảng trống theo rà soát bảo mật ngày 04/12/2026.
- Danh mục văn bản được nhắc trong prompt và giao diện không tự chứng minh văn bản đã được tải toàn văn, kiểm tra hiệu lực hoặc áp dụng đúng cho từng hồ sơ.

Lưu ý: đây là kết quả rà soát tĩnh các tệp nêu trên, không phải kiểm thử toàn bộ ứng dụng, không phải kiểm thử xâm nhập và không xác nhận cấu hình bảo vệ bên ngoài ứng dụng.

## 3. Ma trận giữ lại, điều chỉnh, hoãn và loại khỏi V1.0

| Thành phần hiện có | Quyết định V1.0 | Cách xử lý |
|---|---|---|
| Tải tệp hồ sơ | GIỮ | Tải nhiều tài liệu thuộc cùng một bộ hồ sơ; giữ tệp gốc và tên tệp. |
| Đọc PDF/Word/Excel/ảnh | GIỮ, HOÀN THIỆN | Chuẩn hóa kết quả trích xuất; báo rõ tài liệu/trang không đọc được; không coi OCR là dữ liệu đã xác minh. |
| Nhận diện loại tài liệu | GIỮ, ĐIỀU CHỈNH | Nhận diện theo danh mục thành phần hồ sơ ATTP; cho phép công chức sửa loại tài liệu. |
| Kiểm tra quy tắc văn bản hành chính tổng quát | THU HẸP | Chỉ thực hiện khi lỗi đó ảnh hưởng trực tiếp đến tài liệu thuộc hồ sơ và tiêu chí đang thẩm định. |
| Kiểm tra chuyên môn ATTP | GIỮ, TÁI CẤU TRÚC | Chuyển từ nhận xét chung sang tiêu chí, yêu cầu, bằng chứng, kết quả và căn cứ áp dụng. |
| Gemini và bộ quy tắc cục bộ | GIỮ CÓ KIỂM SOÁT | AI đề xuất nhận xét; quy tắc xác định được phải tách khỏi suy luận AI; mọi nhận xét phải có nguồn hoặc ghi rõ chưa đủ căn cứ. |
| Xuất báo cáo Word | GIỮ, ƯU TIÊN | Là sản phẩm đầu ra chính; báo cáo phải dẫn chiếu tài liệu, trang/vị trí, tiêu chí và căn cứ. |
| Kiểm tra hàng loạt nhiều văn bản độc lập | HOÃN | V1.0 ưu tiên một bộ hồ sơ ATTP trọn vẹn; chỉ xử lý nhiều tệp trong cùng hồ sơ. |
| Trợ lý chat độc lập | HOÃN/ẨN KHỎI LUỒNG CHÍNH | Không để chatbot trở thành chức năng trung tâm; hỗ trợ hỏi đáp chỉ xuất hiện khi cần giải thích một tiêu chí hoặc căn cứ. |
| Thư viện pháp luật độc lập | THU HẸP | Chỉ giữ kho căn cứ cần thiết cho nhiệm vụ thẩm định; phải quản lý nguồn, hiệu lực, ngày áp dụng và phiên bản. |
| Tạo mẫu văn bản độc lập | HOÃN | Chưa phải chức năng cốt lõi; ưu tiên báo cáo thẩm định. |
| Chấm điểm tổng thể hồ sơ | KHÔNG DÙNG LÀM KẾT LUẬN | Không dùng điểm số tự tạo để thay thế đánh giá theo tiêu chí và căn cứ. |
| Mẫu dữ liệu văn bản giả lập có sẵn | CHỈ DÙNG KIỂM THỬ | Không hiển thị như hồ sơ thật hoặc dùng làm căn cứ kết luận. |
| Quản lý phân công nhiều cấp/phòng ban | NGOÀI PHẠM VI V1.0 | Không xây dựng nếu chưa chứng minh là điều kiện cần để một công chức thực hiện thẩm định. |
| Quyết định cấp/từ chối giấy chứng nhận | CẤM TỰ ĐỘNG HÓA | Phần mềm chỉ lập kết quả hỗ trợ; quyết định thuộc người có thẩm quyền. |

## 4. Luồng nghiệp vụ V1.0

1. Tạo một hồ sơ thẩm định.
2. Tải lên các tài liệu thuộc hồ sơ; lưu nguyên bản.
3. Đọc/trích xuất nội dung từng tài liệu; ghi nhận trạng thái đọc thành công, đọc một phần hoặc không đọc được.
4. Phân loại tài liệu theo danh mục thành phần hồ sơ áp dụng.
5. Kiểm tra thành phần: có, thiếu, sai loại, không đọc được hoặc cần làm rõ.
6. Với từng tiêu chí thẩm định:
   - Nêu yêu cầu cần kiểm tra.
   - Chỉ ra tài liệu/bằng chứng liên quan.
   - Trích xuất dữ kiện từ tài liệu.
   - Đối chiếu dữ kiện giữa các tài liệu.
   - Xác định căn cứ pháp lý và phiên bản áp dụng.
   - Đánh giá kết quả.
7. Tổng hợp vấn đề và yêu cầu bổ sung/làm rõ.
8. Sinh dự thảo báo cáo thẩm định.
9. Công chức thật kiểm tra, chỉnh sửa, xác nhận và sử dụng báo cáo.

## 5. Bộ trạng thái đánh giá bắt buộc

Không gộp tất cả thành “đạt/không đạt”. Mỗi tiêu chí sử dụng một trong các trạng thái:
- PHÙ HỢP TRONG PHẠM VI HỒ SƠ: tài liệu cung cấp bằng chứng đáp ứng tiêu chí được kiểm tra.
- CHƯA ĐỦ BẰNG CHỨNG: thiếu tài liệu hoặc dữ liệu cần thiết.
- CHƯA PHÙ HỢP: bằng chứng hiện có cho thấy chưa đáp ứng yêu cầu đã xác định.
- MÂU THUẪN: thông tin giữa các tài liệu không thống nhất.
- CẦN LÀM RÕ/XÁC MINH: chưa thể kết luận từ tài liệu hiện có.
- KHÔNG THUỘC PHẠM VI ÁP DỤNG: chỉ dùng khi đã xác định được căn cứ và điều kiện loại trừ.

Không suy diễn “cơ sở thực tế bảo đảm an toàn” từ việc hồ sơ giấy tờ phù hợp.

## 6. Sản phẩm đầu ra tối thiểu

Một báo cáo thẩm định có:
1. Thông tin nhận diện hồ sơ và phạm vi thẩm định.
2. Danh mục tài liệu đã nhận và trạng thái đọc.
3. Kết quả kiểm tra thành phần hồ sơ.
4. Bảng kết quả từng tiêu chí: yêu cầu, dữ kiện, bằng chứng/tài liệu/trang, căn cứ pháp lý, trạng thái, nhận xét.
5. Danh sách thiếu sót, mâu thuẫn và nội dung cần bổ sung/làm rõ.
6. Kiến nghị xử lý trong phạm vi nhiệm vụ thẩm định.
7. Phần xác nhận của công chức thật.

## 7. Các kiểm soát không được cắt bỏ dù sản phẩm đơn giản

- Bảo toàn tài liệu gốc; không ghi đè bản gốc khi trích xuất hoặc chỉnh sửa.
- Mỗi nhận xét phải truy ngược được đến tài liệu và vị trí bằng chứng, hoặc ghi rõ chưa có bằng chứng.
- Mỗi căn cứ pháp lý phải xác định nguồn, hiệu lực, thời điểm áp dụng và điều khoản liên quan; không lấy tên văn bản trong prompt làm bằng chứng pháp lý.
- Phân biệt dữ kiện trích xuất, suy luận của AI, quy tắc kiểm tra và kết luận của công chức.
- Thông báo lỗi OCR, thiếu trang, file lỗi hoặc giới hạn dung lượng; không âm thầm bỏ qua.
- Có bước công chức kiểm tra trước khi xuất bản báo cáo chính thức.
- Giới hạn truy cập hồ sơ và API ở mức cần thiết; không cho rằng RLS tự bảo vệ các API Express nếu API không xác thực người gọi.

## 8. Tiêu chí nghiệm thu V1.0

Với một bộ hồ sơ ATTP kiểm thử:
- Người dùng tải được các tài liệu vào cùng một hồ sơ.
- Hệ thống liệt kê đúng các tài liệu đã nhận và tình trạng đọc của từng tài liệu.
- Hệ thống đối chiếu được thành phần hồ sơ theo danh mục đã cấu hình.
- Mỗi tiêu chí có kết quả riêng và có dẫn chiếu bằng chứng.
- Hệ thống phát hiện được dữ kiện mâu thuẫn đã cài trong bộ hồ sơ kiểm thử.
- Khi không có căn cứ hoặc tài liệu không đọc được, hệ thống phải báo chưa đủ căn cứ, không tự điền kết luận.
- Báo cáo Word thể hiện được đầy đủ kết quả và nguồn đối chiếu.
- Công chức có thể sửa nhận xét/dự thảo trước khi xác nhận.
- Không có chức năng tự động cấp/từ chối giấy chứng nhận.

## 9. Việc cần làm tiếp theo

Ưu tiên theo thứ tự:
1. Chốt danh mục thành phần hồ sơ và bộ tiêu chí thẩm định ATTP áp dụng cho đúng thủ tục V1.0.
2. Thiết kế cấu trúc dữ liệu tối thiểu: Hồ sơ → Tài liệu → Tiêu chí → Bằng chứng → Nhận xét → Báo cáo.
3. Điều chỉnh màn hình hiện có thành một luồng làm việc; không xây thêm các phân hệ độc lập.
4. Hoàn thiện trích xuất và đối chiếu bằng chứng.
5. Chuẩn hóa báo cáo Word.
6. Kiểm thử bằng hồ sơ giả lập có tình huống thiếu, sai, mâu thuẫn và file không đọc được.

## 10. Giới hạn và trạng thái thay đổi

Tài liệu này là đánh giá phạm vi sản phẩm dựa trên mã nguồn đã đọc. Chưa thực hiện:
- Sửa hoặc xóa chức năng trong mã nguồn.
- Thay đổi schema, dữ liệu, RLS, Storage hoặc RPC của Supabase.
- Thay đổi biến môi trường, cấu hình hoặc triển khai Vercel.
- Merge nhánh hoặc tác động Production.
- Chạy build/test end-to-end trong phiên rà soát này.

Mọi thay đổi kỹ thuật tiếp theo phải bám quyết định sản phẩm nêu tại mục 1 và thực hiện trên nhánh review trước.


---

## 10. Cập nhật trạng thái mã nguồn V2 — 04/12/2026

Mục 2 của tài liệu này đã được cập nhật vì snapshot trước đây về Auth không còn đúng.

### Đã có trong V2
- Supabase Auth email/password, PKCE/recovery.
- Middleware `requireAppRole`: xác minh Bearer token, tài khoản active và role từ Supabase.
- CRUD hồ sơ `attp_dossiers`, tài liệu, checklist, liên kết bằng JWT người dùng.
- Bucket private `attp-dossiers-private`; upload/read qua JWT.
- Route parse/audit/chat/session và admin users có middleware tương ứng.

### Chưa có hoặc chưa đủ
- Chưa có luồng lưu bền vững kết quả thẩm định vào `cases/assessment_*`.
- Chưa có mapping hồ sơ `attp_dossiers` với `cases/case_versions`.
- Chưa có audit trail nghiệp vụ đủ actor/action/reason/request/version và trigger ghi tự động.
- Chưa có RLS creator-only theo mục tiêu V1; creator active bị thu hồi role vẫn có thể giữ quyền, LANH_DAO/QUAN_TRI đang có quyền dossier rộng.
- Chưa có test JWT thật cho PostgREST, Storage và thu hồi role.
- Session chưa có refresh-token flow và logout revoke theo rà soát tĩnh.

### Giữ nguyên khóa phạm vi sản phẩm
Quản lý phân công nhiều cấp/phòng ban vẫn là **ngoài phạm vi V1.0**. Mô hình bảo mật V1 dùng chủ hồ sơ `created_by` và role `CONG_CHUC` active; không tạo assignment table nếu chưa có quyết định mở rộng phạm vi.
