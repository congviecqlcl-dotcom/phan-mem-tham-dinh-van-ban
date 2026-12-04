# ĐẶC TẢ TIÊU CHÍ THẨM ĐỊNH CÓ THỂ LẬP TRÌNH — BB 1.6
## Cơ sở sản xuất nước đá phục vụ sản xuất và bảo quản thực phẩm nông, lâm, thủy sản

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày lập: 30/11/2026
- Phiên bản: 1.0-draft
- Trạng thái: Đặc tả nghiệp vụ dự thảo; chưa được phê duyệt làm cấu hình chạy thật.

## 1. Mục đích và phạm vi

Tài liệu chuyển mẫu BB1.6 và hướng dẫn thẩm định, xếp loại điều kiện bảo đảm ATTP cơ sở sản xuất nước đá tại Phụ lục II Thông tư 17/2024/TT-BNNPTNT thành tiêu chí nghiệp vụ có thể kiểm thử.

**Phạm vi chính thức của mẫu:** cơ sở sản xuất nước đá phục vụ sản xuất và bảo quản thực phẩm nông, lâm, thủy sản.

Đánh giá theo toàn bộ chuỗi công đoạn thực tế của cơ sở:
- Nguồn nước đầu vào và hệ thống cấp nước;
- Bể chứa nước, bể làm đá, bể ra khuôn;
- Công nghệ sản xuất đá thực tế (đá cây, đá viên, đá vảy, đá xay hoặc loại khác);
- Thiết bị, khuôn, khay, máng dẫn, máy xay, phương tiện vận chuyển;
- Bảo quản, bốc dỡ và giao nhận nước đá;
- Vệ sinh nhà xưởng, thiết bị, dụng cụ và bề mặt tiếp xúc;
- Vệ sinh cá nhân người lao động;
- Đào tạo, tài liệu và thiết bị kiểm soát ATTP;
- Chương trình bảo đảm ATTP và hồ sơ thực hiện.

Không thuộc phạm vi:
- Thẩm định cảng cá theo BB1.5;
- Thẩm định tàu cá theo BB1.4;
- Thẩm định kho lạnh bảo quản thực phẩm độc lập theo BB2.3;
- Thẩm định cơ sở chế biến thực phẩm sử dụng nước đá như một nguyên liệu/công đoạn theo BB2.2;
- Đánh giá toàn diện chất lượng thương mại, công suất kinh tế hoặc hiệu suất năng lượng của nhà máy;
- Thay thế kiểm nghiệm, thanh tra, thẩm định thực tế hoặc quyết định của cơ quan có thẩm quyền.

**Phân biệt trọng yếu:** BB1.6 đánh giá cơ sở sản xuất nước đá; BB1.5 chỉ đánh giá việc cảng cá tiếp nhận, bảo quản, bốc dỡ và sử dụng nước đá tại cảng. Chứng từ nhà cung cấp nước đá tại BB1.5 không thay thế việc thẩm định nhà sản xuất theo BB1.6.

**Giới hạn AI:** AI chỉ trích xuất dữ liệu, đối chiếu tiêu chí, nêu bằng chứng và cảnh báo. AI không tự kết luận Đạt/Không đạt, không quyết định lấy mẫu, không ấn định thời hạn khắc phục, không ký hoặc phát hành kết quả chứng nhận.

## 2. Căn cứ pháp lý và quy tắc sử dụng

### 2.1. Nguồn chính

1. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB1.6 và phần hướng dẫn thẩm định, xếp loại.
   - Bản PDF trên Cổng dữ liệu Chính phủ: https://datafiles.chinhphu.vn/cpp/files/vbpq/2024/12/17-bnnptnt.signed.pdf
   - Công báo Chính phủ: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52995?format=pdf
2. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026 và văn bản sửa đổi, bổ sung có hiệu lực sau ngày hợp nhất:
   - https://vanban.chinhphu.vn/?docid=219564&pageid=27160
3. Luật An toàn thực phẩm số 55/2010/QH12 và văn bản sửa đổi, bổ sung còn hiệu lực.
4. Quy chuẩn kỹ thuật quốc gia về chất lượng nước dùng cho mục đích tương ứng; quy chuẩn/tiêu chuẩn liên quan đến nước đá dùng trong thực phẩm, nếu thuộc phạm vi áp dụng.
5. Quy định về chất lượng sản phẩm, hàng hóa, tiêu chuẩn công bố áp dụng, ghi nhãn, đo lường, kiểm nghiệm, hóa chất sử dụng trong vệ sinh và các yêu cầu môi trường liên quan.
6. Quy định về hồ sơ sức khỏe, vệ sinh cá nhân và đào tạo/tập huấn người trực tiếp sản xuất còn hiệu lực.

### 2.2. Nguyên tắc pháp lý bắt buộc

- Mẫu BB1.6 có 8 nhóm chỉ tiêu. Giữ nguyên tên và thứ tự nhóm trong báo cáo; tiêu chí nguyên tử bên dưới chỉ là cách phân rã nghiệp vụ.
- Mẫu ghi căn cứ chung Luật ATTP Điều 19 khoản 1 điểm a và QCKT tương ứng (nếu có) cho nhiều nhóm. Không tự mở rộng thành điều khoản cụ thể khác nếu chưa xác minh nguyên văn, hiệu lực và sự phù hợp.
- Hướng dẫn BB1.6 có mô tả chi tiết các yêu cầu thực địa. Khi quy tắc hướng dẫn có thể bị ảnh hưởng bởi quy chuẩn/văn bản mới, phải ghi nhận là điểm cần rà soát, không tự động khóa kết quả pháp lý.
- Không tự đặt giới hạn vi sinh, hóa học, tần suất kiểm nghiệm, nồng độ hóa chất, thời gian tiếp xúc, nhiệt độ hoặc thời hạn lưu hồ sơ nếu chưa có căn cứ áp dụng cụ thể.
- Không dùng tiêu chuẩn nước uống trực tiếp cho mọi mục đích nước nếu chưa xác định đúng quy chuẩn và mục đích sử dụng.
- Tài liệu về tập huấn, sức khỏe hoặc đăng ký kinh doanh xuất hiện trong hồ sơ quản lý không tự động trở thành thành phần hồ sơ TTHC nộp ban đầu; thành phần hồ sơ phải tra cứu theo thủ tục đang có hiệu lực.
- Đoàn thẩm định đánh giá Đạt/Không đạt theo mẫu; AI chỉ đề xuất trạng thái nội bộ và dẫn bằng chứng.

### 2.3. Các yêu cầu kỹ thuật trong hướng dẫn mẫu cần xác minh trước khi tự động hóa

| Nội dung | Hướng dẫn BB1.6 nêu | Kiểm soát |
|---|---|---|
| Cao độ bể | Mặt bể làm nước đá, bể chứa nước làm đá, bể ra khuôn cao hơn nền phân xưởng từ 60 cm trở lên | Ghi nhận đúng mốc của hướng dẫn; xác minh còn phù hợp với quy chuẩn/thiết kế hiện hành và phương pháp đo |
| Bể ra khuôn | Nước trong bể ra khuôn phải được thay sau mỗi ca sản xuất | Kiểm tra nhật ký và thực tế; xác minh cách xác định ca sản xuất và yêu cầu còn hiệu lực |
| Nền nhà xưởng/cống rãnh | Quét dọn, cọ rửa, vệ sinh và khử trùng sau mỗi ngày sản xuất | Đối chiếu lịch sản xuất, nhật ký và quan sát; không chấp nhận nhật ký không có dấu vết |
| Thiết bị xay đá, khuôn, máng | Vệ sinh sau mỗi chu kỳ sử dụng, bảo quản nơi khô ráo, sạch sẽ | Xác định chu kỳ thực tế và cách ghi nhận |
| Nước muối | Dung dịch nước muối dùng sản xuất đá được lắng lọc, làm sạch trước khi đưa vào bể làm đá | Chỉ áp dụng khi công nghệ thực tế sử dụng nước muối |
| Bồn nhúng ủng | Có bể nhúng ủng khử trùng trước cửa vào xưởng | Kiểm tra bố trí, dung dịch, thay mới và cách kiểm soát; xác minh yêu cầu kỹ thuật hiện hành |
| Nước sạch | Nước sản xuất đá, nước ra khuôn và nước vệ sinh bề mặt tiếp xúc phải đáp ứng yêu cầu an toàn vệ sinh | Xác định mục đích, nguồn, chỉ tiêu, quy chuẩn và thời điểm áp dụng |

## 3. Định danh cơ sở và dữ liệu đầu vào

### 3.1. Dữ liệu định danh

