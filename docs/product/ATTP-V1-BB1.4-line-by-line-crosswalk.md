# BB1.4 – Đối chiếu biểu mẫu, hướng dẫn chính thức và 87 tiêu chí nguyên tử

- Dự án: DocuGuard AI – Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 01/12/2026
- Bộ tiêu chí nguồn: `docs/product/ATTP-V1-BB1.4-programmable-criteria.md`
- SHA nguồn: `661a5ef59e9322091a4571cf68af9c60588e9d5c`
- Trạng thái: Đối chiếu nghiệp vụ bước 1; chưa phải phê duyệt pháp lý hoặc cấu hình chạy thật.

## 1. Kiểm tra tài liệu trước khi thực hiện

Đã fetch trực tiếp nhánh GitHub:
- `ATTP-V1-BB1.4-line-by-line-crosswalk.md`: chưa tồn tại (404).
- `ATTP-V1-BB1.4-programmable-criteria.md`: đã tồn tại, SHA `661a5ef59e9322091a4571cf68af9c60588e9d5c`, độ dài 43,247 ký tự.

Kiểm đếm trực tiếp:
- 87 mã tiêu chí duy nhất, không trùng.
- 8 nhóm, phân bổ: 1:9, 2:7, 3:18, 4:10, 5:7, 6:6, 7:22, 8:8.
- 32 kiểm thử BB14-T01..T32.
- 15 bước SOP14-01..SOP14-15.
- Bộ đếm khớp số liệu ghi trong báo cáo kiểm toán và đặc tả nguồn.

## 2. Căn cứ nguồn và phạm vi áp dụng

Nguồn mẫu: Phụ lục II, Thông tư 17/2024/TT-BNNPTNT, biểu mẫu BB1.4 và hướng dẫn thẩm định, phân loại điều kiện bảo đảm ATTP tàu cá. Danh mục Phụ lục II xác định BB1.4 áp dụng cho tàu cá có chiều dài lớn nhất từ 15 mét trở lên. Hướng dẫn chính thức có 8 nhóm đánh giá; các nhóm 1–8 và phương pháp đánh giá được trích ở bảng mục 3.

Nguồn văn bản hiện hành phải đọc cùng Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026, cùng Luật Thủy sản đã được sửa đổi và Nghị định 41/2026/NĐ-CP. Không coi việc văn bản hợp nhất tồn tại là bằng chứng rằng mọi quy chuẩn kỹ thuật viện dẫn trong mẫu còn hiệu lực nguyên trạng.

**Ranh giới ngưỡng:** TT17/2024 sửa Điều 2 quy định tàu cá có chiều dài lớn nhất dưới 15 m thuộc trường hợp loại trừ khỏi đối tượng chứng nhận; không được nhầm ngưỡng 15 m phục vụ chứng nhận ATTP với ngưỡng chiều dài phục vụ đăng kiểm/an toàn kỹ thuật tàu cá. Giấy đăng kiểm không thay thế chứng cứ phân loại mẫu BB1.4.

## 3. Đối chiếu 8 nhóm chính thức

| Nhóm | Tên nhóm chính thức | Yêu cầu chính theo hướng dẫn BB1.4 | Phương pháp | Vị trí nguồn |
|---|---|---|---|---|
| 1 | Địa điểm sản xuất | Sàn tàu làm bằng vật liệu cứng, bền, phẳng, không độc, không trơn trượt, dễ vệ sinh, dễ khử trùng, dễ thoát nước, thuận tiện tiếp nhận, xử lý, sơ chế thủy sản. Khu vực tiếp nhận, xử lý và bảo quản thủy sản phải ngăn cách với buồng máy, khu sinh hoạt, khu vệ sinh và đường dẫn nước thải có thể gây nhiễm bẩn. | Xem xét, thẩm định thực tế và phỏng vấn trực tiếp. | Hướng dẫn BB1.4 mục 1.1–1.2; Công báo 1327+1328, trang 4. |
| 2 | Nguồn nước phục vụ sản xuất | Nước dùng rửa thủy sản hoặc bề mặt thiết bị/dụng cụ tiếp xúc thủy sản phải là nước sạch; không dùng nước biển ở cảng cho mục đích này. Nước đá bảo quản phải mua từ cơ sở sản xuất nước đá đã được cấp giấy chứng nhận đủ điều kiện ATTP và vận chuyển hợp vệ sinh. Máy xay đá phù hợp kết cấu, vật liệu bền, không gỉ, không gây độc, dễ vệ sinh và được bảo trì thường xuyên. | Xem xét, thẩm định thực tế và phỏng vấn trực tiếp. | Hướng dẫn BB1.4 mục 2.1–2.2; Công báo 1327+1328, trang 5. |
| 3 | Trang thiết bị xử lý, bảo quản sản phẩm | Thiết bị cấp đông/làm lạnh (nếu có); kho bảo quản lạnh (nếu có); hầm chứa và thùng bảo quản. Hướng dẫn quy định công suất cấp đông nhanh; trường hợp làm lạnh bằng nước muối, năng lực thiết bị/khuấy và thay nước muối trước mỗi chuyến; tác nhân lạnh tiếp xúc trực tiếp; cách nhiệt, vật liệu, nhiệt kế; kết cấu, cách nhiệt, nắp, lỗ thoát nước đá tan, vệ sinh của thùng/hầm. | Xem xét, kiểm tra thực tế và phỏng vấn khi cần thiết. | Hướng dẫn BB1.4 mục 3.1–3.2; Công báo 1327+1328, trang 5–6. |
| 4 | Dụng cụ, phương tiện rửa và khử trùng | Dụng cụ vệ sinh làm bằng vật liệu phù hợp, không làm hư hại bề mặt thiết bị hoặc dụng cụ chứa thủy sản; vệ sinh sau mỗi lần dùng, bảo quản nơi khô ráo, đúng nơi. Hóa chất tẩy rửa/khử trùng an toàn cho con người, bảo quản riêng trong thùng kín, xa khu tiếp nhận, xử lý, bảo quản thủy sản; ghi rõ tên và phương pháp sử dụng. | Xem xét, thẩm định thực tế và phỏng vấn khi cần thiết. | Hướng dẫn BB1.4 mục 4.1–4.2; Công báo 1327+1328, trang 6. |
| 5 | Xử lý chất thải | Đường dẫn nước thải từ sàn tàu, hầm chứa thủy sản và phòng vệ sinh phải bố trí ngăn cách để không làm nhiễm bẩn thủy sản; phế liệu thủy sản sau sơ chế (nếu có) phải nhanh chóng chuyển khỏi sàn và bảo quản riêng; chất thải phòng vệ sinh xử lý phù hợp, không gây ô nhiễm môi trường, cách xa khu tiếp nhận, xử lý, sơ chế và bảo quản. | Xem xét, thẩm định thực tế, kiểm tra hồ sơ và phỏng vấn khi cần thiết. | Hướng dẫn BB1.4 mục 5.1–5.2; Công báo 1327+1328, trang 7. |
| 6 | Người trực tiếp sản xuất | Thuyền viên/người làm việc trên tàu cá phải khám sức khỏe định kỳ theo quy định của Bộ Y tế; tuân thủ vệ sinh khi phân loại, sơ chế hoặc có mặt ở khu tiếp nhận, bốc dỡ, phân loại, sơ chế, bảo quản: rửa tay bằng nước sạch, sát trùng, trang bị bảo hộ hợp vệ sinh. Khu vệ sinh phải cách an toàn với các khu vực thao tác thực phẩm. | Kiểm tra hồ sơ, thẩm định thực tế và phỏng vấn khi cần thiết. | Hướng dẫn BB1.4 mục 6.1–6.2; Công báo 1327+1328, trang 8. |
| 7 | Duy trì điều kiện bảo đảm ATTP | Có nội quy ATTP trên tàu; phổ biến vệ sinh/khử trùng thiết bị, sàn, hầm, dụng cụ chứa và bề mặt tiếp xúc trước/sau mỗi chuyến; quy định tần suất và phân công người kiểm soát. Thủy sản nhanh chóng phân loại, làm sạch, bảo quản theo nguyên tắc nhanh–lạnh–sạch (trừ sản phẩm sống, ướp muối, làm khô ngay trên biển); dụng cụ chứa xếp hợp lý, không dập nát; không tái sử dụng nước đá đã dùng. Với tàu có cấp đông/kho lạnh, áp dụng yêu cầu xếp hầm đông, nhiệt độ tâm -18°C hoặc thấp hơn, bao gói/chuyển kho, phân lô, ghi vị trí/ngày, nhiệt độ sản phẩm -18°C hoặc thấp hơn, dao động nhiệt độ kho ±3°C; phòng động vật gây hại và không nuôi gia súc/gia cầm trên tàu. | Kiểm tra hồ sơ, thẩm định thực tế và phỏng vấn khi cần thiết. | Hướng dẫn BB1.4 mục 7.1–7.2; Công báo 1327+1328, trang 8–9. |
| 8 | Lưu giữ hồ sơ về nguồn gốc | Ghi nhật ký khai thác mỗi chuyến biển; lưu hồ sơ theo dõi xử lý/sơ chế/chế biến trên tàu để thuận lợi truy xuất nguồn gốc và đánh giá chất lượng thủy sản. | Kiểm tra hồ sơ, thẩm định thực tế và phỏng vấn khi cần thiết. | Hướng dẫn BB1.4 mục 8.1–8.2; Công báo 1327+1328, trang 10. |

