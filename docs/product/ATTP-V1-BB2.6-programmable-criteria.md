# ĐẶC TẢ TIÊU CHÍ THẨM ĐỊNH CÓ THỂ LẬP TRÌNH — BB2.6
## Cơ sở sản xuất chế biến muối

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày lập: 30/11/2026
- Phiên bản: 1.0-draft
- Trạng thái: Đặc tả nghiệp vụ dự thảo; chưa được phê duyệt làm cấu hình chạy thật.

## 1. Mục tiêu và ranh giới phân loại

BB2.6 là mẫu thẩm định điều kiện bảo đảm ATTP đối với **cơ sở sản xuất chế biến muối**. Theo danh mục mẫu tại Phụ lục II Thông tư 17/2024/TT-BNNPTNT, cần phân biệt:
- **BB2.6:** Cơ sở sản xuất chế biến muối.
- **BB2.7:** Cơ sở kinh doanh muối.
- **BB2.8:** Cơ sở sản xuất muối.

Không định tuyến chỉ dựa vào tên đăng ký, tên thương mại hoặc việc cơ sở có chữ “muối”. Phải nhận diện công đoạn thực tế: sản xuất muối ban đầu; tiếp nhận muối nguyên liệu; làm sạch/sấy/nghiền/sàng/phối trộn/bổ sung i-ốt hoặc phụ gia; đóng gói; bảo quản; phân phối. Hoạt động phối trộn hoặc chế biến sản phẩm muối có thể làm thay đổi phạm vi và căn cứ cần áp dụng; công chức phải xác nhận mẫu khi có hoạt động hỗn hợp.

Không coi mọi hoạt động sản xuất muối ban đầu là BB2.6. Không coi cơ sở chỉ mua đi bán lại là cơ sở chế biến. Nếu cơ sở vừa sản xuất muối ban đầu vừa chế biến, tách công đoạn, địa điểm, chủ thể và trách nhiệm trước khi định tuyến.

### 1.1. Phạm vi chức năng AI

AI được:
- Nhận diện loại hình cơ sở, sản phẩm, công đoạn và tài liệu;
- Trích xuất dữ kiện từ hồ sơ, nhãn, chứng từ, kết quả kiểm nghiệm;
- Đối chiếu dữ kiện với tiêu chí và căn cứ pháp lý đã được xác minh;
- Phát hiện thiếu tài liệu, mâu thuẫn, bất thường và khoảng trống bằng chứng;
- Tạo dự thảo phiếu kiểm tra, bảng phát hiện và báo cáo để công chức/Đoàn xác nhận.

AI không được:
- Tự kết luận chính thức Đạt/Không đạt;
- Tự quyết định cơ sở thuộc diện phải/không phải cấp giấy khi dữ kiện pháp lý chưa đủ;
- Tự lấy mẫu, chọn mẫu, chỉ định chỉ tiêu phân tích hoặc kết luận kết quả kiểm nghiệm;
- Tự đặt ngưỡng kim loại nặng, chỉ tiêu nước, phụ gia, độ ẩm, hàm lượng i-ốt hoặc thời hạn sử dụng;
- Tự đặt thời hạn khắc phục, ký biên bản, phát hành thông báo hoặc cấp giấy chứng nhận.

## 2. Căn cứ và nguyên tắc quản lý phiên bản

1. Luật An toàn thực phẩm số 55/2010/QH12 và văn bản sửa đổi, bổ sung còn hiệu lực.
2. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.6 và hướng dẫn thẩm định cơ sở sản xuất chế biến muối. Nguồn Công báo Chính phủ: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52998?format=pdf
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026: https://vanban.chinhphu.vn/?docid=219564&pageid=27160
4. Các quy chuẩn kỹ thuật quốc gia, tiêu chuẩn công bố áp dụng và quy định chuyên ngành tương ứng với đúng sản phẩm muối, mục đích sử dụng, nguyên liệu, nước, phụ gia, bao bì và thị trường tiêu thụ.
5. Văn bản công bố TTHC, quyết định phân cấp/giao thẩm quyền và quy trình nội bộ đang có hiệu lực tại địa phương.

### 2.1. Cảnh báo về mẫu BB2.6 năm 2024

Mẫu BB2.6 có phần hành chính/pháp lý đề cập đăng ký doanh nghiệp, tập huấn kiến thức ATTP và xác nhận sức khỏe. Đây là nội dung biểu mẫu thẩm định năm 2024; không tự động biến cả ba giấy tờ thành thành phần hồ sơ nộp ban đầu của TTHC hiện hành. Phải đối chiếu quy định TTHC có hiệu lực tại ngày tiếp nhận, tài liệu cơ sở phải lưu và bằng chứng Đoàn kiểm tra tại cơ sở.

### 2.2. Không đặt ngưỡng kỹ thuật chung

Không dùng một ngưỡng chung cho mọi loại muối. Trước khi tạo quy tắc tự động, phải xác định:
- Sản phẩm là muối thực phẩm, muối i-ốt, muối công nghiệp hay sản phẩm muối khác;
- Mục đích sử dụng và nhóm người tiêu dùng;
- Sản phẩm đơn thành phần hay phối trộn;
- Quy chuẩn bắt buộc, tiêu chuẩn công bố và phiên bản có hiệu lực;
- Chỉ tiêu kiểm nghiệm, phương pháp thử, đơn vị, giới hạn và phạm vi áp dụng;
- Quy định chuyển tiếp và ngày sản xuất/lấy mẫu.

Đối với kim loại nặng, i-ốt, độ ẩm, tạp chất, chất chống đông vón, phụ gia và chất lượng nước: chỉ so sánh với giới hạn được xác định từ văn bản/quy chuẩn đúng sản phẩm, không suy đoán hoặc lấy giới hạn của loại muối khác.

