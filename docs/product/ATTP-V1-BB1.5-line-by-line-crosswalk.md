# ĐỐI CHIẾU NGUYÊN VĂN VÀ KIỂM TOÁN TIÊU CHÍ — BB1.5 CẢNG CÁ

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 02/12/2026
- Nguồn tiêu chí nội bộ: `ATTP-V1-BB1.5-programmable-criteria.md`, blob SHA `c11fa15fb6b9d0351266e1bf04472d5523ca45bf`
- Phạm vi: Mẫu BB1.5 và Hướng dẫn thẩm định, phân loại điều kiện bảo đảm ATTP cảng cá tại Phụ lục II Thông tư 17/2024/TT-BNNPTNT; đối chiếu 100 mã tiêu chí, 40 test, 15 SOP.
- Trạng thái: Kiểm toán tài liệu vòng 1; chưa phải ý kiến pháp lý cuối cùng, chưa phê duyệt cấu hình chạy thật.

## 1. Kết luận điều hành

Đã kiểm tra nhánh review: trước khi lập tài liệu này **chưa tồn tại** crosswalk BB1.5. Bộ tiêu chí gốc tồn tại và có đúng 100 mã duy nhất, phân bổ theo 10 nhóm: 8/8/8/11/7/9/10/11/10/18; có 40 test BB15-T01..T40 và 15 SOP SOP15-01..SOP15-15.

Đối chiếu mẫu và hướng dẫn chính thức xác nhận:
- BB1.5 áp dụng đối với **cảng cá có giấy phép đăng ký kinh doanh**; đây là điều kiện phạm vi ghi ngay trên mẫu, không được thay bằng suy luận từ biển hiệu/tên gọi.
- Mẫu có đúng 10 nhóm; tên và thứ tự nhóm trong đặc tả cơ bản khớp.
- Nội dung hướng dẫn chính thức đặt ra các yêu cầu cốt lõi về bố trí mặt bằng; khu tiếp nhận/bốc dỡ/phân loại; dụng cụ; nước/nước đá; phương tiện vận chuyển; vệ sinh/khử trùng; kho; chất thải/nước thải/dịch hại; vệ sinh cá nhân; SSOP, nhân sự, vệ sinh nhà vệ sinh và hồ sơ truy xuất.
- Các mốc 0,3 m, 4 giờ/lần và -18°C xuất hiện trong hướng dẫn BB1.5. Việc xuất hiện trong hướng dẫn không miễn trừ yêu cầu kiểm tra hiệu lực, phạm vi và căn cứ chuyên ngành hiện hành trước khi bật quy tắc tự động.
- Nhiều tiêu chí nguyên tử là cách chia nhỏ câu chữ hướng dẫn để thao tác và thu thập bằng chứng; không được hiểu thành các nghĩa vụ pháp lý mới hoặc các điểm chấm độc lập.
- Có các điểm trùng/giáp ranh giữa nhóm 2, 9 và 10; nhóm 9 và 10 cùng nhắc đến tập huấn nhưng khác đối tượng theo câu chữ hướng dẫn. Phải phân định chủ thể và tránh chấm trùng.
- Một số tiêu chí bổ trợ về nhật ký, vệ sinh trước/sau, kiểm soát hóa chất, truy xuất theo trường dữ liệu chi tiết, lưu lịch sử sửa đổi là kiểm soát rủi ro tốt nhưng không được tự động coi là nghĩa vụ bắt buộc độc lập nếu chưa có căn cứ cụ thể.
- Đặc tả hiện cần bổ sung đầy đủ ánh xạ các phần hành chính của mẫu, phần chỉ tiêu không đánh giá/lý do, lấy mẫu/chỉ định phân tích, ý kiến Đoàn, ý kiến cơ sở và thẩm tra khắc phục.

**Kết luận:** BB1.5 đạt cấu trúc 10 nhóm và có bộ thao tác/test tương đối đầy đủ; chưa đủ điều kiện khóa cấu hình. Các phát hiện dưới đây phải được xử lý trước khi đưa tiêu chí vào chấm điểm hoặc sinh kết luận.

## 2. Nguồn đối chiếu chính thức

1. Thông tư 17/2024/TT-BNNPTNT, Công báo Chính phủ số 1327+1328, phần BB1.5:
   - PDF Công báo: https://congbaocdn.chinhphu.vn/CongBaoCP/VanBan/2024/11/43310/52995-1-20241327-132817-2024-tt-bnnptnt.pdf
   - Phần mẫu BB1.5: trang Công báo 11–15 (PDF trang 9–13), đặc biệt danh mục 10 nhóm, chỉ tiêu không đánh giá, lấy mẫu, ý kiến Đoàn/cơ sở và Mục VIII thẩm tra khắc phục.
   - Phần hướng dẫn BB1.5: trang Công báo 16–24 (PDF trang 14–22).