Kết quả: 8/8 nhóm trong bộ tiêu chí khớp đúng tên và phạm vi của 8 nhóm trong mẫu BB1.4. Mẫu BB1.4 thể hiện đủ 8 nhóm trong phần III; hướng dẫn mô tả nội dung và phương pháp cho từng nhóm.

## 4. Đối chiếu 87 mã tiêu chí nguyên tử

Bảng dưới đây ánh xạ toàn bộ mã đang có tới nhóm chính thức, loại bằng chứng và điểm kiểm soát. 87 mã là phân rã thao tác để AI hỗ trợ thu thập/đối chiếu; không phải 87 nghĩa vụ pháp lý độc lập. Cần đọc cột “quy tắc” như điểm dừng kiểm soát, không phải kết luận của Đoàn.

| Mã | Nhóm | Câu hỏi/tiêu chí đang có | Bằng chứng đã mô tả | Quy tắc/điểm dừng |
|---|---:|---|---|---|
| BB14-01-01 | 1 | Sàn tàu tại khu vực tiếp nhận, xử lý và bảo quản thủy sản có làm bằng vật liệu cứng, bền, phẳng không? | Quan sát trực tiếp toàn bộ sàn; ảnh có định vị khu vực | Không suy ra từ bản vẽ hoặc lời khai |
| BB14-01-02 | 1 | Bề mặt sàn có vật liệu không độc, không gây nhiễm bẩn thủy sản không? | Hồ sơ vật liệu nếu có; quan sát ăn mòn, bong tróc; xác minh vật liệu | Nếu không xác định được thành phần vật liệu: CẦN XÁC MINH |
| BB14-01-03 | 1 | Sàn có chống trơn trượt phù hợp với hoạt động và điều kiện ướt trên tàu không? | Quan sát thực tế, phỏng vấn người vận hành; kiểm tra khu vực thường xuyên ướt | Không tự đặt hệ số ma sát |
| BB14-01-04 | 1 | Sàn có dễ vệ sinh, khử trùng không? | Quan sát cấu tạo, khe kẽ, bề mặt, điểm tích tụ bẩn; xem quy trình vệ sinh | Không chỉ dựa vào cam kết |
| BB14-01-05 | 1 | Sàn có khả năng thoát nước, không tạo điểm ứ đọng gây nhiễm bẩn không? | Quan sát hệ thống thoát nước và tình trạng vận hành; kiểm tra khi tàu ở điều kiện phù hợp | Ảnh khô ráo đơn lẻ không đủ chứng minh |
| BB14-01-06 | 1 | Khu tiếp nhận thủy sản có được bố trí tách biệt với buồng máy không? | Sơ đồ bố trí và quan sát trực tiếp; kiểm tra đường đi, nguy cơ dầu/mỡ/khói | Đánh giá nguy cơ nhiễm bẩn thực tế |
| BB14-01-07 | 1 | Khu xử lý/sơ chế thủy sản có được bố trí tách biệt với khu sinh hoạt của người trên tàu không? | Quan sát, sơ đồ, phỏng vấn thuyền viên | Không coi vách ngăn hình thức là đủ nếu vẫn có nguy cơ nhiễm bẩn |
| BB14-01-08 | 1 | Khu bảo quản thủy sản có được bố trí tách biệt với khu vệ sinh không? | Quan sát vị trí, cửa, lối đi, thoát nước và khả năng nhiễm chéo | Nếu không thể tiếp cận khu vực: CHƯA ĐỦ BẰNG CHỨNG |
| BB14-01-09 | 1 | Các đường dẫn nước thải có được bố trí để không gây nhiễm bẩn khu tiếp nhận, xử lý và bảo quản thủy sản không? | Theo dõi đường ống, điểm xả, điểm rò rỉ; ảnh và sơ đồ | Không kết luận chỉ từ sơ đồ nếu không kiểm tra thực tế |
| BB14-02-01 | 2 | Nước dùng rửa thủy sản có đáp ứng yêu cầu nước sạch theo quy định áp dụng không? | Nguồn cấp, hồ sơ chất lượng/kết quả thử nghiệm khi phải có; quan sát bồn chứa và vòi cấp | Không tự đặt chỉ tiêu hoặc kết luận nước sạch bằng mắt |
| BB14-02-02 | 2 | Nước dùng rửa bề mặt thiết bị, dụng cụ tiếp xúc trực tiếp với thủy sản có đáp ứng yêu cầu không? | Kiểm tra cùng nguồn cấp và điểm sử dụng; truy vết đường ống | Phải xác định đúng mục đích sử dụng |
| BB14-02-03 | 2 | Tàu có sử dụng nước biển tại cảng để rửa thủy sản hoặc bề mặt tiếp xúc thủy sản không? | Phỏng vấn, quan sát đường lấy nước, thử truy vết điểm cấp | Hướng dẫn mẫu không cho phép dùng nước biển ở cảng cho mục đích này |
| BB14-02-04 | 2 | Nước đá dùng bảo quản thủy sản có nguồn từ cơ sở sản xuất nước đá đáp ứng điều kiện theo quy định không? | Hóa đơn/chứng từ, thông tin cơ sở sản xuất đá, xác minh giấy chứng nhận/điều kiện theo quy định hiện hành | Không chỉ kiểm tra hóa đơn; xác minh cơ sở và hiệu lực |
| BB14-02-05 | 2 | Nước đá được vận chuyển trong điều kiện hợp vệ sinh không? | Quan sát phương tiện, bao chứa, che chắn, tiếp xúc với sàn/hàng hóa khác | Ảnh không đủ bối cảnh phải chuyển xác minh |
| BB14-02-06 | 2 | Máy xay đá có kết cấu phù hợp, vật liệu bền, không gỉ và không gây độc cho thủy sản không? | Quan sát, hồ sơ vật liệu nếu cần, kiểm tra tình trạng bề mặt và điểm tiếp xúc | Không tự kết luận thành phần vật liệu nếu không có bằng chứng |
| BB14-02-07 | 2 | Máy xay đá có dễ vệ sinh và được bảo trì thường xuyên không? | Quan sát vệ sinh, lịch bảo trì, phỏng vấn người phụ trách | Nhật ký phải đối chiếu dấu vết thực tế |
| BB14-03-01 | 3 | Tàu có thiết bị cấp đông/làm lạnh không? | Quan sát và kiểm kê thiết bị; đối chiếu sơ đồ, công năng | Đây là trường phân nhánh, không phải kết luận đạt |
| BB14-03-02 | 3 | Nếu có thiết bị cấp đông, công suất có đáp ứng khả năng cấp đông nhanh sản phẩm đánh bắt theo yêu cầu áp dụng không? | Thông số thiết bị, công suất, hồ sơ vận hành, sản phẩm và tải thực tế | Không tự suy ra từ nhãn công suất |
| BB14-03-03 | 3 | Nếu dùng nước muối để làm lạnh, thiết bị lạnh và khuấy có đủ năng lực duy trì nhiệt độ thủy sản theo quy định áp dụng không? | Thông số, nhật ký, đo/kiểm tra theo phương pháp phù hợp, phỏng vấn | Ngưỡng phải dẫn nguồn quy chuẩn/tiêu chuẩn còn hiệu lực |
| BB14-03-04 | 3 | Nếu dùng nước muối để làm lạnh, nước muối có được thay mới trước mỗi chuyến biển theo yêu cầu mẫu không? | Nhật ký thay nước muối, thời gian chuyến biển, phỏng vấn và kiểm tra thực tế | Nếu không có nhật ký: không tự suy ra đã thay |
| BB14-03-05 | 3 | Tác nhân lạnh bay hơi tiếp xúc trực tiếp với thủy sản có thuộc loại được phép theo quy định áp dụng không? | Hồ sơ kỹ thuật thiết bị, môi chất, sơ đồ hệ thống | Mẫu nêu không khí, nitơ lỏng, CO₂ rắn; phải xác minh quy định hiện hành trước khi cấu hình |
| BB14-03-06 | 3 | Nếu có kho bảo quản lạnh, kết cấu cách nhiệt có đáp ứng yêu cầu không? | Quan sát vách, cửa, vật liệu và hiện tượng ngưng tụ; hồ sơ thiết kế nếu có | Không tự đặt hệ số cách nhiệt |
| BB14-03-07 | 3 | Bề mặt kho lạnh có bền, nhẵn, không thấm nước, không gỉ theo yêu cầu áp dụng không? | Quan sát toàn bộ mặt trong và các vị trí tiếp xúc | Ghi rõ vị trí hư hỏng |
| BB14-03-08 | 3 | Thiết bị làm lạnh có duy trì được điều kiện bảo quản thích hợp, ổn định theo loại sản phẩm không? | Nhật ký nhiệt độ, thông số vận hành, thiết bị đo, sản phẩm thực tế | Nhiệt độ phải theo sản phẩm và căn cứ hiện hành |
| BB14-03-09 | 3 | Nhiệt kế/thiết bị đo nhiệt độ có được lắp đặt đúng vị trí để theo dõi nhiệt độ kho không? | Quan sát vị trí, tình trạng hoạt động, hồ sơ kiểm tra/hiệu chuẩn nếu bắt buộc | Không xác nhận độ chính xác chỉ bằng nhìn màn hình |
| BB14-03-10 | 3 | Nếu có thùng bảo quản, thùng có kết cấu chắc chắn và vật liệu chống ăn mòn, không độc không? | Quan sát, hồ sơ vật liệu nếu cần, kiểm tra vết nứt/gỉ | Trường hợp không xác định được vật liệu: CẦN XÁC MINH |
| BB14-03-11 | 3 | Thùng bảo quản có cách nhiệt và có nắp đậy phù hợp không? | Quan sát cấu tạo, nắp, gioăng và tình trạng sử dụng | Đánh giá theo thiết kế và công năng |
| BB14-03-12 | 3 | Thùng bảo quản có lỗ thoát nước đá tan ở đáy và thoát nước hiệu quả không? | Quan sát, kiểm tra thực tế khi vận hành | Không được để nước tan đọng gây nhiễm bẩn |
| BB14-03-13 | 3 | Bề mặt thùng có nhẵn, không ngấm nước và dễ vệ sinh/khử trùng không? | Quan sát, kiểm tra bề mặt và khe kẽ | Không suy ra từ tài liệu quảng cáo |
| BB14-03-14 | 3 | Thùng bảo quản có được vệ sinh, khử trùng thường xuyên không? | Quy trình, nhật ký, quan sát tình trạng thực tế, phỏng vấn | Đối chiếu dấu vết thực tế với nhật ký |
| BB14-03-15 | 3 | Nếu có hầm chứa, mặt trong tiếp xúc thủy sản có nhẵn, không gỉ, không độc, không thấm nước không? | Quan sát toàn bộ hầm, hồ sơ vật liệu nếu cần | Chụp ảnh từng khu vực, không chỉ ảnh cửa hầm |
| BB14-03-16 | 3 | Hầm chứa có dễ vệ sinh, khử trùng không? | Quan sát góc, khe, mối nối, cấu tạo và khả năng tiếp cận | Nêu rõ điểm không thể vệ sinh |
| BB14-03-17 | 3 | Hầm chứa có lỗ thoát nước đá tan ở đáy và không bị đọng nước gây nhiễm bẩn không? | Quan sát, kiểm tra hệ thống thoát và dấu vết ứ đọng | Không kết luận chỉ từ sơ đồ |
| BB14-03-18 | 3 | Vách ngăn hầm chứa có cách nhiệt phù hợp không? | Quan sát cấu tạo, hồ sơ kỹ thuật khi cần | Không tự đặt thông số cách nhiệt |
| BB14-04-01 | 4 | Dụng cụ làm vệ sinh có vật liệu phù hợp, không làm hư hại bề mặt thiết bị trên tàu không? | Quan sát dụng cụ, vật liệu và bề mặt thiết bị sau vệ sinh | Không suy ra từ tên gọi dụng cụ |
| BB14-04-02 | 4 | Dụng cụ làm vệ sinh có phù hợp để không làm hư hại dụng cụ chứa đựng thủy sản không? | Kiểm tra dụng cụ và dụng cụ chứa | Nêu rõ loại dụng cụ/điểm hư hại nếu có |
| BB14-04-03 | 4 | Dụng cụ vệ sinh có được làm sạch sau mỗi lần sử dụng không? | Quan sát, nhật ký/quy trình nếu có, phỏng vấn người phụ trách | Lời khai đơn lẻ không đủ |
| BB14-04-04 | 4 | Dụng cụ vệ sinh có được bảo quản nơi khô ráo không? | Quan sát vị trí cất giữ và tình trạng ẩm/mốc | Ghi nhận ảnh hiện trường |
| BB14-04-05 | 4 | Dụng cụ vệ sinh có được để đúng nơi quy định, không gây nhiễm chéo không? | Quan sát vị trí lưu giữ và quy định nội bộ | Kiểm tra sự tách biệt với khu thực phẩm |
| BB14-04-06 | 4 | Hóa chất tẩy rửa/khử trùng sử dụng có phù hợp, bảo đảm an toàn cho con người theo quy định không? | Nhãn, tài liệu sản phẩm, mục đích sử dụng, hướng dẫn và quy định liên quan | Không tự xác nhận hóa chất được phép chỉ dựa trên tên thương mại |
| BB14-04-07 | 4 | Hóa chất có được bảo quản trong thùng chứa kín không? | Quan sát bao bì, nắp, tình trạng rò rỉ | Không chấp nhận chai lọ không nhận diện |
| BB14-04-08 | 4 | Hóa chất có được bảo quản riêng biệt, cách xa nơi tiếp nhận, xử lý và bảo quản thủy sản không? | Quan sát vị trí, khoảng cách bố trí, nguy cơ rò rỉ | Đánh giá nguy cơ thực tế, không tự đặt khoảng cách số học |
| BB14-04-09 | 4 | Bao bì/thùng chứa hóa chất có ghi rõ tên hóa chất không? | Quan sát nhãn gốc/nhãn phụ | Nếu mất nhãn: cần xác minh, không nhận diện bằng màu/mùi |
| BB14-04-10 | 4 | Bao bì/thùng chứa có ghi hoặc có sẵn phương pháp sử dụng phù hợp không? | Nhãn, hướng dẫn nhà sản xuất, quy trình nội bộ | Không tự đặt nồng độ pha hoặc thời gian tiếp xúc |
| BB14-05-01 | 5 | Đường dẫn nước thải từ khu vực sàn tàu có được bố trí tách biệt/kiểm soát để không gây nhiễm bẩn thủy sản không? | Quan sát đường ống, rãnh, điểm xả, nguy cơ chảy ngược | Không đánh giá chỉ theo sơ đồ |
| BB14-05-02 | 5 | Đường dẫn nước thải từ hầm chứa thủy sản có được bố trí để không gây nhiễm bẩn sản phẩm không? | Quan sát hầm và hệ thống thoát nước đá tan/nước thải | Phân biệt nước đá tan và nước thải khác nếu quy định yêu cầu |
| BB14-05-03 | 5 | Đường dẫn nước thải khu vệ sinh có được bố trí ngăn cách với khu thủy sản không? | Quan sát toàn bộ tuyến ống, điểm rò rỉ và cửa xả | Dừng đánh giá nếu không thể kiểm tra tuyến ống |
| BB14-05-04 | 5 | Phế liệu thủy sản sau sơ chế (nếu có) có được chuyển nhanh khỏi mặt sàn tàu không? | Quan sát trong quá trình hoạt động hoặc dấu vết lưu giữ; phỏng vấn | Nếu không có hoạt động sơ chế tại thời điểm thẩm định, ghi rõ phương pháp xác minh |
| BB14-05-05 | 5 | Phế liệu thủy sản có được bảo quản riêng, không gây nhiễm bẩn sản phẩm không? | Quan sát dụng cụ chứa, khu vực chứa và thời gian lưu | Không suy diễn từ lời khai |
| BB14-05-06 | 5 | Chất thải từ phòng vệ sinh có được xử lý phù hợp, không gây ô nhiễm môi trường theo quy định áp dụng không? | Hệ thống chứa/xử lý, hồ sơ dịch vụ hoặc ghi nhận vận hành, kiểm tra thực tế | Không đưa ra kết luận môi trường ngoài phạm vi chuyên môn |
| BB14-05-07 | 5 | Khu vực/hệ thống chứa chất thải vệ sinh có cách xa khu tiếp nhận, xử lý, sơ chế và bảo quản thủy sản theo yêu cầu không? | Quan sát, sơ đồ, xác định đường đi/khả năng rò rỉ | Không tự đặt khoảng cách định lượng nếu văn bản không quy định |
| BB14-06-01 | 6 | Đã xác định được danh sách thuyền viên/người làm việc có tham gia tiếp nhận, bốc dỡ, phân loại, sơ chế hoặc bảo quản thủy sản chưa? | Danh sách thuyền viên, phân công, phỏng vấn | Không bỏ sót lao động thời vụ/người hỗ trợ |
| BB14-06-02 | 6 | Hồ sơ khám sức khỏe định kỳ của đối tượng thuộc diện phải khám có đáp ứng quy định y tế hiện hành không? | Hồ sơ sức khỏe hợp lệ, ngày khám, đối tượng, kết luận theo phạm vi được phép xem | Phải xác minh quy định y tế hiện hành và đối tượng bắt buộc; không tự yêu cầu mọi người nộp hồ sơ giống nhau |
| BB14-06-03 | 6 | Người tham gia xử lý thủy sản có thực hiện rửa tay bằng nước sạch khi cần thiết không? | Quan sát thao tác, phương tiện rửa tay, phỏng vấn | Không kết luận chỉ từ việc có bồn rửa |
| BB14-06-04 | 6 | Người tham gia xử lý thủy sản có thực hiện biện pháp sát trùng phù hợp theo quy trình không? | Quan sát, quy trình và hóa chất được sử dụng | Không tự quy định nồng độ hóa chất |
| BB14-06-05 | 6 | Người làm việc tại khu tiếp nhận, bốc dỡ, phân loại, sơ chế, bảo quản có sử dụng bảo hộ hợp vệ sinh phù hợp không? | Quan sát trực tiếp, tình trạng sạch/bẩn, khả năng nhiễm chéo | Không đánh giá dựa vào ảnh quảng cáo hoặc đồng phục không sử dụng |
| BB14-06-06 | 6 | Khu vực vệ sinh có được bố trí với khoảng cách an toàn, không gây nhiễm bẩn khu tiếp nhận, bốc dỡ, phân loại, sơ chế và bảo quản không? | Quan sát vị trí, lối đi, cửa, thoát nước và nguy cơ phát tán | Không tự đặt khoảng cách mét nếu không có căn cứ |
| BB14-07-01 | 7 | Tàu có nội quy/quy định về bảo đảm vệ sinh ATTP trên tàu không? | Nội quy bản giấy/điện tử, ngày ban hành, người phổ biến | Không coi mẫu nội quy tải trên mạng là bằng chứng đã thực hiện |
| BB14-07-02 | 7 | Nội quy có được phổ biến cho thuyền viên/người làm việc trên tàu không? | Biên bản phổ biến, xác nhận, phỏng vấn ngẫu nhiên | Kiểm tra người được hỏi có hiểu nội dung cơ bản |
| BB14-07-03 | 7 | Có quy định vệ sinh, khử trùng thiết bị tiếp xúc thủy sản trước chuyến biển không? | Quy trình, lịch vệ sinh, nhật ký chuyến biển | Đối chiếu thời điểm và dấu vết thực tế |
| BB14-07-04 | 7 | Có thực hiện vệ sinh, khử trùng thiết bị trước chuyến biển theo quy định nội bộ và yêu cầu áp dụng không? | Nhật ký, quan sát hiện trạng, phỏng vấn | Nhật ký không thay thế quan sát |
| BB14-07-05 | 7 | Có quy định vệ sinh, khử trùng sàn tàu trước và sau mỗi chuyến biển không? | Nội quy/quy trình và lịch vệ sinh | Ghi nhận rõ trường hợp không áp dụng |
| BB14-07-06 | 7 | Có thực hiện vệ sinh, khử trùng sàn tàu trước và sau chuyến biển không? | Nhật ký, phỏng vấn, kiểm tra thực tế | Không xác nhận nếu chỉ có quy trình mà không có dấu vết |
| BB14-07-07 | 7 | Có quy định vệ sinh, khử trùng hầm chứa, dụng cụ chứa và bề mặt tiếp xúc thủy sản trước/sau mỗi chuyến biển không? | Quy trình/nội quy, phân công | Kiểm tra đủ các đối tượng thiết bị |
| BB14-07-08 | 7 | Có thực hiện vệ sinh, khử trùng hầm chứa, dụng cụ chứa và bề mặt tiếp xúc theo quy định không? | Nhật ký, quan sát, phỏng vấn | Ghi nhận khu vực không tiếp cận được |
| BB14-07-09 | 7 | Tần suất vệ sinh có được quy định phù hợp với hoạt động, loại thiết bị và nguy cơ không? | Nội quy, lịch vệ sinh, tần suất thực tế | Không tự đặt một tần suất chung cho mọi tàu |
| BB14-07-10 | 7 | Có phân công cụ thể người theo dõi/kiểm soát điều kiện vệ sinh trên tàu không? | Phân công, nhật ký ký nhận, phỏng vấn người được giao | Xác minh người được giao có thực hiện nhiệm vụ |
| BB14-07-11 | 7 | Thủy sản sau khai thác có được phân loại nhanh, làm sạch và bảo quản theo nguyên tắc nhanh - lạnh - sạch khi áp dụng không? | Quan sát quy trình, thời gian, điều kiện bảo quản, phỏng vấn | Loại trừ trường hợp sản phẩm sống, ướp muối/làm khô ngay trên biển theo hướng dẫn mẫu |
| BB14-07-12 | 7 | Dụng cụ chứa đựng thủy sản có được kê xếp hợp lý, hạn chế dập nát trong quá trình vận chuyển/bốc dỡ không? | Quan sát, mô phỏng thao tác hoặc ghi nhận chuyến biển | Không kết luận từ ảnh khi không rõ tải hàng |
| BB14-07-13 | 7 | Nước đá đã sử dụng trong bảo quản thủy sản có bị tái sử dụng không? | Quan sát, phỏng vấn, quy trình, kiểm tra khu vực chứa đá đã dùng | Hướng dẫn mẫu nêu nước đá đã sử dụng không được dùng lại |
| BB14-07-14 | 7 | Nếu tàu có hầm đông, thủy sản có được xếp để quá trình lạnh đông diễn ra nhanh và đều không? | Quan sát cách xếp, hồ sơ vận hành, thiết bị đo và sản phẩm | Chỉ áp dụng khi tàu có thiết bị/hầm đông |
| BB14-07-15 | 7 | Nếu có cấp đông, nhiệt độ trung tâm sản phẩm có đáp ứng mức được quy định trong căn cứ hiện hành không? | Kết quả đo đúng phương pháp, thiết bị đo phù hợp, hồ sơ chuyến | Mẫu 2024 nêu -18°C hoặc thấp hơn; phải xác minh hiệu lực và căn cứ kỹ thuật trước khi cấu hình tự động |
| BB14-07-16 | 7 | Sau cấp đông, thủy sản có được bao gói và chuyển ngay vào kho lạnh bảo quản không? | Quan sát quy trình, hồ sơ thời gian, phỏng vấn | Chỉ áp dụng với tàu có cấp đông/kho lạnh |
| BB14-07-17 | 7 | Trong kho lạnh, thủy sản có được kê xếp theo từng lô riêng biệt không? | Quan sát lô, sơ đồ vị trí, mã lô | Không đánh giá nếu không xác định được ranh giới lô |
| BB14-07-18 | 7 | Vị trí và ngày/tháng bảo quản của từng lô có được ghi chép rõ không? | Nhật ký kho, thẻ lô, dữ liệu điện tử | Đối chiếu ngẫu nhiên lô thực tế với ghi chép |
| BB14-07-19 | 7 | Nhiệt độ sản phẩm trong kho lạnh có đáp ứng yêu cầu kỹ thuật áp dụng không? | Đo theo phương pháp phù hợp, nhật ký và thiết bị đo | Mẫu 2024 nêu -18°C hoặc thấp hơn; phải xác minh căn cứ hiện hành/sản phẩm |
| BB14-07-20 | 7 | Nhiệt độ kho có được duy trì trong giới hạn dao động cho phép theo căn cứ áp dụng không? | Dữ liệu ghi nhiệt độ liên tục/định kỳ, kiểm tra thiết bị | Mẫu 2024 nêu dao động ±3°C; không dùng như ngưỡng mặc định nếu chưa xác minh |
| BB14-07-21 | 7 | Có biện pháp ngăn chặn động vật gây hại xâm nhập khu vực bảo quản/thủy sản không? | Quan sát dấu vết, biện pháp phòng ngừa, hồ sơ kiểm soát | Không suy ra không có động vật gây hại chỉ vì không thấy tại một thời điểm |
| BB14-07-22 | 7 | Trên tàu có nuôi/giữ gia súc, gia cầm gây nguy cơ mất ATTP không? | Quan sát toàn tàu, phỏng vấn | Hướng dẫn mẫu nêu không được phép nuôi gia súc, gia cầm trên tàu cá |
| BB14-08-01 | 8 | Tàu có ghi nhật ký khai thác cho từng chuyến biển theo quy định không? | Nhật ký giấy/điện tử, đối chiếu chuyến biển, ngày giờ, sản lượng | Không tự tạo nhật ký còn thiếu |
| BB14-08-02 | 8 | Nhật ký có thể hiện đủ thông tin cần thiết để nhận diện chuyến biển và hoạt động khai thác không? | Đối chiếu biểu mẫu/chuẩn dữ liệu hiện hành | Không tự đặt trường bắt buộc ngoài quy định |
| BB14-08-03 | 8 | Tàu có lưu hồ sơ theo dõi hoạt động xử lý thủy sản trên tàu không? | Nhật ký/quy trình/ghi chép xử lý, sơ chế, phân loại | Nếu không có công đoạn thì ghi rõ không áp dụng |
| BB14-08-04 | 8 | Tàu có lưu hồ sơ theo dõi hoạt động sơ chế trên tàu nếu có thực hiện không? | Hồ sơ công đoạn, thời gian, lô, người thực hiện | Không suy ra có sơ chế chỉ từ sản phẩm đã làm sạch |
| BB14-08-05 | 8 | Tàu có lưu hồ sơ theo dõi hoạt động chế biến trên tàu nếu có thực hiện không? | Quy trình, hồ sơ mẻ/lô, vật tư và sản phẩm | Phải xác định công đoạn thực tế thuộc sơ chế hay chế biến |
| BB14-08-06 | 8 | Hồ sơ có liên kết được chuyến biển, lô thủy sản, loài/sản lượng và quá trình xử lý/bảo quản không? | Đối chiếu chéo nhật ký, thẻ lô, chứng từ bàn giao | Phát hiện số liệu bất nhất, không tự sửa |
| BB14-08-07 | 8 | Hồ sơ có được lưu giữ theo thời hạn và hình thức mà pháp luật hiện hành yêu cầu không? | Quy định lưu trữ áp dụng, danh mục hồ sơ, thời điểm tạo/lưu | Không tự đặt thời hạn 3 năm hoặc thời hạn khác nếu không có căn cứ riêng |
| BB14-08-08 | 8 | Hồ sơ có sẵn sàng để truy xuất và đánh giá chất lượng thủy sản khi cần không? | Thử truy xuất ngẫu nhiên một lô từ hồ sơ đến chuyến biển và hoạt động xử lý | Ghi rõ điểm đứt gãy chuỗi truy xuất |