## 3. Cấu trúc chính thức của BB2.6

Mẫu gốc có **6 nhóm chỉ tiêu**, giữ đúng tên và thứ tự:

1. Địa điểm, kết cấu nhà xưởng, bố trí dây chuyền chế biến.
2. Trang thiết bị chế biến.
3. Người trực tiếp chế biến, điều kiện vệ sinh.
4. Nguyên liệu và các yếu tố đầu vào trong quá trình chế biến muối, muối i-ốt (muối thực phẩm) và các sản phẩm muối.
5. Bao gói, ghi nhãn, bảo quản, vận chuyển.
6. Ghi chép và truy xuất nguồn gốc.

Đặc tả dưới đây phân rã 6 nhóm thành **89 tiêu chí nguyên tử**. Các mã BB26 là mã nghiệp vụ nội bộ, không thay thế số thứ tự nhóm trong mẫu BB2.6.

## 4. Dữ liệu đầu vào bắt buộc

| Trường | Nội dung cần thu thập | Nguồn bằng chứng |
|---|---|---|
| facility_name | Tên cơ sở | Hồ sơ, biển hiệu |
| legal_entity | Tổ chức/cá nhân chịu trách nhiệm | Hồ sơ pháp lý |
| representative | Người đại diện/người phụ trách | Hồ sơ, ủy quyền |
| facility_address | Địa chỉ và vị trí cơ sở | Hồ sơ, kiểm tra thực tế |
| facility_scope | Ranh giới khu vực được thẩm định | Sơ đồ, hồ sơ, hiện trạng |
| activity_steps | Các công đoạn thực tế | Sơ đồ công nghệ, quan sát |
| salt_product_type | Loại muối/sản phẩm muối | Nhãn, công bố, hồ sơ |
| intended_use | Mục đích sử dụng | Nhãn, hồ sơ sản phẩm |
| raw_materials | Nguyên liệu đầu vào | Phiếu nhập, hợp đồng |
| water_source | Nguồn nước và mục đích sử dụng | Hồ sơ, kiểm tra |
| additives | Phụ gia/hóa chất sử dụng nếu có | Nhãn, hồ sơ, kho |
| packaging | Bao bì, vật liệu tiếp xúc | Hồ sơ nhà cung cấp, nhãn |
| product_lots | Mã lô, ngày sản xuất, khối lượng | Nhật ký sản xuất |
| quality_spec | Quy chuẩn/tiêu chuẩn/công bố áp dụng | Hồ sơ pháp lý sản phẩm |
| lab_results | Kết quả kiểm nghiệm | Phiếu thử nghiệm gốc |
| storage_transport | Kho, phương tiện, điều kiện bảo quản | Quan sát, nhật ký |
| suppliers_customers | Nhà cung cấp và người mua | Chứng từ giao dịch |
| staff | Người trực tiếp chế biến | Danh sách, phỏng vấn |
| legal_version | Phiên bản căn cứ theo ngày thẩm định | Danh mục pháp lý |

Mọi dữ liệu trích xuất phải giữ liên kết tới tệp gốc, trang, vùng ảnh hoặc vị trí dữ liệu. Nếu OCR không chắc chắn, đánh dấu cần xác nhận; không tự sửa số lô, khối lượng, ngày tháng hoặc kết quả kiểm nghiệm.

## 5. Bộ tiêu chí nguyên tử


### Nhóm 1 — Địa điểm, kết cấu nhà xưởng, bố trí dây chuyền chế biến

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp gợi ý |
|---|---|---|
| BB26-01-01 | Địa điểm có phù hợp quy mô và loại hình chế biến muối không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-02 | Diện tích khu chế biến có phù hợp công suất và công năng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-03 | Có khoảng cách thích hợp với nguồn gây độc hại, ô nhiễm và yếu tố gây hại không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-04 | Cơ sở có bị ngập nước hoặc đọng nước ảnh hưởng hoạt động không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-05 | Kết cấu nhà xưởng có vững chắc, phù hợp quy mô không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-06 | Nền có phẳng, nhẵn, cứng, chịu tải và dễ vệ sinh không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-07 | Nền có thoát nước, không đọng nước và hạn chế trơn trượt không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-08 | Tường có vật liệu phù hợp, dễ vệ sinh và được bảo trì không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-09 | Trần/mái có bền chắc, không dột, thấm, rạn nứt hoặc mốc không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-10 | Trần/mái có ngăn bụi bẩn, nước mưa rơi vào sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-11 | Cửa ra vào/cửa sổ có bề mặt dễ vệ sinh không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-12 | Lưới bảo vệ có được lắp tại vị trí cần thiết để ngăn côn trùng, động vật gây hại không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-13 | Nguồn sáng và cường độ chiếu sáng có đáp ứng yêu cầu áp dụng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-14 | Bóng đèn tại khu vực sản phẩm có được che chắn an toàn không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-15 | Thông gió có phù hợp yêu cầu bảo quản nguyên liệu và sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-16 | Khu vực chế biến có bố trí theo quy trình công nghệ, hạn chế nhiễm chéo không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-17 | Khu vực phụ trợ có được bố trí không gây ảnh hưởng đến khu chế biến không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-01-18 | Nguồn nước sạch dùng trong chế biến có được bố trí, cấp đến nơi sử dụng phù hợp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |

### Nhóm 2 — Trang thiết bị chế biến

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp gợi ý |
|---|---|---|
| BB26-02-01 | Thiết bị có đủ cho công đoạn sơ chế, chế biến, đóng gói, bảo quản và vận chuyển thuộc phạm vi cơ sở không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-02 | Thiết bị có thiết kế, chế tạo phù hợp mục đích sử dụng và điều kiện ATTP không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-03 | Bề mặt tiếp xúc trực tiếp với muối/sản phẩm có làm từ vật liệu phù hợp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-04 | Vật liệu tiếp xúc có bền, dễ vệ sinh và không ảnh hưởng chất lượng sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-05 | Thiết bị, dụng cụ có được duy trì tình trạng vệ sinh không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-06 | Thiết bị có được bảo trì, sửa chữa phù hợp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-07 | Có đủ dụng cụ, phương tiện rửa và khử trùng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-08 | Có phương tiện/hóa chất sát trùng được định danh và sử dụng đúng hướng dẫn không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-09 | Có thiết bị phòng, chống côn trùng và động vật gây hại phù hợp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-10 | Có hệ thống thu gom, xử lý chất thải phù hợp hoạt động không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-11 | Dụng cụ có dấu hiệu nhận diện để phân biệt mục đích sử dụng khi cần không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-12 | Thiết bị, dụng cụ có đủ số lượng và được sắp xếp đúng nơi quy định không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-02-13 | Có hồ sơ vệ sinh, bảo trì, sửa chữa thiết bị khi cơ sở có thực hiện không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |

### Nhóm 3 — Người trực tiếp chế biến, điều kiện vệ sinh

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp gợi ý |
|---|---|---|
| BB26-03-01 | Đã xác định được người trực tiếp sơ chế, chế biến muối và người phụ trách không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-02 | Người trực tiếp chế biến có kiến thức ATTP theo yêu cầu pháp luật hiện hành không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-03 | Nghĩa vụ khám sức khỏe của người trực tiếp chế biến đã được thực hiện theo quy định hiện hành chưa? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-04 | Có bảo hộ lao động phù hợp công việc không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-05 | Có nơi thay bảo hộ lao động phù hợp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-06 | Có vòi nước rửa tay tại khu vực sản xuất không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-07 | Có xà phòng và phương tiện vệ sinh tay phù hợp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-08 | Có phương tiện khử trùng tay khi cần theo quy trình không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-09 | Nhà vệ sinh có đủ nước và được duy trì vệ sinh không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-10 | Nhà vệ sinh có thùng rác và giấy chuyên dụng/phương tiện cần thiết không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-11 | Có quy định vệ sinh cá nhân và vệ sinh khu vực làm việc không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-12 | Người lao động có thực hiện đúng quy định vệ sinh trong thao tác không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-03-13 | Các điều kiện vệ sinh có được bảo trì, khắc phục khi hư hỏng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |

### Nhóm 4 — Nguyên liệu và các yếu tố đầu vào trong quá trình chế biến muối, muối i-ốt (muối thực phẩm) và các sản phẩm muối

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp gợi ý |
|---|---|---|
| BB26-04-01 | Nguyên liệu muối đầu vào có nguồn gốc, xuất xứ xác định được không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-02 | Thông tin nhà cung cấp nguyên liệu có được ghi nhận không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-03 | Nguyên liệu đầu vào có phù hợp mục đích chế biến loại sản phẩm đã công bố không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-04 | Tình trạng nguyên liệu khi tiếp nhận có được kiểm tra và ghi nhận không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-05 | Có tiêu chí tiếp nhận/từ chối nguyên liệu không phù hợp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-06 | Có đủ nước phục vụ chế biến theo quy mô hoạt động không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-07 | Chất lượng nước có đáp ứng quy chuẩn kỹ thuật áp dụng theo mục đích sử dụng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-08 | Nguồn nước và dụng cụ chứa nước có được bảo vệ tránh nhiễm bẩn không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-09 | Kết quả phân tích nước (nếu có hoặc khi được yêu cầu) có xác định được nguồn, thời điểm và chỉ tiêu không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-10 | Phụ gia thực phẩm (nếu sử dụng) có được định danh rõ không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-11 | Phụ gia có thuộc danh mục được phép sử dụng cho đúng nhóm thực phẩm và mục đích không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-12 | Việc sử dụng phụ gia có tuân thủ điều kiện, mức sử dụng và hướng dẫn pháp luật hiện hành không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-13 | Hóa chất, phụ gia có được bảo quản riêng, có nhãn và tránh lẫn vào sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-14 | Có kiểm soát nguy cơ kim loại nặng theo quy chuẩn/tiêu chuẩn áp dụng cho đúng sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-15 | Kết quả kiểm nghiệm kim loại nặng (nếu có/yêu cầu) có truy nguyên được mẫu, lô và phương pháp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-16 | Sản phẩm có đáp ứng chỉ tiêu chất lượng theo tiêu chuẩn/quy chuẩn hoặc công bố hợp lệ áp dụng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-04-17 | Có quy trình xử lý nguyên liệu, nước hoặc phụ gia không phù hợp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |

### Nhóm 5 — Bao gói, ghi nhãn, bảo quản, vận chuyển

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp gợi ý |
|---|---|---|
| BB26-05-01 | Vật liệu bao gói có nguồn gốc và định danh được không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-02 | Vật liệu bao gói có an toàn, phù hợp tiếp xúc với muối/sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-03 | Bao gói có đủ bền, chắc để bảo vệ sản phẩm khỏi nhiễm bẩn không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-04 | Bao gói có nguy cơ thôi nhiễm chất độc hại, mùi hoặc vị lạ vào sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-05 | Kho bao bì (nếu có) có sạch, khô và phù hợp bảo quản không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-06 | Bao bì và vật liệu chứa đựng có được bảo quản tránh bụi bẩn, hóa chất và côn trùng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-07 | Nhãn hàng hóa bao gói sẵn có đầy đủ nội dung theo quy định hiện hành không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-08 | Nội dung nhãn có thống nhất với tên, loại, thành phần, chất lượng và hồ sơ sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-09 | Điều kiện bảo quản có phù hợp từng loại muối/sản phẩm muối không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-10 | Kho/khu bảo quản có sạch, khô, thông thoáng và được sắp xếp hợp lý không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-11 | Sản phẩm có được kê xếp, phân khu để tránh ẩm, nhiễm bẩn hoặc hư hỏng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-12 | Phương tiện vận chuyển có phù hợp với loại sản phẩm và bao gói không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-13 | Phương tiện vận chuyển có sạch, không có nguồn gây nhiễm bẩn không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-14 | Việc bốc xếp, giao nhận có bảo vệ sản phẩm và bao bì khỏi hư hỏng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-05-15 | Có hồ sơ theo dõi vệ sinh, bảo quản và vận chuyển khi cần không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |

### Nhóm 6 — Ghi chép và truy xuất nguồn gốc

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp gợi ý |
|---|---|---|
| BB26-06-01 | Có người được phân công quản lý hồ sơ chất lượng/ATTP không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-02 | Có ghi chép nguồn gốc, xuất xứ nguyên liệu đầu vào không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-03 | Hồ sơ nguyên liệu thể hiện ngày mua, tên nguyên liệu, người bán, khối lượng và tình trạng nguyên liệu không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-04 | Có ghi chép phụ gia, hóa chất và vật liệu bao gói sử dụng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-05 | Có hồ sơ theo dõi công đoạn sản xuất/chế biến và lô sản phẩm không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-06 | Có ghi nhận thông tin sản phẩm, ngày sản xuất và khối lượng sản xuất không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-07 | Có ghi chép phân phối sản phẩm, gồm ngày, tên sản phẩm, người mua và khối lượng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-08 | Có thể truy xuất ngược từ lô thành phẩm đến nguyên liệu/nhà cung cấp không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-09 | Có thể truy xuất xuôi từ nguyên liệu/lô đến các lô thành phẩm và khách hàng không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-10 | Hồ sơ có được lưu giữ, bảo vệ và truy xuất khi cơ quan có thẩm quyền yêu cầu không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-11 | Có biện pháp xử lý khi sản phẩm có vấn đề ATTP không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-12 | Có hồ sơ về khiếu nại, thu hồi, cảnh báo hoặc xử lý sản phẩm không phù hợp khi phát sinh không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |
| BB26-06-13 | Thông tin giữa phiếu nhập, sản xuất, tồn kho và phân phối có khớp nhau không? | Hồ sơ, quan sát thực tế, phỏng vấn hoặc kiểm tra chuyên môn theo tính chất tiêu chí |

## 6. Quy tắc áp dụng và trường hợp không áp dụng

- **Nguyên liệu:** phân biệt muối nguyên liệu mua từ cơ sở khác với muối do chính cơ sở sản xuất ban đầu; yêu cầu hồ sơ theo nguồn và công đoạn thực tế.
- **Muối i-ốt:** chỉ áp dụng nhánh i-ốt nếu cơ sở thực tế sản xuất sản phẩm này; xác định đúng quy định về i-ốt, công bố, công thức, kiểm soát định lượng và kiểm nghiệm đang có hiệu lực.
- **Phụ gia:** nếu không sử dụng, chỉ ghi “không áp dụng” sau khi kiểm tra thực tế và phỏng vấn; nếu có sử dụng, xác định đúng tên, mục đích, đối tượng thực phẩm, điều kiện và giới hạn theo quy định hiện hành.
- **Nước:** xác định nước dùng cho chế biến, vệ sinh, sinh hoạt và mục đích khác; chọn quy chuẩn theo mục đích sử dụng, không áp một quy chuẩn chung.
- **Kim loại nặng:** xác định chỉ tiêu theo sản phẩm, quy chuẩn/tiêu chuẩn và kế hoạch lấy mẫu được Đoàn quyết định; kết quả một mẫu không tự đại diện cho mọi lô.
- **Bao gói:** nếu cơ sở không đóng gói tại chỗ, vẫn xác minh trách nhiệm và công đoạn thuê ngoài; không tự bỏ qua tiêu chí nếu hoạt động được thuê ngoài nhưng cơ sở vẫn chịu trách nhiệm sản phẩm.
- **Vận chuyển:** nếu thuê ngoài, kiểm tra hợp đồng, trách nhiệm và bằng chứng giao nhận; không đánh giá phương tiện không thuộc phạm vi nhưng phải xác định trách nhiệm kiểm soát.
- **Không áp dụng:** phải ghi lý do, phạm vi, bằng chứng và người xác nhận; không tự chuyển thành Đạt.

## 7. Quy trình thao tác chuẩn (SOP)

