# DOCUGUARD AI – BẢN GHI NHỚ BÀN GIAO DỰ ÁN

> Cập nhật: 15/12/2026  
> Mục đích: khôi phục đúng bối cảnh khi chuyển sang cuộc trò chuyện mới. Đây là tài liệu bàn giao dự án, không phải căn cứ pháp lý hoặc xác nhận nghiệm thu sản phẩm.

## 1. Định danh và mục tiêu sản phẩm

- Tên: **DocuGuard AI – Công chức điện tử thẩm định hồ sơ an toàn thực phẩm**.
- Repository: https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban
- Nhánh mặc định: `main`.
- Phạm vi V1 đã chốt: hỗ trợ công chức thẩm định hồ sơ đề nghị cấp Giấy chứng nhận cơ sở đủ điều kiện ATTP thuộc phạm vi quản lý ngành nông nghiệp.
- Không mở rộng V1 sang lĩnh vực Y tế, Công Thương, thanh tra hiện trường, xử phạt hoặc cổng tiếp nhận hồ sơ công dân/doanh nghiệp.
- Sản phẩm không phải chatbot pháp luật hoặc phần mềm lưu trữ giấy tờ đơn thuần. Mục tiêu là mô hình hóa quy trình thẩm định từ tiếp nhận, đọc hồ sơ, kiểm tra, đối chiếu, ghi nhận tồn tại đến lập dự thảo kết quả.
- AI chỉ hỗ trợ; không tự chứng nhận cơ sở đủ điều kiện, không tự quyết định cấp/từ chối giấy chứng nhận. Công chức phải kiểm tra, xác minh, chỉnh sửa, xác nhận và quyết định theo thẩm quyền.

## 2. Năng lực nghiệp vụ mục tiêu

1. Nhận PDF có lớp văn bản, PDF ảnh chụp/scan, Word và tài liệu ảnh theo phạm vi kỹ thuật được hỗ trợ.
2. OCR theo trang; phân loại tài liệu; trích xuất dữ liệu có cấu trúc.
3. Kiểm tra thành phần hồ sơ, tính hợp lệ, logic và sự thống nhất giữa các tài liệu.
4. Đối chiếu thông tin về chủ thể, địa điểm, quy mô/diện tích, sản phẩm, nguyên liệu, nhà cung cấp, quy trình, thiết bị, nhân lực, bảo quản, vận chuyển và năng lực cung ứng.
5. Đối chiếu căn cứ pháp luật theo văn bản, điều khoản, hiệu lực, phạm vi và thời điểm áp dụng; không kết luận hiệu lực nếu chưa kiểm tra nguồn chính thức cập nhật.
6. Phát hiện thiếu sót, mâu thuẫn, bất thường và nội dung cần xác minh; chỉ rõ tài liệu/trang/trường làm căn cứ.
7. Lập bảng kiểm, bảng đối chiếu chéo, danh sách tồn tại, báo cáo/dự thảo kết quả; xuất Word chỉnh sửa/in được.
8. Lưu nhật ký thao tác, phân công, xác nhận và lịch sử sửa đổi để truy xuất trách nhiệm.

Khung chuỗi cung ứng dùng để định hướng mô hình hóa dài hạn: Sản xuất trồng trọt – Chăn nuôi – Nuôi trồng – Khai thác – Thu hoạch – Giết mổ – Thu mua – Sơ chế – Chế biến – Bảo quản – Vận chuyển – Phân phối/bán hàng. Với từng mắt xích xem xét: địa điểm/đất → người → thiết bị → đầu vào → quy trình → ATTP → năng lực → hồ sơ → đầu ra. Không biến toàn bộ khung dài hạn thành điều kiện bắt buộc của V1 nếu không có căn cứ và phạm vi thủ tục tương ứng.

## 3. Nguyên tắc an toàn bắt buộc