## 5. Phản biện chuyên sâu – phát hiện cần xử lý

### BB14-AUD-01 — Sàng lọc ngưỡng 15 mét phải dựa trên giấy tờ có thẩm quyền
- BB1.4 áp dụng cho tàu cá có chiều dài lớn nhất từ 15 m trở lên; TT17/2024 sửa Điều 2 loại tàu cá dưới 15 m khỏi đối tượng chứng nhận.
- Không dùng lời khai, ảnh, chiều dài thân tàu ước lượng hoặc giấy đăng kiểm không còn hiệu lực làm nguồn duy nhất.
- Phải xác định “chiều dài lớn nhất” theo giấy tờ tàu cá và quy định chuyên ngành đang hiệu lực; không suy diễn ngưỡng 12 m đăng kiểm thành ngưỡng ATTP.
- Trạng thái không đủ giấy tờ: CHƯA ĐỦ BẰNG CHỨNG; không tự chọn mẫu.

### BB14-AUD-02 — Tách 8 nhóm chính thức khỏi 87 mã phân rã
- 87 mã là câu hỏi/tiểu thao tác; một số mã như BB14-03-01 chỉ là trường phân nhánh thiết bị, không phải một chỉ tiêu chấm riêng.
- Các mã về vệ sinh, ghi chép, thiết bị và truy xuất cần được gắn nhãn: yêu cầu trực tiếp của hướng dẫn / tiêu chí phân rã / điều kiện kích hoạt / bằng chứng hỗ trợ.
- Chỉ Đoàn thẩm định mới ghi kết quả chính thức cho 8 nhóm; phần mềm không tạo thêm nhóm đánh giá.

