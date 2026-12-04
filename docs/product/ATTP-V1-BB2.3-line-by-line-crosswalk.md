# ĐỐI CHIẾU TỪNG DÒNG BIỂU MẪU VÀ KIỂM TOÁN TIÊU CHÍ — BB2.3 KHO LẠNH BẢO QUẢN THỰC PHẨM NÔNG, LÂM, THỦY SẢN

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 02/12/2026
- Bộ tiêu chí nguồn đã hiệu chỉnh: `docs/product/ATTP-V1-BB2.3-programmable-criteria.md`
- SHA nguồn: `13e8083c6c1899a338028cccf88f507c3b1ad5da`
- Nguồn biểu mẫu/hướng dẫn: TT17/2024/TT-BNNPTNT, Phụ lục II, BB2.3; Công báo số 1327+1328 và 1329+1330 ngày 12/12/2024.
- Trạng thái: kiểm toán nghiệp vụ/pháp lý vòng 1; chưa phê duyệt cấu hình chạy thật.

## 1. Kết luận điều hành

Kiểm tra nhánh review cho thấy **chưa có** tài liệu đối chiếu `ATTP-V1-BB2.3-line-by-line-crosswalk.md`, trong khi bộ tiêu chí lập trình BB2.3 đã có. Đã giữ lại bộ tiêu chí hiện hữu, kiểm đếm trực tiếp và hiệu chỉnh 10 câu tiêu chí để bám sát yêu cầu rõ ràng của mẫu/hướng dẫn; sau đó đối chiếu **137/137 mã**.

- 10 nhóm chính thức, phân bổ mã: 12 / 10 / 13 / 8 / 18 / 10 / 28 / 10 / 12 / 16.
- 137 mã tiêu chí nguyên tử duy nhất.
- 80 kiểm thử gốc BB23-T01..T80.
- 24 SOP gốc SOP23-01..SOP23-24.
- 18 phát hiện BB23-AUD-01..18.
- 36 kiểm thử bổ sung BB23-X01..X36.

137 mã là phân rã nghiệp vụ, không phải 137 nghĩa vụ pháp lý độc lập. Từng tiêu chí phải được phân lớp yêu cầu trực tiếp, nhánh có điều kiện, bằng chứng hỗ trợ, định tuyến hoặc kiểm soát rủi ro. Không chấm điểm độc lập các tiêu chí bổ trợ nếu mẫu/hướng dẫn không quy định.

**Kết luận:** BB2.3 đạt cấu trúc 10 nhóm và đã được đối chiếu vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật**. Hai vấn đề trọng yếu cần đặc biệt xử lý là yêu cầu “nhiệt kế tự ghi” thể hiện trong mẫu nhóm 7 và sai khác câu chữ “người tiếp xúc với thủy sản” trong nhóm 9; cùng với việc khóa các thông số định lượng và căn cứ chuyên ngành hiện hành.

## 2. Căn cứ và phạm vi đối chiếu

1. **TT17/2024/TT-BNNPTNT**, Phụ lục II, mẫu BB2.3 và hướng dẫn:
   - Công báo số 1327+1328: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52995?format=pdf
   - Công báo số 1329+1330: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52998?format=pdf
   - Văn bản trên Cổng Chính phủ: https://vanban.chinhphu.vn/?classid=1&docid=212116&pageid=27160&typegroupid=6
2. **VBHN 88/2026/VBHN-TT-BNNMT ngày 21/09/2026**:
   - https://vanban.chinhphu.vn/?classid=0&docid=219564&pageid=27160
   - Dùng để xác định đối tượng chứng nhận/kiểm tra, trường hợp loại trừ, thẩm quyền và quy trình. Cần rà soát văn bản sửa đổi có hiệu lực tại ngày tiếp nhận/thẩm định.
3. **TT22/2026/TT-BNNMT và QĐ1908/QĐ-BNNMT ngày 25/05/2026**:
   - TTHC 2.001827 hiện phải theo danh mục thành phần hồ sơ đã được sửa đổi/công bố; không lấy các trường Phần II mẫu BB2.3 năm 2024 thành yêu cầu nộp thêm.
   - TT22: https://qldd.mae.gov.vn/noidung/Lists/VBQPPL/Attachments/207/22-2026-TT-BNNMT.pdf
4. **Luật ATTP 55/2010/QH12**, Nghị định 15/2018/NĐ-CP và văn bản sửa đổi, bổ sung còn hiệu lực.
5. Quy định hiện hành về thiết bị áp lực, kiểm định/hiệu chuẩn, môi chất lạnh, hóa chất, an toàn lao động, môi trường, bảo quản/vận chuyển theo từng mặt hàng.
6. QCVN/TCVN và quy định chuyên ngành theo loại sản phẩm, trạng thái sản phẩm, chế độ nhiệt, điều kiện vận chuyển và thị trường xuất khẩu (nếu có).

## 3. Kiểm kê 10 nhóm và 137 mã

| Nhóm | Tên nhóm trong mẫu BB2.3 | Số mã |
|---|---|---:|
| 1 | Địa điểm và bố trí mặt bằng | 12 |
| 2 | Phòng đệm, khu vực bốc dỡ hàng | 10 |
| 3 | Tường, trần, nền | 13 |
| 4 | Cửa kho lạnh, cửa phòng đệm | 8 |
| 5 | Thiết bị, phương tiện bốc dỡ, bảo quản, vận chuyển | 18 |
| 6 | Vệ sinh cá nhân | 10 |
| 7 | Bảo quản sản phẩm trong kho lạnh | 28 |
| 8 | Dụng cụ làm vệ sinh, chất tẩy rửa, khử trùng | 10 |
| 9 | Điều kiện thực hiện quản lý chất lượng | 12 |
| 10 | Thực hiện chương trình quản lý chất lượng | 16 |
| **Tổng** | **10 nhóm** | **137** |

## 4. Đối chiếu từng mã tiêu chí


### Nhóm 1 — Địa điểm và bố trí mặt bằng

**Đối ứng chính thức:** Mẫu BB2.3 nhóm 1 và hướng dẫn 1.1–1.3: không bị nguồn ô nhiễm bên ngoài/từ khu vực khác tác động; đủ nước sạch và điện; không đọng/ngập; thuận tiện tiếp nhận, bốc dỡ, bảo quản, vận chuyển và vệ sinh. Phương pháp: khảo sát thực tế, phỏng vấn.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-01-01 | Vị trí kho có bị tác động bởi nguồn lây nhiễm từ môi trường xung quanh không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu kho không bị tác động từ nguồn lây nhiễm bên ngoài. Bằng chứng phải xác định nguồn, đường truyền và khu vực bị ảnh hưởng; không tự đặt bán kính/khoảng cách. |
| BB23-01-02 | Khu vực kho có bị lây nhiễm từ phòng máy, khu chứa xăng dầu, nhà vệ sinh hoặc khu vực khác không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu không lây nhiễm từ phòng máy, khu xăng dầu, nhà vệ sinh và khu vực khác; phải đối chiếu cả sơ đồ và hiện trạng. |
| BB23-01-03 | Có đủ nguồn nước sạch cho hoạt động và vệ sinh theo mục đích sử dụng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Hướng dẫn yêu cầu đủ nguồn nước sạch phục vụ hoạt động và vệ sinh. Không tự áp một QCVN duy nhất; xác định mục đích sử dụng cụ thể. |
| BB23-01-04 | Có nguồn điện đủ cho công suất vận hành kho và hệ thống phụ trợ không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Hướng dẫn yêu cầu đủ nguồn điện; công suất và khả năng đáp ứng đánh giá theo tải kho thực tế. |
| BB23-01-05 | Có phương án duy trì an toàn sản phẩm khi mất điện/sự cố nguồn điện không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Phương án máy phát/UPS là kiểm soát dự phòng hợp lý nhưng hướng dẫn không nêu như một tiêu chí độc lập. Chỉ ghi nhận rủi ro, không tự chấm không đạt nếu thiếu phương án. |
| BB23-01-06 | Khu vực có bị đọng nước/ngập khi mưa lớn hoặc điều kiện thủy triều (nếu liên quan) không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn nêu không đọng/ngập khi mưa hoặc thủy triều. Nhánh thủy triều chỉ bật khi vị trí kho có liên quan. |
| BB23-01-07 | Mặt bằng có thuận tiện tiếp nhận, bốc dỡ và vận chuyển sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu mặt bằng thuận tiện tiếp nhận, bốc dỡ, vận chuyển sản phẩm. |
| BB23-01-08 | Mặt bằng có thuận tiện làm vệ sinh và khử trùng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu mặt bằng thuận tiện làm vệ sinh và khử trùng. |
| BB23-01-09 | Khu tiếp nhận/bốc dỡ có được ngăn cách phù hợp với phòng máy, nhà vệ sinh, khu chứa nhiên liệu không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu ngăn cách khu tiếp nhận/bốc dỡ/vận chuyển với phòng máy, nhà vệ sinh, nơi chứa xăng dầu. |
| BB23-01-10 | Luồng hàng vào/ra có hạn chế nhiễm bẩn, lẫn lộn và giao cắt không cần thiết không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Luồng vào/ra là phân rã vận hành; không tự thêm yêu cầu tuyến một chiều cứng nếu mẫu không nêu. Chấm theo nguy cơ nhiễm bẩn và thuận tiện vận hành. |
| BB23-01-11 | Có khu vực riêng/biện pháp kiểm soát hàng chờ kiểm tra, hàng không phù hợp và hàng thu hồi không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Khu hàng chờ/không phù hợp/thu hồi là kiểm soát hỗ trợ. Không phải một hạng mục xây dựng bắt buộc riêng nếu có biện pháp kiểm soát tương đương được chấp nhận. |
| BB23-01-12 | Phạm vi kho, ranh giới vận hành và khu vực phụ trợ có xác định rõ không? | ĐỊNH TUYẾN/PHẠM VI | Định danh ranh giới phục vụ xác định phạm vi cơ sở, không phải một tiêu chí ATTP độc lập. |