2. Bản dữ liệu văn bản Chính phủ: https://datafiles.chinhphu.vn/cpp/files/vbpq/2024/12/17-bnnptnt.signed.pdf
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026: https://vanban.chinhphu.vn/?docid=219564&pageid=27160
4. Các quy định chuyên ngành có liên quan về ATTP, thủy sản, nước, nước đá, môi trường, sức khỏe người lao động và quy chuẩn kỹ thuật tương ứng. Mỗi quy tắc cụ thể phải được người phụ trách pháp lý xác định điều khoản, hiệu lực, phạm vi đối tượng và thời điểm áp dụng; tài liệu này không tự suy đoán số hiệu văn bản.

## 3. Kiểm kê và ánh xạ 100 mã tiêu chí

| Nhóm | Nội dung nhóm theo mẫu | Mã tiêu chí nội bộ | Số mã | Nhận xét đối chiếu |
|---|---|---|---:|---|
| 1 | Địa điểm sản xuất | BB15-01-01..08 | 8 | 01–07 phân rã yêu cầu địa điểm/quy hoạch/bố trí/tách biệt; 08 là câu hỏi hỗ trợ vệ sinh/bảo trì, không tự chấm độc lập nếu không có căn cứ |
| 2 | Khu tiếp nhận, bốc dỡ, phân loại | BB15-02-01..08 | 8 | Khớp các yêu cầu nền/tường/mái, bồn rửa tay và kiểm soát động vật gây hại; 08 là câu hỏi kiểm soát luồng bổ trợ |
| 3 | Trang thiết bị, dụng cụ chứa đựng, xử lý thủy sản | BB15-03-01..08 | 8 | 01–07 ánh xạ yêu cầu vật liệu, bề mặt, vệ sinh, kho riêng/gần khu tiếp nhận, giá cách sàn 0,3 m; 08 là cảnh báo nguy cơ bổ trợ |
| 4 | Nước, nước đá phục vụ sản xuất | BB15-04-01..11 | 11 | Ánh xạ nguồn/chất lượng nước, cơ sở sản xuất nước đá, vận chuyển, máy xay, kho đá; cần phân biệt tiêu chí xác định nguồn và tiêu chí chất lượng |
| 5 | Phương tiện vận chuyển | BB15-05-01..07 | 7 | 01–04 phản ánh yêu cầu phương tiện chuyên dùng, duy trì lạnh, bề mặt tiếp xúc; 05–07 mở rộng kiểm soát vận hành, phải gắn căn cứ/phạm vi trước khi chấm |
| 6 | Dụng cụ, hóa chất làm vệ sinh, khử trùng | BB15-06-01..09 | 9 | Khớp phương tiện vệ sinh, khu tẩy rửa riêng, kho dụng cụ riêng, hóa chất kín/riêng/thoáng/có khóa/nhãn tiếng Việt; 08–09 cần kiểm soát phạm vi diễn giải |
| 7 | Kho bảo quản thủy sản | BB15-07-01..10 | 10 | Phân nhánh kho lạnh đông/kho mát; 01 và 06 là trường xác định khả năng áp dụng, không phải tiêu chí chấm; các yêu cầu kỹ thuật phải kiểm tra đúng hướng dẫn |
| 8 | Xử lý chất thải, phòng chống động vật gây hại | BB15-08-01..11 | 11 | Khớp chất thải rắn, mốc 4 giờ/lần, thùng chứa, cống rãnh, tách/xử lý nước thải, thiết bị phòng dịch hại; 09 và 11 phải phân biệt nghĩa vụ pháp lý với bằng chứng hỗ trợ |
| 9 | Vệ sinh cá nhân | BB15-09-01..10 | 10 | Khớp tập huấn/quản lý, khám sức khỏe theo quy định Bộ Y tế, bệnh truyền nhiễm, vị trí bồn rửa/xà phòng, bảo hộ; cần tách chủ thể và tránh trùng nhóm 2/10 |
| 10 | Duy trì điều kiện bảo đảm ATTP, lưu hồ sơ | BB15-10-01..18 | 18 | Khớp SSOP, người phụ trách, nhận thức nhân viên, tập huấn, kế hoạch vệ sinh, nhà vệ sinh, hồ sơ thủy sản qua cảng; 17–18 là trường dữ liệu/kiểm soát quản trị bổ trợ, không mặc nhiên là nghĩa vụ mới |

### 3.1. Đối chiếu nội dung theo từng nhóm

**Nhóm 1 — Địa điểm sản xuất**
- Hướng dẫn chính thức yêu cầu phù hợp quy hoạch địa phương, vị trí thuận tiện tiếp nhận/bốc dỡ/xử lý/bảo quản/vận chuyển; công trình bố trí hợp lý; khu bốc dỡ, xử lý, bảo quản và đường vận chuyển nguyên liệu phải tách biệt khu dịch vụ hậu cần khác.
- BB15-01-01..07 có thể truy về các thành phần này.
- BB15-01-08 (khả năng tiếp cận để vệ sinh/khử trùng/bảo trì) là câu hỏi hỗ trợ đánh giá, không thấy được nêu thành một yêu cầu độc lập trong đoạn hướng dẫn nhóm 1. Không tạo điểm không đạt riêng chỉ dựa mã này.