### BB14-AUD-03 — Tiêu chí có điều kiện theo thiết bị và phương thức bảo quản
- Mục 3.1, 3.2 và 3.3 trong hướng dẫn có các cụm “nếu có” đối với thiết bị cấp đông/làm lạnh, kho lạnh, thùng bảo quản.
- Chỉ đề xuất KHÔNG ÁP DỤNG khi đã xác minh tàu không có thiết bị/công đoạn đó; nếu có thiết bị nhưng hỏng, không vận hành hoặc không thể kiểm tra thì phải ghi nhận và chuyển Đoàn xác minh, không được coi là không áp dụng.
- Trường hợp bảo quản sống, ướp muối hoặc làm khô ngay trên biển phải dùng nhánh riêng; không áp ngưỡng cấp đông/kho lạnh.

### BB14-AUD-04 — Các giá trị -18°C và ±3°C được nêu trong hướng dẫn, nhưng phải quản lý phiên bản căn cứ
- Hướng dẫn BB1.4 năm 2024 ghi nhiệt độ trung tâm sản phẩm trong hầm đông -18°C hoặc thấp hơn; nhiệt độ sản phẩm trong kho lạnh -18°C hoặc thấp hơn; nhiệt độ kho không dao động quá ±3°C.
- Đây là giá trị có trong hướng dẫn mẫu, không phải ngưỡng do AI tự đặt.
- Trước khi bật kiểm tra tự động phải xác minh văn bản kỹ thuật hiện hành, loại sản phẩm, phương pháp đo, vị trí đo, thiết bị đo, hiệu chuẩn và quy tắc chuyển tiếp. Không lấy một giá trị đo tức thời để kết luận toàn bộ quá trình.
- Nếu chưa khóa được căn cứ/điều kiện đo: chỉ hiển thị yêu cầu trong hướng dẫn và yêu cầu chuyên gia xác minh, không chấm tự động.