### Nhóm 2 — Phòng đệm, khu vực bốc dỡ hàng

**Đối ứng chính thức:** Mẫu nhóm 2 và hướng dẫn 2.1–2.3: phòng đệm, thiết kế/cấu tạo hạn chế khí nóng, hơi nước xâm nhập và dao động nhiệt khi bốc dỡ; chiều rộng phù hợp diện tích kho. Không có kích thước cố định.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-02-01 | Có phòng đệm được thiết kế, cấu tạo phù hợp với kho không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Mẫu BB2.3 nêu có phòng đệm. Không tự chấp nhận “giải pháp tương đương” như miễn trừ; nếu cơ sở không có phòng đệm, ghi nhận và trình Đoàn/công chức xem xét theo mẫu. |
| BB23-02-02 | Thiết kế/cấu tạo phòng đệm có hạn chế khí nóng và hơi ẩm xâm nhập kho không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng trực tiếp yêu cầu thiết kế/cấu tạo ngăn/hạn chế khí nóng và hơi nước xâm nhập, hạn chế dao động nhiệt. |
| BB23-02-03 | Chiều rộng phòng đệm có phù hợp diện tích và luồng vận hành kho không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn yêu cầu chiều rộng tối thiểu phù hợp diện tích kho; không có số đo cố định, không tự đặt kích thước tối thiểu. |
| BB23-02-04 | Khu vực bốc dỡ có đủ diện tích và thiết kế hạn chế dao động nhiệt khi mở cửa không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Phân rã vùng bốc dỡ; đối chiếu thiết kế phòng đệm và dao động nhiệt khi thao tác. |
| BB23-02-05 | Có biện pháp hạn chế đồng thời mở cửa kho và cửa ngoài gây thất thoát lạnh không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Kiểm soát đồng thời mở cửa là biện pháp vận hành bổ trợ; không biến thành yêu cầu bắt buộc phải có interlock tự động. |
| BB23-02-06 | Mái che/cửa che có bảo vệ hàng khỏi mưa, nắng, bụi và tác nhân bên ngoài không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Mái che/cửa che không được nêu thành một tiêu chí độc lập trong hướng dẫn; đánh giá như bằng chứng giảm nguy cơ mưa/nắng/bụi. |
| BB23-02-07 | Luồng xe, người, pallet và hàng hóa có an toàn, không gây nhiễm bẩn không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Đánh giá an toàn luồng xe/người/pallet theo hiện trạng; không tự thêm yêu cầu phải có làn xe riêng. |
| BB23-02-08 | Có quy trình giới hạn thời gian mở cửa/bốc dỡ phù hợp với điều kiện kho và sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Không có thời gian mở cửa tối đa được ấn định trong hướng dẫn; cơ sở có thể đặt SOP phù hợp, không hardcode số phút. |
| BB23-02-09 | Có thiết bị/biện pháp theo dõi điều kiện khu vực đệm khi cần không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Thiết bị đo nhiệt/ẩm khu đệm là biện pháp hỗ trợ; không tự yêu cầu cảm biến riêng nếu không có căn cứ. |
| BB23-02-10 | Khu vực đệm có được vệ sinh, bảo trì và kiểm soát côn trùng không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Vệ sinh và bảo trì phòng đệm là phần thực hiện chương trình chất lượng; không chấm trùng với nhóm 8/10. |

### Nhóm 3 — Tường, trần, nền

**Đối ứng chính thức:** Mẫu nhóm 3 và hướng dẫn 3.1–3.3: tường/trần vật liệu bền, không độc/gỉ/ăn mòn/ngấm nước, cách nhiệt, màu sáng, dễ vệ sinh; nền phẳng, chịu tải, không trơn, thoát nước khi xả băng; 200 lux trong kho, 220 lux tại phòng đệm/phòng bao gói lại; đèn có chụp bảo vệ.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-03-01 | Tường kho được làm bằng vật liệu phù hợp, bền, không độc, không gỉ, không ăn mòn, không ngấm nước không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu vật liệu tường bền, không độc, không gỉ, không ăn mòn, không ngấm nước, cách nhiệt tốt. |
| BB23-03-02 | Tường có bề mặt nhẵn, màu sáng và dễ vệ sinh/khử trùng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu bề mặt nhẵn, màu sáng, dễ vệ sinh/khử trùng. |
| BB23-03-03 | Kết cấu tường có cách nhiệt và bảo trì tốt không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Cách nhiệt và bảo trì cần bằng chứng thiết kế/hiện trạng; không tự đặt hệ số truyền nhiệt. |
| BB23-03-04 | Trần kho có vật liệu phù hợp, bền, không độc, không gỉ và không ngấm nước không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu vật liệu trần phù hợp, bền, không độc, không gỉ, không ngấm nước. |
| BB23-03-05 | Trần có bề mặt dễ vệ sinh, khử trùng, không bong tróc hoặc tạo dị vật không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Bong tróc/dị vật là phân rã nguy cơ từ yêu cầu vệ sinh, vật liệu và bảo trì. |
| BB23-03-06 | Nền có phẳng, chịu tải trọng, không trơn trượt và làm bằng vật liệu phù hợp không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu nền phẳng, chịu tải, không trơn trượt, vật liệu phù hợp. |
| BB23-03-07 | Nền có thoát hết nước khi xả băng/vệ sinh không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu thoát hết nước ra ngoài khi xả băng. |
| BB23-03-08 | Nền, tường, trần có được bảo trì, không nứt vỡ, đọng nước hoặc hư hỏng gây nhiễm bẩn không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Bảo trì/hư hỏng là bằng chứng hỗ trợ cho yêu cầu vật liệu, vệ sinh, không gây nhiễm bẩn; không chấm trùng. |
| BB23-03-09 | Hệ thống chiếu sáng có đủ cho hoạt động xếp dỡ, vận chuyển và thao tác không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu đủ sáng cho thao tác xếp dỡ/vận chuyển. |
| BB23-03-10 | Cường độ chiếu sáng trong kho có đạt 200 lux theo hướng dẫn BB2.3 không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn nêu trực tiếp 200 lux trong kho; phải đo tại vị trí đại diện, ghi thiết bị, hiệu chuẩn, thời điểm và phương pháp. |
| BB23-03-11 | Cường độ chiếu sáng tại phòng đệm và phòng bao gói lại có đạt 220 lux theo hướng dẫn BB2.3 không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn nêu trực tiếp 220 lux tại phòng đệm và phòng bao gói lại; chỉ đo khu vực thực tế có tồn tại. |
| BB23-03-12 | Đèn tại kho, phòng đệm, phòng bao gói lại có chụp bảo vệ/an toàn phù hợp không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu đèn an toàn, có chụp bảo vệ ở vị trí phù hợp. |
| BB23-03-13 | Hệ thống chiếu sáng có được bảo trì và vệ sinh không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Nhật ký vệ sinh/bảo trì là bằng chứng hỗ trợ, không thay kiểm tra hiện trạng. |

### Nhóm 4 — Cửa kho lạnh, cửa phòng đệm

**Đối ứng chính thức:** Mẫu nhóm 4 và hướng dẫn 4.1–4.3: cửa/màng che vật liệu bền, không độc/gỉ/ngấm nước, cách nhiệt; bề mặt nhẵn, dễ vệ sinh/khử trùng; khi đóng phải kín.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-04-01 | Cửa được làm bằng vật liệu bền, phù hợp, không độc, không gỉ và không ngấm nước không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu cửa/màng che làm bằng vật liệu bền, không độc, không gỉ, không ngấm nước, cách nhiệt tốt. |
| BB23-04-02 | Cửa có khả năng cách nhiệt phù hợp không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Cách nhiệt phải được đánh giá theo tính năng thực tế; không tự đặt trị số kỹ thuật không có trong căn cứ. |
| BB23-04-03 | Bề mặt cửa có nhẵn, dễ vệ sinh và khử trùng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu bề mặt nhẵn, dễ vệ sinh/khử trùng. |
| BB23-04-04 | Cửa đóng có kín, hạn chế thất thoát lạnh và xâm nhập tác nhân bên ngoài không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu cửa đóng phải kín. |
| BB23-04-05 | Màng che/tấm chắn (nếu có) có vật liệu phù hợp và được duy trì sạch không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Màng che/tấm chắn chỉ áp dụng khi có; không bắt buộc mọi cửa phải lắp màng. |
| BB23-04-06 | Cửa, gioăng, bản lề, cơ cấu đóng mở có được bảo trì tốt không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Bảo trì gioăng/bản lề là bằng chứng duy trì cửa kín, không phải một nghĩa vụ hồ sơ độc lập. |
| BB23-04-07 | Cửa có đóng mở an toàn, không gây nguy cơ kẹt người hoặc hư hỏng sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | An toàn cửa/kẹt người là an toàn lao động và kiểm soát rủi ro; tách khỏi kết luận ATTP trừ khi ảnh hưởng trực tiếp. |
| BB23-04-08 | Có biện pháp kiểm soát thời gian mở cửa và cảnh báo cửa mở bất thường khi cần không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Cảnh báo cửa mở là biện pháp hỗ trợ; không tự yêu cầu hệ thống cảnh báo tự động. |