- Nội dung OCR chỉ được đưa vào hồ sơ làm việc sau khi người dùng rà soát/xác nhận. Không coi confidence là bằng chứng đúng.
- Luôn cho phép đối chiếu ảnh/trang PDF gốc; đặc biệt với bảng kiểm nghiệm, số liệu, đơn vị, LOD/LOQ và dấu thập phân.
- Không tự động hoàn tất OCR hoặc tự xác nhận hồ sơ.
- Không đưa hồ sơ thật, dữ liệu cá nhân, bí mật kinh doanh, ảnh/PDF riêng tư hoặc khóa bí mật lên GitHub. Kiểm thử E2E chỉ dùng tài liệu đã ẩn danh và được phép sử dụng.
- Không ghi nội dung OCR nhạy cảm hoặc Base64 vào nhật ký tổng quát.
- Không tự ý merge PR, thay đổi nhánh Production, database Production, secrets, hoặc deploy Production nếu chưa có chấp thuận cụ thể.
- Các câu trả lời pháp luật/chính sách phải kiểm tra nguồn chính thức và hiệu lực tại thời điểm trả lời; không suy diễn từ tên văn bản hoặc bản tóm tắt cũ.
- Giao diện hướng tới công chức Việt Nam phải dùng tiếng Việt có dấu.
- Word đầu ra theo thể thức văn bản hành chính áp dụng; yêu cầu lề từng được đặt: trên 2 cm, dưới 2 cm, trái 3 cm (cần kiểm tra quy định/thể thức cụ thể trước khi cấu hình cuối cùng).

## 4. Căn cứ pháp luật cần quản lý – chưa mặc định xác nhận hiệu lực

Các văn bản từng được xác định là cần đưa vào kho căn cứ và kiểm tra hiệu lực/phạm vi áp dụng trước khi cấu hình quy tắc: Luật An toàn thực phẩm số 55/2010/QH12; Nghị định 15/2018/NĐ-CP; Thông tư 38/2018/TT-BNNPTNT; Thông tư 17/2024/TT-BNNPTNT; Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT; các QCVN/TCVN liên quan. Danh sách này là đầu mối nghiên cứu, không phải kết luận rằng tất cả còn hiệu lực hoặc áp dụng cho mọi hồ sơ.

## 5. Kiến trúc và môi trường đã biết

- GitHub: `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`.
- Supabase DEV project ref: `nresxqsvdhzqoetsvhhr`.
- Vercel dùng Preview để kiểm tra các nhánh tính năng.
- Không ghi hoặc đưa bất kỳ giá trị secret/key/token nào vào tài liệu này.
- Các bảng hồ sơ/processing/audit dùng RLS và RPC theo các thiết kế từng PR; cần kiểm tra lại trạng thái thực tế trước mọi thay đổi tiếp theo.

## 6. Lịch sử các giai đoạn D1–D2m

