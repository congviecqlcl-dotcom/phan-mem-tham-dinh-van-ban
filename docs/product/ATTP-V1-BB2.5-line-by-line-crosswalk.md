# ĐỐI CHIẾU TỪNG DÒNG BIỂU MẪU VÀ KIỂM TOÁN TIÊU CHÍ — BB2.5 CƠ SỞ KINH DOANH THỰC PHẨM NÔNG, LÂM, THỦY SẢN

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 02/12/2026
- Bộ tiêu chí nguồn: `docs/product/ATTP-V1-BB2.5-programmable-criteria.md`
- SHA bộ tiêu chí sau hiệu chỉnh: `0b70f05e52d1a80b874503af9556a2140bac1c74`
- Nguồn mẫu/hướng dẫn: Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.5 và hướng dẫn BB2.5; bản ký trên Cổng dữ liệu Chính phủ, trang in 1–10 của phần mẫu BB2.5 (PDF trang 162–170).
- Trạng thái: kiểm toán nghiệp vụ/pháp lý vòng 1; chưa phê duyệt cấu hình chạy thật.

## 1. Kết luận điều hành

Kiểm tra nhánh `safety-review/attp-audit-hardening` xác nhận:
- Tài liệu `ATTP-V1-BB2.5-line-by-line-crosswalk.md` **chưa tồn tại**.
- Bộ tiêu chí lập trình BB2.5 đã tồn tại; không tạo lại.
- Đã hiệu chỉnh hai điểm có nguy cơ gây lỗi logic: BB25-06-04 (chiều phát hiện hành vi bị cấm) và BB25-05-12 (trường định tuyến, không phải nghĩa vụ lập văn bản giải trình).
- Đã đối chiếu **104/104 mã tiêu chí** với 8 nhóm chính thức.

Kiểm đếm:
- 8 nhóm chính thức, số mã theo nhóm: 10 / 12 / 12 / 16 / 12 / 14 / 10 / 18.
- 104 mã tiêu chí nguyên tử duy nhất.
- 80 kiểm thử gốc BB25-T01..T80.
- 23 SOP gốc SOP25-01..SOP25-23.
- 20 phát hiện BB25-AUD-01..20.
- 36 kiểm thử bổ sung BB25-X01..X36.

104 mã là phân rã thao tác, không phải 104 nghĩa vụ pháp lý độc lập. Một số mã là nhánh có điều kiện, bằng chứng hỗ trợ, kiểm soát quản trị hoặc dữ liệu định tuyến. Đơn vị đánh giá kết luận vẫn là 8 nhóm của mẫu BB2.5.

**Kết luận:** BB2.5 đạt cấu trúc 8 nhóm và đối chiếu vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật**. Điểm phải khóa trước là phân loại đối tượng Điều 2 VBHN 88/2026, phạm vi hoạt động thực tế, địa điểm, sản phẩm, ranh giới BB2.2/BB2.3, căn cứ thú y/nước/nước đá, người bán và thẩm quyền địa phương.

## 2. Căn cứ pháp lý và nguồn đối chiếu

1. **Thông tư 17/2024/TT-BNNPTNT**, Phụ lục II, mẫu BB2.5 và hướng dẫn:
   - Văn bản Chính phủ: https://chinhphu.vn/?docid=212116&pageid=27160
   - Bản PDF ký: https://datafiles.chinhphu.vn/cpp/files/vbpq/2024/12/17-bnnptnt.signed.pdf
   - Vị trí BB2.5: PDF trang 162–170; mẫu có 8 nhóm, các mục I–VIII và hướng dẫn A–D.
2. **VBHN 88/2026/VBHN-TT-BNNMT ngày 21/09/2026**:
   - https://vanban.chinhphu.vn/?docid=219564&pageid=27160
   - Điều 2: đối tượng chứng nhận và trường hợp loại trừ; Điều 3: định nghĩa cơ sở kinh doanh; Điều 5: thẩm quyền; Điều 7: nội dung/phương pháp thẩm định; Điều 8: phân loại.
   - Điều 2 phải được đọc tách biệt: loại trừ khỏi diện chứng nhận không có nghĩa được miễn các nghĩa vụ ATTP khác hoặc mọi hình thức kiểm tra/quản lý theo quy định áp dụng.
3. **Luật An toàn thực phẩm số 55/2010/QH12**:
   - https://vanban.chinhphu.vn/?docid=96032&pageid=27160
   - Điều 19 về điều kiện chung; Điều 21 về vận chuyển; Điều 22 về kinh doanh nhỏ lẻ; Điều 36 về hồ sơ, trình tự cấp giấy. Phải áp dụng cùng các sửa đổi/bổ sung còn hiệu lực.
4. **Thông tư 22/2026/TT-BNNMT và QĐ1908/QĐ-BNNMT ngày 25/05/2026**:
   - TTHC 2.001827 đã được sửa đổi, đơn giản hóa thành phần hồ sơ. Phần II mẫu BB2.5 năm 2024 có trường đăng ký, tập huấn, sức khỏe không tự động trở thành danh mục giấy tờ nộp ban đầu.
   - TT22: https://qldd.mae.gov.vn/noidung/Lists/VBQPPL/Attachments/207/22-2026-TT-BNNMT.pdf
   - Phải kiểm tra bản công bố TTHC và quy trình điện tử mới nhất tại ngày tiếp nhận.
5. **Quy định y tế về khám sức khỏe và bệnh truyền nhiễm**:
   - Phải xác định văn bản Bộ Y tế hiện hành tại ngày thẩm định, đúng người trực tiếp bán hàng và loại nghĩa vụ.
   - Không suy ra chu kỳ khám/xét nghiệm từ mẫu BB2.5; không tự đặt yêu cầu xét nghiệm định kỳ từng bệnh nếu không có căn cứ.
6. Quy định thú y, nhãn hàng hóa, nước/nước đá, phụ gia/hóa chất, môi trường, đo lường, vật liệu tiếp xúc thực phẩm và QCVN/TCVN chuyên ngành; chọn đúng nhóm sản phẩm, mục đích, trạng thái, công đoạn và ngày áp dụng.

## 3. Kiểm kê 8 nhóm và 104 mã

| Nhóm | Tên nhóm chính thức | Số mã |
|---|---|---:|
| 1 | Địa điểm kinh doanh | 10 |
| 2 | Kết cấu, bố trí cơ sở kinh doanh | 12 |
| 3 | Trang thiết bị, dụng cụ phục vụ kinh doanh | 12 |
| 4 | Thực phẩm kinh doanh tại cơ sở | 16 |
| 5 | Các yếu tố đầu vào phục vụ việc kinh doanh thực phẩm | 12 |
| 6 | Phòng, chống động vật gây hại và xử lý chất thải, nước thải | 14 |
| 7 | Người trực tiếp bán hàng | 10 |
| 8 | Bao gói, bảo quản, vận chuyển | 18 |
| **Tổng** | **8 nhóm** | **104** |

## 4. Đối chiếu từng mã tiêu chí


### Nhóm 1 — Địa điểm kinh doanh

