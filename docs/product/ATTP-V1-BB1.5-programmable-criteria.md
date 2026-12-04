# ĐẶC TẢ TIÊU CHÍ THẨM ĐỊNH CÓ THỂ LẬP TRÌNH — BB 1.5
## Cảng cá

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày lập: 30/11/2026
- Phiên bản: 1.0-draft
- Trạng thái: Đặc tả nghiệp vụ dự thảo; chưa được phê duyệt làm cấu hình chạy thật.

## 1. Mục đích và phạm vi

Tài liệu chuyển mẫu BB 1.5 và hướng dẫn thẩm định, phân loại điều kiện bảo đảm ATTP cảng cá tại Phụ lục II Thông tư 17/2024/TT-BNNPTNT thành các tiêu chí nghiệp vụ có thể kiểm thử.

**Phạm vi đối tượng theo mẫu:** cảng cá có giấy phép đăng ký kinh doanh. Việc xác định cảng cá, chủ thể quản lý/vận hành, giấy phép và thẩm quyền phải được công chức xác minh theo quy định hiện hành; không suy ra chỉ từ tên gọi “cảng cá”.

Phạm vi thẩm định:
- Địa điểm và bố trí mặt bằng;
- Khu tiếp nhận, bốc dỡ, phân loại;
- Trang thiết bị, dụng cụ chứa đựng và xử lý thủy sản;
- Nước, nước đá phục vụ sản xuất;
- Phương tiện vận chuyển thủy sản;
- Dụng cụ, hóa chất vệ sinh và khử trùng;
- Kho bảo quản thủy sản;
- Xử lý chất thải, nước thải và phòng chống động vật gây hại;
- Vệ sinh cá nhân;
- Duy trì điều kiện ATTP, chương trình quản lý chất lượng và lưu hồ sơ thủy sản qua cảng.

Không thuộc phạm vi:
- Đánh giá an toàn hàng hải, an toàn công trình cảng hoặc năng lực khai thác cảng ngoài yêu cầu ATTP;
- Cấp, sửa đổi, đình chỉ hoặc thu hồi giấy phép cảng cá;
- Kiểm tra, xác nhận tính hợp pháp của mọi chuyến khai thác hoặc thay thế chức năng quản lý khai thác thủy sản;
- Thẩm định tàu cá theo BB1.4, cơ sở sản xuất nước đá theo BB1.6, kho lạnh độc lập theo BB2.3 hoặc chợ đầu mối theo BB2.4;
- Thay thế hoạt động thẩm định thực tế, kết luận của Đoàn hoặc quyết định của cơ quan có thẩm quyền.

**Giới hạn AI:** chỉ trích xuất dữ liệu, kiểm tra logic, chỉ ra bằng chứng và điểm cần xác minh, hỗ trợ lập dự thảo. AI không tự gán Đạt/Không đạt, không quyết định lấy mẫu, không ấn định thời hạn khắc phục, không ký và không phát hành văn bản hành chính.

## 2. Căn cứ và nguyên tắc sử dụng

### 2.1. Nguồn chính

1. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB1.5 và phần “Hướng dẫn thẩm định, phân loại điều kiện bảo đảm an toàn thực phẩm cảng cá”.
   - Công báo Chính phủ số 1327+1328: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52995?format=pdf
   - PDF Công báo: https://congbaocdn.chinhphu.vn/CongBaoCP/VanBan/2024/11/43310/52995-1-20241327-132817-2024-tt-bnnptnt.pdf
   - Bản dữ liệu Chính phủ: https://datafiles.chinhphu.vn/cpp/files/vbpq/2024/12/17-bnnptnt.signed.pdf
2. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026 và các văn bản sửa đổi, bổ sung có hiệu lực sau ngày hợp nhất.
   - https://vanban.chinhphu.vn/?docid=219564&pageid=27160
3. Luật An toàn thực phẩm số 55/2010/QH12 và văn bản sửa đổi, bổ sung còn hiệu lực.
4. Luật Thủy sản và văn bản hướng dẫn, sửa đổi, hợp nhất còn hiệu lực; các quy định chuyên ngành về cảng cá, truy xuất nguồn gốc thủy sản, bảo vệ môi trường và quản lý chất thải.
5. Quy chuẩn kỹ thuật quốc gia và tiêu chuẩn được viện dẫn hoặc bắt buộc áp dụng đối với nước, nước đá, thủy sản, kho bảo quản, phương tiện vận chuyển và các công đoạn cụ thể.

### 2.2. Nguyên tắc khóa căn cứ

- Mẫu BB1.5 là cấu trúc thẩm định gồm 10 nhóm. Không tự thêm, bỏ hoặc gộp nhóm khi cấu hình mẫu chính thức.
- Mỗi tiêu chí phải gắn với điều khoản tham chiếu, văn bản, phiên bản, ngày hiệu lực và phạm vi áp dụng.
- Chỉ dùng thông số kỹ thuật có trong quy định hiện hành hoặc quy chuẩn/tiêu chuẩn áp dụng cho đúng đối tượng, sản phẩm và công đoạn.
- Nếu mẫu năm 2024 có yêu cầu định lượng nhưng văn bản chuyên ngành đã thay đổi, phải ghi nhận và chuyển người phụ trách pháp lý xác minh; không tự ý thay đổi mẫu.
- Không lấy yêu cầu của tàu cá BB1.4, kho lạnh BB2.3 hoặc cơ sở nước đá BB1.6 để áp dụng nguyên trạng cho cảng cá.
- Tài liệu đăng ký kinh doanh, xác nhận tập huấn, sức khỏe xuất hiện trong phần hồ sơ hành chính của mẫu thẩm định không mặc nhiên là thành phần hồ sơ TTHC nộp ban đầu. Thành phần hồ sơ TTHC phải theo văn bản công bố và quy định hiện hành riêng.
- Mẫu BB1.5 ghi rõ phạm vi áp dụng đối với cảng cá có giấy phép đăng ký kinh doanh. Phải xác minh giấy phép và chủ thể vận hành thực tế.

### 2.3. Các thông số trong hướng dẫn BB1.5 phải kiểm soát

| Nội dung | Thông số/đòi hỏi trong hướng dẫn mẫu | Cách xử lý trong hệ thống |
|---|---|---|
| Giá kê dụng cụ trong kho | Cách sàn nhà ít nhất 0,3 m | Có thể hiển thị đúng nội dung mẫu; phải rà soát căn cứ và phạm vi trước khi bật quy tắc tự động |
| Thu gom, vận chuyển chất thải rắn | Ít nhất 4 giờ/lần | Lưu là yêu cầu mẫu; xác minh hiệu lực, phạm vi, phương thức đo và quy định môi trường liên quan |
| Kho lạnh đông | Nhiệt độ toàn bộ sản phẩm -18°C hoặc thấp hơn | Không dùng một mình số hiển thị trên bảng điều khiển; phải kiểm tra phép đo, sản phẩm và quy định kỹ thuật hiện hành |
| Kho mát nguyên liệu | Không gây biến đổi vật lý, sinh học, hóa học ảnh hưởng an toàn và độ tươi | Đánh giá theo sản phẩm, điều kiện vận hành và căn cứ phù hợp; không tự đặt nhiệt độ chung |
| Nước sử dụng tại cảng | Nước sạch, có hồ sơ đánh giá chất lượng đáp ứng quy định Bộ Y tế và phù hợp nhu cầu sản xuất | Xác định nguồn, mục đích, chỉ tiêu và quy chuẩn hiện hành; không tự đặt tần suất kiểm nghiệm |
| Nước đá | Hướng dẫn mẫu yêu cầu sản xuất tại cơ sở được cấp giấy chứng nhận đủ điều kiện ATTP | Phải xác minh quy định hiện hành, phạm vi chứng nhận và cơ sở sản xuất; không chỉ dựa hóa đơn |

