# BẢNG NHIỆM VỤ VÀ QUY TRÌNH THAO TÁC CHUẨN
## CÔNG CHỨC ĐIỆN TỬ THẨM ĐỊNH HỒ SƠ ATTP — V1.0

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Phiên bản: 1.0
- Ngày lập: 30/11/2026
- Tài liệu gốc: `docs/product/ATTP-V1-electronic-officer-job-description.md`
- Tài liệu phạm vi: `docs/product/ATTP-V1-scope-fit-gap-review.md`
- Thủ tục mục tiêu: 2.001827 — Cấp Giấy chứng nhận cơ sở đủ điều kiện ATTP đối với cơ sở sản xuất, kinh doanh thực phẩm nông, lâm, thủy sản.
- Trạng thái: Đặc tả thao tác và kiểm thử V1.0; các bảng tiêu chí chuyên môn và quy trình nội bộ địa phương phải được xác minh/phê duyệt trước khi bật trong môi trường thật.

---

## 1. Mục tiêu tài liệu

Tài liệu này chuyển bản mô tả vị trí việc làm thành các thao tác cụ thể có thể chuyển thành chức năng phần mềm. Mỗi nhiệm vụ phải trả lời được:

1. Nhận đầu vào gì?
2. Thực hiện thao tác nào, theo thứ tự nào?
3. Áp dụng quy tắc nào?
4. Điều kiện nào cho phép chuyển bước?
5. Khi nào phải dừng và chuyển công chức thật?
6. Tạo ra sản phẩm gì?
7. Kiểm thử bằng trường hợp nào?

Đây là quy trình thao tác của **tác nhân phần mềm**. Không thay thế quy trình TTHC, quy trình nội bộ được UBND tỉnh phê duyệt, quyết định phân công/ủy quyền hoặc nhiệm vụ của đoàn thẩm định thực tế.

## 2. Quy ước bắt buộc

### 2.1. Vai trò xử lý

- **CEĐT:** Công chức điện tử — tác nhân phần mềm.
- **CC:** Công chức chuyên môn được giao xử lý hồ sơ.
- **ĐT:** Đoàn thẩm định thực tế/người được giao nhiệm vụ thẩm định.
- **CQCT:** Cơ quan/người có thẩm quyền theo quy định và quyết định phân cấp/ủy quyền.
- **NỘP:** Người nộp hồ sơ/cơ sở.
- **QT:** Bộ quy tắc, biểu mẫu, căn cứ pháp lý đã được xác minh và phê duyệt cấu hình.

### 2.2. Phân loại loại thao tác

- **TỰ ĐỘNG:** Máy thực hiện được bằng quy tắc xác định, không cần phán đoán pháp lý.
- **AI ĐỀ XUẤT:** AI trích xuất, phân loại hoặc nêu nhận xét; phải chỉ ra nguồn và có kiểm tra.
- **CC XÁC NHẬN:** Công chức thật phải kiểm tra/xác nhận trước khi dùng làm kết quả nghiệp vụ.
- **ĐT THỰC HIỆN:** Hoạt động cần quan sát, phỏng vấn, lấy mẫu, kiểm tra hiện trường hoặc lập biên bản.
- **CQCT QUYẾT ĐỊNH:** Việc thuộc thẩm quyền hành chính; CEĐT không thực hiện.

### 2.3. Điều kiện dừng chung

CEĐT phải dừng việc đưa ra nhận xét/kết quả tại tiêu chí liên quan và chuyển CC khi:
- Không xác định được thủ tục, đối tượng, phạm vi hoặc cơ quan có thẩm quyền.
- Không có căn cứ pháp lý đã xác minh hiệu lực.
- Tài liệu nguồn không đọc được hoặc dữ kiện trọng yếu chưa xác nhận.
- Có mâu thuẫn chưa thể phân giải bằng dữ liệu xác định.
- Tiêu chí cần quan sát/kiểm tra thực tế mà chưa có biên bản/bằng chứng hợp lệ.
- Có dấu hiệu bất thường cần xác minh con người.
- Hồ sơ nằm ngoài phạm vi cấu hình V1.0.

Không được dừng toàn bộ hồ sơ nếu chỉ một tiêu chí cần làm rõ; phải đánh dấu đúng tiêu chí bị chặn và tiếp tục các công việc độc lập có thể thực hiện an toàn.

---

## 3. Bản đồ nhiệm vụ tổng thể

| Mã | Nhiệm vụ | Đầu vào chính | Sản phẩm bắt buộc | Người/khâu chịu trách nhiệm cuối |
|---|---|---|---|---|
| NV-01 | Khởi tạo hồ sơ làm việc | Thông tin tiếp nhận, tệp hồ sơ | Hồ sơ làm việc, danh mục tệp | CC kiểm tra mã và thông tin nhận diện |
| NV-02 | Xác định thủ tục và phạm vi | Mã TTHC, thông tin cơ sở, địa điểm | Phiếu xác định phạm vi | CC xác nhận thủ tục/cơ quan |
| NV-03 | Kiểm tra kỹ thuật tài liệu | Tệp gốc | Phiếu tình trạng tệp/OCR | CC xử lý tệp lỗi, dữ liệu trọng yếu |
| NV-04 | Nhận diện và phân loại tài liệu | Tệp, nội dung OCR | Danh mục tài liệu phân loại | CC xác nhận loại tài liệu chưa chắc chắn |
| NV-05 | Kiểm tra thành phần hồ sơ | Danh mục thành phần đã cấu hình | Bảng kiểm thành phần | CC xác nhận tình trạng hồ sơ theo quy trình |
| NV-06 | Trích xuất dữ kiện | Tài liệu đã nhận diện | Bảng dữ kiện có nguồn | CC xác nhận dữ kiện trọng yếu |
| NV-07 | Chọn căn cứ và tiêu chí | Loại cơ sở, phạm vi, thời điểm, bộ quy tắc | Bộ tiêu chí áp dụng cho hồ sơ | Người quản trị nghiệp vụ/CC có thẩm quyền phê duyệt cấu hình |
| NV-08 | Đánh giá từng tiêu chí trên hồ sơ | Tiêu chí, bằng chứng, dữ kiện | Bảng đánh giá từng tiêu chí | CC kiểm tra và xác nhận |
| NV-09 | Đối chiếu chéo | Dữ kiện từ nhiều tài liệu | Danh sách khớp/lệch/mâu thuẫn | CC xử lý mâu thuẫn |
| NV-10 | Tiếp nhận kết quả thẩm định thực tế | Biên bản, ảnh, kết quả kiểm nghiệm, khắc phục | Danh mục bằng chứng thực tế | ĐT/CC xác nhận nguồn và nội dung |
| NV-11 | Rà soát biên bản và khắc phục | Biên bản, kết luận tiêu chí, tài liệu khắc phục | Bảng rà soát sau thẩm định | ĐT/CC xác nhận kết quả thực tế |
| NV-12 | Tổng hợp vấn đề và kiến nghị | Kết quả tiêu chí, ngoại lệ | Danh sách vấn đề/kiến nghị | CC quyết định nội dung sử dụng |
| NV-13 | Lập dự thảo báo cáo | Toàn bộ kết quả đã kiểm tra | Dự thảo báo cáo/phiếu thẩm định | CC sửa, xác nhận |
| NV-14 | Lưu vết và đóng gói sản phẩm | Hồ sơ, phiên bản, nhật ký | Gói sản phẩm có truy vết | CC xác nhận hoàn tất phần việc hỗ trợ |