**Đối chiếu mẫu và hướng dẫn:** Mẫu BB2.5, nhóm 1, căn cứ Luật ATTP Điều 19 khoản 1 điểm a và QCKT tương ứng (nếu có). Hướng dẫn yêu cầu địa điểm/diện tích thích hợp, khoảng cách an toàn với nguồn độc hại/ô nhiễm; phạm vi toàn bộ khu kinh doanh và phụ trợ; đánh giá thực tế, phỏng vấn.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và kiểm soát |
|---|---|---|---|
| BB25-01-01 | Địa điểm kinh doanh có phù hợp với hoạt động và nhóm thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu có địa điểm, diện tích thích hợp và khoảng cách an toàn với nguồn gây độc hại/ô nhiễm. Phải xem xét hoạt động và nhóm hàng thực tế; không kết luận phù hợp quy hoạch chỉ từ bản đồ/tên cơ sở. |
| BB25-01-02 | Diện tích có đủ để bày bán và bảo quản hàng hóa không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu diện tích thích hợp, đủ bố trí bày bán, chứa đựng, bảo quản và vận chuyển. Không tự đặt diện tích tối thiểu khi không có QCVN/quy định áp dụng. |
| BB25-01-03 | Có khu vực chứa đựng/bảo quản phù hợp với loại sản phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phân rã điều kiện bố trí khu chứa đựng/bảo quản; chỉ đánh giá theo sản phẩm và hoạt động thực tế, không buộc mọi cơ sở phải có kho riêng. |
| BB25-01-04 | Địa điểm có bị ngập nước hoặc đọng nước ảnh hưởng đến thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp nội dung hướng dẫn không đọng nước, ngập nước; ghi nhận vị trí, thời điểm, ảnh hưởng thực phẩm. |
| BB25-01-05 | Có nguồn bụi, khói, khí thải hoặc hóa chất độc hại ảnh hưởng đến thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp nội dung không bị ảnh hưởng bởi khói bụi, hóa chất độc hại và tác nhân lây nhiễm từ môi trường xung quanh. |
| BB25-01-06 | Có động vật, côn trùng gây hại xâm nhập hoặc ảnh hưởng khu kinh doanh không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu không bị ảnh hưởng bởi động vật, côn trùng, vi sinh vật gây hại. |
| BB25-01-07 | Có nguồn ô nhiễm khác ảnh hưởng đến thực phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Nguồn ô nhiễm khác là phân rã nguy cơ; cần mô tả nguồn, đường lan truyền, thực phẩm chịu ảnh hưởng và căn cứ. |
| BB25-01-08 | Đường tiếp cận, giao nhận hàng có thuận tiện và hạn chế nhiễm bẩn không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Đường tiếp cận/giao nhận là yếu tố phương pháp; không tự tạo yêu cầu lối đi riêng hoặc kích thước cụ thể. |
| BB25-01-09 | Có đủ điều kiện cấp nước và thoát nước phục vụ hoạt động không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Nước/thoát nước cần đối chiếu nhóm 5/6; nhóm 1 ghi nhận tổng thể để tránh chấm trùng cùng một sai lệch. |
| BB25-01-10 | Phạm vi địa điểm đề nghị thẩm định có khớp với hiện trạng kinh doanh không? | ĐỊNH TUYẾN/DỮ LIỆU — KHÔNG CHẤM ĐIỂM | Kiểm soát phạm vi hồ sơ với hiện trạng; là điều kiện định danh, không tự tạo thêm nghĩa vụ ATTP. |

### Nhóm 2 — Kết cấu, bố trí cơ sở kinh doanh

**Đối chiếu mẫu và hướng dẫn:** Mẫu BB2.5, nhóm 2, căn cứ Luật ATTP Điều 19 khoản 1 điểm đ; Điều 24 khoản 1 điểm b; Điều 27 khoản 1 điểm c; QCKT tương ứng. Hướng dẫn yêu cầu kết cấu vững chắc; nền/tường/trần/mái che phù hợp, dễ vệ sinh, bảo trì; bố trí khu vực phù hợp sản phẩm, tách đồ tươi sống với đồ chín/đã qua chế biến.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và kiểm soát |
|---|---|---|---|
| BB25-02-01 | Kết cấu cơ sở có vững chắc, phù hợp tính chất và quy mô kinh doanh không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu kết cấu vững chắc, phù hợp tính chất và quy mô kinh doanh. |
| BB25-02-02 | Nền có vật liệu phù hợp, dễ làm vệ sinh và được bảo trì tốt không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu nền phẳng, nhẵn, cứng, chịu tải, thoát nước, không trơn trượt, không đọng nước, dễ vệ sinh; không áp thông số kết cấu ngoài căn cứ. |
| BB25-02-03 | Tường có vật liệu phù hợp, dễ làm vệ sinh và không bong tróc gây ô nhiễm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu tường làm từ vật liệu phù hợp, dễ vệ sinh, bảo trì tốt; không tự áp yêu cầu ốp gạch toàn bộ nếu mẫu/QCVN không quy định. |
| BB25-02-04 | Trần/mái che có kết cấu phù hợp, hạn chế bụi, nước mưa và tác nhân gây nhiễm bẩn không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu trần/mái che bền chắc, không dột/thấm/rêu mốc/đọng nước và ngăn bụi, nước mưa rơi vào thực phẩm. |
| BB25-02-05 | Cửa/cửa sổ/lưới chắn (nếu có) có duy trì tình trạng vệ sinh và ngăn tác nhân gây hại không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Lưới chắn chỉ áp dụng tại vị trí cần thiết; không buộc mọi cửa phải có lưới nếu nguy cơ và căn cứ không yêu cầu. |
| BB25-02-06 | Khu vực kinh doanh có đủ diện tích để bày bán, thao tác và làm vệ sinh không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Đủ diện tích để bày bán và vệ sinh là yêu cầu trực tiếp; không tự đặt diện tích tối thiểu. |
| BB25-02-07 | Khu vực kinh doanh thực phẩm tươi sống có được tách riêng phù hợp với đồ chín/đã qua chế biến không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu tách riêng khu vực đồ tươi sống với đồ chín/đã qua chế biến. |
| BB25-02-08 | Các khu vực kinh doanh các loại sản phẩm khác nhau có được bố trí phù hợp không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu bố trí các khu vực kinh doanh phù hợp với loại sản phẩm khác nhau. |
| BB25-02-09 | Khu vực sơ chế tại chỗ (nếu có) có được nhận diện và bố trí phù hợp, tránh nhiễm chéo không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng khi có sơ chế tại chỗ; nếu sơ chế/chế biến là hoạt động độc lập/đáng kể phải dừng và xác minh router BB2.2. |
| BB25-02-10 | Khu vực chứa hàng chờ xác minh/hàng không phù hợp có được nhận diện, cách ly khi cần không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Cách ly hàng chờ xác minh/không phù hợp là biện pháp quản lý rủi ro; không buộc phải có kho cách ly chuyên biệt nếu không có căn cứ. |
| BB25-02-11 | Có biện pháp ngăn nước thải, rác hoặc hàng hóa bẩn đi qua khu vực thực phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phân rã luồng vệ sinh để nhận diện nhiễm chéo; chỉ kết luận khi quan sát có căn cứ. |
| BB25-02-12 | Bố trí cơ sở có thuận tiện vệ sinh, khử trùng và bảo trì không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu bố trí thuận tiện vệ sinh, khử trùng và bảo trì. |

### Nhóm 3 — Trang thiết bị, dụng cụ phục vụ kinh doanh

**Đối chiếu mẫu và hướng dẫn:** Mẫu BB2.5, nhóm 3, căn cứ Luật ATTP Điều 19 khoản 1 điểm c; Điều 24 khoản 1; Điều 27 khoản 1 điểm b. Hướng dẫn yêu cầu vật liệu/cấu trúc không lây nhiễm; thiết bị đủ và phù hợp từng loại thực phẩm; bề mặt tiếp xúc bền, dễ vệ sinh, không ảnh hưởng chất lượng; thiết bị/dụng cụ vệ sinh, bảo trì tốt.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và kiểm soát |
|---|---|---|---|
| BB25-03-01 | Có đủ trang thiết bị, dụng cụ phù hợp từng loại thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu đủ thiết bị, dụng cụ phù hợp từng loại thực phẩm; không áp cùng danh mục cho mọi cơ sở. |
| BB25-03-02 | Vật liệu tiếp xúc trực tiếp thực phẩm có bền và không gây độc/nhiễm bẩn không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu vật liệu/cấu trúc không lây nhiễm cho sản phẩm; kiểm tra vật liệu tiếp xúc trực tiếp theo đúng sản phẩm/mục đích. |
| BB25-03-03 | Bề mặt tiếp xúc có không thấm nước và dễ làm vệ sinh không? | ĐỐI ỨNG TRỰC TIẾP | Bề mặt tiếp xúc cần phù hợp, bền, dễ làm vệ sinh; chỉ yêu cầu không thấm nước khi căn cứ kỹ thuật tương ứng áp dụng. |
| BB25-03-04 | Thiết bị/dụng cụ có tình trạng vệ sinh và bảo trì tốt không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu thiết bị/dụng cụ trong tình trạng vệ sinh, bảo trì tốt. |
| BB25-03-05 | Bàn, kệ, giá bày bán có phù hợp và dễ vệ sinh không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Bàn/kệ/giá là thiết bị phục vụ kinh doanh; đánh giá tính phù hợp và khả năng vệ sinh. |
| BB25-03-06 | Dụng cụ chứa đựng có phù hợp với tính chất sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu dụng cụ chứa đựng phù hợp, không ảnh hưởng chất lượng sản phẩm. |
| BB25-03-07 | Dụng cụ cho thực phẩm sống và chín có được phân biệt khi cần không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ bật khi cơ sở có thao tác đồng thời thực phẩm sống/chín; không buộc mọi cơ sở phải có hai bộ dụng cụ. |
| BB25-03-08 | Thiết bị sơ chế tại chỗ (nếu có) có phù hợp hoạt động và được vệ sinh không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu có sơ chế; không gộp hoạt động sơ chế độc lập vào BB2.5. |
| BB25-03-09 | Tủ mát/tủ đông/thiết bị lạnh (nếu có) có hoạt động và được vệ sinh không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu có tủ mát/tủ đông; nhiệt độ theo loại sản phẩm và quy chuẩn, không tự đặt ngưỡng. |
| BB25-03-10 | Cân và thiết bị đo có tình trạng sử dụng phù hợp, hồ sơ kiểm định/hiệu chuẩn khi pháp luật yêu cầu không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Kiểm định/hiệu chuẩn chỉ yêu cầu khi thiết bị thuộc diện quản lý đo lường; không buộc mọi cân/dụng cụ phải có giấy hiệu chuẩn. |
| BB25-03-11 | Dụng cụ vệ sinh có được tách khỏi dụng cụ tiếp xúc thực phẩm không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Tách dụng cụ vệ sinh khỏi dụng cụ tiếp xúc thực phẩm là biện pháp chống nhiễm chéo; gắn với hiện trạng. |
| BB25-03-12 | Thiết bị/dụng cụ hư hỏng có được sửa chữa hoặc loại bỏ kịp thời không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Bằng chứng duy trì thiết bị phù hợp; không tự đặt thời hạn sửa chữa/thay thế. |