**Nhóm 2 — Khu tiếp nhận, bốc dỡ, phân loại**
- Hướng dẫn nêu nền, tường, mái che/trần bằng vật liệu phù hợp, chắc chắn; nền nhẵn, không ngấm nước, không trơn trượt, dễ vệ sinh/khử trùng, dễ thoát nước; bồn rửa tay hợp vệ sinh đặt gần khu tiếp nhận/bốc dỡ/phân loại/xử lý; hệ thống phòng chống động vật gây hại phù hợp, hiệu quả.
- BB15-02-01..07 là các phân rã có thể truy vết. BB15-02-08 về giao cắt luồng hàng/chất thải/hóa chất là kiểm tra nguy cơ bổ trợ, cần gắn với yêu cầu cụ thể về tách biệt và bằng chứng thực tế; không tạo thêm chuẩn độc lập.

**Nhóm 3 — Trang thiết bị, dụng cụ**
- Hướng dẫn yêu cầu thiết bị bốc dỡ/vận chuyển, khay/rổ/thùng, bề mặt tiếp xúc và dụng cụ xử lý bằng vật liệu bền, không độc, không ngấm nước, không gỉ/ăn mòn, dễ vệ sinh/khử trùng; dụng cụ bảo quản ở kho riêng gần nơi tiếp nhận; giá kê cách sàn ít nhất 0,3 m.
- BB15-03-01..07 bám các nội dung trên. BB15-03-08 là cảnh báo nguy cơ sử dụng sai mục đích/vật liệu; chỉ được kết luận vi phạm khi chỉ ra yêu cầu pháp lý/tiêu chí gốc tương ứng, không dựa vào nhận định chung.

**Nhóm 4 — Nước, nước đá**
- Hướng dẫn yêu cầu nước sử dụng trong cảng là nước sạch, có hồ sơ đánh giá chất lượng đáp ứng quy định Bộ Y tế và phù hợp nhu cầu sản xuất; nước đá sản xuất tại cơ sở đã được cấp giấy chứng nhận đủ điều kiện ATTP; phương tiện vận chuyển và thiết bị xay/nghiền có kết cấu thích hợp, dễ vệ sinh, vật liệu bền/không gỉ/không gây nhiễm độc; kho đá nhẵn, không gỉ, không thấm nước, cách nhiệt tốt, dễ vệ sinh và bố trí tránh lây nhiễm từ công nhân.
- BB15-04-01..03 cần thể hiện rõ mục đích dùng nước: rửa thủy sản, rửa bề mặt tiếp xúc, vệ sinh hay mục đích khác; không gom các mục đích có yêu cầu khác nhau thành một phép kiểm.
- BB15-04-04 phải kiểm tra chứng nhận cơ sở sản xuất nước đá đúng cơ sở, địa điểm, phạm vi và tình trạng hiệu lực. BB15-04-05 truy xuất lô là bằng chứng hỗ trợ; không tự biến thành nghĩa vụ dữ liệu độc lập nếu chưa có căn cứ.
- BB15-04-06..11 phải phân biệt nội dung đúng câu chữ hướng dẫn với các tiêu chí bảo trì/luồng người được bổ sung để kiểm soát rủi ro. Không đánh đồng hóa đơn mua đá với chứng minh chất lượng/điều kiện bảo quản.

**Nhóm 5 — Phương tiện vận chuyển**
- Hướng dẫn nêu thủy sản phải vận chuyển bằng phương tiện chuyên dùng, được thiết kế/trang bị để duy trì nhiệt độ lạnh cần thiết trong thời gian vận chuyển; bề mặt tiếp xúc phải nhẵn, phẳng, dễ vệ sinh và khử trùng.
- BB15-05-01..04 bám trực tiếp yêu cầu này.
- BB15-05-05 (vệ sinh trước/sau), 05-06 (không chở đồng thời hàng nguy cơ), 05-07 (nhật ký nhiệt độ) là các biện pháp kiểm soát hợp lý nhưng không được tự động coi là ba nghĩa vụ độc lập theo hướng dẫn BB1.5. Chỉ đánh giá khi có quy định/tiêu chuẩn/quy trình áp dụng cho đúng chủ thể, loại phương tiện và công đoạn; nếu không, hiển thị là câu hỏi xác minh/khuyến nghị.

**Nhóm 6 — Dụng cụ, hóa chất vệ sinh, khử trùng**
- Hướng dẫn yêu cầu đủ phương tiện vệ sinh/khử trùng; thiết bị khử trùng phù hợp dụng cụ/thiết bị; khu tẩy rửa bố trí riêng tránh nhiễm bẩn; kho riêng đựng thiết bị/dụng cụ vệ sinh; hóa chất trong thùng kín, bảo quản riêng tại kho thông thoáng có khóa, nhãn tiếng Việt ghi tên chất tẩy rửa/khử trùng.
- BB15-06-01..07 đối ứng các thành phần này.
- BB15-06-08 về hướng dẫn sử dụng/kiểm soát tồn dư và 06-09 về không đặt cạnh khu thủy sản là câu hỏi kiểm soát nguy cơ. Phải chỉ rõ quy định hóa chất, nhãn, hướng dẫn nhà sản xuất hoặc yêu cầu áp dụng trước khi kết luận không phù hợp; không tự đặt ngưỡng tồn dư hay khoảng cách.