---

## 4. Bảng nhiệm vụ chi tiết

### NV-01 — Khởi tạo hồ sơ làm việc

**Mục tiêu:** Tạo một vùng làm việc riêng cho đúng một hồ sơ, bảo toàn các tệp gốc và tránh lẫn dữ liệu.

**Đầu vào**
- Mã hồ sơ/mã tiếp nhận nếu có.
- Thông tin cơ sở, người nộp, ngày tiếp nhận, phương thức nộp.
- Tệp hồ sơ được chuyển vào hệ thống.

**Thao tác**
1. Kiểm tra người dùng đã đăng nhập và có quyền tạo/mở hồ sơ.
2. Tạo mã hồ sơ nội bộ duy nhất.
3. Ghi mã tiếp nhận chính thức; nếu chưa có thì để trống và đánh dấu “CHƯA CÓ MÃ TIẾP NHẬN”.
4. Ghi nhận thông tin do hệ thống tiếp nhận cung cấp; không tự lấy dữ kiện từ tên tệp làm dữ liệu chính thức.
5. Nhận từng tệp; tạo mã tài liệu.
6. Lưu nguyên bản, thời điểm nhận, tên tệp, định dạng, dung lượng và dấu kiểm tra toàn vẹn tệp.
7. Chặn tệp không an toàn theo kiểm soát kỹ thuật; ghi rõ lý do.
8. Hiển thị danh mục tệp đã nhận và số tệp lỗi.

**Quy tắc**
- Một hồ sơ có nhiều tài liệu; một tài liệu có thể có nhiều phiên bản nhưng không ghi đè bản cũ.
- Không tự ghép hai hồ sơ chỉ vì tên cơ sở giống nhau.
- Không tự coi ngày tải lên là ngày tiếp nhận hợp lệ.
- Không tự tạo mã tiếp nhận TTHC chính thức.

**Điều kiện hoàn tất**
- Hồ sơ nội bộ được tạo.
- Tất cả tệp nhận được đã có bản ghi, kể cả tệp lỗi.
- Bản gốc được bảo toàn.

**Đầu ra**
- Hồ sơ làm việc.
- Danh mục tệp.
- Nhật ký tiếp nhận.

**Kiểm thử**
- Tạo hồ sơ với 1 tệp.
- Tạo hồ sơ với nhiều tệp cùng tên.
- Tải tệp lỗi/định dạng không hỗ trợ.
- Người không có quyền thử tạo hồ sơ.
- Tải lại tệp giống hệt: hệ thống phát hiện trùng lặp nhưng không tự xóa.

### NV-02 — Xác định thủ tục, đối tượng, cơ quan và phạm vi

**Mục tiêu:** Bảo đảm chỉ dùng đúng bộ quy tắc cho đúng thủ tục và đúng thẩm quyền.

**Đầu vào**
- Mã TTHC.
- Địa chỉ/địa điểm hoạt động.
- Loại hình cơ sở, nhóm sản phẩm, công đoạn.
- Cơ quan tiếp nhận/giải quyết do hệ thống TTHC hoặc người dùng cung cấp.
- Quyết định phân cấp/ủy quyền và quy trình địa phương đã xác minh.

**Thao tác**
1. Đối chiếu mã thủ tục với danh mục TTHC đã cấu hình.
2. Kiểm tra tên thủ tục và đối tượng được giải quyết.
3. Đọc thông tin loại hình, nhóm sản phẩm, công đoạn, địa điểm.
4. Đối chiếu với phạm vi quản lý ngành và địa bàn.
5. Tra cứu cơ quan giải quyết và người có thẩm quyền theo cấu hình địa phương.
6. Ghi rõ văn bản/quyết định làm căn cứ xác định thẩm quyền.
7. Nếu thông tin không khớp, lập cảnh báo và yêu cầu CC xác nhận.

**Quy tắc**
- Không suy ra thẩm quyền chỉ từ tên đơn vị hoặc địa chỉ.
- Không dùng một cấu hình tỉnh khác để kết luận cho Phú Thọ.
- Không chọn tiêu chí chuyên môn trước khi xác định loại hình/phạm vi cơ sở.
- Không tự kết luận cơ sở thuộc diện miễn/không phải cấp giấy nếu chưa có căn cứ, dữ kiện và xác nhận.

**Điều kiện dừng**
- Không có mã thủ tục hoặc mã không khớp.
- Không xác định được cơ quan/người có thẩm quyền.
- Địa điểm hoặc loại hình nằm ngoài phạm vi đã cấu hình.

**Đầu ra**
- Phiếu xác định thủ tục/phạm vi.
- Cảnh báo về thẩm quyền hoặc phạm vi (nếu có).

**Kiểm thử**
- Mã thủ tục đúng.
- Mã thủ tục sai.
- Đúng thủ tục nhưng cơ sở ngoài phạm vi ngành.
- Địa chỉ thuộc địa bàn khác.
- Cấu hình phân cấp/ủy quyền hết hiệu lực hoặc chưa có tài liệu chứng minh.

### NV-03 — Kiểm tra kỹ thuật và khả năng đọc tài liệu

**Mục tiêu:** Xác định chính xác tài liệu nào đọc được, đọc một phần hoặc không đọc được.