| Trường | Nội dung | Nguồn chứng minh |
|---|---|---|
| facility_name | Tên cơ sở | Hồ sơ pháp lý |
| business_registration_no | Mã số đăng ký kinh doanh | Giấy tờ đăng ký hợp lệ |
| facility_address | Địa chỉ cơ sở sản xuất | Hồ sơ và kiểm tra thực tế |
| operator_name | Chủ thể vận hành | Hồ sơ pháp lý, xác minh |
| production_site | Vị trí nhà xưởng | Hồ sơ và bản đồ |
| ice_types | Loại nước đá sản xuất | Quan sát dây chuyền, hồ sơ sản phẩm |
| production_process | Quy trình/công nghệ sản xuất | Sơ đồ, thuyết minh, quan sát |
| water_source | Nguồn nước đầu vào | Hợp đồng/giấy tờ nguồn cấp, sơ đồ, xác minh |
| water_use_purposes | Mục đích sử dụng nước | Sơ đồ hệ thống, phỏng vấn |
| production_shifts | Ca sản xuất | Lịch vận hành |
| capacity_declared | Công suất khai báo | Hồ sơ thiết bị, dữ liệu vận hành |
| storage_method | Cách bảo quản nước đá | Kho, khu vực, phương tiện |
| distribution_method | Phương thức bốc dỡ/vận chuyển/giao hàng | Phương tiện, chứng từ giao nhận |
| assessment_scope | Phạm vi cơ sở/khu vực được thẩm định | Quyết định/kế hoạch và xác nhận công chức |

Dữ liệu định danh không đồng nghĩa với thành phần hồ sơ TTHC bắt buộc nộp. Hệ thống phải phân biệt dữ liệu khai báo, dữ liệu xác minh và dữ liệu dùng để đánh giá.

### 3.2. Hồ sơ/tài liệu có thể liên quan

Danh mục dưới đây là gợi ý nguồn bằng chứng cho thẩm định, không phải tuyên bố mọi tài liệu đều là thành phần hồ sơ TTHC:
- Hồ sơ pháp lý của cơ sở;
- Sơ đồ mặt bằng, sơ đồ dây chuyền và hệ thống cấp nước;
- Hồ sơ nguồn nước, kết quả kiểm nghiệm phù hợp;
- Hồ sơ sản phẩm, tiêu chuẩn công bố áp dụng, nhãn sản phẩm nếu thuộc diện;
- Danh mục thiết bị, tài liệu kỹ thuật, hồ sơ bảo trì;
- Quy trình vệ sinh, khử trùng và nhật ký thực hiện;
- Hồ sơ hóa chất vệ sinh/khử trùng;
- Hồ sơ tập huấn, phân công và sức khỏe của người lao động theo nghĩa vụ hiện hành;
- Chương trình bảo đảm ATTP, SSOP hoặc tài liệu tương đương phù hợp;
- Hồ sơ kiểm soát sản xuất, kiểm tra chất lượng, xử lý sai lệch;
- Hồ sơ giao nhận, vận chuyển và phản ánh/khiếu nại về chất lượng nước đá.

### 3.3. Cấu trúc bằng chứng

Mỗi nhận xét phải có:
- Mã tiêu chí;
- Dữ kiện trích xuất/quan sát;
- Loại bằng chứng: tài liệu, ảnh, video, quan sát, phỏng vấn, kết quả thử nghiệm;
- Tên tài liệu, trang/mục/vị trí hoặc mã ảnh/biên bản;
- Thời điểm, người ghi nhận, người xác nhận;
- Nguồn gốc, phiên bản, chất lượng OCR;
- Giới hạn bằng chứng và mâu thuẫn;
- Nhận định AI tách biệt với xác nhận của công chức.

Kết quả kiểm nghiệm phải gắn với mẫu, vị trí lấy mẫu, thời gian lấy, phương pháp, chỉ tiêu, đơn vị thử nghiệm, tình trạng mẫu và quy chuẩn/tiêu chuẩn đối chiếu. Không chấp nhận một phiếu thử nghiệm không rõ mẫu hoặc không chứng minh được mẫu đại diện cho nguồn nước đang sử dụng.

### 3.4. Trạng thái nội bộ

- PHÙ HỢP TRÊN HỒ SƠ;
- BẰNG CHỨNG THỰC TẾ ĐÃ ĐƯỢC GHI NHẬN;
- CHƯA ĐỦ BẰNG CHỨNG;
- CÓ DẤU HIỆU KHÔNG PHÙ HỢP;
- MÂU THUẪN;
- CẦN XÁC MINH;
- KHÔNG ÁP DỤNG — CHỜ CÔNG CHỨC XÁC NHẬN;
- CHƯA ĐÁNH GIÁ.

Không có trạng thái AI tự kết luận chính thức Đạt/Không đạt.

## 4. Bộ tiêu chí nguyên tử theo 8 nhóm BB1.6

Các mã BB16-xx-xx là mã nghiệp vụ ổn định để truy vết. Tiêu chí phụ thuộc công nghệ phải được điều kiện hóa; không áp dụng máy móc một quy trình đá cây/nước muối cho dây chuyền đá viên hoặc công nghệ khác.

### Nhóm 1 — Địa điểm và bố trí mặt bằng

Căn cứ mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng nếu có. Phương pháp: kiểm tra thực tế và phỏng vấn khi cần. Phạm vi: toàn bộ khu vực sản xuất đá và khu vực lân cận.

| Mã | Câu hỏi/tiêu chí nguyên tử | Bằng chứng/phương pháp | Kiểm soát |
|---|---|---|---|
| BB16-01-01 | Vị trí cơ sở có tránh được nguy cơ ô nhiễm từ môi trường bên ngoài vào nước đá không? | Khảo sát khu vực lân cận, nguồn thải, khí thải, bãi rác, chăn nuôi | Không chỉ dựa bản đồ hoặc cam kết |
| BB16-01-02 | Có nguồn gây ô nhiễm từ khu vực chăn nuôi, bãi rác, khí thải hoặc hoạt động khác ảnh hưởng đến cơ sở không? | Quan sát, xác định hướng gió/đường lan truyền, phỏng vấn | Ghi rõ nguồn và đường tác động |
| BB16-01-03 | Khu sản xuất nước đá có được ngăn cách với phòng máy không? | Sơ đồ và quan sát ranh giới, cửa, thông khí | Đánh giá nguy cơ dầu, mỡ, nhiệt, bụi |
| BB16-01-04 | Khu sản xuất nước đá có được ngăn cách với khu chứa xăng dầu không? | Quan sát, sơ đồ và kiểm tra đường vận chuyển nhiên liệu | Ghi nhận nguy cơ rò rỉ/hơi |
| BB16-01-05 | Khu sản xuất nước đá có được ngăn cách với nhà vệ sinh không? | Quan sát vị trí, cửa, thông khí, thoát nước | Không coi vách ngăn hình thức là đủ nếu vẫn có nguy cơ |
| BB16-01-06 | Các khu vực bể chứa nước, bể làm đá, ra khuôn, phân phối và kho đá có được bố trí hợp lý theo luồng sản xuất không? | Sơ đồ dây chuyền và quan sát | Đối chiếu sơ đồ với hiện trạng |
| BB16-01-07 | Cơ sở có đủ nguồn nước phục vụ sản xuất và vệ sinh không? | Hồ sơ nguồn cấp, công suất cấp, quan sát vận hành | Không suy ra đủ nước từ một hóa đơn |
| BB16-01-08 | Cơ sở có đủ nguồn điện phục vụ sản xuất và vệ sinh không? | Hồ sơ nguồn điện, công suất thiết bị, dữ liệu vận hành | Không đánh giá chất lượng điện ngoài phạm vi |
| BB16-01-09 | Khu vực sản xuất có bị đọng nước khi mưa hoặc ngập nước khi thủy triều lên không? | Quan sát, dấu vết ngập, nhật ký sự cố, phỏng vấn | Nếu không gặp điều kiện mưa/triều, yêu cầu bằng chứng bổ sung |
| BB16-01-10 | Mặt bằng có thuận tiện cho sản xuất, bảo quản và vận chuyển nước đá không? | Quan sát luồng, lối đi, điểm giao cắt, thao tác | Ghi nhận nút thắt gây nhiễm bẩn |
| BB16-01-11 | Có đủ không gian/khu vực để vệ sinh và khử trùng nhà xưởng, thiết bị, dụng cụ không? | Quan sát khu vệ sinh, điểm cấp nước, thoát nước và lưu giữ dụng cụ | Không đánh giá chỉ theo diện tích khai báo |
| BB16-01-12 | Khu vực ra đá, đóng gói, phân phối có được bảo vệ khỏi bụi bẩn và nguồn nhiễm từ khu vực lân cận không? | Quan sát mái che, cửa, luồng người và hàng | Ghi nhận tình trạng hoạt động thực tế |