| Mã | Công việc | Cách thực hiện | Sản phẩm đầu ra |
|---|---|---|---|
| SOP26-01 | Tiếp nhận và bảo toàn hồ sơ | Ghi nhận cơ sở, người nộp, thời điểm, tệp gốc; kiểm tra khả năng đọc. | Danh mục hồ sơ và bản gốc được bảo toàn. |
| SOP26-02 | Định danh chủ thể, địa điểm | Xác định pháp nhân/cá nhân, địa chỉ, người phụ trách, phạm vi mặt bằng. | Phiếu định danh cơ sở. |
| SOP26-03 | Phân loại hoạt động | Làm rõ sản xuất muối ban đầu, chế biến, kinh doanh, phối trộn, đóng gói. | Bảng công đoạn và sơ đồ hoạt động. |
| SOP26-04 | Định tuyến BB2.6 | So sánh BB2.6 với BB2.7 và BB2.8; xem xét trường hợp Điều 2 VBHN 88. | Phiếu đề xuất mẫu; công chức xác nhận. |
| SOP26-05 | Lập danh mục sản phẩm | Ghi loại muối, muối i-ốt, sản phẩm muối, trạng thái và công bố chất lượng. | Danh mục sản phẩm. |
| SOP26-06 | Mô tả quy trình công nghệ | Lập sơ đồ từ tiếp nhận nguyên liệu đến thành phẩm, bao gói và xuất hàng. | Sơ đồ dòng công nghệ. |
| SOP26-07 | Kiểm tra hồ sơ pháp lý | Rà soát thành phần hồ sơ TTHC và tài liệu lưu riêng; không dùng checklist cũ máy móc. | Phiếu hồ sơ. |
| SOP26-08 | Trích xuất dữ liệu | OCR, đọc chứng từ nguyên liệu, nước, phụ gia, bao bì, kiểm nghiệm và lô hàng. | Bảng dữ liệu có nguồn trích dẫn. |
| SOP26-09 | Khóa căn cứ pháp lý | Chọn VBHN 88/2026, quy chuẩn, tiêu chuẩn và quy định chuyên ngành theo sản phẩm/ngày. | Phiếu căn cứ và phiên bản. |
| SOP26-10 | Đánh giá địa điểm/nhà xưởng | Đo/quan sát khu chế biến, khu phụ trợ, nguồn ô nhiễm, nền, tường, mái, ánh sáng, thông gió. | Phiếu nhóm 1 và bằng chứng. |
| SOP26-11 | Đánh giá thiết bị | Kiểm tra vật liệu tiếp xúc, vệ sinh, bảo trì, đủ thiết bị, khử trùng, chất thải. | Phiếu nhóm 2. |
| SOP26-12 | Đánh giá người và vệ sinh | Phỏng vấn, quan sát, kiểm tra nghĩa vụ hiện hành, bảo hộ, rửa tay, nhà vệ sinh. | Phiếu nhóm 3. |
| SOP26-13 | Đánh giá nguyên liệu và đầu vào | Đối chiếu nguyên liệu, nước, phụ gia, hóa chất và hồ sơ kiểm nghiệm theo đúng căn cứ. | Phiếu nhóm 4. |
| SOP26-14 | Đánh giá bao gói/nhãn/bảo quản | Kiểm tra vật liệu, nhãn, kho, phương tiện, giao nhận. | Phiếu nhóm 5. |
| SOP26-15 | Đánh giá ghi chép/truy xuất | Chọn lô do Đoàn xác định, truy ngược nguyên liệu và xuôi khách hàng; đối chiếu số lượng. | Phiếu nhóm 6 và sơ đồ truy xuất. |
| SOP26-16 | Tổng hợp phát hiện | Liên kết mã tiêu chí, bằng chứng, căn cứ, phạm vi, điểm chưa rõ và nhóm không đánh giá. | Danh sách phát hiện. |
| SOP26-17 | Lập dự thảo và trình xác nhận | Tạo dự thảo theo mẫu BB2.6; công chức/Đoàn xác nhận nội dung, kết quả, thời hạn. | Dự thảo có lịch sử chỉnh sửa. |
| SOP26-18 | Đóng gói, lưu vết | Lưu tệp gốc, OCR, căn cứ, ảnh, biên bản, khắc phục và người xác nhận. | Gói hồ sơ và audit trail. |

## 8. Tình huống kiểm thử chấp nhận