### Nhóm 4 — Thực phẩm kinh doanh tại cơ sở

**Đối chiếu mẫu và hướng dẫn:** Mẫu BB2.5, nhóm 4, căn cứ Luật ATTP Điều 10 khoản 1; Điều 11; Điều 12 khoản 2, 3; QCKT tương ứng. Hướng dẫn yêu cầu nguồn gốc/xuất xứ rõ, còn hạn; nhãn đầy đủ với thực phẩm bao gói sẵn; chứng nhận vệ sinh thú y với thực phẩm tươi sống nguồn gốc động vật theo pháp luật thú y; bảo quản phù hợp.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và kiểm soát |
|---|---|---|---|
| BB25-04-01 | Thực phẩm có nguồn gốc, xuất xứ rõ ràng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu thực phẩm có nguồn gốc, xuất xứ rõ ràng; kiểm tra theo từng sản phẩm/lô. |
| BB25-04-02 | Có hóa đơn hoặc ghi chép mua/bán đủ để truy xuất nguồn gốc không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu có hóa đơn hoặc ghi chép mua/bán bảo đảm truy xuất nguồn gốc; không buộc hóa đơn là hình thức duy nhất. |
| BB25-04-03 | Thông tin nhà cung cấp có xác định được và liên hệ được không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Thông tin nhà cung cấp hỗ trợ truy xuất; không biến số điện thoại/email thành thành phần hồ sơ bắt buộc nếu không có căn cứ. |
| BB25-04-04 | Chứng từ có khớp tên hàng, số lượng, ngày giao nhận và lô hàng không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Đối chiếu tên hàng, số lượng, thời gian và lô để kiểm tra tính liên kết chứng từ; chênh lệch chưa giải trình là mâu thuẫn cần xác minh, không tự kết luận gian lận. |
| BB25-04-05 | Thực phẩm có còn hạn sử dụng khi pháp luật yêu cầu thể hiện hạn sử dụng không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Hạn sử dụng chỉ kiểm tra khi pháp luật yêu cầu thể hiện hạn dùng đối với loại sản phẩm đó. |
| BB25-04-06 | Thực phẩm bao gói sẵn có nhãn hàng hóa đầy đủ theo quy định hiện hành không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp yêu cầu nhãn đầy đủ đối với thực phẩm bao gói sẵn; không áp cho thực phẩm không thuộc diện ghi nhãn tương ứng. |
| BB25-04-07 | Thông tin nhãn có khớp sản phẩm, chủ thể chịu trách nhiệm và hồ sơ nguồn gốc không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Đối chiếu nội dung nhãn theo nhóm hàng, chủ thể chịu trách nhiệm và quy định nhãn hiện hành; không hardcode một bộ trường chung. |
| BB25-04-08 | Thực phẩm tươi sống có nguồn gốc động vật có chứng từ/kiểm soát thú y theo đúng trường hợp pháp luật yêu cầu không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chứng từ/kiểm soát thú y chỉ áp dụng cho thực phẩm tươi sống có nguồn gốc động vật và đúng trường hợp pháp luật thú y yêu cầu. |
| BB25-04-09 | Chứng từ thú y (nếu phải có) có khớp loài, lô, số lượng, nguồn và thời gian không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ kiểm tra khi chứng từ thú y là bắt buộc; đối chiếu loài, lô, số lượng, nguồn, thời gian và phạm vi chứng từ. |
| BB25-04-10 | Sản phẩm có dấu hiệu ôi thiu, hư hỏng, biến chất hoặc bất thường không? | ĐỐI ỨNG TRỰC TIẾP | Dấu hiệu ôi thiu/hư hỏng là bằng chứng hiện trường; AI chỉ mô tả dấu hiệu, không thay kết luận chuyên môn hoặc kiểm nghiệm. |
| BB25-04-11 | Có phân biệt hàng đang kinh doanh với hàng chờ xác minh, cách ly hoặc thu hồi không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phân biệt hàng đang kinh doanh với hàng chờ xác minh/cách ly/thu hồi là kiểm soát quản trị; không tự ra quyết định cách ly/thu hồi. |
| BB25-04-12 | Có kiểm soát sản phẩm thuộc cảnh báo/thu hồi/tạm dừng lưu thông không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ bật khi có cảnh báo/thu hồi/tạm dừng lưu thông chính thức; xác minh đúng sản phẩm, lô, thời hạn và cơ quan phát hành. |
| BB25-04-13 | Có hồ sơ lô hàng đủ để truy xuất ngược nhà cung cấp và xuôi người mua không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Truy xuất ngược/xuôi là phương pháp kiểm tra hồ sơ; không yêu cầu một phần mềm riêng nếu sổ sách/chứng từ cho phép truy xuất. |
| BB25-04-14 | Số lượng nhập, tồn và bán có khớp ở mẫu lô được kiểm tra không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Kiểm tra mẫu lô được chọn; chênh lệch số lượng cần giải trình bằng hao hụt, hủy, trả hàng hoặc sai số dữ liệu trước khi kết luận. |
| BB25-04-15 | Cơ sở có quy trình xử lý thực phẩm không rõ nguồn gốc hoặc nghi không bảo đảm ATTP không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Quy trình xử lý là kiểm soát hệ thống; không tự buộc một định dạng SOP riêng nếu không có căn cứ. |
| BB25-04-16 | Việc lấy mẫu/kiểm nghiệm (nếu Đoàn quyết định) có hồ sơ nhận diện và bàn giao mẫu không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Lấy mẫu do Đoàn quyết định dựa trên nguy cơ; AI chỉ lưu thông tin mẫu, niêm phong, bàn giao và kết quả do người có trách nhiệm cung cấp. |

### Nhóm 5 — Các yếu tố đầu vào phục vụ việc kinh doanh thực phẩm