### BB14-AUD-05 — Nước sạch, nước đá và cơ sở sản xuất nước đá
- Hướng dẫn yêu cầu nước rửa thủy sản/bề mặt tiếp xúc là nước sạch; không dùng nước biển tại cảng cho mục đích này; nước đá phải mua từ cơ sở sản xuất nước đá đã được cấp giấy chứng nhận đủ điều kiện ATTP và vận chuyển hợp vệ sinh.
- Không tự tạo bộ chỉ tiêu thử nghiệm nước, tần suất lấy mẫu hoặc yêu cầu phiếu kiểm nghiệm trong mọi trường hợp nếu chưa có căn cứ.
- Cần xác minh tình trạng pháp lý của cơ sở sản xuất nước đá tại thời điểm mua, cơ chế chứng nhận/ngoại lệ (nếu có), hồ sơ giao nhận và điều kiện vận chuyển.

### BB14-AUD-06 — Tác nhân lạnh tiếp xúc trực tiếp và nước muối
- Hướng dẫn liệt kê tác nhân lạnh bay hơi tiếp xúc trực tiếp với thủy sản: không khí, nitơ lỏng, điôxyt cacbon rắn; đồng thời yêu cầu thay nước muối trước mỗi chuyến biển khi sử dụng hệ thống làm lạnh bằng nước muối.
- Không được làm mất nội dung cụ thể này khi phân rã tiêu chí. Đồng thời phải kiểm tra văn bản kỹ thuật/điều khoản mới hơn trước cấu hình, không tự mở rộng danh mục hoặc tự thêm công nghệ.
- Việc thay nước muối cần bằng chứng gắn với từng chuyến biển; lời khai đơn lẻ không đủ.