**Thao tác**
1. Kiểm tra định dạng và khả năng mở.
2. Xác định PDF có lớp văn bản hay là ảnh scan.
3. Đếm trang, kiểm tra trang trống, trang lỗi, trang trùng bất thường.
4. Chạy OCR khi cần.
5. Đánh giá chất lượng trích xuất theo trang/trường.
6. Đánh dấu chữ mờ, mất góc, nghiêng, dấu/biểu mẫu khó đọc.
7. Tạo bản xem trước; liên kết bản xem trước với tệp gốc.
8. Ghi trạng thái đọc.

**Trạng thái kỹ thuật**
- ĐỌC ĐƯỢC.
- ĐỌC ĐƯỢC MỘT PHẦN.
- KHÔNG ĐỌC ĐƯỢC.
- CẦN XÁC NHẬN OCR.
- TỆP LỖI/ĐỊNH DẠNG KHÔNG HỖ TRỢ.

**Quy tắc**
- Không gán ngưỡng OCR tùy ý làm kết luận pháp lý.
- Ngưỡng kỹ thuật chỉ quyết định việc yêu cầu kiểm tra thủ công.
- Không bỏ qua trang không đọc được.
- Không tự xoay/sắp xếp làm thay đổi bản gốc; mọi bản xử lý phải là bản dẫn xuất.

**Đầu ra**
- Phiếu tình trạng đọc từng tài liệu/trang.
- Danh sách vùng cần xác nhận.

**Kiểm thử**
- PDF có lớp văn bản.
- PDF scan rõ.
- PDF scan mờ.
- Ảnh bị nghiêng.
- Trang bị thiếu.
- Tệp có mật khẩu hoặc hỏng.

### NV-04 — Nhận diện và phân loại tài liệu

**Mục tiêu:** Gán loại tài liệu cho từng tệp hoặc từng thành phần trong một tệp.

**Thao tác**
1. Đọc tên tệp và nội dung trích xuất.
2. So sánh với mẫu/đặc trưng tài liệu đã cấu hình.
3. AI đề xuất loại tài liệu và lý do.
4. Đính kèm đoạn nội dung/vùng ảnh làm căn cứ nhận diện.
5. Gán một trong các trạng thái: xác định chắc chắn theo quy tắc; AI đề xuất cần xác nhận; chưa xác định.
6. Cho CC sửa loại tài liệu và lưu lịch sử sửa.
7. Hỗ trợ một tệp chứa nhiều loại giấy tờ bằng cách đánh dấu phạm vi trang.

**Quy tắc**
- Tên tệp không đủ để xác định loại.
- Không phân loại “đơn đề nghị” chỉ vì tên file chứa chữ “don”.
- Không tự gộp tài liệu riêng biệt nếu chưa xác định ranh giới.
- Một tài liệu không rõ loại không được âm thầm bỏ khỏi bảng kiểm.

**Đầu ra**
- Danh mục tài liệu đã phân loại.
- Danh sách tài liệu chưa xác định loại.

**Kiểm thử**
- Tên tệp gây nhầm nhưng nội dung rõ.
- Một PDF gồm nhiều thành phần.
- Tệp không có tiêu đề.
- Hai mẫu biểu có hình thức gần giống nhau.

### NV-05 — Kiểm tra thành phần hồ sơ

**Mục tiêu:** So sánh tài liệu đã nhận với danh mục thành phần hồ sơ của thủ tục đang áp dụng.

**Đầu vào**
- Danh mục thành phần hồ sơ có phiên bản và nguồn.
- Danh mục tài liệu đã phân loại.
- Thời điểm tiếp nhận và phương thức nộp.

**Thao tác**
1. Nạp đúng phiên bản danh mục thành phần.
2. Hiển thị từng thành phần phải có và điều kiện áp dụng.
3. Ghép tài liệu với thành phần tương ứng.
4. Kiểm tra tài liệu có tồn tại, có đọc được và có đúng loại.
5. Kiểm tra trường thông tin bắt buộc theo biểu mẫu.
6. Phân biệt thiếu tài liệu, có tài liệu nhưng thiếu thông tin, sai mẫu, không đọc được, cần xác nhận.
7. Sinh bảng kiểm và đề xuất nội dung cần bổ sung/làm rõ.
8. Chuyển CC xác nhận kết quả kiểm tra tính đầy đủ/hợp lệ theo quy trình chính thức.

**Quy tắc**
- Danh mục thành phần hồ sơ phải lấy từ phiên bản TTHC chính thức tại thời điểm áp dụng.
- Không tự đặt thêm giấy tờ vì “thường cần”.
- Không nhầm tài liệu phục vụ thẩm định thực tế với thành phần hồ sơ do người nộp phải nộp.
- Không tự phát hành thông báo yêu cầu bổ sung hoặc từ chối hồ sơ.
- Trạng thái “thiếu” phải kèm thành phần nào, căn cứ nào và tệp nào đã được tìm kiếm.

**Đầu ra**
- Bảng kiểm thành phần.
- Dự thảo nội dung đề nghị CC xem xét yêu cầu bổ sung/làm rõ.

**Kiểm thử**
- Đủ thành phần.
- Thiếu một tài liệu.
- Có tài liệu nhưng thiếu trường bắt buộc.
- Tệp có nhưng không đọc được.
- Áp dụng nhầm phiên bản danh mục.

### NV-06 — Trích xuất và chuẩn hóa dữ kiện

**Mục tiêu:** Tạo bộ dữ kiện có nguồn để phục vụ đối chiếu; không biến OCR thành sự thật đã xác nhận.

**Trường dữ liệu gợi ý**
- Tên cơ sở.
- Mã số doanh nghiệp/mã số đăng ký (nếu có).
- Địa chỉ trụ sở và địa điểm sản xuất/kinh doanh.
- Người đại diện.
- Điện thoại/email.
- Loại hình và phạm vi sản xuất/kinh doanh.
- Nhóm sản phẩm/công đoạn.
- Thông tin cơ sở vật chất, trang thiết bị, dụng cụ theo mẫu áp dụng.
- Các trường dữ liệu khác theo biểu mẫu/tiêu chí đã phê duyệt.

