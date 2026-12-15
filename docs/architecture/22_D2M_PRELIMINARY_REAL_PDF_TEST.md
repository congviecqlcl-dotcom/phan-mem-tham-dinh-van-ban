# D2m – Kiểm thử sơ bộ bằng PDF ATTP trong Library

> Ngày kiểm thử: 15/12/2026  
> Phân loại: kiểm thử kỹ thuật sơ bộ, chưa phải nghiệm thu E2E.  
> Dữ liệu nguồn: PDF được đọc trực tiếp từ Library; không commit PDF, ảnh trang, ảnh cắt, dữ liệu OCR hoặc thông tin định danh lên GitHub.

## 1. Phạm vi và phương pháp

Đã chọn một báo cáo kết quả kiểm nghiệm PDF scan 17 trang, khổ A4, không mã hóa. Kiểm tra metadata PDF, lớp văn bản nhúng, dựng ảnh trang và chạy OCR cục bộ để đánh giá rủi ro trên bảng kết quả.

- `pdfinfo`: 17 trang, không mã hóa.
- `pdftotext`: không thu được văn bản nhúng có ý nghĩa (0 ký tự sau chuẩn hóa khoảng trắng).
- Dựng ảnh trang ở 108 dpi, tương đương gần với kích thước pixel của PDF.js viewport scale 1.5. Đây là phép dựng ảnh bằng Poppler để thử thuật toán, không phải ảnh chụp từ runtime trình duyệt PDF.js.
- Đã kiểm tra bằng mắt trang bảng có 18 dòng dữ liệu và trang cuối có 2 dòng dữ liệu.
- Tesseract CLI được dùng như phép thử đối chứng cục bộ. Đây không phải xác nhận kết quả giống hệt Tesseract.js trong trình duyệt.

Không sử dụng PDF/ảnh mẫu trong repository; mọi giá trị nghiệp vụ cụ thể và thông tin định danh được lược khỏi tài liệu này.

## 2. Kết quả OCR sơ bộ

OCR toàn trang ở độ phân giải 150 dpi có sai sót trên dữ liệu số trong bảng: có trường số bị đọc sai và một giá trị pH có dấu thập phân bị bỏ sót.

Khi khoanh/cắt riêng một ô kết quả số thập phân, Tesseract CLI đọc được một ô nhưng ở ô khác đã làm mất dấu thập phân trong các cấu hình PSM đã thử. Điều này xác nhận rằng OCR toàn trang và OCR từng ô đều không thể được coi là dữ liệu đúng nếu chưa đối chiếu ảnh gốc.

**Kết luận:** bắt buộc giữ trạng thái mọi ô là NEEDS_REVIEW/LOW_CONFIDENCE/EMPTY theo kết quả kỹ thuật; không cho phép confidence cao tự động xác nhận. Dữ liệu số, dấu thập phân, dấu âm, đơn vị, LOD/LOQ cần quy tắc kiểm tra và đối chiếu riêng.

## 3. Kết quả thử thuật toán phát hiện lưới D2j trên ảnh thực

Đã tái hiện logic `detectRuledTableGrid` theo mã nguồn D2j với tham số mặc định:

- darknessThreshold = 110
- lineCoverageThreshold = 0.68
- mergeDistance = 2
- minCellWidth = 12
- minCellHeight = 8

Trên vùng bảng được khoanh thủ công ở hai trang kiểm nghiệm, thuật toán mặc định không phát hiện được đường kẻ ngang hoặc dọc. Với ảnh thử này, kết quả tương ứng là không đủ điều kiện tạo lưới; UI phải dừng, không được tự suy đoán ô.

Thử tăng ngưỡng tối lên các mức cao hơn cho thấy:
- Trang cuối có thể tạo ra một lưới trông có vẻ đầy đủ ở một ngưỡng cao, nhưng điều này không chứng minh ngưỡng đó tổng quát cho tài liệu khác.
- Trang bảng nhiều dòng vẫn thiếu đường biên cột hoặc xuất hiện thêm đường ngang tùy ngưỡng; số ô tạo ra không khớp cấu trúc bảng quan sát bằng mắt.
- Do đó, chỉ tăng darknessThreshold cố định không phải giải pháp đủ tin cậy; có nguy cơ nhận nhầm chữ/nội dung thành đường kẻ.

Các số liệu trên là phép tái hiện thuật toán trên ảnh Poppler gần tương đương scale 1.5. Cần xác nhận lại bằng ảnh PDF.js thực tế trong trình duyệt trước khi coi đây là kết quả runtime cuối cùng.

## 4. Cổng truy cập và giới hạn kiểm thử E2E