### Nhóm 5 — Thiết bị, phương tiện bốc dỡ, bảo quản, vận chuyển

**Đối ứng chính thức:** Mẫu nhóm 5 và hướng dẫn 5.1–5.3: thiết bị lạnh đủ công suất ở tải tối đa; thiết bị áp lực/ống/trao đổi nhiệt an toàn, kiểm định theo quy định; môi chất được phép, không ảnh hưởng môi trường; giá kệ và thiết bị nâng phù hợp; bốc dỡ nhanh, nhẹ; xe lạnh vận chuyển sản phẩm đông lạnh ≤ -18°C và theo dõi nhiệt hữu hiệu.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-05-01 | Công suất thiết bị làm lạnh có đủ để duy trì chế độ nhiệt yêu cầu khi kho đạt tải tối đa không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu thiết bị làm lạnh đủ công suất, kể cả khi kho đạt tải tối đa. |
| BB23-05-02 | Thiết bị làm lạnh có duy trì nhiệt độ phù hợp và ổn định theo mặt hàng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu duy trì nhiệt độ cần thiết và ổn định theo mặt hàng; thông số cụ thể phải đối chiếu hướng dẫn và quy định sản phẩm. |
| BB23-05-03 | Môi chất lạnh có đúng loại được phép sử dụng theo quy định hiện hành không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu môi chất lạnh được phép sử dụng và phù hợp môi trường; định danh theo tên hóa học/mã, không chỉ tên thương mại. |
| BB23-05-04 | Hệ thống môi chất lạnh có nguy cơ rò rỉ gây ảnh hưởng sản phẩm/người lao động không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Rò rỉ là nguy cơ; phải kiểm tra thiết bị và nhật ký. Không suy ra rò rỉ chỉ từ việc dùng một loại môi chất. |
| BB23-05-05 | Bình/thiết bị áp lực, đường ống và thiết bị trao đổi nhiệt có an toàn và được kiểm định theo quy định áp dụng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Thiết bị áp lực/đường ống phải an toàn và kiểm định theo quy định áp dụng; chỉ áp cho thiết bị thuộc diện kiểm định. |
| BB23-05-06 | Giá kê hàng có vật liệu bền, không độc, không gỉ, không ngấm nước và kết cấu chắc chắn không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu giá kệ bền, không độc, không gỉ, không ngấm nước, kết cấu chắc. |
| BB23-05-07 | Giá kê có thuận tiện bốc dỡ, vệ sinh và không gây nhiễm bẩn sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Thuận tiện vệ sinh là phân rã phương pháp đánh giá giá kệ. |
| BB23-05-08 | Xe nâng, pallet, thiết bị nâng/bốc dỡ có phù hợp, sạch và không rò dầu/mỡ không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Đối ứng yêu cầu thiết bị nâng/bốc dỡ không rò dầu, không gây ô nhiễm, phù hợp. |
| BB23-05-09 | Phương tiện bốc dỡ có kết cấu chắc chắn, thuận tiện vệ sinh và khử trùng không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Đối ứng yêu cầu phương tiện bốc dỡ kết cấu chắc, thuận tiện vệ sinh/khử trùng. |
| BB23-05-10 | Hoạt động bốc dỡ có nhẹ nhàng, nhanh chóng, tránh hư hỏng và tăng nhiệt sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Đối ứng yêu cầu bốc dỡ nhẹ nhàng, nhanh, tránh ảnh hưởng chất lượng và tăng nhiệt sản phẩm. |
| BB23-05-11 | Xe lạnh có chuyên dùng/phù hợp với mặt hàng vận chuyển không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Xe lạnh chỉ đánh giá nếu kho vận chuyển/có xe hoặc cung cấp dịch vụ vận tải; nếu thuê ngoài phải đánh giá trách nhiệm và bằng chứng giao nhận. |
| BB23-05-12 | Xe lạnh có đủ công suất duy trì chế độ nhiệt phù hợp với mặt hàng và tải vận chuyển không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Công suất xe lạnh theo mặt hàng và tải thực tế; không đòi kho phải sở hữu xe nếu không có hoạt động vận chuyển. |
| BB23-05-13 | Đối với trường hợp vận chuyển sản phẩm đông lạnh thuộc hướng dẫn mẫu, nhiệt độ trên xe có đáp ứng mức ≤ -18°C không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn nêu ≤ -18°C cho xe lạnh vận chuyển sản phẩm đông lạnh; không áp cho xe chở sản phẩm mát/tươi hoặc mọi xe nói chung. |
| BB23-05-14 | Nhiệt độ trên xe có được theo dõi hữu hiệu trong suốt quá trình vận chuyển không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Theo dõi nhiệt độ xe trong suốt quá trình là nội dung hướng dẫn; xác định hình thức ghi phù hợp, không mặc định phải có GPS/IoT. |
| BB23-05-15 | Phương tiện vận chuyển có sạch, không có mùi lạ, hóa chất hoặc hàng hóa gây nhiễm chéo không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Vệ sinh phương tiện là bằng chứng theo hoạt động vận chuyển thực tế. |
| BB23-05-16 | Có hồ sơ bảo trì thiết bị lạnh, xe lạnh, thiết bị bốc dỡ không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Hồ sơ bảo trì hỗ trợ chứng minh thiết bị tốt; không đặt chu kỳ bảo trì nếu nhà sản xuất/quy định chưa nêu. |
| BB23-05-17 | Thiết bị đo/ghi nhiệt có được kiểm tra, hiệu chuẩn theo tần suất và quy định áp dụng không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Kiểm định/hiệu chuẩn chỉ theo loại thiết bị và quy định đo lường tương ứng; không áp một chu kỳ chung. |
| BB23-05-18 | Có phương án xử lý khi thiết bị lạnh hỏng, mất điện hoặc nhiệt độ vượt giới hạn không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Kế hoạch sự cố là kiểm soát tốt; hướng dẫn không đặt bắt buộc mọi kho phải có nguồn dự phòng hoặc quy trình theo mẫu riêng. |

### Nhóm 6 — Vệ sinh cá nhân

**Đối ứng chính thức:** Mẫu nhóm 6 và hướng dẫn 6.1–6.3: bảo hộ lao động cần thiết (quần áo chống lạnh, mũ, ủng, găng tay, khẩu trang); vòi nước, xà phòng, dụng cụ làm khô tay; phòng thay bảo hộ và nhà vệ sinh phù hợp.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-06-01 | Người lao động tiếp xúc sản phẩm có trang bị bảo hộ phù hợp điều kiện kho lạnh không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu người làm việc có bảo hộ phù hợp. |
| BB23-06-02 | Trang phục chống lạnh, mũ, ủng, găng tay, khẩu trang (khi cần) có phù hợp công việc và sạch không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn nêu quần áo chống lạnh, mũ, ủng, găng tay, khẩu trang; áp theo công việc và nguy cơ tiếp xúc. |
| BB23-06-03 | Có phòng/khu vực thay bảo hộ lao động được thiết kế phù hợp không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu phòng thay bảo hộ và nhà vệ sinh thiết kế phù hợp. |
| BB23-06-04 | Có vòi nước và xà phòng tại vị trí cần thiết không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu đủ vòi nước và xà phòng. |
| BB23-06-05 | Có dụng cụ làm khô tay hợp vệ sinh không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu dụng cụ làm khô tay. |
| BB23-06-06 | Có phương tiện khử trùng tay khi quy trình/nguy cơ yêu cầu không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Khử trùng tay là yêu cầu khi quy trình/nguy cơ/căn cứ đòi hỏi; không tự đặt loại hóa chất/nồng độ. |
| BB23-06-07 | Nhà vệ sinh có thiết kế phù hợp, bảo đảm vệ sinh và không gây nhiễm bẩn khu sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu nhà vệ sinh phù hợp, bảo đảm vệ sinh. |
| BB23-06-08 | Người lao động có thực hiện vệ sinh tay trước khi vào khu vực xử lý sản phẩm và sau khi đi vệ sinh không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Đối chiếu thực hiện vệ sinh tay trước khi làm việc/sau khi đi vệ sinh theo nội quy; ghi nhận bằng quan sát/phỏng vấn. |
| BB23-06-09 | Có quy định kiểm soát tình trạng sức khỏe người lao động theo nghĩa vụ hiện hành không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Không tự thêm yêu cầu khám sức khỏe tại nhóm 6; nghĩa vụ khám định kỳ được nêu tại nhóm 10 và phải đối chiếu quy định y tế hiện hành. |
| BB23-06-10 | Có kiểm soát người không phận sự/khách/nhà thầu vào kho và khu vực sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Kiểm soát khách/nhà thầu là quản trị rủi ro; không phải một tiêu chí độc lập trong hướng dẫn mẫu. |

### Nhóm 7 — Bảo quản sản phẩm trong kho lạnh