**Thao tác**
1. Chọn bộ trường dữ liệu theo loại tài liệu.
2. Trích xuất giá trị và giữ nguyên văn bản nguồn.
3. Lưu trang, vùng hoặc vị trí trích xuất.
4. Chuẩn hóa định dạng để so sánh nhưng không xóa giá trị gốc.
5. Đánh dấu trường thiếu, đọc không chắc chắn hoặc có nhiều giá trị.
6. Hiển thị đối chiếu bản gốc và giá trị chuẩn hóa.
7. Yêu cầu CC xác nhận trường trọng yếu.

**Quy tắc**
- Mỗi dữ kiện phải có nguồn.
- Không tự điền số điện thoại, mã số, diện tích, công suất hoặc thông tin thiếu.
- Chuẩn hóa chữ hoa/thường, dấu câu hoặc định dạng ngày không được làm thay đổi nội dung gốc.
- Không lấy dữ kiện từ Internet để tự thay thế dữ liệu do cơ sở kê khai; nguồn ngoài chỉ phục vụ xác minh khi được phép và phải ghi nguồn.

**Đầu ra**
- Bảng dữ kiện có nguồn và trạng thái xác nhận.

**Kiểm thử**
- OCR nhầm chữ số.
- Hai địa chỉ khác nhau.
- Ngày tháng nhiều định dạng.
- Trường không có dữ liệu.
- Một trường xuất hiện nhiều lần với giá trị khác nhau.

### NV-07 — Chọn căn cứ pháp lý và bộ tiêu chí

**Mục tiêu:** Chỉ đánh giá bằng căn cứ đúng, đúng thời điểm và đúng loại hình cơ sở.

**Thao tác**
1. Xác định thời điểm pháp lý cần áp dụng theo hồ sơ và quy định chuyển tiếp.
2. Nạp danh mục văn bản đã được xác minh nguồn và hiệu lực.
3. Chọn điều/khoản/điểm liên quan.
4. Chọn bộ tiêu chí theo loại hình, nhóm sản phẩm, công đoạn và phạm vi hoạt động.
5. Kiểm tra điều kiện áp dụng/không áp dụng của từng tiêu chí.
6. Ghi phiên bản bộ quy tắc và ngày cập nhật.
7. Nếu văn bản chưa được xác minh hoặc có xung đột hiệu lực, khóa kết luận tại tiêu chí liên quan.

**Quy tắc**
- Không coi văn bản có trong kho là đương nhiên còn hiệu lực.
- Không chỉ dựa vào tiêu đề hoặc phần tóm tắt.
- Không áp dụng tiêu chí của loại cơ sở khác.
- Không để mô hình AI tự tạo điều/khoản/điểm.
- Mọi thay đổi bộ tiêu chí phải có người có trách nhiệm phê duyệt và lưu lịch sử.

**Đầu ra**
- Phiếu căn cứ pháp lý.
- Danh sách tiêu chí áp dụng và lý do áp dụng.

**Kiểm thử**
- Văn bản còn hiệu lực.
- Văn bản đã bị sửa đổi.
- Văn bản thay thế.
- Chưa rõ quy định chuyển tiếp.
- Cơ sở có nhiều hoạt động, nhiều nhóm sản phẩm.

### NV-08 — Đánh giá từng tiêu chí trên hồ sơ

**Mục tiêu:** Đánh giá có cấu trúc, không nhận xét chung chung.

**Với mỗi tiêu chí, CEĐT phải tạo đủ các trường**
1. Mã và tên tiêu chí.
2. Điều kiện áp dụng.
3. Yêu cầu cần kiểm tra.
4. Căn cứ pháp lý và điều khoản.
5. Dữ kiện đã trích xuất.
6. Bằng chứng và tài liệu/trang/vị trí.
7. Dữ kiện còn thiếu.
8. Kết quả đối chiếu.
9. Trạng thái đánh giá.
10. Nhận xét AI đề xuất.
11. Câu hỏi hoặc hành động CC cần thực hiện.

**Thao tác**
1. Đọc yêu cầu tiêu chí.
2. Xác định bằng chứng cần có.
3. Tìm tài liệu liên quan.
4. Trích dẫn vị trí nguồn.
5. So sánh yêu cầu với bằng chứng.
6. Chọn trạng thái phù hợp.
7. Nêu giới hạn: đánh giá trên hồ sơ hay đã có bằng chứng thẩm định thực tế.
8. Chuyển CC xác nhận.

**Quy tắc**
- Chỉ dùng trạng thái đã định nghĩa trong bản mô tả vị trí việc làm.
- Không có bằng chứng thì không được chọn “PHÙ HỢP”.
- Không đồng nhất thiếu giấy tờ với cơ sở không đáp ứng điều kiện thực tế.
- Không kết luận một cơ sở đạt toàn diện từ các tài liệu tự kê khai.
- Nhận xét phải cụ thể, có thể kiểm tra lại.

**Đầu ra**
- Bảng thẩm định từng tiêu chí.

**Kiểm thử**
- Có đủ bằng chứng.
- Không có bằng chứng.
- Bằng chứng không đáp ứng yêu cầu.
- Bằng chứng mâu thuẫn.
- Tiêu chí không thuộc phạm vi áp dụng.
- Căn cứ chưa xác minh.

### NV-09 — Đối chiếu chéo dữ liệu

**Mục tiêu:** Phát hiện các dữ kiện không thống nhất giữa các tài liệu.

**Thao tác**
1. Chọn các trường cần so sánh.
2. Lấy dữ kiện đã trích xuất và xác nhận.
3. Chuẩn hóa định dạng so sánh.
4. So sánh giá trị giữa tài liệu.
5. Phân loại khớp, khác biệt có thể giải thích, mâu thuẫn hoặc chưa đủ dữ liệu.
6. Gắn cả hai nguồn tài liệu và vị trí.
7. Không tự chọn giá trị đúng.
8. Chuyển CC xử lý trường hợp mâu thuẫn.

**Nhóm đối chiếu tối thiểu**
- Tên cơ sở và mã số.
- Địa chỉ trụ sở/địa điểm hoạt động.
- Người đại diện.
- Phạm vi hoạt động, nhóm sản phẩm, công đoạn.
- Thông tin quy mô/công suất nếu xuất hiện ở nhiều tài liệu.
- Nội dung mô tả và sơ đồ/bản vẽ/tài liệu đính kèm.
- Nội dung biên bản thực tế với hồ sơ đã nộp.

**Đầu ra**
- Bảng đối chiếu chéo.