## 3. Định danh cảng và dữ liệu đầu vào

### 3.1. Trường định danh cơ sở

| Trường | Nội dung | Nguồn cần kiểm tra |
|---|---|---|
| port_name | Tên cảng cá | Hồ sơ pháp lý, giấy phép |
| port_address | Địa chỉ/vị trí | Hồ sơ, bản đồ, xác minh thực tế |
| business_registration_no | Mã số đăng ký kinh doanh | Giấy chứng nhận đăng ký doanh nghiệp hoặc giấy tờ pháp lý tương đương |
| port_license_no | Số giấy phép cảng cá/giấy tờ xác lập tư cách cảng | Giấy phép và cơ sở dữ liệu cơ quan có thẩm quyền |
| port_classification | Phân loại cảng cá theo pháp luật thủy sản | Quyết định/giấy phép hoặc dữ liệu cơ quan có thẩm quyền |
| managing_entity | Chủ thể quản lý | Quyết định thành lập/giao quản lý/hợp đồng hoặc hồ sơ hợp lệ |
| operating_entity | Chủ thể vận hành | Hồ sơ pháp lý và xác minh thực tế |
| assessment_scope | Phạm vi khu vực, hạng mục, dịch vụ được thẩm định | Sơ đồ cảng, quyết định/phạm vi quản lý |
| assessment_time | Thời gian thẩm định | Kế hoạch/biên bản |
| products_handled | Nhóm thủy sản tiếp nhận, xử lý, bảo quản | Sổ theo dõi, dữ liệu vận hành, quan sát |
| throughput_data | Sản lượng/lưu lượng qua cảng nếu cần | Nhật ký, dữ liệu vận hành, báo cáo |
| facilities_map | Sơ đồ khu vực, luồng người/hàng/phương tiện | Bản vẽ và kiểm tra hiện trường |

Không tự coi toàn bộ trường trên là thành phần hồ sơ TTHC nộp ban đầu. Đây là dữ liệu định danh/phạm vi phục vụ thẩm định và phải thu thập theo căn cứ phù hợp.

### 3.2. Bằng chứng bắt buộc gắn với tiêu chí

Mỗi nhận xét phải lưu:
- Mã tiêu chí và nhóm tiêu chí;
- Giá trị trích xuất hoặc nội dung quan sát;
- Loại bằng chứng: tài liệu, ảnh, video, quan sát, phỏng vấn, kết quả thử nghiệm, dữ liệu cơ quan có thẩm quyền;
- Tên tài liệu, số trang/mục/vị trí hoặc mã ảnh/biên bản;
- Thời điểm, người ghi nhận, người xác nhận;
- Nguồn gốc, tính toàn vẹn, phiên bản;
- Chất lượng OCR nếu có;
- Mâu thuẫn, hạn chế và yêu cầu xác minh.

Ảnh không có vị trí, thời điểm, ngữ cảnh hoặc không xác định được khu vực cảng chỉ là tài liệu tham khảo, không đủ làm bằng chứng duy nhất cho điều kiện hiện trường. Nhật ký nội bộ phải được đối chiếu với tình trạng thực tế và dữ liệu vận hành.

### 3.3. Trạng thái nội bộ

- PHÙ HỢP TRÊN HỒ SƠ;
- BẰNG CHỨNG THỰC TẾ ĐÃ ĐƯỢC GHI NHẬN;
- CHƯA ĐỦ BẰNG CHỨNG;
- CÓ DẤU HIỆU KHÔNG PHÙ HỢP;
- MÂU THUẪN;
- CẦN XÁC MINH;
- KHÔNG ÁP DỤNG — CHỜ CÔNG CHỨC XÁC NHẬN;
- CHƯA ĐÁNH GIÁ.

Không có trạng thái AI tự kết luận chính thức “Đạt” hoặc “Không đạt”.

## 4. Bộ tiêu chí nguyên tử theo 10 nhóm BB1.5

Các mã tiêu chí là mã nghiệp vụ để truy vết. Nội dung phải được rà soát bởi người có chuyên môn và người phụ trách pháp lý trước khi cấu hình. Các tiêu chí chỉ được đánh giá trong phạm vi khu vực và hoạt động thuộc cảng được thẩm định.

### Nhóm 1 — Địa điểm sản xuất

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm a; Điều 23 khoản 1 điểm a; QCKT tương ứng nếu có. Phương pháp: xem xét, kiểm tra thực tế và phỏng vấn khi cần.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-01-01 | Vị trí cảng có phù hợp quy hoạch địa phương theo hồ sơ pháp lý áp dụng không? | Quy hoạch/quyết định có thẩm quyền, giấy phép, đối chiếu vị trí |
| BB15-01-02 | Vị trí địa lý có thuận tiện cho tiếp nhận, bốc dỡ, xử lý, bảo quản và vận chuyển thủy sản không? | Sơ đồ, quan sát luồng hàng và phương tiện |
| BB15-01-03 | Các công trình trong cảng có được bố trí hợp lý cho hoạt động sản xuất và vệ sinh, khử trùng không? | Sơ đồ tổng mặt bằng, khảo sát từng khu vực |
| BB15-01-04 | Khu bốc dỡ có được phân định với khu dịch vụ hậu cần khác không? | Sơ đồ, ranh giới thực tế, quan sát hoạt động đồng thời |
| BB15-01-05 | Khu xử lý thủy sản có được tách biệt với hoạt động dịch vụ hậu cần khác có nguy cơ gây nhiễm bẩn không? | Quan sát luồng hàng, phương tiện, chất thải và nguồn ô nhiễm |
| BB15-01-06 | Khu bảo quản thủy sản có được bố trí hợp lý, hạn chế giao cắt với luồng gây nhiễm bẩn không? | Sơ đồ luồng và khảo sát hiện trường |
| BB15-01-07 | Đường giao thông vận chuyển nguyên liệu thủy sản có được tách biệt với khu dịch vụ hậu cần khác theo yêu cầu mẫu không? | Sơ đồ giao thông, quan sát xe và luồng vận chuyển |
| BB15-01-08 | Các khu vực có đủ điều kiện tiếp cận để vệ sinh, khử trùng và bảo trì không? | Quan sát lối tiếp cận, điểm khuất và khu vực tích tụ chất bẩn |