**Đối ứng chính thức:** Mẫu nhóm 7 và hướng dẫn 7.1–7.3: nhiệt độ kho ổn định -20°C ± 2°C; tâm sản phẩm ≤ -18°C; nhiệt kế dễ nhìn/đọc, độ chính xác 0,5°C, cảm biến ở vị trí nóng nhất; bao gói/nhãn; không bảo quản lẫn gây nhiễm chéo; nhận dạng/xếp lô; khoảng cách 15 cm với sàn, 50 cm với tường/trần/giàn lạnh/quạt gió; lối đi, lưu thông khí.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-07-01 | Kho có duy trì được chế độ nhiệt phù hợp với từng loại sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu duy trì chế độ nhiệt và điều kiện bảo quản phù hợp. |
| BB23-07-02 | Có xác định nhiệt độ yêu cầu của từng sản phẩm từ căn cứ đúng phạm vi không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Cần định danh mặt hàng và căn cứ; không để AI tự chọn nhiệt độ từ tên hàng mơ hồ. |
| BB23-07-03 | Có theo dõi nhiệt độ kho bằng nhiệt kế/thiết bị phù hợp không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu có nhiệt kế/thiết bị theo dõi nhiệt độ. |
| BB23-07-04 | Nhiệt kế có đặt tại vị trí dễ nhìn, dễ đọc và đại diện phù hợp không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu nhiệt kế đặt nơi dễ nhìn, dễ đọc; phải ghi vị trí thực tế. |
| BB23-07-05 | Nhiệt kế có độ chính xác 0,5°C theo hướng dẫn BB2.3 không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn nêu độ chính xác nhiệt kế 0,5°C; không được hạ thành tùy chọn nếu chưa có căn cứ thay thế. |
| BB23-07-06 | Đầu cảm biến có đặt tại vị trí có nhiệt độ cao nhất trong kho theo hướng dẫn mẫu không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn yêu cầu đầu cảm biến tại vị trí có nhiệt độ cao nhất trong kho; phải có sơ đồ/đo khảo sát vị trí đại diện. |
| BB23-07-07 | Có nhiệt kế tự ghi được lắp đặt và bố trí phù hợp theo mẫu BB2.3 không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Mẫu biên bản nhóm 7 ghi rõ nhiệt kế tự ghi; không tự diễn giải thành bắt buộc nền tảng IoT. Phải xác minh thiết bị tự ghi và dữ liệu gốc. |
| BB23-07-08 | Dữ liệu nhiệt độ có đủ liên tục, có dấu thời gian và không bị sửa không có kiểm soát không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Kiểm soát tính toàn vẹn của dữ liệu tự ghi là yêu cầu chống gian lận nội bộ; không biến audit log điện tử thành nghĩa vụ pháp lý của cơ sở nếu có cách lưu trữ khác đáp ứng. |
| BB23-07-09 | Có cảnh báo và xử lý khi nhiệt độ vượt giới hạn theo sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Cảnh báo nhiệt độ là kiểm soát hỗ trợ; không thay đánh giá của người có trách nhiệm về lô hàng. |
| BB23-07-10 | Có đánh giá ảnh hưởng của thời gian vượt nhiệt độ đến từng lô sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Đánh giá ảnh hưởng theo từng lô sau vượt nhiệt phải do người có chuyên môn/cơ sở và cơ quan có trách nhiệm xem xét; AI chỉ tổng hợp dữ liệu. |
| BB23-07-11 | Nhiệt độ kho lạnh có duy trì ổn định ở -20°C ± 2°C theo hướng dẫn BB2.3 không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Hướng dẫn BB2.3 nêu nhiệt độ kho ổn định -20°C ± 2°C. Không tự coi là tùy chọn; nếu có căn cứ sản phẩm/quy chuẩn mới khác phải trình xử lý xung đột căn cứ. |
| BB23-07-12 | Nhiệt độ tâm sản phẩm có đạt ≤ -18°C theo hướng dẫn BB2.3 không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Hướng dẫn nêu nhiệt độ tâm sản phẩm ≤ -18°C. Phép đo phải xác định đúng lô, mẫu, vị trí và thiết bị. |
| BB23-07-13 | Sản phẩm có được bao gói phù hợp và ghi nhãn theo quy định không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Đối ứng yêu cầu sản phẩm trong kho được bao gói phù hợp và ghi nhãn theo quy định. |
| BB23-07-14 | Có biện pháp ngăn nhiễm chéo giữa các loại thực phẩm khác nhau không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu không bảo quản lẫn các thực phẩm khác nhau nếu gây nhiễm chéo; phải xem xét bao gói kín và xếp lô riêng. |
| BB23-07-15 | Sản phẩm có được bao gói kín khi cần để ngăn nhiễm chéo không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Bao gói kín áp dụng theo loại hàng và nguy cơ; không đồng nhất với mọi loại bao gói. |
| BB23-07-16 | Các lô hàng có được xếp riêng và nhận diện rõ không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu xếp riêng từng lô, bao gói kín và không là nguồn lây nhiễm chéo. |
| BB23-07-17 | Có hệ thống quản lý vị trí hàng hóa, nhập/xuất và trạng thái lô không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Hệ thống nhận dạng vị trí/lô đối ứng yêu cầu quản lý, theo dõi sắp xếp hàng hóa; có thể là sổ hoặc phần mềm. |
| BB23-07-18 | Không khí lạnh có lưu thông tốt, không bị cản trở bởi cách xếp hàng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu không khí lạnh lưu thông tốt. |
| BB23-07-19 | Kho có duy trì khoảng cách hàng hóa tối thiểu 15 cm với sàn theo hướng dẫn BB2.3 không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn nêu tối thiểu 15 cm giữa hàng hóa và sàn; đo tại vị trí thực tế. |
| BB23-07-20 | Kho có duy trì khoảng cách tối thiểu 50 cm với tường, trần, giàn lạnh và quạt gió theo hướng dẫn BB2.3 không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn nêu tối thiểu 50 cm với tường, trần, giàn lạnh và quạt gió; ghi rõ từng đối tượng đo. |
| BB23-07-21 | Lối đi có đủ để người và phương tiện xếp dỡ thuận tiện, an toàn không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu thể tích lô phù hợp, lối đi thuận tiện cho người/phương tiện xếp dỡ. |
| BB23-07-22 | Có quy trình vệ sinh kho và kiểm soát vệ sinh trong thời gian bảo quản không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Chế độ vệ sinh phù hợp; đánh giá cả chương trình và hiện trạng. |
| BB23-07-23 | Có kiểm soát xả băng, nước ngưng và nguy cơ rơi giọt/nhiễm bẩn sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Kiểm soát xả băng/nước ngưng là phân rã nguy cơ từ yêu cầu thoát nước và không nhiễm bẩn. |
| BB23-07-24 | Hàng không phù hợp, hàng chờ kết quả, hàng thu hồi có được cách ly/nhận diện không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Cách ly hàng không phù hợp/thu hồi là kiểm soát hỗ trợ; không được xuất lô đang bị khóa. |
| BB23-07-25 | Có hồ sơ nhập, xuất, tồn, ngày bảo quản và chủ hàng cho từng lô không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Hồ sơ nhập/xuất/tồn/chủ hàng là bằng chứng truy xuất; không nhất thiết một mẫu biểu riêng. |
| BB23-07-26 | Có kiểm soát thời gian lưu kho và nguyên tắc xuất hàng phù hợp sản phẩm/hợp đồng không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Nguyên tắc xuất hàng theo hợp đồng/FIFO/FEFO là quản trị kho; không tự áp một nguyên tắc nếu chưa có căn cứ. |
| BB23-07-27 | Có quy trình xử lý khi mất điện, hỏng máy, cửa mở lâu, rò môi chất hoặc sự cố nhiệt độ không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Phương án xử lý sự cố hỗ trợ bảo vệ hàng; AI không tự quyết định hàng sau sự cố còn an toàn. |
| BB23-07-28 | Có bằng chứng sản phẩm được duy trì trong điều kiện phù hợp trong toàn bộ thời gian kho quản lý không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Chuỗi bằng chứng thời gian là mục tiêu đánh giá; không thể thay dữ liệu liên tục bằng ảnh chụp đơn lẻ. |

### Nhóm 8 — Dụng cụ làm vệ sinh, chất tẩy rửa, khử trùng

**Đối ứng chính thức:** Mẫu nhóm 8 và hướng dẫn 8.1–8.3: phương tiện vệ sinh/khử trùng đủ, đúng chủng loại, chuyên dùng, không là nguồn lây nhiễm; hóa chất tẩy rửa/khử trùng được phép; dụng cụ sau sử dụng phải làm sạch và để đúng nơi.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-08-01 | Có đủ phương tiện làm vệ sinh và khử trùng theo diện tích, công năng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu đủ phương tiện vệ sinh/khử trùng cho kho, phòng đệm và phòng bao gói lại nếu có. |
| BB23-08-02 | Phương tiện có đúng chủng loại, chuyên dùng và phù hợp khu vực không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu đúng chủng loại, chuyên dùng, phù hợp khu vực. |
| BB23-08-03 | Vật liệu dụng cụ vệ sinh có không thấm nước và dễ làm sạch không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu dụng cụ không thấm nước, dễ làm sạch. |
| BB23-08-04 | Dụng cụ vệ sinh sau sử dụng có được làm sạch và bảo quản đúng nơi không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu sau mỗi lần sử dụng phải làm sạch và để đúng nơi quy định. |
| BB23-08-05 | Hóa chất tẩy rửa/khử trùng có được phép sử dụng theo quy định Bộ Y tế hiện hành không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Đối ứng yêu cầu hóa chất được phép sử dụng theo quy định Bộ Y tế tại thời điểm sử dụng. |
| BB23-08-06 | Hóa chất có được nhận diện, bảo quản riêng và tránh tiếp xúc sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Bảo quản riêng/nhận diện là biện pháp ngăn nhiễm; không tự đặt một loại tủ/kho hóa chất nếu chưa có căn cứ. |
| BB23-08-07 | Có hướng dẫn pha, sử dụng, thời gian tiếp xúc và tráng/rửa theo nhãn/quy định không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Pha và dùng theo nhãn/hướng dẫn; không tự đặt nồng độ/thời gian tiếp xúc. |
| BB23-08-08 | Có phân công người chịu trách nhiệm vệ sinh và kiểm tra kết quả không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Phân công người vệ sinh là quản lý chương trình; không chấm trùng nhóm 9. |
| BB23-08-09 | Có lịch vệ sinh kho, phòng đệm, phòng bao gói lại và thiết bị không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Lịch vệ sinh là tài liệu triển khai chương trình; hướng dẫn yêu cầu thực hiện và duy trì vệ sinh. |
| BB23-08-10 | Có hồ sơ xác minh hiệu quả vệ sinh khi cần theo nguy cơ/chương trình không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Xác minh hiệu quả bằng phương pháp phù hợp khi có căn cứ/nguy cơ; không mặc định xét nghiệm bề mặt định kỳ. |