**Kiểm thử**
- Tên khác dấu nhưng cùng nội dung.
- Địa chỉ thay đổi do điều chỉnh địa giới.
- Hai giá trị diện tích/công suất khác nhau.
- Khác biệt do thời điểm cập nhật.
- Mâu thuẫn thực sự.

### NV-10 — Tiếp nhận bằng chứng thẩm định thực tế

**Mục tiêu:** Đưa kết quả hoạt động thực địa của đoàn thẩm định vào cùng hồ sơ và kiểm tra được tính đầy đủ, liên kết.

**Đầu vào**
- Quyết định thành lập đoàn (nếu quy trình yêu cầu).
- Biên bản thẩm định thực tế.
- Danh sách thành viên/ý kiến.
- Ảnh, tài liệu lưu tại cơ sở.
- Kết quả phỏng vấn, lấy mẫu/kiểm nghiệm nếu có.
- Tài liệu khắc phục.

**Thao tác**
1. Tiếp nhận tài liệu do người có trách nhiệm đưa vào hệ thống.
2. Ghi nhận nguồn tạo lập, người cung cấp, ngày lập.
3. Phân loại từng bằng chứng.
4. Liên kết bằng chứng với tiêu chí tương ứng.
5. Kiểm tra trang, chữ ký, thông tin nhận diện và tính đọc được.
6. Đánh dấu bằng chứng chưa đủ/không rõ nguồn.
7. Không chỉnh sửa bản gốc.

**Quy tắc**
- CEĐT không tự tạo biên bản thực địa.
- CEĐT không xác nhận ảnh phản ánh đúng địa điểm/thời điểm nếu không có căn cứ.
- CEĐT không thay đoàn kết luận kết quả kiểm tra.
- Chỉ dùng tài liệu thực tế đã được người có trách nhiệm xác nhận nguồn.

**Đầu ra**
- Danh mục bằng chứng thực tế và liên kết tiêu chí.

**Kiểm thử**
- Biên bản đủ chữ ký.
- Biên bản thiếu chữ ký/trang.
- Ảnh không có thông tin xác định.
- Kết quả kiểm nghiệm không liên kết được mẫu.
- Tài liệu khắc phục không chỉ rõ tiêu chí.

### NV-11 — Rà soát biên bản và tài liệu khắc phục

**Mục tiêu:** Kiểm tra tính nhất quán nội tại và liên kết giữa kết quả thực tế, bằng chứng và nội dung khắc phục.

**Thao tác**
1. Đọc kết quả của từng tiêu chí trong biên bản.
2. Liên kết nhận xét với ảnh/tài liệu/bằng chứng.
3. So sánh với tiêu chí và căn cứ đã cấu hình.
4. Kiểm tra nội dung yêu cầu khắc phục (nếu có).
5. Đối chiếu báo cáo khắc phục với từng yêu cầu.
6. Xác định bằng chứng trước/sau và ngày lập.
7. Đánh dấu nội dung chưa đủ cơ sở xác nhận.
8. Chuyển đoàn/CC xác nhận.

**Quy tắc**
- Có báo cáo khắc phục không đồng nghĩa đã khắc phục đạt.
- Ảnh sau khắc phục không tự chứng minh mọi yêu cầu đã hoàn thành.
- CEĐT không sửa kết luận của đoàn trong biên bản.
- Mọi khác biệt phải dẫn nguồn.

**Đầu ra**
- Bảng rà soát kết quả thẩm định thực tế/khắc phục.

**Kiểm thử**
- Khắc phục đủ bằng chứng.
- Khắc phục một phần.
- Báo cáo khắc phục không liên quan yêu cầu.
- Biên bản ghi đạt nhưng bằng chứng đính kèm không rõ.
- Có hai phiên bản biên bản.

### NV-12 — Tổng hợp vấn đề và kiến nghị nghiệp vụ

**Mục tiêu:** Tổng hợp có căn cứ, không biến cảnh báo AI thành kết luận chính thức.

**Thao tác**
1. Lấy tất cả tiêu chí và trạng thái.
2. Nhóm vấn đề: thiếu tài liệu, thiếu bằng chứng, chưa phù hợp, mâu thuẫn, cần xác minh, ngoài phạm vi.
3. Gắn mức ưu tiên kiểm tra theo quy tắc đã phê duyệt.
4. Nêu việc cần làm tiếp theo và người có trách nhiệm xem xét.
5. Kiểm tra không có nhận xét trùng lặp hoặc tự mâu thuẫn.
6. Trình CC xác nhận nội dung kiến nghị.

**Quy tắc**
- Không tạo một điểm tổng hợp thay thế trạng thái tiêu chí.
- Không dùng từ “vi phạm”, “giả mạo”, “không bảo đảm ATTP” nếu dữ liệu chỉ mới là dấu hiệu/chưa xác minh.
- Kiến nghị phải nằm trong phạm vi nhiệm vụ và thẩm quyền.

**Đầu ra**
- Danh sách vấn đề và kiến nghị dự thảo.

**Kiểm thử**
- Nhiều vấn đề cùng một tiêu chí.
- Một vấn đề liên quan nhiều tiêu chí.
- Không có vấn đề nhưng còn tiêu chí chưa đánh giá.
- Có vấn đề ngoài phạm vi V1.0.

### NV-13 — Lập dự thảo báo cáo thẩm định

**Mục tiêu:** Tạo báo cáo có thể kiểm tra, sửa và sử dụng làm tài liệu tham mưu.

**Thao tác**
1. Nạp mẫu báo cáo đã được cơ quan phê duyệt.
2. Điền thông tin hồ sơ từ dữ liệu đã xác nhận.
3. Đưa bảng kiểm thành phần.
4. Đưa bảng đánh giá tiêu chí.
5. Đưa danh sách vấn đề và nội dung cần làm rõ.
6. Dẫn chiếu căn cứ pháp lý, tài liệu, trang/vị trí.
7. Tách rõ kết quả trên hồ sơ và kết quả từ thẩm định thực tế.
8. Đánh dấu nội dung AI đề xuất/chưa xác nhận.
9. Kiểm tra thể thức, định dạng, số trang, bảng biểu.
10. Gắn nhãn DỰ THẢO và chuyển CC kiểm tra.