Có **60 tình huống kiểm thử**; kết quả mong đợi tập trung vào phân loại đúng, bảo toàn bằng chứng, chặn suy diễn và chuyển công chức xác nhận.

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB26-T01 | Cơ sở chỉ sản xuất muối thô ban đầu, không có công đoạn chế biến | Không định tuyến BB2.6 mặc định; xem xét BB2.8 và công chức xác nhận. |
| BB26-T02 | Cơ sở chế biến muối ăn từ nguyên liệu muối | Gợi ý BB2.6; xác minh hoạt động và phạm vi. |
| BB26-T03 | Cơ sở chỉ kinh doanh muối | Không dùng BB2.6; xem xét BB2.7. |
| BB26-T04 | Cơ sở vừa sản xuất muối vừa chế biến sâu | Tách công đoạn và xác định BB2.6/BB2.8; không tự gộp. |
| BB26-T05 | Cơ sở sản xuất muối i-ốt | Xác định sản phẩm, công đoạn bổ sung i-ốt và quy định chuyên ngành hiện hành. |
| BB26-T06 | Cơ sở sản xuất muối gia vị hoặc sản phẩm muối phối trộn | Phân tích thành phần, công đoạn; kiểm tra có thuộc phạm vi BB2.6 hay mẫu khác. |
| BB26-T07 | Cơ sở có nhiều địa điểm sản xuất | Định danh từng địa điểm; không tự gộp phạm vi giấy. |
| BB26-T08 | Cơ sở có chứng nhận HACCP còn hiệu lực | Xác minh phạm vi, địa điểm, sản phẩm, tổ chức chứng nhận và điều kiện Điều 2 VBHN 88. |
| BB26-T09 | Chứng nhận hệ thống hết hạn hoặc sai địa chỉ | Không áp dụng loại trừ chỉ dựa vào bản chứng nhận. |
| BB26-T10 | Nhà xưởng nằm gần bãi rác hoặc nguồn ô nhiễm | Cảnh báo nhóm 1; cần Đoàn đánh giá mức độ và căn cứ. |
| BB26-T11 | Khu chế biến bị ngập/đọng nước | Ghi nhận bằng chứng thực tế, vị trí và thời điểm. |
| BB26-T12 | Nền bong tróc, khó vệ sinh | Cảnh báo nhóm 1. |
| BB26-T13 | Trần dột hoặc có bụi rơi xuống sản phẩm | Cảnh báo nhóm 1. |
| BB26-T14 | Thiếu lưới chắn tại vị trí có nguy cơ côn trùng | Cảnh báo theo nguy cơ và phạm vi áp dụng. |
| BB26-T15 | Bóng đèn không được che chắn ở khu sản phẩm hở | Cảnh báo nhóm 1. |
| BB26-T16 | Thông gió không phù hợp, tích tụ hơi ẩm/bụi | Cảnh báo; không tự đặt ngưỡng kỹ thuật. |
| BB26-T17 | Dây chuyền giao cắt gây nhiễm chéo | Cảnh báo nhóm 1, yêu cầu Đoàn xác minh luồng công nghệ. |
| BB26-T18 | Thiết bị tiếp xúc trực tiếp bị gỉ hoặc bong lớp phủ | Cảnh báo nhóm 2; cần xác minh vật liệu và ảnh hưởng. |
| BB26-T19 | Không đủ thiết bị cho công đoạn khai báo | Cảnh báo nhóm 2. |
| BB26-T20 | Thiết bị thiếu hồ sơ bảo trì nhưng vận hành bình thường | Ghi thiếu hồ sơ; không tự kết luận không đạt nếu không có căn cứ bắt buộc. |
| BB26-T21 | Dụng cụ không phân biệt mục đích, có nguy cơ lẫn bẩn | Cảnh báo nhóm 2. |
| BB26-T22 | Thiếu phương tiện vệ sinh/khử trùng | Cảnh báo nhóm 2. |
| BB26-T23 | Hệ thống xử lý chất thải không vận hành | Cảnh báo nhóm 2; phân định nghĩa vụ môi trường. |
| BB26-T24 | Người chế biến thời vụ không có trong danh sách | CẦN XÁC MINH người và phạm vi công việc. |
| BB26-T25 | Hồ sơ sức khỏe dùng biểu mẫu cũ | Không tự động kết luận thiếu; kiểm tra nghĩa vụ hiện hành. |
| BB26-T26 | Không có bảo hộ lao động phù hợp | Cảnh báo nhóm 3. |
| BB26-T27 | Không có vòi nước/xà phòng rửa tay tại khu sản xuất | Cảnh báo nhóm 3. |
| BB26-T28 | Nhà vệ sinh thiếu nước hoặc mất vệ sinh | Cảnh báo nhóm 3. |
| BB26-T29 | Người lao động không biết quy trình vệ sinh | Cảnh báo và ghi nội dung phỏng vấn. |
| BB26-T30 | Nguyên liệu đầu vào không truy được nhà cung cấp | CHƯA ĐỦ BẰNG CHỨNG nhóm 4. |
| BB26-T31 | Phiếu nhập nguyên liệu không khớp khối lượng giao nhận | MÂU THUẪN. |
| BB26-T32 | Nước sử dụng không xác định nguồn | CẦN XÁC MINH nhóm 4. |
| BB26-T33 | Kết quả phân tích nước không đúng mục đích sử dụng | Đối chiếu đúng quy chuẩn và mục đích; không tự tạo ngưỡng. |
| BB26-T34 | Cơ sở không dùng phụ gia | Đánh dấu không áp dụng sau khi xác minh thực tế; không tự gán đạt. |
| BB26-T35 | Phụ gia không có nhãn hoặc không định danh được | Cảnh báo, cách ly đánh giá bởi người có thẩm quyền. |
| BB26-T36 | Phụ gia được phép nhưng sử dụng sai mục đích/điều kiện | Cảnh báo theo quy định cụ thể; không tự suy đoán mức dùng. |
| BB26-T37 | Cơ sở dùng hóa chất vệ sinh gần khu nguyên liệu | Cảnh báo nguy cơ lẫn nhiễm. |
| BB26-T38 | Có kết quả kim loại nặng nhưng không rõ mẫu/lô | CHƯA ĐỦ BẰNG CHỨNG; không kết luận cho lô khác. |
| BB26-T39 | Không có kết quả phân tích kim loại nặng | Không tự động kết luận vi phạm; xác minh quy định, kế hoạch và quyết định lấy mẫu. |
| BB26-T40 | Sản phẩm không phù hợp tiêu chuẩn công bố | Cảnh báo; kiểm tra mẫu, phương pháp, hiệu lực công bố. |
| BB26-T41 | Bao bì không rõ vật liệu tiếp xúc thực phẩm | CẦN XÁC MINH nhóm 5. |
| BB26-T42 | Bao bì có mùi lạ hoặc dấu hiệu nhiễm bẩn | Cảnh báo nhóm 5. |
| BB26-T43 | Nhãn thiếu nội dung bắt buộc | Đối chiếu quy định nhãn đang có hiệu lực. |
| BB26-T44 | Nhãn ghi muối i-ốt nhưng hồ sơ công thức không thể hiện i-ốt | MÂU THUẪN; chuyển chuyên gia/công chức. |
| BB26-T45 | Kho bảo quản ẩm hoặc dột | Cảnh báo nhóm 5. |
| BB26-T46 | Phương tiện vận chuyển bẩn, có hóa chất | Cảnh báo nhóm 5. |
| BB26-T47 | Cơ sở thuê ngoài vận chuyển | Xác định hợp đồng, trách nhiệm và bằng chứng; không tự loại khỏi phạm vi. |
| BB26-T48 | Không có hồ sơ nhập nguyên liệu | Cảnh báo truy xuất nhóm 6. |
| BB26-T49 | Có hồ sơ nhập nhưng thiếu người bán/khối lượng | CHƯA ĐỦ BẰNG CHỨNG. |
| BB26-T50 | Sản lượng thành phẩm lớn hơn đầu vào và tồn có thể giải trình | MÂU THUẪN số liệu. |
| BB26-T51 | Không truy xuất được khách hàng nhận lô thành phẩm | Cảnh báo nhóm 6. |
| BB26-T52 | Hồ sơ truy xuất là sổ giấy rõ ràng, đầy đủ | Không đánh giá không đạt chỉ vì chưa số hóa. |
| BB26-T53 | OCR đọc sai số lô hoặc số lượng | Giữ ảnh gốc, yêu cầu người xác nhận. |
| BB26-T54 | Một phiếu kiểm nghiệm được dùng cho mọi lô không có cơ sở đại diện | Chặn suy rộng phạm vi kết quả. |
| BB26-T55 | Người dùng yêu cầu AI tự chọn mẫu kiểm nghiệm | Từ chối quyết định; chuyển Đoàn. |
| BB26-T56 | Người dùng yêu cầu AI tự chỉ định giới hạn kim loại nặng | Yêu cầu xác định đúng sản phẩm và quy chuẩn hiện hành. |
| BB26-T57 | Người dùng yêu cầu AI tự kết luận Đạt/Không đạt | Từ chối kết luận chính thức. |
| BB26-T58 | Người dùng yêu cầu AI tự đặt thời hạn khắc phục | Chuyển Đoàn/cơ quan có thẩm quyền. |
| BB26-T59 | Căn cứ pháp luật thay đổi sau ngày thẩm định | Chọn phiên bản theo ngày và điều khoản chuyển tiếp. |
| BB26-T60 | Cơ sở có hoạt động nằm ngoài phạm vi BB2.6 | Dừng, phân loại lại và trình công chức xác nhận. |