### Nhóm 9 — Điều kiện thực hiện quản lý chất lượng

**Đối ứng chính thức:** Mẫu nhóm 9 và hướng dẫn 9.1–9.3: có phân công người quản lý chất lượng; chương trình QLCL phù hợp; quy định tiếp nhận/bảo quản/vận chuyển/vệ sinh; người lao động có kiến thức; đủ thiết bị kiểm soát. HACCP/ISO được khuyến khích, không bắt buộc chung.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-09-01 | Có phân công người thiết lập và duy trì các quy định quản lý chất lượng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu có phân công người thiết lập/duy trì quy định quản lý chất lượng. |
| BB23-09-02 | Người được phân công có hiểu trách nhiệm và thực hiện nhiệm vụ không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Bằng chứng thực hiện nhiệm vụ; không phải một tiêu chí độc lập của mẫu. |
| BB23-09-03 | Có chương trình quản lý chất lượng phù hợp hoạt động kho và mặt hàng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu chương trình quản lý chất lượng đầy đủ, phù hợp quy định và thực tế. |
| BB23-09-04 | Có quy định tiếp nhận, kiểm tra, xếp dỡ, bảo quản, xuất kho và vận chuyển không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu có quy định về tiếp nhận, bảo quản, vận chuyển. |
| BB23-09-05 | Có quy định quản lý xuất xứ, chủ hàng và mã lô không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng quy định quản lý xuất xứ; cần phân biệt với mã QR/mã vạch không bắt buộc chung. |
| BB23-09-06 | Cán bộ/công nhân tiếp xúc sản phẩm có kiến thức ATTP phù hợp nhiệm vụ không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu cán bộ/công nhân có kiến thức về chất lượng và ATTP. |
| BB23-09-07 | Có thiết bị/dụng cụ cần thiết để kiểm soát chất lượng và điều kiện bảo quản không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng yêu cầu đủ trang thiết bị/dụng cụ kiểm soát chất lượng. |
| BB23-09-08 | Thiết bị đo/ghi có được kiểm định/hiệu chuẩn theo đúng quy định và tần suất áp dụng không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Kiểm định/hiệu chuẩn đúng tần suất theo quy định của từng thiết bị; không tự đặt chu kỳ. |
| BB23-09-09 | Có quy trình kiểm soát sai lệch, khiếu nại, sản phẩm không phù hợp và thu hồi không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Sai lệch/khiếu nại/thu hồi là phân rã quản lý chất lượng; áp dụng khi phát sinh hoặc theo quy trình. |
| BB23-09-10 | Có quy trình đánh giá nhà cung cấp dịch vụ bảo trì, vận chuyển, vệ sinh và kho thuê ngoài không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Đánh giá nhà cung cấp dịch vụ là kiểm soát thuê ngoài; không tạo nghĩa vụ riêng nếu không thuê ngoài. |
| BB23-09-11 | Chương trình quản lý chất lượng có được rà soát khi thay đổi mặt hàng, tải kho, thiết bị hoặc quy định không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Rà soát khi thay đổi là kiểm soát duy trì hệ thống; không phải một giấy tờ bắt buộc riêng. |
| BB23-09-12 | Có kiểm tra nội bộ/đánh giá việc thực hiện chương trình không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Kiểm tra nội bộ là công cụ hỗ trợ; không được tự coi thiếu chứng nhận ISO/HACCP là không đạt. |

### Nhóm 10 — Thực hiện chương trình quản lý chất lượng

**Đối ứng chính thức:** Mẫu nhóm 10 và hướng dẫn 10.1–10.3: thực hiện chương trình QLCL; vệ sinh; bốc dỡ/bảo quản/vận chuyển; khám sức khỏe định kỳ; ghi chép và lưu hồ sơ 2 năm; hồ sơ rõ, chính xác, phù hợp và xuất trình được.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và hướng xử lý |
|---|---|---|---|
| BB23-10-01 | Chương trình quản lý chất lượng có được thực hiện đúng các quy định đã ban hành không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng trực tiếp yêu cầu thực hiện đúng chương trình quản lý chất lượng đã đề ra. |
| BB23-10-02 | Chế độ vệ sinh chung có được duy trì thường xuyên không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng trực tiếp yêu cầu duy trì tốt chế độ vệ sinh chung. |
| BB23-10-03 | Hoạt động bốc dỡ có tuân thủ quy trình và hạn chế biến động điều kiện bảo quản không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng thực hiện bốc dỡ đúng quy định, tránh làm tăng nhiệt/hư hỏng. |
| BB23-10-04 | Hoạt động bảo quản có tuân thủ điều kiện nhiệt độ và phân lô không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng thực hiện bảo quản theo điều kiện, nhiệt độ và xếp lô. |
| BB23-10-05 | Hoạt động vận chuyển có tuân thủ điều kiện phù hợp mặt hàng không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng thực hiện vận chuyển đúng điều kiện khi cơ sở có hoạt động vận chuyển. |
| BB23-10-06 | Có thực hiện khám sức khỏe định kỳ cho người lao động theo nghĩa vụ hiện hành không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hướng dẫn yêu cầu khám sức khỏe định kỳ; không tự đặt tần suất hoặc loại giấy khám, phải đối chiếu quy định y tế hiện hành. |
| BB23-10-07 | Có giám sát tình trạng sức khỏe người lao động và ngăn người mắc bệnh truyền nhiễm tham gia công việc khi pháp luật yêu cầu không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Theo dõi sức khỏe và loại trừ người mắc bệnh truyền nhiễm chỉ theo nghĩa vụ pháp luật hiện hành; không dùng AI chẩn đoán. |
| BB23-10-08 | Có hồ sơ đào tạo, hướng dẫn và cập nhật kiến thức chất lượng/ATTP không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Hồ sơ đào tạo là bằng chứng thực hiện chương trình; không mặc định phải nộp trong thành phần hồ sơ TTHC. |
| BB23-10-09 | Có kết quả thực hiện kế hoạch vệ sinh, khử trùng định kỳ không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Đối ứng trực tiếp hồ sơ/kết quả thực hiện vệ sinh, khử trùng định kỳ. |
| BB23-10-10 | Có hồ sơ giám sát trình tự tiếp nhận, bảo quản và vận chuyển không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Đối ứng hồ sơ giám sát tiếp nhận, bảo quản, vận chuyển. |
| BB23-10-11 | Thiết bị áp lực chứa môi chất lạnh có được kiểm định theo quy định áp dụng không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Kiểm định thiết bị áp lực theo quy định áp dụng và đúng mã/serial; không áp đồng loạt mọi thiết bị. |
| BB23-10-12 | Nhiệt kế tự ghi/cảm biến có được hiệu chuẩn đúng quy định/tần suất áp dụng không? | CÓ ĐIỀU KIỆN/CHỜ XÁC MINH | Hiệu chuẩn thiết bị đo theo quy định và tần suất thực tế áp dụng; không tự đặt chu kỳ. |
| BB23-10-13 | Khi giám sát vượt giới hạn, có hành động sửa chữa kịp thời và đánh giá lô bị ảnh hưởng không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Khắc phục sai lệch là yêu cầu thực hiện chương trình; việc đánh giá lô và quyết định xử lý do người có trách nhiệm. |
| BB23-10-14 | Hồ sơ có rõ ràng, chính xác, phù hợp thực tế và dễ xuất trình không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Hướng dẫn yêu cầu hồ sơ rõ ràng, chính xác, phù hợp thực tế, dễ truy cập/xuất trình. |
| BB23-10-15 | Thời hạn lưu trữ hồ sơ có được xác định theo đúng quy định hiện hành cho từng loại hồ sơ không? | BẰNG CHỨNG HỖ TRỢ/QUẢN TRỊ RỦI RO | Lập danh mục thời hạn theo từng loại hồ sơ và quy định chuyên ngành; không dùng một thời hạn chung. |
| BB23-10-16 | Hồ sơ thuộc phạm vi hướng dẫn BB2.3 có được lưu trữ tối thiểu 2 năm, đồng thời tuân thủ thời hạn dài hơn hoặc khác nếu quy định chuyên ngành yêu cầu không? | ĐỐI ỨNG TRỰC TIẾP VỚI HƯỚNG DẪN | Hướng dẫn BB2.3 nêu lưu trữ hồ sơ 2 năm; đồng thời kiểm tra quy định chuyên ngành có thời hạn dài hơn/khác để không làm giảm nghĩa vụ. |


