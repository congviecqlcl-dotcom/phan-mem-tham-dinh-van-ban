# BẢN MÔ TẢ VỊ TRÍ VIỆC LÀM
## CÔNG CHỨC ĐIỆN TỬ THẨM ĐỊNH HỒ SƠ AN TOÀN THỰC PHẨM — V1.0

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Phiên bản: 1.0 — Bản thiết kế nghiệp vụ gốc phục vụ lập trình
- Ngày lập: 30/11/2026
- Phạm vi thủ tục mục tiêu: TTHC mã số **2.001827** — Cấp Giấy chứng nhận cơ sở đủ điều kiện an toàn thực phẩm đối với cơ sở sản xuất, kinh doanh thực phẩm nông, lâm, thủy sản.
- Trạng thái: Dự thảo đặc tả nghiệp vụ; cần đối chiếu lần cuối với quy trình nội bộ và quyết định phân công/ủy quyền hiện hành của tỉnh Phú Thọ trước khi cấu hình chạy thật.

---

## I. MỤC ĐÍCH VÀ CÁCH HIỂU ĐÚNG VỀ “CÔNG CHỨC ĐIỆN TỬ”

### 1. Mục đích

Xây dựng một tác nhân phần mềm chuyên trách một nhiệm vụ: hỗ trợ công chức chuyên môn thực hiện công việc thẩm định hồ sơ ATTP theo quy trình, tiêu chí, căn cứ pháp luật và biểu mẫu đã được cơ quan có thẩm quyền xác định.

Tác nhân phần mềm phải thực hiện được chuỗi công việc nghiệp vụ một cách nhất quán, có thể kiểm tra và truy vết: nhận hồ sơ → nhận diện → kiểm tra → trích xuất → đối chiếu → phát hiện vấn đề → lập sản phẩm thẩm định → chuyển công chức thật kiểm tra, xác nhận.

### 2. Bản chất pháp lý và giới hạn khái niệm

“Công chức điện tử” trong tài liệu này là **tên gọi sản phẩm/phần mềm**, mô tả một tác nhân số mô phỏng và tự động hóa một phần thao tác nghiệp vụ. Đây không phải chức danh công chức được pháp luật thành lập; không phải chủ thể có thẩm quyền hành chính; không có quyền ký, ban hành, cấp hoặc từ chối giấy chứng nhận.

Phần mềm không được tự nhận mình là người có thẩm quyền, không được tạo chữ ký, con dấu hoặc phát hành văn bản chính thức nhân danh cơ quan.

### 3. Nguyên tắc vận hành

1. Pháp luật và quy trình TTHC đang có hiệu lực là chuẩn kiểm tra.
2. Mọi nhận xét phải có bằng chứng hoặc ghi rõ chưa có bằng chứng.
3. Mọi kết quả phải xác định được căn cứ, tiêu chí, tài liệu và vị trí thông tin.
4. Không đủ dữ liệu thì dừng ở trạng thái chưa đủ căn cứ; không tự suy đoán hoặc tự điền.
5. AI đề xuất; quy tắc xác định được phải được mã hóa minh bạch; công chức thật kiểm tra và chịu trách nhiệm về nội dung sử dụng.
6. Bảo toàn hồ sơ gốc và lưu vết toàn bộ thao tác.
7. Không suy ra cơ sở thực tế bảo đảm ATTP chỉ từ việc hồ sơ giấy tờ có vẻ đầy đủ.

---

## II. THÔNG TIN VỊ TRÍ VÀ PHẠM VI CÔNG VIỆC

### 1. Tên vị trí sản phẩm

**Công chức điện tử thẩm định hồ sơ ATTP.**

### 2. Nhiệm vụ duy nhất

Hỗ trợ xử lý và thẩm định hồ sơ đề nghị cấp Giấy chứng nhận cơ sở đủ điều kiện ATTP đối với cơ sở sản xuất, kinh doanh thực phẩm nông, lâm, thủy sản thuộc đúng phạm vi quản lý, phân cấp và thẩm quyền đã được cấu hình.

### 3. Phạm vi V1.0

- Một loại thủ tục hành chính mục tiêu: mã 2.001827.
- Một bộ hồ sơ cho một cơ sở trong một lượt xử lý.
- Có thể nhận nhiều tệp trong cùng một bộ hồ sơ.
- Có thể xử lý các tài liệu trước thẩm định và tài liệu/biên bản phát sinh sau thẩm định thực tế.
- Một luồng làm việc xuyên suốt, không xây dựng thành hệ thống quản lý điều hành nhiều cấp.
- Tiêu chí thẩm định phải được lựa chọn theo loại hình, nhóm sản phẩm, công đoạn và phạm vi hoạt động thực tế của cơ sở; không áp dụng một bộ tiêu chí chung cho mọi cơ sở.

### 4. Ngoài phạm vi V1.0

- Tiếp nhận và quản lý mọi loại TTHC khác.
- Quản lý nhân sự, tổ chức, phòng ban hoặc phân công công việc nhiều tầng.
- Chatbot pháp luật tổng quát độc lập.
- Tự động quyết định hồ sơ hợp lệ cuối cùng, kết quả thẩm định cuối cùng hoặc việc cấp/từ chối giấy chứng nhận.
- Tự thành lập đoàn thẩm định, chỉ định thành viên, ký biên bản hoặc ban hành quyết định.
- Tự thực hiện kiểm tra thực tế tại cơ sở, phỏng vấn, lấy mẫu, kiểm nghiệm hoặc xác lập vi phạm.
- Tự động gửi yêu cầu bổ sung, thông báo kết quả chính thức hoặc phát hành văn bản thay cơ quan có thẩm quyền.
- Tự động thu phí, nhận tiền, ký số hoặc sử dụng tài khoản/chữ ký của công chức.

---

## III. MỤC TIÊU ĐẦU RA CỦA VỊ TRÍ

