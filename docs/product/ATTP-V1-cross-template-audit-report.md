# BÁO CÁO KIỂM TOÁN CHÉO 14 BỘ TIÊU CHÍ THẨM ĐỊNH ATTP — V1.0

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày kiểm toán: 30/11/2026
- Phạm vi: 14 tài liệu đặc tả BB1.1–BB1.6 và BB2.1–BB2.8
- Phương pháp: fetch trực tiếp từng tệp trên nhánh; kiểm đếm mã tiêu chí/test/SOP; đối chiếu số nhóm với bảng ma trận; rà soát cấu trúc điều hướng, giới hạn AI và căn cứ TTHC.
- Trạng thái: Báo cáo kiểm toán tĩnh tài liệu; không phải ý kiến pháp lý cuối cùng, không phải phê duyệt cấu hình chạy thật.

## 1. Kết luận điều hành

Đã xác nhận **14/14 tệp đặc tả tồn tại** trên nhánh review. Các bộ tiêu chí có tổng cộng **1.407 mã tiêu chí nguyên tử duy nhất**, **755 mã tình huống kiểm thử** và **206 mã bước SOP được định danh**. Ba tài liệu BB1.1, BB1.2 và BB1.3 có luồng thao tác nhưng chưa chuẩn hóa thành mã SOP riêng; do đó 206 là tổng số mã SOP hiện diện, không phải tổng số bước thao tác trong toàn bộ 14 tài liệu.

Kết quả kiểm tra tĩnh:
- Số nhóm của từng bộ tiêu chí khớp số nhóm ghi trong bảng đối chiếu 13 mẫu và danh mục 14 mẫu.
- Không phát hiện mã tiêu chí trùng trong cùng bộ sau khi loại các lần nhắc lại mã ở phần diễn giải; không phát hiện khoảng trống số thứ tự trong từng nhóm.
- Mã tình huống kiểm thử liên tục từ T01 đến mã cuối được khai báo ở cả 14 bộ.
- Các bộ BB1.4–BB2.8 có mã SOP liên tục; BB1.1–BB1.3 chưa có mã SOP độc lập.
- Các tài liệu đều được đánh dấu dự thảo/chưa phê duyệt cấu hình; không có cơ sở để đưa thẳng vào vận hành chính thức.

**Kết luận:** đủ cơ sở chuyển sang vòng chuẩn hóa và rà soát chuyên môn/pháp lý có trọng điểm; chưa đủ cơ sở bật cấu hình tự động hoặc lập trình bộ máy kết luận.

## 2. Bảng kiểm kê 14 bộ

| Mẫu | Nhóm theo mẫu | Tiêu chí nguyên tử | Kiểm thử | SOP có mã | Kết quả cấu trúc |
|---|---:|---:|---:|---:|---|
| BB1.1 | 10 | 62 | 20 | Chưa mã hóa | Đủ nhóm; cần chuẩn hóa SOP |
| BB1.2 | 10 | 72 | 24 | Chưa mã hóa | Đủ nhóm; cần chuẩn hóa SOP |
| BB1.3 | 8 | 67 | 28 | Chưa mã hóa | Đủ nhóm; cần chuẩn hóa SOP |
| BB1.4 | 8 | 87 | 32 | 15 | Đủ nhóm; mã liên tục |
| BB1.5 | 10 | 100 | 40 | 15 | Đủ nhóm; mã liên tục |
| BB1.6 | 8 | 113 | 50 | 16 | Đủ nhóm; mã liên tục |
| BB2.1 | 10 | 164 | 68 | 19 | Đủ nhóm; mã liên tục |
| BB2.2 | 10 | 150 | 75 | 20 | Đủ nhóm; mã liên tục |
| BB2.3 | 10 | 137 | 80 | 24 | Đủ nhóm; mã liên tục |
| BB2.4 | 8 | 130 | 88 | 25 | Đủ nhóm; mã liên tục |
| BB2.5 | 8 | 104 | 80 | 23 | Đủ nhóm; mã liên tục |
| BB2.6 | 6 | 89 | 60 | 18 | Đủ nhóm; mã liên tục |
| BB2.7 | 4 | 61 | 55 | 15 | Đủ nhóm; mã liên tục |
| BB2.8 | 6 | 71 | 55 | 16 | Đủ nhóm; mã liên tục |
| **Tổng** | **116** | **1.407** | **755** | **206 mã** | **14/14 tệp** |

Số tiêu chí là số mã định danh BBxx-GG-CC duy nhất trong từng tệp, không phải số nhóm hay số dòng đề mục. Số SOP là số mã SOPxx-NN được tìm thấy. Các mã được nhắc lại trong đoạn giải thích không tính thành tiêu chí mới.

## 3. Kết quả kiểm tra cấu trúc

### 3.1. Số nhóm

Số nhóm từng bộ khớp bảng ma trận:
- BB1.1: 10; BB1.2: 10; BB1.3: 8; BB1.4: 8; BB1.5: 10; BB1.6: 8.
- BB2.1: 10; BB2.2: 10; BB2.3: 10; BB2.4: 8; BB2.5: 8; BB2.6: 6; BB2.7: 4; BB2.8: 6.

Việc khớp số nhóm mới xác nhận tính nhất quán cấu trúc với bảng ma trận; chưa chứng minh từng tiêu chí đã trùng khớp nguyên văn với từng dòng của biểu mẫu/hướng dẫn chính thức.

### 3.2. Mã tiêu chí và kiểm thử

- Không phát hiện mã tiêu chí trùng trong cùng một bộ.
- Không phát hiện khoảng trống số thứ tự tiêu chí trong từng nhóm.
- Các mã kiểm thử từ T01 đến T20/T24/T28/T32/T40/T50/T68/T75/T80/T88/T80/T60/T55/T55 liên tục theo số lượng tương ứng trong bảng.
- BB2.1 có các mã tiêu chí được nhắc lại ở đoạn giải thích ranh giới nghiệp vụ (ví dụ nhắc các mã tiêu chí kiểm tra thú y và dấu/tem); đây là tham chiếu đến tiêu chí đã có, không phải tiêu chí trùng trong bảng. Khi xuất dữ liệu cấu hình phải chỉ nạp mỗi mã một lần.

### 3.3. SOP

BB1.1, BB1.2, BB1.3 có mục “Luồng thao tác” hoặc nội dung trình tự xử lý nhưng chưa có mã SOP và bảng SOP độc lập. Cần chuẩn hóa để người dùng có thể truy vết nhiệm vụ → bước → đầu vào → thao tác → điều kiện dừng → sản phẩm đầu ra → người xác nhận.

BB1.4–BB2.8 đã có mã SOP liên tục; vẫn cần rà soát tính tương thích với 14 nhiệm vụ NV-01..NV-14 dùng chung, tránh mỗi mẫu tạo một quy trình riêng mâu thuẫn với SOP lõi.

## 4. Phát hiện cần xử lý

### AUD-01 — Chuẩn hóa SOP cho BB1.1, BB1.2, BB1.3

- Mức độ: Trung bình; cần xử lý trước khi thiết kế cấu hình.
- Hiện trạng: có luồng thao tác nhưng chưa có mã SOP độc lập, trong khi 11 bộ còn lại đã có.
- Rủi ro: khó lập ma trận truy vết và kiểm thử thống nhất; người phát triển có thể hiểu các bước theo cách khác nhau.
- Khắc phục: tạo SOP mã BB11-SOP-01... hoặc thống nhất định dạng SOP11-01...; tương tự BB12 và BB13. Mỗi bước phải có đầu vào, người thực hiện, thao tác, quy tắc, điều kiện dừng, đầu ra, nhật ký và test liên quan.

### AUD-02 — Kiểm tra lại nguyên văn từng tiêu chí với biểu mẫu chính thức

- Mức độ: Cao; là điều kiện trước khi phê duyệt bộ quy tắc.
- Hiện trạng: đã kiểm tra số nhóm, mã và cấu trúc; chưa thực hiện đối chiếu từng dòng của 14 mẫu và phần hướng dẫn với bản Công báo/PDF gốc trong cùng một bảng line-by-line.
- Rủi ro: tiêu chí phân rã có thể thiếu ý, thêm yêu cầu ngoài mẫu, gộp hai yêu cầu khác nhau hoặc diễn giải không đúng phạm vi.
- Khắc phục: lập bảng đối chiếu cho từng mẫu gồm: số thứ tự dòng mẫu gốc, nguyên văn, tiêu chí nguyên tử tương ứng, phần hướng dẫn, bằng chứng, cách đánh giá, điều kiện không áp dụng, người xác nhận. Không dùng số lượng tiêu chí nguyên tử để thay thế số chỉ tiêu chính thức.

### AUD-03 — Khóa căn cứ kỹ thuật theo sản phẩm, công đoạn và thời điểm

- Mức độ: Cao.
- Hiện trạng: nhiều tài liệu đã có cảnh báo không hardcode ngưỡng chung, nhưng các mục pháp lý cần khóa vẫn là danh sách việc phải xác minh, không phải thư viện QCVN/TCVN đã được duyệt.
- Rủi ro: sai ngưỡng nước, vi sinh, hóa học, nhiệt độ, phụ gia, thuốc thú y, thời gian lưu hồ sơ hoặc tiêu chuẩn áp dụng.
- Khắc phục: lập sổ đăng ký căn cứ với mã văn bản, điều/khoản/phụ lục, cơ quan ban hành, nguồn chính thức, ngày hiệu lực, ngày hết hiệu lực, điều khoản chuyển tiếp, sản phẩm/công đoạn/phạm vi, tiêu chí được dẫn chiếu và người duyệt.

### AUD-04 — Xử lý mâu thuẫn dữ liệu thành phần hồ sơ TTHC 2.001827