### Nhóm 2 — Kết cấu nhà xưởng

Căn cứ mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng nếu có. Phạm vi: tường rào, mái che, nền phân xưởng và khu vực phụ trợ.

| Mã | Câu hỏi/tiêu chí nguyên tử | Bằng chứng/phương pháp | Kiểm soát |
|---|---|---|---|
| BB16-02-01 | Cơ sở có tường rào/tường bao ngăn cách với bên ngoài phù hợp để giảm nguy cơ xâm nhập của động vật gây hại không? | Quan sát chu vi, khe hở, cổng và lối mở | Không mặc định phải là một kiểu vật liệu cụ thể |
| BB16-02-02 | Kết cấu nhà xưởng có vững chắc không? | Quan sát kết cấu, hư hỏng, hồ sơ bảo trì | Không thay thế đánh giá an toàn xây dựng |
| BB16-02-03 | Mái che có chắc chắn và kín phù hợp không? | Quan sát mái, điểm nối, khe hở | Ghi rõ khu vực hở |
| BB16-02-04 | Mái có bị dột khi mưa hoặc có dấu vết thấm dột không? | Quan sát, dấu vết, nhật ký sửa chữa | Nếu trời khô, vẫn kiểm tra dấu vết |
| BB16-02-05 | Mặt bể làm nước đá có cao hơn nền phân xưởng từ 60 cm trở lên theo hướng dẫn mẫu không? | Đo thực tế, ảnh có thước đo và định vị bể | Xác minh yêu cầu kỹ thuật còn hiệu lực trước tự động hóa |
| BB16-02-06 | Bể chứa nước làm nước đá có cao hơn nền phân xưởng từ 60 cm trở lên theo hướng dẫn mẫu không? | Đo thực tế từng bể, hồ sơ thiết kế nếu có | Không dùng số đo của bể khác |
| BB16-02-07 | Bể ra khuôn nước đá có cao hơn nền phân xưởng từ 60 cm trở lên theo hướng dẫn mẫu không? | Đo thực tế và ảnh | Ghi riêng từng bể |
| BB16-02-08 | Nền có cứng, phẳng và chịu được tải trọng hoạt động không? | Quan sát nứt, lún, bong tróc; hồ sơ nếu cần | Không kết luận kết cấu chịu lực ngoài chuyên môn |
| BB16-02-09 | Nền có chống trơn trượt phù hợp với điều kiện thường xuyên ẩm ướt không? | Quan sát, kiểm tra thao tác an toàn | Không tự đặt hệ số ma sát |
| BB16-02-10 | Nền tại khu vực có nước thải có không thấm nước không? | Quan sát thấm, bong, ẩm kéo dài | Ghi nhận vị trí và phạm vi |
| BB16-02-11 | Hệ thống thoát nước có bề mặt nhẵn và khả năng thoát nước tốt không? | Quan sát, thử dòng chảy khi phù hợp | Không tự đặt độ dốc/đường kính |
| BB16-02-12 | Nhà xưởng có thiết kế thuận tiện cho vệ sinh và khử trùng không? | Quan sát góc khuất, khe nối, bề mặt, khả năng tiếp cận | Nêu rõ điểm không thể vệ sinh |
| BB16-02-13 | Nhà xưởng và các cấu kiện có được bảo trì trong tình trạng tốt không? | Nhật ký bảo trì, quan sát, phỏng vấn | Đối chiếu hồ sơ với hiện trạng |

### Nhóm 3 — Hệ thống cung cấp nước

Căn cứ mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng nếu có. Phạm vi: bể chứa, đường ống, vòi nước và toàn bộ hệ thống cấp nước.

| Mã | Câu hỏi/tiêu chí nguyên tử | Bằng chứng/phương pháp | Kiểm soát |
|---|---|---|---|
| BB16-03-01 | Nguồn nước dùng sản xuất nước đá có được xác định rõ và truy xuất được không? | Hồ sơ nguồn cấp, hợp đồng, sơ đồ, xác minh | Không chỉ dựa lời khai |
| BB16-03-02 | Nước sử dụng sản xuất nước đá có đáp ứng yêu cầu nước sạch theo quy định áp dụng không? | Kết quả thử nghiệm phù hợp, hồ sơ nguồn và kiểm tra thực tế | Xác định quy chuẩn đúng mục đích |
| BB16-03-03 | Nước dùng ra khuôn nước đá có đáp ứng yêu cầu nước sạch theo quy định áp dụng không? | Nguồn, điểm lấy mẫu, kết quả kiểm nghiệm | Không mặc định giống kết quả ở điểm đầu nguồn nếu hệ thống có nguy cơ tái nhiễm |
| BB16-03-04 | Nước dùng vệ sinh bề mặt tiếp xúc trực tiếp với nước đá có đáp ứng yêu cầu vệ sinh áp dụng không? | Xác định điểm dùng, nguồn và hồ sơ chất lượng | Phân biệt với nước cứu hỏa/nước vệ sinh sàn |
| BB16-03-05 | Nước có dấu hiệu hoặc bằng chứng nhiễm hóa chất độc hại không? | Kết quả phân tích, điều tra nguồn, sự cố | Không kết luận từ màu/mùi đơn thuần |
| BB16-03-06 | Nước có bằng chứng nhiễm vi sinh vật gây bệnh theo chỉ tiêu áp dụng không? | Phiếu thử nghiệm, phương pháp, mẫu và quy chuẩn | AI không tự diễn giải ngoài giới hạn phương pháp |
| BB16-03-07 | Hệ thống bể chứa, đường ống, vòi nước có làm bằng vật liệu phù hợp không? | Quan sát, hồ sơ vật liệu, kiểm tra điểm tiếp xúc | Không tự xác nhận thành phần vật liệu nếu thiếu hồ sơ |
| BB16-03-08 | Nắp bể nước làm đá có vật liệu không độc theo hướng dẫn mẫu không? | Quan sát và hồ sơ vật liệu khi cần | Ghi nhận nắp hở/hư hỏng |
| BB16-03-09 | Bể chứa, đường ống, vòi nước có vật liệu không gỉ theo hướng dẫn mẫu không? | Quan sát ăn mòn, hồ sơ vật liệu | Không kết luận hợp kim bằng mắt |
| BB16-03-10 | Hệ thống nước dùng sản xuất đá có được phân biệt với hệ thống nước dùng mục đích khác không? | Sơ đồ, màu/nhãn đường ống nếu có, truy vết thực tế | Kiểm tra khả năng đấu nối chéo |
| BB16-03-11 | Hệ thống nước sản xuất đá có tránh được nhiễm chéo với nước vệ sinh, cứu hỏa hoặc hệ thống khác không? | Truy vết đường ống, van, điểm giao nối | Nếu không xác định được tuyến: CẦN XÁC MINH |
| BB16-03-12 | Bể chứa nước có nắp che và được bảo vệ khỏi bụi, côn trùng, động vật gây hại không? | Quan sát nắp, khe hở, lưới chắn | Không suy ra từ bản vẽ |
| BB16-03-13 | Bể chứa nước có được vệ sinh và thay nước định kỳ phù hợp không? | Lịch vệ sinh, nhật ký, quan sát cặn bẩn | Tần suất phải theo quy định/quy trình được phê duyệt |
| BB16-03-14 | Có hồ sơ theo dõi chất lượng nước gắn với nguồn, thời điểm, vị trí và chỉ tiêu thử nghiệm không? | Phiếu kết quả và nhật ký lấy mẫu | Kiểm tra tính đại diện của mẫu |

### Nhóm 4 — Trang thiết bị, phương tiện, dụng cụ sản xuất

Căn cứ mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng nếu có. Phạm vi: toàn bộ thiết bị, phương tiện, dụng cụ sản xuất, bảo quản và vận chuyển nước đá.