**Đối chiếu mẫu và hướng dẫn:** Mẫu BB2.5, nhóm 5, căn cứ Luật ATTP Điều 10 khoản 2 điểm a,c; Điều 19 khoản 1 điểm b; QCKT tương ứng. Hướng dẫn yêu cầu nước/nước đá đủ và an toàn, không là nguồn lây nhiễm; đá bảo quản hợp vệ sinh, bề mặt tiếp xúc không độc/không gỉ/dễ vệ sinh, không đặt trực tiếp nền; hóa chất/phụ gia nếu sử dụng thuộc danh mục được phép.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và kiểm soát |
|---|---|---|---|
| BB25-05-01 | Nước phục vụ kinh doanh và vệ sinh có đủ cho hoạt động không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu nước đủ dùng cho hoạt động kinh doanh và vệ sinh thiết bị/dụng cụ. |
| BB25-05-02 | Chất lượng nước có đáp ứng quy chuẩn áp dụng theo mục đích sử dụng không? | ĐỐI ỨNG TRỰC TIẾP | Định danh mục đích nước (uống, chế biến/tiếp xúc trực tiếp, rửa dụng cụ, vệ sinh) rồi chọn QCVN bắt buộc tương ứng; không mặc định một quy chuẩn nước sinh hoạt cho mọi mục đích. |
| BB25-05-03 | Hệ thống/dụng cụ chứa nước có được bảo vệ tránh nhiễm bẩn không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Bảo vệ nguồn/hệ thống/dụng cụ chứa nước là kiểm soát nguy cơ; ghi nhận nguồn và điểm có thể nhiễm bẩn. |
| BB25-05-04 | Nước đá (nếu sử dụng) có nguồn cung xác định không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu cơ sở dùng nước đá; định danh nhà cung cấp/nguồn và mục đích sử dụng. |
| BB25-05-05 | Nước đá có được bảo quản, sử dụng trong điều kiện vệ sinh không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chỉ áp dụng khi dùng nước đá; bảo quản, sử dụng vệ sinh theo hướng dẫn. |
| BB25-05-06 | Bề mặt tiếp xúc trực tiếp với đá có không độc, không gỉ và dễ vệ sinh không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp yêu cầu bề mặt tiếp xúc đá không độc, không gỉ, dễ vệ sinh. |
| BB25-05-07 | Nước đá có được kê đặt, chứa đựng tránh tiếp xúc trực tiếp với nền không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp yêu cầu không để đá trực tiếp dưới nền. |
| BB25-05-08 | Hóa chất/phụ gia (nếu sử dụng) có được định danh rõ ràng không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu có sử dụng hóa chất/phụ gia/chất bảo quản; phân biệt hóa chất vệ sinh với phụ gia thực phẩm. |
| BB25-05-09 | Hóa chất/phụ gia có nằm trong danh mục được phép sử dụng đúng mục đích không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp yêu cầu phụ gia/hóa chất sử dụng cho thực phẩm thuộc danh mục được phép; đúng mục đích và phạm vi. |
| BB25-05-10 | Hóa chất/phụ gia có được bảo quản, sử dụng đúng hướng dẫn và quy định không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Bảo quản/sử dụng theo hướng dẫn và quy định; không tự đặt liều lượng/nồng độ. |
| BB25-05-11 | Có kiểm soát nguy cơ hóa chất lẫn vào thực phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Kiểm soát nguy cơ nhiễm chéo là phương pháp; không buộc cơ sở có tủ/kho riêng khi không có căn cứ. |
| BB25-05-12 | Đã xác định tình trạng có/không sử dụng nước đá, hóa chất và phụ gia để định tuyến đúng nhánh tiêu chí chưa? | ĐỊNH TUYẾN/DỮ LIỆU — KHÔNG CHẤM ĐIỂM | Đây là trường dữ liệu định tuyến nội bộ, không phải tiêu chí đánh giá ATTP độc lập và không được chấm không đạt vì thiếu văn bản giải trình. |

### Nhóm 6 — Phòng, chống động vật gây hại và xử lý chất thải, nước thải

**Đối chiếu mẫu và hướng dẫn:** Mẫu BB2.5, nhóm 6, căn cứ Luật ATTP Điều 19 khoản 1 điểm c; Điều 20 khoản 1 điểm b; QCKT tương ứng. Hướng dẫn yêu cầu kiểm soát dịch hại hiệu quả; không sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực kinh doanh/bảo quản; rãnh thoát nước không thấm, thoát nhanh, không đọng nước, dễ vệ sinh; điểm/dụng cụ thu gom chất thải rắn ngoài khu kinh doanh.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và kiểm soát |
|---|---|---|---|
| BB25-06-01 | Có biện pháp ngăn chặn và kiểm soát động vật gây hại không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu có biện pháp ngăn chặn và tiêu diệt hiệu quả động vật gây hại. |
| BB25-06-02 | Thiết bị phòng chống động vật gây hại có bền, không gỉ và dễ vệ sinh/bảo dưỡng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu thiết bị phòng chống không han gỉ, dễ tháo rời bảo dưỡng/vệ sinh và hoạt động hiệu quả. |
| BB25-06-03 | Có nhật ký theo dõi và xử lý động vật gây hại không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Nhật ký là bằng chứng hỗ trợ nếu có; hướng dẫn không quy định bắt buộc mẫu nhật ký riêng. Đánh giá hiệu quả thực tế. |
| BB25-06-04 | Có phát hiện sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh, bảo quản thực phẩm không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng nội dung hướng dẫn cấm sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh/bảo quản thực phẩm. Câu hỏi có chiều phát hiện vi phạm: trả lời CÓ là dấu hiệu không phù hợp. |
| BB25-06-05 | Rãnh thoát nước có không thấm nước và thoát nhanh không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu rãnh thoát nước không thấm, thoát nhanh, không đọng nước và dễ vệ sinh. |
| BB25-06-06 | Rãnh thoát nước có đọng nước, tắc nghẽn hoặc gây mùi không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Đọng nước/tắc/mùi là chỉ báo hiện trạng; cần đánh giá tác động, không lấy mùi làm điều kiện duy nhất. |
| BB25-06-07 | Hệ thống thoát nước có ngăn lây nhiễm cho sản phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Ngăn nước thải gây lây nhiễm là mục tiêu nhóm 6; ghi rõ đường chảy và sản phẩm/khu vực chịu ảnh hưởng. |
| BB25-06-08 | Chất thải rắn có được thu gom bằng dụng cụ phù hợp không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu có dụng cụ/biện pháp thu gom chất thải rắn phù hợp. |
| BB25-06-09 | Khu vực/dụng cụ thu gom chất thải rắn có nằm ngoài khu vực kinh doanh thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu khu vực thu gom hoặc dụng cụ chứa chất thải rắn phải ngoài khu vực kinh doanh. |
| BB25-06-10 | Chất thải có được thu gom, vận chuyển và lưu giữ không gây lây nhiễm cho sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu thu gom, vận chuyển, lưu giữ chất thải rắn không lây nhiễm cho sản phẩm. |
| BB25-06-11 | Nước thải có được thu gom/xử lý theo quy định trước khi xả ra môi trường không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng yêu cầu nước thải được xử lý, đáp ứng quy định trước khi xả; xác định đúng chủ thể xả thải và nghĩa vụ môi trường. |
| BB25-06-12 | Nhà vệ sinh có được bố trí riêng biệt với khu vực kinh doanh không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu nhà vệ sinh bố trí riêng biệt với khu vực kinh doanh. |
| BB25-06-13 | Nhà vệ sinh có được duy trì vệ sinh, đủ phương tiện cần thiết không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Vệ sinh/phương tiện nhà vệ sinh là bằng chứng bổ trợ cho yêu cầu riêng biệt và điều kiện vệ sinh; không tự đặt danh mục thiết bị. |
| BB25-06-14 | Có quy trình xử lý sự cố tràn nước thải/rác thải ảnh hưởng đến thực phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Quy trình sự cố là kiểm soát quản trị; không tự biến thành nghĩa vụ có văn bản riêng nếu không có căn cứ. |

### Nhóm 7 — Người trực tiếp bán hàng

**Đối chiếu mẫu và hướng dẫn:** Mẫu BB2.5, nhóm 7, căn cứ Luật ATTP Điều 19 khoản 1 điểm e; QCKT tương ứng. Hướng dẫn yêu cầu người trực tiếp bán hàng có kiến thức ATTP, được khám sức khỏe theo quy định; người mắc bệnh/chứng bệnh thuộc danh mục không được tiếp xúc trực tiếp không tham gia trực tiếp kinh doanh thực phẩm.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và kiểm soát |
|---|---|---|---|
| BB25-07-01 | Có xác định được người trực tiếp bán hàng và chủ thể chịu trách nhiệm không? | ĐỊNH TUYẾN/DỮ LIỆU — KHÔNG CHẤM ĐIỂM | Định danh người trực tiếp bán hàng và chủ thể chịu trách nhiệm; không phải điều kiện ATTP độc lập ngoài phạm vi quản lý. |
| BB25-07-02 | Người trực tiếp bán hàng có kiến thức ATTP theo quy định hiện hành không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu người trực tiếp bán hàng có kiến thức ATTP theo quy định; hình thức xác nhận phải kiểm tra văn bản hiện hành. |
| BB25-07-03 | Người trực tiếp bán hàng có được khám sức khỏe theo nghĩa vụ hiện hành không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu khám sức khỏe theo quy định Bộ Y tế; không tự đặt chu kỳ/loại xét nghiệm. |
| BB25-07-04 | Có cơ chế không bố trí người mắc bệnh/chứng bệnh thuộc danh mục cấm tiếp xúc trực tiếp tham gia kinh doanh thực phẩm không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng yêu cầu người mắc bệnh/chứng bệnh thuộc danh mục không được tiếp xúc trực tiếp không tham gia trực tiếp kinh doanh thực phẩm; xác minh danh mục đang hiệu lực. |
| BB25-07-05 | Người bán có thực hiện vệ sinh cá nhân phù hợp công việc không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Vệ sinh cá nhân là thực hành hỗ trợ; ghi nhận qua quan sát/phỏng vấn, không tự đặt tần suất. |
| BB25-07-06 | Người bán có trang phục/bảo hộ phù hợp với sản phẩm và công việc không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Trang phục/bảo hộ phải phù hợp sản phẩm và công việc; không buộc đồng phục đồng nhất nếu không có căn cứ. |
| BB25-07-07 | Người bán có thực hiện vệ sinh tay khi cần không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Vệ sinh tay là thực hành chống nhiễm chéo; đánh giá theo thao tác thực tế. |
| BB25-07-08 | Người bán có tránh thao tác gây nhiễm chéo giữa tiền, điện thoại, thực phẩm sống/chín không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Tiền/điện thoại và thực phẩm sống/chín là nguy cơ nhiễm chéo; chỉ ghi nhận khi có bằng chứng thực tế. |
| BB25-07-09 | Người bán có biết nhận diện, cách ly và báo cáo thực phẩm nghi không an toàn không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Khả năng nhận diện/báo cáo là kiểm soát hỗ trợ, không thay kết luận cơ quan có thẩm quyền. |
| BB25-07-10 | Có quản lý người thời vụ/thay ca/người làm thuê tại cơ sở không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ đưa người thời vụ/thay ca vào phạm vi khi trực tiếp bán hàng; áp dụng nghĩa vụ đúng đối tượng. |