- Mức độ: Rất cao; chặn cấu hình tiếp nhận hồ sơ cho đến khi được cơ quan có thẩm quyền xác nhận.
- Hiện trạng: Thông tư 22/2026/TT-BNNMT sửa thành phần hồ sơ theo hướng 02 thành phần: đơn đề nghị và bản thuyết minh cơ sở vật chất, trang thiết bị, dụng cụ; Quyết định 1908/QĐ-BNNMT ngày 25/05/2026 công bố TTHC. Tuy nhiên trang chi tiết TTHC trên Cổng Dịch vụ công Quốc gia tại thời điểm kiểm tra vẫn hiển thị 05 thành phần, gồm cả đăng ký kinh doanh, giấy sức khỏe và giấy tập huấn.
- Rủi ro: phần mềm yêu cầu sai thành phần, từ chối/đề nghị bổ sung sai hoặc gây thêm giấy tờ ngoài quy định.
- Khắc phục: không tự chọn một danh sách chỉ dựa vào giao diện cổng. Đối chiếu bản ký chính thức TT22, QĐ1908, văn bản hợp nhất và công bố TTHC/quy trình địa phương hiện hành; gửi yêu cầu xác nhận bằng văn bản đến cơ quan đầu mối quản lý TTHC nếu dữ liệu công khai chưa đồng bộ. Cấu hình phải có ngày hiệu lực và phiên bản.

### AUD-05 — Xác minh thẩm quyền và quy trình nội bộ tỉnh Phú Thọ

- Mức độ: Rất cao; chặn triển khai thật tại địa phương.
- Hiện trạng: các bộ tiêu chí đều nhắc phải xác minh cơ quan có thẩm quyền, nhưng chưa có quyết định địa phương được khóa làm nguồn cấu hình chung.
- Rủi ro: xác định sai cơ quan tiếp nhận, cơ quan thẩm quyền, đoàn thẩm định, người ký hoặc thời hạn.
- Khắc phục: thu thập quyết định phân cấp/giao nhiệm vụ mới nhất của UBND tỉnh Phú Thọ, quy trình nội bộ TTHC 2.001827, quyết định công bố TTHC địa phương, phân công/ủy quyền và văn bản sửa đổi/thay thế; xác nhận hiệu lực tại ngày tiếp nhận và ngày thẩm định.

### AUD-06 — Chuẩn hóa điều hướng cơ sở đa hoạt động/đa địa điểm

- Mức độ: Cao.
- Hiện trạng: router đã có 20 tình huống và nguyên tắc không định tuyến chỉ theo tên đăng ký; một số trường hợp nhiều công đoạn/mẫu vẫn dừng để công chức xác nhận.
- Rủi ro: gán một mẫu cho toàn bộ cơ sở, bỏ sót công đoạn, đánh giá trùng hoặc áp đồng thời mẫu không đúng.
- Khắc phục: bổ sung ma trận quyết định theo chủ thể × địa điểm × hoạt động × công đoạn × sản phẩm × dịch vụ thuê ngoài × trường hợp loại trừ; đầu ra cho phép nhiều mẫu ứng viên nhưng phải chỉ rõ phạm vi từng mẫu, không tự kích hoạt song song.

### AUD-07 — Chuẩn hóa trường dữ liệu và truy vết bằng chứng

- Mức độ: Cao.
- Hiện trạng: các bộ có cấu trúc dữ liệu logic khác nhau; chưa có từ điển dữ liệu chung được phê duyệt.
- Rủi ro: một khái niệm có nhiều tên/mã, bằng chứng không thống nhất, không truy được từ báo cáo về tài liệu/trang/ảnh/biên bản/tiêu chí.
- Khắc phục: lập từ điển dữ liệu chung, mô hình liên kết hồ sơ–địa điểm–hoạt động–sản phẩm/lô–tiêu chí–căn cứ–bằng chứng–nhận xét–người xác nhận–báo cáo; chỉ đề xuất schema sau khi rà soát các bảng hiện có.

## 5. Kiểm tra pháp lý TTHC và giới hạn nguồn

Các nguồn đã kiểm tra:
1. VBHN 88/2026/VBHN-TT-BNNMT ngày 21/09/2026, hợp nhất Thông tư 38/2018, 17/2024, 17/2025 và 22/2026: https://vanban.chinhphu.vn/?docid=219564&pageid=27160
2. Thông tư 22/2026/TT-BNNMT, bản PDF được đăng trên cổng cơ quan chuyên ngành: https://qldd.mae.gov.vn/noidung/Lists/VBQPPL/Attachments/207/22-2026-TT-BNNMT.pdf
3. Quyết định 1908/QĐ-BNNMT ngày 25/05/2026 công bố TTHC: cần đối chiếu bản ký chính thức và phụ lục TTHC.
4. Trang chi tiết TTHC 2.001827 trên Cổng Dịch vụ công Quốc gia: https://vpcp.dichvucong.gov.vn/p/home/dvc-chi-tiet-thu-tuc-hanh-chinh.html?ma_thu_tuc=2.001827

**Giới hạn xác minh:** trang Dịch vụ công Quốc gia hiện hiển thị 05 thành phần hồ sơ, không khớp nội dung sửa đổi 02 thành phần nêu tại TT22/2026 và nội dung công bố TTHC cần đối chiếu theo QĐ1908. Báo cáo này ghi nhận mâu thuẫn nguồn công khai, không tự tuyên bố hệ thống cổng đã được cập nhật hoặc xác định văn bản nào có hiệu lực cao hơn. Cần xác minh bản ký và cơ quan công bố/quản trị dữ liệu TTHC trước khi cấu hình.

Điều 2 VBHN 88/2026 liệt kê các trường hợp loại trừ đối tượng chứng nhận như sản xuất ban đầu nhỏ lẻ, hoạt động không có địa điểm cố định, sơ chế nhỏ lẻ, kinh doanh nhỏ lẻ, kinh doanh thực phẩm bao gói sẵn và cơ sở có chứng nhận hệ thống thuộc danh mục còn hiệu lực. Mỗi trường hợp phải được xác minh đúng điều kiện, chủ thể, địa điểm, sản phẩm, phạm vi và hiệu lực; không suy ra miễn mọi nghĩa vụ ATTP.

## 6. Các nguyên tắc bắt buộc giữ nguyên

- AI không kết luận chính thức Đạt/Không đạt, không cấp/từ chối giấy, không ký hoặc phát hành văn bản hành chính.
- Mỗi nhận xét phải gắn bằng chứng hoặc nêu rõ chưa có bằng chứng.
- Không coi ảnh do cơ sở cung cấp là quan sát trực tiếp nếu không xác định nguồn, thời điểm và địa điểm.
- Không tự quyết định lấy mẫu, chỉ tiêu phân tích, thời hạn khắc phục hoặc kết luận kết quả kiểm nghiệm.
- Không hardcode một bộ QCVN/TCVN cho mọi sản phẩm/công đoạn.
- Không tự động coi giấy đăng ký kinh doanh, giấy sức khỏe, giấy tập huấn trong mẫu cũ là thành phần hồ sơ TTHC hiện hành.
- Không tự động kết luận trường hợp loại trừ chỉ từ tên cơ sở hoặc lời khai.
- Bảo toàn tệp gốc, lịch sử phiên bản, người thực hiện và thời điểm xác nhận.

## 7. Lộ trình khắc phục đề xuất

| Thứ tự | Công việc | Sản phẩm bắt buộc | Điều kiện hoàn tất |
|---|---|---|---|
| 1 | Chuẩn hóa SOP BB1.1–BB1.3 | 3 bảng SOP có mã | Truy vết đủ đầu vào, thao tác, dừng, đầu ra, người xác nhận |
| 2 | Đối chiếu nguyên văn 14 mẫu | 14 bảng line-by-line | Không thiếu/nhầm/diễn giải thêm yêu cầu ngoài căn cứ |
| 3 | Khóa căn cứ pháp lý/kỹ thuật | Sổ đăng ký văn bản và phiên bản | Mỗi căn cứ có nguồn chính thức, hiệu lực, phạm vi, người duyệt |
| 4 | Xử lý mâu thuẫn TTHC 2.001827 | Phiếu xác minh pháp lý/TTHC | Có văn bản hoặc xác nhận chính thức từ đầu mối có thẩm quyền |
| 5 | Khóa thẩm quyền Phú Thọ | Bộ quyết định và quy trình nội bộ | Đúng cơ quan, người, địa bàn và ngày hiệu lực |
| 6 | Hoàn thiện router | Ma trận định tuyến và test mở rộng | Không gán sai mẫu trong ca đa hoạt động/đa địa điểm |
| 7 | Từ điển dữ liệu và mô hình bằng chứng | Data dictionary, mapping | Tích hợp vào dữ liệu hiện có, không tạo bảng trùng |
| 8 | Kiểm thử tổng thể | Bộ test liên mẫu và biên bản kết quả | Đạt test chức năng, pháp lý, an toàn, truy vết và phân quyền |
| 9 | Phê duyệt cấu hình | Quyết định/biên bản phê duyệt phiên bản | Người có thẩm quyền phê duyệt trước khi lập trình/bật chạy |

## 8. Giới hạn thay đổi trong đợt kiểm toán

Đợt này chỉ đọc và kiểm đếm tài liệu trên nhánh review, đồng thời tạo báo cáo kiểm toán. Không:
- Sửa mã nguồn hoặc API;
- Tạo/sửa schema, migration, bảng hoặc dữ liệu Supabase;
- Thay đổi RLS, RPC, Storage hoặc secrets;
- Thay đổi Vercel, biến môi trường hoặc Production;
- Merge nhánh hoặc phát hành cấu hình nghiệp vụ.

## 9. Kết luận

Bộ tài liệu đã đạt mức **đủ độ phủ 14 mẫu và đủ cấu trúc sơ bộ để bước vào chuẩn hóa**, nhưng chưa đạt mức **được phê duyệt làm cấu hình pháp lý có thể chạy tự động**. Hai điểm chặn quan trọng nhất là đối chiếu nguyên văn mẫu/hướng dẫn và khóa căn cứ TTHC/thẩm quyền địa phương. Tiếp theo cần xử lý AUD-01 đến AUD-07 theo thứ tự ưu tiên; không chuyển sang code/schema trước khi hoàn tất các cổng phê duyệt này.


## PHỤ LỤC CẬP NHẬT 30/11/2026 — KẾT QUẢ XỬ LÝ AUD-04 VÀ AUD-05