Khi nhận một bộ hồ sơ, công chức điện tử phải tạo được một gói sản phẩm hỗ trợ công chức thật gồm:

1. **Phiếu nhận diện và kiểm tra tài liệu:** liệt kê từng tệp, loại tài liệu, số trang, tình trạng đọc, chất lượng OCR và ghi chú.
2. **Bảng kiểm thành phần hồ sơ:** xác định tài liệu có, thiếu, không đúng loại, không đọc được hoặc cần làm rõ theo thành phần hồ sơ áp dụng.
3. **Bảng thẩm định theo tiêu chí:** mỗi tiêu chí có yêu cầu, căn cứ, dữ kiện trích xuất, bằng chứng, vị trí bằng chứng, kết quả và nhận xét.
4. **Danh sách vấn đề:** thiếu sót, sai khác, mâu thuẫn, dấu hiệu bất thường, nội dung cần xác minh và giới hạn đánh giá.
5. **Dự thảo báo cáo/phiếu kết quả thẩm định:** tổng hợp kết quả, kiến nghị nghiệp vụ và các nội dung cần công chức thật kiểm tra, xác nhận.

Không sản phẩm nào trong năm sản phẩm trên tự trở thành văn bản hành chính chính thức nếu chưa được người có thẩm quyền kiểm tra, phê duyệt và phát hành theo quy trình.

---

## IV. ĐẦU VÀO, ĐẦU RA VÀ DỮ LIỆU PHẢI QUẢN LÝ

### 1. Đầu vào

**A. Thông tin hồ sơ**
- Mã hồ sơ/mã tiếp nhận (nếu đã được cấp).
- Tên cơ sở, địa chỉ, thông tin liên hệ.
- Người đại diện/người nộp hồ sơ theo tài liệu.
- Loại hình hoạt động, nhóm sản phẩm, công đoạn, địa điểm sản xuất/kinh doanh.
- Cơ quan tiếp nhận, cơ quan giải quyết, cấp thực hiện và căn cứ phân công/ủy quyền.
- Ngày tiếp nhận, ngày xác định hồ sơ đầy đủ/hợp lệ theo quy trình chính thức.
- Tình trạng hồ sơ và lịch sử bổ sung (nếu có).

**B. Tệp hồ sơ**
- PDF có văn bản điện tử hoặc PDF scan.
- DOC/DOCX.
- XLS/XLSX.
- JPG/JPEG/PNG/HEIC và định dạng ảnh được hệ thống hỗ trợ.
- Biên bản, tài liệu, ảnh, kết quả kiểm nghiệm và tài liệu khắc phục phát sinh trong quá trình thẩm định thực tế.

**C. Bộ quy tắc**
- Danh mục thành phần hồ sơ đang áp dụng.
- Danh mục loại cơ sở/nhóm sản phẩm/phạm vi hoạt động.
- Bộ tiêu chí và phương pháp đánh giá theo văn bản, biểu mẫu hiện hành.
- Danh mục căn cứ pháp lý đã xác minh hiệu lực và thời điểm áp dụng.
- Quy trình nội bộ, biểu mẫu và thẩm quyền của tỉnh đã được xác minh.

### 2. Đầu ra dữ liệu có cấu trúc

Mỗi kết quả phải lưu được tối thiểu:
- Mã hồ sơ.
- Mã tài liệu và phiên bản tài liệu.
- Trang/vị trí/trường dữ liệu nguồn.
- Nội dung trích xuất nguyên văn hoặc dữ kiện chuẩn hóa.
- Trạng thái OCR và mức độ cần xác nhận.
- Mã tiêu chí.
- Mã căn cứ pháp lý, điều/khoản/điểm và phiên bản văn bản.
- Quy tắc đã áp dụng.
- Nhận xét do AI đề xuất.
- Kết quả do công chức xác nhận.
- Người thao tác, thời điểm, hành động và nội dung trước/sau khi sửa.

### 3. Quy tắc bảo toàn dữ liệu

- Không ghi đè tệp gốc.
- Không xóa âm thầm trang hoặc tệp không đọc được.
- Lưu riêng bản gốc, bản trích xuất, bản OCR, bản đã xác nhận và bản báo cáo.
- Mọi chỉnh sửa dữ kiện trích xuất phải lưu người sửa, thời gian, giá trị cũ, giá trị mới và lý do.
- Không dùng dữ liệu của hồ sơ này để tự điền sang hồ sơ khác.

---

## V. NĂNG LỰC NGHIỆP VỤ PHẢI ĐƯỢC LẬP TRÌNH

### 1. Năng lực nhận diện thủ tục và phạm vi

Công chức điện tử phải xác định được:
- Hồ sơ có đúng thủ tục 2.001827 hay không.
- Đối tượng có thuộc nhóm cơ sở sản xuất, kinh doanh thực phẩm nông, lâm, thủy sản thuộc phạm vi thủ tục hay không.
- Loại hình, nhóm sản phẩm và công đoạn của cơ sở.
- Cơ quan nào được giao giải quyết và phạm vi phân cấp/ủy quyền nào đang áp dụng.
- Có đủ dữ liệu để chọn bộ tiêu chí thẩm định hay không.

Nếu không xác định được phạm vi, cơ quan có thẩm quyền hoặc loại hình cơ sở thì phải dừng việc kết luận chuyên môn và tạo cảnh báo “CẦN XÁC ĐỊNH PHẠM VI/THẨM QUYỀN”.

### 2. Năng lực đọc và nhận diện tài liệu

- Nhận tệp và lập danh mục.
- Phân biệt PDF có lớp văn bản với PDF scan/ảnh.
- Đọc từng trang, giữ thứ tự trang và số trang.
- Nhận diện loại tài liệu theo danh mục đã cấu hình.
- Trích xuất các trường thông tin có cấu trúc.
- Đánh dấu vùng không đọc được, chữ mờ, thiếu trang, nghiêng, mất góc, dấu giáp lai/chữ ký không rõ.
- Cho phép công chức xem song song ảnh/tệp gốc và nội dung OCR.
- Không tự coi kết quả OCR là dữ liệu đã được xác nhận.