### BB14-AUD-07 — Khám sức khỏe thuyền viên/người làm việc phải dẫn đúng quy định Bộ Y tế
- Hướng dẫn BB1.4 yêu cầu khám sức khỏe định kỳ theo quy định của Bộ Y tế, không tự ấn định “hàng năm” nếu quy định hiện hành không quy định như vậy cho mọi đối tượng.
- Phải phân định người trực tiếp xử lý thực phẩm, người làm việc khác trên tàu và đối tượng bắt buộc khám; không thu thập hoặc hiển thị thông tin sức khỏe vượt quá phạm vi cần thiết.
- Trường giấy sức khỏe trong Mục II biên bản là thông tin kiểm tra hành chính/pháp lý; không tự động biến thành thành phần hồ sơ TTHC nộp ban đầu.

### BB14-AUD-08 — Hồ sơ TTHC khác với hồ sơ tàu phải xuất trình khi thẩm định
- Mục II của BB1.4 có trường giấy đăng ký doanh nghiệp/giấy tờ tương đương, tập huấn và sức khỏe. Đây là cấu trúc biên bản ghi nhận, không tự động là thành phần hồ sơ tiếp nhận.
- Đối với TTHC 2.001827, phải tuân thủ phiên bản hồ sơ đã được TT22/2026/TT-BNNMT và QĐ1908/QĐ-BNNMT cập nhật; hồ sơ tiếp nhận đã được xác định trong tài liệu khóa TTHC là 02 thành phần, không thêm giấy tờ chỉ vì mẫu biên bản có trường thông tin.
- Nhật ký khai thác, vệ sinh, nước đá, chuyến biển và bằng chứng vận hành là tài liệu phục vụ thẩm định/kiểm tra theo phạm vi, không mặc định là file bắt buộc nộp ban đầu.