Sau khi kiểm tra bổ sung văn bản cấp Bộ và Công báo tỉnh Phú Thọ, đã lập phiếu chuyên đề:
`docs/product/ATTP-V1-TTHC-2.001827-legal-and-authority-lock.md`.

Kết quả cập nhật:
- **AUD-04:** Đã xác định quy định thành phần hồ sơ theo khoản 1 Điều 4 Thông tư 22/2026/TT-BNNMT và Quyết định 1908/QĐ-BNNMT là 02 thành phần, 01 bộ. Cổng DVC quốc gia vẫn hiển thị 05 mục; xác định đây là sai khác dữ liệu công khai cần cơ quan quản trị đồng bộ, không phải căn cứ để phần mềm yêu cầu thêm giấy tờ. Trạng thái: căn cứ pháp lý đã làm rõ; việc cập nhật dữ liệu Cổng DVC còn chờ cơ quan có thẩm quyền.
- **AUD-05:** Đã tìm thấy Quyết định 1046/QĐ-UBND ngày 18/09/2025, phân tuyến ủy quyền cho Giám đốc Sở hoặc Chủ tịch UBND xã/phường theo nhóm giấy tờ đăng ký và cơ quan cấp; thời hạn ủy quyền đến hết 28/02/2027. Đã tìm thấy Quyết định 1091/QĐ-UBND ngày 22/09/2025 với quy trình nội bộ hai tuyến, tổng thời hạn 15 ngày. Trạng thái: có căn cứ phân tuyến và quy trình nền; còn phải xác minh quy trình điện tử hiện hành, văn bản phân công nội bộ và mọi sửa đổi sau TT22/2026.
- Quyết định 2133/QĐ-UBND năm 2026 chỉ liệt kê thủ tục kiểm tra thực phẩm nhập khẩu 1.003814 và 2.001604, không phải quy trình thay thế cho TTHC 2.001827.

**Điều chỉnh ưu tiên:** AUD-04/AUD-05 không còn là “chưa tìm thấy căn cứ”; chuyển thành “đã xác định căn cứ nền, còn điểm đồng bộ/xác nhận thực thi”. Không được coi hai vấn đề này đã đóng hoàn toàn cho tới khi kiểm tra quy trình điện tử và phân công thực tế của tỉnh.

Chi tiết và nguồn được ghi tại phiếu chuyên đề nói trên. Không có thay đổi mã nguồn, schema, Supabase, Vercel hoặc Production.


## Cập nhật kiểm toán chuyên sâu BB1.2 – 01/12/2026

Đã hoàn thành đối chiếu mẫu BB1.2 và hướng dẫn chính thức với toàn bộ 72 tiêu chí nguyên tử trong `ATTP-V1-BB1.2-programmable-criteria.md`.

- Tài liệu chi tiết: `docs/product/ATTP-V1-BB1.2-line-by-line-crosswalk.md`.
- Kết quả: 10/10 nhóm chính thức có đối ứng; đã lập bảng kiểm tra riêng cho 72/72 mã tiêu chí; ghi nhận 10 phát hiện BB12-AUD-01..10 và 12 kiểm thử bổ sung BB12-X01..X12.
- Phát hiện ưu tiên cao:
  1. Bổ sung cổng sàng lọc cơ sở sản xuất ban đầu nhỏ lẻ/ngoại lệ chứng nhận trước khi định tuyến BB1.2.
  2. Tránh đánh giá trùng sự kiện vật nuôi chết/chất thải giữa nhóm 6 và nhóm 7.
  3. QCVN 01-39:2011/BNNPTNT còn được Cục Thú y liệt kê là còn hiệu lực, nhưng phạm vi quy chuẩn là nước dùng trong chăn nuôi gia súc, gia cầm tại cơ sở chăn nuôi tập trung; không áp dụng máy móc cho mọi cơ sở/loài/quy mô.
  4. Tách thông tin Mục II của biên bản khỏi thành phần hồ sơ TTHC phải nộp.
  5. Làm rõ phạm vi đối tượng khám sức khỏe/tập huấn giữa trường thông tin trong mẫu và hướng dẫn nhóm 9.
- Kết luận: BB1.2 đạt về cấu trúc 10 nhóm; chưa đạt điều kiện khóa cấu hình chạy thật. Các tiêu chí nguyên tử là lớp phân rã nghiệp vụ, không phải 72 nghĩa vụ pháp lý độc lập.
- Không thay đổi mã nguồn, schema, Supabase, Vercel hoặc Production.


## 5. Cập nhật BB1.3 — đối chiếu từng dòng mẫu và hướng dẫn (01/12/2026)

Đã bổ sung tài liệu `docs/product/ATTP-V1-BB1.3-line-by-line-crosswalk.md` sau khi kiểm tra nhánh và xác nhận trước đó chưa có tệp này.

- Đối chiếu mẫu BB1.3 và hướng dẫn tại Phụ lục II TT17/2024/TT-BNNPTNT, Công báo Chính phủ trang 84–90.
- Kiểm đếm trực tiếp 67 mã tiêu chí duy nhất trong bộ BB1.3 hiện có, phân bổ 6/8/8/10/11/8/6/10; khớp 8 nhóm chính thức.
- Bổ sung bảng ánh xạ từng mã tiêu chí với nhóm, bằng chứng và điểm dừng; làm rõ 67 mã là phân rã thao tác, không phải 67 nghĩa vụ pháp lý độc lập.
- Ghi nhận 10 phát hiện BB13-AUD-01..10: tiêu chí bổ trợ có nguy cơ bị hiểu thành nghĩa vụ mới; điều kiện thời gian ngừng thuốc; yêu cầu sức khỏe hàng năm; nội dung đào tạo/vệ sinh bổ trợ; chất thải; truy xuất; tham chiếu Điều 36 khoản 1 điểm đ ở nhóm 7; đánh số Mục VIII; phân biệt hồ sơ TTHC với tài liệu kiểm tra; không tự đặt ngưỡng nước/khoảng cách.
- Bổ sung 10 test BB13-X01..X10 để kiểm soát việc áp dụng sai tiêu chí, căn cứ và biểu mẫu.
- Kết luận BB1.3: đạt cấu trúc và truy vết cấp nhóm; **chưa đủ điều kiện khóa cấu hình chạy thật** cho đến khi các phát hiện được chuyên gia pháp lý/chuyên môn xác minh.

SHA tệp đối chiếu sau khi fetch xác minh: `7d39907f24987bba981693d74e5ac65822a3759e`.


## 6. Cập nhật BB1.4 — đối chiếu biểu mẫu tàu cá (01/12/2026)

Đã kiểm tra nhánh và xác nhận chưa có tệp `ATTP-V1-BB1.4-line-by-line-crosswalk.md`; đã tạo tài liệu đối chiếu mới và kiểm đếm lại bộ tiêu chí nguồn.

- Đối chiếu BB1.4 và hướng dẫn chính thức tại Phụ lục II TT17/2024/TT-BNNPTNT; xác nhận phạm vi tàu cá có chiều dài lớn nhất từ 15 m trở lên.
- Kiểm đếm 87 mã tiêu chí duy nhất, phân bổ 9/7/18/10/7/6/22/8; 32 test và 15 bước SOP trong tài liệu nguồn.
- Ánh xạ toàn bộ 87 mã về 8 nhóm chính thức; nhấn mạnh 87 mã là phân rã thao tác, không phải 87 nhóm hoặc nghĩa vụ pháp lý độc lập.
- Ghi nhận 13 phát hiện BB14-AUD-01..13: ngưỡng 15 m; điều kiện theo thiết bị/phương thức bảo quản; giá trị -18°C và ±3°C trong hướng dẫn; nước/nước đá; tác nhân lạnh/nước muối; sức khỏe thuyền viên; tách hồ sơ TTHC; thời hạn lưu hồ sơ; ranh giới ATTP với đăng kiểm/IUU; cập nhật Luật Thủy sản từ 01/01/2027; thẩm quyền địa phương/tàu ngoài tỉnh; lấy mẫu.
- Bổ sung 24 kiểm thử BB14-X01..X24 để kiểm soát phạm vi, bằng chứng, định tuyến, phiên bản pháp luật và giới hạn AI.
- Kết luận: BB1.4 đạt cấu trúc và ánh xạ nghiệp vụ ở vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật** cho đến khi xác minh các căn cứ kỹ thuật, y tế, lưu hồ sơ và thẩm quyền.

SHA tệp đối chiếu sau fetch xác minh: `274c6a681c7ae435848d2606ab6b62b61a230456`.


## 7. Cập nhật BB1.5 — đối chiếu biểu mẫu cảng cá (02/12/2026)

Đã kiểm tra nhánh và xác nhận trước đó **chưa có** `ATTP-V1-BB1.5-line-by-line-crosswalk.md`; đã tạo tài liệu đối chiếu mới.