### 3. Năng lực kiểm tra thành phần hồ sơ

Theo danh mục thành phần đang có hiệu lực và áp dụng cho đúng thủ tục:
- Kiểm tra sự hiện diện của từng tài liệu.
- Kiểm tra đúng biểu mẫu/phiên bản biểu mẫu nếu pháp luật yêu cầu.
- Kiểm tra các trường bắt buộc có dữ liệu hay không.
- Kiểm tra sự thống nhất về tên cơ sở, địa chỉ, người đại diện, địa điểm và phạm vi hoạt động.
- Phân biệt “thiếu tài liệu” với “có tài liệu nhưng nội dung chưa đủ”.
- Không tự bổ sung thay người nộp hồ sơ.

### 4. Năng lực thẩm định theo tiêu chí

Với mỗi tiêu chí, phần mềm phải thực hiện theo chuỗi:

**Yêu cầu cần kiểm tra → Căn cứ áp dụng → Dữ kiện cần có → Tài liệu/bằng chứng → Đối chiếu → Kết quả → Nhận xét → Kiến nghị xử lý.**

Mỗi tiêu chí phải xác định:
- Tiêu chí áp dụng hay không áp dụng.
- Điều kiện kích hoạt tiêu chí.
- Căn cứ pháp lý và phiên bản có hiệu lực tại thời điểm xử lý.
- Bằng chứng cần có.
- Bằng chứng đã tìm thấy.
- Bằng chứng còn thiếu.
- Kết quả đối chiếu.
- Người kiểm tra/xác nhận.

Không được thiết kế tiêu chí bằng cách chỉ viết câu hỏi chung cho AI. Tiêu chí phải được cấu trúc thành dữ liệu có thể kiểm thử và truy vết.

### 5. Năng lực đối chiếu chéo

Đối chiếu các trường thông tin giữa:
- Đơn đề nghị và bản thuyết minh.
- Tên, địa chỉ, chủ thể và địa điểm hoạt động.
- Nhóm sản phẩm, công đoạn, quy mô và phạm vi đăng ký.
- Mô tả nhà xưởng, thiết bị, dụng cụ và sơ đồ bố trí.
- Nguồn nước, vệ sinh, kiểm soát côn trùng/động vật gây hại và các nội dung liên quan theo tiêu chí áp dụng.
- Hồ sơ nhân sự, tập huấn/kiến thức ATTP và phân công trách nhiệm nếu thuộc yêu cầu áp dụng.
- Quy trình kiểm soát, truy xuất nguồn gốc, thu hồi và xử lý sản phẩm không bảo đảm an toàn nếu thuộc phạm vi yêu cầu.
- Biên bản thẩm định thực tế, ảnh, kết quả kiểm nghiệm, báo cáo khắc phục và tài liệu liên quan.

Các nhóm ví dụ trên không phải danh mục tiêu chí mặc định áp dụng cho mọi cơ sở. Bộ tiêu chí thực tế phải được cấu hình theo quy định và loại hình cơ sở tương ứng.

### 6. Năng lực phát hiện vấn đề

Phải phát hiện và phân loại được:
- Thiếu tài liệu.
- Thiếu trường thông tin.
- Tài liệu không đọc được.
- Sai biểu mẫu/phiên bản.
- Thông tin không thống nhất.
- Số liệu không khớp.
- Nội dung mô tả không tương thích với phạm vi hoạt động.
- Tài liệu có dấu hiệu bất thường cần kiểm tra.
- Thiếu bằng chứng chứng minh tiêu chí.
- Căn cứ pháp lý không còn hiệu lực hoặc chưa xác định được hiệu lực.
- Trường hợp cần xác minh thực tế hoặc cần chuyên gia/công chức xem xét.

Phần mềm chỉ nêu “dấu hiệu cần xác minh”, không được kết luận tài liệu giả mạo hoặc có hành vi vi phạm nếu không có căn cứ và quy trình xác minh hợp pháp.

---

## VI. QUY TRÌNH THAO TÁC CHUẨN CỦA CÔNG CHỨC ĐIỆN TỬ

Quy trình dưới đây là **luồng công việc nội bộ của phần mềm**. Nó kế thừa quy trình 8 bước đã thiết kế trước đây, không thay thế trình tự TTHC, quy trình nội bộ của tỉnh hoặc nhiệm vụ của đoàn thẩm định thực tế.

### Bước 1. Tiếp nhận và tạo hồ sơ làm việc

**Đầu vào:** thông tin hồ sơ và các tệp được đưa vào hệ thống.

**Thao tác:**
1. Tạo mã hồ sơ làm việc.
2. Ghi nhận mã tiếp nhận chính thức nếu đã có.
3. Ghi nhận cơ quan, thủ tục, loại cơ sở, ngày tiếp nhận và trạng thái hồ sơ.
4. Nhận từng tệp, lưu bản gốc và tạo mã tài liệu.
5. Kiểm tra định dạng, dung lượng, khả năng mở tệp và nguy cơ tệp lỗi.
6. Lập danh mục tài liệu đã nhận.

**Đầu ra:** hồ sơ làm việc và danh mục tệp gốc.

**Điều kiện chuyển bước:** tệp đã được nhận và lập danh mục; tệp lỗi vẫn phải được ghi nhận, không được bỏ qua.

### Bước 2. Nhận diện thủ tục, đối tượng và phạm vi