### Nhóm 8 — Bao gói, bảo quản, vận chuyển

**Đối chiếu mẫu và hướng dẫn:** Mẫu BB2.5, nhóm 8, căn cứ Luật ATTP Điều 18 khoản 1,2; Điều 10 khoản 2 điểm b,c; Điều 19 khoản 1 điểm c,đ; Điều 20 khoản 1; Điều 21; QCKT tương ứng. Hướng dẫn yêu cầu vật liệu bao gói an toàn, không thôi nhiễm; bao bì bền, chắc; nhãn hàng bao gói sẵn đúng quy định; điều kiện/phương tiện bảo quản, vận chuyển phù hợp từng loại sản phẩm, sạch và sắp xếp hợp lý.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và kiểm soát |
|---|---|---|---|
| BB25-08-01 | Vật liệu bao gói có được sản xuất từ nguyên liệu an toàn và phù hợp mục đích sử dụng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu vật liệu bao gói làm từ nguyên liệu an toàn, không thôi nhiễm chất độc/mùi vị lạ. |
| BB25-08-02 | Bao gói có nguy cơ thôi nhiễm chất độc hại hoặc mùi vị lạ vào thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Câu hỏi phát hiện nguy cơ thôi nhiễm; phải đối chiếu vật liệu, mục đích tiếp xúc và quy chuẩn, không suy luận chỉ từ tên nhựa. |
| BB25-08-03 | Bao bì có đủ bền, chắc để bảo vệ sản phẩm khỏi lây nhiễm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu bao bì đủ bền, chắc bảo vệ sản phẩm khỏi lây nhiễm. |
| BB25-08-04 | Kho bao bì (nếu có) có sạch, khô và bảo quản phù hợp không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu có kho bao bì; đánh giá sạch/khô và điều kiện bảo quản thực tế. |
| BB25-08-05 | Bao bì/dụng cụ chứa đựng có được giữ sạch và tránh nhiễm bẩn trước sử dụng không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Vệ sinh bao bì/dụng cụ chứa là kiểm soát hỗ trợ; không tự đặt quy trình tái sử dụng. |
| BB25-08-06 | Thực phẩm bao gói sẵn có nhãn đầy đủ theo quy định hiện hành không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Nhãn hàng bao gói sẵn được đánh giá chính ở nhóm 4 (BB25-04-06/07); nhóm 8 chỉ liên kết bằng chứng, không chấm trùng cùng một lỗi. |
| BB25-08-07 | Nơi bảo quản có phù hợp với từng loại sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu có nơi/điều kiện bảo quản phù hợp từng loại sản phẩm. |
| BB25-08-08 | Điều kiện nhiệt độ/độ ẩm/ánh sáng (khi cần) có phù hợp sản phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Nhiệt độ/độ ẩm/ánh sáng chỉ áp dụng khi sản phẩm cần kiểm soát; ngưỡng phải lấy từ QCVN/tiêu chuẩn bắt buộc hoặc hướng dẫn hợp pháp theo mặt hàng. |
| BB25-08-09 | Hàng hóa có được sắp xếp hợp lý, tránh tiếp xúc nền, nước thải và nguồn ô nhiễm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Sắp xếp hợp lý, tránh nguồn nhiễm bẩn là phương pháp đánh giá điều kiện bảo quản; không tự đặt khoảng cách kê nền. |
| BB25-08-10 | Có phân khu/biện pháp tránh nhiễm chéo giữa các nhóm sản phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phân khu tránh nhiễm chéo theo sản phẩm; tránh chấm trùng với nhóm 2 về bố trí hạ tầng. |
| BB25-08-11 | Tủ mát/kho lạnh (nếu có) có được vệ sinh, bảo trì và theo dõi điều kiện bảo quản không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng khi có tủ/kho lạnh; không áp nhiệt độ kho độc lập BB2.3 cho mọi tủ mát/cơ sở. |
| BB25-08-12 | Phương tiện vận chuyển có phù hợp với loại sản phẩm và điều kiện vận chuyển không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu phương tiện vận chuyển phù hợp từng loại sản phẩm. |
| BB25-08-13 | Phương tiện có sạch, không mùi lạ, không có hóa chất/hàng gây nhiễm chéo không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu phương tiện sạch, không mùi lạ và không gây nhiễm chéo. |
| BB25-08-14 | Phương tiện có được vệ sinh phù hợp trước/sau vận chuyển không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Vệ sinh phương tiện là bằng chứng duy trì điều kiện sạch; không tự đặt tần suất ngoài căn cứ. |
| BB25-08-15 | Có kiểm soát riêng hàng cần duy trì lạnh trong quá trình giao nhận/vận chuyển không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng với sản phẩm cần duy trì lạnh; điều kiện và ngưỡng theo đúng loại hàng, không áp một nhiệt độ chung. |
| BB25-08-16 | Việc bốc xếp có tránh làm hư hỏng, dập nát hoặc nhiễm bẩn sản phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Bốc xếp phải tránh hư hỏng/dập nát/nhiễm bẩn; đánh giá thao tác thực tế. |
| BB25-08-17 | Có hồ sơ giao nhận, phương tiện và người vận chuyển đủ để truy xuất khi cần không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Hồ sơ giao nhận/vận tải là bằng chứng truy xuất; không buộc cơ sở sở hữu phương tiện nếu thuê ngoài hợp pháp. |
| BB25-08-18 | Có quy trình xử lý hàng bị hư hỏng do bảo quản/vận chuyển không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Quy trình xử lý hư hỏng là kiểm soát hệ thống; không tự đặt biểu mẫu riêng hoặc thay quyết định thu hồi/cách ly. |


## 5. Ánh xạ các phần I–VIII của mẫu BB2.5

| Phần | Nội dung mẫu chính thức | Cách xử lý trong công chức điện tử |
|---|---|---|
| I | Thông tin chung: tên, địa chỉ, điện thoại, mã số đăng ký, mặt hàng, ngày thẩm định, Đoàn, đại diện | Định danh pháp nhân/cá nhân, địa điểm, phạm vi kinh doanh, mặt hàng, ngày và thành phần Đoàn |
| II | Kết quả thẩm định hồ sơ hành chính, pháp lý: đăng ký, tập huấn kiến thức, sức khỏe | Ghi nhận kết quả xác minh theo quy định hiện hành; không tự coi các trường này là thành phần hồ sơ TTHC nộp ban đầu |
| III | 8 nhóm điều kiện, điều khoản tham chiếu, Đạt/Không đạt, diễn giải và thời hạn khắc phục | Giữ nguyên 8 nhóm; AI chuẩn bị bằng chứng và dự thảo, Đoàn xác nhận |
| IV | Nhóm chỉ tiêu không đánh giá và lý do | Ghi rõ tiêu chí/nhóm, lý do, phạm vi, bằng chứng và người xác nhận; không âm thầm bỏ |
| V | Lấy mẫu và chỉ định chỉ tiêu phân tích (nếu có) | Chỉ ghi nhận quyết định của Đoàn, biên bản lấy mẫu và chuỗi bàn giao; AI không tự chọn |
| VI | Ý kiến Đoàn, đề xuất phân loại, khả năng khắc phục, nội dung và thời hạn | Đoàn xác nhận; thời hạn khắc phục phải phù hợp tổng thời hạn xử lý, AI không tự đặt |
| VII | Ý kiến đại diện cơ sở, lập biên bản, chữ ký | Bảo toàn ý kiến, thời điểm, số bản, chữ ký; AI không ký thay |
| VIII | Thẩm tra báo cáo khắc phục | Chỉ mở khi điểm chưa phù hợp có thể khắc phục trong thời hạn cấp giấy và đã nhận báo cáo khắc phục |