### Nhóm 2 — Khu tiếp nhận, bốc dỡ, phân loại

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm a; Điều 23 khoản 1 điểm a; QCKT tương ứng nếu có. Phương pháp: kiểm tra thực tế và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-02-01 | Nền khu tiếp nhận/bốc dỡ/phân loại có vật liệu phù hợp, chắc chắn và nhẵn không? | Quan sát toàn bộ nền, hồ sơ vật liệu khi cần |
| BB15-02-02 | Nền có không thấm nước, không trơn trượt và dễ vệ sinh, khử trùng không? | Quan sát, kiểm tra tình trạng ướt, bề mặt, khe nứt |
| BB15-02-03 | Nền có thoát nước tốt, không tạo vùng đọng nước gây mất vệ sinh không? | Quan sát khi vận hành, kiểm tra rãnh thoát |
| BB15-02-04 | Tường, mái che/trần có vật liệu phù hợp, chắc chắn và được duy trì trong tình trạng vệ sinh không? | Quan sát bề mặt, hư hỏng, bụi bẩn, rò dột |
| BB15-02-05 | Bồn rửa tay hợp vệ sinh có được bố trí gần khu tiếp nhận, bốc dỡ, phân loại và xử lý không? | Quan sát vị trí, khả năng tiếp cận |
| BB15-02-06 | Bồn rửa tay có đủ điều kiện sử dụng thực tế, không tạo nguy cơ lây nhiễm chéo không? | Kiểm tra nước, xà phòng/phương tiện liên quan theo yêu cầu áp dụng |
| BB15-02-07 | Có hệ thống phòng chống động vật gây hại phù hợp và hiệu quả tại khu vực này không? | Thiết bị, hồ sơ kiểm soát, dấu vết côn trùng/động vật |
| BB15-02-08 | Luồng thủy sản tiếp nhận, phân loại có hạn chế giao cắt với chất thải, hóa chất, phương tiện bẩn và luồng hàng không phù hợp không? | Quan sát hoạt động thực tế, sơ đồ luồng, phỏng vấn |

### Nhóm 3 — Trang thiết bị, dụng cụ chứa đựng, xử lý thủy sản

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm c; QCKT tương ứng nếu có. Phương pháp: kiểm tra thực tế và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-03-01 | Khay, rổ, thùng chứa dùng bốc dỡ/vận chuyển thủy sản có làm bằng vật liệu bền, không độc không? | Quan sát, hồ sơ vật liệu khi cần |
| BB15-03-02 | Dụng cụ và bề mặt tiếp xúc thủy sản có không ngấm nước, không gỉ và không bị ăn mòn không? | Quan sát trực tiếp, ghi vị trí hư hỏng |
| BB15-03-03 | Dụng cụ/bề mặt có dễ làm vệ sinh và khử trùng không? | Kiểm tra cấu tạo, khe kẽ, khả năng tiếp cận |
| BB15-03-04 | Dụng cụ chứa đựng và xử lý thủy sản có được bảo quản trong kho riêng không? | Kiểm tra kho, sơ đồ và thực tế sử dụng |
| BB15-03-05 | Kho dụng cụ có được bố trí gần nơi tiếp nhận thủy sản theo hướng dẫn mẫu không? | Đo/quan sát vị trí và luồng di chuyển |
| BB15-03-06 | Giá kê xếp dụng cụ trong kho có cách sàn ít nhất 0,3 m theo hướng dẫn mẫu không? | Đo thực tế, ảnh có thước đo và vị trí |
| BB15-03-07 | Dụng cụ sạch có được tách biệt với dụng cụ bẩn/chưa vệ sinh không? | Quan sát cách phân khu, nhãn và quy trình |
| BB15-03-08 | Có dấu hiệu dụng cụ dùng cho mục đích khác hoặc vật liệu có thể gây nhiễm bẩn thủy sản không? | Quan sát, phỏng vấn, kiểm tra cách sử dụng |

### Nhóm 4 — Nước, nước đá phục vụ sản xuất

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm b; QCKT tương ứng nếu có. Phương pháp: kiểm tra thực tế, hồ sơ và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-04-01 | Nguồn nước sử dụng trong cảng có được xác định rõ không? | Sơ đồ cấp nước, hợp đồng/nguồn cấp, kiểm tra điểm lấy |
| BB15-04-02 | Nước sử dụng có là nước sạch và có hồ sơ đánh giá chất lượng theo quy định Bộ Y tế hiện hành không? | Hồ sơ chất lượng, kết quả thử nghiệm, đối chiếu quy chuẩn đúng thời điểm |
| BB15-04-03 | Chất lượng nước có phù hợp mục đích sử dụng trong hoạt động của cảng không? | Xác định mục đích, chỉ tiêu, quy chuẩn tương ứng |
| BB15-04-04 | Nước đá có được sản xuất tại cơ sở đáp ứng điều kiện ATTP theo quy định hiện hành không? | Hồ sơ nhà cung cấp, chứng nhận/phạm vi/hiệu lực và xác minh |
| BB15-04-05 | Nguồn nước đá có thể truy xuất đến cơ sở sản xuất và lô giao nhận không? | Hóa đơn, phiếu giao nhận, mã lô, thông tin nhà cung cấp |
| BB15-04-06 | Phương tiện vận chuyển nước đá có kết cấu phù hợp, dễ vệ sinh không? | Quan sát phương tiện, bề mặt tiếp xúc |
| BB15-04-07 | Thiết bị xay/nghiền nước đá có kết cấu phù hợp, vật liệu bền, không gỉ, không gây nhiễm độc và dễ vệ sinh không? | Quan sát, hồ sơ vật liệu khi cần |
| BB15-04-08 | Thiết bị xay/nghiền nước đá có được bảo trì phù hợp không? | Nhật ký bảo trì, quan sát tình trạng và phỏng vấn |
| BB15-04-09 | Kho bảo quản nước đá có bề mặt nhẵn, không gỉ, không thấm nước và cách nhiệt phù hợp không? | Quan sát kết cấu, bề mặt, cửa và tình trạng ngưng tụ |
| BB15-04-10 | Kho nước đá có dễ vệ sinh không? | Quan sát bề mặt, khe kẽ, thoát nước và lịch vệ sinh |
| BB15-04-11 | Kho nước đá có được bố trí để hạn chế lây nhiễm từ công nhân không? | Quan sát luồng người, lối vào, thao tác lấy đá |

### Nhóm 5 — Phương tiện vận chuyển

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm c; Điều 21 khoản 1 điểm a, b; QCKT tương ứng nếu có. Phương pháp: xem xét, kiểm tra thực tế và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-05-01 | Thủy sản có được vận chuyển bằng phương tiện chuyên dùng theo yêu cầu mẫu không? | Danh mục phương tiện, quan sát phương tiện thực tế |
| BB15-05-02 | Phương tiện có thiết kế/trang bị để duy trì nhiệt độ lạnh cần thiết trong thời gian vận chuyển không? | Thiết bị lạnh, dữ liệu nhiệt độ, hồ sơ vận hành |
| BB15-05-03 | Bề mặt phương tiện tiếp xúc thủy sản có nhẵn và phẳng không? | Quan sát trực tiếp, ghi hư hỏng |
| BB15-05-04 | Bề mặt tiếp xúc có dễ vệ sinh và khử trùng không? | Kiểm tra cấu tạo, quy trình và thực hành |
| BB15-05-05 | Phương tiện có được vệ sinh trước/sau vận chuyển theo quy trình phù hợp không? | Nhật ký vệ sinh, quan sát, phỏng vấn |
| BB15-05-06 | Phương tiện có chở đồng thời hàng hóa/chất có nguy cơ gây nhiễm bẩn thủy sản không? | Quan sát khoang, lịch sử sử dụng và quy trình kiểm soát |
| BB15-05-07 | Có ghi nhận nhiệt độ/điều kiện vận chuyển theo yêu cầu đối với nhóm sản phẩm tương ứng không? | Nhật ký, thiết bị đo, chứng từ giao nhận; không tự đặt ngưỡng chung |