| Giai đoạn | Nội dung chính | PR |
|---|---|---|
| D1 | Append-only audit trail tổng quát; bảng `attp_audit_events`, RLS, trigger bất biến, ghi nhận trên 13 bảng; tránh sao chép nội dung OCR/secret vào metadata. | [#11](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/11) |
| D2a–D2b | Phân công/nhận/hoàn thành/thu hồi, hạn xử lý, quyền truy cập theo hồ sơ, RPC dòng thời gian audit. | [#12](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/12) |
| D2c | Lưu OCR theo trang, liên kết hồ sơ–tài liệu–lượt xử lý; trạng thái PENDING/CONFIRMED/CORRECTED/REJECTED; chỉ finalize khi tất cả trang được rà soát hợp lệ. | [#13](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/13) |
| D2d | UI OCR theo trang, tải PDF riêng tư, OCR trong trình duyệt, rà soát/xác nhận/sửa/từ chối, liên kết hồ sơ và xem audit timeline. | [#14](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/14) |
| D2e | Khôi phục khi lưu OCR lỗi/mất phản hồi; bổ sung CI TypeScript/test/build. | [#15](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/15) |
| D2f | Xử lý lượt OCR bị gián đoạn quá 2 giờ trong điều kiện kiểm soát; migration chỉ trên DEV. | [#16](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/16) |
| D2g | Sửa nhận diện PDF có text layer chỉ chứa metadata chữ ký số; không gán confidence giả 100%; thêm hồi quy. | [#17](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/17) |
| D2h | Khung đo CER/WER, so sánh token số và fixture tổng hợp; chưa phải benchmark OCR trên ảnh hồ sơ thật. | [#18](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/18) |
| D2i | Kiểm định bảng theo từng hàng/chỉ tiêu/kết quả/đơn vị; phát hiện thiếu/thừa/trùng/sai hàng. | [#19](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/19) |
| D2j | Phát hiện lưới bảng có đường kẻ rõ từ ảnh; không suy đoán bảng không viền. | [#20](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/20) |
| D2k | Cắt/OCR từng ô theo vai trò cột; xử lý tuần tự; mọi ô vẫn bắt buộc con người rà soát. | [#21](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/21) |
| D2l | Tích hợp UI rà soát bảng: hiển thị ảnh gốc và ảnh cắt, khoanh vùng thủ công, gán vai trò cột, OCR từng ô, sửa và đối chiếu. | [#22](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/22) |
| D2m | Nhật ký bất biến cấp từng ô OCR; chuỗi lịch sử, idempotency, kiểm tra quyền và liên kết PDF/trang/tọa độ. | [#23](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/23) |

Các PR #11–#23 trong trạng thái ghi nhận gần nhất đều là Draft/open/unmerged; phải kiểm tra GitHub trực tiếp trước khi dựa vào trạng thái này. PR #23 là nhánh mới nhất trong chuỗi D2m và là điểm tiếp tục công việc hiện tại.

## 7. Chi tiết kỹ thuật D2m – trạng thái bàn giao gần nhất

- Branch: `feature/attp-ocr-cell-audit-d2m`.
- PR: [#23 – Add immutable per-cell OCR audit trail](https://github.com/congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban/pull/23).
- Base branch: `feature/attp-ocr-table-ui-d2l`.
- Head SHA ghi nhận: `62f4c332c0b7a6396b2c3a472421969c0ea311b2`.
- Vercel Preview ghi nhận READY: deployment `dpl_B6UYeaoDoTVgQtUHmgSsafmF6tFh`; URL https://phan-mem-tham-dinh-van-jzc031h6e-tuan-s-projects19.vercel.app (nếu link không mở, kiểm tra lại deployment từ Vercel).
- CI ghi nhận thành công cho commit nêu trên: TypeScript, unit tests và production build.
- Supabase DEV migrations: `20261215084246_attp_table_cell_audit_v1`, `20261215084631_attp_cell_role_column_validation_v1`.
- Bảng `public.attp_document_table_cell_events`: ghi event_id, submission_id, table_id, cell_id, liên kết hồ sơ/tài liệu/run/trang, previous_event_id, dòng/cột, vai trò, SHA-256 PDF, kích thước ảnh, tọa độ ô, OCR nguyên bản, nội dung đã rà soát, confidence, hành động CONFIRMED/CORRECTED, lý do, actor và thời điểm.
- RLS bật; không cấp truy cập trực tiếp; RPC ghi/đọc có kiểm tra quyền; trigger chặn UPDATE/DELETE/TRUNCATE.
- RPC kiểm tra auth.uid(), quyền hồ sơ, liên kết trang/run/tài liệu, trạng thái trang, hình học ô, vai trò cột, giới hạn 200 ô/lô, idempotency và previous_event_id.
- Vai trò cột được kiểm tra theo số cột khác nhau, không đếm số ô; một cột Chỉ tiêu/Kết quả được lặp qua nhiều dòng là hợp lệ, nhưng không được gán cùng vai trò cho hai cột khác nhau.
- Kiểm thử DEV rollback-only đã đạt: bảng 3×2, vai trò lặp theo dòng, từ chối trùng vai trò ở hai cột, idempotent replay, chuỗi sửa, đọc lịch sử, chặn UPDATE/TRUNCATE, từ chối người không có quyền; không còn dữ liệu thử nghiệm sau rollback.
- UI chỉ chuyển nội dung bảng vào bản nháp trang sau khi máy chủ lưu audit ô thành công; tiếp tục quy trình rà soát cấp trang. Không tự finalize hồ sơ.
- Không có migration Production, không có merge, không deploy Production.

## 8. Những giới hạn và rủi ro chưa được nghiệm thu

1. Chưa chạy browser end-to-end thực tế bằng PDF ATTP đã ẩn danh, có quyền sử dụng.
2. Chưa kiểm thử HTTP với JWT thật của ít nhất hai tài khoản có quyền khác nhau; SQL test hiện tại mô phỏng JWT claims trong giao dịch rollback-only.
3. Chưa có bộ dữ liệu OCR ATTP đại diện, đã ẩn danh, gán ground truth và được kiểm tra độc lập; chưa đặt ngưỡng CER/WER nghiệm thu.
4. Phát hiện lưới D2j chỉ phù hợp bảng có đường kẻ rõ; bảng không viền, nghiêng, nhiễu hoặc chất lượng thấp chưa được bảo đảm.
5. Vùng bảng hiện khoanh thủ công bằng tọa độ pixel; vai trò cột do người dùng gán thủ công.
6. Tọa độ pixel phụ thuộc phiên bản PDF và scale dựng ảnh; muốn truy xuất chính xác phải dùng cùng PDF SHA-256 và cấu hình render.
7. Chưa có audit riêng ở mức từng thao tác chỉnh sửa UI ngoài các sự kiện được máy chủ ghi nhận; cần phân biệt rõ trạng thái tạm trong trình duyệt và trạng thái đã lưu.
8. Confidence OCR chỉ là chỉ báo ưu tiên rà soát, không phải xác nhận tính chính xác.

## 9. Bước công việc tiếp theo đã thống nhất

**Bước kế tiếp: kiểm thử browser end-to-end với một PDF ATTP đã ẩn danh và được phép dùng.** Người dùng cần cung cấp tệp mẫu đã loại bỏ/che thông tin cá nhân, bí mật kinh doanh và dữ liệu nhạy cảm. Không dùng hồ sơ thật chưa được phê duyệt.

Kịch bản E2E tối thiểu:
1. Đăng nhập tài khoản thử nghiệm trên Preview.
2. Tải PDF mẫu lên hồ sơ thử nghiệm; xác nhận tệp gốc nằm trong bucket riêng tư.
3. Chạy OCR theo trang; kiểm tra PDF toàn ảnh, text layer và trang hỗn hợp nếu có.
4. Mở trang bảng kiểm nghiệm; khoanh vùng bảng, phát hiện lưới, ánh xạ cột, OCR từng ô.
5. So sánh từng ô với ảnh gốc; sửa ít nhất một ô và ghi lý do; xác nhận một ô không sửa.
6. Lưu audit ô; tải lại trang và kiểm tra lịch sử, actor, thời gian, nội dung gốc/sửa và chuỗi previous_event_id.
7. Thử gửi lại cùng payload để xác minh không nhân đôi; thử người dùng không có quyền để xác minh bị từ chối.
8. Áp dụng bảng vào bản nháp trang; xác minh trang vẫn cần bước xác nhận của công chức và hồ sơ không tự hoàn tất.
9. Lưu bằng chứng kiểm thử, lỗi, ảnh màn hình đã che dữ liệu và kết quả CI/Preview.

Sau E2E, thực hiện kiểm thử HTTP JWT nhiều tài khoản bằng tài khoản thử nghiệm riêng và dữ liệu giả lập. Không tạo hoặc sửa tài khoản thật, không cấp quyền quản trị, không thay đổi RLS ngoài kế hoạch được duyệt nếu chưa có xác nhận cụ thể.

## 10. Quy tắc phối hợp khi tiếp tục ở chat mới

- Bắt đầu bằng cách đọc tài liệu này và kiểm tra trạng thái GitHub PR #23, nhánh, CI, Vercel Preview và Supabase DEV trước khi hành động.
- Không coi nội dung ghi trong tài liệu là trạng thái thời gian thực; trạng thái công cụ mới nhất có ưu tiên.
- Khi người dùng trả lời “k” sau một đề xuất kỹ thuật, hiểu là đồng ý tiếp tục đúng bước đã đề xuất trên DEV/nhánh riêng/PR riêng; **không** hiểu là đồng ý merge PR, thay đổi Production hoặc thực hiện thao tác không thể đảo ngược.
- Mọi thay đổi code phải ở nhánh tính năng/PR riêng, mô tả rõ phạm vi, kiểm thử và giới hạn.
- Trước khi sửa database: nêu migration, phạm vi DEV, cách rollback và kiểm thử. Không đụng Production nếu chưa được chấp thuận cụ thể.
- Nếu thiếu dữ liệu hoặc kết quả công cụ, nói rõ chưa xác minh; không suy đoán.
- Giữ vai trò công chức là người kiểm tra và quyết định cuối cùng.

## 12. Cập nhật kiểm thử PDF ATTP từ Library – 15/12/2026

Đã thực hiện kiểm thử kỹ thuật sơ bộ trên một báo cáo kiểm nghiệm PDF scan 17 trang trong Library. Không đưa PDF, ảnh trang, ảnh cắt, nội dung OCR hoặc thông tin định danh lên GitHub.

- PDF không mã hóa, 17 trang A4; `pdftotext` không lấy được lớp văn bản nhúng có ý nghĩa.
- Dựng ảnh trang bằng Poppler ở 108 dpi (gần kích thước PDF.js scale 1.5), không phải runtime browser PDF.js.
- OCR toàn trang bằng Tesseract CLI có sai sót ở dữ liệu số; thử OCR ô số thập phân riêng cũng có trường hợp mất dấu thập phân. Đây là phép thử đối chứng CLI, không khẳng định giống hệt Tesseract.js.
- Tái hiện logic D2j trên vùng bảng với tham số mặc định (darknessThreshold 110, lineCoverageThreshold 0.68, mergeDistance 2) không phát hiện đường kẻ trên hai trang bảng thử.
- Tăng ngưỡng tối cố định cho kết quả không ổn định giữa các trang: có trang tạo lưới có vẻ đầy đủ ở một ngưỡng cao, trang khác vẫn thiếu đường biên cột hoặc sinh thêm đường ngang. Không giải quyết bằng cách chỉ tăng threshold cố định.
- Đây là phát hiện kỹ thuật sơ bộ trên ảnh Poppler gần tương đương, cần xác nhận lại với PDF.js trong browser E2E.
- Vercel Preview D2m READY nhưng HTTP request chuyển hướng 302 sang Vercel SSO. Môi trường hiện tại không có phiên đăng nhập/OIDC token hợp lệ; do đó chưa chạy UI E2E, RPC audit bằng JWT thật hoặc kiểm thử hai tài khoản. Không tắt Deployment Protection, không dùng bypass secret.
- Không có thay đổi database, không ghi dữ liệu hồ sơ lên DEV, không thay đổi Production, không merge.
- Báo cáo: [docs/architecture/22_D2M_PRELIMINARY_REAL_PDF_TEST.md](architecture/22_D2M_PRELIMINARY_REAL_PDF_TEST.md).

**Bước kỹ thuật đề xuất tiếp theo: D2n – phát hiện lưới thích nghi theo tương phản/độ mảnh, fixture tổng hợp cho scan mờ và kiểm tra dữ liệu số thập phân; sau đó chạy browser E2E với phiên Preview được ủy quyền hợp lệ.**

## 11. Điểm khởi động nhanh cho cuộc trò chuyện mới

Dán câu lệnh sau:

> Tiếp tục dự án DocuGuard AI từ tài liệu `docs/PROJECT_MEMORY_HANDOFF.md` trong GitHub repo `congviecqlcl-dotcom/phan-mem-tham-dinh-van-ban`. Trước hết đọc tài liệu bàn giao và kiểm tra trạng thái thực tế của PR #23, CI, Vercel Preview và Supabase DEV. Công việc đang chờ là E2E OCR bảng bằng PDF ATTP đã ẩn danh và kiểm thử HTTP JWT nhiều tài khoản. Tuân thủ human-gate: không merge, không Production, không thay đổi dữ liệu/quyền thật nếu chưa có xác nhận cụ thể.