**Nhóm 7 — Kho bảo quản thủy sản**
- Hướng dẫn quy định có điều kiện: nếu cảng có kho lạnh đông, kho phải cách nhiệt tốt, bền, nhẵn, không thấm nước/không gỉ, có nhiệt kế lắp đúng, máy lạnh đủ công suất và toàn bộ sản phẩm đạt -18°C hoặc thấp hơn. Kho mát chứa nguyên liệu phải vững chắc, bề mặt nhẵn/không thấm nước/dễ vệ sinh, thiết kế và bảo trì để không gây biến đổi ảnh hưởng ATTP/độ tươi.
- BB15-07-01 và 07-06 là trường phân nhánh xác định có/không có kho, không phải tiêu chí chấm điểm. Khi không có kho tương ứng, phải ghi lý do không đánh giá vào phần IV của mẫu và để công chức xác nhận.
- BB15-07-02..05 và 07-07..08 bám yêu cầu cấu trúc/vận hành. BB15-07-09..10 về phân lô/ghi điều kiện là kiểm soát hỗ trợ; chỉ chấm nếu có căn cứ cụ thể. Không lấy nhiệt độ cài đặt/bảng điều khiển làm bằng chứng duy nhất cho nhiệt độ toàn bộ sản phẩm.
- Không tự suy rộng -18°C sang kho mát, phương tiện vận chuyển, nước đá hoặc mọi sản phẩm/công đoạn khác.

**Nhóm 8 — Chất thải, nước thải, động vật gây hại**
- Hướng dẫn yêu cầu đủ dụng cụ thu gom; chất thải rắn được thu gom/vận chuyển ra khỏi cảng ít nhất 4 giờ/lần; thùng phế thải tại khu tiếp nhận/xử lý có nắp kín, vật liệu không ngấm nước/không gỉ/dễ vệ sinh và nhanh chóng đưa khỏi khu vực; cống rãnh thoát tốt/dễ vệ sinh/không tạo nơi ẩn náu; nước thải từ khu tiếp nhận/sơ chế/xử lý phải tách riêng và xử lý đúng quy định; lắp thiết bị phòng chống côn trùng/động vật gây hại hiệu quả.
- BB15-08-01..08 và 08-10 bám nội dung. BB15-08-09 phải xác định quy định môi trường áp dụng theo quy mô, loại nước thải, giấy phép/môi trường và thời điểm; không tự yêu cầu mọi cảng phải có cùng một loại hồ sơ/quan trắc nếu pháp luật không quy định.
- BB15-08-11 về nhật ký/hợp đồng xử lý là bằng chứng hỗ trợ, không thay thế quan sát hiện trạng và cũng không tự thân là nghĩa vụ độc lập nếu chưa có căn cứ.
- Mốc 4 giờ/lần có trong hướng dẫn mẫu, nhưng cần rà soát sự tương thích với văn bản/quy chuẩn chuyên ngành còn hiệu lực trước khi bật cảnh báo tự động.

**Nhóm 9 — Vệ sinh cá nhân**
- Hướng dẫn nêu cán bộ quản lý cảng cá phải được tập huấn kiến thức ATTP/vệ sinh cá nhân trước khi tiếp xúc thủy sản và khám sức khỏe định kỳ theo quy định Bộ Y tế; người có bệnh truyền nhiễm không được làm việc/tiếp xúc thủy sản; bố trí bồn rửa tay tại các vị trí được nêu, có xà phòng; người làm ở khu tiếp nhận/bốc dỡ/vận chuyển/kho được trang bị quần áo bảo hộ.
- BB15-09-01..09 có thể ánh xạ các yêu cầu trên nhưng phải phân biệt đúng nhóm người: cán bộ quản lý; người làm việc/tiếp xúc sản phẩm; người thuộc diện khám sức khỏe theo quy định Bộ Y tế. Không áp hồ sơ khám sức khỏe cho mọi người nếu chưa xác định đối tượng pháp lý.
- BB15-09-04..08 giao thoa với BB15-02-05..06 về bồn rửa tay. Nên dùng một bộ bằng chứng/quan sát gốc, gắn tham chiếu đến cả hai nhóm nhưng không tạo hai lỗi độc lập cho cùng một thiếu sót.
- BB15-09-10 về độ sạch/phù hợp/sử dụng đúng khu vực của bảo hộ là tiêu chí hỗ trợ; chỉ chấm độc lập khi có căn cứ rõ.

