# ĐỐI CHIẾU TỪNG DÒNG MẪU VÀ HƯỚNG DẪN — BB2.6
## Cơ sở sản xuất chế biến muối

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày lập: 02/12/2026
- Phiên bản: 1.0-draft
- Tài liệu nguồn tiêu chí: `docs/product/ATTP-V1-BB2.6-programmable-criteria.md`
- SHA tài liệu nguồn tại thời điểm đối chiếu: `01246c7f379b61daca68997c2159f38249261979`
- Trạng thái: Đã lập bảng truy vết vòng 1; chưa phải phê duyệt căn cứ pháp lý/cấu hình chạy thật.

## 1. Kết quả kiểm tra tồn tại và phạm vi

Đã kiểm tra trực tiếp danh mục `docs/product` trên nhánh `safety-review/attp-audit-hardening`. Tại thời điểm kiểm tra:
- Đã có `ATTP-V1-BB2.6-programmable-criteria.md`.
- Chưa có `ATTP-V1-BB2.6-line-by-line-crosswalk.md`.
- Đã có báo cáo tổng kiểm toán `ATTP-V1-cross-template-audit-report.md`, trong đó ghi BB2.6 có 6 nhóm, 89 tiêu chí, 60 tình huống kiểm thử, 18 bước SOP và việc đối chiếu từng dòng mẫu/hướng dẫn vẫn là việc phải làm.

Vì vậy, không tạo lại đặc tả 89 tiêu chí; tài liệu này hoàn thiện phần còn thiếu là đối chiếu nguồn gốc từng tiêu chí và từng phần của biểu mẫu.

## 2. Nguồn đối chiếu

1. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.6 và hướng dẫn thẩm định cơ sở sản xuất chế biến muối.
2. Tài liệu người dùng cung cấp: `12.1. Phu luc kem TT 17-2024-BNN(1).doc`, trang PDF 195–211:
   - Trang 195–200: biểu mẫu BB2.6, phần I–VIII.
   - Trang 201–202: phạm vi, cách ghi, nguyên tắc đánh giá, phân loại.
   - Trang 203–211: hướng dẫn chi tiết nhóm 1–6.
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT được dùng làm nguồn hợp nhất tham chiếu trong bộ hồ sơ dự án. Việc xác định văn bản sửa đổi/thay thế phát sinh sau ngày hợp nhất và hiệu lực theo ngày thẩm định vẫn phải được kiểm tra độc lập trước khi cấu hình.
4. Đặc tả tiêu chí BB2.6 trên nhánh review, SHA nêu ở đầu tài liệu.

**Giới hạn nguồn:** bảng này truy vết theo mẫu/hướng dẫn trong tài liệu nguồn đã cung cấp. Không tự tuyên bố mọi QCVN/TCVN hoặc quy định chuyên ngành về muối, nước, phụ gia, i-ốt, kim loại nặng, nhãn, sức khỏe và môi trường đã được khóa phiên bản.

## 3. Cấu trúc nguyên bản của biểu mẫu

### 3.1. Phần I — Thông tin chung (trang 195)

Các trường nguyên bản:
1. Tên cơ sở;
2. Địa chỉ;
3. Số điện thoại (nếu có);
4. Mã số;
5. Mặt hàng;
6. Ngày thẩm định;
7. Thành phần Đoàn thẩm định;
8. Đại diện cơ sở.

**Đối chiếu:** các trường này là dữ liệu định danh phiên thẩm định, không phải tiêu chí đạt/không đạt. Hệ thống phải liên kết cơ sở–địa điểm–sản phẩm–đoàn–lần thẩm định; không tự dùng mã hồ sơ nội bộ thay cho mã số trên mẫu khi chưa có quy tắc được duyệt.

### 3.2. Phần II — Kết quả thẩm định hồ sơ hành chính, pháp lý (trang 195)

Mẫu có ba nội dung:
1. Giấy chứng nhận đăng ký doanh nghiệp hoặc giấy tờ có pháp lý tương đương (có/không; số; ngày cấp);
2. Xác nhận tập huấn kiến thức ATTP của chủ cơ sở và người trực tiếp sản xuất, kinh doanh;
3. Xác nhận đủ sức khỏe của chủ cơ sở và người trực tiếp sản xuất, kinh doanh do cơ sở y tế cấp huyện trở lên cấp.

**Kiểm soát bắt buộc:**
- Đây là trường thể hiện trong mẫu thẩm định năm 2024; không mặc nhiên biến cả ba thành thành phần hồ sơ nộp ban đầu của TTHC hiện hành.
- Phải tách: (a) thành phần hồ sơ TTHC nộp; (b) tài liệu cơ sở phải lưu; (c) bằng chứng Đoàn xem xét tại cơ sở; (d) thông tin hành chính để định danh.
- Đối với tập huấn/sức khỏe, tiêu chí BB26-03-02 và BB26-03-03 chỉ được đánh giá theo nghĩa vụ, đối tượng và hình thức đang có hiệu lực tại ngày thẩm định; nếu chưa khóa được căn cứ thì trạng thái là CẦN XÁC MINH, không tự kết luận thiếu hồ sơ.

### 3.3. Phần III — Kết quả thẩm định điều kiện bảo đảm ATTP (trang 196–198)

Mẫu có đúng 6 nhóm theo thứ tự:

| Nhóm | Tên nhóm nguyên bản rút gọn | Điều khoản tham chiếu ghi trên mẫu |
|---|---|---|
| 1 | Địa điểm, kết cấu nhà xưởng, bố trí dây chuyền chế biến | Luật ATTP Điều 19 khoản 1 điểm a, b; Điều 25 khoản 2; QCKT tương ứng (nếu có) |
| 2 | Trang thiết bị chế biến | Luật ATTP Điều 19 khoản 1 điểm c, d; QCKT tương ứng (nếu có) |
| 3 | Người trực tiếp chế biến, điều kiện vệ sinh | Luật ATTP Điều 19 khoản 1 điểm e; QCKT tương ứng (nếu có) |
| 4 | Nguyên liệu và các yếu tố đầu vào trong quá trình chế biến | Luật ATTP Điều 10 khoản 1, khoản 2 điểm a; Điều 19 khoản 1 điểm b; QCKT tương ứng (nếu có) |
| 5 | Bao gói, ghi nhãn, bảo quản, vận chuyển | Luật ATTP Điều 10 khoản 2 điểm b, c; Điều 18; Điều 20 khoản 1; QCKT tương ứng (nếu có) |
| 6 | Ghi chép và truy xuất nguồn gốc | Luật ATTP Điều 11 khoản 2; Điều 19 khoản 1 điểm đ; QCKT tương ứng (nếu có) |

**Lưu ý:** điều khoản tham chiếu ở trên được chép theo trường “Điều khoản tham chiếu” của mẫu BB2.6; không thay thế việc kiểm tra văn bản hợp nhất, sửa đổi và quy chuẩn tương ứng đang có hiệu lực.

### 3.4. Phần IV — Nhóm chỉ tiêu không đánh giá và lý do (trang 198)