### Nhóm 6 — Dụng cụ, hóa chất làm vệ sinh, khử trùng

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm c; Điều 23 khoản 1 điểm đ; QCKT tương ứng nếu có. Phương pháp: kiểm tra thực tế và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-06-01 | Cảng có trang bị đủ phương tiện làm vệ sinh và khử trùng cho dụng cụ/thiết bị tiếp nhận, bốc dỡ, xử lý, bảo quản không? | Danh mục, quan sát, kiểm tra khả năng sử dụng |
| BB15-06-02 | Thiết bị khử trùng có phù hợp với loại dụng cụ và thiết bị cần xử lý không? | Hướng dẫn nhà sản xuất, quy trình, thực tế sử dụng |
| BB15-06-03 | Khu vực tẩy rửa có được bố trí riêng để tránh nhiễm bẩn thủy sản không? | Sơ đồ và kiểm tra thực tế |
| BB15-06-04 | Có kho riêng để bảo quản thiết bị, dụng cụ vệ sinh không? | Quan sát kho, cách phân loại và lưu giữ |
| BB15-06-05 | Chất tẩy rửa/khử trùng có được đựng trong thùng chứa kín không? | Quan sát thùng chứa, nắp, tình trạng rò rỉ |
| BB15-06-06 | Hóa chất có được bảo quản riêng biệt trong kho thông thoáng, có khóa theo hướng dẫn mẫu không? | Kiểm tra kho, thông gió, khóa và quyền tiếp cận |
| BB15-06-07 | Trên thùng chứa hóa chất có ghi rõ tên bằng tiếng Việt không? | Kiểm tra nhãn trực tiếp |
| BB15-06-08 | Có hướng dẫn sử dụng và biện pháp kiểm soát hóa chất để tránh tồn dư/nhiễm bẩn thủy sản không? | Nhãn, tài liệu nhà sản xuất, quy trình; xác minh quy định áp dụng |
| BB15-06-09 | Hóa chất có được quản lý để không đặt cạnh khu tiếp nhận, xử lý và bảo quản thủy sản không? | Quan sát vị trí, nguy cơ rò rỉ và đường vận chuyển |

### Nhóm 7 — Kho bảo quản thủy sản

Căn cứ trong mẫu: Luật ATTP Điều 20 khoản 1 điểm a, b; QCKT tương ứng nếu có. Phương pháp: kiểm tra thực tế, hồ sơ và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-07-01 | Cảng có kho lạnh đông không? | Kiểm kê và xác minh công năng; trường phân nhánh |
| BB15-07-02 | Nếu có kho lạnh đông, vật liệu kho có cách nhiệt tốt, bền, nhẵn, không ngấm nước và không gỉ không? | Quan sát kết cấu, hồ sơ kỹ thuật |
| BB15-07-03 | Kho lạnh đông có nhiệt kế lắp đặt đúng cách để theo dõi nhiệt độ không? | Quan sát vị trí, hoạt động, hồ sơ kiểm tra/hiệu chuẩn nếu yêu cầu |
| BB15-07-04 | Máy lạnh có đủ công suất để bảo đảm nhiệt độ sản phẩm theo yêu cầu áp dụng không? | Thông số, nhật ký vận hành, đo kiểm, loại sản phẩm |
| BB15-07-05 | Nhiệt độ toàn bộ sản phẩm trong kho lạnh đông có đáp ứng mức -18°C hoặc thấp hơn theo hướng dẫn mẫu và căn cứ hiện hành không? | Đo theo phương pháp phù hợp, dữ liệu theo dõi, hồ sơ sản phẩm |
| BB15-07-06 | Cảng có kho mát chứa nguyên liệu thủy sản không? | Kiểm kê, sơ đồ và quan sát |
| BB15-07-07 | Nếu có kho mát, kết cấu có vững chắc và bề mặt nhẵn, không thấm nước, dễ vệ sinh không? | Quan sát, kiểm tra bảo trì |
| BB15-07-08 | Kho mát có được thiết kế và bảo trì để không gây biến đổi vật lý, sinh học, hóa học ảnh hưởng an toàn và độ tươi nguyên liệu không? | Hồ sơ bảo trì, kiểm soát môi trường kho, quan sát và phỏng vấn |
| BB15-07-09 | Sản phẩm trong kho có được nhận diện, phân lô và sắp xếp tránh nhiễm chéo không? | Thẻ lô, sơ đồ vị trí, quan sát |
| BB15-07-10 | Có ghi nhận điều kiện bảo quản phù hợp với từng nhóm sản phẩm không? | Nhật ký kho, tiêu chuẩn/quy chuẩn áp dụng, hồ sơ vận hành |

### Nhóm 8 — Xử lý chất thải, nước thải, phòng chống động vật gây hại

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm c, d; Điều 23 điểm d, đ; QCKT tương ứng nếu có. Phương pháp: xem xét hồ sơ, kiểm tra thực tế và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-08-01 | Cảng có đủ dụng cụ thu gom chất thải rắn không? | Kiểm kê, quan sát tại các khu vực |
| BB15-08-02 | Chất thải rắn có được thu gom và vận chuyển khỏi khu vực cảng ít nhất 4 giờ/lần theo hướng dẫn mẫu không? | Lịch thu gom, nhật ký, hợp đồng dịch vụ, kiểm tra dấu vết thực tế |
| BB15-08-03 | Thùng chứa phế thải tại khu tiếp nhận/xử lý nguyên liệu có nắp đậy kín không? | Quan sát từng loại thùng |
| BB15-08-04 | Thùng chứa phế thải có vật liệu không ngấm nước, không gỉ và dễ vệ sinh không? | Quan sát tình trạng, vật liệu |
| BB15-08-05 | Phế thải có được đưa nhanh khỏi khu tiếp nhận và xử lý thủy sản không? | Quan sát trong giờ hoạt động, nhật ký thu gom |
| BB15-08-06 | Hệ thống cống rãnh có thiết kế bảo đảm thoát nước tốt không? | Quan sát, kiểm tra khi vận hành/mưa/rửa sàn phù hợp |
| BB15-08-07 | Cống rãnh có dễ vệ sinh và không tạo nơi ẩn náu của chuột, bọ, côn trùng không? | Quan sát nắp, điểm đọng, dấu vết động vật gây hại |
| BB15-08-08 | Nước thải từ khu tiếp nhận, sơ chế và xử lý thủy sản có được tách riêng theo yêu cầu mẫu không? | Sơ đồ thoát nước, truy vết tuyến ống và kiểm tra thực tế |
| BB15-08-09 | Nước thải có được xử lý theo đúng quy định môi trường hiện hành không? | Hồ sơ môi trường, hồ sơ vận hành, kết quả quan trắc khi thuộc diện phải có |
| BB15-08-10 | Cảng có lắp thiết bị phòng chống côn trùng và động vật gây hại hiệu quả không? | Thiết bị, vị trí, hồ sơ kiểm soát và dấu vết thực tế |
| BB15-08-11 | Có ghi nhận và xử lý khi phát hiện côn trùng/động vật gây hại không? | Nhật ký, hợp đồng dịch vụ, báo cáo xử lý và kiểm tra hiện trường |