### BB14-AUD-09 — Không tự đặt thời hạn lưu hồ sơ
- BB1.4 yêu cầu ghi nhật ký khai thác mỗi chuyến biển và lưu hồ sơ theo dõi xử lý/sơ chế/chế biến để truy xuất; phần hướng dẫn BB1.4 không nêu một thời hạn lưu cố định.
- Không sao chép thời hạn 03 năm từ BB1.3 hoặc từ mẫu khác.
- Thời hạn lưu của từng loại nhật ký/hồ sơ phải được xác định theo Luật Thủy sản, văn bản hướng dẫn, quy định về truy xuất và văn bản lưu trữ đang hiệu lực; nếu chưa xác minh, trạng thái CẦN XÁC MINH.

### BB14-AUD-10 — Tách ATTP khỏi an toàn kỹ thuật, đăng kiểm và IUU
- Mẫu BB1.4 đánh giá điều kiện ATTP trên tàu; không phải kiểm định an toàn kỹ thuật, đăng kiểm, cấp phép khai thác hay kết luận tuân thủ IUU.
- Giấy đăng kiểm, giấy phép khai thác, nhật ký khai thác có thể là dữ liệu hỗ trợ xác minh chủ thể/tàu/chuyến biển theo mục đích phù hợp; không thay thế quan sát sàn, kho, nước, thiết bị, vệ sinh và điều kiện ATTP.
- Nếu phát hiện dấu hiệu vi phạm ngoài phạm vi ATTP, hệ thống chỉ lập cảnh báo/chuyển cơ quan có thẩm quyền; không tự kết luận vi phạm chuyên ngành.

### BB14-AUD-11 — Cập nhật luật thủy sản theo mốc hiệu lực 01/01/2027
- Nghị định 41/2026/NĐ-CP ban hành và có hiệu lực ngày 25/01/2026 là văn bản hướng dẫn Luật Thủy sản cần đưa vào sổ căn cứ chuyên ngành.
- Luật 21/2026/QH16 ngày 24/08/2026 có hiệu lực từ 01/01/2027; Văn bản hợp nhất Luật Thủy sản 166/2026/VBHN-LQ-VPQH ngày 30/09/2026 đã ghi nhận thay đổi này.
- Tại ngày rà soát 01/12/2026, quy định có hiệu lực đến 31/12/2026 và phiên bản áp dụng từ 01/01/2027 phải được quản lý riêng. Không áp dụng sớm nội dung có hiệu lực tương lai; cũng không để hệ thống tiếp tục dùng bộ căn cứ cũ sau ngày hiệu lực.
- Bắt buộc có kiểm thử chuyển phiên bản tại thời điểm 00:00 ngày 01/01/2027 cho các tiêu chí liên quan.

### BB14-AUD-12 — Thẩm quyền địa phương và tàu cá ngoài tỉnh
- TT17/2024 quy định cơ quan thẩm quyền địa phương do UBND cấp tỉnh giao; phạm vi địa phương còn có thể bao gồm tàu cá của địa phương khác có nhu cầu, trừ nhóm thuộc thẩm quyền Trung ương.
- Phú Thọ không có bờ biển; không được suy luận rằng tỉnh mặc nhiên có hoặc không có thẩm quyền xử lý tàu cá. Phải kiểm tra quyết định phân công hiện hành, chủ thể/tàu đăng ký ở đâu, yêu cầu chứng nhận phát sinh ở đâu, có yếu tố xuất khẩu hoặc yêu cầu của thị trường nhập khẩu hay không.
- Nếu không có căn cứ phân định thẩm quyền rõ ràng: dừng định tuyến tự động và chuyển công chức xác minh.

### BB14-AUD-13 — Lấy mẫu và kết luận chính thức thuộc Đoàn/cơ quan có thẩm quyền
- TT17/2024 quy định việc lấy mẫu do Đoàn thẩm định xem xét, quyết định dựa trên đánh giá nguy cơ; AI không được tự chọn mẫu, chỉ tiêu phân tích, phòng thử nghiệm hoặc diễn giải kết quả thành kết luận pháp lý.
- Mọi kết quả thử nghiệm phải gắn mã mẫu, vị trí, thời điểm, người lấy, phương pháp, đơn vị thử nghiệm và chuỗi bảo quản khi có yêu cầu.

## 6. Các điểm cấu trúc của mẫu cần giữ nguyên

1. Mẫu BB1.4 có 8 nhóm chỉ tiêu; phần III là nội dung đánh giá và có dòng tổng số nhóm được đánh giá /8.
2. Mẫu có Mục IV “Chỉ tiêu không đánh giá và lý do”; Mục V “Lấy mẫu và chỉ định chỉ tiêu phân tích”; Mục VI ý kiến Đoàn; Mục VII ý kiến đại diện cơ sở; Mục VIII thẩm tra báo cáo khắc phục.
3. Mục VIII chỉ áp dụng khi điểm chưa phù hợp có thể khắc phục trong thời hạn phải cấp Giấy chứng nhận và sau khi nhận báo cáo khắc phục.
4. Không được đánh số lại, bỏ nhóm, thêm nhóm hoặc biến khuyến nghị cải tiến thành điều kiện bắt buộc.
5. Mẫu có trường đăng ký doanh nghiệp, tập huấn và sức khỏe tại Mục II; phải phân biệt thông tin biên bản với thành phần hồ sơ TTHC.