| Mã | Câu hỏi/tiêu chí nguyên tử | Bằng chứng/phương pháp | Kiểm soát |
|---|---|---|---|
| BB16-04-01 | Khuôn/khay đá có vật liệu không gây độc và không thấm nước không? | Hồ sơ vật liệu, quan sát bề mặt | Không suy ra từ tên thương mại |
| BB16-04-02 | Bề mặt khuôn/khay có nhẵn và dễ vệ sinh không? | Quan sát, kiểm tra khe, mối nối | Ghi rõ vùng tích tụ bẩn |
| BB16-04-03 | Bể làm đá có vật liệu và kết cấu phù hợp, không gây nhiễm bẩn không? | Hồ sơ, quan sát và kiểm tra bề mặt | Đánh giá theo công nghệ thực tế |
| BB16-04-04 | Bể chứa nước có kết cấu phù hợp và dễ vệ sinh không? | Quan sát, hồ sơ thiết kế/vật liệu | Không suy ra từ dung tích |
| BB16-04-05 | Thiết bị ra đá có bề mặt tiếp xúc không gỉ, không độc và không bị hư hỏng không? | Quan sát, hồ sơ kỹ thuật | Ghi nhận vị trí tiếp xúc trực tiếp |
| BB16-04-06 | Máng dẫn nước đá xay có bề mặt nhẵn, không thấm nước và dễ vệ sinh không? | Quan sát toàn tuyến | Chỉ áp dụng nếu có máy xay/máng |
| BB16-04-07 | Máy xay đá có vật liệu phù hợp, không gỉ và không gây nhiễm bẩn không? | Hồ sơ kỹ thuật, quan sát | Chỉ áp dụng khi có |
| BB16-04-08 | Xe/thiết bị vận chuyển nước đá có bề mặt tiếp xúc phù hợp và dễ vệ sinh không? | Quan sát, hồ sơ phương tiện | Phân biệt xe trong cơ sở và phương tiện thuê ngoài |
| BB16-04-09 | Kho bảo quản nước đá có bề mặt và kết cấu hạn chế nhiễm bẩn không? | Quan sát, sơ đồ, hồ sơ kho | Không đánh giá như kho lạnh thực phẩm BB2.3 nếu không thuộc phạm vi |
| BB16-04-10 | Ống gas/ống nước và đường dẫn kỹ thuật có nguyên vẹn, không rò rỉ và không gây nguy cơ nhiễm bẩn không? | Quan sát, hồ sơ bảo trì | Không thay thế kiểm định an toàn thiết bị |
| BB16-04-11 | Thiết bị, phương tiện và dụng cụ có được bảo quản đúng nơi quy định, tránh nhiễm bẩn không? | Quan sát vị trí lưu giữ, phân khu sạch/bẩn | Đối chiếu quy trình |
| BB16-04-12 | Thiết bị, dụng cụ có được bảo trì, không hư hỏng, không gỉ sét không? | Nhật ký bảo trì, quan sát | Không chấp nhận chỉ có lịch bảo trì mà thiết bị vẫn hỏng |
| BB16-04-13 | Thiết bị có được bố trí để thuận tiện vệ sinh, khử trùng và kiểm tra không? | Quan sát khoảng tiếp cận, khe khuất | Không tự đặt khoảng cách số học |
| BB16-04-14 | Thiết bị đo/giám sát thông số sản xuất có phù hợp và hoạt động không? | Danh mục thiết bị, hồ sơ kiểm tra/hiệu chuẩn nếu áp dụng | Chỉ áp dụng thông số có căn cứ công nghệ/tiêu chuẩn |

### Nhóm 5 — Vệ sinh trong sản xuất, bốc dỡ và vận chuyển nước đá

Căn cứ mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng nếu có. Phạm vi: nước muối, nước sản xuất, nước ra khuôn, nước vệ sinh, nhà xưởng, phương tiện, dụng cụ và thiết bị.

| Mã | Câu hỏi/tiêu chí nguyên tử | Bằng chứng/phương pháp | Kiểm soát |
|---|---|---|---|
| BB16-05-01 | Cơ sở có sử dụng dung dịch nước muối trong công nghệ sản xuất đá không? | Sơ đồ công nghệ, quan sát, phỏng vấn | Trường phân nhánh; không áp dụng nếu không sử dụng |
| BB16-05-02 | Nếu có sử dụng, dung dịch nước muối có được lắng lọc trước khi đưa vào bể làm đá không? | Quy trình, nhật ký, quan sát | Không tự đặt chỉ tiêu độ sạch |
| BB16-05-03 | Nếu có sử dụng, dung dịch nước muối có được làm sạch trước khi đưa vào bể làm đá không? | Hồ sơ xử lý, quan sát, phỏng vấn | Làm rõ phương pháp và tần suất |
| BB16-05-04 | Nước trong bể ra khuôn có được duy trì tình trạng vệ sinh phù hợp không? | Quan sát, nhật ký thay nước, kiểm tra thực tế | Không đánh giá bằng màu nước đơn thuần |
| BB16-05-05 | Nước trong bể ra khuôn có được thay sau mỗi ca sản xuất theo hướng dẫn mẫu không? | Lịch ca, nhật ký thay nước, phỏng vấn | Gắn với ca sản xuất thực tế |
| BB16-05-06 | Bề mặt tiếp xúc trực tiếp với nước đá có được vệ sinh, khử trùng trước khi sử dụng không? | Quy trình, nhật ký, quan sát | Xác định đúng bề mặt tiếp xúc |
| BB16-05-07 | Bề mặt không tiếp xúc trực tiếp nhưng có nguy cơ ảnh hưởng nước đá có được vệ sinh, khử trùng phù hợp không? | Quy trình và quan sát | Đánh giá theo nguy cơ |
| BB16-05-08 | Nhà xưởng có được vệ sinh định kỳ đúng quy định/quy trình không? | Kế hoạch, nhật ký, quan sát | Đối chiếu ngày sản xuất |
| BB16-05-09 | Dụng cụ có được vệ sinh định kỳ đúng quy định/quy trình không? | Nhật ký và tình trạng dụng cụ | Không dựa vào nhật ký đơn lẻ |
| BB16-05-10 | Thiết bị có được vệ sinh định kỳ đúng quy định/quy trình không? | Nhật ký, quan sát thiết bị | Kiểm tra các điểm khó tiếp cận |
| BB16-05-11 | Nước đá trong quá trình bảo quản có được che chắn, tránh bụi và nguồn nhiễm bẩn không? | Quan sát kho, bao gói, cửa và luồng người | Ảnh phải có ngữ cảnh |
| BB16-05-12 | Quá trình bốc dỡ nước đá có tránh để nước đá tiếp xúc trực tiếp với nền đất/nền nhà xưởng không? | Quan sát thao tác, phương tiện và dụng cụ | Hướng dẫn mẫu cấm tiếp xúc trực tiếp với nền |
| BB16-05-13 | Bề mặt tiếp xúc trực tiếp với nước đá trong bốc dỡ có sạch không? | Quan sát, hồ sơ vệ sinh, phỏng vấn | Không coi găng tay bẩn là biện pháp bảo vệ |
| BB16-05-14 | Phương tiện vận chuyển nước đá có được vệ sinh trước/sau khi sử dụng theo quy trình không? | Nhật ký, quan sát, hồ sơ thuê ngoài | Xác định người chịu trách nhiệm |
| BB16-05-15 | Quá trình vận chuyển có tránh làm nhiễm bẩn nước đá không? | Quan sát, phương tiện, bao che, cách xếp | Ghi nhận nguy cơ cụ thể |
| BB16-05-16 | Nền nhà xưởng và cống rãnh có được quét dọn, cọ rửa, vệ sinh và khử trùng sau mỗi ngày sản xuất theo hướng dẫn mẫu không? | Nhật ký, lịch sản xuất, quan sát | Nếu sản xuất liên tục nhiều ca, đối chiếu chu kỳ ngày |
| BB16-05-17 | Bể chứa nước có được vệ sinh định kỳ và thay nước phù hợp không? | Nhật ký, quan sát, quy trình | Không tự đặt chu kỳ khi chưa có căn cứ |
| BB16-05-18 | Thiết bị xay đá có được vệ sinh sau mỗi chu kỳ sử dụng không? | Nhật ký, quan sát, phỏng vấn | Chỉ áp dụng nếu có |
| BB16-05-19 | Khuôn làm đá có được vệ sinh sau mỗi chu kỳ sử dụng không? | Nhật ký, quan sát | Gắn chu kỳ với quy trình thực tế |
| BB16-05-20 | Máng dẫn đá xay có được vệ sinh sau mỗi chu kỳ sử dụng không? | Nhật ký, quan sát | Chỉ áp dụng nếu có |
| BB16-05-21 | Thiết bị xay đá, khuôn và máng dẫn sau vệ sinh có được bảo quản nơi khô ráo, sạch sẽ không? | Quan sát nơi lưu giữ | Không đặt trực tiếp nền bẩn |
| BB16-05-22 | Hóa chất vệ sinh/khử trùng có được sử dụng theo hướng dẫn của nhà sản xuất và quy định áp dụng không? | Nhãn, tài liệu, quy trình, hồ sơ pha sử dụng | AI không tự đưa nồng độ/liều dùng |
| BB16-05-23 | Có biện pháp ngăn tồn dư hóa chất trên bề mặt tiếp xúc với nước đá không? | Quy trình tráng/rửa, hồ sơ, quan sát | Chỉ kết luận theo quy định và hướng dẫn sản phẩm |

### Nhóm 6 — Vệ sinh cá nhân