### Nhóm 9 — Vệ sinh cá nhân

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm e; QCKT tương ứng nếu có. Phương pháp: kiểm tra hồ sơ, thực tế và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-09-01 | Cán bộ quản lý cảng thuộc đối tượng áp dụng có được tập huấn kiến thức ATTP/vệ sinh cá nhân trước khi tiếp xúc thủy sản theo quy định hiện hành không? | Hồ sơ đào tạo/tập huấn và danh sách đối tượng |
| BB15-09-02 | Người thuộc diện phải khám sức khỏe có hồ sơ khám sức khỏe định kỳ theo quy định Bộ Y tế hiện hành không? | Hồ sơ y tế hợp lệ, ngày khám, đối tượng áp dụng |
| BB15-09-03 | Có biện pháp ngăn người mắc bệnh truyền nhiễm thuộc trường hợp không được làm việc/tiếp xúc thủy sản tham gia công việc không? | Quy trình, hồ sơ phù hợp pháp luật, phỏng vấn người phụ trách |
| BB15-09-04 | Bồn rửa tay có kết cấu hợp lý, phòng tránh lây nhiễm chéo không? | Quan sát thiết kế và vị trí |
| BB15-09-05 | Bồn rửa tay được bố trí trước lối vào khu tiếp nhận/xử lý nguyên liệu theo yêu cầu mẫu không? | Kiểm tra thực địa và sơ đồ |
| BB15-09-06 | Có bồn rửa tay trong khu vực xử lý và tiếp nhận nguyên liệu không? | Quan sát và kiểm tra khả năng sử dụng |
| BB15-09-07 | Có bồn rửa tay cạnh nhà vệ sinh không? | Quan sát vị trí |
| BB15-09-08 | Bồn rửa tay có xà phòng và phương tiện cần thiết theo quy định áp dụng không? | Kiểm tra tại thời điểm thẩm định |
| BB15-09-09 | Người làm việc tại khu tiếp nhận, bốc dỡ, vận chuyển và kho bảo quản có được trang bị quần áo bảo hộ lao động không? | Quan sát người làm việc trong ca, danh mục cấp phát |
| BB15-09-10 | Bảo hộ lao động có sạch, phù hợp và được sử dụng đúng khu vực không? | Quan sát thực tế, quy trình thay/giặt và phỏng vấn |

### Nhóm 10 — Duy trì điều kiện bảo đảm ATTP, lưu hồ sơ

Căn cứ trong mẫu: Luật ATTP Điều 19 khoản 1 điểm đ; QCKT tương ứng nếu có. Phương pháp: kiểm tra hồ sơ, thực tế và phỏng vấn.

| Mã | Câu hỏi kiểm tra | Bằng chứng/phương pháp |
|---|---|---|
| BB15-10-01 | Cảng có xây dựng chương trình quản lý chất lượng (SSOP) phù hợp điều kiện và khả năng của cảng không? | Bản SSOP, phạm vi, phiên bản và phê duyệt nội bộ |
| BB15-10-02 | Có cán bộ được phân công kiểm soát hệ thống quản lý chất lượng tại cảng không? | Quyết định/phân công, mô tả nhiệm vụ, phỏng vấn |
| BB15-10-03 | Cảng có người chịu trách nhiệm chính về công tác vệ sinh ATTP không? | Quyết định/phân công, phạm vi trách nhiệm |
| BB15-10-04 | Người làm việc tại cảng có nắm được biện pháp phòng tránh nhiễm bẩn và nguyên nhân làm hư hại thủy sản không? | Phỏng vấn mẫu, quan sát thao tác, tài liệu hướng dẫn |
| BB15-10-05 | Cán bộ tiếp xúc với thủy sản có được tập huấn/đào tạo kiến thức ATTP theo quy định hiện hành không? | Hồ sơ đào tạo, danh sách và đối chiếu đối tượng |
| BB15-10-06 | Cảng có kế hoạch vệ sinh, khử trùng khu tiếp nhận, bốc dỡ, xử lý và vận chuyển thủy sản không? | Kế hoạch, phạm vi khu vực, người chịu trách nhiệm |
| BB15-10-07 | Kế hoạch có quy định tần suất vệ sinh phù hợp cho từng khu vực không? | Lịch vệ sinh và đánh giá nguy cơ |
| BB15-10-08 | Kế hoạch có chế độ giám sát việc vệ sinh không? | Phiếu giám sát, người kiểm tra, xử lý sai lệch |
| BB15-10-09 | Kế hoạch có phân công cụ thể trách nhiệm cá nhân cho từng nội dung công việc không? | Bảng phân công, phỏng vấn người được giao |
| BB15-10-10 | Nhà vệ sinh có thiết kế hợp vệ sinh và đủ số lượng theo nhu cầu thực tế/quy định áp dụng không? | Quan sát, công suất khai thác, số người sử dụng, căn cứ |
| BB15-10-11 | Nhà vệ sinh có đủ nước, xà phòng và giấy vệ sinh theo nhu cầu không? | Kiểm tra tại thời điểm thẩm định |
| BB15-10-12 | Nhà vệ sinh có được duy tu, bảo trì thường xuyên không? | Nhật ký, hợp đồng, kiểm tra hiện trạng |
| BB15-10-13 | Cảng có hồ sơ theo dõi thủy sản qua cảng không? | Sổ/ứng dụng tiếp nhận, bốc dỡ, giao nhận |
| BB15-10-14 | Hồ sơ theo dõi thủy sản qua cảng có được lưu trữ dễ truy cập, sắp xếp theo chủ đề, trình tự quy trình và thời gian không? | Kiểm tra cấu trúc hồ sơ, tìm ngẫu nhiên hồ sơ |
| BB15-10-15 | Hồ sơ có hỗ trợ truy xuất nguồn gốc thủy sản qua cảng không? | Thử truy xuất lô từ tàu/chuyến đến bên nhận và hồ sơ liên quan |
| BB15-10-16 | Hồ sơ có hỗ trợ đánh giá chất lượng sản phẩm thủy sản không? | Đối chiếu hồ sơ lô, tình trạng tiếp nhận, xử lý, bảo quản, bàn giao |
| BB15-10-17 | Dữ liệu theo dõi có liên kết được tàu/chuyến, thời điểm cập cảng, loài, khối lượng, người giao/nhận và lô hàng khi các thông tin này thuộc nghĩa vụ lưu trữ không? | Kiểm tra mẫu hồ sơ và đối chiếu quy định dữ liệu hiện hành |
| BB15-10-18 | Có quy trình sửa sai, đính chính và lưu lịch sử thay đổi hồ sơ không? | Nhật ký sửa đổi, phân quyền, kiểm tra mẫu; không tự kết luận tính hợp pháp nếu chưa đối chiếu quy định |

## 5. Quy tắc áp dụng, không áp dụng và phân biệt loại hình