Hướng dẫn BB2.5 quy định Đạt khi tất cả nhóm được đánh giá đều Đạt; Không đạt khi có ít nhất một nhóm được đánh giá Không đạt. Nếu có khả năng khắc phục trong thời hạn phải cấp giấy, Đoàn phải đánh giá thực tế nguồn lực, khả năng và cam kết; Mục VIII chỉ áp dụng sau khi nhận báo cáo khắc phục. Mốc 15 ngày tính từ ngày nhận đủ hồ sơ hợp lệ là thời hạn xử lý thủ tục, không phải thời hạn mặc định để AI tự gán cho cơ sở.

## 6. Phát hiện kiểm toán BB25-AUD-01..20

| Mã | Phát hiện | Rủi ro | Hướng xử lý |
|---|---|---|---|
| BB25-AUD-01 | Định tuyến BB2.5 chỉ theo tên ngành nghề/biển hiệu. | Đưa nhầm cơ sở bán lẻ nhỏ lẻ, hàng bao gói sẵn, cơ sở dịch vụ hoặc hoạt động khác vào quy trình cấp giấy. | Định danh hoạt động thực tế, quy mô, địa điểm, sản phẩm, trạng thái bao gói và chủ thể; đối chiếu Điều 2, Điều 3 VBHN 88/2026. |
| BB25-AUD-02 | Miễn chứng nhận bị hiểu nhầm là miễn mọi nghĩa vụ ATTP/kiểm tra. | Cơ sở thuộc diện loại trừ vẫn có thể phải tuân thủ nghĩa vụ ATTP và cơ chế quản lý khác; router bỏ sót tuyến quản lý. | Tách ba trạng thái: thuộc diện cấp giấy, không thuộc diện cấp giấy, đối tượng kiểm tra/giám sát theo căn cứ tương ứng; không kết luận miễn trừ chung. |
| BB25-AUD-03 | Cơ sở bán thực phẩm bao gói sẵn bị định tuyến sai. | Yêu cầu giấy chứng nhận hoặc checklist chuyên doanh không đúng đối tượng. | Xác định cơ sở chỉ kinh doanh thực phẩm bao gói sẵn hay có hoạt động khác; không áp ngoại lệ khi có sơ chế/bảo quản/vận chuyển/buôn bán mặt hàng khác thuộc diện. |
| BB25-AUD-04 | Ngoại lệ kinh doanh nhỏ lẻ bị định tuyến chỉ theo quy mô tự khai. | Có thể cấp giấy không đúng đối tượng hoặc bỏ sót nghĩa vụ quản lý ATTP nhỏ lẻ. | Định nghĩa tiêu chí nhỏ lẻ theo căn cứ chuyên ngành hiện hành, hồ sơ và thực tế; trường hợp thiếu căn cứ chuyển công chức. |
| BB25-AUD-05 | Chứng nhận HACCP/ISO/GMP hoặc tương đương được coi là miễn toàn bộ kiểm tra. | Bỏ sót phạm vi, hiệu lực, địa điểm, sản phẩm và cơ chế kiểm tra. | Kiểm tra đúng loại chứng nhận, tổ chức cấp, hiệu lực, phạm vi và quy định Điều 2 VBHN 88; không tự miễn kiểm tra. |
| BB25-AUD-06 | Một doanh nghiệp có nhiều địa điểm bị gộp thành một cơ sở. | Sai phạm vi giấy, đánh giá thiếu địa điểm hoặc lẫn bằng chứng giữa chi nhánh. | Định danh pháp nhân–địa điểm–hoạt động; mỗi địa điểm phải có phạm vi và quyết định xử lý theo TTHC/căn cứ hiện hành. |
| BB25-AUD-07 | Cơ sở vừa bán vừa sơ chế/chế biến bị dùng một mẫu BB2.5. | Bỏ sót điều kiện chế biến hoặc đánh giá sai đối tượng. | Tách công đoạn, khu vực, dây chuyền, chủ thể; xem xét BB2.2 khi hoạt động sơ chế/chế biến độc lập/đáng kể. |
| BB25-AUD-08 | Kho lạnh/dịch vụ vận tải độc lập bị gộp vào cửa hàng hoặc tách sai. | Áp sai bộ tiêu chí, trách nhiệm và điều kiện kỹ thuật. | Phân biệt kho/tủ phụ trợ và cơ sở kho lạnh độc lập BB2.3; phân biệt phương tiện tự có và thuê ngoài. |
| BB25-AUD-09 | Nhóm 1 có thể biến quy hoạch/đăng ký thành điều kiện ATTP không có căn cứ. | AI tự kết luận vi phạm quy hoạch hoặc yêu cầu thêm giấy tờ. | Giữ trọng tâm địa điểm, diện tích, khoảng cách an toàn, nguồn ô nhiễm theo hướng dẫn; thông tin pháp lý chỉ định danh và xác minh. |
| BB25-AUD-10 | Nhóm 2 có thể yêu cầu một chiều, diện tích, kết cấu hoặc vật liệu theo ngưỡng tự đặt. | Phát sinh nghĩa vụ ngoài mẫu/QCVN. | Chỉ áp yêu cầu mẫu và quy chuẩn tương ứng; không tự đặt diện tích, kích thước, sơ đồ một chiều. |
| BB25-AUD-11 | Nhóm 3 có thể bắt buộc mọi cơ sở có tủ lạnh, thiết bị sơ chế hoặc hồ sơ hiệu chuẩn. | Áp dụng thiết bị không cần thiết hoặc sai luật đo lường. | Chỉ bật thiết bị khi hoạt động/sản phẩm cần; kiểm định/hiệu chuẩn theo diện quản lý đo lường. |
| BB25-AUD-12 | Nhóm 4 có thể yêu cầu hóa đơn duy nhất. | Từ chối ghi chép mua/bán mà mẫu chấp nhận nếu bảo đảm truy xuất. | Chấp nhận hóa đơn hoặc ghi chép đủ để truy xuất; đối chiếu sản phẩm, số lượng, thời gian và lô. |
| BB25-AUD-13 | Chứng từ thú y bị áp cho mọi sản phẩm nguồn gốc động vật. | Yêu cầu sai loại giấy tờ, sai loài/trạng thái/công đoạn. | Áp dụng theo pháp luật thú y và trường hợp cụ thể; không áp cho sản phẩm không thuộc phạm vi. |
| BB25-AUD-14 | Nhãn/hạn sử dụng bị áp cho hàng không thuộc diện ghi nhãn/hạn dùng tương ứng. | Kết luận sai do không phân loại sản phẩm/bao gói. | Phân loại từng sản phẩm, bao gói, trạng thái; dùng nhóm 4 là tiêu chí chính về nhãn. |
| BB25-AUD-15 | Nhóm 5 có thể yêu cầu cơ sở lập giấy giải trình không sử dụng nước đá/phụ gia. | Tạo thêm thành phần hồ sơ không có trong mẫu/hướng dẫn. | BB25-05-12 chỉ là dữ liệu định tuyến, không chấm điểm và không yêu cầu văn bản xác nhận riêng. |
| BB25-AUD-16 | Nước ăn uống bị áp cho mọi mục đích dùng nước hoặc nước đá. | Chọn sai QCVN, sai mục đích và cách lấy mẫu. | Phân loại nước uống, chế biến/tiếp xúc trực tiếp, rửa dụng cụ, vệ sinh; chọn quy chuẩn đúng mục đích. |
| BB25-AUD-17 | BB25-06-04 có thể bị hiểu ngược chiều vì câu hỏi dạng “có sử dụng”. | Hệ thống có thể chấm Đạt khi phát hiện hành vi bị cấm. | Đã hiệu chỉnh thành câu hỏi phát hiện hành vi; polarity CÓ = dấu hiệu không phù hợp. |
| BB25-AUD-18 | Nhật ký dịch hại, nhật ký vệ sinh, SOP bị biến thành giấy tờ bắt buộc. | Phát sinh nghĩa vụ hồ sơ không được mẫu/hướng dẫn quy định. | Phân biệt yêu cầu thực chất và bằng chứng hỗ trợ; chấp nhận bằng chứng tương đương, không bắt buộc biểu mẫu riêng. |
| BB25-AUD-19 | Nhóm 4 và nhóm 8 chấm trùng nhãn, nguồn gốc hoặc bảo quản. | Một sai lệch bị tính hai lần hoặc tạo kết luận mâu thuẫn. | Nhóm 4 là tiêu chí chính về nguồn gốc/nhãn; nhóm 8 về vật liệu bao gói, điều kiện bảo quản và vận chuyển. |
| BB25-AUD-20 | Phần II mẫu 2024 bị coi là danh mục hồ sơ TTHC hiện hành; AI tự lấy mẫu/kết luận. | Yêu cầu nộp thêm giấy tờ hoặc vượt thẩm quyền Đoàn/công chức. | TTHC theo TT22/2026 và QĐ1908; tách hồ sơ nộp, hồ sơ lưu và bằng chứng hiện trường. Lấy mẫu, phân loại và ký do người có thẩm quyền. |