**Thao tác:**
1. Đọc thông tin hồ sơ.
2. Xác định mã thủ tục.
3. Nhận diện loại cơ sở, nhóm sản phẩm và công đoạn.
4. Đối chiếu phạm vi quản lý và cơ quan giải quyết theo dữ liệu phân cấp/ủy quyền đã xác minh.
5. Chọn bộ tiêu chí tương ứng.
6. Nếu thông tin không đủ hoặc có xung đột về thẩm quyền, lập cảnh báo và chuyển công chức thật.

**Đầu ra:** phiếu xác định phạm vi thẩm định.

**Không được làm:** tự kết luận thẩm quyền chỉ từ địa chỉ hoặc tên cơ quan trong hồ sơ.

### Bước 3. Kiểm tra thành phần hồ sơ

**Thao tác:**
1. Nạp danh mục thành phần hồ sơ đúng phiên bản.
2. Tìm tài liệu tương ứng trong bộ hồ sơ.
3. Kiểm tra sự hiện diện và khả năng đọc.
4. Kiểm tra biểu mẫu, trường thông tin và chữ ký/xác nhận ở mức nhận diện hình thức.
5. Phân loại thiếu tài liệu, sai loại, thiếu thông tin, không đọc được hoặc cần làm rõ.
6. Lập danh sách nội dung cần bổ sung/xác minh để công chức thật xem xét.

**Đầu ra:** bảng kiểm thành phần hồ sơ.

**Lưu ý:** phần mềm không tự gửi yêu cầu bổ sung chính thức và không tự xác lập ngày hồ sơ hợp lệ; các mốc này phải lấy từ hệ thống TTHC hoặc xác nhận của người có trách nhiệm.

### Bước 4. Đọc, trích xuất và xác nhận dữ liệu

**Thao tác:**
1. Đọc từng tệp và từng trang.
2. Chạy trích xuất văn bản/OCR phù hợp.
3. Gắn nội dung trích xuất với số trang và tọa độ/vị trí nếu có.
4. Đánh dấu trường có độ tin cậy thấp hoặc có nhiều khả năng đọc.
5. Hiển thị song song bản gốc và nội dung trích xuất.
6. Yêu cầu công chức xác nhận các trường trọng yếu trước khi dùng làm căn cứ thẩm định.
7. Ghi lại mọi sửa đổi.

**Đầu ra:** dữ liệu hồ sơ đã trích xuất, có trạng thái xác nhận.

**Điều kiện chuyển bước:** dữ kiện trọng yếu phải được xác nhận hoặc đánh dấu rõ là chưa xác nhận; không được âm thầm sử dụng OCR không chắc chắn.

### Bước 5. Đối chiếu pháp luật và tiêu chí chuyên môn

**Thao tác:**
1. Chọn phiên bản quy định áp dụng theo thời điểm và đối tượng.
2. Tách yêu cầu pháp lý thành tiêu chí kiểm tra.
3. Tìm bằng chứng trong tài liệu.
4. Trích dẫn đúng tài liệu, trang/vị trí.
5. So sánh dữ kiện với yêu cầu.
6. Đối chiếu chéo các tài liệu.
7. Phân biệt quy tắc kiểm tra xác định được với nhận xét do AI đề xuất.
8. Ghi rõ trường hợp cần kiểm tra thực tế hoặc cần người có chuyên môn xác minh.

**Đầu ra:** bảng thẩm định từng tiêu chí.

### Bước 6. Phát hiện và phân loại vấn đề

**Thao tác:**
1. Tổng hợp tiêu chí chưa có bằng chứng.
2. Tổng hợp nội dung không phù hợp.
3. Phát hiện thông tin mâu thuẫn giữa các tài liệu.
4. Gắn mức độ ưu tiên kiểm tra theo quy tắc đã được phê duyệt.
5. Xác định tài liệu hoặc hoạt động xác minh cần thiết.
6. Không tự quy đổi thành điểm số tổng thể để thay kết luận.

**Đầu ra:** danh sách thiếu sót, mâu thuẫn và nội dung cần làm rõ.

### Bước 7. Tiếp nhận kết quả thẩm định thực tế và kiểm tra tính nhất quán

**Phạm vi:** chỉ thực hiện khi có biên bản/tài liệu do đoàn thẩm định hoặc người có trách nhiệm lập và đưa vào hồ sơ.

**Thao tác:**
1. Nhận biên bản thẩm định thực tế, tài liệu kèm theo, ảnh, kết quả kiểm nghiệm (nếu có) và báo cáo khắc phục.
2. Kiểm tra khả năng đọc, trang, chữ ký và thông tin nhận diện.
3. Đối chiếu kết quả ghi trong biên bản với tiêu chí tương ứng.
4. Kiểm tra tính nhất quán giữa nhận xét, bằng chứng, kết quả và kiến nghị.
5. Đánh dấu nội dung thiếu căn cứ, mâu thuẫn hoặc cần đoàn thẩm định giải trình.
6. Không sửa nội dung biên bản gốc và không thay đoàn thẩm định xác nhận kết quả thực tế.

**Đầu ra:** bảng rà soát biên bản và bằng chứng thẩm định thực tế.

**Giới hạn:** công chức điện tử không trực tiếp quan sát nhà xưởng, phỏng vấn, lấy mẫu, kiểm nghiệm hoặc xác lập vi phạm.

### Bước 8. Lập dự thảo báo cáo và chuyển công chức thật

**Thao tác:**
1. Tổng hợp thông tin hồ sơ.
2. Tổng hợp thành phần tài liệu.
3. Tổng hợp kết quả từng tiêu chí.
4. Liệt kê thiếu sót, mâu thuẫn, nội dung cần xác minh.
5. Dẫn chiếu căn cứ pháp lý và bằng chứng.
6. Tạo dự thảo báo cáo theo mẫu đã được phê duyệt.
7. Gắn nhãn “DỰ THẢO — DO PHẦN MỀM HỖ TRỢ”.
8. Chuyển công chức thật kiểm tra, sửa, xác nhận và xử lý theo thẩm quyền.
9. Lưu phiên bản trước và sau khi công chức chỉnh sửa.