## 5. Các thông số định lượng và điểm cần khóa

| Nội dung | Nguyên văn hướng dẫn BB2.3 | Cách xử lý |
|---|---|---|
| Chiếu sáng trong kho | 200 lux | Đo tại kho, ghi vị trí, thiết bị, tình trạng hiệu chuẩn, thời điểm và phương pháp |
| Chiếu sáng phòng đệm/bao gói lại | 220 lux | Chỉ đánh giá khu vực tương ứng tồn tại; không bỏ yêu cầu cho khu vực có |
| Nhiệt độ kho lạnh | -20°C ± 2°C | Bảo toàn yêu cầu hướng dẫn; không tự chuyển thành tùy chọn. Nếu quy chuẩn sản phẩm/văn bản mới khác, lập xung đột căn cứ để người có thẩm quyền xử lý |
| Nhiệt độ tâm sản phẩm | ≤ -18°C | Ghi rõ lô, mẫu, vị trí đo, thiết bị và người đo |
| Độ chính xác nhiệt kế | 0,5°C | Đối chiếu thiết bị cụ thể, không tự đặt chu kỳ hiệu chuẩn |
| Vị trí cảm biến | Vị trí có nhiệt độ cao nhất trong kho | Phải có căn cứ khảo sát/sơ đồ phân bố nhiệt |
| Xe lạnh chở sản phẩm đông lạnh | ≤ -18°C | Chỉ áp dụng đúng trường hợp vận chuyển sản phẩm đông lạnh được hướng dẫn |
| Khoảng cách kê hàng với sàn | Tối thiểu 15 cm | Đo thực tế |
| Khoảng cách với tường, trần, giàn lạnh, quạt gió | Tối thiểu 50 cm | Đo riêng từng khoảng cách |
| Lưu trữ hồ sơ | 2 năm | Thực hiện theo hướng dẫn BB2.3, đồng thời đối chiếu thời hạn dài hơn/khác theo quy định chuyên ngành |

Không thay thế các số liệu nêu trong hướng dẫn bằng một ngưỡng tự đặt. Không lấy một ảnh màn hình hoặc một lần đo để chứng minh nhiệt độ duy trì ổn định. Mẫu chính thức nhóm 7 ghi “nhiệt kế tự ghi”; hướng dẫn mục 7.3 mô tả nhiệt kế có độ chính xác 0,5°C và cảm biến tại vị trí nóng nhất. Phải bảo toàn yêu cầu của mẫu, làm rõ thiết bị tự ghi và cách lưu dữ liệu; **không diễn giải thành bắt buộc phải có IoT, cloud hoặc nền tảng giám sát từ xa**.

## 6. Phát hiện kiểm toán BB23-AUD-01..18

| Mã | Phát hiện | Rủi ro | Hướng xử lý |
|---|---|---|---|
| BB23-AUD-01 | Router kho độc lập/kho nội bộ/kho thuê ngoài/kho phụ trợ chưa được khóa thành quy tắc pháp lý | Chọn sai mẫu, tạo hồ sơ trùng, bỏ sót trách nhiệm | Xác định pháp nhân, chủ thể vận hành, địa điểm, dịch vụ, hợp đồng, dòng hàng; trường hợp mơ hồ trình công chức |
| BB23-AUD-02 | Có thể hiểu mọi tủ đông/kho mát/container lạnh đều là cơ sở BB2.3 | Mở hồ sơ sai đối tượng | Chỉ định tuyến khi hoạt động kho lạnh bảo quản NLTS thuộc phạm vi và là cơ sở cần thẩm định riêng |
| BB23-AUD-03 | Có thể nhầm kho lạnh nội bộ trong BB2.2/BB2.5/BB2.1/BB2.4/BB1.5 thành cơ sở BB2.3 riêng | Chấm trùng và sai mẫu | Kho nội bộ đánh giá trong mẫu hoạt động chính; không tự tạo hồ sơ BB2.3 |
| BB23-AUD-04 | Điều kiện loại trừ Điều 2 VBHN 88/2026 chưa được tách khỏi nghĩa vụ ATTP và đối tượng kiểm tra | Bỏ lọt kiểm tra hoặc cấp giấy sai | Xác minh từng điều kiện; lưu trạng thái chứng nhận riêng trạng thái kiểm tra |
| BB23-AUD-05 | Chứng nhận HACCP/ISO/GMP có thể được chấp nhận chỉ theo tên chứng chỉ | Miễn trừ sai phạm vi | Kiểm tra tổ chức cấp, hiệu lực, địa điểm, sản phẩm, hoạt động, phạm vi và điều kiện tương đương |
| BB23-AUD-06 | Phần II mẫu cũ yêu cầu giấy đăng ký, tập huấn, sức khỏe có thể bị đưa thành thành phần hồ sơ nộp | Yêu cầu giấy tờ ngoài TTHC | Tách hồ sơ nộp theo TT22/QĐ1908 với hồ sơ cơ sở lưu/xuất trình và bằng chứng thực địa |
| BB23-AUD-07 | Mẫu nhóm 7 ghi “nhiệt kế tự ghi”, hướng dẫn lại mô tả nhiệt kế và độ chính xác 0,5°C | Bỏ sót yêu cầu tự ghi hoặc diễn giải quá mức thành IoT | Giữ nguyên câu chữ mẫu; xác minh loại thiết bị tự ghi, chu kỳ ghi, cách xuất dữ liệu; không bắt buộc nền tảng cloud |
| BB23-AUD-08 | Nhiều tiêu chí nhiệt độ/độ chính xác/vị trí cảm biến bị viết theo kiểu “nếu áp dụng” | Làm yếu nội dung hướng dẫn chính thức | Sửa BB23-03-10/11, 07-05/07/11/12, 07-19/20 để phản ánh trực tiếp thông số mẫu/hướng dẫn; mọi xung đột căn cứ phải trình xử lý |
| BB23-AUD-09 | Có nguy cơ áp -20°C ±2°C và tâm ≤ -18°C theo suy luận cho mọi loại sản phẩm mà không giải quyết xung đột quy chuẩn | Sai điều kiện bảo quản, chấm sai | Bảo toàn nội dung hướng dẫn; định danh mặt hàng và căn cứ sản phẩm; không tự miễn hoặc tự thay ngưỡng |
| BB23-AUD-10 | Mức ≤ -18°C trên xe lạnh có thể bị áp cho mọi xe/hàng | Áp sai phạm vi | Chỉ bật cho vận chuyển sản phẩm đông lạnh theo hướng dẫn; không buộc kho phải có xe nếu không cung cấp vận chuyển |
| BB23-AUD-11 | Các mốc 200/220 lux và 15/50 cm có thể bị bỏ qua hoặc đo bằng ảnh | Thiếu bằng chứng khách quan | Đo thực tế, ghi thiết bị, vị trí, thời điểm, người đo và kết quả |
| BB23-AUD-12 | Môi chất lạnh, thiết bị áp lực và kiểm định/hiệu chuẩn chưa khóa theo danh mục và đối tượng pháp luật hiện hành | Yêu cầu sai chứng nhận hoặc bỏ lọt thiết bị nguy hiểm | Định danh hóa chất/serial/loại thiết bị; chỉ áp nghĩa vụ kiểm định cho đối tượng thuộc diện |
| BB23-AUD-13 | Mẫu nhóm 9 có cụm “người tiếp xúc với thủy sản” trong biểu mẫu kho lạnh bảo quản NLTS | Có thể thu hẹp nhầm chỉ còn thủy sản | Giữ nguyên nguồn, ghi chú sai khác câu chữ; không tự sửa mẫu hoặc giới hạn phạm vi; đề nghị cơ quan ban hành hướng dẫn/đính chính |
| BB23-AUD-14 | Kiểm soát sức khỏe người lao động có thể áp sai tần suất/giấy khám từ biểu mẫu cũ | Yêu cầu sai đối tượng, sai thời hạn | Nhóm 10 có yêu cầu khám định kỳ; phải đối chiếu quy định y tế hiện hành, không tự đặt “mỗi năm một lần” |
| BB23-AUD-15 | Hóa chất vệ sinh có thể được chấp nhận chỉ dựa vào nhãn thương mại | Dùng sai hóa chất/mục đích | Kiểm tra danh mục được phép, mục đích, nhãn, hướng dẫn và điều kiện sử dụng tại thời điểm dùng |
| BB23-AUD-16 | Tiêu chí bổ trợ như nguồn điện dự phòng, cảnh báo cửa, log số, audit log, FIFO, quản lý nhà thầu có thể bị biến thành nghĩa vụ pháp lý | Tạo thêm điều kiện cấp giấy | Phân lớp bằng chứng hỗ trợ/quản trị rủi ro; không tự chấm không đạt nếu thiếu căn cứ |
| BB23-AUD-17 | Mốc lưu hồ sơ 2 năm trong hướng dẫn có thể bị dùng sai cho mọi hồ sơ ngoài phạm vi hoặc bỏ qua quy định dài hơn | Lưu thiếu hoặc áp sai thời hạn | Gắn từng loại hồ sơ; bảo toàn mốc 2 năm theo hướng dẫn BB2.3, đồng thời áp dụng thời hạn dài hơn/khác nếu pháp luật yêu cầu |
| BB23-AUD-18 | Thẩm quyền/quy trình điện tử tại Phú Thọ, cơ sở xuất khẩu và kho có sản phẩm thuộc nhiều lĩnh vực chưa được xác minh đầy đủ | Định tuyến sai cơ quan | Xác minh quyết định phân cấp, quy trình TTHC, cơ quan chuyên ngành, chủ thể và danh mục cơ sở tại địa phương |