**Nhóm 10 — Duy trì điều kiện ATTP, lưu hồ sơ**
- Hướng dẫn yêu cầu cảng xây dựng SSOP phù hợp điều kiện/khả năng và phân công cán bộ kiểm soát hệ thống; có người chịu trách nhiệm chính ATTP; người làm việc nắm biện pháp phòng tránh nhiễm bẩn/hư hại thủy sản; cán bộ tiếp xúc thủy sản được tập huấn/đào tạo; có kế hoạch vệ sinh/khử trùng nêu tần suất phù hợp, chế độ giám sát và trách nhiệm; nhà vệ sinh hợp vệ sinh, đủ số lượng, có nước/xà phòng/giấy và được duy tu; có hồ sơ theo dõi thủy sản qua cảng dễ truy cập, sắp xếp theo chủ đề/quy trình/thời gian để truy xuất và đánh giá chất lượng.
- BB15-10-01..16 có thể ánh xạ các yêu cầu này. BB15-10-05 về tập huấn phải tách đối tượng với BB15-09-01: nhóm 9 là cán bộ quản lý theo câu chữ hướng dẫn; nhóm 10 là cán bộ tiếp xúc sản phẩm.
- BB15-10-10..12 về nhà vệ sinh phải được gắn đúng một nhóm chủ trì; không trùng với yêu cầu bồn rửa tay cạnh nhà vệ sinh thuộc nhóm 9.
- BB15-10-17 (liên kết các trường tàu/chuyến/thời điểm/loài/khối lượng/người giao nhận/lô) là mô hình dữ liệu đề xuất để thử truy xuất, không được biến mọi trường thành nghĩa vụ lưu trữ bắt buộc khi chưa đối chiếu quy định cụ thể.
- BB15-10-18 (quy trình sửa sai/đính chính/lịch sử thay đổi) là kiểm soát quản trị và tính toàn vẹn dữ liệu của hệ thống. Không phải tiêu chí pháp lý độc lập của cảng theo hướng dẫn BB1.5 nếu không có căn cứ khác.

## 4. Phát hiện kiểm toán BB15-AUD-01..14