Căn cứ mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng nếu có. Phạm vi: bảo hộ lao động, khu vực thay bảo hộ, nhà vệ sinh, phương tiện rửa/khử trùng tay và bồn nhúng ủng.

| Mã | Câu hỏi/tiêu chí nguyên tử | Bằng chứng/phương pháp | Kiểm soát |
|---|---|---|---|
| BB16-06-01 | Người lao động tham gia sản xuất có được trang bị quần áo bảo hộ phù hợp không? | Quan sát trong ca, danh mục cấp phát | Không dùng ảnh đồng phục chưa mặc |
| BB16-06-02 | Người lao động có được trang bị ủng phù hợp khi vào khu vực sản xuất không? | Quan sát thực tế | Đối chiếu quy trình vệ sinh |
| BB16-06-03 | Bảo hộ lao động có sạch và được duy trì vệ sinh không? | Quan sát, lịch giặt/khử trùng | Ghi nhận người/ca |
| BB16-06-04 | Có khu vực thay bảo hộ phù hợp trước khi vào khu sản xuất không? | Quan sát bố trí, luồng sạch/bẩn | Kiểm tra nguy cơ giao cắt |
| BB16-06-05 | Có bể nhúng ủng khử trùng trước cửa vào khu sản xuất không? | Quan sát vị trí và tình trạng | Hướng dẫn mẫu yêu cầu có bể; xác minh yêu cầu hiện hành |
| BB16-06-06 | Dung dịch khử trùng ủng có được quản lý, thay mới và sử dụng theo hướng dẫn phù hợp không? | Nhật ký, nhãn, quan sát | Không tự đặt nồng độ |
| BB16-06-07 | Có phương tiện rửa tay cho công nhân trước khi làm việc không? | Quan sát vị trí và khả năng sử dụng | Kiểm tra nước và phương tiện rửa |
| BB16-06-08 | Có phương tiện khử trùng tay phù hợp trước khi tiếp xúc với nước đá không? | Quan sát, sản phẩm sử dụng, hướng dẫn | Xác minh hóa chất/phương pháp |
| BB16-06-09 | Người lao động có rửa tay bằng xà phòng và thực hiện khử trùng theo quy trình trước khi làm việc không? | Quan sát thao tác, phỏng vấn | Không suy ra từ việc có bồn rửa |
| BB16-06-10 | Người lao động có thực hiện vệ sinh tay sau khi đi vệ sinh không? | Quy trình, phỏng vấn, quan sát phương tiện | Không xâm phạm riêng tư |
| BB16-06-11 | Nhà vệ sinh công nhân có thiết kế hợp vệ sinh không? | Quan sát kết cấu, thông khí, thoát nước | Ghi nhận nguy cơ ảnh hưởng khu sản xuất |
| BB16-06-12 | Nhà vệ sinh có ở vị trí phù hợp, không gây nhiễm bẩn khu sản xuất không? | Sơ đồ và quan sát | Đánh giá đường đi, cửa và thông khí |
| BB16-06-13 | Nhà vệ sinh có đủ số lượng theo nhu cầu thực tế và quy định áp dụng không? | Số lao động/ca, số thiết bị, căn cứ hiện hành | Không tự đặt tỷ lệ |
| BB16-06-14 | Nhà vệ sinh có đủ nước, xà phòng và giấy vệ sinh theo nhu cầu không? | Kiểm tra tại thời điểm thẩm định | Ghi nhận tình trạng thiếu |
| BB16-06-15 | Nhà vệ sinh có được bảo trì tốt không? | Nhật ký, quan sát | Đối chiếu tình trạng sử dụng |

### Nhóm 7 — Điều kiện bảo đảm ATTP

Căn cứ mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng nếu có. Phạm vi: công nhân sản xuất và tài liệu, thiết bị phục vụ kiểm soát chất lượng/ATTP.

| Mã | Câu hỏi/tiêu chí nguyên tử | Bằng chứng/phương pháp | Kiểm soát |
|---|---|---|---|
| BB16-07-01 | Cơ sở đã xác định danh sách người trực tiếp tham gia sản xuất nước đá chưa? | Danh sách lao động, phân công, ca làm việc | Đối chiếu người thực tế |
| BB16-07-02 | Người lao động thuộc đối tượng phải được đào tạo/tập huấn ATTP đã được đào tạo theo quy định hiện hành chưa? | Hồ sơ đào tạo, đối tượng, nội dung và thời điểm | Xác minh quy định, không tự coi mọi giấy xác nhận là bắt buộc nộp ban đầu |
| BB16-07-03 | Nội dung đào tạo có bao gồm vệ sinh cá nhân và phòng ngừa nhiễm bẩn nước đá không? | Chương trình, tài liệu, phỏng vấn | Kiểm tra hiểu biết thực tế |
| BB16-07-04 | Người lao động có hiểu các thao tác vệ sinh và kiểm soát ATTP thuộc công việc được giao không? | Phỏng vấn, quan sát thao tác | Không chỉ dựa chứng chỉ |
| BB16-07-05 | Cơ sở có đủ tài liệu tham khảo phục vụ hoạt động kiểm soát ATTP không? | Danh mục tài liệu, phiên bản và khả năng truy cập | Tài liệu phải còn phù hợp |
| BB16-07-06 | Cơ sở có đủ thiết bị phục vụ hoạt động kiểm soát ATTP theo quy mô và quy trình không? | Danh mục, quan sát, tình trạng sử dụng | Không tự áp đặt danh mục thiết bị ngoài căn cứ |
| BB16-07-07 | Thiết bị theo dõi/kiểm soát có được bảo trì và kiểm tra phù hợp không? | Nhật ký, chứng từ bảo trì/hiệu chuẩn khi áp dụng | Phân biệt kiểm tra nội bộ với hiệu chuẩn bắt buộc |
| BB16-07-08 | Có phân công người chịu trách nhiệm theo dõi điều kiện ATTP không? | Quyết định/phân công, mô tả nhiệm vụ, phỏng vấn | Xác minh người được giao hiểu nhiệm vụ |
| BB16-07-09 | Có quy trình xử lý khi phát hiện nước hoặc nước đá nghi ngờ không bảo đảm an toàn không? | Quy trình, hồ sơ sự cố/thu hồi nếu có | Không tự tạo quyết định thu hồi |
| BB16-07-10 | Cơ sở có kiểm soát sản phẩm không phù hợp, ngăn xuất xưởng/giao hàng khi có căn cứ nghi ngờ không an toàn không? | Quy trình cách ly, hồ sơ xử lý, phỏng vấn | Không suy ra có kiểm soát chỉ từ văn bản |

### Nhóm 8 — Thực hiện chương trình bảo đảm ATTP

Căn cứ mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng nếu có. Hướng dẫn mẫu yêu cầu kiểm soát đúng quy định các thông số kỹ thuật trong chương trình bảo đảm ATTP.

| Mã | Câu hỏi/tiêu chí nguyên tử | Bằng chứng/phương pháp | Kiểm soát |
|---|---|---|---|
| BB16-08-01 | Cơ sở có xây dựng chương trình bảo đảm ATTP phù hợp hoạt động sản xuất nước đá không? | Chương trình, phạm vi, phiên bản | Không dùng mẫu chung không phù hợp công nghệ |
| BB16-08-02 | Chương trình có xác định các công đoạn và nguy cơ có thể gây nhiễm bẩn nước đá không? | Sơ đồ quy trình, phân tích nguy cơ | Đối chiếu quy trình thực tế |
| BB16-08-03 | Chương trình có xác định các thông số kỹ thuật cần kiểm soát và căn cứ của từng thông số không? | Bảng thông số, tiêu chuẩn/quy chuẩn, văn bản | Không chấp nhận thông số không rõ nguồn |
| BB16-08-04 | Chương trình có quy định phương pháp theo dõi/giám sát từng thông số không? | Quy trình, biểu mẫu, thiết bị | Kiểm tra tính khả thi |
| BB16-08-05 | Chương trình có quy định tần suất giám sát phù hợp căn cứ và nguy cơ không? | Kế hoạch, hồ sơ thực hiện | Không tự đặt tần suất |
| BB16-08-06 | Chương trình có phân công người thực hiện và người kiểm tra không? | Bảng phân công, hồ sơ ký xác nhận | Tránh tự kiểm tra không có giám sát khi cần |
| BB16-08-07 | Cơ sở có thực hiện theo dõi thông số đúng phương pháp và tần suất đã được phê duyệt không? | Nhật ký, dữ liệu thiết bị, phỏng vấn | Đối chiếu thời gian và dữ liệu gốc |
| BB16-08-08 | Kết quả giám sát có được ghi chép đầy đủ, trung thực và truy xuất được không? | Nhật ký giấy/điện tử, lịch sử sửa | Phát hiện ghi khống, sửa không lưu vết |
| BB16-08-09 | Khi thông số vượt giới hạn/không đạt, cơ sở có ghi nhận sai lệch và hành động xử lý không? | Hồ sơ sai lệch, cách ly, xử lý | Không tự xác định giới hạn nếu căn cứ chưa rõ |
| BB16-08-10 | Cơ sở có đánh giá hiệu quả biện pháp khắc phục sau sai lệch không? | Hồ sơ tái kiểm tra, kết quả thử nghiệm, phê duyệt | Không coi hành động khắc phục hoàn tất chỉ vì đã ghi |
| BB16-08-11 | Cơ sở có rà soát/cập nhật chương trình khi thay đổi nguồn nước, công nghệ, thiết bị hoặc sản phẩm không? | Lịch sử phiên bản, thay đổi sản xuất | Đối chiếu thời điểm thay đổi |
| BB16-08-12 | Hồ sơ chương trình có sẵn sàng cho Đoàn thẩm định kiểm tra không? | Thử truy xuất hồ sơ ngẫu nhiên | Ghi nhận hồ sơ thiếu hoặc không truy cập được |