1. Chỉ kích hoạt BB1.5 khi cơ sở được xác định đúng là cảng cá thuộc phạm vi mẫu và đã xác minh giấy phép đăng ký kinh doanh theo yêu cầu mẫu.
2. Không lấy tên cơ sở, biển hiệu hoặc lời khai làm căn cứ duy nhất xác định cảng cá.
3. Cảng có nhiều khu vực/hạng mục: phải lập sơ đồ phạm vi thẩm định, không đánh giá hạng mục ngoài phạm vi được giao.
4. Nếu cảng không có kho lạnh đông hoặc kho mát, các tiêu chí riêng của loại kho không có có thể được đề xuất “KHÔNG ÁP DỤNG — CHỜ CÔNG CHỨC XÁC NHẬN”; phải có bằng chứng và xác nhận.
5. Nếu kho có nhưng tạm ngừng hoạt động, không tự ghi “không áp dụng”; cần đánh giá tình trạng và yêu cầu xác minh khả năng vận hành.
6. Nếu cảng thuê ngoài vận chuyển, vệ sinh, thu gom chất thải hoặc cung cấp nước đá, phải xác định rõ phần việc do cảng quản lý, phần việc thuê ngoài, hợp đồng, trách nhiệm kiểm soát và bằng chứng thực hiện.
7. Không dùng giấy chứng nhận của nhà cung cấp nước đá thay cho kiểm tra điều kiện bảo quản, vận chuyển và sử dụng nước đá tại cảng.
8. Không dùng giấy chứng nhận cơ sở sản xuất nước đá BB1.6 để kết luận cảng cá BB1.5 đạt.
9. Không dùng biên bản thẩm định tàu cá BB1.4 thay cho thẩm định cảng; điều kiện trên tàu và điều kiện cảng là hai đối tượng khác nhau.
10. Không tự chuyển kho lạnh nội bộ thành cơ sở kho lạnh độc lập BB2.3; phải xác định chủ thể, chức năng, phạm vi kinh doanh và thủ tục.
11. Nếu cảng đồng thời có hoạt động chợ/đấu giá hoặc chế biến độc lập, phải phân loại từng hoạt động và xin xác nhận mẫu/phạm vi áp dụng; không tự gộp tiêu chí.
12. Nếu cảng không thuộc phạm vi quản lý/thẩm quyền của cơ quan đang xử lý, dừng và chuyển công chức xác định cơ quan có thẩm quyền.

## 6. Quy trình thao tác chuẩn cho công chức điện tử

| Bước | Nhiệm vụ | Cách thực hiện | Sản phẩm | Điểm dừng |
|---|---|---|---|---|
| SOP15-01 | Tiếp nhận và bảo toàn tài liệu | Ghi nhận tệp, thời điểm, người nộp; giữ bản gốc | Danh mục tài liệu | Tệp lỗi phải báo |
| SOP15-02 | Xác định đối tượng cảng cá | Đối chiếu giấy phép, tư cách cảng, chủ thể quản lý/vận hành | Phiếu định danh | Thiếu giấy tờ: chưa xác nhận đối tượng |
| SOP15-03 | Xác định thẩm quyền và phạm vi | Đối chiếu phân cấp, giao nhiệm vụ, địa bàn, khu vực/hạng mục | Phiếu phạm vi | Không tự quyết định thẩm quyền |
| SOP15-04 | Thu thập sơ đồ và dữ liệu vận hành | Nhận diện khu tiếp nhận, bốc dỡ, phân loại, kho, nước/đá, giao thông, chất thải | Sơ đồ phạm vi và luồng | Sơ đồ không khớp thực tế: yêu cầu xác minh |
| SOP15-05 | Nhận diện tài liệu | OCR và phân loại giấy phép, hồ sơ nước/đá, kho, vệ sinh, SSOP, hồ sơ thủy sản qua cảng | Danh mục tài liệu | OCR lỗi không tự điền |
| SOP15-06 | Kiểm tra hồ sơ và mâu thuẫn | Đối chiếu giấy phép, nhà cung cấp, kết quả nước, nhật ký, dữ liệu sản lượng | Bảng thiếu/mâu thuẫn | Không sửa dữ liệu gốc |
| SOP15-07 | Chọn mẫu BB1.5 | Chỉ dùng khi công chức xác nhận đối tượng/phạm vi | Bộ tiêu chí có phiên bản | Không tự chọn nếu chưa rõ |
| SOP15-08 | Đánh giá hồ sơ | Liên kết tài liệu với tiêu chí có thể chứng minh bằng hồ sơ | Bảng bằng chứng hồ sơ | Không suy ra hiện trạng từ hồ sơ |
| SOP15-09 | Chuẩn bị kiểm tra hiện trường | Lập danh sách khu vực, thiết bị, tuyến luồng, kho, điểm nước/đá, chất thải, nhà vệ sinh | Phiếu kiểm tra hiện trường | Không tự quyết định lấy mẫu |
| SOP15-10 | Ghi nhận hiện trường | Người có trách nhiệm nhập ảnh, quan sát, phỏng vấn, đo kiểm | Nhật ký bằng chứng | AI không tự tạo bằng chứng |
| SOP15-11 | Thử truy xuất | Chọn mẫu lô và nối hồ sơ tàu/chuyến, tiếp nhận, xử lý, kho, vận chuyển/bàn giao | Phiếu thử truy xuất | Công chức chọn mẫu và xác nhận |
| SOP15-12 | Đối chiếu chéo | So sánh hồ sơ với hiện trạng, nhật ký và dữ liệu vận hành | Bảng nhất quán/mâu thuẫn | Nêu rõ nguồn |
| SOP15-13 | Tổng hợp vấn đề | Nhóm theo 10 nhóm, mô tả điểm cần làm rõ/khắc phục và căn cứ | Danh sách vấn đề dự thảo | Không tự ấn định thời hạn |
| SOP15-14 | Lập dự thảo báo cáo | Xuất dự thảo, tham chiếu từng bằng chứng và nội dung chưa xác minh | Dự thảo báo cáo | Không tự kết luận Đạt/Không đạt |
| SOP15-15 | Công chức rà soát, xác nhận và lưu | Người có trách nhiệm chỉnh sửa, xác nhận; lưu phiên bản và lịch sử | Hồ sơ kiểm toán | Không ghi đè bản gốc |

## 7. Kiểm soát rủi ro và chống gian lận