Phải giữ riêng trường này. Với mỗi nhóm/tiêu chí không đánh giá, lưu:
- mã tiêu chí/nhóm;
- lý do không đánh giá;
- điều kiện/phạm vi khiến không áp dụng;
- bằng chứng xác minh;
- người xác nhận và thời điểm.

Không tự chuyển “không đánh giá/không áp dụng” thành “Đạt”. Không loại tiêu chí chỉ vì hồ sơ không có tài liệu nếu tiêu chí cần quan sát/phỏng vấn/đánh giá thực tế.

### 3.5. Phần V — Lấy mẫu và chỉ định chỉ tiêu phân tích (trang 198)

Mẫu yêu cầu ghi thông tin mẫu lấy (loại mẫu, số lượng, tình trạng bao gói, bảo quản...) và chỉ định chỉ tiêu phân tích, kèm Biên bản lấy mẫu.

**Cổng quyền:** AI chỉ có thể trích xuất/đối chiếu hồ sơ kiểm nghiệm đã có và chuẩn bị dữ liệu. Quyết định lấy mẫu, mẫu nào, chỉ tiêu phân tích, phương pháp thử và việc lập/ký biên bản lấy mẫu thuộc Đoàn/người có thẩm quyền theo quy định. Không tự đặt ngưỡng kim loại nặng, i-ốt, độ ẩm hoặc chất lượng nước.

### 3.6. Phần VI — Ý kiến của Đoàn thẩm định (trang 198–199)

Gồm:
1. Nhận xét về điều kiện bảo đảm ATTP;
2. Đề xuất kết quả đánh giá Đạt/Không đạt, kèm việc xác định có thể/không thể khắc phục trong thời hạn phải cấp giấy;
3. Nội dung cần khắc phục, thời hạn khắc phục, báo cáo khắc phục.

AI chỉ tạo dự thảo có trích dẫn bằng chứng và căn cứ; Đoàn/người có thẩm quyền xác nhận kết quả, khả năng khắc phục và thời hạn. Không tự biến trạng thái nội bộ của AI thành kết quả chính thức của mẫu.

### 3.7. Phần VII — Ý kiến của đại diện cơ sở (trang 199)

Giữ nguyên ý kiến của đại diện cơ sở, số bản, nơi giao, chữ ký và ngày tháng. Hệ thống không được tự tạo ý kiến đồng ý, tự ký, hoặc bỏ qua trường hợp đại diện có ý kiến khác với Đoàn.

### 3.8. Phần VIII — Thẩm tra báo cáo khắc phục (trang 200)

Áp dụng đối với trường hợp điểm chưa phù hợp có thể khắc phục trong thời hạn phải cấp Giấy chứng nhận và sau khi nhận báo cáo khắc phục. Trường thông tin gồm cơ sở, mã số, ngày thẩm định, số/ngày văn bản báo cáo, ngày nhận, bảng đối chiếu từng nội dung cần khắc phục–biện pháp của cơ sở–đánh giá của Đoàn và nhận xét kết quả.

Không kích hoạt phần VIII nếu không thuộc trường hợp áp dụng. Bằng chứng khắc phục phải liên kết đúng phát hiện ban đầu; không tự đóng phát hiện chỉ vì cơ sở đã tải lên một tệp.

## 4. Bảng đối chiếu 89 tiêu chí nguyên tử

**Quy ước phân loại:**
- “Đối ứng yêu cầu mẫu/hướng dẫn”: nội dung phản ánh yêu cầu trực tiếp hoặc phần cụ thể được hướng dẫn nêu.
- “Phân rã/bằng chứng hỗ trợ”: trường dữ liệu, bước kiểm tra hoặc biện pháp quản trị giúp chứng minh yêu cầu; không tự tạo nghĩa vụ phải có giấy tờ/biểu mẫu riêng.
- “Có điều kiện”: chỉ áp dụng khi hoạt động/sản phẩm/tài liệu thuộc phạm vi hoặc khi căn cứ đúng đối tượng đã được xác minh.

**Kiểm đếm trực tiếp từ bảng tiêu chí nguồn:** 89 mã duy nhất, liên tục theo nhóm: Nhóm 1 = 18; Nhóm 2 = 13; Nhóm 3 = 13; Nhóm 4 = 17; Nhóm 5 = 15; Nhóm 6 = 13. Tổng = 89. Số lượng này là số tiêu chí phân rã nội bộ, không phải 89 nghĩa vụ pháp lý độc lập.


### Nhóm 1 — Địa điểm, kết cấu nhà xưởng, bố trí dây chuyền chế biến

| Mã tiêu chí | Nội dung tiêu chí trong đặc tả | Dấu vết mẫu/hướng dẫn gốc | Phân loại/giới hạn áp dụng |
|---|---|---|---|
| BB26-01-01 | Địa điểm có phù hợp quy mô và loại hình chế biến muối không? | BB2.6 III nhóm 1; hướng dẫn D.1.1–1.3, trang 203–204 — Yêu cầu gốc: địa điểm phù hợp; việc phù hợp quy mô là cách phân rã để Đoàn xem xét, không tự đặt định mức diện tích. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-02 | Diện tích khu chế biến có phù hợp công suất và công năng không? | BB2.6 III nhóm 1; hướng dẫn D.1.1–1.3 — Phân rã diện tích phù hợp quy mô; không tự đặt số m² tối thiểu. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-03 | Có khoảng cách thích hợp với nguồn gây độc hại, ô nhiễm và yếu tố gây hại không? | BB2.6 III nhóm 1; hướng dẫn D.1.1–1.3 — Yêu cầu gốc về khoảng cách an toàn với nguồn độc hại/ô nhiễm; phải đánh giá theo hiện trạng, không tự tạo bán kính. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-04 | Cơ sở có bị ngập nước hoặc đọng nước ảnh hưởng hoạt động không? | Hướng dẫn D.1.3, trang 204 — Dấu hiệu hiện trạng bổ trợ cho đánh giá địa điểm; cần ghi nhận thời điểm, vị trí, mức độ và bằng chứng. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-05 | Kết cấu nhà xưởng có vững chắc, phù hợp quy mô không? | BB2.6 III nhóm 1; hướng dẫn D.1.1 — Phân rã kết cấu nhà xưởng phù hợp tính chất, quy mô chế biến. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-06 | Nền có phẳng, nhẵn, cứng, chịu tải và dễ vệ sinh không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu cụ thể về nền phẳng, nhẵn, cứng, chịu tải, dễ vệ sinh. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-07 | Nền có thoát nước, không đọng nước và hạn chế trơn trượt không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu nền thoát nước, không đọng nước, hạn chế trơn trượt; không tự thêm thông số kỹ thuật. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-08 | Tường có vật liệu phù hợp, dễ vệ sinh và được bảo trì không? | Hướng dẫn D.1.3, trang 203–204 — Yêu cầu tường/nền/trần bằng vật liệu phù hợp, dễ vệ sinh, bảo trì tốt. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-09 | Trần/mái có bền chắc, không dột, thấm, rạn nứt hoặc mốc không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu trần/mái bền chắc, không dột, thấm, rạn nứt, rêu mốc, đọng nước. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-10 | Trần/mái có ngăn bụi bẩn, nước mưa rơi vào sản phẩm không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu ngăn nước mưa, bụi bẩn từ phía trên rơi xuống. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-11 | Cửa ra vào/cửa sổ có bề mặt dễ vệ sinh không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu cửa ra vào/cửa sổ nhẵn, phẳng, thuận tiện vệ sinh. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-12 | Lưới bảo vệ có được lắp tại vị trí cần thiết để ngăn côn trùng, động vật gây hại không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu lưới bảo vệ tại nơi cần thiết để ngăn côn trùng/động vật gây hại. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-13 | Nguồn sáng và cường độ chiếu sáng có đáp ứng yêu cầu áp dụng không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu nguồn sáng/cường độ sáng theo quy định áp dụng; chưa được tự điền con số khi chưa xác định căn cứ. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-14 | Bóng đèn tại khu vực sản phẩm có được che chắn an toàn không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu bóng đèn được che chắn an toàn. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-15 | Thông gió có phù hợp yêu cầu bảo quản nguyên liệu và sản phẩm không? | Hướng dẫn D.1.3, trang 204 — Yêu cầu thông gió phù hợp yêu cầu bảo quản nguyên liệu/sản phẩm. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-16 | Khu vực chế biến có bố trí theo quy trình công nghệ, hạn chế nhiễm chéo không? | BB2.6 III nhóm 1; hướng dẫn D.1.1 — Yêu cầu bố trí khu chế biến theo quy trình công nghệ, nguyên tắc một chiều, hạn chế lây nhiễm. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-17 | Khu vực phụ trợ có được bố trí không gây ảnh hưởng đến khu chế biến không? | BB2.6 III nhóm 1; hướng dẫn D.1.2 — Phân rã khu vực phụ trợ; chỉ đánh giá phần có liên quan và có khả năng ảnh hưởng ATTP. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-01-18 | Nguồn nước sạch dùng trong chế biến có được bố trí, cấp đến nơi sử dụng phù hợp không? | BB2.6 III nhóm 1; hướng dẫn D.1.1 — Liên quan yêu cầu có nước sạch đáp ứng QCKT tương ứng; chất lượng nước phải chấm chính tại nhóm 4, tránh chấm trùng. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |

### Nhóm 2 — Trang thiết bị chế biến

| Mã tiêu chí | Nội dung tiêu chí trong đặc tả | Dấu vết mẫu/hướng dẫn gốc | Phân loại/giới hạn áp dụng |
|---|---|---|---|
| BB26-02-01 | Thiết bị có đủ cho công đoạn sơ chế, chế biến, đóng gói, bảo quản và vận chuyển thuộc phạm vi cơ sở không? | BB2.6 III nhóm 2; hướng dẫn D.2.1–2.3, trang 204–205 — Yêu cầu đủ trang thiết bị phù hợp các công đoạn thực tế; không yêu cầu thiết bị không phát sinh từ quy trình. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-02 | Thiết bị có thiết kế, chế tạo phù hợp mục đích sử dụng và điều kiện ATTP không? | BB2.6 III nhóm 2; hướng dẫn D.2.1–2.3 — Yêu cầu thiết bị được thiết kế/chế tạo phù hợp, bảo đảm ATTP. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-03 | Bề mặt tiếp xúc trực tiếp với muối/sản phẩm có làm từ vật liệu phù hợp không? | BB2.6 III nhóm 2; hướng dẫn D.2.1–2.3 — Yêu cầu vật liệu bề mặt tiếp xúc trực tiếp phù hợp. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-04 | Vật liệu tiếp xúc có bền, dễ vệ sinh và không ảnh hưởng chất lượng sản phẩm không? | Hướng dẫn D.2.1–2.3, trang 205 — Yêu cầu vật liệu bền, dễ vệ sinh, không ảnh hưởng chất lượng sản phẩm. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-05 | Thiết bị, dụng cụ có được duy trì tình trạng vệ sinh không? | BB2.6 III nhóm 2; hướng dẫn D.2.1–2.3 — Yêu cầu tình trạng vệ sinh thiết bị/dụng cụ. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-06 | Thiết bị có được bảo trì, sửa chữa phù hợp không? | Hướng dẫn D.2.1–2.3, trang 205 — Bảo trì tốt là yêu cầu thực chất; không tự yêu cầu một loại sổ bảo trì cụ thể nếu không có căn cứ. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-07 | Có đủ dụng cụ, phương tiện rửa và khử trùng không? | BB2.6 III nhóm 2; hướng dẫn D.2.1 — Yêu cầu đủ dụng cụ/phương tiện rửa và khử trùng. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-08 | Có phương tiện/hóa chất sát trùng được định danh và sử dụng đúng hướng dẫn không? | BB2.6 III nhóm 2; hướng dẫn D.2.1 — Liên hệ nước sát trùng/khử trùng; không mặc định một hóa chất hoặc nồng độ nếu chưa có căn cứ áp dụng. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-09 | Có thiết bị phòng, chống côn trùng và động vật gây hại phù hợp không? | BB2.6 III nhóm 2; hướng dẫn D.2.1 — Yêu cầu thiết bị phòng, chống côn trùng và động vật gây hại phù hợp. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-10 | Có hệ thống thu gom, xử lý chất thải phù hợp hoạt động không? | BB2.6 III nhóm 2; hướng dẫn D.2.1 — Yêu cầu có hệ thống xử lý chất thải; phân định riêng nghĩa vụ môi trường. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-11 | Dụng cụ có dấu hiệu nhận diện để phân biệt mục đích sử dụng khi cần không? | Hướng dẫn D.2.3, trang 205 — Hướng dẫn nêu có dấu hiệu phân biệt dụng cụ; áp dụng khi cần để ngăn lẫn chéo. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-12 | Thiết bị, dụng cụ có đủ số lượng và được sắp xếp đúng nơi quy định không? | Hướng dẫn D.2.3, trang 205 — Hướng dẫn nêu thiết bị đủ số lượng, có nơi bảo quản và sắp xếp đúng quy định. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-02-13 | Có hồ sơ vệ sinh, bảo trì, sửa chữa thiết bị khi cơ sở có thực hiện không? | Hướng dẫn D.2.1–2.3 — Hồ sơ vệ sinh/bảo trì là bằng chứng hỗ trợ nếu cơ sở có lập; không biến thành giấy tờ bắt buộc độc lập chỉ từ câu hỏi này. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |

### Nhóm 3 — Người trực tiếp chế biến, điều kiện vệ sinh