**Đầu ra:** bộ sản phẩm thẩm định và lịch sử kiểm tra/xác nhận.

---

## VII. HỆ THỐNG TRẠNG THÁI ĐÁNH GIÁ

Không sử dụng một nhãn “ĐẠT/KHÔNG ĐẠT” duy nhất cho mọi tình huống. Mỗi tiêu chí phải có một trạng thái:

| Trạng thái | Ý nghĩa và điều kiện sử dụng |
|---|---|
| PHÙ HỢP TRONG PHẠM VI HỒ SƠ | Bằng chứng tài liệu hiện có thể hiện đáp ứng tiêu chí được kiểm tra; không đồng nghĩa đã xác nhận điều kiện thực tế. |
| CHƯA ĐỦ BẰNG CHỨNG | Thiếu tài liệu, dữ liệu hoặc bằng chứng cần thiết để đánh giá. |
| CHƯA PHÙ HỢP | Bằng chứng đã có cho thấy chưa đáp ứng yêu cầu được viện dẫn. |
| MÂU THUẪN | Có thông tin không thống nhất giữa các tài liệu hoặc giữa tài liệu với biên bản/kết quả liên quan. |
| CẦN LÀM RÕ/XÁC MINH | Cần người có trách nhiệm kiểm tra thêm, giải trình hoặc xác minh thực tế. |
| KHÔNG THUỘC PHẠM VI ÁP DỤNG | Chỉ sử dụng khi điều kiện loại trừ và căn cứ áp dụng đã được xác định rõ. |
| CHƯA ĐÁNH GIÁ | Chưa chạy kiểm tra hoặc chưa có người xác nhận dữ kiện đầu vào. |

### Quy tắc tổng hợp

- Không lấy trung bình điểm để kết luận hồ sơ.
- Không tự chuyển “CHƯA ĐỦ BẰNG CHỨNG” thành “CHƯA PHÙ HỢP”.
- Không tự chuyển “CẦN LÀM RÕ” thành “KHÔNG ĐẠT”.
- Kết quả tổng hợp chỉ là bản tổng hợp trạng thái tiêu chí và kiến nghị hỗ trợ; kết luận chính thức thuộc người/cơ quan có thẩm quyền theo quy định.
- Một tiêu chí được đánh giá “PHÙ HỢP TRONG PHẠM VI HỒ SƠ” không chứng minh toàn bộ cơ sở đã đáp ứng điều kiện thực tế.

---

## VIII. RANH GIỚI GIỮA CÔNG CHỨC ĐIỆN TỬ VÀ CÔNG CHỨC/ĐOÀN THẨM ĐỊNH THẬT

| Công việc | Công chức điện tử | Công chức/đoàn thẩm định thật |
|---|---|---|
| Nhận và lập danh mục tệp trong phần mềm | Thực hiện | Kiểm tra khi cần |
| OCR, trích xuất, phân loại tài liệu | Thực hiện, có cảnh báo | Xác nhận dữ kiện quan trọng |
| Kiểm tra thành phần theo danh mục | Đề xuất kết quả | Xác nhận và xử lý theo quy trình |
| Đối chiếu tiêu chí và căn cứ | Hỗ trợ, dẫn nguồn | Đánh giá và chịu trách nhiệm |
| Đánh giá điều kiện tại cơ sở | Không thực hiện | Đoàn thẩm định thực hiện |
| Phỏng vấn người liên quan | Không thực hiện | Người được giao nhiệm vụ thực hiện |
| Lấy mẫu, niêm phong, kiểm nghiệm | Không thực hiện | Người/đơn vị có thẩm quyền thực hiện |
| Lập và ký biên bản thực tế | Không thực hiện | Đoàn thẩm định lập, ký theo quy định |
| Rà soát tính nhất quán của biên bản | Thực hiện hỗ trợ | Kiểm tra, giải trình, xác nhận |
| Dự thảo báo cáo | Thực hiện | Kiểm tra, sửa, xác nhận |
| Quyết định cấp/từ chối giấy chứng nhận | Không có thẩm quyền | Người/cơ quan có thẩm quyền quyết định |
| Ký số, đóng dấu, phát hành | Không thực hiện | Người có thẩm quyền/cơ quan thực hiện |

---

## IX. QUY TẮC XỬ LÝ TÌNH HUỐNG NGOẠI LỆ

1. **Tệp không mở được:** giữ tệp, báo lỗi, không bỏ qua; yêu cầu công chức xử lý.
2. **PDF scan không có lớp văn bản:** chạy OCR theo trang; hiển thị ảnh gốc và kết quả OCR.
3. **OCR không chắc chắn:** đánh dấu trường chưa xác nhận; không dùng làm căn cứ kết luận cho đến khi được kiểm tra.
4. **Thiếu trang hoặc trang trùng:** cảnh báo và chỉ rõ số trang; không tự sắp xếp lại làm thay đổi bản gốc.
5. **Tài liệu sai loại hoặc không rõ loại:** gắn “CHƯA XÁC ĐỊNH LOẠI TÀI LIỆU”, yêu cầu công chức chọn.
6. **Hai tài liệu có thông tin khác nhau:** tạo một vấn đề mâu thuẫn, dẫn cả hai nguồn; không tự chọn nguồn đúng.
7. **Không xác định được văn bản còn hiệu lực:** dừng kết luận pháp lý ở tiêu chí liên quan và báo cần xác minh nguồn.
8. **Văn bản thay đổi trong thời gian xử lý:** xác định thời điểm phát sinh hồ sơ và quy tắc chuyển tiếp; không tự áp dụng văn bản mới hoặc cũ khi chưa xác định điều khoản hiệu lực.
9. **Không rõ cơ quan có thẩm quyền:** khóa bước kết luận, chuyển công chức xác minh quyết định phân cấp/ủy quyền.
10. **Cơ sở thuộc trường hợp miễn/không thuộc diện cấp giấy (nếu có):** chỉ đưa ra cảnh báo để người có thẩm quyền xem xét; không tự loại hồ sơ nếu chưa có căn cứ và dữ kiện đầy đủ.
11. **Biên bản thực tế thiếu chữ ký hoặc thiếu nội dung:** nêu chính xác phần thiếu; không tự hoàn thiện biên bản.
12. **Kết quả kiểm nghiệm không đạt hoặc có báo cáo khắc phục:** đưa vào luồng xử lý riêng theo quy định; không tự kết luận đã khắc phục đạt.
13. **Dấu hiệu tài liệu bị sửa chữa hoặc bất thường:** ghi nhận dấu hiệu, vị trí và yêu cầu xác minh; không tự kết luận giả mạo.
14. **Hồ sơ vượt phạm vi V1.0:** không cố xử lý bằng bộ tiêu chí gần giống; báo ngoài phạm vi và chuyển người xử lý.