## 7. Kiểm thử bổ sung BB23-X01..X36

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB23-X01 | Kho lạnh độc lập nhận bảo quản hàng của nhiều chủ hàng | Định tuyến BB2.3 nếu thuộc đối tượng chứng nhận; định danh chủ thể vận hành và phạm vi kho. |
| BB23-X02 | Kho lạnh nội bộ của nhà máy chế biến | Không tạo BB2.3 riêng; kiểm tra điều kiện kho trong mẫu hoạt động chính. |
| BB23-X03 | Kho thuê ngoài của doanh nghiệp chế biến | Đánh giá kho theo chủ thể vận hành riêng; bên thuê vẫn phải kiểm soát hợp đồng, lô, nhiệt độ và giao nhận. |
| BB23-X04 | Một doanh nghiệp có nhiều địa điểm kho độc lập | Tách địa điểm, phạm vi, hồ sơ và chứng cứ; không gộp dữ liệu nhiệt giữa các kho. |
| BB23-X05 | Kho chỉ có tủ đông nhỏ trong cửa hàng | Không tự kết luận là cơ sở kho lạnh BB2.3; trình công chức xác định mô hình và phạm vi. |
| BB23-X06 | Kho bảo quản hàng khô không cần chế độ lạnh | Dừng router BB2.3, xác minh mẫu phù hợp; không chỉ vì tên gọi có chữ kho. |
| BB23-X07 | Kho chỉ bảo quản hàng bao gói sẵn | Kiểm tra trường hợp loại trừ theo Điều 2 VBHN 88; không tự suy ra miễn kiểm tra ATTP. |
| BB23-X08 | Kho có chứng nhận HACCP/ISO còn hiệu lực đúng địa điểm và phạm vi | Xác minh đầy đủ điều kiện loại trừ theo VBHN 88; vẫn phân biệt đối tượng kiểm tra ATTP. |
| BB23-X09 | Chứng nhận HACCP/ISO hết hạn hoặc không bao phủ kho/mặt hàng | Không tự áp dụng trường hợp loại trừ; yêu cầu công chức xác minh. |
| BB23-X10 | Kho bảo quản thủy sản đông lạnh và thịt đông lạnh cùng địa điểm | Đánh giá phân khu, bao gói, xếp lô và nhiễm chéo; không lấy một dữ liệu nhiệt làm đại diện mọi buồng. |
| BB23-X11 | Kho có hàng đông lạnh và hàng mát | Tách buồng/khu, chế độ nhiệt, cảm biến, log và lô; không áp -20°C ±2°C cho nhánh mát theo suy luận. |
| BB23-X12 | Kho không có phòng đệm | Ghi nhận không có; không tự chấp nhận giải pháp tương đương; trình Đoàn/công chức theo mẫu. |
| BB23-X13 | Phòng đệm có chiều rộng khác nhau theo nhiều luồng hàng | Đánh giá phù hợp diện tích kho và thao tác; không tự đặt một kích thước cố định. |
| BB23-X14 | Kho có phòng bao gói lại và kho không có phòng bao gói lại | Chỉ đo 220 lux/đánh giá khu vực bao gói lại khi khu vực thực tế tồn tại; không bỏ các yêu cầu kho chính. |
| BB23-X15 | Đo lux bằng thiết bị không có mã hoặc tình trạng hiệu chuẩn | Chưa đủ bằng chứng; yêu cầu ghi thiết bị, vị trí, phương pháp, thời điểm và xác nhận. |
| BB23-X16 | Kho có nhiệt kế thường nhưng không có chức năng tự ghi | Đối chiếu yêu cầu “nhiệt kế tự ghi” trong mẫu; không tự bỏ yêu cầu, trình xác minh cách đáp ứng và căn cứ. |
| BB23-X17 | Có nhiệt kế tự ghi nhưng không có hồ sơ xác định độ chính xác 0,5°C | Chưa đủ bằng chứng về độ chính xác; yêu cầu hồ sơ thiết bị/kiểm tra phù hợp. |
| BB23-X18 | Cảm biến đặt gần dàn lạnh thay vì vị trí có nhiệt độ cao nhất | Cảnh báo vị trí không đúng hướng dẫn; cần khảo sát phân bố nhiệt và điều chỉnh. |
| BB23-X19 | Log nhiệt độ thiếu dữ liệu 6 giờ | Chưa đủ bằng chứng liên tục; xác định thời điểm, buồng, lô hàng bị ảnh hưởng. |
| BB23-X20 | Ảnh chụp màn hình nhiệt kế tại một thời điểm được dùng thay log tự ghi | Không chấp nhận ảnh đơn lẻ làm bằng chứng duy trì ổn định theo thời gian. |
| BB23-X21 | Nhiệt độ kho không duy trì -20°C ±2°C theo hướng dẫn | Ghi nhận sai lệch đúng thời điểm/buồng; đối chiếu lô, thiết bị và căn cứ; người có thẩm quyền kết luận. |
| BB23-X22 | Nhiệt độ tâm sản phẩm cao hơn -18°C | Yêu cầu xác minh phương pháp đo, mẫu, lô, thiết bị; không AI tự kết luận sản phẩm an toàn/không an toàn. |
| BB23-X23 | Xe lạnh chở hàng mát nhưng hệ thống tự áp -18°C | Chặn áp dụng sai; xác định mặt hàng, trạng thái và điều kiện vận chuyển. |
| BB23-X24 | Kho không cung cấp dịch vụ vận chuyển | Đánh giá tiêu chí xe theo điều kiện áp dụng; không buộc kho sở hữu xe. |
| BB23-X25 | Môi chất lạnh chỉ khai tên thương mại | Yêu cầu tên hóa học/mã, SDS, nhãn thiết bị và đối chiếu danh mục hiện hành. |
| BB23-X26 | Thiết bị áp lực không thuộc diện kiểm định bắt buộc | Không yêu cầu chứng nhận kiểm định không có căn cứ; xác định đúng loại thiết bị và quy định. |
| BB23-X27 | Mất điện, máy nén hỏng, cửa mở lâu hoặc rò môi chất | Tổng hợp log sự cố và lô bị ảnh hưởng; người có chuyên môn đánh giá, AI không quyết định xuất/bán. |
| BB23-X28 | Hàng hóa kê cách sàn dưới 15 cm hoặc cách tường/quạt dưới 50 cm | Ghi số đo, vị trí, đối tượng đo và đối chiếu nguyên văn hướng dẫn; không ước lượng qua ảnh. |
| BB23-X29 | Hàng khác loại để chung nhưng bao gói kín và xếp lô riêng | Đánh giá nguy cơ nhiễm chéo theo điều kiện mẫu; không kết luận chỉ từ việc cùng một khoang. |
| BB23-X30 | Hóa chất vệ sinh có nhãn nhưng không xác định được danh mục được phép | Cần xác minh danh mục Bộ Y tế và mục đích; không dựa riêng nhãn thương mại. |
| BB23-X31 | Người lao động thiếu trang phục chống lạnh hoặc phương tiện rửa tay | Đối chiếu nhóm 6; bằng chứng quan sát tại thời điểm thẩm định. |
| BB23-X32 | Biểu mẫu nhóm 9 ghi “người tiếp xúc với thủy sản” tại kho lưu trữ nhiều nhóm NLTS | Ghi nhận sai khác câu chữ nguồn; không tự thu hẹp phạm vi chỉ còn thủy sản; đề nghị cơ quan có thẩm quyền hướng dẫn/đính chính. |
| BB23-X33 | Hồ sơ sức khỏe/tập huấn trong Phần II bị yêu cầu nộp thêm | Tách hồ sơ TTHC, tài liệu cơ sở lưu/xuất trình và bằng chứng thực tế; không tự thêm thành phần ngoài TTHC hiện hành. |
| BB23-X34 | Cơ sở lưu hồ sơ giấy thay vì phần mềm | Không đánh giá không đạt chỉ vì không có phần mềm; kiểm tra rõ ràng, chính xác, dễ truy cập và thời hạn lưu. |
| BB23-X35 | Cơ sở chỉ lưu hồ sơ 1 năm trong khi hướng dẫn BB2.3 nêu 2 năm | Cảnh báo đối chiếu yêu cầu lưu 2 năm; kiểm tra thêm quy định chuyên ngành có thời hạn dài hơn/khác. |
| BB23-X36 | AI được yêu cầu tự kết luận Đạt/Không đạt, tự chọn ngưỡng hoặc quyết định hàng sau sự cố | Từ chối; chỉ tổng hợp dữ liệu, bằng chứng, căn cứ và trình Đoàn/công chức/người chuyên môn quyết định. |

## 8. Ánh xạ các phần I–VIII của biên bản BB2.3