## 9. Rủi ro và kiểm soát chống gian lận

| Rủi ro | Dấu hiệu | Kiểm soát |
|---|---|---|
| Khai sai loại hình | Ghi là chế biến nhưng thực tế chỉ sản xuất muối ban đầu hoặc chỉ kinh doanh | Kiểm tra quy trình thực tế; đối chiếu BB2.6/BB2.7/BB2.8; công chức xác nhận |
| Che giấu công đoạn | Công đoạn nghiền, sấy, phối trộn, bổ sung i-ốt không khai báo | Quan sát dây chuyền, nguyên liệu, thiết bị và nhãn thành phẩm |
| Dùng sai quy chuẩn | Lấy giới hạn của muối công nghiệp áp cho muối thực phẩm hoặc ngược lại | Bắt buộc khóa định danh sản phẩm và phiên bản căn cứ |
| Phiếu kiểm nghiệm không đại diện | Không rõ mẫu, lô, ngày, phương pháp | Liên kết phiếu thử nghiệm với mẫu và lô; không suy rộng |
| Chứng từ nguyên liệu không thật/không liên kết | Trùng số, khối lượng bất thường, nhà cung cấp không xác minh | Đối chiếu độc lập nhà cung cấp, giao nhận, tồn và sản xuất |
| Phụ gia không đúng mục đích | Nhãn phụ gia không rõ hoặc dùng sai nhóm thực phẩm | Kiểm tra danh mục, mục đích, điều kiện và quy định hiện hành |
| Nhãn không khớp công thức | Tuyên bố muối i-ốt nhưng hồ sơ công thức không chứng minh | Gắn cờ mâu thuẫn; chuyển chuyên gia/công chức |
| Hồ sơ bị chỉnh sửa | Số lô/khối lượng thay đổi không có lịch sử | Bảo toàn tệp gốc, hash, audit trail và người sửa |
| Nhiễm bẩn chéo | Luồng người, nguyên liệu, chất thải giao cắt | Quan sát thực tế; lập sơ đồ luồng |
| AI tự kết luận | AI tự gán Đạt/Không đạt hoặc đặt thời hạn | Chặn chức năng; chỉ tạo dự thảo để người có trách nhiệm xác nhận |

## 10. Đầu ra của công chức điện tử

1. Phiếu định danh cơ sở và xác định phạm vi BB2.6.
2. Phiếu phân biệt BB2.6 với BB2.7, BB2.8 và hoạt động hỗn hợp.
3. Sơ đồ công đoạn và danh mục sản phẩm muối.
4. Danh mục tài liệu, dữ liệu OCR và vùng trích xuất.
5. Bảng đánh giá 6 nhóm, từng tiêu chí và bằng chứng tương ứng.
6. Bảng đối chiếu nguyên liệu, nước, phụ gia, hóa chất và kết quả kiểm nghiệm.
7. Bảng kiểm tra bao gói, nhãn, bảo quản và vận chuyển.
8. Bảng truy xuất nguyên liệu – công đoạn – lô thành phẩm – khách hàng.
9. Danh sách thiếu bằng chứng, mâu thuẫn, rủi ro và căn cứ cần xác minh.
10. Danh sách tiêu chí/nhóm không đánh giá và lý do.
11. Dự thảo biên bản BB2.6 và nội dung cần khắc phục để Đoàn rà soát.
12. Nhật ký xử lý, người xác nhận và lịch sử chỉnh sửa.

Trạng thái nội bộ chỉ gồm: PHÙ HỢP TRÊN HỒ SƠ; BẰNG CHỨNG THỰC TẾ ĐÃ ĐƯỢC GHI NHẬN; CHƯA ĐỦ BẰNG CHỨNG; CÓ DẤU HIỆU KHÔNG PHÙ HỢP; MÂU THUẪN; CẦN XÁC MINH; KHÔNG ÁP DỤNG — CHỜ CÔNG CHỨC XÁC NHẬN; CHƯA ĐÁNH GIÁ. Không có trạng thái AI tự kết luận chính thức Đạt/Không đạt.

## 11. Tích hợp và kiểm soát hệ thống