Đã xác minh Vercel Preview deployment D2m vẫn ở trạng thái READY và trỏ đúng branch `feature/attp-ocr-cell-audit-d2m`, commit mã nguồn `62f4c332c0b7a6396b2c3a472421969c0ea311b2`.

Tuy nhiên, HTTP request tới Preview bị chuyển hướng (302) sang Vercel SSO. Môi trường kiểm thử hiện không có phiên đăng nhập ứng dụng hoặc OIDC token hợp lệ để truy cập deployment được bảo vệ. Không thực hiện vô hiệu hóa Deployment Protection, không yêu cầu/chia sẻ mật khẩu hay bypass secret.

Vì vậy, **chưa thực hiện** các bước sau:
- Đăng nhập ứng dụng trên Preview.
- Tải tệp lên Storage riêng tư qua giao diện.
- Chạy `AttpTableOcrReview` trong trình duyệt thực.
- Ghi/đọc RPC audit từng ô trên Supabase DEV bằng JWT người dùng thật.
- Kiểm thử hai tài khoản thật với quyền khác nhau.
- Kiểm tra lịch sử sau reload và idempotent retry trong runtime UI.

Không có thay đổi database, không có ghi dữ liệu hồ sơ, không có thay đổi Production.

## 5. Phân loại kết quả

| Hạng mục | Kết quả | Ý nghĩa |
|---|---|---|
| Đọc PDF scan không có text layer | Đã xác minh ở mức file/metadata | Cần OCR theo trang |
| Dựng ảnh trang | Đã thực hiện bằng Poppler | Chưa thay thế PDF.js runtime |
| OCR toàn trang | Có lỗi trên dữ liệu số | Không dùng làm nguồn đã xác nhận |
| OCR ô số thập phân | Có trường hợp mất dấu thập phân | Cần kiểm tra ký tự số trọng yếu |
| D2j grid detection mặc định | Không phát hiện lưới trên vùng bảng thử | Là blocker thực tế cần xử lý |
| D2j với threshold cao | Kết quả không ổn định giữa các trang | Không nên chỉ tăng ngưỡng cố định |
| Browser E2E / RPC / JWT thật | Chưa thực hiện | Bị chặn bởi Vercel SSO và thiếu phiên người dùng |
| Production / merge | Không thực hiện | Không có thay đổi |

## 6. Kiến nghị kỹ thuật – đề xuất D2n

1. Thay phát hiện đường kẻ dựa trên một ngưỡng tối cố định bằng cơ chế thích nghi theo vùng bảng: phân tích độ tương phản, nhiều ngưỡng ứng viên, lọc nhiễu và kiểm tra tính liên tục của đường ngang/dọc.
2. Dùng phép biến đổi hình thái học hoặc projection profile theo hướng ngang/dọc để tăng khả năng nhận diện đường kẻ mảnh; không lấy chữ đậm làm đường kẻ nếu không đạt điều kiện hình học.
3. Đánh giá chất lượng lưới bằng cấu trúc hàng/cột, tính song song, khoảng cách và tỷ lệ giao điểm; nếu không nhất quán phải trả về “không phát hiện/kiểm tra thủ công”.
4. Bổ sung fixture tổng hợp có đường kẻ xám/mảnh, nền scan không đồng đều, dấu đóng/ảnh nền, đường kẻ đứt đoạn và các mức scale; không đưa PDF thật hoặc ảnh trích từ hồ sơ vào GitHub.
5. Bổ sung kiểm tra dữ liệu số theo ô: dấu thập phân chấm/phẩy, dấu âm, ký hiệu <, >, đơn vị và cặp LOD/LOQ; mọi bất thường phải gắn cờ, không tự sửa giá trị.
6. Chỉ nghiệm thu D2n sau khi chạy lại cùng tập PDF được phép dùng ở môi trường cục bộ và có browser E2E trên Preview bằng phiên đăng nhập/ủy quyền hợp lệ.

## 7. Điều kiện hoàn tất kiểm thử E2E sau này

- Tài khoản thử nghiệm do chủ dự án quản lý, phân quyền tối thiểu cần thiết.
- Phiên đăng nhập hợp lệ trên Preview hoặc cơ chế Trusted Sources/OIDC đúng chính sách; không tắt bảo vệ Preview.
- PDF thử nghiệm được phép dùng; không lưu tệp, ảnh hoặc OCR nhạy cảm vào GitHub.
- Chứng cứ: ảnh gốc/crop đã che thông tin, kết quả từng ô, lịch sử audit, actor, thời gian, previous_event_id, kết quả replay và kết quả từ chối truy cập trái quyền.
- Xác nhận trang vẫn ở trạng thái cần công chức rà soát; không tự finalize hồ sơ.