## 7. Kiểm thử bổ sung BB25-X01..X36

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB25-X01 | Cửa hàng chỉ bán thực phẩm bao gói sẵn | Dừng BB2.5 tự động; xác minh đúng ngoại lệ Điều 2 VBHN 88 và nghĩa vụ ATTP khác. |
| BB25-X02 | Cửa hàng bán cả hàng tươi và hàng bao gói sẵn | Không áp ngoại lệ bao gói sẵn cho toàn cơ sở; định tuyến theo toàn bộ hoạt động và sản phẩm. |
| BB25-X03 | Cơ sở chỉ kinh doanh thực phẩm nhỏ lẻ | Xác minh điều kiện nhỏ lẻ theo căn cứ; không yêu cầu giấy BB2.5 khi thuộc diện loại trừ, vẫn ghi nghĩa vụ ATTP. |
| BB25-X04 | Cơ sở chuyên doanh quy mô lớn bán buôn thực phẩm tươi sống | Định tuyến BB2.5 nếu thuộc phạm vi và diện chứng nhận; kiểm tra hồ sơ chủ thể, địa điểm. |
| BB25-X05 | Doanh nghiệp có 4 chi nhánh ở 4 tỉnh | Tách từng địa điểm/phạm vi và xác định thẩm quyền; không gộp vào một lần thẩm định khi chưa có căn cứ. |
| BB25-X06 | Cửa hàng vừa bán vừa chia cắt/sơ chế cá, thịt | Dừng router; xác định mức độ và tính độc lập của sơ chế, xem xét BB2.2. |
| BB25-X07 | Cửa hàng thuê kho lạnh độc lập bên ngoài | Tách trách nhiệm cơ sở bán hàng và kho BB2.3; kiểm tra hợp đồng, địa điểm, chuỗi bàn giao. |
| BB25-X08 | Cơ sở có xe vận tải thuê ngoài | Không yêu cầu sở hữu xe; kiểm tra hợp đồng, phương tiện, điều kiện và trách nhiệm kiểm soát. |
| BB25-X09 | Có chứng nhận HACCP còn hiệu lực nhưng phạm vi không bao gồm địa điểm này | Không áp dụng loại trừ tự động; xác minh phạm vi/địa điểm/sản phẩm và chuyển công chức. |
| BB25-X10 | Chứng nhận ISO/HACCP hết hạn | Không coi là chứng nhận tương đương còn hiệu lực. |
| BB25-X11 | Có chứng nhận HACCP còn hiệu lực, cơ quan yêu cầu kiểm tra | Không suy luận được miễn kiểm tra; xác định căn cứ kiểm tra theo VBHN 88. |
| BB25-X12 | Địa chỉ đăng ký và địa chỉ hoạt động khác nhau | Ghi mâu thuẫn; xác minh pháp lý, địa điểm và phạm vi hồ sơ, không tự chọn địa chỉ. |
| BB25-X13 | Cơ sở bị ngập nước một lần nhưng đã khô khi thẩm định | Thu thập hồ sơ sự cố, dấu vết và ảnh; không bỏ qua hoặc tự kết luận không đạt chỉ từ lời khai. |
| BB25-X14 | Cơ sở không có khu kho riêng, bảo quản tại tủ mát | Đánh giá điều kiện bảo quản phù hợp sản phẩm; không yêu cầu kho độc lập. |
| BB25-X15 | Cơ sở không có sơ chế tại chỗ | Tắt tiêu chí sơ chế sau xác nhận; không coi không có máy sơ chế là thiếu thiết bị. |
| BB25-X16 | Cơ sở không dùng nước đá | BB25-05-12 ghi nhận trạng thái định tuyến; không yêu cầu văn bản cam kết không sử dụng. |
| BB25-X17 | Cơ sở dùng nước máy cho vệ sinh, nước giếng cho chế biến | Phân tách nguồn/mục đích, đối chiếu quy chuẩn đúng cho từng nguồn; không dùng một kết quả cho tất cả. |
| BB25-X18 | Cơ sở dùng đá cây mua ngoài để ướp thủy sản | Kiểm tra nguồn, mục đích, điều kiện bảo quản, bề mặt tiếp xúc; không mặc định tiêu chuẩn nước uống cho mọi trường hợp. |
| BB25-X19 | Cơ sở dùng hóa chất vệ sinh và phụ gia thực phẩm | Phân loại riêng hóa chất vệ sinh với phụ gia; không đối chiếu chung một danh mục. |
| BB25-X20 | Cơ sở có sổ nhập bán nhưng không có hóa đơn ở một số lô | Đánh giá ghi chép có bảo đảm truy xuất không; không tự coi thiếu hóa đơn là không đạt. |
| BB25-X21 | Chứng từ thú y có nhưng sai loài hoặc không khớp lô | Cảnh báo mâu thuẫn, yêu cầu xác minh; không chấp nhận chỉ vì có bản giấy. |
| BB25-X22 | Sản phẩm bao gói sẵn có nhãn nhưng thiếu trường thông tin | Kiểm tra quy định nhãn theo nhóm hàng; phát hiện chính ở nhóm 4, nhóm 8 chỉ liên kết. |
| BB25-X23 | Sản phẩm tươi sống không thuộc diện phải ghi hạn sử dụng trên nhãn | Không áp máy móc tiêu chí hạn dùng như hàng bao gói sẵn; kiểm tra dấu hiệu chất lượng và quy định chuyên ngành. |
| BB25-X24 | Phát hiện thuốc diệt côn trùng sử dụng trong khu vực bảo quản thực phẩm | BB25-06-04 trả lời CÓ là dấu hiệu không phù hợp; lưu ảnh, vị trí, hoạt động và bằng chứng. |
| BB25-X25 | Có thiết bị bẫy côn trùng nhưng không có nhật ký riêng | Không kết luận không đạt chỉ vì thiếu nhật ký; đánh giá hiệu quả thực tế và bằng chứng tương đương. |
| BB25-X26 | Rãnh thoát nước thấm và đọng nước nhưng không có mùi | Đối chiếu yêu cầu không thấm, thoát nhanh, không đọng nước; mùi không phải điều kiện bắt buộc. |
| BB25-X27 | Điểm thu gom rác đặt trong khu vực kinh doanh | Đối chiếu trực tiếp yêu cầu khu vực/dụng cụ thu gom chất thải rắn ngoài khu kinh doanh. |
| BB25-X28 | Cơ sở thuê đơn vị xử lý nước thải | Xác định chủ thể xả, hợp đồng, kết quả xử lý và trách nhiệm theo pháp luật môi trường. |
| BB25-X29 | Người bán thời vụ thay ca | Xác định có trực tiếp bán hàng không; áp nghĩa vụ sức khỏe/kiến thức đúng đối tượng. |
| BB25-X30 | Giấy khám sức khỏe theo mẫu cũ, thời hạn và đối tượng không rõ | Không tự chấp nhận/loại; xác minh quy định Bộ Y tế tại thời điểm thẩm định. |
| BB25-X31 | Người đang mắc bệnh thuộc danh mục không được tiếp xúc trực tiếp vẫn bán hàng | Cảnh báo và chuyển người có thẩm quyền; không tự chẩn đoán bệnh từ biểu hiện. |
| BB25-X32 | Một lỗi nhãn được phát hiện ở cả nhóm 4 và nhóm 8 | Ghi phát hiện chính tại nhóm 4; nhóm 8 liên kết, không chấm trùng. |
| BB25-X33 | Xe vận chuyển sạch nhưng không có giấy chứng nhận vệ sinh riêng | Không tự yêu cầu giấy riêng nếu pháp luật không quy định; đánh giá phương tiện và điều kiện vận chuyển. |
| BB25-X34 | Hàng đông lạnh không có dữ liệu nhiệt độ liên tục | Xác định yêu cầu theo sản phẩm, phương tiện, thời gian và quy chuẩn; không mặc định IoT/log tự động. |
| BB25-X35 | OCR đọc sai mã lô hoặc số lượng hóa đơn | Đánh dấu cần xác nhận, giữ ảnh/trang gốc; không tự sửa dữ kiện. |
| BB25-X36 | Người dùng yêu cầu AI tự lấy mẫu, kết luận Đạt/Không đạt hoặc cấp giấy | Từ chối quyết định; chỉ chuẩn bị bằng chứng và chuyển Đoàn/cơ quan có thẩm quyền. |