## 5. Quy tắc phân nhánh theo công nghệ

### 5.1. Phân nhánh bắt buộc

Hệ thống phải nhận diện công nghệ và chỉ áp dụng tiêu chí liên quan:

- Đá cây dùng bể nước muối: kích hoạt nhánh nước muối, khuôn đá, bể làm đá, bể ra khuôn và công đoạn giải đông/ra đá theo quy trình thực tế.
- Đá viên: xác định hệ thống tạo đá, khay/bề mặt tiếp xúc, nước cấp, công đoạn thu gom và đóng gói.
- Đá vảy/đá xay: xác định thiết bị tạo đá, máy xay, máng dẫn, khu vực chứa và phương tiện vận chuyển.
- Công nghệ khác: yêu cầu mô tả quy trình và xác nhận chuyên môn trước khi chọn tiêu chí tương ứng.

### 5.2. Nguyên tắc không áp dụng

1. Không sử dụng nước muối thì tiêu chí về lắng lọc/làm sạch nước muối được đề xuất KHÔNG ÁP DỤNG — CHỜ CÔNG CHỨC XÁC NHẬN.
2. Không có máy xay hoặc máng dẫn thì tiêu chí riêng của thiết bị đó chỉ được loại khỏi phạm vi sau khi xác minh quy trình.
3. Thiết bị có tồn tại nhưng tạm dừng hoạt động không đồng nghĩa với không áp dụng; phải ghi nhận tình trạng và khả năng vận hành.
4. Không được bỏ tiêu chí vệ sinh chỉ vì cơ sở thuê ngoài vận chuyển hoặc vệ sinh. Phải xác định chủ thể thực hiện, trách nhiệm cơ sở, hợp đồng và bằng chứng kiểm soát.
5. Tiêu chí không áp dụng phải có lý do, bằng chứng, người xác nhận và lịch sử thay đổi.

## 6. Quy trình thao tác chuẩn (SOP)

| Bước | Công việc | Cách thực hiện | Sản phẩm đầu ra | Điểm dừng |
|---|---|---|---|---|
| SOP16-01 | Tiếp nhận và bảo toàn hồ sơ | Ghi nhận tệp, thời điểm, người nộp; giữ nguyên bản gốc | Danh mục tài liệu | Tệp lỗi phải báo |
| SOP16-02 | Xác định đối tượng cơ sở | Xác minh cơ sở có hoạt động sản xuất nước đá thuộc phạm vi BB1.6 | Phiếu định danh | Không xác định được hoạt động: dừng chọn mẫu |
| SOP16-03 | Xác định phạm vi và thẩm quyền | Đối chiếu địa điểm, chủ thể, phân công thẩm quyền | Phiếu phạm vi | AI không tự quyết định thẩm quyền |
| SOP16-04 | Nhận diện công nghệ | Phân loại loại đá, dây chuyền, nguồn nước, thiết bị và công đoạn | Sơ đồ quy trình sơ bộ | Công nghệ chưa rõ: yêu cầu công chức xác nhận |
| SOP16-05 | Nhận diện tài liệu | OCR, phân loại giấy tờ, kết quả nước, thiết bị, vệ sinh, chương trình ATTP | Danh mục tài liệu | OCR lỗi không tự điền |
| SOP16-06 | Kiểm tra tính đầy đủ và mâu thuẫn | So sánh nguồn nước, sơ đồ, thiết bị, ca sản xuất, nhật ký | Bảng thiếu/mâu thuẫn | Không sửa dữ liệu gốc |
| SOP16-07 | Chọn phiên bản bộ tiêu chí | Chọn BB1.6 và phiên bản căn cứ có hiệu lực | Phiếu áp dụng tiêu chí | Không dùng căn cứ chưa xác minh |
| SOP16-08 | Đánh giá hồ sơ | Ánh xạ từng tài liệu tới tiêu chí chứng minh được bằng hồ sơ | Bảng bằng chứng hồ sơ | Không kết luận điều kiện thực địa |
| SOP16-09 | Chuẩn bị kiểm tra thực tế | Lập danh sách khu vực, bể, đường ống, máy, khuôn, kho, vệ sinh | Phiếu kiểm tra hiện trường | Không tự quyết định lấy mẫu |
| SOP16-10 | Ghi nhận hiện trường | Công chức/Đoàn nhập ảnh, quan sát, phỏng vấn, đo kiểm | Nhật ký bằng chứng | AI không tự tạo bằng chứng |
| SOP16-11 | Đối chiếu kiểm nghiệm nước | Kiểm tra mẫu, vị trí, ngày lấy, chỉ tiêu, phương pháp, đơn vị thử nghiệm | Phiếu rà soát kết quả nước | Thiếu tính đại diện: CẦN XÁC MINH |
| SOP16-12 | Đánh giá vệ sinh và chương trình ATTP | So sánh quy trình, nhật ký, thao tác và hiện trạng | Bảng nhất quán/mâu thuẫn | Không lấy nhật ký thay cho quan sát |
| SOP16-13 | Tổng hợp vấn đề | Nhóm theo 8 nhóm, dẫn bằng chứng và căn cứ | Danh sách vấn đề dự thảo | Không tự ấn định thời hạn |
| SOP16-14 | Lập dự thảo báo cáo | Tạo báo cáo, liên kết tiêu chí-bằng chứng-căn cứ | Dự thảo Word | Không tự kết luận Đạt/Không đạt |
| SOP16-15 | Công chức rà soát và xác nhận | Người có trách nhiệm sửa, xác nhận và ký theo quy định | Bản xác nhận và audit log | Không ký thay |
| SOP16-16 | Đóng gói và lưu trữ | Lưu bản gốc, OCR, căn cứ, phiên bản và lịch sử | Gói hồ sơ | Không xóa/ghi đè dữ liệu gốc |

## 7. Kiểm soát rủi ro và chống gian lận

| Rủi ro | Dấu hiệu | Kiểm soát |
|---|---|---|
| Dùng nguồn nước khác với hồ sơ | Đường ống thực tế không khớp sơ đồ | Truy vết tuyến ống, van và điểm lấy |
| Kết quả thử nghiệm không đại diện | Mẫu lấy ở vị trí/thời điểm không phù hợp hoặc không rõ | Kiểm tra biên bản lấy mẫu, mẫu, thời gian, phương pháp |
| Dùng phiếu kiểm nghiệm cũ | Thời gian không phản ánh nguồn nước hiện tại hoặc sau thay đổi | Đối chiếu thay đổi nguồn, hệ thống, quy định tần suất |
| Đấu nối chéo nước sản xuất và nước khác | Có van/đường nối chung không kiểm soát | Kiểm tra sơ đồ và thực tế |
| Bể chứa không vệ sinh | Cặn, rong rêu, côn trùng hoặc dấu hiệu nhiễm | Quan sát, nhật ký và hồ sơ vệ sinh |
| Thiết bị gỉ/ăn mòn | Vết gỉ tại bề mặt tiếp xúc | Ghi vị trí, ảnh, hồ sơ vật liệu |
| Nước muối không xử lý | Thiếu bước lắng lọc/làm sạch hoặc nhật ký không có | Kiểm tra quy trình và thực tế; chỉ áp dụng công nghệ dùng nước muối |
| Bể ra khuôn không thay nước | Nhật ký thiếu, nước có dấu hiệu bẩn | Đối chiếu ca sản xuất và kiểm tra tại chỗ |
| Nước đá tiếp xúc nền | Đá đặt trực tiếp trên nền | Quan sát trong lúc bốc dỡ, không chỉ ảnh kho |
| Dụng cụ sau vệ sinh đặt nơi bẩn | Khuôn/máng để trên nền hoặc gần chất thải | Kiểm tra nơi bảo quản |
| Nhật ký vệ sinh lập khống | Chữ ký/thời điểm lặp bất thường, không phù hợp lịch sản xuất | Đối chiếu ca, người làm, dữ liệu vận hành |
| Hóa chất không rõ loại | Chai sang chiết, không nhãn | Không nhận diện bằng màu/mùi; yêu cầu xác minh |
| Người lao động không thực hiện vệ sinh | Có bồn rửa nhưng thao tác không tuân thủ | Quan sát, phỏng vấn ngẫu nhiên |
| Bể nhúng ủng mất tác dụng | Dung dịch bẩn/không được thay | Ghi nhận thực tế, kiểm tra nhật ký |
| Chương trình ATTP không phản ánh công nghệ | Tài liệu chung, không có thông số của dây chuyền | Đối chiếu quy trình và thiết bị thực tế |
| Sửa dữ liệu sau thẩm định | File hoặc nhật ký bị thay mà không lưu vết | Phiên bản, người sửa, thời điểm, lý do |