| Mã tiêu chí | Nội dung tiêu chí trong đặc tả | Dấu vết mẫu/hướng dẫn gốc | Phân loại/giới hạn áp dụng |
|---|---|---|---|
| BB26-03-01 | Đã xác định được người trực tiếp sơ chế, chế biến muối và người phụ trách không? | BB2.6 II.2–3 và III nhóm 3; hướng dẫn D.3.1–3.3, trang 206–207 — Định danh người trực tiếp chế biến/phạm vi lao động; là bước xác định đối tượng đánh giá. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-02 | Người trực tiếp chế biến có kiến thức ATTP theo yêu cầu pháp luật hiện hành không? | BB2.6 II.2 và III nhóm 3; hướng dẫn D.3.1–3.3 — Mẫu đề cập xác nhận tập huấn; hướng dẫn nêu kiến thức ATTP. Không tự biến giấy xác nhận trong mẫu 2024 thành thành phần hồ sơ TTHC hiện hành. | Có điều kiện; khóa căn cứ theo đối tượng/sản phẩm/ngày |
| BB26-03-03 | Nghĩa vụ khám sức khỏe của người trực tiếp chế biến đã được thực hiện theo quy định hiện hành chưa? | BB2.6 II.3 và III nhóm 3; hướng dẫn D.3.1–3.3 — Mẫu/hướng dẫn đề cập sức khỏe; phải kiểm tra nghĩa vụ, đối tượng và hình thức theo pháp luật hiện hành, không tự yêu cầu giấy theo mẫu cũ. | Có điều kiện; khóa căn cứ theo đối tượng/sản phẩm/ngày |
| BB26-03-04 | Có bảo hộ lao động phù hợp công việc không? | Hướng dẫn D.3.1–3.3, trang 206–207 — Yêu cầu bảo hộ lao động phù hợp công việc. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-05 | Có nơi thay bảo hộ lao động phù hợp không? | Hướng dẫn D.3.1–3.3, trang 206–207 — Yêu cầu có nơi thay bảo hộ lao động. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-06 | Có vòi nước rửa tay tại khu vực sản xuất không? | Hướng dẫn D.3.1–3.3, trang 207 — Yêu cầu vòi nước rửa tay tại khu vực sản xuất. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-07 | Có xà phòng và phương tiện vệ sinh tay phù hợp không? | Hướng dẫn D.3.1–3.3, trang 207 — Yêu cầu xà phòng và phương tiện vệ sinh tay. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-08 | Có phương tiện khử trùng tay khi cần theo quy trình không? | Hướng dẫn D.3.1–3.3, trang 207 — Hướng dẫn yêu cầu phương tiện rửa/khử trùng tay; áp dụng theo quy trình thực tế. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-09 | Nhà vệ sinh có đủ nước và được duy trì vệ sinh không? | Hướng dẫn D.3.1–3.3, trang 207 — Yêu cầu nhà vệ sinh có đủ nước và được duy trì vệ sinh. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-10 | Nhà vệ sinh có thùng rác và giấy chuyên dụng/phương tiện cần thiết không? | Hướng dẫn D.3.1–3.3, trang 207 — Hướng dẫn nêu thùng rác và giấy chuyên dụng/phương tiện cần thiết. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-11 | Có quy định vệ sinh cá nhân và vệ sinh khu vực làm việc không? | BB2.6 III nhóm 3; hướng dẫn D.3.1–3.3 — Yêu cầu có quy định và thực hiện đúng quy định vệ sinh; đánh giá quy định thực chất, không áp mẫu giấy tự đặt. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-12 | Người lao động có thực hiện đúng quy định vệ sinh trong thao tác không? | Hướng dẫn D.3.1–3.3 — Đánh giá thực hành vệ sinh thực tế qua quan sát/phỏng vấn. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-03-13 | Các điều kiện vệ sinh có được bảo trì, khắc phục khi hư hỏng không? | Hướng dẫn D.3.1–3.3 — Duy trì điều kiện vệ sinh; ghi nhận hư hỏng và việc khắc phục, không tự đặt biểu mẫu. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |

### Nhóm 4 — Nguyên liệu và các yếu tố đầu vào trong quá trình chế biến muối, muối i-ốt (muối thực phẩm) và các sản phẩm muối

| Mã tiêu chí | Nội dung tiêu chí trong đặc tả | Dấu vết mẫu/hướng dẫn gốc | Phân loại/giới hạn áp dụng |
|---|---|---|---|
| BB26-04-01 | Nguyên liệu muối đầu vào có nguồn gốc, xuất xứ xác định được không? | BB2.6 III nhóm 4; hướng dẫn D.4.1–4.3, trang 207–208 — Yêu cầu nguyên liệu có nguồn gốc, xuất xứ rõ ràng. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-04-02 | Thông tin nhà cung cấp nguyên liệu có được ghi nhận không? | Hướng dẫn D.4.2–4.3, trang 208 — Thông tin nhà cung cấp là trường dữ liệu cần để chứng minh nguồn gốc; không đồng nhất một loại chứng từ duy nhất. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-04-03 | Nguyên liệu đầu vào có phù hợp mục đích chế biến loại sản phẩm đã công bố không? | BB2.6 III nhóm 4; hướng dẫn D.4.1 — Yêu cầu nguyên liệu đáp ứng yêu cầu để chế biến đúng loại sản phẩm. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-04-04 | Tình trạng nguyên liệu khi tiếp nhận có được kiểm tra và ghi nhận không? | Hướng dẫn D.4.2–4.3 — Phân rã kiểm tra tình trạng nguyên liệu thực tế; ghi nhận lô, thời điểm và kết quả. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-04-05 | Có tiêu chí tiếp nhận/từ chối nguyên liệu không phù hợp không? | Hướng dẫn D.4.1–4.3 — Kiểm soát tiếp nhận/từ chối là biện pháp quản lý để chứng minh phù hợp; không coi quy trình văn bản riêng là nghĩa vụ nếu không có căn cứ. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-04-06 | Có đủ nước phục vụ chế biến theo quy mô hoạt động không? | BB2.6 III nhóm 4; hướng dẫn D.4.1 — Yêu cầu có đủ nước cho chế biến. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-04-07 | Chất lượng nước có đáp ứng quy chuẩn kỹ thuật áp dụng theo mục đích sử dụng không? | BB2.6 III nhóm 4; hướng dẫn D.4.1–4.3 — Yêu cầu nước đạt QCKT tương ứng; phải khóa quy chuẩn theo mục đích sử dụng. | Có điều kiện; khóa căn cứ theo đối tượng/sản phẩm/ngày |
| BB26-04-08 | Nguồn nước và dụng cụ chứa nước có được bảo vệ tránh nhiễm bẩn không? | Hướng dẫn D.4.2–4.3 — Bảo vệ nguồn nước/dụng cụ chứa tránh nhiễm bẩn là kiểm soát hỗ trợ yêu cầu chất lượng nước. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-04-09 | Kết quả phân tích nước (nếu có hoặc khi được yêu cầu) có xác định được nguồn, thời điểm và chỉ tiêu không? | Hướng dẫn D.4.2–4.3 — Kết quả phân tích là bằng chứng khi có/được yêu cầu; không mặc định mọi trường hợp phải có phiếu thử nghiệm. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-04-10 | Phụ gia thực phẩm (nếu sử dụng) có được định danh rõ không? | BB2.6 III nhóm 4; hướng dẫn D.4.1–4.3 — Phụ gia chỉ đánh giá nếu có sử dụng; phải định danh. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-04-11 | Phụ gia có thuộc danh mục được phép sử dụng cho đúng nhóm thực phẩm và mục đích không? | BB2.6 III nhóm 4; hướng dẫn D.4.1–4.3 — Yêu cầu phụ gia thuộc danh mục cho phép đối với đúng nhóm thực phẩm/mục đích. | Có điều kiện; khóa căn cứ theo đối tượng/sản phẩm/ngày |
| BB26-04-12 | Việc sử dụng phụ gia có tuân thủ điều kiện, mức sử dụng và hướng dẫn pháp luật hiện hành không? | BB2.6 III nhóm 4; hướng dẫn D.4.1–4.3 — Yêu cầu sử dụng đúng quy định hiện hành; chưa có ngưỡng/mức cụ thể trong đặc tả nếu chưa khóa căn cứ. | Có điều kiện; khóa căn cứ theo đối tượng/sản phẩm/ngày |
| BB26-04-13 | Hóa chất, phụ gia có được bảo quản riêng, có nhãn và tránh lẫn vào sản phẩm không? | Hướng dẫn D.4.2–4.3, trang 208 — Bảo quản hóa chất/phụ gia tách biệt là kiểm soát nguy cơ; phải phân biệt phụ gia thực phẩm và hóa chất vệ sinh. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-04-14 | Có kiểm soát nguy cơ kim loại nặng theo quy chuẩn/tiêu chuẩn áp dụng cho đúng sản phẩm không? | BB2.6 III nhóm 4 — Mẫu nêu kim loại nặng trong giới hạn cho phép; chưa chỉ rõ ngưỡng. Bắt buộc xác định đúng loại sản phẩm và QCVN/TCVN áp dụng trước khi so sánh. | Có điều kiện; khóa căn cứ theo đối tượng/sản phẩm/ngày |
| BB26-04-15 | Kết quả kiểm nghiệm kim loại nặng (nếu có/yêu cầu) có truy nguyên được mẫu, lô và phương pháp không? | BB2.6 III nhóm 4; hướng dẫn D.4.2–4.3 — Liên kết kết quả thử nghiệm với mẫu/lô/phương pháp; là kiểm soát tính đại diện, không thay quyết định lấy mẫu của Đoàn. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-04-16 | Sản phẩm có đáp ứng chỉ tiêu chất lượng theo tiêu chuẩn/quy chuẩn hoặc công bố hợp lệ áp dụng không? | Hướng dẫn D.4.1 — Sản phẩm muối đạt chất lượng theo công bố của đơn vị; phải đối chiếu tiêu chuẩn/quy chuẩn và công bố đúng hiệu lực. | Có điều kiện; khóa căn cứ theo đối tượng/sản phẩm/ngày |
| BB26-04-17 | Có quy trình xử lý nguyên liệu, nước hoặc phụ gia không phù hợp không? | Hướng dẫn D.4.1–4.3 — Biện pháp xử lý đầu vào không phù hợp là kiểm soát quản lý; không tự yêu cầu một mẫu biểu riêng. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |

### Nhóm 5 — Bao gói, ghi nhãn, bảo quản, vận chuyển

| Mã tiêu chí | Nội dung tiêu chí trong đặc tả | Dấu vết mẫu/hướng dẫn gốc | Phân loại/giới hạn áp dụng |
|---|---|---|---|
| BB26-05-01 | Vật liệu bao gói có nguồn gốc và định danh được không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3, trang 208–210 — Định danh vật liệu/nguồn gốc để kiểm tra an toàn bao gói. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-05-02 | Vật liệu bao gói có an toàn, phù hợp tiếp xúc với muối/sản phẩm không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3 — Yêu cầu vật liệu bao gói an toàn, phù hợp tiếp xúc trực tiếp. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-05-03 | Bao gói có đủ bền, chắc để bảo vệ sản phẩm khỏi nhiễm bẩn không? | Hướng dẫn D.5.1–5.3, trang 209–210 — Yêu cầu bao gói đủ bền, chắc bảo vệ sản phẩm khỏi lây nhiễm. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-05-04 | Bao gói có nguy cơ thôi nhiễm chất độc hại, mùi hoặc vị lạ vào sản phẩm không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3 — Yêu cầu không thôi nhiễm chất có hại, mùi/vị lạ vào sản phẩm. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-05-05 | Kho bao bì (nếu có) có sạch, khô và phù hợp bảo quản không? | Hướng dẫn D.5.2 — Kho bao bì nếu có thuộc phạm vi xem xét; không yêu cầu cơ sở phải có kho riêng. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-05-06 | Bao bì và vật liệu chứa đựng có được bảo quản tránh bụi bẩn, hóa chất và côn trùng không? | Hướng dẫn D.5.1–5.3 — Bảo quản vật liệu bao gói tránh nhiễm bẩn là cách chứng minh điều kiện an toàn. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-05-07 | Nhãn hàng hóa bao gói sẵn có đầy đủ nội dung theo quy định hiện hành không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3, trang 210 — Nhãn đầy đủ theo quy định hiện hành đối với hàng hóa bao gói sẵn. | Có điều kiện; khóa căn cứ theo đối tượng/sản phẩm/ngày |
| BB26-05-08 | Nội dung nhãn có thống nhất với tên, loại, thành phần, chất lượng và hồ sơ sản phẩm không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3 — Đối chiếu nhãn với sản phẩm, thành phần, công bố và hồ sơ; không tự suy ra nội dung nhãn bắt buộc ngoài luật. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-05-09 | Điều kiện bảo quản có phù hợp từng loại muối/sản phẩm muối không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3 — Yêu cầu điều kiện bảo quản phù hợp từng loại sản phẩm. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-05-10 | Kho/khu bảo quản có sạch, khô, thông thoáng và được sắp xếp hợp lý không? | Hướng dẫn D.5.1–5.3 — Yêu cầu thiết bị/phương tiện bảo quản sạch sẽ, sắp xếp hợp lý và vệ sinh. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-05-11 | Sản phẩm có được kê xếp, phân khu để tránh ẩm, nhiễm bẩn hoặc hư hỏng không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3 — Phân rã điều kiện bảo quản, kê xếp; đánh giá theo nguy cơ và tính chất sản phẩm. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-05-12 | Phương tiện vận chuyển có phù hợp với loại sản phẩm và bao gói không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3 — Yêu cầu phương tiện vận chuyển phù hợp loại sản phẩm; nếu thuê ngoài, xác minh trách nhiệm và kiểm soát. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-05-13 | Phương tiện vận chuyển có sạch, không có nguồn gây nhiễm bẩn không? | Hướng dẫn D.5.1–5.3 — Yêu cầu phương tiện sạch, vệ sinh, không gây nhiễm bẩn. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-05-14 | Việc bốc xếp, giao nhận có bảo vệ sản phẩm và bao bì khỏi hư hỏng không? | BB2.6 III nhóm 5; hướng dẫn D.5.1–5.3 — Bốc xếp/giao nhận là cách đánh giá việc bảo vệ sản phẩm; ghi nhận khi có bằng chứng. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-05-15 | Có hồ sơ theo dõi vệ sinh, bảo quản và vận chuyển khi cần không? | Hướng dẫn D.5.1–5.3 — Hồ sơ vệ sinh/bảo quản/vận chuyển là bằng chứng hỗ trợ; không tự coi nhật ký riêng là giấy tờ bắt buộc. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |

### Nhóm 6 — Ghi chép và truy xuất nguồn gốc

| Mã tiêu chí | Nội dung tiêu chí trong đặc tả | Dấu vết mẫu/hướng dẫn gốc | Phân loại/giới hạn áp dụng |
|---|---|---|---|
| BB26-06-01 | Có người được phân công quản lý hồ sơ chất lượng/ATTP không? | BB2.6 III nhóm 6; hướng dẫn D.6.1–6.3, trang 210–211 — Xác định người phụ trách là biện pháp tổ chức; không phải yêu cầu về chức danh nếu mẫu/pháp luật không quy định. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-06-02 | Có ghi chép nguồn gốc, xuất xứ nguyên liệu đầu vào không? | BB2.6 III nhóm 6; hướng dẫn D.6.1–6.3 — Yêu cầu lưu hồ sơ nguồn gốc, xuất xứ nguyên liệu. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-06-03 | Hồ sơ nguyên liệu thể hiện ngày mua, tên nguyên liệu, người bán, khối lượng và tình trạng nguyên liệu không? | Hướng dẫn D.6.1–6.3, trang 210–211 — Các trường ngày mua, tên nguyên liệu, người bán, khối lượng, tình trạng là dữ liệu cơ bản hướng dẫn nêu. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-06-04 | Có ghi chép phụ gia, hóa chất và vật liệu bao gói sử dụng không? | Hướng dẫn D.6.1–6.3 — Theo dõi phụ gia/bao bì khi có sử dụng; bằng chứng phục vụ truy xuất toàn bộ quá trình. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-06-05 | Có hồ sơ theo dõi công đoạn sản xuất/chế biến và lô sản phẩm không? | BB2.6 III nhóm 6; hướng dẫn D.6.1–6.3 — Yêu cầu tài liệu về quá trình sản xuất, kinh doanh; ghi nhận theo công đoạn/lô. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-06-06 | Có ghi nhận thông tin sản phẩm, ngày sản xuất và khối lượng sản xuất không? | Hướng dẫn D.6.1–6.3 — Dữ liệu sản phẩm/ngày/khối lượng hỗ trợ truy xuất; không áp định dạng sổ riêng. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-06-07 | Có ghi chép phân phối sản phẩm, gồm ngày, tên sản phẩm, người mua và khối lượng không? | Hướng dẫn D.6.1–6.3, trang 211 — Hướng dẫn yêu cầu hồ sơ phân phối: ngày, tên sản phẩm, người mua, khối lượng. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-06-08 | Có thể truy xuất ngược từ lô thành phẩm đến nguyên liệu/nhà cung cấp không? | BB2.6 III nhóm 6; hướng dẫn D.6.1–6.3 — Kiểm tra truy xuất ngược từ thành phẩm đến nguyên liệu/nhà cung cấp. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-06-09 | Có thể truy xuất xuôi từ nguyên liệu/lô đến các lô thành phẩm và khách hàng không? | BB2.6 III nhóm 6; hướng dẫn D.6.1–6.3 — Kiểm tra truy xuất xuôi từ nguyên liệu/lô đến thành phẩm/khách hàng. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-06-10 | Hồ sơ có được lưu giữ, bảo vệ và truy xuất khi cơ quan có thẩm quyền yêu cầu không? | BB2.6 III nhóm 6; hướng dẫn D.6.1–6.3 — Mẫu yêu cầu lưu giữ hồ sơ; không tự đặt thời hạn lưu cụ thể khi chưa có căn cứ đúng đối tượng. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-06-11 | Có biện pháp xử lý khi sản phẩm có vấn đề ATTP không? | Hướng dẫn D.6.1–6.3, trang 211 — Hướng dẫn nêu biện pháp xử lý khi sản phẩm có vấn đề ATTP. | Đối ứng yêu cầu mẫu/hướng dẫn hoặc phân rã thao tác |
| BB26-06-12 | Có hồ sơ về khiếu nại, thu hồi, cảnh báo hoặc xử lý sản phẩm không phù hợp khi phát sinh không? | Hướng dẫn D.6.1–6.3 — Khiếu nại/thu hồi/cảnh báo là dữ liệu phát sinh để chứng minh xử lý; không yêu cầu hồ sơ nếu chưa từng phát sinh. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |
| BB26-06-13 | Thông tin giữa phiếu nhập, sản xuất, tồn kho và phân phối có khớp nhau không? | BB2.6 III nhóm 6; hướng dẫn D.6.1–6.3 — Đối chiếu nhập–sản xuất–tồn–phân phối là phép thử truy xuất; sai lệch cần giải trình, không tự suy ra gian lận. | Phân rã/bằng chứng hỗ trợ; không tự tạo nghĩa vụ giấy tờ riêng |


## 5. Đối chiếu phần hướng dẫn đánh giá và phân loại (trang 201–211)

### 5.1. Cách ghi biên bản (trang 201)

Hướng dẫn yêu cầu ghi đầy đủ, thẩm tra và ghi chính xác; đánh giá “Đạt” hoặc “Không đạt”; diễn giải điểm không phù hợp và thời hạn khắc phục; dùng ký hiệu X hoặc √; sửa chữa trên biên bản phải có chữ ký Trưởng đoàn. Mục đề xuất phân loại phải ghi khả năng khắc phục; phần VIII chỉ dùng khi thuộc trường hợp nêu trong mẫu.

**Tác động hệ thống:** trường kết quả chính thức cần khóa quyền theo vai trò; mọi thay đổi phải lưu giá trị trước/sau, người sửa, thời điểm và lý do. AI không tự chấm kết quả cuối cùng hoặc tự sửa biên bản đã ký.

### 5.2. Nguyên tắc đánh giá (trang 201–202)

Nhóm chỉ tiêu được đánh giá đạt khi tuân thủ Luật ATTP, yêu cầu QCKT tương ứng và quy định thị trường nhập khẩu mà cơ sở có đăng ký xuất khẩu. Đoàn có thể đưa khuyến nghị cải tiến.

**Tác động hệ thống:** phải tách “yêu cầu bắt buộc” khỏi “khuyến nghị cải tiến”; khuyến nghị không tự chuyển thành lỗi không phù hợp.

### 5.3. Phân loại (trang 202)

- ĐẠT: đáp ứng đầy đủ yêu cầu và tất cả nhóm chỉ tiêu được đánh giá đều Đạt.
- KHÔNG ĐẠT: có ít nhất một nhóm được đánh giá có kết quả Không đạt.
- Trường hợp có thể khắc phục trong thời hạn phải cấp giấy: Đoàn ghi yêu cầu báo cáo khắc phục kèm bằng chứng; hướng dẫn nêu mốc thời gian phải bảo đảm để cơ quan thẩm quyền cấp giấy hoặc thông báo không đạt tính từ ngày nhận đủ hồ sơ hợp lệ là 15 ngày.

**Cảnh báo:** thời hạn 15 ngày phải được đọc cùng TTHC và văn bản hiện hành áp dụng tại thời điểm xử lý. Không để phần mềm tự tính/áp thời hạn nếu chưa khóa quy định thủ tục và ngày nhận đủ hồ sơ hợp lệ.