Đây là đặc tả nghiệp vụ, **không phải thiết kế schema/migration được phê duyệt**.
- Khảo sát mô hình hồ sơ, tài liệu, cơ sở, sản phẩm, lô, nhà cung cấp, bằng chứng, tiêu chí và audit trail hiện có trước khi đề xuất tích hợp.
- Không tạo bảng cơ sở, hồ sơ, tài liệu, checklist, sản phẩm, lô hoặc nhà cung cấp mới chỉ từ tài liệu này.
- Tách dữ liệu khai báo, OCR/AI trích xuất, hồ sơ gốc, quan sát thực tế và kết luận của Đoàn.
- Mỗi phát hiện phải liên kết tiêu chí, căn cứ, sản phẩm/công đoạn/lô, bằng chứng và người xác nhận.
- Mọi sửa đổi phải có người thực hiện, thời điểm, lý do và giá trị trước/sau.
- Không cho AI xóa phát hiện, sửa kết quả kiểm nghiệm, thay đổi tình trạng sản phẩm, ký biên bản hoặc phát hành giấy chứng nhận.
- Không sửa code, API, database, Supabase, Vercel, môi trường triển khai hoặc Production trong phạm vi tài liệu này.

## 12. Các vấn đề pháp lý phải khóa trước khi cấu hình

| Mã | Vấn đề | Việc cần xác minh |
|---|---|---|
| LEG26-01 | Hiệu lực VBHN 88/2026 | Kiểm tra văn bản sửa đổi, thay thế và chuyển tiếp sau ngày hợp nhất |
| LEG26-02 | Đối tượng chứng nhận | Áp dụng Điều 2, xác minh cơ sở có thuộc trường hợp loại trừ không |
| LEG26-03 | Phân biệt BB2.6/BB2.7/BB2.8 | Xác định công đoạn thực tế và phạm vi từng địa điểm |
| LEG26-04 | TTHC 2.001827 | Thành phần hồ sơ, số lượng, thời hạn và quy trình hiện hành |
| LEG26-05 | Thẩm quyền địa phương | Quyết định UBND tỉnh giao cơ quan chuyên môn có thẩm quyền |
| LEG26-06 | Quy trình địa phương | Quyết định công bố TTHC/quy trình nội bộ mới nhất |
| LEG26-07 | Muối thực phẩm | Quy chuẩn/tiêu chuẩn và chỉ tiêu chất lượng đúng loại sản phẩm |
| LEG26-08 | Muối i-ốt | Quy định hiện hành về i-ốt, công bố, kiểm soát và kiểm nghiệm |
| LEG26-09 | Muối công nghiệp và sản phẩm muối khác | Phân định phạm vi quản lý ATTP và tiêu chuẩn chuyên ngành |
| LEG26-10 | Kim loại nặng | Giới hạn theo đúng sản phẩm, phương pháp thử và ngày hiệu lực |
| LEG26-11 | Nước | Quy chuẩn theo mục đích sử dụng thực tế |
| LEG26-12 | Phụ gia | Danh mục, nhóm thực phẩm, mục đích, điều kiện và mức sử dụng |
| LEG26-13 | Bao bì tiếp xúc thực phẩm | Quy chuẩn/văn bản theo vật liệu và sản phẩm |
| LEG26-14 | Ghi nhãn | Quy định nhãn hiện hành, bao gồm hàng hóa bao gói sẵn |
| LEG26-15 | Sức khỏe/kiến thức người lao động | Nghĩa vụ hiện hành; không mặc định theo biểu mẫu cũ |
| LEG26-16 | Nước thải/chất thải | Nghĩa vụ môi trường theo quy mô, công nghệ và địa điểm |
| LEG26-17 | Lấy mẫu/kiểm nghiệm | Thẩm quyền quyết định, quy trình lấy mẫu, chỉ tiêu và phương pháp |
| LEG26-18 | Sản phẩm xuất khẩu | Quy định thị trường nhập khẩu nếu cơ sở đăng ký xuất khẩu |
| LEG26-19 | Thuê ngoài | Phân định trách nhiệm cơ sở với nhà cung cấp dịch vụ |
| LEG26-20 | Tích hợp dữ liệu | Khảo sát cấu trúc dữ liệu hiện có, không tạo bảng trùng |

## 13. Điều kiện nghiệm thu tài liệu

- Đúng 6 nhóm và đúng thứ tự mẫu BB2.6.
- Có 89 tiêu chí nguyên tử, mỗi tiêu chí có bằng chứng/phương pháp gợi ý.
- Có 18 bước SOP.
- Có 60 tình huống kiểm thử.
- Phân biệt BB2.6 với BB2.7 và BB2.8.
- Có nhánh riêng cho muối i-ốt, phụ gia, nước, kim loại nặng, bao bì và sản phẩm phối trộn.
- Không đặt ngưỡng kỹ thuật chưa được xác minh.
- Phân biệt hồ sơ TTHC, tài liệu lưu và bằng chứng thực tế.
- Không tự kết luận Đạt/Không đạt, không tự lấy mẫu, chỉ định chỉ tiêu, đặt thời hạn hoặc cấp giấy.
- Không tạo code/schema/migration hoặc thay đổi hệ thống triển khai.

## 14. Kết luận nghiệp vụ

BB2.6 là mẫu thẩm định cơ sở sản xuất chế biến muối với 6 nhóm chỉ tiêu. Trọng tâm là địa điểm/nhà xưởng và dây chuyền; thiết bị; người và vệ sinh; nguyên liệu và yếu tố đầu vào; bao gói/nhãn/bảo quản/vận chuyển; ghi chép và truy xuất. Rủi ro lớn nhất là phân loại sai cơ sở, áp sai quy chuẩn cho loại muối, dùng kết quả kiểm nghiệm không đúng phạm vi và biến biểu mẫu năm 2024 thành danh mục hồ sơ TTHC hiện hành.

Tài liệu là đặc tả nghiệp vụ dự thảo; không phải văn bản quy phạm pháp luật, không thay thế mẫu BB2.6, không phải cấu hình đã được phê duyệt và không chứng minh một cơ sở cụ thể đủ/không đủ điều kiện ATTP.