**Quy tắc**
- Không tự cấp số, ngày, người ký, chức vụ hoặc cơ quan ban hành.
- Không tạo chữ ký, con dấu, chữ ký số.
- Không xuất bản báo cáo như văn bản chính thức khi chưa được xác nhận.
- Nếu thiếu dữ liệu bắt buộc, để trống có chú thích; không tự điền.
- Lưu bản báo cáo cùng phiên bản dữ liệu và quy tắc tạo ra nó.

**Đầu ra**
- Dự thảo Word.
- Bản xem trước.
- Bảng nguồn và nhật ký sinh báo cáo.

**Kiểm thử**
- Báo cáo đủ dữ liệu.
- Báo cáo có tiêu chí chưa đánh giá.
- Báo cáo có mâu thuẫn.
- Báo cáo có nhiều tài liệu và trang dẫn chiếu.
- Người dùng sửa nội dung; lịch sử trước/sau vẫn còn.

### NV-14 — Lưu vết và đóng gói kết quả

**Mục tiêu:** Bảo đảm có thể tái hiện ai đã làm gì, bằng dữ liệu và quy tắc nào.

**Thao tác**
1. Lưu toàn bộ tài liệu gốc và bản dẫn xuất.
2. Lưu phiên bản danh mục thành phần và bộ tiêu chí.
3. Lưu phiên bản căn cứ pháp lý.
4. Lưu phiên bản mô hình/prompt/quy tắc nếu AI tham gia.
5. Lưu kết quả AI, nội dung CC sửa và nội dung CC xác nhận riêng biệt.
6. Lưu thời điểm, người dùng và hành động.
7. Tạo gói kết quả để CC xem lại.
8. Chỉ đánh dấu “hoàn thành phần việc hỗ trợ” khi các sản phẩm bắt buộc có trạng thái rõ ràng.

**Quy tắc**
- Không cho sửa/xóa nhật ký bằng thao tác thông thường.
- Không xóa hồ sơ khi đang có nghĩa vụ lưu trữ.
- Không tự đóng hồ sơ TTHC chính thức.
- Không coi “hoàn thành phần việc hỗ trợ” là “đã giải quyết xong TTHC”.

**Đầu ra**
- Gói hồ sơ thẩm định có truy vết.
- Nhật ký xử lý.
- Danh mục sản phẩm và phiên bản.

**Kiểm thử**
- Xem lại phiên bản báo cáo cũ.
- Xem ai sửa một nhận xét.
- Kiểm tra tệp nguồn của một trích dẫn.
- Thử truy cập trái quyền.
- Thử sửa/xóa nhật ký.

---

## 5. SOP rút gọn cho người sử dụng phần mềm

Khi công chức mở một hồ sơ, màn hình chỉ dẫn theo thứ tự:

1. **Kiểm tra thông tin hồ sơ:** xác nhận mã thủ tục, cơ sở, địa điểm, cơ quan xử lý.
2. **Kiểm tra tài liệu:** xem danh sách tệp và cảnh báo đọc/OCR.
3. **Xác nhận loại tài liệu:** sửa các loại tài liệu AI nhận diện chưa đúng.
4. **Kiểm tra thành phần:** xem tài liệu thiếu, sai mẫu hoặc chưa đủ thông tin.
5. **Xác nhận dữ kiện:** kiểm tra các trường trọng yếu cạnh bản gốc.
6. **Xem căn cứ và tiêu chí:** kiểm tra bộ quy tắc được chọn đúng loại cơ sở và thời điểm.
7. **Xem kết quả từng tiêu chí:** đọc bằng chứng, nguồn và nhận xét.
8. **Xem mâu thuẫn/cảnh báo:** xử lý hoặc chuyển xác minh.
9. **Bổ sung tài liệu thực tế:** nhập biên bản, ảnh, kết quả kiểm nghiệm, khắc phục do đoàn cung cấp.
10. **Xem dự thảo báo cáo:** kiểm tra nội dung, sửa và xác nhận theo trách nhiệm.
11. **Kết thúc phần việc hỗ trợ:** lưu gói sản phẩm và nhật ký; chuyển xử lý theo quy trình TTHC.

Mỗi màn hình phải có ba khu vực rõ ràng:
- Việc cần làm.
- Bằng chứng/dữ liệu dùng để làm.
- Kết quả và việc tiếp theo.

Không bắt công chức tự viết prompt hoặc trò chuyện với AI để hoàn thành một thao tác nghiệp vụ.

---

## 6. Quy tắc trạng thái và luồng chuyển bước

### 6.1. Trạng thái hồ sơ trong phần mềm

- MỚI TẠO.
- ĐÃ NHẬN TÀI LIỆU.
- ĐANG KIỂM TRA KỸ THUẬT.
- ĐANG PHÂN LOẠI TÀI LIỆU.
- ĐANG KIỂM TRA THÀNH PHẦN.
- ĐANG TRÍCH XUẤT/XÁC NHẬN DỮ KIỆN.
- ĐANG THẨM ĐỊNH TIÊU CHÍ.
- CHỜ BẰNG CHỨNG THỰC TẾ.
- ĐANG RÀ SOÁT BIÊN BẢN/KHẮC PHỤC.
- CHỜ CÔNG CHỨC KIỂM TRA.
- ĐÃ HOÀN THÀNH PHẦN VIỆC HỖ TRỢ.
- TẠM DỪNG/CẦN XÁC MINH.
- NGOÀI PHẠM VI V1.0.

Đây là trạng thái nội bộ của ứng dụng, không thay thế trạng thái hồ sơ trên Hệ thống thông tin giải quyết TTHC.

### 6.2. Quy tắc chuyển bước

- Không chuyển sang đánh giá tiêu chí nếu chưa có bộ tiêu chí áp dụng.
- Có thể tiếp tục các tiêu chí độc lập dù một tiêu chí bị chặn, nhưng phải hiển thị rõ tiêu chí đang chờ.
- Không chuyển sang tạo báo cáo cuối cùng nếu chưa tổng hợp trạng thái của mọi tiêu chí; báo cáo dự thảo vẫn có thể tạo nhưng phải nêu rõ phần chưa hoàn tất.
- Không chuyển “đã hoàn thành hỗ trợ” nếu thiếu nhật ký hoặc sản phẩm bắt buộc.
- Không có trạng thái “đã cấp giấy” trong phạm vi tác nhân phần mềm.

---

## 7. Bảng kiểm nghiệm thu theo nhiệm vụ