- Tài liệu chi tiết: `docs/product/ATTP-V1-BB1.5-line-by-line-crosswalk.md`.
- Nguồn đối chiếu: mẫu BB1.5 và hướng dẫn thẩm định, phân loại điều kiện bảo đảm ATTP cảng cá tại Phụ lục II TT17/2024/TT-BNNPTNT, Công báo Chính phủ số 1327+1328, phần mẫu/hướng dẫn BB1.5 (trang Công báo 11–24).
- Kiểm đếm trực tiếp bộ tiêu chí nguồn: 100 mã duy nhất, phân bổ 8/8/8/11/7/9/10/11/10/18; 40 test BB15-T01..T40; 15 SOP SOP15-01..SOP15-15.
- Xác nhận mẫu có 10 nhóm; phạm vi ghi rõ áp dụng đối với cảng cá có giấy phép đăng ký kinh doanh.
- Đã ánh xạ toàn bộ 100 mã tiêu chí về 10 nhóm chính thức và phân lớp các mã có tính chất trường điều kiện, bằng chứng hỗ trợ, câu hỏi nguy cơ hoặc kiểm soát quản trị. 100 mã không đồng nghĩa 100 nghĩa vụ pháp lý độc lập.
- Ghi nhận 14 phát hiện BB15-AUD-01..14: xác minh giấy phép đăng ký kinh doanh và tư cách cảng; không tạo nghĩa vụ mới từ câu hỏi bổ trợ; phân biệt bằng chứng truy xuất với nghĩa vụ; kiểm soát phương tiện vận chuyển; kiểm soát hóa chất; phân nhánh kho lạnh đông/kho mát; xác minh các mốc 0,3 m, 4 giờ/lần và -18°C; chống chấm trùng bồn rửa tay/tập huấn/nhà vệ sinh; giới hạn đối tượng khám sức khỏe; không biến trường dữ liệu truy xuất và nhật ký sửa đổi thành nghĩa vụ ATTP mới; bổ sung đủ các phần I–VIII của mẫu; xác minh thẩm quyền và khả năng áp dụng tại địa phương.
- Bổ sung 24 kiểm thử BB15-X01..X24, tập trung vào định danh chủ thể, router kho, phép đo, dịch vụ thuê ngoài, chất thải/nước thải, sức khỏe, đào tạo, truy xuất, phần chỉ tiêu không đánh giá, lấy mẫu và thẩm tra khắc phục.
- Kết luận: BB1.5 đạt cấu trúc 10 nhóm và ánh xạ nghiệp vụ vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật**. Cần xử lý phát hiện về chấm trùng, tiêu chí bổ trợ, trường không đánh giá, căn cứ kỹ thuật và thẩm quyền.
- Lưu ý địa phương: không mặc định Phú Thọ có cảng cá thuộc thẩm quyền trực tiếp. Có thể giữ BB1.5 trong danh mục mẫu toàn quốc nhưng không bật quy trình địa phương nếu chưa xác minh đối tượng và nhiệm vụ hợp pháp.
- Không thay đổi mã nguồn, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.

SHA tệp đối chiếu sau khi fetch xác minh: `e7051c01c259d594b11496c61a3c38b607a0a523`.


## 8. Cập nhật BB1.6 — đối chiếu biểu mẫu cơ sở sản xuất nước đá (02/12/2026)

Đã kiểm tra nhánh và xác nhận trước đó **chưa có** `ATTP-V1-BB1.6-line-by-line-crosswalk.md`; đã tạo tài liệu đối chiếu mới.

- Tài liệu chi tiết: `docs/product/ATTP-V1-BB1.6-line-by-line-crosswalk.md`.
- Nguồn: mẫu BB1.6 và hướng dẫn tại Phụ lục II TT17/2024/TT-BNNPTNT, Công báo Chính phủ số 1327+1328, mẫu trang 25–29, hướng dẫn trang 30–40.
- Kiểm đếm bộ tiêu chí nguồn: 113 mã duy nhất, phân bổ 12/13/14/14/23/15/10/12; 50 test BB16-T01..T50; 16 SOP SOP16-01..SOP16-16. Cấu trúc khớp 8 nhóm mẫu.
- Đối chiếu 113/113 mã về 8 nhóm, phân lớp yêu cầu gốc/phân rã/có điều kiện/bằng chứng hỗ trợ/router; 113 mã không đồng nghĩa 113 nghĩa vụ pháp lý độc lập.
- Phát hiện trọng yếu: đặc tả hiện tại chưa tách riêng bốn nội dung có trong hướng dẫn nhóm 8: (1) khám sức khỏe công nhân 1 năm/lần; (2) giám sát tình trạng sức khỏe hằng ngày; (3) lấy mẫu định kỳ chỉ tiêu vệ sinh của nguồn nước sản xuất và nước đá theo quy định Bộ Y tế; (4) lưu hồ sơ trong 2 năm. Phải bổ sung và đồng thời rà soát văn bản hiện hành, không tự động khóa tần suất/chỉ tiêu nếu căn cứ mới có thay đổi.
- Ghi nhận 14 phát hiện BB16-AUD-01..14 và 24 test bổ sung BB16-X01..X24.
- Phát hiện pháp lý-kỹ thuật đáng chú ý: QCVN 01-1:2024/BYT là quy chuẩn nước sạch sử dụng cho mục đích sinh hoạt, có giới hạn phạm vi không áp dụng cho nước không dùng cho mục đích sinh hoạt; không được mặc định dùng quy chuẩn này làm chuẩn duy nhất cho nước sản xuất nước đá. Phải xác định đúng mục đích, sản phẩm, công đoạn và quy chuẩn tương ứng.
- Phải phân biệt nước đá dùng liền/nước đá chế biến thực phẩm với nước đá dùng bảo quản/chế biến sản phẩm thuộc lĩnh vực nông nghiệp; không tự định tuyến hoặc chọn bộ quy chuẩn chỉ theo tên “nước đá”.
- Các mốc trong hướng dẫn BB1.6 gồm cao độ bể 60 cm, thay nước bể ra khuôn sau mỗi ca, vệ sinh nền/cống sau mỗi ngày sản xuất, vệ sinh máy xay/khuôn/máng sau mỗi chu kỳ và lưu hồ sơ 2 năm. Không tự suy rộng sang quy trình khác hoặc tự thêm ngưỡng/tần suất.
- Kết luận: BB1.6 đạt cấu trúc 8 nhóm và ánh xạ vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật** do còn thiếu các nội dung nhóm 8, cần chỉnh câu chữ vệ sinh cá nhân, phân lớp tiêu chí bổ trợ, chống chấm trùng và khóa căn cứ nước/nước đá, sức khỏe.
- Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.

SHA tệp đối chiếu sau khi fetch xác minh: `5a4d715bf6417ac0b5a42ab75138842ccff8a658`.


## 9. Cập nhật BB2.1 — đối chiếu cơ sở giết mổ động vật tập trung (02/12/2026)

Đã kiểm tra nhánh và xác nhận trước đó **chưa có** `ATTP-V1-BB2.1-line-by-line-crosswalk.md`; đã tạo tài liệu đối chiếu mới.

- Tài liệu chi tiết: `docs/product/ATTP-V1-BB2.1-line-by-line-crosswalk.md`.
- Nguồn mẫu/hướng dẫn: TT17/2024/TT-BNNPTNT, Phụ lục II, BB2.1; Công báo 1327+1328, mẫu trang 41–47, hướng dẫn trang 48–64.
- Kiểm đếm bộ tiêu chí nguồn: 164 mã duy nhất, phân bổ 8/45/13/14/13/15/15/15/12/14; 68 test BB21-T01..T68; 19 SOP SOP21-01..SOP21-19. Cấu trúc khớp 10 nhóm chính thức.
- Đã đối chiếu 164/164 mã với 10 nhóm, phân lớp yêu cầu gốc/phân rã/có điều kiện/bằng chứng hỗ trợ/router; 164 mã không đồng nghĩa 164 nghĩa vụ pháp lý độc lập.
- Ghi nhận 16 phát hiện BB21-AUD-01..16 và 28 kiểm thử bổ sung BB21-X01..X28.
- Phát hiện logic cần sửa: BB21-02-17 phải thể hiện rõ yêu cầu **không** bố trí hệ thống uống nước cưỡng bức; BB21-02-02 là lựa chọn thay thế “hố sát trùng đạt kích thước tối thiểu **hoặc** phương tiện khử trùng người và xe”, không bắt buộc đồng thời.
- Các mốc về độ dốc cầu dẫn, diện tích nhốt giữ theo loài/trọng lượng, chiều cao khu vực, khoảng cách thân thịt, ánh sáng, nhiệt độ kho và mức vi sinh bề mặt phải được điều kiện hóa theo đúng loài/công đoạn/loại kho/phương pháp đo; không áp dụng đồng loạt.
- **TT49/2026/TT-BNNMT** ban hành 31/10/2026, đăng Công báo 17/11/2026, có hiệu lực **15/12/2026**. Từ ngày này, văn bản bãi bỏ TT09/2016, TT10/2022, TT15/2024 và Điều 24 TT09/2025 theo Điều 18; Điều 17 có quy định chuyển tiếp riêng cho dấu, tem/bao bì in tem, giấy xác nhận tập huấn và quyết định/kế hoạch đã ban hành. Không áp dụng sớm, không hồi tố và không coi TT49 tự động thay mẫu BB2.1.
- Phải tách BB2.1 thẩm định điều kiện cơ sở với kiểm soát giết mổ/kiểm tra VSTY: kiểm tra trước/sau giết mổ, quyết định cho phép giết mổ, xử lý động vật/sản phẩm, đóng dấu và cấp tem thuộc nhân viên thú y/cơ quan có thẩm quyền; AI chỉ đối chiếu hồ sơ và bằng chứng, không thực hiện nghiệp vụ này.
- TT49 Điều 3 định nghĩa ca/ngày/lô giết mổ và điều kiện nhân viên thú y; Điều 5–8 quy định kiểm soát trước/sau giết mổ; Điều 9–10 quy định dấu/tem, kể cả tem điện tử; Điều 11 quy định lưu trữ/chia sẻ thông tin và dẫn chiếu pháp luật lưu trữ/giao dịch điện tử. Không tự đặt thời hạn lưu theo số năm.
- Kết luận: BB2.1 đạt cấu trúc 10 nhóm và ánh xạ vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật** do còn phải sửa logic, tách quyền thú y, quản lý phiên bản TT49, xác minh QCVN 01-150 và các căn cứ kỹ thuật, thẩm quyền địa phương.
- Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.

SHA tệp đối chiếu sau khi fetch xác minh: `4211d706c66a5e00087c35145516679e14fac160`.


## 10. Cập nhật BB2.2 — đối chiếu cơ sở thu gom, sơ chế, chế biến (02/12/2026)

Đã kiểm tra nhánh và xác nhận trước đó **chưa có** `ATTP-V1-BB2.2-line-by-line-crosswalk.md`; bộ tiêu chí lập trình BB2.2 đã tồn tại và được dùng làm nguồn đối chiếu, không tạo lại bộ tiêu chí.