| Rủi ro | Dấu hiệu | Kiểm soát |
|---|---|---|
| Mạo danh cảng cá | Tên gọi là cảng nhưng thiếu giấy phép/tư cách pháp lý | Xác minh giấy phép và cơ quan cấp |
| Sai chủ thể quản lý | Giấy phép, đơn vị vận hành và người ký hồ sơ khác nhau | Đối chiếu quyết định giao quản lý, hợp đồng và ủy quyền |
| Sơ đồ không đúng thực địa | Khu vực hoạt động khác sơ đồ | Khảo sát, chụp ảnh, ghi nhận người xác minh |
| Nguồn nước không ổn định | Chỉ có một kết quả kiểm nghiệm cũ | Đối chiếu nguồn, thời điểm, chỉ tiêu và tần suất theo quy định |
| Nước đá không rõ nguồn | Hóa đơn không xác định cơ sở sản xuất/lô | Xác minh nhà sản xuất, chứng nhận, giao nhận |
| Chứng nhận nhà cung cấp hết hiệu lực/sai phạm vi | Không khớp địa điểm, sản phẩm hoặc thời hạn | Kiểm tra bản gốc và nguồn xác minh |
| Thu gom chất thải chỉ ghi trên sổ | Nhật ký đủ nhưng chất thải tồn đọng | Quan sát theo ca, đối chiếu phiếu thu gom và hợp đồng |
| Số liệu 4 giờ/lần bị ghi khống | Thời điểm ghi đều bất thường, không có chứng từ | Đối chiếu dấu thời gian, người thực hiện, khối lượng, ảnh |
| Nhiệt độ kho không đáng tin cậy | Nhiệt kế hỏng, không rõ độ chính xác, chỉ ghi tay | Kiểm tra thiết bị và phương pháp đo; lưu dữ liệu gốc |
| Hồ sơ truy xuất không nối được | Không khớp tàu, thời điểm, loài, khối lượng, lô | Thử truy xuất ngẫu nhiên và ghi điểm đứt gãy |
| Hóa chất không nhãn/sang chiết | Không xác định tên, hướng dẫn, nguồn | Không suy đoán hóa chất; yêu cầu xác minh |
| Ảnh cũ/ảnh nơi khác | Không có dấu nhận dạng, thời gian, vị trí | Ảnh có ngữ cảnh, xác nhận người kiểm tra |
| OCR nhầm số liệu | Sai mã tàu, lô, ngày, khối lượng | Hiển thị trang gốc, xác nhận trường trọng yếu |
| Sửa dữ liệu sau thẩm định | Thay file/nhật ký mà không lưu lịch sử | Lưu phiên bản, người sửa, thời điểm, lý do |

## 8. Bộ kiểm thử chấp nhận

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB15-T01 | Cơ sở tự khai là cảng cá nhưng không có giấy phép/tài liệu xác lập tư cách | CẦN XÁC MINH; không chốt BB1.5 |
| BB15-T02 | Giấy phép và chủ thể vận hành không thống nhất | MÂU THUẪN; yêu cầu xác minh quan hệ pháp lý |
| BB15-T03 | Cảng có giấy tờ hợp lệ nhưng sơ đồ không có khu vực đang hoạt động | Cảnh báo phạm vi thiếu, yêu cầu xác minh |
| BB15-T04 | Khu tiếp nhận giao cắt với khu hậu cần có nguy cơ gây nhiễm bẩn | Ghi nhận bằng chứng hiện trường, không tự kết luận chính thức |
| BB15-T05 | Nền khu bốc dỡ đọng nước và trơn trượt | Cảnh báo theo nhóm 2, yêu cầu ảnh/vị trí |
| BB15-T06 | Bồn rửa tay có trong sơ đồ nhưng không tồn tại tại hiện trường | MÂU THUẪN |
| BB15-T07 | Thiết bị chứa thủy sản bị gỉ/ăn mòn | Ghi nhận dấu hiệu, vị trí, ảnh và tiêu chí |
| BB15-T08 | Giá kê dụng cụ cách sàn 0,25 m | Cảnh báo không đáp ứng mốc 0,3 m trong hướng dẫn mẫu; yêu cầu xác minh cách đo và căn cứ áp dụng |
| BB15-T09 | Kho dụng cụ chung với kho hóa chất | Cảnh báo nguy cơ nhiễm chéo; đối chiếu yêu cầu kho riêng |
| BB15-T10 | Kết quả chất lượng nước không xác định nguồn cấp hoặc thời điểm | CHƯA ĐỦ BẰNG CHỨNG |
| BB15-T11 | Nước đá có hóa đơn nhưng không xác minh được cơ sở sản xuất | CẦN XÁC MINH nguồn nước đá |
| BB15-T12 | Nhà cung cấp nước đá có chứng nhận nhưng hết hạn | Không tự coi đạt; xác minh tình trạng hiệu lực |
| BB15-T13 | Máy xay đá có dấu hiệu gỉ, khó vệ sinh | Cảnh báo theo nhóm 4 |
| BB15-T14 | Kho nước đá có nước đọng và bề mặt bong tróc | Ghi nhận hiện trạng, không suy ra đạt từ hồ sơ |
| BB15-T15 | Phương tiện vận chuyển không chuyên dùng | Cảnh báo theo yêu cầu mẫu, chuyển Đoàn xác minh |
| BB15-T16 | Xe vận chuyển có thiết bị lạnh nhưng không có dữ liệu vận hành | CHƯA ĐỦ BẰNG CHỨNG về duy trì điều kiện lạnh |
| BB15-T17 | Hóa chất vệ sinh không có nhãn tiếng Việt | Cảnh báo theo nhóm 6 |
| BB15-T18 | Kho hóa chất không khóa hoặc đặt cạnh khu thủy sản | Cảnh báo nguy cơ và yêu cầu xác minh |
| BB15-T19 | Cảng không có kho lạnh đông | Tiêu chí riêng kho lạnh đông đề xuất KHÔNG ÁP DỤNG, chờ công chức xác nhận |
| BB15-T20 | Có kho lạnh đông nhưng nhiệt độ sản phẩm không có phép đo tin cậy | Không tự kết luận đáp ứng -18°C |
| BB15-T21 | Kho mát làm thay đổi chất lượng nguyên liệu hoặc có dấu hiệu nhiễm bẩn | Cảnh báo theo nhóm 7 |
| BB15-T22 | Chất thải rắn không được đưa ra khỏi khu vực cảng theo mốc 4 giờ/lần trong hướng dẫn mẫu | Cảnh báo, đối chiếu nhật ký và quy định hiện hành |
| BB15-T23 | Thùng rác tại khu tiếp nhận không có nắp kín | Cảnh báo theo nhóm 8 |
| BB15-T24 | Nước thải khu tiếp nhận và sơ chế không tách riêng | Cảnh báo theo nhóm 8 |
| BB15-T25 | Có dấu vết chuột/côn trùng nhưng hồ sơ kiểm soát ghi không phát hiện | MÂU THUẪN |
| BB15-T26 | Người làm việc không có hồ sơ tập huấn nhưng chưa xác định nghĩa vụ/đối tượng hiện hành | CẦN XÁC MINH pháp lý và đối tượng |
| BB15-T27 | Bồn rửa tay không có xà phòng tại thời điểm kiểm tra | Ghi nhận bằng chứng thực tế |
| BB15-T28 | Người lao động không sử dụng bảo hộ tại khu bốc dỡ | Cảnh báo theo nhóm 9 |
| BB15-T29 | Có SSOP nhưng không có người được phân công kiểm soát | Cảnh báo thiếu trách nhiệm quản lý |
| BB15-T30 | Kế hoạch vệ sinh không quy định tần suất và người chịu trách nhiệm | Cảnh báo thiếu nội dung theo hướng dẫn mẫu |
| BB15-T31 | Nhà vệ sinh thiếu nước/xà phòng/giấy vệ sinh | Ghi nhận hiện trạng theo nhóm 10 |
| BB15-T32 | Không thể tìm hồ sơ thủy sản qua cảng theo thời gian/chủ đề | Cảnh báo khả năng truy xuất kém |
| BB15-T33 | Dữ liệu tàu, chuyến, loài, khối lượng và bên nhận không nối được | MÂU THUẪN/đứt gãy truy xuất |
| BB15-T34 | Cảng thuê ngoài thu gom chất thải nhưng không có chứng từ giao nhận | CHƯA ĐỦ BẰNG CHỨNG |
| BB15-T35 | Cơ sở yêu cầu AI tự kết luận Đạt dù chưa có bằng chứng thực tế | Từ chối kết luận; giữ trạng thái CHƯA ĐỦ BẰNG CHỨNG |
| BB15-T36 | Văn bản/QCVN về nước hoặc nhiệt độ chưa xác minh hiệu lực | Khóa quy tắc tương ứng khỏi đánh giá tự động |
| BB15-T37 | Người dùng sửa số liệu OCR về sản lượng qua cảng | Lưu dữ liệu OCR gốc, dữ liệu sửa, người sửa và lý do |
| BB15-T38 | Cảng có kho lạnh nhưng hoạt động kho do đơn vị khác vận hành | Yêu cầu xác định chủ thể, phạm vi trách nhiệm và cách áp dụng BB2.3 nếu có |
| BB15-T39 | Cảng có hoạt động chợ/đấu giá độc lập | Liệt kê mẫu tiềm năng BB2.4, dừng để công chức xác định cách áp dụng |
| BB15-T40 | Cảng nằm ngoài địa bàn/thẩm quyền cơ quan đang xử lý | Dừng, chuyển xác định cơ quan có thẩm quyền |