### 5.4. Hướng dẫn chi tiết nhóm 1–6

- Nhóm 1, trang 203–204: địa điểm, diện tích, khoảng cách nguồn ô nhiễm, không ngập/đọng nước, kết cấu, nền, trần/mái, cửa, lưới, ánh sáng, che chắn đèn, thông gió, bố trí khu chế biến.
- Nhóm 2, trang 204–205: đủ thiết bị; thiết kế/chế tạo phù hợp; vật liệu tiếp xúc; vệ sinh, bảo trì; dụng cụ rửa/khử trùng; phân biệt dụng cụ; đủ số lượng, nơi bảo quản.
- Nhóm 3, trang 206–207: kiến thức ATTP, khám sức khỏe theo quy định; bảo hộ và nơi thay; vòi nước, xà phòng; nhà vệ sinh có nước, thùng rác, giấy chuyên dụng; duy trì điều kiện vệ sinh.
- Nhóm 4, trang 207–208: nguyên liệu có nguồn gốc/xuất xứ; nước đủ và đạt QCKT; phụ gia thuộc danh mục cho phép và sử dụng đúng; sản phẩm đạt chất lượng theo công bố. Không suy diễn ngưỡng kỹ thuật.
- Nhóm 5, trang 208–210: vật liệu bao gói an toàn, không thôi nhiễm; nhãn đúng quy định; điều kiện/phương tiện bảo quản, vận chuyển phù hợp, hợp vệ sinh.
- Nhóm 6, trang 210–211: hồ sơ nguồn gốc nguyên liệu, phụ gia/bao bì khi có; hồ sơ phân phối gồm ngày, tên sản phẩm, người mua, khối lượng; biện pháp xử lý khi sản phẩm có vấn đề ATTP.

## 6. Phát hiện kiểm toán và nội dung phải hoàn thiện

| Mã | Phát hiện/điểm kiểm soát | Rủi ro | Hướng xử lý |
|---|---|---|---|
| BB26-AUD-01 | Phần II của mẫu 2024 có trường đăng ký, tập huấn, sức khỏe | Nhầm trường thẩm định với thành phần hồ sơ TTHC nộp | Tách hồ sơ nộp, tài liệu lưu và bằng chứng Đoàn; kiểm tra TTHC hiện hành |
| BB26-AUD-02 | Nhóm 1 có tiêu chí nguồn nước; nhóm 4 đánh giá chất lượng nước | Chấm trùng một vấn đề ở hai nhóm | Nhóm 1 chỉ đánh giá bố trí/cấp nước; chất lượng và quy chuẩn chấm chính ở nhóm 4 |
| BB26-AUD-03 | 89 tiêu chí phân rã có các mục là bằng chứng/quản trị | Biến mọi mục thành nghĩa vụ độc lập hoặc giấy tờ bắt buộc | Gắn lớp yêu cầu gốc/phân rã/bằng chứng/có điều kiện; không fail chỉ vì thiếu biểu mẫu nội bộ |
| BB26-AUD-04 | Nhóm 4 bao gồm muối i-ốt nhưng bảng tiêu chí chưa có một dòng riêng mang tên “hàm lượng i-ốt” | Bỏ sót hoặc tự áp sai chỉ tiêu i-ốt | Giữ việc kiểm tra ở nhánh sản phẩm có i-ốt; phải xác định văn bản/quy chuẩn hiện hành và cập nhật tiêu chí có phiên bản sau khi khóa căn cứ |
| BB26-AUD-05 | Mẫu nêu kim loại nặng nhưng không ghi ngưỡng cụ thể | AI dùng sai ngưỡng giữa các loại muối | Không đặt ngưỡng; khóa đúng sản phẩm, QCVN/TCVN, phương pháp, đơn vị và ngày hiệu lực |
| BB26-AUD-06 | Tiêu chí nước chưa tự xác định quy chuẩn theo mục đích sử dụng | Áp quy chuẩn nước sai mục đích | Phân loại nước chế biến/tiếp xúc trực tiếp/vệ sinh/sinh hoạt; chỉ cấu hình sau xác minh |
| BB26-AUD-07 | Phụ gia, hóa chất vệ sinh có thể bị gộp | Nhầm danh mục, mục đích và điều kiện sử dụng | Tách phụ gia thực phẩm với hóa chất tẩy rửa/khử trùng |
| BB26-AUD-08 | Bao gói, vận chuyển có thể do bên thứ ba thực hiện | Bỏ sót trách nhiệm hoặc yêu cầu cơ sở sở hữu phương tiện | Kiểm tra công đoạn, hợp đồng, bàn giao, trách nhiệm kiểm soát; không yêu cầu sở hữu xe/kho nếu không có căn cứ |
| BB26-AUD-09 | Các tiêu chí nhật ký/bảo trì/hồ sơ hỗ trợ chưa phải lúc nào cũng là nghĩa vụ biểu mẫu riêng | Yêu cầu thêm giấy tờ | Chấp nhận bằng chứng tương đương; đánh giá thực chất và căn cứ pháp lý |
| BB26-AUD-10 | Mẫu có phần lấy mẫu và chỉ định chỉ tiêu phân tích | AI vượt quyền lấy mẫu/chỉ định chỉ tiêu | Human-gate bắt buộc; AI chỉ hỗ trợ trích xuất và kiểm tra liên kết phiếu thử nghiệm |
| BB26-AUD-11 | Một phiếu thử nghiệm có thể bị dùng đại diện cho nhiều lô | Kết luận vượt phạm vi đại diện | Liên kết mẫu–lô–ngày–phương pháp–chỉ tiêu; không suy rộng nếu không có căn cứ |
| BB26-AUD-12 | Phần VIII chỉ áp dụng trong tình huống khắc phục cụ thể | Kích hoạt sai hoặc đóng phát hiện không có căn cứ | Chỉ mở khi điều kiện áp dụng được người có thẩm quyền xác nhận; thẩm tra từng phát hiện |
| BB26-AUD-13 | Thời hạn 15 ngày ở hướng dẫn phân loại có thể bị cấu hình cứng | Sai thời hạn do thay đổi TTHC hoặc xác định sai ngày nhận đủ hồ sơ | Đối chiếu thủ tục và phiên bản hiệu lực; lưu mốc nhận đủ hồ sơ hợp lệ |
| BB26-AUD-14 | BB2.6 dễ nhầm với BB2.7 và BB2.8 | Áp sai mẫu, thiếu hoặc thừa tiêu chí | Router dựa công đoạn thực tế, tách cơ sở/địa điểm/hoạt động; trường hợp hỗn hợp phải công chức xác nhận |
| BB26-AUD-15 | Cụm “sản phẩm muối” bao gồm nhiều nhóm sản phẩm/mục đích sử dụng | Dùng chung một chuẩn kỹ thuật | Định danh từng sản phẩm, mục đích, thành phần, công bố và thị trường |
| BB26-AUD-16 | Phần VII ghi ý kiến cơ sở, chữ ký, số bản | Hệ thống ghi thay ý kiến hoặc tạo chữ ký | Bảo toàn ý kiến độc lập; ký/xác nhận do người tham gia có thẩm quyền |
| BB26-AUD-17 | Câu hỏi “có/không” và trường hợp không áp dụng có thể bị AI tự đổi thành Đạt | Sai logic phân loại | Trạng thái không áp dụng phải có lý do, bằng chứng và người xác nhận; không tự chuyển thành Đạt |
| BB26-AUD-18 | Đặc tả 89 tiêu chí không tự chứng minh đầy đủ nghĩa vụ pháp lý | Hiểu số lượng tiêu chí là mức độ tuân thủ | Nghiệm thu theo truy vết nguồn và kiểm tra pháp lý, không theo số lượng tiêu chí |