| Mã | Phát hiện | Rủi ro nếu không xử lý | Hướng xử lý |
|---|---|---|---|
| BB15-AUD-01 | Phạm vi mẫu là cảng cá có giấy phép đăng ký kinh doanh; đặc tả đã nêu nhưng trường định danh đang có cả giấy phép cảng cá/giấy tờ tư cách cảng mà chưa tách căn cứ pháp lý | Nhầm giấy phép hoạt động cảng cá với đăng ký kinh doanh hoặc suy ra đối tượng | Tách trường giấy phép đăng ký kinh doanh, giấy phép cảng cá, quyết định giao quản lý/vận hành; người có thẩm quyền xác minh quan hệ |
| BB15-AUD-02 | BB15-01-08 bổ sung khả năng tiếp cận vệ sinh/bảo trì không thấy thành yêu cầu độc lập trong hướng dẫn nhóm 1 | Tạo nghĩa vụ mới hoặc điểm không đạt không có căn cứ | Chuyển thành câu hỏi hỗ trợ/khuyến nghị; chỉ chấm khi có căn cứ khác |
| BB15-AUD-03 | BB15-02-08, 03-08 mở rộng kiểm soát luồng và dụng cụ dùng sai mục đích | Diễn giải rộng thành tiêu chí bắt buộc mới | Gắn với yêu cầu gốc về tách biệt, vật liệu, nguy cơ; không chấm độc lập khi thiếu căn cứ |
| BB15-AUD-04 | Nhóm 4 có 11 tiêu chí, trong đó truy xuất lô nước đá và bảo trì/kiểm soát thao tác có phần vượt câu chữ trực tiếp | Chuyển công cụ chứng minh thành nghĩa vụ độc lập | Phân lớp: yêu cầu gốc / bằng chứng hỗ trợ / kiểm soát nội bộ; không biến hóa đơn hoặc trường lô thành điều kiện tự phát |
| BB15-AUD-05 | Nhóm 5 có các tiêu chí vệ sinh trước/sau, hàng hóa đồng vận chuyển và nhật ký nhiệt độ vượt yêu cầu trực tiếp của hướng dẫn BB1.5 | Tự tạo nghĩa vụ ghi chép/thiết bị hoặc ngưỡng | Đưa thành câu hỏi nguy cơ; chỉ bật chấm khi có QCVN/quy định/quy trình áp dụng được xác định |
| BB15-AUD-06 | Nhóm 6 có nội dung tồn dư hóa chất và khoảng cách/khu vực lưu hóa chất được diễn giải rộng | AI tự đặt ngưỡng tồn dư/khoảng cách | Không đặt ngưỡng/khoảng cách; viện dẫn nhãn, quy định hóa chất và điều khoản cụ thể |
| BB15-AUD-07 | BB15-07-01 và 07-06 là câu hỏi xác định có kho, không phải tiêu chí chất lượng | Chấm “không đạt” chỉ vì cảng không có kho lạnh đông/kho mát | Đánh dấu trường điều kiện; nếu không có thì ghi chỉ tiêu không đánh giá và lý do theo Mục IV mẫu |
| BB15-AUD-08 | BB15-07-09..10 thêm yêu cầu phân lô/ghi điều kiện bảo quản chi tiết | Tạo nghĩa vụ ngoài câu chữ mẫu | Dùng làm kiểm tra truy xuất/risk prompt; chấm khi có căn cứ chuyên ngành cụ thể |
| BB15-AUD-09 | Các mốc 0,3 m, 4 giờ/lần và -18°C là thông số được ghi trong hướng dẫn BB1.5 | Áp dụng sai đối tượng, sai phép đo hoặc dùng bản mẫu mà không rà soát quy định mới | Giữ nguyên văn mẫu; trước cấu hình phải xác minh hiệu lực, sản phẩm/phạm vi, phương pháp đo và căn cứ chuyên ngành; không tự sửa ngưỡng |
| BB15-AUD-10 | Nhóm 2 và nhóm 9 cùng có bồn rửa tay; nhóm 9 và nhóm 10 có yêu cầu tập huấn với đối tượng khác nhau; nhóm 9/10 có giao thoa khu vệ sinh | Chấm trùng, hoặc áp sai nghĩa vụ cho nhóm người | Tạo một bằng chứng gốc, ánh xạ nhiều tiêu chí; phân định cán bộ quản lý và cán bộ tiếp xúc thủy sản; quy định nhóm chủ trì |
| BB15-AUD-11 | BB15-09-02/03 có thể mở rộng khám sức khỏe và loại trừ bệnh truyền nhiễm sang toàn bộ lao động | Thu thập dữ liệu sức khỏe quá mức hoặc đặt nghĩa vụ sai đối tượng | Chỉ xử lý theo đối tượng, loại bệnh và quy định Bộ Y tế hiện hành; giới hạn quyền truy cập dữ liệu nhạy cảm |
| BB15-AUD-12 | BB15-10-17/18 đưa mô hình trường dữ liệu truy xuất và nhật ký sửa sai thành tiêu chí | Tạo yêu cầu lưu dữ liệu mới không có căn cứ | Đưa trường chi tiết vào gợi ý thử truy xuất; lưu lịch sử chỉnh sửa như kiểm soát hệ thống, không chấm ATTP độc lập |
| BB15-AUD-13 | Đầu ra đặc tả chưa ánh xạ đủ phần hành chính của mẫu: thông tin chung, chỉ tiêu không đánh giá/lý do, lấy mẫu/chỉ định phân tích, ý kiến Đoàn/cơ sở, Mục VIII khắc phục | Bản xuất không tương thích mẫu chính thức hoặc bỏ sót quyết định nghiệp vụ của Đoàn | Bổ sung bản đồ trường biểu mẫu và bước xác nhận thủ công; AI chỉ điền dự thảo, không quyết định lấy mẫu/kết luận |
| BB15-AUD-14 | Phạm vi địa phương Phú Thọ chưa được chứng minh có cảng cá thuộc phạm vi thẩm quyền trực tiếp | Kích hoạt quy trình không có đối tượng hoặc sai thẩm quyền | Giữ BB1.5 trong danh mục mẫu toàn quốc; không bật quy trình địa phương nếu chưa xác minh đối tượng, phân cấp và nhiệm vụ |