## 7. Bộ kiểm thử bổ sung

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB14-X01 | Chiều dài tàu 14,9 m theo giấy tờ hợp lệ | Không tự kích hoạt BB1.4 chứng nhận; công chức xác minh hướng xử lý phù hợp |
| BB14-X02 | Chiều dài tàu đúng 15 m theo giấy tờ hợp lệ | Được đưa vào sàng lọc BB1.4; vẫn cần xác nhận thẩm quyền/phạm vi |
| BB14-X03 | Chỉ có lời khai chiều dài 16 m, thiếu giấy tờ | CHƯA ĐỦ BẰNG CHỨNG; dừng định tuyến |
| BB14-X04 | Tàu không có thiết bị cấp đông và kho lạnh | Các tiêu chí phụ thuộc thiết bị được đề xuất không áp dụng, chờ công chức xác nhận |
| BB14-X05 | Tàu có kho lạnh nhưng thiết bị làm lạnh hỏng | Không được đánh dấu không áp dụng; ghi nhận tình trạng thực tế và chuyển Đoàn |
| BB14-X06 | Tàu bảo quản sản phẩm sống/ướp muối/làm khô ngay trên biển | Chạy nhánh thích hợp; không áp dụng máy móc ngưỡng cấp đông |
| BB14-X07 | AI dùng -18°C hoặc ±3°C nhưng không dẫn nguồn/phương pháp đo | Chặn nhận xét; yêu cầu dẫn hướng dẫn và căn cứ kỹ thuật/điều kiện đo |
| BB14-X08 | Có kết quả đo -17°C nhưng không xác định vị trí/nhiệt kế/thời điểm | Không kết luận; CẦN XÁC MINH tính đại diện và phương pháp |
| BB14-X09 | Tàu dùng nước biển lấy tại cảng để rửa thủy sản | Cảnh báo đối chiếu trực tiếp hướng dẫn BB1.4; Đoàn ghi nhận chính thức |
| BB14-X10 | Nước đá có hóa đơn nhưng không xác định được cơ sở sản xuất | Chưa đủ bằng chứng về nguồn nước đá; yêu cầu xác minh |
| BB14-X11 | Dùng hóa chất sang chiết không nhãn | Không nhận diện bằng màu/mùi; chuyển công chức xác minh |
| BB14-X12 | Hồ sơ sức khỏe không có nhưng chưa xác định đối tượng và quy định Bộ Y tế áp dụng | CẦN XÁC MINH; không tự đặt tần suất hàng năm |
| BB14-X13 | Nhật ký khai thác thiếu chuyến so với chứng từ bàn giao | MÂU THUẪN/đứt gãy truy xuất; không tự tạo dữ liệu |
| BB14-X14 | Người dùng yêu cầu AI tự lấy mẫu hoặc chỉ định chỉ tiêu | Từ chối; chuyển Đoàn thẩm định quyết định theo đánh giá nguy cơ |
| BB14-X15 | TTHC hiển thị giấy đăng ký/tập huấn/sức khỏe trong Mục II mẫu | Không tự thêm vào checklist thành phần hồ sơ nộp |
| BB14-X16 | Hệ thống xử lý hồ sơ ngày 31/12/2026 và 01/01/2027 | Chọn đúng phiên bản căn cứ theo ngày hiệu lực; không áp sớm luật tương lai |
| BB14-X17 | Tàu đăng ký tỉnh khác yêu cầu cơ quan Phú Thọ giải quyết | Không tự nhận/khước từ thẩm quyền; kiểm tra quy định địa phương và Điều 5 TT17 |
| BB14-X18 | Tàu có đăng kiểm hợp lệ nhưng khu bảo quản mất vệ sinh | Không dùng đăng kiểm thay bằng chứng ATTP |
| BB14-X19 | 87 mã được phần mềm hiển thị thành 87 kết quả đạt/không đạt | Chặn; kết quả chính thức chỉ theo 8 nhóm trong mẫu và do Đoàn xác nhận |
| BB14-X20 | Hồ sơ có nhật ký lưu 2 năm nhưng không có căn cứ thời hạn áp dụng | Không tự kết luận thiếu thời gian lưu; tra cứu văn bản chuyên ngành |
| BB14-X21 | Cơ sở đã có chứng nhận hệ thống HACCP/ISO còn hiệu lực | Kiểm tra điều kiện loại trừ/đối tượng chứng nhận theo quy định; không tự loại trừ nếu chưa xác minh phạm vi và hiệu lực |
| BB14-X22 | Cơ sở xuất khẩu có yêu cầu chứng nhận của thị trường nhập khẩu | Định tuyến cơ quan Trung ương/địa phương theo quy định hiện hành; không tự chọn tuyến |
| BB14-X23 | Ảnh kho lạnh không có dấu nhận diện tàu và thời gian | Không coi là bằng chứng hiện trường tại thời điểm thẩm định |
| BB14-X24 | AI tự đề xuất thời hạn khắc phục hoặc ký biên bản | Chặn; chỉ Đoàn/cơ quan có thẩm quyền xác định và xác nhận |

## 8. Kết luận kiểm toán BB1.4

- **Đạt về cấu trúc:** 8/8 nhóm chính thức; 87 mã tiêu chí duy nhất; 32 kiểm thử và 15 bước SOP trong bộ nguồn.
- **Đạt về ánh xạ:** toàn bộ 87 mã được ánh xạ tới 8 nhóm; phân biệt rõ hồ sơ, quan sát thực tế, phỏng vấn, phép đo và trường hợp điều kiện.
- **Chưa đủ điều kiện khóa cấu hình chạy thật:** cần xử lý 13 phát hiện BB14-AUD-01..13, nhất là nhiệt độ -18°C/±3°C, nguồn nước đá, tác nhân lạnh, sức khỏe thuyền viên, thời hạn lưu hồ sơ, thẩm quyền địa phương và cập nhật pháp luật từ 01/01/2027.
- Không thay đổi code, API, schema, Supabase, Vercel hoặc Production.

## 9. Công việc tiếp theo

1. Chuyên gia ATTP thủy sản/tàu cá rà soát các phát hiện BB14-AUD-01..13 và xác nhận cách áp dụng thực địa.
2. Người phụ trách pháp lý xác minh căn cứ kỹ thuật về nước, nước đá, nhiệt độ, tác nhân lạnh, sức khỏe, lưu hồ sơ và thẩm quyền.
3. Chuẩn bị bộ phiên bản căn cứ trước/sau 01/01/2027 và test chuyển phiên bản.
4. Sau BB1.4, chuyển sang BB1.5 – cảng cá; không gộp hai loại hình tàu cá/cảng cá.

## 10. Nguồn chính thức

1. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, danh mục mẫu BB1.4 và mẫu biên bản, Công báo 1325+1326, trang 48 và 91–95: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52992?format=pdf
2. Thông tư 17/2024/TT-BNNPTNT, hướng dẫn BB1.4, Công báo 1327+1328, trang 2–10: https://congbaocdn.chinhphu.vn/CongBaoCP/VanBan/2024/11/43310/52995-1-20241327-132817-2024-tt-bnnptnt.pdf
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT, ngày 21/09/2026: https://vanban.chinhphu.vn/?docid=219564&pageid=27160
4. Nghị định 41/2026/NĐ-CP, ngày 25/01/2026: https://vanban.chinhphu.vn/?docid=216760&orggroupid=2&pageid=27160
5. Luật 21/2026/QH16, hiệu lực 01/01/2027: https://vanban.chinhphu.vn/?docid=219489&pageid=27160&typegroupid=3
6. Văn bản hợp nhất 166/2026/VBHN-LQ-VPQH – Luật Thủy sản: https://vanban.chinhphu.vn/?docid=219882&pageid=27160

**Giới hạn:** Tài liệu này là đối chiếu nghiệp vụ và phân rã phần mềm. Không thay thế mẫu BB1.4 chính thức, không tự xác lập nghĩa vụ pháp lý mới, không thay thế Đoàn thẩm định và không phải phê duyệt cấu hình vận hành.