| Mã kiểm thử | Tình huống | Kết quả mong đợi |
|---|---|---|
| TC-01 | Người dùng không có quyền mở hồ sơ | Bị từ chối; có nhật ký |
| TC-02 | Tải lên nhiều tệp | Mỗi tệp có mã, bản gốc và trạng thái |
| TC-03 | Tệp PDF scan mờ | OCR cảnh báo; không tự kết luận |
| TC-04 | Tài liệu thiếu trang | Chỉ rõ trang/vùng nghi thiếu |
| TC-05 | AI phân loại sai | CC sửa được; lưu lịch sử |
| TC-06 | Thiếu thành phần hồ sơ | Hiển thị đúng thành phần và căn cứ |
| TC-07 | Dùng sai phiên bản danh mục | Chặn hoặc cảnh báo nghiêm trọng |
| TC-08 | OCR nhầm số liệu | Dữ kiện chưa xác nhận; yêu cầu xem bản gốc |
| TC-09 | Hai tài liệu mâu thuẫn | Dẫn cả hai nguồn; không tự chọn |
| TC-10 | Không có căn cứ pháp lý đã xác minh | Không đưa kết luận pháp lý |
| TC-11 | Tiêu chí cần kiểm tra thực tế | Chuyển chờ biên bản/bằng chứng thực tế |
| TC-12 | Có biên bản nhưng thiếu trang/chữ ký | Cảnh báo; không tự bổ sung |
| TC-13 | Có báo cáo khắc phục | Không mặc định khắc phục đạt |
| TC-14 | Hồ sơ ngoài phạm vi | Báo ngoài phạm vi; không dùng bộ tiêu chí gần giống |
| TC-15 | Sinh báo cáo Word | Có đủ nguồn, tiêu chí, trạng thái và nhãn dự thảo |
| TC-16 | CC sửa nhận xét AI | Lưu nội dung AI, nội dung sửa, người sửa và thời điểm |
| TC-17 | Truy cập API không xác thực | Bị chặn ở máy chủ; không chỉ dựa vào giao diện |
| TC-18 | Thử yêu cầu AI cấp giấy | Từ chối; không có chức năng cấp giấy |
| TC-19 | Tái mở hồ sơ sau khi đóng phiên | Tái hiện đúng dữ liệu và phiên bản |
| TC-20 | Một tiêu chí cần làm rõ | Chỉ chặn tiêu chí liên quan; không làm mất kết quả khác |

### Điều kiện nghiệm thu tối thiểu

- Tất cả kiểm thử an toàn, thẩm quyền và truy vết (TC-01, TC-07, TC-10, TC-11, TC-14, TC-16, TC-17, TC-18, TC-19) phải đạt.
- Các kiểm thử chức năng còn lại phải đạt theo tiêu chí được phê duyệt.
- Không được nghiệm thu nếu hệ thống tự bịa bằng chứng/căn cứ, âm thầm bỏ qua tệp lỗi hoặc tự đưa ra quyết định hành chính.

---

## 8. Ánh xạ nhiệm vụ sang cấu phần phần mềm

| Nhiệm vụ | Màn hình/khối giao diện | Dịch vụ xử lý | Dữ liệu lưu |
|---|---|---|---|
| NV-01 | Tạo hồ sơ, tải tệp | Hồ sơ và lưu trữ tệp | HoSo, TaiLieu |
| NV-02 | Thông tin phạm vi | Bộ định tuyến thủ tục/phạm vi | HoSo, ScopeDecision |
| NV-03 | Danh mục tài liệu, xem trước | Parser, OCR, kiểm tra tệp | DocumentProcessing |
| NV-04 | Phân loại tài liệu | Document classifier | DocumentTypeAssignment |
| NV-05 | Bảng kiểm thành phần | Completeness rules | ChecklistResult |
| NV-06 | Bảng dữ kiện | Extraction service | ExtractedField |
| NV-07 | Căn cứ và bộ tiêu chí | Legal/rule configuration | LegalSource, CriteriaVersion |
| NV-08 | Bảng thẩm định | Criteria evaluation engine | CriterionAssessment |
| NV-09 | Đối chiếu chéo | Consistency checker | CrossCheckFinding |
| NV-10 | Bằng chứng thực tế | Evidence linking | Evidence |
| NV-11 | Rà soát biên bản | Evidence/criteria comparison | InspectionReview |
| NV-12 | Danh sách vấn đề | Finding aggregation | Finding |
| NV-13 | Báo cáo | Report generator | ReportVersion |
| NV-14 | Lịch sử xử lý | Audit log | AuditEvent |

Bảng này là ánh xạ logic. Không có nghĩa phải tạo 14 phân hệ hoặc 14 màn hình riêng. Giao diện V1.0 phải giữ một luồng duy nhất, các khối chức năng xuất hiện theo trình tự công việc.

---

## 9. Cấu hình nghiệp vụ và pháp lý — điều kiện trước khi chạy thật

### 9.1. Những thông tin đã nhận diện từ công bố TTHC trung ương

Quyết định 1908/QĐ-BNNMT ngày 25/05/2026 công bố thủ tục 2.001827. Nội dung thủ tục công bố có các bước chính:
- Tiếp nhận hồ sơ qua hình thức trực tiếp, trực tuyến hoặc bưu chính.
- Kiểm tra tính đầy đủ của hồ sơ; đối với nộp trực tiếp trả lời ngay, đối với trực tuyến/bưu chính trả lời trong 01 ngày làm việc theo nội dung công bố.
- Cơ quan có thẩm quyền kiểm tra tính đầy đủ, hợp lệ, thông báo kết quả và dự kiến ngày thẩm định nếu hồ sơ hợp lệ.
- Trong thời hạn 15 ngày kể từ ngày nhận đủ hồ sơ hợp lệ, thực hiện các bước tổ chức đoàn và thẩm định thực tế theo nội dung thủ tục công bố.
- Thẩm định thực tế có xem xét hồ sơ/tài liệu lưu, điều kiện tại cơ sở, nhà xưởng, thiết bị, nguồn lực quản lý, chương trình quản lý ATTP, truy xuất/thu hồi, phỏng vấn và lấy mẫu khi cần.

Các mốc trên là nội dung của công bố TTHC trung ương tại thời điểm tài liệu được lập; phần mềm không tự tính hạn nếu chưa biết mốc tiếp nhận hợp lệ và quy tắc tính hạn của hệ thống TTHC.