---

## X. CẤU TRÚC DỮ LIỆU NGHIỆP VỤ TỐI THIỂU

Không cần thiết kế nhiều phân hệ. V1.0 cần tối thiểu các thực thể liên kết sau:

1. **HoSo:** mã hồ sơ, thủ tục, cơ sở, cơ quan, thời điểm, trạng thái.
2. **TaiLieu:** tệp gốc, loại tài liệu, số trang, phiên bản, trạng thái đọc.
3. **DuLieuTrichXuat:** trường dữ liệu, giá trị, nguồn trang/vị trí, độ tin cậy, trạng thái xác nhận.
4. **TieuChi:** mã tiêu chí, nội dung yêu cầu, điều kiện áp dụng, phiên bản.
5. **CanCuPhapLy:** văn bản, điều/khoản/điểm, nguồn, hiệu lực, thời gian áp dụng, quan hệ sửa đổi/thay thế.
6. **BangChung:** tài liệu nguồn, trang/vị trí, nội dung chứng minh, loại bằng chứng.
7. **DanhGiaTieuChi:** tiêu chí, trạng thái, nhận xét AI, nhận xét công chức, người xác nhận, thời điểm.
8. **VanDeHoSo:** loại vấn đề, mô tả, nguồn liên quan, mức ưu tiên, hướng xử lý.
9. **BaoCaoThamDinh:** nội dung, phiên bản, trạng thái dự thảo/xác nhận, tệp xuất.
10. **NhatKyXuLy:** người dùng/tác nhân, hành động, thời điểm, dữ liệu trước/sau, lý do.

Các bảng trên là mô hình logic. Tên bảng, kiểu dữ liệu và cách lưu vật lý sẽ được thiết kế ở bước kiến trúc dữ liệu; không mặc định phải tạo mười phân hệ giao diện.

---

## XI. KIỂM SOÁT CHẤT LƯỢNG, CHỐNG SAI LỆCH VÀ CHỐNG GIAN LẬN

### 1. Kiểm soát bằng chứng

- Mọi nhận xét phải có liên kết đến tài liệu và trang/vị trí hoặc có nhãn “chưa có bằng chứng”.
- Không cho phép AI tự tạo số văn bản, điều khoản, số liệu hoặc tên tài liệu.
- Trích dẫn phải mở được nguồn gốc để người kiểm tra xác minh.
- Khi không tìm thấy bằng chứng, hệ thống phải ghi “không tìm thấy trong tài liệu đã nhận”, không ghi “cơ sở không có”.

### 2. Kiểm soát căn cứ pháp lý

Mỗi văn bản trong kho căn cứ phải có:
- Số, ký hiệu, tên văn bản.
- Cơ quan ban hành.
- Ngày ban hành và ngày có hiệu lực.
- Tình trạng hiệu lực tại thời điểm cần áp dụng.
- Văn bản sửa đổi, bổ sung, thay thế, bãi bỏ hoặc hợp nhất.
- Điều/khoản/điểm được dùng.
- Nguồn công bố/nguồn chính thức.
- Ngày cập nhật và người xác minh.

Văn bản hợp nhất là công cụ thuận tiện để đọc nội dung đã hợp nhất; hệ thống vẫn phải giữ thông tin về văn bản gốc và các văn bản sửa đổi, hiệu lực và thời điểm áp dụng.

### 3. Kiểm soát AI

- Tách dữ kiện trích xuất, suy luận AI, kết quả quy tắc và kết luận công chức.
- Không cho mô hình tự sửa nội dung tệp gốc.
- Không cho mô hình tự thay đổi tiêu chí hoặc căn cứ pháp lý.
- Ghi nhận phiên bản mô hình/prompt/quy tắc đã sử dụng khi tạo kết quả.
- Nếu AI và quy tắc xác định cho kết quả khác nhau, gắn cờ xung đột để công chức xem xét.
- Không sử dụng điểm tin cậy của mô hình như bằng chứng pháp lý.

### 4. Kiểm soát người dùng và nhật ký

- Chỉ người dùng được xác thực và được cấp quyền mới được mở hồ sơ.
- Phân quyền tối thiểu theo nhu cầu xử lý; không dùng quyền quản trị hệ thống để thay thế quyền nghiệp vụ.
- Ghi nhật ký xem, tải, sửa, xác nhận, xuất báo cáo và thay đổi căn cứ/quy tắc.
- Bảo vệ tệp và dữ liệu hồ sơ; không để lộ qua đường dẫn công khai hoặc API không xác thực.
- Không cho người dùng sửa nhật ký lịch sử bằng giao diện nghiệp vụ thông thường.

---

## XII. TIÊU CHUẨN NGHIỆM THU VỊ TRÍ ĐIỆN TỬ V1.0

Một phiên bản chỉ được coi là hoàn thành nhiệm vụ cốt lõi khi đáp ứng các nhóm kiểm thử sau:

### A. Tiếp nhận và bảo toàn
- Tạo được một hồ sơ làm việc.
- Nhận được nhiều tệp trong cùng hồ sơ.
- Giữ nguyên tệp gốc và thứ tự trang.
- Phát hiện tệp lỗi, thiếu trang hoặc không đọc được.

### B. Đọc và trích xuất
- Đọc được tài liệu văn bản và tài liệu scan thuộc định dạng hỗ trợ.
- Hiển thị được nội dung trích xuất kèm nguồn trang/vị trí.
- Có cơ chế xác nhận OCR cho dữ kiện quan trọng.
- Không tự điền dữ liệu còn thiếu.

### C. Kiểm tra và thẩm định
- Chọn đúng danh mục thành phần và bộ tiêu chí theo thủ tục/phạm vi đã cấu hình.
- Mỗi tiêu chí có căn cứ, bằng chứng, trạng thái và nhận xét.
- Phát hiện được mâu thuẫn được cài đặt trong bộ hồ sơ kiểm thử.
- Phân biệt được thiếu bằng chứng, chưa phù hợp và cần xác minh.
- Không kết luận điều kiện thực tế từ giấy tờ đơn thuần.

### D. Báo cáo
- Sinh đủ năm sản phẩm đầu ra tại Mục III.
- Báo cáo dẫn chiếu được tài liệu, trang, tiêu chí và căn cứ.
- Có nhãn dự thảo và vị trí công chức thật kiểm tra/xác nhận.
- Có thể sửa dự thảo nhưng vẫn giữ lịch sử phiên bản.

### E. An toàn và giới hạn thẩm quyền
- Người không có quyền không truy cập được hồ sơ.
- API xử lý hồ sơ được xác thực và kiểm tra quyền.
- Nhật ký thao tác được lưu.
- Không có chức năng AI tự cấp/từ chối giấy chứng nhận, ký hoặc phát hành văn bản chính thức.

### Bộ hồ sơ kiểm thử bắt buộc

Tối thiểu phải có các tình huống:
1. Hồ sơ đầy đủ, tài liệu đọc rõ.
2. Thiếu một thành phần.
3. Có tài liệu nhưng thiếu trường thông tin quan trọng.
4. Hai tài liệu mâu thuẫn tên/địa chỉ/phạm vi hoạt động.
5. PDF scan mờ hoặc OCR đọc sai.
6. Thiếu trang hoặc tài liệu bị lỗi.
7. Căn cứ pháp lý không xác định được hiệu lực.
8. Biên bản thẩm định thực tế có nội dung không thống nhất với bằng chứng.
9. Có báo cáo khắc phục nhưng chưa đủ bằng chứng xác nhận.
10. Hồ sơ ngoài phạm vi hoặc không rõ thẩm quyền.

Không nghiệm thu chỉ bằng một bản demo có dữ liệu mẫu đẹp. Phải kiểm thử cả tình huống lỗi và tình huống hệ thống buộc phải từ chối kết luận.

---

## XIII. CĂN CỨ VÀ CẤU HÌNH PHÁP LÝ BAN ĐẦU

### 1. Nguồn pháp lý đã nhận diện

Bộ căn cứ ban đầu cần quản lý gồm:
- Luật An toàn thực phẩm số 55/2010/QH12.
- Nghị định số 15/2018/NĐ-CP.
- Thông tư số 38/2018/TT-BNNPTNT và các văn bản sửa đổi, bổ sung.
- Thông tư số 17/2024/TT-BNNPTNT.
- Thông tư số 17/2025/TT-BNNMT về phân cấp quản lý nhà nước trong lĩnh vực quản lý chất lượng nông lâm sản và thủy sản.
- Thông tư số 22/2026/TT-BNNMT.
- Văn bản hợp nhất số 88/2026/VBHN-TT-BNNMT ngày 21/09/2026.
- Quyết định số 1908/QĐ-BNNMT ngày 25/05/2026 công bố TTHC được sửa đổi, bổ sung trong lĩnh vực quản lý chất lượng nông lâm sản và thủy sản.
- Quyết định công bố TTHC, quy trình nội bộ và văn bản phân công/ủy quyền hiện hành của UBND tỉnh Phú Thọ.

Danh sách này là danh mục khởi tạo, không phải tuyên bố rằng mọi điều khoản trong mọi văn bản đều còn hiệu lực hoặc đều áp dụng cho mọi hồ sơ. Trước khi đưa vào bộ máy quy tắc phải xác minh toàn văn, hiệu lực, điều khoản sửa đổi và phạm vi áp dụng.

### 2. Thông tin thủ tục cần cấu hình

Theo nội dung thủ tục 2.001827 được công bố tại Quyết định 1908/QĐ-BNNMT:
- Hồ sơ gồm đơn đề nghị cấp giấy chứng nhận theo mẫu tại Phụ lục I Thông tư 17/2025/TT-BNNMT và bản thuyết minh về cơ sở vật chất, trang thiết bị, dụng cụ theo mẫu tại Phụ lục II Thông tư này.
- Thời hạn giải quyết được công bố là 15 ngày kể từ ngày nhận đủ hồ sơ hợp lệ.
- Quy trình có bước thẩm định thực tế tại cơ sở, đánh giá hồ sơ/tài liệu lưu, điều kiện thực tế, phỏng vấn và lấy mẫu nếu cần.
- Kết quả thực hiện TTHC và việc cấp giấy chứng nhận thuộc cơ quan/người có thẩm quyền.
- Mức phí được nêu trong thủ tục công bố là 700.000 đồng/cơ sở; khi vận hành phải xác minh mức phí và quy định thu hiện hành tại thời điểm thực hiện.