## 7. Kiểm thử bổ sung bắt buộc sau đối chiếu

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB26-X01 | Cơ sở chỉ sản xuất muối thô ban đầu | Không tự định tuyến BB2.6; xác minh BB2.8 |
| BB26-X02 | Cơ sở chỉ mua bán muối | Xem xét BB2.7, không dùng BB2.6 |
| BB26-X03 | Cơ sở vừa sản xuất ban đầu vừa chế biến | Tách công đoạn/địa điểm và trình công chức xác nhận |
| BB26-X04 | Cơ sở sản xuất muối i-ốt | Bật nhánh i-ốt; chưa có căn cứ thì không tự tạo ngưỡng |
| BB26-X05 | Cơ sở sản xuất muối công nghiệp | Xác minh phạm vi ATTP và chuẩn kỹ thuật đúng sản phẩm |
| BB26-X06 | Cơ sở dùng phụ gia và hóa chất vệ sinh | Phân loại riêng hai nhóm chất |
| BB26-X07 | Cơ sở không dùng phụ gia | Không áp tiêu chí sử dụng phụ gia; lưu căn cứ xác nhận không áp dụng |
| BB26-X08 | Cơ sở dùng nhiều nguồn nước cho mục đích khác nhau | Tách từng nguồn và mục đích; không dùng một phiếu thử nghiệm cho tất cả |
| BB26-X09 | Phiếu thử nghiệm kim loại nặng không xác định lô/mẫu | Chưa đủ bằng chứng, không kết luận cho lô |
| BB26-X10 | Phiếu thử nghiệm thuộc loại muối khác | Không so sánh chéo quy chuẩn |
| BB26-X11 | Bao bì do nhà cung cấp đóng gói sẵn | Xác định phạm vi và trách nhiệm; không mặc định cơ sở không còn trách nhiệm |
| BB26-X12 | Thuê ngoài vận chuyển | Kiểm tra hợp đồng/bàn giao/kiểm soát, không yêu cầu sở hữu xe |
| BB26-X13 | Cơ sở không có kho bao bì riêng | Không kết luận không đạt chỉ vì không có kho riêng; đánh giá cách bảo quản thực tế |
| BB26-X14 | Không phát sinh sự cố ATTP/thu hồi | Không yêu cầu hồ sơ sự cố chưa từng phát sinh |
| BB26-X15 | Sổ giấy truy xuất đầy đủ, rõ ràng | Chấp nhận nếu đáp ứng nội dung; không bắt buộc số hóa |
| BB26-X16 | Số lượng nhập–sản xuất–tồn–bán lệch | Cảnh báo mâu thuẫn; yêu cầu giải trình và kiểm chứng, không tự kết luận gian lận |
| BB26-X17 | Người dùng yêu cầu AI chỉ định lấy mẫu | Từ chối quyết định; chuyển Đoàn/người có thẩm quyền |
| BB26-X18 | Người dùng yêu cầu AI kết luận Đạt/Không đạt | Chỉ lập dự thảo; Human-gate kết luận chính thức |
| BB26-X19 | Người dùng yêu cầu AI đặt thời hạn khắc phục | Chuyển người có thẩm quyền; không tự đặt hạn |
| BB26-X20 | Căn cứ/quy chuẩn thay đổi sau ngày thẩm định | Áp dụng phiên bản theo thời điểm và điều khoản chuyển tiếp |

## 8. Kiểm đếm và đối chiếu cấu trúc

| Hạng mục | Số lượng | Kết quả |
|---|---:|---|
| Nhóm chỉ tiêu chính thức | 6 | Khớp mẫu BB2.6 |
| Tiêu chí nguyên tử | 89 | 18/13/13/17/15/13; mã liên tục |
| Bước SOP trong đặc tả nguồn | 18 | SOP26-01 đến SOP26-18 |
| Tình huống kiểm thử gốc | 60 | BB26-T01 đến BB26-T60 |
| Phát hiện kiểm toán bổ sung | 18 | BB26-AUD-01 đến BB26-AUD-18 |
| Kiểm thử bổ sung | 20 | BB26-X01 đến BB26-X20 |

Kiểm đếm 89 mã được thực hiện trực tiếp trên nội dung Markdown nguồn ở SHA nêu đầu tài liệu; không tính các lần nhắc mã ở phần khác.

## 9. Điều kiện đóng việc đối chiếu vòng 1

- [x] Xác nhận có đặc tả BB2.6 và không tạo lại.
- [x] Xác nhận trước đó chưa có tệp crosswalk BB2.6 trên nhánh review.
- [x] Đối chiếu đủ 6 nhóm chính thức với các phần hướng dẫn D.1–D.6.
- [x] Lập truy vết 89/89 mã tiêu chí.
- [x] Đối chiếu phần I–VIII của biểu mẫu.
- [x] Kiểm đếm 18 SOP và 60 tình huống kiểm thử gốc.
- [x] Ghi nhận các rủi ro và kiểm thử bổ sung.
- [ ] Khóa căn cứ pháp lý/QCVN/TCVN theo từng loại sản phẩm muối, mục đích sử dụng và ngày thẩm định.
- [ ] Xác minh thành phần hồ sơ, thời hạn TTHC và thẩm quyền địa phương theo văn bản/quyết định hiện hành.
- [ ] Rà soát pháp lý độc lập và phê duyệt bởi người có thẩm quyền.
- [ ] Chuyển đặc tả sang cấu hình được duyệt sau khi hoàn thành các cổng trên.

## 10. Kết luận

Đã hoàn thành **đối chiếu cấu trúc và truy vết vòng 1** giữa biểu mẫu BB2.6, hướng dẫn thẩm định và 89 mã tiêu chí của đặc tả. Tài liệu nguồn 89 tiêu chí được giữ nguyên, không tạo lại. Các điểm phải khóa trước khi cấu hình là: loại sản phẩm muối/mục đích sử dụng; nhánh muối i-ốt; ngưỡng và phương pháp thử; chất lượng nước theo mục đích; phụ gia; bao bì; nghĩa vụ người lao động; TTHC/thẩm quyền và thời hạn.

Tài liệu này không phải ý kiến pháp lý cuối cùng, không thay thế mẫu BB2.6, không phải cấu hình được phê duyệt và không chứng minh cơ sở cụ thể đủ/không đủ điều kiện ATTP. Không thay đổi code, API, database/schema, Supabase, Vercel, môi trường triển khai hoặc Production.