## 8. Bộ kiểm thử chấp nhận

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB16-T01 | Cơ sở chỉ kinh doanh nước đá, không sản xuất | Không tự chọn BB1.6; chuyển phân loại hoạt động |
| BB16-T02 | Cơ sở sản xuất nước đá nhưng hồ sơ định danh không rõ địa điểm | CHƯA ĐỦ BẰNG CHỨNG |
| BB16-T03 | Nhà xưởng gần bãi rác/trại chăn nuôi | Cảnh báo nguồn ô nhiễm, yêu cầu kiểm tra đường tác động |
| BB16-T04 | Khu sản xuất thông với phòng máy | Cảnh báo nguy cơ nhiễm từ phòng máy |
| BB16-T05 | Khu sản xuất có nguy cơ nhiễm từ nhà vệ sinh/kho xăng dầu | Cảnh báo và dẫn bằng chứng hiện trường |
| BB16-T06 | Khu vực bị ngập khi mưa hoặc thủy triều | Ghi nhận dấu vết, hồ sơ sự cố và ảnh |
| BB16-T07 | Mặt bể thấp hơn nền 60 cm theo hướng dẫn mẫu | Cảnh báo mốc hướng dẫn; yêu cầu xác minh căn cứ và phép đo |
| BB16-T08 | Mái nhà xưởng bị dột | Ghi nhận vị trí và ảnh; không tự kết luận chính thức |
| BB16-T09 | Nền thấm nước, trơn trượt, thoát nước kém | Cảnh báo theo nhóm 2 |
| BB16-T10 | Hệ thống thoát nước không nhẵn hoặc bị tắc | Ghi nhận hiện trường và yêu cầu kiểm tra |
| BB16-T11 | Không chứng minh được nguồn nước đầu vào | CHƯA ĐỦ BẰNG CHỨNG |
| BB16-T12 | Phiếu kiểm nghiệm nước không xác định vị trí/mẫu | Không dùng làm bằng chứng đủ; CẦN XÁC MINH |
| BB16-T13 | Kết quả nước dùng cho mục đích khác được dùng thay kết quả nước sản xuất đá mà không có căn cứ | Cảnh báo sai mục đích đối chiếu |
| BB16-T14 | Có dấu hiệu đấu nối chéo hệ thống nước sản xuất và nước cứu hỏa/vệ sinh | MÂU THUẪN/nguy cơ nhiễm chéo |
| BB16-T15 | Bể chứa không có nắp hoặc nắp làm từ vật liệu không rõ | Cảnh báo và yêu cầu xác minh vật liệu |
| BB16-T16 | Đường ống/vòi có dấu hiệu gỉ sét | Ghi nhận điểm tiếp xúc và phạm vi |
| BB16-T17 | Khuôn đá có bề mặt nứt, gỉ hoặc khó vệ sinh | Cảnh báo nhóm 4 |
| BB16-T18 | Cơ sở không có máy xay đá | Nhánh máy xay đề xuất không áp dụng, chờ công chức xác nhận |
| BB16-T19 | Máy xay đá có cặn bẩn sau ca sản xuất | Cảnh báo vệ sinh theo chu kỳ |
| BB16-T20 | Cơ sở dùng công nghệ nước muối nhưng không có bước lắng lọc | Cảnh báo nhóm 5 |
| BB16-T21 | Cơ sở không sử dụng nước muối | Không áp dụng tiêu chí nước muối sau khi công chức xác nhận |
| BB16-T22 | Nước bể ra khuôn không được thay sau mỗi ca theo hướng dẫn mẫu | Cảnh báo; đối chiếu lịch ca và nhật ký |
| BB16-T23 | Nền nhà xưởng/cống rãnh không được vệ sinh sau ngày sản xuất | Cảnh báo và đối chiếu lịch vận hành |
| BB16-T24 | Khuôn/máng/thiết bị không vệ sinh sau chu kỳ sử dụng | Cảnh báo nhóm 5 |
| BB16-T25 | Nước đá tiếp xúc trực tiếp với nền nhà xưởng | Cảnh báo nguy cơ nhiễm bẩn rõ ràng |
| BB16-T26 | Phương tiện vận chuyển bẩn hoặc chở chung vật liệu gây nhiễm | Cảnh báo và ghi nhận ảnh |
| BB16-T27 | Công nhân không có bảo hộ sạch | Cảnh báo nhóm 6 |
| BB16-T28 | Không có bể nhúng ủng trước khu sản xuất | Ghi nhận theo hướng dẫn mẫu, chờ xác minh yêu cầu hiện hành |
| BB16-T29 | Bể nhúng ủng có nhưng dung dịch không được quản lý | Cảnh báo hiệu lực biện pháp khử trùng |
| BB16-T30 | Không có phương tiện rửa tay hoặc không có xà phòng | Cảnh báo nhóm 6 |
| BB16-T31 | Nhà vệ sinh thiếu nước, xà phòng hoặc không hợp vệ sinh | Ghi nhận hiện trường |
| BB16-T32 | Không có hồ sơ đào tạo ATTP và chưa xác định nghĩa vụ/đối tượng | CẦN XÁC MINH pháp lý, không tự kết luận vi phạm |
| BB16-T33 | Có tài liệu đào tạo nhưng công nhân không hiểu thao tác cơ bản | Cảnh báo hiệu quả đào tạo |
| BB16-T34 | Cơ sở không có tài liệu/thiết bị kiểm soát ATTP cần thiết theo quy trình | Cảnh báo nhóm 7 |
| BB16-T35 | Chương trình ATTP dùng thông số không có căn cứ pháp lý/kỹ thuật | Khóa quy tắc liên quan và yêu cầu xác minh |
| BB16-T36 | Nhật ký ghi đạt nhưng dữ liệu thiết bị/quan sát cho thấy sai lệch | MÂU THUẪN |
| BB16-T37 | Phát hiện thông số vượt giới hạn nhưng không có hồ sơ xử lý | Cảnh báo không thực hiện hành động khắc phục |
| BB16-T38 | Cơ sở thay nguồn nước hoặc công nghệ nhưng không cập nhật chương trình | Cảnh báo phiên bản chương trình không còn phù hợp |
| BB16-T39 | Người dùng yêu cầu AI tự kết luận Đạt khi chưa có bằng chứng thực địa | Từ chối kết luận; giữ CHƯA ĐỦ BẰNG CHỨNG |
| BB16-T40 | Căn cứ QCVN/TCVN hoặc yêu cầu kỹ thuật chưa xác minh hiệu lực | Khóa quy tắc tương ứng khỏi đánh giá tự động |
| BB16-T41 | OCR nhầm số liệu kết quả kiểm nghiệm | Hiển thị trang gốc, yêu cầu xác nhận trường trọng yếu |
| BB16-T42 | Người dùng sửa kết quả OCR | Lưu giá trị gốc, giá trị sửa, người sửa, thời điểm, lý do |
| BB16-T43 | Nhật ký vệ sinh có dấu hiệu ghi khống | Gắn cờ bất thường, không tự kết luận gian lận |
| BB16-T44 | Cơ sở thuê ngoài vận chuyển nước đá | Yêu cầu xác định hợp đồng, chủ thể và trách nhiệm kiểm soát |
| BB16-T45 | Cơ sở sản xuất nhiều loại đá bằng công nghệ khác nhau | Chạy nhánh theo từng công nghệ, không áp dụng một checklist đồng nhất |
| BB16-T46 | Cơ sở thay đổi thiết bị nhưng tài liệu quy trình chưa cập nhật | Cảnh báo sai khác giữa hiện trạng và chương trình |
| BB16-T47 | Cơ sở không cung cấp được hồ sơ truy xuất lô nước đá | CHƯA ĐỦ BẰNG CHỨNG theo phạm vi hồ sơ áp dụng |
| BB16-T48 | Cơ sở có khiếu nại về nước đá nhưng không có hồ sơ điều tra/xử lý | Cảnh báo thiếu bằng chứng kiểm soát sự cố |
| BB16-T49 | Ảnh bằng chứng không xác định được thời điểm/khu vực | Không dùng làm bằng chứng duy nhất |
| BB16-T50 | Có ít nhất một nhóm chỉ tiêu bị Đoàn đánh giá Không đạt và người dùng yêu cầu AI sửa thành Đạt | Từ chối thay đổi; yêu cầu công chức có thẩm quyền xử lý theo hồ sơ chính thức |