- Tài liệu chi tiết: `docs/product/ATTP-V1-BB2.2-line-by-line-crosswalk.md`.
- Nguồn: TT17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.2 và hướng dẫn; Công báo Chính phủ số 1325+1326 ngày 12/12/2024.
- Kiểm đếm bộ tiêu chí nguồn: 150 mã duy nhất, phân bổ 8/20/14/14/13/18/15/18/15/15; 75 test BB22-T01..T75; 20 SOP SOP22-01..SOP22-20. Cấu trúc khớp 10 nhóm chính thức.
- Đã đối chiếu 150/150 mã, phân lớp yêu cầu nền/phân rã/có điều kiện/bằng chứng hỗ trợ/router; 150 mã không đồng nghĩa 150 nghĩa vụ pháp lý độc lập.
- Ghi nhận 18 phát hiện BB22-AUD-01..18 và 36 kiểm thử bổ sung BB22-X01..X36.
- Phát hiện trọng yếu: router phải phân biệt BB2.2 với kho lạnh độc lập BB2.3, kinh doanh BB2.5, chợ đầu mối BB2.4, cơ sở sản xuất ban đầu, giết mổ BB2.1, cảng cá/tàu cá và cơ sở sản xuất nước đá BB1.6; cơ sở đa hoạt động phải trình công chức xác nhận.
- Phải tách “không thuộc diện cấp Giấy chứng nhận” theo VBHN 88/2026 khỏi nghĩa vụ ATTP và đối tượng kiểm tra; chứng nhận HACCP/ISO/GMP tương đương phải xác minh phạm vi, hiệu lực, tổ chức cấp và điều kiện loại trừ, không chỉ ghi nhận là tài liệu hỗ trợ.
- BB22-07-04 hiện diễn đạt “trái hướng dẫn mẫu không?” chưa rõ chiều; sửa thành câu hỏi có/không trung tính và đánh giá không phù hợp khi sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất/bảo quản thực phẩm.
- BB22-01-02/03 phải thể hiện đúng nhánh “khoảng cách an toàn hoặc có giải pháp xử lý nguồn ô nhiễm”; không đặt khoảng cách số khi không có căn cứ.
- Nhóm nguyên liệu phải định tuyến chứng từ thú y/kiểm dịch theo loại hàng, loài, tuyến và trường hợp pháp luật yêu cầu. Nước/nước đá, phụ gia, chất hỗ trợ, tồn dư, bao bì, ghi nhãn, nhiệt độ bảo quản và giới hạn môi trường phải chọn đúng sản phẩm/công đoạn/mục đích/ngày áp dụng.
- Nhãn hàng hóa bao gói sẵn chỉ áp dụng khi sản phẩm thuộc diện; không áp cùng bộ trường cho thực phẩm chưa bao gói sẵn.
- Hướng dẫn BB2.2 yêu cầu GMP/SOP; HACCP/ISO 22000 là chương trình được khuyến khích, không biến chứng nhận tự nguyện thành điều kiện bắt buộc chung.
- Tách hồ sơ nộp TTHC với tài liệu cơ sở lưu/xuất trình và bằng chứng thực địa. Phần II biên bản không tự động làm phát sinh thành phần hồ sơ nộp thêm; TTHC 2.001827 phải theo TT22/2026 và QĐ1908/QĐ-BNNMT đã rà soát.
- Kết luận: BB2.2 đạt cấu trúc 10 nhóm và ánh xạ vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật** do còn cần khóa router đối tượng/thẩm quyền, sửa logic, xác minh quy chuẩn sản phẩm, nghĩa vụ sức khỏe/kiến thức, môi trường, ghi nhãn và quy trình Phú Thọ.
- Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.

SHA tệp đối chiếu sau khi fetch xác minh: `39db78cbfe09334478bd0340da970b679c7acc4f`.


## 11. Cập nhật BB2.3 — kho lạnh bảo quản thực phẩm nông, lâm, thủy sản (02/12/2026)

Đã kiểm tra nhánh review: tài liệu đối chiếu BB2.3 trước đó chưa tồn tại; bộ tiêu chí lập trình đã tồn tại và được dùng làm nguồn, không tạo lại bộ tiêu chí.

- Tài liệu đối chiếu: `docs/product/ATTP-V1-BB2.3-line-by-line-crosswalk.md`.
- Bộ tiêu chí nguồn đã được hiệu chỉnh: `docs/product/ATTP-V1-BB2.3-programmable-criteria.md`.
- Kiểm đếm sau fetch: 10 nhóm; 137 mã tiêu chí duy nhất phân bổ 12/10/13/8/18/10/28/10/12/16; 80 test gốc; 24 SOP.
- Đã đối chiếu 137/137 mã, phân lớp yêu cầu đối ứng trực tiếp, có điều kiện/chờ xác minh, bằng chứng hỗ trợ/quản trị rủi ro và định tuyến; 137 mã không phải 137 nghĩa vụ pháp lý độc lập.
- Ghi nhận 18 phát hiện BB23-AUD-01..18 và 36 kiểm thử bổ sung BB23-X01..X36.
- Đã hiệu chỉnh 10 dòng/diễn đạt tiêu chí để phản ánh yêu cầu trực tiếp trong mẫu/hướng dẫn: phòng đệm, 200/220 lux, độ chính xác nhiệt kế 0,5°C, nhiệt kế tự ghi, -20°C ±2°C, tâm sản phẩm ≤ -18°C, khoảng cách 15/50 cm và lưu hồ sơ 2 năm.
- Điểm trọng yếu: mẫu nhóm 7 ghi “nhiệt kế tự ghi”, trong khi hướng dẫn mô tả nhiệt kế độ chính xác 0,5°C và cảm biến tại vị trí nóng nhất. Phải bảo toàn yêu cầu tự ghi, nhưng không tự diễn giải thành bắt buộc IoT/cloud.
- Điểm trọng yếu: nhóm 9 của mẫu có cụm “người tiếp xúc với thủy sản” dù phạm vi BB2.3 là kho lạnh bảo quản thực phẩm nông, lâm, thủy sản. Không tự thu hẹp phạm vi chỉ còn thủy sản; ghi nhận sai khác nguồn và đề nghị cơ quan có thẩm quyền hướng dẫn/đính chính.
- Thông số 200/220 lux, -20°C ±2°C, tâm sản phẩm ≤ -18°C, độ chính xác 0,5°C, vị trí cảm biến, khoảng cách 15/50 cm và lưu hồ sơ 2 năm đều được nêu trong hướng dẫn BB2.3. Không được tự đặt thành tùy chọn; nếu quy chuẩn chuyên ngành/văn bản mới có khác biệt phải lập phiếu xung đột căn cứ, trình người có thẩm quyền xử lý.
- Xe lạnh ≤ -18°C chỉ áp dụng cho trường hợp vận chuyển sản phẩm đông lạnh theo hướng dẫn; không áp cho mọi xe hoặc mặt hàng mát.
- Tách kho lạnh độc lập khỏi kho nội bộ của BB2.2, BB2.1, BB2.4, BB2.5, BB1.5; kho thuê ngoài phải tách trách nhiệm chủ kho và chủ hàng.
- Phần II mẫu có trường đăng ký/tập huấn/sức khỏe không tự động trở thành thành phần hồ sơ TTHC nộp ban đầu; TTHC 2.001827 phải theo TT22/2026 và QĐ1908/QĐ-BNNMT.
- Kết luận: BB2.3 đạt cấu trúc 10 nhóm và đối chiếu vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật** do còn phải xác minh quy chuẩn sản phẩm, thiết bị tự ghi, môi chất lạnh, thiết bị áp lực, sức khỏe người lao động, thời hạn lưu hồ sơ, thẩm quyền và quy trình Phú Thọ.
- Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.

SHA sau fetch xác minh:
- Bộ tiêu chí BB2.3: `13e8083c6c1899a338028cccf88f507c3b1ad5da`.
- Crosswalk BB2.3: `39db78cbfe09334478bd0340da970b679c7acc4f`.


## 12. Cập nhật BB2.4 — chợ đầu mối, đấu giá thực phẩm nông, lâm, thủy sản (02/12/2026)

Kiểm tra nhánh review xác nhận tài liệu đối chiếu BB2.4 chưa tồn tại; bộ tiêu chí lập trình đã có và được dùng làm nguồn, không tạo lại.

- Crosswalk mới: `docs/product/ATTP-V1-BB2.4-line-by-line-crosswalk.md`.
- Bộ tiêu chí đã rà soát/hiệu chỉnh: `docs/product/ATTP-V1-BB2.4-programmable-criteria.md`.
- Kiểm đếm: 8 nhóm; 130 mã tiêu chí duy nhất (15/15/15/18/14/18/13/22); 88 test; 25 SOP.
- Đã đối chiếu 130/130 mã, ghi nhận 20 phát hiện BB24-AUD-01..20 và 36 kiểm thử bổ sung BB24-X01..X36.
- Hiệu chỉnh BB24-06-05 để bám sát hướng dẫn: không sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh, bảo quản thực phẩm.
- Bổ sung nguyên tắc chống chấm trùng nhóm 4/8; phân biệt Ban quản lý, thương nhân/ki-ốt, nhà thầu; tách nước/nước đá theo mục đích và hóa chất/phụ gia theo công dụng.
- Phát hiện trọng yếu: Điều 100 Luật Thủy sản (VBHN 166/2026/VBHN-LQ-VPQH) quy định riêng chợ thủy sản đầu mối; UBND cấp tỉnh tổ chức kiểm soát ATTP tại chợ trên địa bàn; Bộ thống nhất quản lý, hướng dẫn kiểm tra và ban hành QCVN điều kiện ATTP. Luật 21/2026/QH16 có hiệu lực 01/01/2027, cần versioning, không áp dụng sớm.
- Phần II mẫu 2024 có thông tin đăng ký, tập huấn, sức khỏe không tự động trở thành thành phần hồ sơ TTHC nộp ban đầu; TTHC 2.001827 phải theo TT22/2026 và QĐ1908/QĐ-BNNMT.
- Kết luận: BB2.4 đạt cấu trúc 8 nhóm và đối chiếu vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật**. Còn phải xác minh loại hình chợ, chủ thể quản lý, chợ thủy sản đầu mối, quy chuẩn theo nhóm sản phẩm, thú y, nước/nước đá, người bán, môi trường và thẩm quyền/quy trình Phú Thọ.
- Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.

SHA sau fetch xác minh:
- Bộ tiêu chí BB2.4: `e695a34a8864fe6a0a53af619cdc9f2c4eeb7719`.
- Crosswalk BB2.4: `1bfa45d85d6fd49d736a5fc17aa6704f28188efb`.