Các thông tin trên phải được cấu hình từ nguồn chính thức và quy trình địa phương đang áp dụng. Không hard-code thời hạn, phí, cơ quan giải quyết hoặc quy trình tỉnh vào mã nguồn nếu chúng có thể thay đổi.

### 3. Phân biệt quy trình TTHC và luồng nội bộ phần mềm

- Quy trình TTHC/quy trình nội bộ của tỉnh là trình tự pháp lý, phân công trách nhiệm và thời hạn giải quyết chính thức.
- Luồng 8 bước tại Mục VI là trình tự thao tác của tác nhân phần mềm để hỗ trợ công chức.
- Hai luồng phải được ánh xạ với nhau nhưng không được đánh đồng.
- Hệ thống phải lấy mốc thời gian chính thức từ hồ sơ TTHC và quy trình địa phương; không tự tính ngày hợp lệ chỉ dựa vào ngày tệp được tải lên.
- Trước khi triển khai tại Phú Thọ, phải xác minh quyết định công bố TTHC, quy trình nội bộ, cơ quan được giao thực hiện, phân cấp/ủy quyền và biểu mẫu đang có hiệu lực của tỉnh.

### 4. Nguồn tham khảo để cập nhật

- Quyết định 1908/QĐ-BNNMT — bản công bố TTHC: https://cdn.haiphong.gov.vn/gov-hpg/5892/tintuc/2026/5/qd-1908-ngay-25.5.2026-bnnmt-cong-bo-tthc-sua-doi-bo-sung-lvuc-qlclnlts639154274392400522.pdf
- Cổng Dịch vụ công quốc gia, mã thủ tục 2.001827: https://dichvucong.gov.vn/p/home/dvc-tthc-thu-tuc-hanh-chinh-chi-tiet.html?ma_thu_tuc=6359
- Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT: https://thuvienphapluat.vn/van-ban/the-thao-y-te/van-ban-hop-nhat-88-2026-vbhn-tt-bnnmt-thong-tu-huong-dan-chung-nhan-co-so-an-toan-thuc-pham-726224.aspx

---

## XIV. KẾ HOẠCH CHUYỂN BẢN MÔ TẢ THÀNH PHẦN MỀM

Không phát triển dàn trải. Thứ tự triển khai:

1. **Chốt quy trình và căn cứ:** xác minh bộ văn bản, biểu mẫu, tiêu chí, quy trình nội bộ và thẩm quyền áp dụng tại Phú Thọ.
2. **Chuẩn hóa danh mục hồ sơ:** xác định từng tài liệu, trường thông tin và quy tắc kiểm tra.
3. **Chuẩn hóa bộ tiêu chí:** mỗi tiêu chí có căn cứ, điều kiện áp dụng, bằng chứng, quy tắc đánh giá và trạng thái.
4. **Chuẩn hóa dữ liệu:** Hồ sơ → Tài liệu → Dữ liệu trích xuất → Tiêu chí → Bằng chứng → Đánh giá → Vấn đề → Báo cáo.
5. **Hoàn thiện một luồng giao diện:** tạo hồ sơ, tải tài liệu, kiểm tra, thẩm định, xem vấn đề, lập báo cáo.
6. **Hoàn thiện bộ máy xử lý:** OCR, phân loại, quy tắc xác định, AI hỗ trợ nhận xét, đối chiếu chéo và lưu vết.
7. **Hoàn thiện báo cáo Word:** theo mẫu được cơ quan phê duyệt và quy định thể thức văn bản áp dụng.
8. **Kiểm thử bằng bộ hồ sơ có lỗi:** chỉ nghiệm thu khi hệ thống xử lý đúng cả trường hợp thiếu, sai, mâu thuẫn, không đọc được và chưa đủ căn cứ.

Không mở thêm chatbot độc lập, phân hệ quản lý nhiều cấp hoặc chức năng không trực tiếp giúp hoàn thành nhiệm vụ thẩm định hồ sơ.

---

## XV. KẾT LUẬN THIẾT KẾ

Công chức điện tử V1.0 là một tác nhân phần mềm chuyên trách công việc thẩm định hồ sơ ATTP, được xây dựng từ nhiệm vụ và quy trình đã chuẩn hóa.

Sản phẩm không được đánh giá bằng số lượng tính năng hoặc mức độ “thông minh” khi trò chuyện. Sản phẩm chỉ được coi là có giá trị khi có thể xử lý một bộ hồ sơ thực tế theo đúng quy trình, chỉ ra được từng bằng chứng, căn cứ, thiếu sót và mâu thuẫn, tạo ra bộ sản phẩm thẩm định có thể kiểm tra và truy vết, đồng thời biết dừng đúng lúc để chuyển công chức thật xử lý.

**Nguyên tắc cuối cùng: Công chức điện tử làm phần việc có thể chuẩn hóa và kiểm chứng; công chức thật thực hiện hoạt động cần thẩm quyền, quan sát thực tế, đánh giá chuyên môn và quyết định hành chính.**

---

## XVI. LỊCH SỬ VÀ PHẠM VI TÀI LIỆU

Tài liệu này kế thừa:
- Định hướng V1.0: một công chức điện tử thẩm định hồ sơ ATTP.
- Quy trình nghiệp vụ 8 bước đã thống nhất.
- Mô hình chuỗi bằng chứng: yêu cầu/tiêu chí → dữ kiện → bằng chứng → quy tắc → đánh giá.
- Năm sản phẩm đầu ra của công chức điện tử.
- Tài liệu rà soát phạm vi V1.0 tại `docs/product/ATTP-V1-scope-fit-gap-review.md`.

Tài liệu này bổ sung bản mô tả vị trí sản phẩm, năng lực, ranh giới trách nhiệm, thao tác, ngoại lệ, dữ liệu, kiểm soát và nghiệm thu. Tài liệu không tự sửa mã nguồn, cơ sở dữ liệu, chính sách bảo mật, cấu hình triển khai hoặc quy trình hành chính của cơ quan.