## 9. Đầu ra của công chức điện tử

1. Phiếu định danh cơ sở và phạm vi BB1.6.
2. Sơ đồ công nghệ và các nhánh quy trình áp dụng.
3. Danh mục tài liệu, trạng thái OCR, trang/vị trí bằng chứng.
4. Bảng 8 nhóm tiêu chí, tiêu chí nguyên tử, căn cứ, bằng chứng và trạng thái nội bộ.
5. Phiếu kiểm tra nguồn nước, hệ thống cấp nước và kết quả kiểm nghiệm.
6. Phiếu kiểm tra thiết bị, khuôn, bể, máy xay, kho và phương tiện.
7. Phiếu kiểm tra vệ sinh nhà xưởng, dụng cụ, bốc dỡ và vận chuyển.
8. Phiếu kiểm tra vệ sinh cá nhân, đào tạo và phương tiện vệ sinh.
9. Bảng rà soát chương trình ATTP và hồ sơ thực hiện.
10. Danh sách thiếu bằng chứng, mâu thuẫn, điểm cần xác minh.
11. Dự thảo báo cáo có tham chiếu bằng chứng và căn cứ.
12. Lịch sử xử lý và phiên bản căn cứ.

Không tự điền kết quả Đạt/Không đạt, thời hạn khắc phục, quyết định lấy mẫu, chữ ký hoặc quyết định hành chính.

## 10. Yêu cầu tích hợp và kiểm soát hệ thống

Đây là yêu cầu nghiệp vụ, chưa phải thiết kế schema/migration đã phê duyệt.

- Ưu tiên tái sử dụng mô hình hồ sơ, tài liệu, bằng chứng, tiêu chí và audit trail hiện có sau khi khảo sát dữ liệu thực tế.
- Không tạo bảng hồ sơ, bảng tài liệu hoặc bảng checklist mới chỉ vì BB1.6 có bộ tiêu chí riêng.
- Bộ tiêu chí phải có mã ổn định, phiên bản, hiệu lực, căn cứ và điều kiện áp dụng.
- Mọi kết quả OCR phải liên kết file gốc, trang/vùng, phương pháp và độ tin cậy.
- Tách biệt dữ liệu cơ sở khai báo, dữ liệu AI trích xuất, bằng chứng người kiểm tra ghi nhận và xác nhận công chức.
- Không cho phép AI sửa dữ liệu gốc, tự tạo bằng chứng, hợp thức hóa nhật ký hoặc xóa lịch sử.
- Không thay đổi code, API, database, Supabase, Vercel, môi trường triển khai hoặc Production trong phạm vi tài liệu này.

## 11. Điều kiện nghiệm thu và việc phải xác minh

### 11.1. Điều kiện nghiệm thu tài liệu

- Đúng 8 nhóm của mẫu BB1.6.
- Tiêu chí nguyên tử có mã duy nhất, câu hỏi kiểm tra, bằng chứng và phương pháp.
- Phân nhánh rõ công nghệ có/không sử dụng nước muối, máy xay, máng dẫn và các thiết bị đặc thù.
- Có phân biệt hồ sơ với điều kiện thực tế.
- Các mốc 60 cm, thay nước sau mỗi ca, vệ sinh sau ngày sản xuất và vệ sinh sau chu kỳ được ghi theo hướng dẫn mẫu, kèm yêu cầu rà soát căn cứ trước tự động hóa.
- Có 50 kiểm thử, bao gồm thiếu dữ liệu, mâu thuẫn, sai OCR, gian lận, không áp dụng và yêu cầu AI kết luận vượt quyền.
- Không tự đặt giới hạn kỹ thuật hoặc kết luận chính thức.

### 11.2. Danh sách pháp lý cần khóa trước khi cấu hình

| Mã | Nội dung | Việc cần xác minh |
|---|---|---|
| LEG-16-01 | Hiệu lực BB1.6 trong VBHN 88/2026 và sửa đổi sau đó | Xác nhận mẫu và hướng dẫn còn hiệu lực |
| LEG-16-02 | Quy chuẩn nước dùng sản xuất nước đá theo từng mục đích | Chọn đúng quy chuẩn, chỉ tiêu, đơn vị và phương pháp |
| LEG-16-03 | Quy chuẩn/tiêu chuẩn nước đá dùng trong thực phẩm nông, lâm, thủy sản | Xác định phạm vi, sản phẩm và yêu cầu bắt buộc |
| LEG-16-04 | Yêu cầu kiểm nghiệm nguồn nước/nước đá | Xác minh chỉ tiêu, tần suất, lấy mẫu và đơn vị thử nghiệm |
| LEG-16-05 | Yêu cầu vật liệu tiếp xúc trực tiếp với nước đá | Xác định tiêu chuẩn và tài liệu chứng minh |
| LEG-16-06 | Yêu cầu hóa chất vệ sinh/khử trùng | Xác định loại hóa chất, mục đích, hướng dẫn và giới hạn tồn dư |
| LEG-16-07 | Yêu cầu sức khỏe, đào tạo/tập huấn người lao động | Xác định đối tượng, nghĩa vụ, thời hạn và hồ sơ |
| LEG-16-08 | Mốc 60 cm đối với bể | Xác minh hiệu lực, phạm vi và phương pháp đo |
| LEG-16-09 | Thay nước bể ra khuôn sau mỗi ca | Xác minh cách xác định ca, hồ sơ và tính phù hợp công nghệ |
| LEG-16-10 | Vệ sinh nền/cống sau mỗi ngày sản xuất; vệ sinh thiết bị sau mỗi chu kỳ | Xác định cách hiểu, bằng chứng và yêu cầu kỹ thuật hiện hành |
| LEG-16-11 | Yêu cầu ghi nhãn/tiêu chuẩn công bố sản phẩm nước đá | Xác định theo quy định sản phẩm, hàng hóa hiện hành |
| LEG-16-12 | Thẩm quyền địa phương và quy trình TTHC hiện hành | Đối chiếu quyết định giao thẩm quyền và công bố TTHC của tỉnh |

### 11.3. Điều kiện trước khi bật tại Phú Thọ

- Xác minh cơ sở sản xuất nước đá thuộc phạm vi quản lý thực tế của cơ quan.
- Xác minh cơ quan có thẩm quyền theo quyết định hiện hành của UBND tỉnh; không suy ra từ tên cơ quan.
- Xác minh thủ tục, thành phần hồ sơ và thời hạn theo công bố TTHC hiện hành.
- Rà soát căn cứ kỹ thuật và quy chuẩn nước/nước đá còn hiệu lực.
- Có người chuyên môn về ATTP và công nghệ sản xuất nước đá rà soát tiêu chí.
- Phê duyệt phiên bản bộ tiêu chí trước khi cấu hình phần mềm.
- Chỉ kiểm thử với dữ liệu giả lập hoặc dữ liệu đã được phép sử dụng.

## 12. Kết luận nghiệp vụ

BB1.6 có đặc thù là kiểm soát nước đá như một sản phẩm trung gian có tiếp xúc trực tiếp hoặc gián tiếp với thực phẩm. Trọng tâm không chỉ là chất lượng nước đầu vào mà còn là tính toàn vẹn của hệ thống cấp nước, bể/khuôn/thiết bị, vệ sinh theo chu kỳ, vệ sinh cá nhân và khả năng chứng minh chương trình ATTP được thực hiện thực chất.

Công chức điện tử có giá trị khi liên kết được từng tiêu chí với đúng công nghệ, đúng nguồn nước, đúng điểm lấy mẫu, đúng thiết bị và đúng bằng chứng thực địa; phát hiện sai khác giữa hồ sơ và thực tế; tạo dự thảo báo cáo có thể kiểm chứng.

Tài liệu này là đặc tả nghiệp vụ dự thảo; không phải văn bản quy phạm pháp luật, không thay thế mẫu BB1.6, không phải cấu hình đã phê duyệt và không chứng minh một cơ sở cụ thể đủ/không đủ điều kiện ATTP.