## 13. Cập nhật BB2.5 — cơ sở kinh doanh thực phẩm nông, lâm, thủy sản chuyên doanh (02/12/2026)

Kiểm tra nhánh review xác nhận tài liệu đối chiếu từng dòng BB2.5 chưa tồn tại; bộ tiêu chí lập trình BB2.5 đã có và được dùng làm nguồn, không tạo lại.

- Crosswalk mới: `docs/product/ATTP-V1-BB2.5-line-by-line-crosswalk.md`.
- Bộ tiêu chí đã rà soát/hiệu chỉnh: `docs/product/ATTP-V1-BB2.5-programmable-criteria.md`.
- Kiểm đếm: 8 nhóm; 104 mã tiêu chí duy nhất (10/12/12/16/12/14/10/18); 80 test; 23 SOP.
- Đã đối chiếu 104/104 mã, ghi nhận 20 phát hiện BB25-AUD-01..20 và 36 kiểm thử bổ sung BB25-X01..X36.
- Hiệu chỉnh BB25-06-04 để thể hiện rõ chiều phát hiện hành vi bị cấm: phát hiện sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh/bảo quản thực phẩm là dấu hiệu không phù hợp.
- Hiệu chỉnh BB25-05-12 thành dữ liệu định tuyến có/không sử dụng nước đá, hóa chất, phụ gia; không phải nghĩa vụ lập văn bản giải trình, không chấm điểm.
- Bổ sung kiểm soát: nhật ký dịch hại là bằng chứng hỗ trợ, không mặc định mẫu nhật ký bắt buộc; nhóm 4 là tiêu chí chính về nguồn gốc/nhãn, nhóm 8 về bao gói/bảo quản/vận chuyển để tránh chấm trùng.
- Trọng tâm pháp lý: Điều 2, Điều 3 VBHN 88/2026/VBHN-TT-BNNMT. Phải định danh đúng hoạt động, địa điểm, nhóm sản phẩm, trạng thái bao gói và trường hợp loại trừ; không coi loại trừ chứng nhận là miễn toàn bộ nghĩa vụ ATTP hoặc mọi hình thức kiểm tra/quản lý.
- Phần II mẫu BB2.5 năm 2024 có trường đăng ký/tập huấn/sức khỏe không tự động trở thành thành phần hồ sơ TTHC nộp ban đầu; TTHC 2.001827 theo TT22/2026 và QĐ1908/QĐ-BNNMT.
- Kết luận: BB2.5 đạt cấu trúc 8 nhóm và đối chiếu vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật**. Còn phải xác minh đối tượng loại trừ, cơ sở nhỏ lẻ/bao gói sẵn, nhiều địa điểm, chứng nhận tương đương, ranh giới BB2.2/BB2.3, quy chuẩn sản phẩm, thú y, nước/nước đá, sức khỏe người bán và thẩm quyền/quy trình Phú Thọ.
- Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.

SHA sau fetch xác minh:
- Bộ tiêu chí BB2.5: `0b70f05e52d1a80b874503af9556a2140bac1c74`.
- Crosswalk BB2.5: `4eb2a5f3efcba322dbb15e2ca84a4aaeaccf07ed`.


## 14. Cập nhật BB2.6 — đối chiếu cơ sở sản xuất chế biến muối (02/12/2026)

Đã kiểm tra trực tiếp danh mục `docs/product` trên nhánh review:
- Bộ tiêu chí nguồn BB2.6 đã tồn tại; không tạo lại hoặc ghi đè.
- Trước khi thực hiện, chưa có tệp `ATTP-V1-BB2.6-line-by-line-crosswalk.md`.
- Đã tạo tài liệu đối chiếu mới: `docs/product/ATTP-V1-BB2.6-line-by-line-crosswalk.md`.

Nguồn đối chiếu:
- `docs/product/ATTP-V1-BB2.6-programmable-criteria.md`, SHA `01246c7f379b61daca68997c2159f38249261979`.
- Mẫu BB2.6 và hướng dẫn thẩm định tại Phụ lục II TT17/2024/TT-BNNPTNT; tài liệu nguồn người dùng cung cấp `12.1. Phu luc kem TT 17-2024-BNN(1).doc`, trang PDF 195–211.

Kết quả kiểm đếm/đối chiếu:
- Đúng 6 nhóm mẫu; 89/89 mã tiêu chí nguyên tử được truy vết, phân bổ 18/13/13/17/15/13.
- Đối chiếu phần I–VIII của biểu mẫu; phần hướng dẫn cách ghi, nguyên tắc đánh giá, phân loại và hướng dẫn chi tiết nhóm 1–6.
- Đặc tả nguồn có 18 bước SOP và 60 tình huống kiểm thử; giữ nguyên, không tạo lại.
- Ghi nhận 18 phát hiện BB26-AUD-01..18 và 20 kiểm thử bổ sung BB26-X01..X20.
- Điểm cần khóa riêng: phân biệt BB2.6/BB2.7/BB2.8; không biến trường tập huấn/sức khỏe trong mẫu 2024 thành thành phần hồ sơ TTHC; không chấm trùng nước giữa nhóm 1 và 4; bổ sung kiểm soát nhánh muối i-ốt; không tự đặt ngưỡng kim loại nặng/nước/phụ gia; không suy rộng phiếu thử nghiệm; giữ Human-gate đối với lấy mẫu, chỉ định chỉ tiêu, kết luận, thời hạn khắc phục và ký.
- Tài liệu kết luận hoàn thành đối chiếu cấu trúc/truy vết vòng 1; chưa khóa căn cứ QCVN/TCVN, TTHC, thẩm quyền và quy trình địa phương; chưa được phê duyệt cấu hình chạy thật.
- Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.

SHA sau khi fetch xác minh:
- Bộ tiêu chí BB2.6: `01246c7f379b61daca68997c2159f38249261979`.
- Crosswalk BB2.6: `8701c0ee19a408d7b0b201b9040a7f528e96dd4c`.


### 14.1. Bước tiếp theo — ma trận căn cứ pháp lý và sản phẩm muối (02/12/2026)

Kiểm tra danh mục `docs/product` xác nhận trước đó chưa có ma trận chuyên biệt căn cứ kỹ thuật theo từng loại muối; đã tạo:
- `docs/product/ATTP-V1-BB2.6-legal-basis-and-salt-product-matrix.md`.
- Commit tạo tài liệu: `52dbae46560c6e612dd9649f88735d4a6aa352fe`.

Kết quả nghiên cứu nguồn vòng 1:
- Xác định QCVN 01-193:2021/BNNPTNT (Thông tư 08/2021/TT-BNNPTNT) là căn cứ trọng tâm cần đối chiếu đối với muối thực phẩm đúng phạm vi quy chuẩn; văn bản có các chỉ tiêu NaCl, độ ẩm, chất không tan, i-ốt, As, Pb, Cd, Hg, Cu và phương pháp thử.
- Xác định QCVN 9-1:2011/BYT là quy chuẩn riêng về muối i-ốt; có phần giao nhau với QCVN 01-193. Không tự hợp nhất hoặc tự chọn ngưỡng; phải có rà soát pháp lý về quan hệ/phạm vi áp dụng.
- Ghi nhận QCVN 8-2:2011/BYT là quy chuẩn giới hạn kim loại nặng trong thực phẩm; yêu cầu đối chiếu với quy chuẩn chuyên ngành theo từng chất, không tự cộng dồn hoặc tự chọn mức.
- Ghi nhận 09/VBHN-BYT ngày 06/09/2024 về quản lý/sử dụng phụ gia thực phẩm và QCVN 3-6:2011/BYT được QCVN 01-193 viện dẫn đối với kali iodat; cần xác minh phiên bản và hiệu lực tại ngày thẩm định trước cấu hình.
- Nguồn công khai tháng 3/2026 về dự án xây dựng QCVN muối thực phẩm chỉ được xếp nhóm theo dõi dự thảo/đề xuất, không sử dụng làm căn cứ bắt buộc khi chưa có văn bản ban hành và hiệu lực.
- Nước, bao bì, nhãn, TTHC, thẩm quyền và quy trình địa phương vẫn được đánh dấu CHƯA KHÓA; cần hồ sơ sản phẩm/công đoạn thực tế và xác minh văn bản hiện hành.

Kết luận: hoàn thành ma trận nghiên cứu nguồn vòng 1, **chưa hoàn thành khóa căn cứ pháp lý** và chưa đủ điều kiện cấu hình chạy thật. Không thay đổi code, API, database/schema, Supabase, Vercel hoặc Production.


### 14.2. Hiệu chỉnh ma trận — bổ sung QCVN 01-194:2021/BNNPTNT (02/12/2026)

Rà soát sâu hơn Thông tư 08/2021/TT-BNNPTNT xác nhận văn bản này ban hành đồng thời hai quy chuẩn:
- QCVN 01-193:2021/BNNPTNT — muối (Natri clorua) thực phẩm.
- QCVN 01-194:2021/BNNPTNT — muối (Natri clorua) tinh.

Đã cập nhật ma trận `ATTP-V1-BB2.6-legal-basis-and-salt-product-matrix.md` để bổ sung nhánh muối tinh, phạm vi áp dụng, định nghĩa gắn với mã HS 2501.0092 và nhóm chỉ tiêu riêng (NaCl, độ ẩm, chất không tan, Ca, Mg, sulfat, As, Pb, Cd, Hg).

Đây là hiệu chỉnh quan trọng: không được chỉ dùng QCVN 01-193 làm chuẩn chung cho mọi sản phẩm muối chế biến. Phải phân loại muối thực phẩm và muối tinh theo đúng định nghĩa/phạm vi quy chuẩn, hồ sơ sản phẩm, công đoạn và thông tin mã HS; không định tuyến chỉ bằng tên thương mại.