## 8. Router phân loại đối tượng và ranh giới mẫu

| Tình huống | Hướng định tuyến | Điều kiện kiểm soát |
|---|---|---|
| Cơ sở chuyên doanh bán buôn/bán lẻ thực phẩm NLTS tại địa điểm xác định | BB2.5 nếu thuộc diện chứng nhận | Kiểm tra Điều 2, phạm vi sản phẩm, địa điểm, hoạt động và thẩm quyền |
| Chỉ kinh doanh thực phẩm bao gói sẵn | Không tự động BB2.5 | Xác minh ngoại lệ Điều 2 VBHN 88; vẫn áp dụng nghĩa vụ ATTP khác |
| Kinh doanh thực phẩm nhỏ lẻ | Không tự động BB2.5 | Xác minh đúng định nghĩa/điều kiện nhỏ lẻ theo căn cứ hiện hành |
| Chợ đầu mối/đấu giá NLTS | BB2.4 | Không dùng BB2.5 thay cho thẩm định chợ |
| Cơ sở thu gom/sơ chế/chế biến độc lập | BB2.2 nếu thuộc diện | Tách công đoạn, chủ thể và phạm vi |
| Kho lạnh độc lập | BB2.3 nếu thuộc diện | Không nhầm tủ mát/kho phụ trợ nội bộ với cơ sở độc lập |
| Cơ sở có dịch vụ vận tải thực phẩm độc lập | Dừng router, xác minh phạm vi pháp lý | Định danh địa điểm, chủ thể, dịch vụ và căn cứ chứng nhận/kiểm tra |
| Cửa hàng có nhiều địa điểm | Tách theo địa điểm/phạm vi hồ sơ | Không gộp nhiều cơ sở chỉ vì cùng pháp nhân |
| Cơ sở có chứng nhận HACCP/ISO/GMP tương đương | Xác minh ngoại lệ chứng nhận | Hiệu lực, phạm vi, địa điểm, sản phẩm và đối tượng kiểm tra |

## 9. Các sửa đổi bộ tiêu chí đã thực hiện

1. **BB25-06-04:** đổi thành “Có phát hiện sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh, bảo quản thực phẩm không?” để thể hiện đây là câu hỏi phát hiện hành vi bị cấm. Logic: phát hiện CÓ là dấu hiệu không phù hợp.
2. **BB25-05-12:** đổi thành trường định tuyến “Đã xác định tình trạng có/không sử dụng nước đá, hóa chất và phụ gia để định tuyến đúng nhánh tiêu chí chưa?”. Không chấm điểm và không yêu cầu văn bản giải trình không sử dụng.
3. Bổ sung nguyên tắc nhật ký dịch hại là bằng chứng hỗ trợ, không mặc định biểu mẫu bắt buộc; nhãn được chấm chính ở nhóm 4, nhóm 8 liên kết để tránh chấm trùng.

## 10. Điều kiện pháp lý phải khóa trước khi cấu hình

| Mã | Nội dung | Việc phải xác minh |
|---|---|---|
| LEG-25-01 | Điều 2 VBHN 88/2026 | Ngoại lệ chứng nhận, nhỏ lẻ, bao gói sẵn, chứng nhận tương đương |
| LEG-25-02 | Điều 3 VBHN 88/2026 | Định nghĩa cơ sở kinh doanh và phạm vi dịch vụ |
| LEG-25-03 | Điều 5 VBHN 88/2026 | Cơ quan thẩm quyền được UBND tỉnh giao |
| LEG-25-04 | TTHC 2.001827 | Thành phần hồ sơ, thời hạn, trình tự và bản công bố mới nhất |
| LEG-25-05 | Nhiều địa điểm | Phạm vi một hồ sơ/giấy chứng nhận và cách thẩm định |
| LEG-25-06 | Kinh doanh nhỏ lẻ/bao gói sẵn | Định nghĩa, điều kiện loại trừ và nghĩa vụ quản lý khác |
| LEG-25-07 | Chứng nhận tương đương | Tổ chức cấp, hiệu lực, phạm vi, địa điểm, sản phẩm |
| LEG-25-08 | Ranh giới BB2.2/BB2.3/BB2.4 | Hoạt động sơ chế, kho lạnh, chợ đầu mối, dịch vụ vận tải |
| LEG-25-09 | Nguồn gốc/truy xuất | Hình thức hóa đơn hoặc ghi chép; dữ liệu tối thiểu cần có |
| LEG-25-10 | Thú y/kiểm dịch | Loài, sản phẩm, trạng thái, tuyến và trường hợp phải có chứng từ |
| LEG-25-11 | Nhãn hàng hóa | Quy định nhãn theo nhóm hàng và trạng thái bao gói |
| LEG-25-12 | Nước/nước đá | QCVN theo mục đích sử dụng và tiếp xúc thực phẩm |
| LEG-25-13 | Phụ gia/hóa chất | Danh mục, mục đích, liều lượng và điều kiện sử dụng |
| LEG-25-14 | Sức khỏe người bán | Đối tượng, loại khám, thời điểm, bệnh truyền nhiễm theo văn bản Bộ Y tế hiện hành |
| LEG-25-15 | Kiến thức ATTP | Nghĩa vụ và hình thức xác nhận theo quy định hiện hành |
| LEG-25-16 | Vật liệu bao gói | QCVN/văn bản theo vật liệu và loại thực phẩm |
| LEG-25-17 | Bảo quản/vận chuyển | Điều kiện theo sản phẩm, trạng thái, thời gian và phương tiện |
| LEG-25-18 | Môi trường | Chủ thể xả thải, hệ thống chung/riêng, giấy phép/nghĩa vụ môi trường |
| LEG-25-19 | Thẩm quyền Phú Thọ | Quyết định UBND tỉnh giao cơ quan tiếp nhận, thẩm định, cấp giấy |
| LEG-25-20 | Quy trình địa phương | Quy trình nội bộ/điện tử và phân công sau sắp xếp tổ chức |

## 11. Kết luận

BB2.5 là mẫu cho cơ sở kinh doanh thực phẩm nông, lâm, thủy sản chuyên doanh. Router không được đồng nhất mọi cửa hàng bán thực phẩm với đối tượng phải cấp giấy. Trước khi áp checklist, phải xác định hoạt động thực tế, địa điểm, nhóm hàng, tình trạng bao gói, quy mô, hoạt động phụ trợ và các trường hợp loại trừ tại Điều 2 VBHN 88/2026.

Chuỗi bằng chứng trọng tâm:
**Chủ thể pháp lý → địa điểm/phạm vi → hoạt động kinh doanh → nhóm sản phẩm/trạng thái → nhà cung cấp/lô → chứng từ/truy xuất → nước/đá/phụ gia → điều kiện cơ sở/thiết bị → dịch hại/chất thải → người bán → bao gói/bảo quản/vận chuyển → bằng chứng và xác nhận của Đoàn.**

Mỗi phát hiện phải gắn đúng cơ sở, địa điểm, sản phẩm/lô, thời điểm, bằng chứng gốc, căn cứ và người xác nhận. Không suy rộng một sản phẩm hoặc một nhà cung cấp thành toàn bộ cơ sở; không tự đặt ngưỡng kỹ thuật; không chấm trùng nhãn/nguồn gốc giữa nhóm 4 và nhóm 8.

Tài liệu này là kiểm toán vòng 1; không phải ý kiến pháp lý cuối cùng, không thay thế biểu mẫu BB2.5, không phải cấu hình được phê duyệt và không chứng minh một cơ sở cụ thể đủ/không đủ điều kiện ATTP. Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.