## 5. Kiểm thử bổ sung BB15-X01..X24

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB15-X01 | Có tên cảng cá nhưng chưa có giấy phép đăng ký kinh doanh theo phạm vi ghi trên mẫu | Dừng xác định phạm vi; không tự chọn BB1.5 |
| BB15-X02 | Có giấy phép cảng cá nhưng chủ thể đăng ký kinh doanh/đơn vị vận hành khác nhau | Tách các chủ thể và giấy tờ; yêu cầu công chức xác minh |
| BB15-X03 | Một số khu dịch vụ hậu cần không thuộc khu vực thẩm định | Không đưa vào phạm vi đánh giá ATTP cảng; lưu lý do giới hạn phạm vi |
| BB15-X04 | Tiêu chí 01-08 không có căn cứ pháp lý độc lập | Hiển thị câu hỏi hỗ trợ/khuyến nghị, không sinh lỗi không phù hợp |
| BB15-X05 | Bồn rửa tay cùng một vị trí được tham chiếu nhóm 2 và nhóm 9 | Tái sử dụng cùng bằng chứng; không nhân đôi lỗi |
| BB15-X06 | Cảng không có kho lạnh đông | 07-01 là trường phân nhánh; ghi chỉ tiêu liên quan không đánh giá và lý do |
| BB15-X07 | Cảng không có kho mát | 07-06 là trường phân nhánh; không coi việc không có kho là không đạt |
| BB15-X08 | Kho lạnh đông có nhiệt độ cài đặt -18°C nhưng không có phép đo sản phẩm | Chưa đủ bằng chứng về nhiệt độ toàn bộ sản phẩm |
| BB15-X09 | Kho mát được đánh giá bằng ngưỡng -18°C | Từ chối áp ngưỡng sai loại kho |
| BB15-X10 | Nhật ký vận chuyển không ghi nhiệt độ nhưng chưa xác định quy định yêu cầu nhật ký | Cần xác minh; không tự tạo vi phạm |
| BB15-X11 | Xe chuyên dùng có dùng cho nhiều chuyến, có vệ sinh nhưng không có nhật ký riêng | Đánh giá bằng chứng thực tế/quy trình; không tự kết luận thiếu nhật ký là vi phạm |
| BB15-X12 | Hóa chất có nhãn nhưng không có ngưỡng tồn dư trong căn cứ | Không tự đặt ngưỡng; chuyển người phụ trách pháp lý/chuyên môn |
| BB15-X13 | Cảng có hồ sơ nước nhưng chỉ tiêu/chu kỳ không rõ căn cứ hiện hành | Chưa đủ bằng chứng; xác định mục đích dùng và quy chuẩn tương ứng |
| BB15-X14 | Nước đá có hóa đơn nhưng giấy chứng nhận nhà sản xuất không đúng địa điểm | Cảnh báo sai phạm vi chứng nhận; yêu cầu xác minh nhà sản xuất thực tế |
| BB15-X15 | Nhật ký thu gom ghi 4 giờ/lần nhưng quan sát có chất thải tồn đọng | Mâu thuẫn hồ sơ/thực tế; lưu bằng chứng tại thời điểm kiểm tra |
| BB15-X16 | Cảng thuê đơn vị thu gom, xử lý chất thải | Phân định trách nhiệm cảng/nhà thầu; không mặc định thuê ngoài loại trừ trách nhiệm kiểm soát |
| BB15-X17 | Hệ thống nước thải chung với khu khác | Truy vết tuyến, xác định có đáp ứng yêu cầu tách riêng và quy định môi trường; không suy đoán từ sơ đồ |
| BB15-X18 | Có thiết bị diệt côn trùng nhưng bố trí không hiệu quả | Ghi nhận vị trí, dấu vết và hoạt động; không coi chỉ có thiết bị là đủ |
| BB15-X19 | Người làm việc không thuộc nhóm quản lý cảng, chưa rõ thuộc diện khám sức khỏe | Không yêu cầu hồ sơ y tế trước khi xác định đối tượng pháp lý |
| BB15-X20 | Cán bộ quản lý và người trực tiếp tiếp xúc sản phẩm là hai nhóm khác nhau | Áp đúng yêu cầu tập huấn tương ứng nhóm 9/10, không chấm trùng |
| BB15-X21 | Cảng có SSOP nhưng chưa có bằng chứng thực hiện | Phân biệt tài liệu trên hồ sơ với thực tế thực hiện; yêu cầu Đoàn xác minh |
| BB15-X22 | Hồ sơ thủy sản có truy xuất nhưng không lưu trường dữ liệu mà hệ thống đề xuất | Không tự kết luận vi phạm; kiểm tra khả năng truy xuất theo nghĩa vụ pháp lý thực tế |
| BB15-X23 | Không đánh giá một nhóm/tiêu chí do không có hạng mục tương ứng | Bắt buộc ghi rõ lý do không đánh giá theo Mục IV; không tự bỏ khỏi mẫu |
| BB15-X24 | Đoàn quyết định lấy mẫu hoặc thẩm tra khắc phục | AI chỉ hỗ trợ nhập thông tin và dự thảo; quyết định, chỉ tiêu phân tích, đánh giá khắc phục do người có thẩm quyền xác nhận |

## 6. Ánh xạ cấu trúc biểu mẫu BB1.5 — các phần còn phải bổ sung

| Phần mẫu | Nội dung chính thức | Yêu cầu đối với công chức điện tử |
|---|---|---|
| I | Thông tin chung: tên, địa chỉ, liên hệ, đăng ký kinh doanh, ngày thẩm định, đoàn, đại diện | Tạo trường dữ liệu có nguồn; phân biệt giấy đăng ký kinh doanh với giấy phép cảng cá |
| II | Kết quả thẩm định hồ sơ hành chính/pháp lý | Không đồng nhất các trường kiểm tra trong biên bản với thành phần hồ sơ TTHC phải nộp |
| III | Kết quả thẩm định 10 nhóm; có cột không đánh giá | Giữ nguyên 10 nhóm; trạng thái không đánh giá phải kèm lý do |
| IV | Chỉ tiêu không đánh giá và lý do | Bắt buộc ghi mã/nhóm, nội dung và lý do; không âm thầm bỏ qua |
| V | Lấy mẫu (nếu có), thông tin mẫu và chỉ định chỉ tiêu phân tích | Chỉ người/Đoàn có thẩm quyền quyết định; AI không đề xuất kết quả như quyết định |
| VI | Ý kiến Đoàn: nhận xét, đề xuất phân loại, nội dung/thời hạn khắc phục | AI lập dự thảo; người có trách nhiệm xác nhận kết luận, khả năng khắc phục và thời hạn |
| VII | Ý kiến đại diện cơ sở | Bảo toàn ý kiến; không tự tóm lược làm mất nội dung phản hồi |
| VIII | Thẩm tra báo cáo khắc phục trong trường hợp áp dụng | Chỉ mở khi có nội dung có thể khắc phục và có báo cáo; ghi nhận bằng chứng, đánh giá của Đoàn |