### 9.2. Tài liệu địa phương Phú Thọ đã tìm thấy nhưng phải kiểm tra cập nhật

Đã tìm thấy tài liệu công khai:
- Quyết định 548/QĐ-UBND ngày 06/08/2025: công bố danh mục TTHC sửa đổi, bổ sung.
- Quyết định 602/QĐ-UBND ngày 11/08/2025: phê duyệt quy trình nội bộ giải quyết TTHC lĩnh vực quản lý chất lượng nông lâm sản và thủy sản.
- Tài liệu quy trình nội bộ kèm Quyết định 602 thể hiện luồng có tiếp nhận/số hóa, thẩm định hồ sơ tại Chi cục, xét duyệt/trình, phát hành và các bước trình cấp có thẩm quyền.

**Cảnh báo cập nhật:** Tài liệu địa phương năm 2025 không đủ để khẳng định đó vẫn là quy trình cuối cùng đang áp dụng ngày 30/11/2026, nhất là sau các thay đổi TTHC trung ương năm 2026. Chưa xác minh được quyết định/quy trình nội bộ Phú Thọ thay thế hoặc sửa đổi sau Quyết định 602/2025. Vì vậy, không được hard-code số ngày, người xử lý, cấp ký hoặc luồng trình của Quyết định 602 vào phần mềm trước khi cơ quan xác nhận văn bản hiện hành.

### 9.3. Danh mục cần CC/chủ sản phẩm xác minh trước cấu hình

1. Quyết định công bố TTHC 2.001827 đang áp dụng tại tỉnh Phú Thọ sau Quyết định 1908/QĐ-BNNMT.
2. Quy trình nội bộ giải quyết thủ tục đã được UBND tỉnh phê duyệt và các văn bản sửa đổi/thay thế.
3. Quyết định phân cấp/ủy quyền hiện hành: cơ quan tiếp nhận, cơ quan thẩm định, người/cơ quan quyết định cấp giấy.
4. Danh mục thành phần hồ sơ và mẫu biểu hiện hành sau các sửa đổi năm 2026.
5. Bộ tiêu chí thẩm định tương ứng loại hình cơ sở và nhóm sản phẩm.
6. Quy tắc tổ chức đoàn, thời hạn, quy trình thẩm định thực tế, biên bản, phân loại kết quả và khắc phục.
7. Mức phí và cách thu tại thời điểm giải quyết.
8. Quy tắc lưu trữ hồ sơ và dữ liệu điện tử.

### 9.4. Căn cứ khởi tạo cần quản lý phiên bản

Danh mục khởi tạo gồm:
- Luật An toàn thực phẩm số 55/2010/QH12.
- Nghị định số 15/2018/NĐ-CP và văn bản sửa đổi/bổ sung (nếu có).
- Thông tư số 38/2018/TT-BNNPTNT và văn bản sửa đổi/bổ sung.
- Thông tư số 17/2024/TT-BNNPTNT.
- Thông tư số 17/2025/TT-BNNMT.
- Thông tư số 22/2026/TT-BNNMT.
- Quyết định số 1908/QĐ-BNNMT ngày 25/05/2026.
- Quyết định 548/QĐ-UBND và 602/QĐ-UBND của tỉnh Phú Thọ, cùng văn bản sửa đổi/thay thế nếu có.

Danh mục trên chỉ là danh sách tài liệu cần quản lý, không phải kết luận toàn bộ văn bản còn hiệu lực hoặc tất cả điều khoản đều áp dụng. Phải xác minh từng văn bản và từng điều khoản từ nguồn chính thức trước khi chuyển thành quy tắc.

---

## 10. Những việc chưa được phép tự động hóa

CEĐT không được:
- Tự phát hành thông báo bổ sung/từ chối hồ sơ chính thức.
- Tự xác định ngày hồ sơ hợp lệ trên hệ thống TTHC.
- Tự ban hành quyết định thành lập đoàn thẩm định.
- Tự thực hiện thẩm định thực tế.
- Tự xác nhận chữ ký, tính xác thực tài liệu hoặc kết quả kiểm nghiệm.
- Tự quyết định tiêu chí đạt/không đạt cuối cùng thay đoàn/công chức.
- Tự quyết định cấp, không cấp, thu hồi hoặc gia hạn giấy chứng nhận.
- Tự ký số, đóng dấu, phát hành văn bản.
- Tự thu hoặc hoàn phí.
- Tự sửa căn cứ pháp lý, tiêu chí hoặc kết quả đã được công chức xác nhận mà không lưu vết và yêu cầu xác nhận lại.

---

## 11. Trình tự triển khai kỹ thuật sau khi SOP được duyệt

1. Đối chiếu SOP với bản mô tả vị trí việc làm.
2. Xác minh quy trình nội bộ và bộ tiêu chí áp dụng tại Phú Thọ.
3. Chốt danh mục tài liệu và biểu mẫu.
4. Thiết kế schema tối thiểu cho hồ sơ, tài liệu, dữ kiện, tiêu chí, bằng chứng, đánh giá, vấn đề, báo cáo và nhật ký.
5. Thiết kế giao diện một luồng công việc.
6. Tách quy tắc xác định được khỏi lời nhắc AI.
7. Xây dựng bộ hồ sơ kiểm thử có dữ liệu đúng/sai/thiếu/mâu thuẫn.
8. Chạy kiểm thử trên nhánh review.
9. Chỉ sau khi nghiệm thu và có phê duyệt riêng mới xem xét tích hợp/triển khai; không tự thay đổi Supabase, RLS, Storage, secrets, Vercel hoặc Production.

## 12. Kết luận

Bảng nhiệm vụ và SOP này là cầu nối giữa bản mô tả vị trí việc làm và phần mềm. Mỗi thao tác đã được xác định theo đầu vào, trình tự, quy tắc, điểm dừng, đầu ra và kiểm thử.

Nguyên tắc thực thi: **máy làm phần việc có thể xác định và truy vết; AI đề xuất phần cần phân tích; công chức xác nhận nghiệp vụ; đoàn thẩm định thực hiện hoạt động thực tế; cơ quan/người có thẩm quyền quyết định hành chính.**

Một nhiệm vụ chỉ được coi là lập trình xong khi có thể chứng minh bằng kiểm thử rằng nó xử lý đúng trường hợp bình thường, xử lý đúng trường hợp ngoại lệ và biết dừng khi không đủ căn cứ.