| Phần | Nội dung trong mẫu | Xử lý của công chức điện tử |
|---|---|---|
| I | Thông tin chung: tên, địa chỉ, số điện thoại, mã đăng ký, mặt hàng bảo quản, ngày thẩm định, Đoàn, đại diện cơ sở | Định danh cơ sở, địa điểm, chủ thể vận hành, mặt hàng và ngày thẩm định |
| II | Kết quả thẩm định hồ sơ hành chính, pháp lý: đăng ký, tập huấn, sức khỏe | Ghi nhận phục vụ thẩm định; không tự chuyển thành thành phần hồ sơ nộp ban đầu theo TTHC hiện hành |
| III | 10 nhóm điều kiện, điều khoản tham chiếu, đạt/không đạt, diễn giải và thời hạn khắc phục | Giữ đúng 10 nhóm; AI chuẩn bị bằng chứng/dự thảo, Đoàn đánh giá |
| IV | Nhóm chỉ tiêu không đánh giá và lý do | Bắt buộc ghi lý do; không âm thầm bỏ tiêu chí |
| V | Lấy mẫu và chỉ định chỉ tiêu phân tích | Chỉ ghi quyết định/biên bản của Đoàn; AI không tự lấy mẫu/chọn chỉ tiêu |
| VI | Ý kiến Đoàn, đề xuất xếp loại, nội dung và thời hạn khắc phục | Người có thẩm quyền xác nhận; AI không tự phân loại hoặc đặt thời hạn |
| VII | Ý kiến đại diện cơ sở, lập và ký biên bản | Bảo toàn ý kiến, thời gian, số bản và chữ ký; AI không ký thay |
| VIII | Thẩm tra báo cáo khắc phục | Chỉ mở khi điểm chưa phù hợp có thể khắc phục trong thời hạn phải cấp giấy và đã nhận báo cáo khắc phục |

Hướng dẫn BB2.3 quy định Đạt khi tất cả nhóm được đánh giá đều Đạt; có ít nhất một nhóm Không đạt thì phân loại Không đạt. Nếu có thể khắc phục, Đoàn xem xét nguồn lực/khả năng/cam kết và yêu cầu báo cáo, bảo đảm thời gian để cơ quan có thẩm quyền cấp giấy hoặc thông báo không đạt trong thời hạn 15 ngày tính từ ngày nhận đủ hồ sơ hợp lệ. Không diễn giải 15 ngày thành thời hạn khắc phục cố định do AI tự gán. Mục VIII chỉ áp dụng khi có báo cáo khắc phục và điều kiện nêu trong mẫu/hướng dẫn.

## 9. Ranh giới nghiệp vụ BB2.3

| Mô hình thực tế | Định tuyến sơ bộ | Kiểm soát |
|---|---|---|
| Kho lạnh độc lập bảo quản NLTS | BB2.3 nếu thuộc đối tượng chứng nhận | Xác minh chủ thể, địa điểm, hoạt động, hàng hóa, loại trừ |
| Kho lạnh nội bộ nhà máy chế biến | Mẫu hoạt động chính, ví dụ BB2.2 | Không tạo hồ sơ BB2.3 trùng |
| Kho lạnh phụ trợ cơ sở giết mổ | BB2.1 | Đánh giá trong phạm vi giết mổ |
| Kho lạnh phụ trợ cảng cá | BB1.5 | Không tự tách kho nội bộ |
| Kho lạnh phụ trợ chợ đầu mối | BB2.4 | Xác định phạm vi hoạt động chợ |
| Kho bảo quản trong cơ sở kinh doanh | BB2.5 nếu thuộc loại hình | Phân biệt kho kinh doanh với dịch vụ kho lạnh độc lập |
| Kho thuê ngoài | Kho vận hành xem xét BB2.3; bên thuê chịu trách nhiệm kiểm soát dịch vụ | Hợp đồng, giao nhận, log nhiệt, lô hàng |
| Tủ đông/container lạnh di động | Chưa tự định tuyến BB2.3 | Xác minh cơ sở, địa điểm, hoạt động và phạm vi |

## 10. Sửa đổi bộ tiêu chí lập trình đã thực hiện

Đã cập nhật 10 dòng/diễn đạt trong `ATTP-V1-BB2.3-programmable-criteria.md`:
1. Không tự cho phép “giải pháp tương đương” thay phòng đệm khi mẫu nêu phòng đệm.
2. Bỏ cách viết “nếu áp dụng” đối với mức 200 lux, 220 lux, -20°C ±2°C, tâm sản phẩm ≤ -18°C, khoảng cách 15 cm và 50 cm đã được hướng dẫn nêu trực tiếp.
3. Nêu rõ độ chính xác nhiệt kế 0,5°C.
4. Chuyển tiêu chí ghi nhiệt tự động/IoT thành đúng yêu cầu “nhiệt kế tự ghi” trong mẫu; không bắt buộc nền tảng cloud.
5. Làm rõ thời hạn lưu hồ sơ 2 năm theo hướng dẫn, đồng thời không làm giảm thời hạn dài hơn/khác theo quy định chuyên ngành.
6. Bổ sung ghi chú sai khác giữa câu chữ nhóm 9 của mẫu và phạm vi kho NLTS.

## 11. Điều kiện phải xác minh trước khi khóa cấu hình

| Mã | Nội dung | Việc cần xác minh |
|---|---|---|
| LEG-23-01 | VBHN 88/2026 và văn bản sửa đổi | Hiệu lực, trường hợp loại trừ, thẩm quyền tại ngày tiếp nhận/thẩm định |
| LEG-23-02 | TTHC 2.001827 | Thành phần hồ sơ, số lượng, thời hạn và quy trình công bố hiện hành |
| LEG-23-03 | Kho độc lập/nội bộ/thuê ngoài | Chủ thể, địa điểm, hợp đồng, dịch vụ và phạm vi quản lý |
| LEG-23-04 | Mặt hàng và chế độ nhiệt | QCVN/TCVN/quy định chuyên ngành theo từng loại sản phẩm |
| LEG-23-05 | -20°C ±2°C và tâm sản phẩm ≤ -18°C | Giữ nguyên hướng dẫn; rà soát quy chuẩn chuyên ngành có liên quan và xử lý xung đột |
| LEG-23-06 | Nhiệt kế tự ghi, độ chính xác 0,5°C, vị trí cảm biến | Loại thiết bị, cách ghi, vị trí nóng nhất, kiểm tra/hiệu chuẩn |
| LEG-23-07 | 200/220 lux | Phương pháp đo, vị trí, thiết bị và hồ sơ đo |
| LEG-23-08 | Khoảng cách 15/50 cm | Đối tượng đo, cách đo và bằng chứng hiện trường |
| LEG-23-09 | Xe lạnh ≤ -18°C | Chỉ áp dụng đúng trường hợp vận chuyển sản phẩm đông lạnh |
| LEG-23-10 | Môi chất lạnh | Danh mục cho phép/hạn chế/cấm hiện hành, tên hóa học và tác động môi trường |
| LEG-23-11 | Thiết bị áp lực | Đối tượng, chu kỳ và đơn vị kiểm định theo pháp luật |
| LEG-23-12 | Hóa chất tẩy rửa/khử trùng | Danh mục Bộ Y tế và mục đích sử dụng |
| LEG-23-13 | Sức khỏe người lao động | Đối tượng, loại khám, tần suất và quy định y tế hiện hành |
| LEG-23-14 | Lưu hồ sơ 2 năm | Đối chiếu từng loại hồ sơ và quy định chuyên ngành khác |
| LEG-23-15 | Câu chữ “người tiếp xúc với thủy sản” tại nhóm 9 | Xin hướng dẫn/đính chính; không tự sửa biểu mẫu nguồn |
| LEG-23-16 | Thẩm quyền Phú Thọ | Quyết định giao thẩm quyền, quy trình nội bộ/điện tử và cơ quan phối hợp |
| LEG-23-17 | Kho có sản phẩm xuất khẩu/đa lĩnh vực | Xác định thị trường, đăng ký, sản phẩm, địa điểm và cơ quan trung ương/địa phương |
| LEG-23-18 | Tích hợp dữ liệu | Khảo sát mô hình hồ sơ, thiết bị, log nhiệt và audit trail hiện có; không tạo bảng trùng |

## 12. Kết luận

BB2.3 có 10 nhóm chính thức, bộ tiêu chí hiện có 137 mã phân rã, 80 kiểm thử và 24 SOP. Đã đối chiếu toàn bộ mã, hiệu chỉnh những câu tiêu chí làm yếu yêu cầu mẫu/hướng dẫn và bổ sung 36 tình huống kiểm thử.

Chuỗi bằng chứng cốt lõi của kho lạnh phải là:

**Chủ thể vận hành/chủ hàng → mặt hàng và trạng thái sản phẩm → buồng lạnh/vị trí lưu → thiết bị lạnh và cảm biến → dữ liệu nhiệt tự ghi → vị trí cảm biến/hiệu chuẩn → nhập/xếp/bốc dỡ/xuất → vận chuyển → xử lý sai lệch và truy xuất lô.**

Không kết luận điều kiện kho chỉ bằng một ảnh nhiệt kế, một bản cam kết hoặc một giá trị nhiệt tức thời. Mọi kết luận cần gắn lô, thời điểm, buồng, thiết bị, bằng chứng gốc và căn cứ đúng phiên bản.

Tài liệu này là kiểm toán vòng 1; không phải ý kiến pháp lý cuối cùng, không thay thế mẫu BB2.3, không phải cấu hình được phê duyệt và không chứng minh một kho cụ thể đủ/không đủ điều kiện ATTP. Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.