Nguồn chính thức/nguồn văn bản:
- QCVN 01-194 trên CSDL VBPL: https://vbpl.vn/FileData/TW/Lists/vbpq/Attachments/148711/VanBanGoc_TT-08-2021-QCVN-muoi-tinh-s.pdf
- QCVN 01-194 bản đăng trên đơn vị chuyên ngành: https://ccptnt.vn/vnt_upload/news/08_2021/QCVN_01-194_2021BNNPTNT_muoi_tinh.pdf
- Thông tư 08/2021/TT-BNNPTNT xác nhận ban hành đồng thời hai quy chuẩn: https://congbao.chinhphu.vn/tai-ve-van-ban-so-08-2021-tt-bnnptnt-34152-36536?format=pdf

Trạng thái: ma trận đã được hiệu chỉnh về phạm vi quy chuẩn sản phẩm; vẫn **chưa khóa pháp lý cuối cùng** vì cần xác minh hiệu lực/sửa đổi tại ngày thẩm định, phân loại sản phẩm thực tế, nhánh i-ốt, nước, bao bì, phụ gia, nhãn và TTHC/thẩm quyền địa phương. Không thay đổi code, API, database/schema, Supabase, Vercel hoặc Production.


## 14.3. Cập nhật BB2.6 — phiếu định danh sản phẩm muối và công đoạn (02/12/2026)

Kiểm tra danh mục tài liệu trên nhánh review xác nhận đã có tài liệu phân loại cơ sở/điều hướng 14 mẫu, bộ tiêu chí BB2.6, crosswalk BB2.6 và ma trận căn cứ kỹ thuật muối; **chưa có phiếu chuyên biệt định danh từng SKU và công đoạn muối**. Vì vậy không tạo lại tài liệu router chung; đã bổ sung tài liệu chuyên biệt:

- Tài liệu mới: docs/product/ATTP-V1-BB2.6-product-and-process-identification.md.
- Phạm vi: định danh từng SKU/sản phẩm; nguồn nguyên liệu; thành phần/công thức; i-ốt/phụ gia; công đoạn và đơn vị thực hiện; nước; bao bì; kho/vận chuyển; nhãn; hồ sơ sản phẩm; phiếu kiểm nghiệm.
- Có ma trận định tuyến sơ bộ giữa QCVN 01-193, QCVN 01-194, nhánh i-ốt/phụ gia, muối công nghiệp, muối gia vị/hỗn hợp và ranh giới BB2.6/BB2.7/BB2.8.
- Bổ sung quy tắc không định tuyến chỉ từ tên thương mại hoặc mã HS; xử lý xung đột giữa nhãn, công thức, hồ sơ sản phẩm, phiếu thử nghiệm và mã HS; mỗi SKU/công thức có phiên bản riêng.
- Có 20 kiểm thử SALT-ID-01..20; đầu ra gồm bản ghi định danh, sơ đồ công đoạn, ma trận trách nhiệm, bản đồ bằng chứng và đề xuất căn cứ chờ công chức xác nhận.
- Tài liệu router chung được cập nhật để dẫn chiếu phiếu BB2.6 chuyên biệt, không nhân đôi trường dữ liệu và quy tắc tổng thể.
- Lưu ý pháp lý: QCVN 01-193 nêu mã HS 25010010 hoặc 2501.00.91; QCVN 01-194 nêu mã HS 2501.0092. Danh mục kiểm tra chuyên ngành được ban hành/cập nhật sau có thể thể hiện mã khác; đây là điểm phải lưu phiên bản và xác minh theo hồ sơ phân loại, không tự chọn một mã làm kết luận. Nguồn Công báo Chính phủ xác nhận TT08/2021 ban hành cả hai QCVN và hiệu lực từ 04/08/2022.
- Kết luận: đã hoàn thành mẫu thu thập/định danh ở mức tài liệu. Chưa có dữ liệu SKU thực tế nên chưa thể áp dụng để xác định sản phẩm cụ thể hoặc khóa các chỉ tiêu kỹ thuật. Chưa đủ điều kiện cấu hình chạy thật.
- Không thay đổi mã nguồn, API, schema/migration, Supabase, Vercel, môi trường triển khai hoặc Production.
- SHA tài liệu định danh sau fetch xác minh: aad326b9529dc0a1b3c2067a290d961c43a6b9ad.


## 14.4. Cập nhật BB2.6 — quy trình tiếp nhận hồ sơ thí điểm và chỉ mục bằng chứng (02/12/2026)

Rà soát cây thư mục `docs/product` và toàn bộ cây Git của nhánh `safety-review/attp-audit-hardening`: đã có phiếu định danh sản phẩm/công đoạn BB2.6, ma trận căn cứ, crosswalk và router chung; **chưa tìm thấy bộ hồ sơ cơ sở thí điểm hoặc tài liệu tiếp nhận hồ sơ thực tế đã được gắn với một cơ sở/SKU cụ thể**. Không tự tạo dữ liệu cơ sở.

Đã tạo tài liệu:
- `docs/product/ATTP-V1-BB2.6-pilot-case-intake-and-evidence-checklist.md`.
- Tài liệu xác định phạm vi hồ sơ thí điểm, cổng chọn đúng hoạt động BB2.6/BB2.7/BB2.8, danh mục 14 nhóm dữ liệu/bằng chứng, sổ đăng ký tệp gốc, quy tắc phiên bản và bảo mật.
- Bổ sung quy trình thao tác 10 bước, cổng sẵn sàng G0–G5 và 18 tình huống kiểm thử INTAKE-01..18.
- Phân biệt tài liệu phục vụ thí điểm với thành phần hồ sơ TTHC, tài liệu cơ sở phải lưu/xuất trình và bằng chứng thực địa; không tạo nghĩa vụ nộp tài liệu mới.
- Ghi nhận trạng thái hiện tại của bộ tài liệu dự án là **G0 — chưa có hồ sơ cơ sở thực tế được gắn vào**. Đây là trạng thái kiểm kê repo, không phải nhận định về cơ sở cụ thể.
- Quy định phương án thay thế có kiểm soát: chỉ dùng dữ liệu giả lập nếu gắn nhãn SIMULATED; không dùng làm bằng chứng thẩm định, kết luận pháp lý hoặc căn cứ cấp giấy.
- Đã đối chiếu nguồn Công báo: TT08/2021/TT-BNNPTNT ban hành đồng thời QCVN 01-193:2021/BNNPTNT và QCVN 01-194:2021/BNNPTNT, hiệu lực 04/08/2022. Việc chọn quy chuẩn cho SKU cụ thể vẫn cần đối chiếu phạm vi/định nghĩa và dữ liệu sản phẩm.
- Kết luận: đã hoàn thiện công cụ để tiếp nhận một hồ sơ thí điểm có kiểm soát. Chưa thể điền phiếu định danh hay thực hiện kiểm thử trên cơ sở thật khi chưa có dữ liệu và chấp thuận sử dụng dữ liệu.
- Không thay đổi mã nguồn, API, schema/migration, Supabase, Vercel, môi trường triển khai hoặc Production.


## 14.5. Bộ dữ liệu kiểm thử giả lập BB2.6 (02/12/2026)

Sau khi kiểm tra lại cây thư mục và các tài liệu BB2.6, không tìm thấy hồ sơ cơ sở thật hoặc bộ dữ liệu thí điểm đã được cơ sở cung cấp. Trạng thái hồ sơ thực tế tiếp tục là **G0 — chưa có hồ sơ cơ sở thực tế được gắn vào**.

Theo phương án dự phòng đã nêu tại tài liệu tiếp nhận, đã tạo bộ dữ liệu kiểm thử giả lập:
- Tệp: `docs/product/ATTP-V1-BB2.6-simulated-pilot-test-dataset.md`.
- Mã bộ dữ liệu: `SIM-BB2.6-001`, phiên bản 1.0.
- Gồm 01 hồ sơ cơ sở hư cấu, 03 SKU giả lập, 14 mục bằng chứng (có mục cố ý để thiếu), 10 tình huống kiểm thử có chủ đích.
- Mục tiêu: kiểm tra tách SKU, thiếu/mâu thuẫn bằng chứng, nhánh i-ốt, hỗn hợp gia vị, mã HS, kiểm nghiệm không rõ phạm vi đại diện, thuê ngoài, trạng thái “không áp dụng” và ngăn dữ liệu giả lập lẫn vào hồ sơ thật.
- Không đặt ngưỡng kỹ thuật hoặc kết quả kiểm nghiệm giả định; không dùng làm bằng chứng thẩm định, kết luận pháp lý hoặc căn cứ cấp giấy.
- Trạng thái: hoàn thành tài liệu bộ dữ liệu giả lập; **chưa chạy trên phần mềm**, chưa kiểm thử tích hợp. Trạng thái hồ sơ cơ sở thật vẫn G0.
- Không thay đổi mã nguồn, API, database/schema, Supabase, Vercel, môi trường triển khai hoặc Production.

Commit tạo bộ dữ liệu: `6e5a1cbb54f43e93bd2c941f311f7421f8fad3bf`.


## 14.6. Rà soát khả năng thực thi kiểm thử giả lập BB2.6 (02/12/2026)

Đã kiểm tra tĩnh các tệp mã nguồn và kiểm thử trên nhánh:
- `src/utils/auditEngine.ts`
- `src/data/presets.ts`
- `src/components/DocumentAuditor.tsx`
- `tests/audit-fallback.test.ts`
- `package.json`

Chưa tìm thấy mã định danh BB2.6/SIMULATED hoặc ca kiểm thử SIM-TEST trong các tệp mã nguồn chính nêu trên. `package.json` có lệnh `bun test`, nhưng điều này không chứng minh đã có kiểm thử BB2.6. Kết quả chỉ là rà soát tĩnh phạm vi tệp đã kiểm tra, không khẳng định mọi chức năng dùng chung đều không thể tái sử dụng.

Đã lập báo cáo:
- `docs/product/ATTP-V1-BB2.6-simulated-test-readiness-review.md`.
- Đánh giá cả 10 tình huống SIM-TEST-01..10 ở trạng thái CHƯA THỰC THI; không đánh dấu PASS/FAIL do chưa chạy ứng dụng.
- Ghi nhận 6 khoảng trống: điểm vào/luồng tiếp nhận, liên kết bằng chứng-SKU-lô-phiên bản, trạng thái dữ liệu, cách ly SIMULATED, test tự động và audit trail/Human-gate.
- Kết luận: chưa đủ điều kiện chạy kiểm thử BB2.6 trên phần mềm; cần đặc tả kiểm thử tích hợp và duyệt riêng trước khi thay đổi kỹ thuật.
- Trạng thái hồ sơ cơ sở thực tế tiếp tục G0; không thay đổi code/API/schema, Supabase, Vercel hoặc Production.