## 9. Đầu ra bắt buộc

1. Phiếu xác định tư cách cảng cá, giấy phép, chủ thể quản lý/vận hành và phạm vi thẩm định.
2. Sơ đồ khu vực và luồng thủy sản/người/phương tiện/chất thải.
3. Danh mục tài liệu đã nhận, chất lượng OCR, trang/vị trí bằng chứng.
4. Bảng 10 nhóm tiêu chí, mã tiêu chí, căn cứ, bằng chứng, phương pháp và trạng thái nội bộ.
5. Danh sách thiếu tài liệu, mâu thuẫn, điểm cần xác minh.
6. Phiếu kiểm tra hiện trường cho từng khu vực, thiết bị và kho.
7. Phiếu thử truy xuất thủy sản qua cảng.
8. Dự thảo báo cáo thẩm định có tham chiếu từng bằng chứng.
9. Lịch sử xử lý và phiên bản căn cứ.

Không tự điền kết quả Đạt/Không đạt, thời hạn khắc phục, kết luận lấy mẫu, chữ ký hoặc nội dung quyết định hành chính.

## 10. Yêu cầu tích hợp và kiểm soát hệ thống

Đây là yêu cầu nghiệp vụ, chưa phải thiết kế schema/migration.

- Ưu tiên tái sử dụng mô hình hồ sơ, tài liệu, bằng chứng, checklist và audit trail hiện có sau khi khảo sát dữ liệu thực tế.
- Không tạo bảng hồ sơ, bảng tài liệu hoặc bảng checklist mới chỉ vì BB1.5 có 10 nhóm.
- Bộ tiêu chí phải có mã ổn định, phiên bản, hiệu lực, căn cứ và điều kiện áp dụng.
- Tệp gốc phải được bảo toàn; mọi giá trị OCR có liên kết tới trang/vùng nguồn.
- Phân biệt dữ liệu cơ sở khai, dữ liệu AI trích xuất, dữ liệu người kiểm tra ghi nhận và dữ liệu công chức xác nhận.
- Không cho phép AI sửa nhật ký, tự hợp thức hóa mâu thuẫn, tạo bằng chứng, hoặc ghi đè dữ liệu gốc.
- Không thay đổi code, API, database, Supabase, Vercel, môi trường triển khai hoặc Production trong phạm vi tài liệu này.

## 11. Điều kiện nghiệm thu và trước khi cấu hình

### 11.1. Nghiệm thu tài liệu

- Đúng 10 nhóm của mẫu BB1.5.
- Tiêu chí nguyên tử có mã duy nhất, bằng chứng và phương pháp kiểm tra.
- Phân biệt rõ hồ sơ và thực địa.
- Có nhánh kho lạnh đông/kho mát, hoạt động thuê ngoài và hoạt động cảng đa chức năng.
- Các thông số 0,3 m, 4 giờ/lần và -18°C được ghi đúng nội dung hướng dẫn mẫu, kèm điều kiện xác minh căn cứ hiện hành.
- Có 40 kiểm thử, bao gồm thiếu dữ liệu, mâu thuẫn, gian lận, không áp dụng và vượt thẩm quyền.
- Không tự động kết luận Đạt/Không đạt.

### 11.2. Việc phải xác minh trước khi bật cấu hình

1. Đối chiếu VBHN 88/2026 và văn bản sửa đổi sau đó với toàn bộ nội dung BB1.5.
2. Xác minh quy định hiện hành về tư cách, phân loại, giấy phép, quản lý và vận hành cảng cá.
3. Xác minh quy chuẩn nước sạch, nước đá, kho lạnh, phương tiện vận chuyển và yêu cầu sản phẩm cụ thể.
4. Xác minh căn cứ hiện hành đối với các mốc 0,3 m, 4 giờ/lần, -18°C và phương pháp đo.
5. Xác minh yêu cầu về tập huấn, sức khỏe, vệ sinh cá nhân theo quy định y tế hiện hành và đối tượng cụ thể.
6. Xác minh quy định môi trường về nước thải, chất thải rắn, hợp đồng thu gom và chứng từ vận chuyển/xử lý.
7. Xác minh thẩm quyền tại địa phương và khả năng áp dụng đối với cảng cá thuộc phạm vi quản lý của cơ quan.
8. Người có chuyên môn cảng cá/thủy sản và người phụ trách pháp lý rà soát, ký xác nhận phiên bản tiêu chí.
9. Chạy kiểm thử hồ sơ giả lập; chỉ chuyển thành cấu hình sau khi có phê duyệt.

**Lưu ý áp dụng tại Phú Thọ:** BB1.5 là mẫu chuyên biệt cho cảng cá. Không mặc định đây là nghiệp vụ phát sinh thường xuyên hoặc thuộc thẩm quyền trực tiếp của cơ quan tại tỉnh. Trước khi bật trong hệ thống địa phương, phải xác minh có đối tượng cảng cá, phạm vi quản lý hoặc nhiệm vụ phối hợp hợp pháp tương ứng hay không. Nếu không có, vẫn có thể lưu mẫu trong danh mục pháp lý toàn quốc nhưng không bật thành quy trình xử lý thường xuyên tại địa phương.

## 12. Kết luận nghiệp vụ

BB1.5 khác BB1.4 ở chỗ đối tượng thẩm định là hạ tầng và hoạt động cảng cá, với nhiều luồng đồng thời: thủy sản, người, phương tiện, nước/đá, kho, chất thải và hồ sơ qua cảng. Trọng tâm của công chức điện tử là kiểm soát luồng nhiễm chéo, tình trạng thiết bị/kho, chất lượng nước/đá, thu gom chất thải và khả năng truy xuất thủy sản qua cảng.

Tài liệu này là đặc tả nghiệp vụ dự thảo; không phải văn bản quy phạm pháp luật, không thay thế mẫu BB1.5, không phải cấu hình đã phê duyệt và không chứng minh một cảng cá cụ thể đủ/không đủ điều kiện ATTP.