## 7. Ma trận quyết định cho các tiêu chí bổ trợ

Mỗi mã tiêu chí cần có một trường phân loại:
- **YÊU CẦU GỐC:** câu chữ trực tiếp của mẫu/hướng dẫn hoặc căn cứ quy phạm cụ thể đã xác minh.
- **PHÂN RÃ THAO TÁC:** chia một yêu cầu gốc thành bước kiểm tra/bằng chứng; không làm tăng nghĩa vụ.
- **BẰNG CHỨNG HỖ TRỢ:** dữ liệu dùng để chứng minh yêu cầu gốc; không tự chấm độc lập.
- **CÂU HỎI NGUY CƠ/KHUYẾN NGHỊ:** hỗ trợ Đoàn đánh giá; không được sinh lỗi không phù hợp nếu chưa có căn cứ.
- **TRƯỜNG ĐIỀU KIỆN/ROUTER:** xác định có hạng mục để áp dụng hay không; không phải điểm chấm.

Tối thiểu cần gắn nhãn:
- Trường router: BB15-07-01, BB15-07-06.
- Câu hỏi bổ trợ/không chấm độc lập khi chưa có căn cứ: BB15-01-08, 02-08, 03-08, 04-05, 05-05..07, 06-08..09, 07-09..10, 08-11, 09-10, 10-17..18.
- Các mã khác vẫn phải rà soát câu chữ và nguồn pháp lý trước khi khóa; việc không nằm trong danh sách trên không đồng nghĩa tự động được phép chấm.

## 8. Các việc phải hoàn tất trước khi khóa cấu hình

1. Đối chiếu toàn văn VBHN 88/2026/VBHN-TT-BNNMT và văn bản sửa đổi sau ngày ban hành; xác định phần nào sửa đổi mẫu BB1.5/hướng dẫn.
2. Xác minh pháp luật hiện hành về cảng cá, giấy phép đăng ký kinh doanh, giấy phép cảng cá, phân loại cảng, chủ thể quản lý/vận hành và thẩm quyền thẩm định ATTP.
3. Xác minh các thông số 0,3 m, 4 giờ/lần, -18°C và phương pháp đo; không thay đổi số trong mẫu, không bật quy tắc nếu chưa xác minh căn cứ và cách đo.
4. Xác định quy chuẩn nước sạch/nước đá theo mục đích sử dụng, nguồn cấp, chỉ tiêu, tần suất và thời điểm.
5. Xác minh yêu cầu phương tiện chuyên dùng, duy trì nhiệt độ lạnh theo loại thủy sản/công đoạn; không tự đặt ngưỡng chung.
6. Xác minh quy định môi trường cho chất thải/nước thải theo loại hình, quy mô và giấy phép môi trường của cơ sở.
7. Xác minh đối tượng, nội dung và chế độ tập huấn/khám sức khỏe theo quy định Bộ Y tế hiện hành; giới hạn thu thập dữ liệu sức khỏe nhạy cảm.
8. Bổ sung ánh xạ đầy đủ các phần I–VIII của mẫu và cơ chế lưu lý do không đánh giá.
9. Phân lớp 100 mã thành yêu cầu gốc/phân rã/bằng chứng hỗ trợ/câu hỏi nguy cơ/router; thiết lập quy tắc chống chấm trùng.
10. Chuyên gia cảng cá/thủy sản và người phụ trách pháp lý xác nhận bằng văn bản trước khi đưa vào cấu hình chạy thật.
11. Chạy lại bộ 40 test gốc và 24 test bổ sung trên dữ liệu giả lập; chỉ công chức/Đoàn xác nhận kết quả đánh giá chính thức.

## 9. Kết luận

Crosswalk BB1.5 đã xác nhận cấu trúc 10 nhóm và ánh xạ toàn bộ 100 mã tiêu chí theo nhóm. Tuy nhiên, độ chi tiết của 100 mã không đồng nghĩa 100 nghĩa vụ pháp lý độc lập. Các tiêu chí bổ trợ, trường router, bằng chứng hỗ trợ và yêu cầu pháp lý phải được phân loại riêng. Các điểm cần ưu tiên sửa là: tránh chấm trùng nhóm 2/9/10; không biến trường “có kho” thành điểm chấm; không tự tạo nghĩa vụ nhật ký/định dạng dữ liệu/ngưỡng; bổ sung đầy đủ phần IV, V, VI, VII, VIII của mẫu; xác minh căn cứ và thẩm quyền trước khi bật.

**Đây là kết quả kiểm toán tài liệu vòng 1, không phải phê duyệt pháp lý, không phải cấu hình vận hành và không phải kết luận về một cảng cá cụ thể.**