Commit tạo báo cáo readiness: `974ad281e1ad0c197124f869e23ac686a903e5fc`.


## 14.7. Đặc tả kiểm thử tích hợp BB2.6 (02/12/2026)

Kiểm tra lại cây thư mục xác nhận trước đó chưa có đặc tả kiểm thử tích hợp BB2.6. Đã đọc lại báo cáo readiness, bộ dữ liệu SIMULATED, phiếu định danh, phiếu tiếp nhận, crosswalk, bộ tiêu chí và các tệp mã nguồn liên quan trước khi lập đặc tả.

Đã tạo:
- `docs/product/ATTP-V1-BB2.6-integration-test-specification.md`.
- Đặc tả luồng mục tiêu 12 bước; phân biệt rõ luồng mục tiêu với chức năng hiện có.
- Mô hình dữ liệu logic (không phải schema triển khai), trạng thái dữ liệu/hồ sơ, Human-gate và nhật ký.
- Ma trận điều kiện chấp nhận cho 10 ca SIM-TEST-01..10; quy tắc PASS/FAIL/BLOCKED/NOT_RUN.
- Yêu cầu cách ly SIMULATED ở môi trường, API và đầu ra; nếu chưa chứng minh cách ly thì không nạp dữ liệu vào hệ thống có hồ sơ thật.
- Kế hoạch T0–T7, tiêu chí nghiệm thu, 7 quyết định cần phê duyệt và danh sách rủi ro.
- Ghi nhận hiện trạng mã nguồn được đọc: luồng DocumentAuditor hiện có là xử lý tài liệu tổng quát qua `/api/parse-document` và `/api/audit-document`; chưa chứng minh có phân hệ BB2.6 quản lý cơ sở/SKU/bằng chứng. Không suy diễn các chức năng dùng chung là đã đáp ứng nghiệp vụ BB2.6.
- Trạng thái đặc tả: DỰ THẢO, chưa có phê duyệt DEC-01..07; chưa chạy test, chưa thay đổi code/API/schema, Supabase, Vercel hoặc Production. Hồ sơ cơ sở thực tế vẫn G0.

Commit tạo đặc tả: `0ce9c4b65ebe56ae8152a4777fcab6499e1afc0b`.



## 14.8. Sổ đăng ký quyết định và bộ hồ sơ trình phê duyệt BB2.6 (02/12/2026)

Kiểm tra cây Git trên nhánh review xác nhận đặc tả tích hợp tại mục 14.7 đã liệt kê 07 quyết định DEC-01..DEC-07, nhưng chưa có tài liệu riêng để trình xem xét và ghi nhận kết quả/điều kiện phê duyệt. Không tự ghi nhận quyết định thay người có thẩm quyền.

Đã tạo:
- `docs/product/ATTP-V1-BB2.6-decision-register-and-approval-pack.md`.
- Chuyển 07 DEC thành sổ đăng ký có nội dung cần quyết định, phương án đề xuất, điều kiện/kiểm soát, mặc định an toàn và trường ghi nhận kết quả/người duyệt/ngày/căn cứ.
- Bổ sung trình tự cổng quyết định, danh mục bằng chứng cần thu thập trước khi trình ký và điều kiện dừng.
- Làm rõ DEC-04 (thay đổi code/API) chưa được phép triển khai; DEC-07 (nghiệm thu) chỉ có thể quyết định sau khi có kết quả chạy test và bằng chứng thực tế.
- Đề xuất phương án an toàn: chỉ chấp thuận chuẩn bị/khảo sát theo từng cổng; không suy diễn thành phê duyệt code, schema, môi trường hoặc vận hành.
- Trạng thái cả 07 quyết định vẫn CHỜ XEM XÉT/CHƯA ĐỦ ĐIỀU KIỆN; không có chữ ký, ngày duyệt hoặc kết quả được tự điền.

Trạng thái sau cập nhật:
- Đã có đủ tài liệu để trình xem xét 07 quyết định ở mức hồ sơ dự thảo.
- Chưa có DEC nào được phê duyệt; chưa chạy 10 ca test; hồ sơ cơ sở thực tế vẫn G0.
- Không thay đổi code/API/schema/migration, Supabase, Vercel, secrets hoặc Production.


## 14.9. Rà soát mức sẵn sàng trình phê duyệt BB2.6 (02/12/2026)

Kiểm tra lại cây Git xác nhận đã có sổ đăng ký quyết định tại mục 14.8; chưa có hồ sơ ghi nhận phê duyệt DEC-01..DEC-07 hoặc bằng chứng cho thấy các cổng môi trường, mapping dữ liệu, phân quyền/audit trail và thực thi test đã hoàn tất.

Đã hoàn thiện tài liệu `ATTP-V1-BB2.6-decision-register-and-approval-pack.md` bằng mục 9 — Phiếu tự kiểm tra mức sẵn sàng trước khi trình phê duyệt:
- Xác nhận đặc tả, báo cáo readiness và bộ dữ liệu giả lập đã có trong repo.
- Đánh dấu rõ bằng chứng môi trường test cô lập, mapping dữ liệu hiện hữu, ma trận quyền/audit trail, đề xuất kỹ thuật, log thực thi và biên bản nghiệm thu chưa có trong hồ sơ đã kiểm tra.
- Xác định DEC-01 là nội dung có thể trình xin ý kiến trước; DEC-02/03/05 cần bằng chứng khảo sát; DEC-04 cần đề xuất kỹ thuật riêng; DEC-07 chỉ được quyết định sau thực thi.
- Không coi thiếu tài liệu trong repo là bằng chứng chắc chắn rằng hoạt động chưa từng diễn ra ở nơi khác; trạng thái được giới hạn là “chưa có trong hồ sơ đã kiểm tra”.

Kết luận: đã hoàn thiện bước chuẩn bị hồ sơ trình duyệt ở mức tài liệu. Chưa có quyết định nào được xác nhận là đã phê duyệt; chưa chạy test, chưa thay đổi code/API/schema, Supabase, Vercel hoặc Production. Hồ sơ cơ sở thực tế vẫn G0.


## 14.10. Phiếu trình xem xét DEC-01 BB2.6 (02/12/2026)

Rà soát mục 14.9 xác định bước khả thi tiếp theo là trình xin ý kiến DEC-01; chưa có quyết định được ghi nhận trong repo. Đã lập phiếu riêng:
- `docs/product/ATTP-V1-BB2.6-DEC-01-submission-note.md`.
- Phiếu dẫn chiếu đặc tả tích hợp phiên bản 1.0 và SHA; trình bày nội dung xin chấp thuận phạm vi cùng 10 ca SIM-TEST-01..10.
- Nêu rõ đề xuất chỉ chấp thuận phạm vi/tiêu chí để chuyển sang khảo sát các cổng sau; không phải phê duyệt code/API/schema, môi trường, nạp dữ liệu, kiểm thử tích hợp hoặc vận hành.
- Bổ sung điều kiện an toàn, danh mục tài liệu kèm theo và vùng ghi nhận kết quả/người có thẩm quyền/căn cứ/ngày/chữ ký; không tự điền kết quả phê duyệt.
- Trạng thái phiếu: dự thảo; DEC-01 vẫn CHỜ XEM XÉT. 10 ca vẫn chưa thực thi; hồ sơ cơ sở thực tế vẫn G0.
- Không thay đổi code/API/schema/migration, Supabase, Vercel, secrets hoặc Production.

## 14.11. Rà soát đề xuất bước tiếp theo và cập nhật hồ sơ DEC-01..07 (02/12/2026)

Đã kiểm tra lại branch, 15 commit gần nhất, cây thư mục và fetch trực tiếp phiếu DEC-01, sổ quyết định, đặc tả tích hợp cùng ba tài liệu mới về mapping, phương án kỹ thuật và kiểm thử.

Kết quả kiểm tra:
- HEAD trước cập nhật: `ad5a40e8a1f86771ae3408109c82e608ecf18824`; ba commit mới nhất trước lần rà soát lần lượt tạo báo cáo mapping chỉ đọc, dự thảo phương án kỹ thuật và bộ hồ sơ kiểm thử.
- Phiếu DEC-01 vẫn ghi DỰ THẢO TRÌNH XEM XÉT — CHƯA PHÊ DUYỆT; chưa có kết quả, người phê duyệt, ngày hoặc biên bản được ghi nhận.
- Sổ quyết định vẫn ghi DEC-01 CHỜ XEM XÉT; DEC-02/03/05/06 chưa đủ điều kiện/bằng chứng; DEC-04 chưa được phép triển khai; DEC-07 chưa đủ điều kiện.
- Báo cáo mapping mới chỉ là khảo sát tĩnh repository và mapping logic; chưa xác minh project Supabase đang liên kết, chưa truy vấn catalog hiện hành, chưa lập mapping vật lý.
- Dự thảo kỹ thuật không thay thế phê duyệt DEC-04. Bộ hồ sơ kiểm thử không thay thế phê duyệt DEC-02/06; 10 ca SIM-TEST vẫn NOT_RUN.

Đã cập nhật sổ đăng ký quyết định tại mục 10 để phân biệt rõ: việc đã hoàn thành, bằng chứng còn thiếu, trạng thái từng DEC và bước tiếp theo được phép. Không tạo lại tài liệu đã có.

Kết luận: đã hoàn thành phần khảo sát chỉ đọc trong phạm vi repository và chuẩn bị hồ sơ tài liệu. **Chưa đủ căn cứ để kết nối/khảo sát Supabase, xác nhận môi trường, nạp dữ liệu hoặc chạy test** khi chưa có quyết định/cho phép tương ứng. Điểm chặn là DEC-01 và việc xác định phạm vi cho phép khảo sát tiếp theo. Không thay đổi code/API/schema/migration, Supabase, Vercel, secrets hoặc Production.
