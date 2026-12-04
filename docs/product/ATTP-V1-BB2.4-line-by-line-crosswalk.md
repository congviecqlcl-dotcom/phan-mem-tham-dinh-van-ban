# ĐỐI CHIẾU TỪNG DÒNG BIỂU MẪU VÀ KIỂM TOÁN TIÊU CHÍ — BB2.4 CHỢ ĐẦU MỐI, ĐẤU GIÁ THỰC PHẨM NÔNG, LÂM, THỦY SẢN

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 02/12/2026
- Bộ tiêu chí nguồn đã rà soát: `docs/product/ATTP-V1-BB2.4-programmable-criteria.md`
- SHA bộ tiêu chí sau hiệu chỉnh: `e695a34a8864fe6a0a53af619cdc9f2c4eeb7719`
- Nguồn biểu mẫu/hướng dẫn: TT17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.4 và hướng dẫn BB2.4; Công báo số 1329+1330 ngày 12/12/2024.
- Trạng thái: kiểm toán nghiệp vụ/pháp lý vòng 1; chưa phê duyệt cấu hình chạy thật.

## 1. Kết luận điều hành

Kiểm tra nhánh `safety-review/attp-audit-hardening` xác nhận:
- Tài liệu `ATTP-V1-BB2.4-line-by-line-crosswalk.md` **chưa tồn tại**.
- Bộ tiêu chí lập trình BB2.4 đã tồn tại; không tạo lại bộ tiêu chí.
- Đã hiệu chỉnh một câu tiêu chí về thuốc/động vật diệt chuột, côn trùng để bám sát hướng dẫn BB2.4; bổ sung quy tắc chống chấm trùng và phân biệt trách nhiệm chủ thể.
- Đã đối chiếu **130/130 mã tiêu chí** với 8 nhóm chính thức.

Kiểm đếm:
- 8 nhóm chính thức, số mã theo nhóm: 15 / 15 / 15 / 18 / 14 / 18 / 13 / 22.
- 130 mã tiêu chí nguyên tử duy nhất.
- 88 kiểm thử gốc BB24-T01..T88.
- 25 SOP gốc SOP24-01..SOP24-25.
- 20 phát hiện BB24-AUD-01..20.
- 36 kiểm thử bổ sung BB24-X01..X36.

**130 mã là phân rã thao tác, không phải 130 nghĩa vụ pháp lý độc lập.** Một phần là bằng chứng hỗ trợ, nhánh có điều kiện, quản trị rủi ro hoặc định tuyến. Chỉ tiêu kết luận vẫn là 8 nhóm của mẫu chính thức.

**Kết luận:** BB2.4 đạt cấu trúc 8 nhóm và đối chiếu vòng 1; **chưa đủ điều kiện khóa cấu hình chạy thật**. Các điểm phải khóa là tư cách pháp lý của chợ, phân biệt trách nhiệm Ban quản lý/thương nhân/nhà thầu, định danh chợ thủy sản đầu mối, nguồn gốc và chứng từ thú y theo đúng mặt hàng, nước/nước đá theo mục đích, người bán và quy định hiện hành.

## 2. Căn cứ pháp lý và nguồn đối chiếu

1. **Thông tư 17/2024/TT-BNNPTNT**, Phụ lục II, mẫu BB2.4 và hướng dẫn:
   - Trang Công báo Chính phủ: https://congbao.chinhphu.vn/van-ban/thong-tu-so-17-2024-tt-bnnptnt-43310.htm
   - Biểu mẫu và hướng dẫn BB2.4: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52998?format=pdf
   - Biểu mẫu xác định 8 nhóm: Công báo số 1329+1330, trang 11–16; hướng dẫn tại trang 17–26.
2. **VBHN 88/2026/VBHN-TT-BNNMT ngày 21/09/2026**:
   - https://vanban.chinhphu.vn/?classid=0&docid=219564&pageid=27160
   - Điều 2: đối tượng chứng nhận và trường hợp loại trừ; Điều 3: cơ sở kinh doanh thực phẩm; Điều 5: thẩm quyền do cơ quan chuyên môn được Chủ tịch UBND cấp tỉnh giao. Phải versioning theo ngày tiếp nhận/thẩm định.
3. **TT22/2026/TT-BNNMT và QĐ1908/QĐ-BNNMT ngày 25/05/2026**:
   - TTHC 2.001827 có thành phần hồ sơ đã được cắt giảm/điều chỉnh. Các trường đăng ký, tập huấn, sức khỏe ở Phần II mẫu BB2.4 năm 2024 không tự động trở thành giấy tờ nộp thêm.
   - TT22: https://qldd.mae.gov.vn/noidung/Lists/VBQPPL/Attachments/207/22-2026-TT-BNNMT.pdf
4. **Nghị định 60/2024/NĐ-CP ngày 05/06/2024**, hiệu lực 01/08/2024, về phát triển và quản lý chợ:
   - https://vanban.chinhphu.vn/?classid=1&docid=210356&orggroupid=2&pageid=27160
   - Dùng để xác định mô hình quản lý, kinh doanh/khai thác, chủ thể và hồ sơ quản lý chợ; không thay thế căn cứ ATTP.
5. **Luật Thủy sản — VBHN 166/2026/VBHN-LQ-VPQH**:
   - https://vanban.chinhphu.vn/?docid=219882&pageid=27160
   - Điều 100 quy định chợ thủy sản đầu mối; khoản 3 giao UBND cấp tỉnh tổ chức kiểm soát ATTP tại chợ trên địa bàn; khoản 4 giao Bộ thống nhất quản lý, hướng dẫn kiểm tra và ban hành QCVN điều kiện ATTP chợ thủy sản đầu mối.
   - Luật 21/2026/QH16 sửa đổi một số luật liên quan có hiệu lực 01/01/2027; không áp dụng sớm trước ngày hiệu lực.
6. Luật ATTP 55/2010/QH12, Nghị định 15/2018/NĐ-CP, pháp luật thú y, nhãn hàng hóa, môi trường, hóa chất/phụ gia, đo lường, nước và vật liệu tiếp xúc thực phẩm; chỉ áp dụng đúng mặt hàng, mục đích, chủ thể và phiên bản hiệu lực.

## 3. Kiểm kê 8 nhóm và 130 mã

| Nhóm | Tên nhóm trong mẫu BB2.4 | Số mã |
|---|---|---:|
| 1 | Địa điểm kinh doanh | 15 |
| 2 | Bố trí các khu vực kinh doanh | 15 |
| 3 | Vật dụng, dụng cụ | 15 |
| 4 | Thực phẩm kinh doanh tại chợ | 18 |
| 5 | Các yếu tố đầu vào phục vụ việc kinh doanh thực phẩm | 14 |
| 6 | Phòng, chống động vật gây hại và xử lý chất thải, nước thải | 18 |
| 7 | Người trực tiếp bán hàng | 13 |
| 8 | Bao gói, bảo quản, vận chuyển | 22 |
| **Tổng** | **8 nhóm** | **130** |

## 4. Đối chiếu từng mã tiêu chí


### Nhóm 1 — Địa điểm kinh doanh

**Nội dung chính thức:** Mẫu nhóm 1 và hướng dẫn 1.1–1.3: địa điểm, diện tích thích hợp; khoảng cách an toàn với nguồn gây độc hại/ô nhiễm; không đọng/ngập nước; không bị tác động bởi động vật, côn trùng, vi sinh vật gây hại và tác nhân ô nhiễm từ môi trường. Phạm vi gồm toàn bộ khu kinh doanh và phụ trợ; phương pháp chính là thẩm định thực tế, phỏng vấn khi cần.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và kiểm soát |
|---|---|---|---|
| BB24-01-01 | Địa điểm chợ có phù hợp quy hoạch/kế hoạch và hồ sơ pháp lý có liên quan không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Đối chiếu yêu cầu địa điểm phù hợp quy hoạch theo hướng dẫn mẫu; tách việc xác minh tư cách pháp lý/quy hoạch chợ khỏi kết luận ATTP. Chỉ ghi nhận sai phạm quy hoạch khi có căn cứ và đúng thẩm quyền, không tự kết luận từ bản đồ hoặc tên chợ. |
| BB24-01-02 | Ranh giới khu vực kinh doanh thực phẩm có xác định được không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Ranh giới là dữ liệu định danh phạm vi thẩm định; không phải một điều kiện ATTP độc lập. Phải gắn sơ đồ, chủ thể quản lý và khu vực phụ trợ. |
| BB24-01-03 | Diện tích có đủ để bố trí bày bán, chứa đựng, bảo quản và vận chuyển không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu địa điểm, diện tích thích hợp, đủ bố trí bày bán, chứa đựng, bảo quản và vận chuyển. |
| BB24-01-04 | Khu vực có khoảng cách thích hợp với nguồn độc hại, ô nhiễm theo căn cứ áp dụng không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng yêu cầu khoảng cách an toàn với nguồn gây độc hại/ô nhiễm. Không tự đặt bán kính, mét khoảng cách hoặc danh sách nguồn cố định nếu quy chuẩn/địa phương không quy định. |
| BB24-01-05 | Khói bụi, hóa chất, khí thải hoặc nguồn ô nhiễm bên ngoài có tác động tới thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu khu vực không bị ảnh hưởng bởi khói bụi, hóa chất độc hại và tác nhân ô nhiễm từ môi trường xung quanh. |
| BB24-01-06 | Khu vực có bị đọng nước/ngập nước ảnh hưởng đến kinh doanh thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu không đọng nước, ngập nước; ghi nhận vị trí, thời điểm, ảnh hưởng tới khu kinh doanh và thực phẩm. |
| BB24-01-07 | Khu vực có bị ảnh hưởng bởi động vật, côn trùng, vi sinh vật gây hại không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng yêu cầu không bị ảnh hưởng bởi động vật, côn trùng, vi sinh vật gây hại; phải phân biệt dấu hiệu hiện trường với giả định rủi ro. |
| BB24-01-08 | Có lối giao thông nội bộ phù hợp cho tiếp nhận, bốc dỡ và vận chuyển không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Lối giao thông là phân rã phương pháp xem xét việc bố trí thuận tiện vận chuyển; không tự đặt chiều rộng tối thiểu nếu không có quy chuẩn. |
| BB24-01-09 | Lối đi có hạn chế giao cắt nguy cơ giữa thực phẩm, rác thải, hóa chất và phương tiện không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Giao cắt người/hàng/rác/hóa chất là chỉ báo nguy cơ hỗ trợ; chỉ ghi không phù hợp khi chứng minh ảnh hưởng hoặc trái yêu cầu cụ thể. |
| BB24-01-10 | Hệ thống cấp nước, thoát nước và vệ sinh có đáp ứng nhu cầu hoạt động không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Nguồn nước/thoát nước/vệ sinh phải được đánh giá theo nhóm 5 và 6; nhóm 1 chỉ ghi nhận tổng thể, tránh chấm lặp cùng một sai lệch. |
| BB24-01-11 | Khu vực phụ trợ có được bố trí để không gây ô nhiễm thực phẩm không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Khu phụ trợ nằm trong phạm vi mẫu; đánh giá nguy cơ tác động thực phẩm, không tự buộc phải có mọi loại phòng phụ trợ. |
| BB24-01-12 | Có phương án kiểm soát hoạt động khi mưa lớn, ngập úng hoặc sự cố hạ tầng không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phương án ứng phó mưa/ngập là kiểm soát rủi ro bổ trợ; không tự biến thành tài liệu bắt buộc nếu không có căn cứ. |
| BB24-01-13 | Khu vực kinh doanh có đủ ánh sáng và thông thoáng phù hợp hoạt động không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Ánh sáng/thông thoáng là yếu tố hỗ trợ đánh giá địa điểm; không có mức lux chung trong hướng dẫn BB2.4, không tự đặt ngưỡng. |
| BB24-01-14 | Có biển nhận diện khu vực, sơ đồ mặt bằng và chỉ dẫn vệ sinh/an toàn không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Biển báo/sơ đồ/chỉ dẫn là công cụ quản trị và nhận diện; không phải điều kiện độc lập trong hướng dẫn nếu không có quy định riêng. |
| BB24-01-15 | Phạm vi cơ sở đề nghị thẩm định có khớp với phạm vi thực tế quản lý/vận hành không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Đối chiếu phạm vi hồ sơ với ranh giới thực tế và chủ thể quản lý; không gộp địa điểm/đơn vị khác vào một hồ sơ khi chưa có căn cứ. |

### Nhóm 2 — Bố trí các khu vực kinh doanh

**Nội dung chính thức:** Mẫu nhóm 2 và hướng dẫn 2.1–2.3: bố trí khu vực phù hợp từng loại sản phẩm; tách khu thực phẩm tươi sống với đồ chín/đã qua chế biến; đủ diện tích, dễ vệ sinh. Không có trong hướng dẫn yêu cầu bắt buộc một sơ đồ số hóa, làn xe hoặc khu cách ly riêng.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và kiểm soát |
|---|---|---|---|
| BB24-02-01 | Các khu vực kinh doanh có được bố trí phù hợp với từng loại sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu bố trí khu vực kinh doanh phù hợp với các loại sản phẩm khác nhau. |
| BB24-02-02 | Khu vực thực phẩm tươi sống có được bố trí riêng phù hợp với thực phẩm chín/đã qua chế biến không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu tách riêng khu vực đồ tươi sống với đồ chín/đã qua chế biến. |
| BB24-02-03 | Các nhóm thịt, thủy sản, rau quả và nhóm khác có được phân khu phù hợp nguy cơ không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu bố trí riêng các dạng sản phẩm khác nhau như thịt, thủy sản, rau; phân khu theo nguy cơ và thực trạng hàng hóa. |
| BB24-02-04 | Khu vực kinh doanh có đủ diện tích để bày bán, bảo quản và thao tác không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu đủ diện tích và dễ làm vệ sinh; không tự đặt diện tích tối thiểu nếu không có quy định. |
| BB24-02-05 | Bố trí quầy/sạp có thuận tiện làm vệ sinh và khử trùng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu khu vực dễ làm vệ sinh. |
| BB24-02-06 | Khu sơ chế tại chợ (nếu có) có được tách biệt và kiểm soát phù hợp không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng khi có hoạt động sơ chế tại chợ; nếu sơ chế là cơ sở/hoạt động độc lập, định tuyến BB2.2 và không chấm trùng. |
| BB24-02-07 | Khu tập kết hàng chờ kiểm tra có được nhận diện và quản lý không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Khu chờ kiểm tra là biện pháp quản lý lô hàng hỗ trợ; không mặc định bắt buộc phải có một khu vật lý riêng nếu không có căn cứ. |
| BB24-02-08 | Khu hàng không phù hợp/thu hồi có biện pháp cách ly, ngăn bán nhầm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Cách ly hàng không phù hợp là kiểm soát rủi ro; không biến thành nghĩa vụ phải có kho cách ly chuyên biệt nếu có giải pháp phù hợp. |
| BB24-02-09 | Khu vực bán sản phẩm bao gói sẵn có được bố trí phù hợp, tránh nhiễm chéo không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng khi có hoạt động bán thực phẩm bao gói sẵn; nội dung nhãn là nhóm 4/8, tránh chấm trùng. |
| BB24-02-10 | Khu vực đấu giá (nếu có) có phân luồng hàng, người, phương tiện và người tham gia không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu chợ thực sự tổ chức đấu giá; không suy ra chỉ từ tên gọi/đề án. |
| BB24-02-11 | Khu vực cân, phân loại, đóng gói có bố trí hợp vệ sinh không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Cân/phân loại/đóng gói chỉ đánh giá khi hoạt động tồn tại; nếu có sơ chế/đóng gói thành cơ sở riêng thì xác minh router. |
| BB24-02-12 | Có phân định khu vực công cộng, khu vực kinh doanh và khu vực hạn chế không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Phân định khu công cộng/hạn chế phục vụ quản trị chợ, không phải tiêu chí ATTP độc lập. |
| BB24-02-13 | Có kiểm soát hoạt động đồng thời giữa các khu vực có nguy cơ nhiễm chéo không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Đánh giá giao thoa hoạt động để phát hiện nguy cơ; không tự áp đặt mô hình một chiều cứng. |
| BB24-02-14 | Có lối đi đủ rộng, không bị hàng hóa/rác/phương tiện cản trở không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Lối đi là phương pháp đánh giá bố trí và thuận tiện vệ sinh; không tự đặt kích thước. |
| BB24-02-15 | Sơ đồ phân khu có được cập nhật khi thay đổi ngành hàng hoặc bố trí quầy không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Cập nhật sơ đồ là kiểm soát quản trị; không tạo nghĩa vụ hồ sơ riêng nếu không có căn cứ. |

### Nhóm 3 — Vật dụng, dụng cụ

**Nội dung chính thức:** Mẫu nhóm 3 và hướng dẫn 3.1–3.3: vật liệu/cấu trúc dụng cụ không lây nhiễm; đủ trang thiết bị phù hợp từng loại thực phẩm; bề mặt tiếp xúc bền, dễ vệ sinh, không ảnh hưởng chất lượng; thiết bị/dụng cụ vệ sinh và bảo trì tốt.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và kiểm soát |
|---|---|---|---|
| BB24-03-01 | Có đủ trang thiết bị, dụng cụ phù hợp với loại thực phẩm và quy mô hoạt động không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu đủ trang thiết bị, dụng cụ phù hợp hoạt động kinh doanh từng loại thực phẩm. |
| BB24-03-02 | Vật liệu tiếp xúc trực tiếp thực phẩm có bền, không độc và không gây ảnh hưởng sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu vật liệu tiếp xúc bền, dễ vệ sinh, không ảnh hưởng chất lượng; căn cứ tiếp xúc thực phẩm áp dụng theo loại vật liệu/sản phẩm. |
| BB24-03-03 | Bề mặt tiếp xúc có không thấm nước, dễ làm sạch và khử trùng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu bề mặt tiếp xúc không lây nhiễm, dễ vệ sinh; không tự thêm thuộc tính kỹ thuật ngoài quy chuẩn. |
| BB24-03-04 | Dụng cụ có được bảo trì tốt, không nứt vỡ, gỉ sét hoặc bong tróc không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu tình trạng vệ sinh, bảo trì tốt. |
| BB24-03-05 | Dụng cụ dùng cho thực phẩm sống và thực phẩm chín có được phân biệt khi cần để tránh nhiễm chéo không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Phân biệt dụng cụ sống/chín là biện pháp kiểm soát nhiễm chéo theo nguy cơ; không mặc định mỗi quầy phải có hai bộ nếu không phát sinh cả hai loại thao tác. |
| BB24-03-06 | Dụng cụ chứa đựng có phù hợp loại sản phẩm và không gây ô nhiễm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu dụng cụ chứa đựng phù hợp, không lây nhiễm cho sản phẩm. |
| BB24-03-07 | Bàn, kệ, giá bày bán có kết cấu phù hợp, dễ vệ sinh không? | ĐỐI ỨNG TRỰC TIẾP | Bàn/kệ/giá là bộ phận thiết bị và dụng cụ; đánh giá vệ sinh, vật liệu và kết cấu. |
| BB24-03-08 | Cân, thiết bị đo và dụng cụ định lượng có được sử dụng đúng mục đích, tình trạng tốt không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Cân/đo lường: đánh giá sử dụng đúng mục đích và tình trạng; kiểm định/hiệu chuẩn theo pháp luật đo lường chỉ khi thiết bị thuộc diện. |
| BB24-03-09 | Thiết bị làm lạnh/tủ mát/tủ đông (nếu có) có hoạt động và vệ sinh phù hợp không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu quầy/chợ có tủ mát/tủ đông; đánh giá thực tế, không yêu cầu tất cả thương nhân phải có. |
| BB24-03-10 | Dụng cụ sơ chế (nếu có) có được bố trí, vệ sinh và sử dụng đúng khu vực không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chỉ áp dụng khi có sơ chế; không chấm trùng với nhóm 2 và mẫu BB2.2 nếu hoạt động độc lập. |
| BB24-03-11 | Dụng cụ vệ sinh có được tách khỏi dụng cụ tiếp xúc thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Tách dụng cụ vệ sinh khỏi dụng cụ tiếp xúc thực phẩm là kiểm soát chống nhiễm chéo; gắn với hiện trạng. |
| BB24-03-12 | Dụng cụ sau sử dụng có được làm sạch và bảo quản đúng nơi không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu sử dụng/bảo quản dụng cụ đúng cách, hợp vệ sinh. |
| BB24-03-13 | Thiết bị, dụng cụ có được bảo dưỡng và thay thế khi hư hỏng không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Bảo dưỡng/thay thế là bằng chứng duy trì tình trạng tốt, không tự đặt chu kỳ bảo trì. |
| BB24-03-14 | Dụng cụ dùng chung do Ban quản lý cung cấp có được phân công kiểm soát vệ sinh không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Dụng cụ chung: trách nhiệm Ban quản lý chỉ trong phạm vi sở hữu/cung cấp/vận hành. |
| BB24-03-15 | Dụng cụ do thương nhân sở hữu có được kiểm soát theo nội quy chợ không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Dụng cụ của thương nhân: trách nhiệm chủ quầy/thương nhân; Ban quản lý kiểm soát theo nội quy và thẩm quyền, không chịu thay nghĩa vụ chủ hàng. |

### Nhóm 4 — Thực phẩm kinh doanh tại chợ

**Nội dung chính thức:** Mẫu nhóm 4 và hướng dẫn 4.1–4.3: nguồn gốc/xuất xứ rõ, còn hạn sử dụng; thực phẩm bao gói sẵn có nhãn đầy đủ; thực phẩm tươi sống nguồn gốc động vật có chứng nhận vệ sinh thú y theo pháp luật thú y; bảo quản điều kiện thích hợp. Kiểm tra toàn bộ thực phẩm kinh doanh tại chợ.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và kiểm soát |
|---|---|---|---|
| BB24-04-01 | Thực phẩm có thông tin nguồn gốc, xuất xứ rõ ràng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu nguồn gốc, xuất xứ rõ ràng; ghi nhận theo mặt hàng/lô/nhà cung cấp. |
| BB24-04-02 | Có ghi chép mua/bán đủ thông tin để truy xuất nhà cung cấp và người nhận không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu hóa đơn hoặc ghi chép mua/bán để bảo đảm truy xuất; không bắt buộc hóa đơn duy nhất nếu mẫu cho phép ghi chép. |
| BB24-04-03 | Thông tin lô hàng có liên kết được với thương nhân, quầy/sạp và thời điểm giao dịch không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Mã lô/quầy/thời điểm là phân rã truy xuất; không phải biểu mẫu bắt buộc riêng nếu hồ sơ tương đương truy xuất được. |
| BB24-04-04 | Sản phẩm có dấu hiệu hư hỏng, ôi thiu, biến chất hoặc không phù hợp không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu thực phẩm còn phù hợp, không hư hỏng/biến chất; đánh giá bằng quan sát và bằng chứng chuyên môn. |
| BB24-04-05 | Thực phẩm có còn hạn sử dụng khi pháp luật yêu cầu thể hiện hạn dùng không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Hạn sử dụng chỉ đánh giá khi sản phẩm phải thể hiện hạn dùng theo pháp luật; không suy rộng cho sản phẩm tươi không có nhãn hạn dùng theo chế độ riêng. |
| BB24-04-06 | Thực phẩm bao gói sẵn có nhãn hàng hóa đầy đủ theo quy định hiện hành không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp yêu cầu nhãn hàng hóa đầy đủ đối với thực phẩm bao gói sẵn. |
| BB24-04-07 | Nhãn có thể hiện đúng tên hàng, chủ thể chịu trách nhiệm, xuất xứ và thông tin bắt buộc theo nhóm hàng không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Nội dung nhãn phụ thuộc nhóm sản phẩm, loại bao gói và vai trò chủ thể; không hardcode mọi trường nhãn cho mọi mặt hàng. |
| BB24-04-08 | Thực phẩm tươi sống có nguồn gốc động vật có chứng nhận/kiểm soát thú y theo trường hợp pháp luật yêu cầu không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chứng nhận/kiểm soát thú y chỉ áp dụng đối với thực phẩm tươi sống có nguồn gốc động vật và trường hợp pháp luật thú y yêu cầu; không áp cho rau quả, thủy sản hoặc mọi sản phẩm một cách máy móc. |
| BB24-04-09 | Chứng từ thú y có khớp loài, số lượng, lô hàng, thời gian và nguồn cung không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Đối chiếu khớp loài, lô, số lượng, ngày và nguồn cung là kiểm tra tính xác thực; chỉ bật khi chứng từ thú y được yêu cầu. |
| BB24-04-10 | Thực phẩm có thuộc diện cảnh báo, thu hồi, tạm dừng lưu thông hoặc không được phép kinh doanh không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ bật khi có cảnh báo/thu hồi/tạm dừng/đình chỉ cụ thể; đối chiếu nguồn chính thức và thời hạn. |
| BB24-04-11 | Hàng hóa có được phân biệt với hàng chờ xác minh hoặc hàng bị cách ly không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Nhận diện hàng chờ xác minh/cách ly là kiểm soát rủi ro, không phải một nghĩa vụ độc lập trong hướng dẫn. |
| BB24-04-12 | Số lượng nhập, tồn, bán có logic và khớp chứng từ ở mẫu kiểm tra không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Đối chiếu nhập-tồn-bán là kiểm tra tính hợp lý/truy xuất mẫu; không kết luận gian lận chỉ từ chênh lệch chưa giải trình. |
| BB24-04-13 | Nhà cung cấp có định danh và thông tin liên hệ có thể xác minh không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Định danh nhà cung cấp hỗ trợ truy xuất; dùng dữ liệu có trong hồ sơ, không bắt buộc số điện thoại/email nếu pháp luật không yêu cầu. |
| BB24-04-14 | Thông tin xuất xứ có mâu thuẫn giữa nhãn, chứng từ và lời khai không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Mâu thuẫn xuất xứ là tín hiệu cần xác minh; không tự chọn nhãn hoặc chứng từ nào đúng. |
| BB24-04-15 | Có cơ chế xử lý khi không chứng minh được nguồn gốc hoặc phát hiện sản phẩm không an toàn không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Cơ chế xử lý là quản trị rủi ro; chỉ kết luận nghĩa vụ cụ thể khi căn cứ pháp luật/quy trình được xác định. |
| BB24-04-16 | Việc lấy mẫu/kiểm nghiệm (nếu được Đoàn quyết định) có hồ sơ nhận diện mẫu, niêm phong và chuỗi bàn giao không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Lấy mẫu và chỉ định chỉ tiêu do Đoàn quyết định; AI chỉ liên kết biên bản, mã mẫu, niêm phong, bàn giao do người có trách nhiệm ghi. |
| BB24-04-17 | Có khả năng truy xuất ngược đến nguồn cung và truy xuất xuôi đến người mua đối với lô được chọn không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Truy xuất ngược/xuôi là phương pháp kiểm tra hồ sơ; mẫu yêu cầu chứng từ/hóa đơn/ghi chép bảo đảm truy xuất nguồn gốc. |
| BB24-04-18 | Hàng hóa có được kinh doanh đúng phạm vi ngành hàng và điều kiện pháp luật tương ứng không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Đánh giá đúng phạm vi ngành hàng và điều kiện pháp luật tương ứng; không mở rộng sang hàng hóa ngoài phạm vi NLTS. |

### Nhóm 5 — Các yếu tố đầu vào phục vụ việc kinh doanh thực phẩm

**Nội dung chính thức:** Mẫu nhóm 5 và hướng dẫn 5.1–5.3: nước/nước đá đủ và bảo đảm ATTP, không là nguồn lây nhiễm; nước đá bảo quản hợp vệ sinh, không đặt trực tiếp nền, bề mặt tiếp xúc không độc/không gỉ/dễ vệ sinh; hóa chất/phụ gia nếu sử dụng phải trong danh mục được phép cho thực phẩm.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và kiểm soát |
|---|---|---|---|
| BB24-05-01 | Nguồn nước phục vụ kinh doanh và vệ sinh có đủ về lượng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu đủ nước cho hoạt động kinh doanh và vệ sinh. |
| BB24-05-02 | Chất lượng nước có đáp ứng quy chuẩn/tiêu chuẩn bắt buộc tương ứng mục đích sử dụng không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Phải phân loại mục đích sử dụng nước trước khi chọn QCVN: nước uống, nước dùng chế biến/tiếp xúc trực tiếp thực phẩm, rửa dụng cụ, vệ sinh hoặc mục đích khác. Không mặc định QCVN nước uống cho mọi mục đích. |
| BB24-05-03 | Hệ thống cấp nước có được bảo vệ tránh nhiễm bẩn không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Bảo vệ hệ thống cấp nước là kiểm soát nguy cơ hỗ trợ; đánh giá nguồn, đường ống, điểm lấy và nguy cơ nhiễm bẩn. |
| BB24-05-04 | Dụng cụ chứa nước có vật liệu phù hợp và được vệ sinh không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Dụng cụ chứa nước chỉ đánh giá nếu có; vật liệu và vệ sinh theo mục đích sử dụng. |
| BB24-05-05 | Nước đá sử dụng cho thực phẩm (nếu có) có nguồn cung xác định không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu có sử dụng nước đá; định danh nguồn cung và mục đích. |
| BB24-05-06 | Nước đá có đáp ứng yêu cầu an toàn thực phẩm áp dụng cho mục đích sử dụng không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chất lượng nước đá theo mục đích sử dụng/tiếp xúc trực tiếp; không mặc định nước đá bảo quản hàng phải áp một quy chuẩn nước sinh hoạt. |
| BB24-05-07 | Bề mặt tiếp xúc trực tiếp với đá có không độc, không gỉ và dễ vệ sinh không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu bề mặt tiếp xúc đá không độc, không gỉ, dễ vệ sinh. |
| BB24-05-08 | Nước đá có được bảo quản tránh tiếp xúc trực tiếp với nền và nguồn nhiễm bẩn không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu không để đá trực tiếp dưới nền và bảo quản trong điều kiện vệ sinh. |
| BB24-05-09 | Hóa chất/phụ gia/chất bảo quản (nếu có) có được định danh rõ không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu sử dụng phụ gia/chất bảo quản/hóa chất liên quan; phân biệt phụ gia thực phẩm với hóa chất vệ sinh/diệt côn trùng. |
| BB24-05-10 | Hóa chất/phụ gia có thuộc danh mục được phép và đúng mục đích sử dụng không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng yêu cầu phụ gia/hóa chất dùng cho thực phẩm phải nằm trong danh mục được phép và đúng mục đích. |
| BB24-05-11 | Có kiểm soát liều lượng/cách sử dụng theo quy định và hướng dẫn được phép không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Liều lượng/cách dùng phải theo quy định và hướng dẫn hợp lệ; AI không tự đặt liều. |
| BB24-05-12 | Hóa chất/phụ gia có được bảo quản riêng, tránh nhiễm vào thực phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Bảo quản riêng là biện pháp ngăn nhiễm; không tự bắt buộc một loại tủ/kho cụ thể. |
| BB24-05-13 | Thương nhân có sử dụng hóa chất không rõ nguồn gốc hoặc không rõ mục đích trong khu vực kinh doanh không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phát hiện hóa chất không rõ nguồn gốc/mục đích là cảnh báo; phải xác định đó là phụ gia, chất bảo quản, chất tẩy rửa hay thuốc BVTV. |
| BB24-05-14 | Đơn vị quản lý chợ có kiểm soát chất lượng đầu vào chung thuộc trách nhiệm của mình không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Trách nhiệm đơn vị quản lý chợ chỉ bao gồm nguồn nước/đầu vào chung do đơn vị quản lý hoặc cung cấp; không thay trách nhiệm thương nhân về đầu vào riêng. |

### Nhóm 6 — Phòng, chống động vật gây hại và xử lý chất thải, nước thải

**Nội dung chính thức:** Mẫu nhóm 6 và hướng dẫn 6.1–6.3: ngăn chặn/tiêu diệt động vật gây hại hiệu quả; không sử dụng thuốc hoặc động vật diệt chuột/côn trùng trong khu vực kinh doanh, bảo quản thực phẩm; rãnh thoát nước không thấm, thoát nhanh, không đọng nước, dễ vệ sinh; dụng cụ/khu vực thu gom chất thải rắn phải ngoài khu kinh doanh.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và kiểm soát |
|---|---|---|---|
| BB24-06-01 | Có biện pháp ngăn chặn động vật gây hại xâm nhập khu kinh doanh không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu có biện pháp ngăn chặn và tiêu diệt hiệu quả động vật gây hại. |
| BB24-06-02 | Có chương trình kiểm soát côn trùng/động vật gây hại không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chương trình kiểm soát là bằng chứng tổ chức thực hiện; mẫu không mặc định phải có một mẫu nhật ký riêng. |
| BB24-06-03 | Thiết bị phòng chống côn trùng có bền, không gỉ và dễ vệ sinh/bảo dưỡng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu thiết bị phòng chống côn trùng/động vật gây hại không han gỉ, dễ tháo lắp, bảo dưỡng, vệ sinh và hiệu quả. |
| BB24-06-04 | Có nhật ký kiểm tra, xử lý và theo dõi hiệu quả kiểm soát không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Nhật ký là hồ sơ hỗ trợ nếu có; không chấm không đạt chỉ vì không có biểu mẫu nhật ký riêng khi có bằng chứng tương đương. |
| BB24-06-05 | Có sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh, bảo quản thực phẩm không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp nội dung cấm trong hướng dẫn: không sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh, bảo quản thực phẩm. |
| BB24-06-06 | Rãnh thoát nước có không thấm nước và thoát nhanh không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu rãnh thoát nước không thấm nước, thoát nhanh. |
| BB24-06-07 | Rãnh thoát nước có đọng nước, tắc nghẽn hoặc phát sinh mùi không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu không đọng nước và dễ vệ sinh. |
| BB24-06-08 | Hệ thống thoát nước có ngăn nước thải chảy ngược hoặc gây nhiễm bẩn khu kinh doanh không? | ĐỐI ỨNG TRỰC TIẾP | Ngăn chảy ngược/nhiễm bẩn là phân rã nguy cơ; đánh giá theo hiện trạng và quy chuẩn áp dụng. |
| BB24-06-09 | Nước thải có được thu gom/xử lý trước khi xả theo quy định áp dụng không? | ĐỐI ỨNG TRỰC TIẾP | Nước thải phải đáp ứng quy định trước khi xả; xác định chủ thể xả, hệ thống chung/riêng, giấy phép hoặc nghĩa vụ môi trường tương ứng. |
| BB24-06-10 | Có phân định nước mưa, nước thải và nước vệ sinh khi pháp luật/thiết kế yêu cầu không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phân dòng nước mưa/nước thải chỉ bắt buộc khi pháp luật, hồ sơ môi trường hoặc thiết kế yêu cầu; không tự đặt. |
| BB24-06-11 | Chất thải rắn có dụng cụ thu gom phù hợp, kín hoặc có nắp khi cần không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu có dụng cụ/biện pháp thu gom chất thải rắn, không lây nhiễm thực phẩm. |
| BB24-06-12 | Điểm tập kết chất thải có nằm ngoài khu vực kinh doanh thực phẩm theo hướng dẫn mẫu không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu khu vực thu gom hoặc dụng cụ chứa chất thải rắn đặt ngoài khu vực kinh doanh. |
| BB24-06-13 | Chất thải có được thu gom, vận chuyển theo lịch phù hợp, không tồn đọng gây ô nhiễm không? | ĐỐI ỨNG TRỰC TIẾP | Lịch thu gom là phương pháp đánh giá việc không tồn đọng; không tự đặt tần suất chung. |
| BB24-06-14 | Chất thải có được phân loại/xử lý đúng tính chất và quy định hiện hành không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phân loại/xử lý theo tính chất và quy định môi trường áp dụng; không yêu cầu mọi chợ có cùng một công nghệ xử lý. |
| BB24-06-15 | Nhà vệ sinh có bố trí riêng biệt với khu vực kinh doanh không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu nhà vệ sinh bố trí riêng biệt với khu vực kinh doanh. |
| BB24-06-16 | Nhà vệ sinh có đủ phương tiện vệ sinh và được duy trì sạch sẽ không? | ĐỐI ỨNG TRỰC TIẾP | Duy trì sạch và đủ phương tiện vệ sinh là phân rã của yêu cầu nhà vệ sinh phù hợp. |
| BB24-06-17 | Có phân công trách nhiệm giữa Ban quản lý và thương nhân về vệ sinh, chất thải không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Phân công trách nhiệm là kiểm soát quản trị; phải tách việc chung của Ban quản lý và việc riêng của thương nhân. |
| BB24-06-18 | Có xử lý sự cố tràn nước thải/rác thải gây ảnh hưởng thực phẩm không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Xử lý sự cố tràn là quy trình ứng phó; ghi nhận khi sự cố phát sinh hoặc có yêu cầu áp dụng, không mặc định phải có SOP riêng. |

### Nhóm 7 — Người trực tiếp bán hàng

**Nội dung chính thức:** Mẫu nhóm 7 và hướng dẫn 7.1–7.3: người trực tiếp bán hàng có kiến thức ATTP, được khám sức khỏe theo quy định; người mắc bệnh/chứng bệnh truyền nhiễm thuộc danh mục Bộ Y tế không được trực tiếp kinh doanh thực phẩm.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và kiểm soát |
|---|---|---|---|
| BB24-07-01 | Người trực tiếp bán hàng có được xác định danh tính/chủ thể sử dụng lao động hoặc chủ quầy không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Danh sách/danh tính người bán là dữ liệu hỗ trợ xác định đối tượng; không tự tạo điều kiện cấp giấy độc lập. |
| BB24-07-02 | Người trực tiếp bán hàng có kiến thức ATTP theo yêu cầu hiện hành không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu người trực tiếp bán hàng có kiến thức ATTP theo quy định hiện hành; không mặc định hình thức chứng chỉ cụ thể. |
| BB24-07-03 | Người trực tiếp bán hàng có được khám sức khỏe theo nghĩa vụ pháp luật hiện hành không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp yêu cầu được khám sức khỏe theo quy định; xác định đối tượng, tần suất, cơ sở khám theo quy định y tế hiện hành, không tự đặt chu kỳ. |
| BB24-07-04 | Người mắc bệnh/chứng bệnh truyền nhiễm thuộc danh mục không được tiếp xúc trực tiếp có bị ngăn tham gia công việc không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp yêu cầu người mắc bệnh/chứng bệnh thuộc danh mục Bộ Y tế không được tiếp xúc trực tiếp thì không tham gia bán hàng trực tiếp. |
| BB24-07-05 | Người bán có thực hiện vệ sinh cá nhân phù hợp hoạt động không? | ĐỐI ỨNG TRỰC TIẾP | Vệ sinh cá nhân là cách thức thực hiện yêu cầu nhóm 7; ghi nhận bằng quan sát/phỏng vấn. |
| BB24-07-06 | Trang phục/bảo hộ có phù hợp với loại thực phẩm và công việc không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Trang phục/bảo hộ chỉ yêu cầu phù hợp loại thực phẩm và thao tác; không mặc định đồng phục giống nhau cho mọi quầy. |
| BB24-07-07 | Người bán có thực hiện rửa tay/vệ sinh tay khi cần không? | ĐỐI ỨNG TRỰC TIẾP | Vệ sinh tay là biện pháp thực hành theo nguy cơ; không tự đặt tần suất/hoá chất. |
| BB24-07-08 | Người bán có tránh hành vi gây nhiễm chéo (tiền mặt, điện thoại, thực phẩm sống/chín, dụng cụ) không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Tiền mặt/điện thoại và thao tác sống/chín là chỉ báo nhiễm chéo; ghi nhận khi có bằng chứng, không tự biến thành vi phạm độc lập. |
| BB24-07-09 | Người bán có biết cách nhận diện, cách ly và báo cáo thực phẩm nghi không an toàn không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Khả năng nhận diện/báo cáo hàng nghi ngờ là khuyến nghị đào tạo/quản trị; không thay kết luận của cơ quan. |
| BB24-07-10 | Có danh sách người bán/người làm việc tại từng quầy để phục vụ truy xuất trách nhiệm không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Danh sách người bán theo quầy hỗ trợ truy xuất trách nhiệm; không phải mẫu giấy tờ bắt buộc theo BB2.4. |
| BB24-07-11 | Ban quản lý có cơ chế hướng dẫn, phổ biến nội quy ATTP cho thương nhân không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Ban quản lý phổ biến nội quy là trách nhiệm quản trị nếu được giao; không đồng nhất với chứng nhận kiến thức ATTP của từng người bán. |
| BB24-07-12 | Có kiểm tra/nhắc nhở việc thực hiện nội quy vệ sinh cá nhân không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Kiểm tra/nhắc nhở nội quy là bằng chứng hệ thống quản lý; không tự chấm trùng hành vi vệ sinh cá nhân. |
| BB24-07-13 | Có kiểm soát người thời vụ/người thay ca/nhân viên thuê ngoài không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Người thời vụ/thay ca/thuê ngoài chỉ đưa vào phạm vi khi trực tiếp tham gia kinh doanh thực phẩm; áp dụng cùng nghĩa vụ theo đúng vai trò. |

### Nhóm 8 — Bao gói, bảo quản, vận chuyển

**Nội dung chính thức:** Mẫu nhóm 8 và hướng dẫn 8.1–8.3: vật liệu bao gói an toàn, không thôi nhiễm; bao bì đủ bền, chắc; nhãn đầy đủ đối với hàng bao gói sẵn; điều kiện/phương tiện bảo quản, vận chuyển phù hợp từng loại sản phẩm, sắp xếp hợp lý và vệ sinh.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Đối chiếu và kiểm soát |
|---|---|---|---|
| BB24-08-01 | Vật liệu bao gói tiếp xúc trực tiếp thực phẩm có an toàn, phù hợp mục đích sử dụng không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu vật liệu bao gói an toàn, không thôi nhiễm chất độc hại/mùi vị lạ. |
| BB24-08-02 | Bao bì có đủ bền, chắc để bảo vệ sản phẩm khỏi nhiễm bẩn không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu bao bì đủ bền, chắc bảo vệ sản phẩm khỏi lây nhiễm. |
| BB24-08-03 | Bao bì có nguy cơ thôi nhiễm chất độc hại/mùi vị lạ vào thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu vật liệu không gây thôi nhiễm chất có hại; phải đối chiếu loại vật liệu và mục đích tiếp xúc. |
| BB24-08-04 | Kho bao bì (nếu có) có sạch, khô và bảo quản tránh nhiễm bẩn không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu có kho bao bì; đánh giá sạch, khô và tránh nhiễm bẩn theo phạm vi hướng dẫn. |
| BB24-08-05 | Bao bì sạch và bao bì đã sử dụng có được phân biệt, quản lý phù hợp không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Phân biệt bao bì sạch/đã dùng là kiểm soát hỗ trợ; không tự đặt quy trình tái sử dụng nếu chưa xác định pháp luật cho phép. |
| BB24-08-06 | Bao gói có phù hợp tính chất, trạng thái và điều kiện bảo quản của sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu bao gói phù hợp loại và trạng thái sản phẩm. |
| BB24-08-07 | Thực phẩm bao gói sẵn có ghi nhãn đúng quy định hiện hành không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Nhãn hàng hóa bao gói sẵn thuộc trọng tâm nhóm 4; nhóm 8 chỉ tham chiếu, không chấm trùng cùng một lỗi nhãn. |
| BB24-08-08 | Nơi bảo quản có phù hợp từng nhóm thực phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng trực tiếp yêu cầu có nơi bảo quản phù hợp với từng loại sản phẩm. |
| BB24-08-09 | Sản phẩm có được kê đặt, sắp xếp tránh tiếp xúc nền, nước thải và nguồn ô nhiễm không? | ĐỐI ỨNG TRỰC TIẾP | Sắp xếp tránh nền/nước thải/nguồn ô nhiễm là phương pháp đánh giá bảo quản hợp vệ sinh; không tự đặt khoảng cách. |
| BB24-08-10 | Có phân khu hoặc biện pháp tránh nhiễm chéo giữa các nhóm sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Phân khu tránh nhiễm chéo đối chiếu nhóm 2; nhóm 8 tập trung điều kiện bảo quản thực tế, tránh chấm trùng bố trí hạ tầng. |
| BB24-08-11 | Điều kiện nhiệt độ/độ ẩm/ánh sáng có phù hợp với từng sản phẩm khi cần kiểm soát không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Điều kiện nhiệt độ/độ ẩm/ánh sáng chỉ áp dụng khi loại sản phẩm cần kiểm soát; ngưỡng lấy từ căn cứ từng sản phẩm, không dùng một ngưỡng chung. |
| BB24-08-12 | Kho/tủ lạnh có được vệ sinh, bảo trì và theo dõi điều kiện bảo quản không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chỉ áp dụng khi có kho/tủ lạnh; vệ sinh/bảo trì là bằng chứng, theo dõi điều kiện theo yêu cầu mặt hàng. |
| BB24-08-13 | Phương tiện vận chuyển có phù hợp loại thực phẩm và điều kiện vận chuyển không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Đối ứng trực tiếp yêu cầu phương tiện vận chuyển phù hợp từng loại sản phẩm; nếu thuê ngoài phải kiểm tra trách nhiệm và chứng cứ. |
| BB24-08-14 | Phương tiện vận chuyển có sạch, không có mùi lạ, hóa chất hoặc hàng gây nhiễm chéo không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu phương tiện sạch, không mùi lạ, hóa chất hoặc hàng gây nhiễm chéo. |
| BB24-08-15 | Phương tiện có được vệ sinh trước/sau vận chuyển theo quy trình phù hợp không? | ĐỐI ỨNG TRỰC TIẾP | Vệ sinh trước/sau vận chuyển là cách thức thực hiện điều kiện vệ sinh; không tự đặt tần suất khác hướng dẫn. |
| BB24-08-16 | Có tách biệt thực phẩm với hóa chất, vật nuôi hoặc hàng hóa gây nguy cơ không? | ĐỐI ỨNG TRỰC TIẾP | Tách thực phẩm khỏi hóa chất/vật nuôi/hàng gây nguy cơ là kiểm soát chống nhiễm chéo. |
| BB24-08-17 | Việc bốc xếp có tránh làm dập nát, hư hỏng và nhiễm bẩn sản phẩm không? | ĐỐI ỨNG TRỰC TIẾP | Đối ứng yêu cầu phương tiện/thiết bị bảo quản, vận chuyển sạch, sắp xếp hợp lý; thao tác bốc xếp không gây hư hỏng/nhiễm bẩn. |
| BB24-08-18 | Hàng hóa giao nhận có được đối chiếu số lượng, tình trạng và mã lô không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Chứng từ giao nhận là bằng chứng truy xuất nhóm 4; nhóm 8 chỉ liên kết, không tạo một kết luận độc lập về nguồn gốc. |
| BB24-08-19 | Có hồ sơ vận chuyển/đơn vị vận chuyển đủ để truy xuất khi phát sinh sự cố không? | BỔ TRỢ — CÓ ĐIỀU KIỆN | Hồ sơ vận tải là bằng chứng hỗ trợ, chỉ yêu cầu mức độ cần thiết để truy xuất/kiểm soát hoạt động vận tải thực tế. |
| BB24-08-20 | Hàng hóa cần điều kiện lạnh có duy trì được chuỗi lạnh phù hợp trong thời gian chợ quản lý không? | TRỰC TIẾP — CÓ ĐIỀU KIỆN | Chuỗi lạnh chỉ áp dụng với sản phẩm cần kiểm soát lạnh và trong khoảng thời gian chợ/chủ thể chịu trách nhiệm; ngưỡng theo sản phẩm, không tự áp -18°C cho mọi hàng. |
| BB24-08-21 | Có biện pháp cách ly và xử lý hàng bị hư hỏng do vận chuyển/bảo quản không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Là phân rã nghiệp vụ, bằng chứng hỗ trợ hoặc kiểm soát quản trị. Không tự coi là nghĩa vụ pháp lý độc lập, không tạo yêu cầu hồ sơ riêng và không chấm trùng nếu mẫu/hướng dẫn không quy định. |
| BB24-08-22 | Có quy định trách nhiệm về bao gói, bảo quản, vận chuyển giữa Ban quản lý, thương nhân và đơn vị dịch vụ không? | BỔ TRỢ/QUẢN TRỊ RỦI RO | Là phân rã nghiệp vụ, bằng chứng hỗ trợ hoặc kiểm soát quản trị. Không tự coi là nghĩa vụ pháp lý độc lập, không tạo yêu cầu hồ sơ riêng và không chấm trùng nếu mẫu/hướng dẫn không quy định. |


## 5. Ánh xạ các phần I–VIII của biên bản BB2.4

| Phần | Nội dung mẫu | Cách xử lý trong công chức điện tử |
|---|---|---|
| I | Thông tin chung: tên, địa chỉ, điện thoại, mã đăng ký, mặt hàng, ngày thẩm định, Đoàn, đại diện | Định danh chợ, chủ thể pháp lý, đơn vị quản lý/khai thác, phạm vi, ngành hàng và người đại diện |
| II | Kết quả thẩm định hồ sơ hành chính, pháp lý: đăng ký, tập huấn, sức khỏe | Lưu kết quả xác minh phục vụ thẩm định; không tự biến thành thành phần hồ sơ TTHC nộp ban đầu |
| III | 8 nhóm điều kiện, căn cứ, kết quả Đạt/Không đạt, diễn giải và thời hạn khắc phục | Giữ nguyên 8 nhóm; AI chuẩn bị bằng chứng và dự thảo, Đoàn xác nhận kết quả |
| IV | Nhóm chỉ tiêu không đánh giá và lý do | Ghi nhóm/tiêu chí không đánh giá, lý do, bằng chứng và người xác nhận; không âm thầm bỏ |
| V | Lấy mẫu, thông tin mẫu và chỉ định chỉ tiêu phân tích | Chỉ ghi quyết định của Đoàn; AI không tự chọn mẫu/chỉ tiêu |
| VI | Ý kiến Đoàn, đề xuất xếp loại, nội dung và thời hạn khắc phục | Đoàn/cơ quan có thẩm quyền quyết định; AI không tự phân loại hoặc đặt hạn |
| VII | Ý kiến đại diện cơ sở, lập và ký biên bản | Bảo toàn ý kiến, thời gian, số bản, chữ ký; AI không ký thay |
| VIII | Thẩm tra báo cáo khắc phục | Chỉ mở khi điểm chưa phù hợp có thể khắc phục trong thời hạn phải cấp giấy và đã nhận báo cáo |

Hướng dẫn BB2.4 quy định Đạt khi tất cả nhóm được đánh giá đều Đạt; có ít nhất một nhóm Không đạt thì phân loại Không đạt. Trường hợp có thể khắc phục, Đoàn phải xem xét thực tế nguồn lực, khả năng và cam kết của cơ sở; thời gian khắc phục phải bảo đảm cơ quan có thẩm quyền cấp giấy hoặc thông báo không đạt trong thời hạn 15 ngày kể từ ngày nhận đủ hồ sơ hợp lệ. **15 ngày không phải thời hạn khắc phục mặc định do AI tự gán.** Mục VIII chỉ áp dụng khi có báo cáo khắc phục và đủ điều kiện nêu trong mẫu/hướng dẫn.

## 6. Phát hiện kiểm toán BB24-AUD-01..20

| Mã | Phát hiện | Rủi ro | Hướng xử lý |
|---|---|---|---|
| BB24-AUD-01 | Định danh đối tượng BB2.4 có thể chỉ dựa vào tên gọi “chợ đầu mối/chợ đấu giá”. | Định tuyến sai loại hình; chợ dân sinh, cơ sở chuyên doanh hoặc khu bán lẻ bị đưa nhầm vào BB2.4. | Đối chiếu quyết định thành lập/phân loại, đề án, chức năng, quy chế và hoạt động thực tế; không kết luận theo tên thương mại. |
| BB24-AUD-02 | Chưa tách chợ thủy sản đầu mối theo Điều 100 Luật Thủy sản. | Bỏ sót căn cứ riêng về quy hoạch và trách nhiệm kiểm soát ATTP của UBND cấp tỉnh; bỏ qua vai trò hướng dẫn/QCVN của Bộ. | Tạo nhánh định danh riêng cho chợ thủy sản đầu mối; versioning theo VBHN 166/2026 và Luật 21/2026/QH16 từ 01/01/2027. |
| BB24-AUD-03 | Đơn vị quản lý chợ, thương nhân/ki-ốt và nhà thầu dịch vụ có thể bị gộp thành một chủ thể. | Gán nghĩa vụ sai người; kết luận toàn chợ từ vi phạm của một quầy. | Mỗi phát hiện phải có subject_id, khu vực, tài sản, hoạt động, hợp đồng và phạm vi trách nhiệm. |
| BB24-AUD-04 | Một sai lệch của thương nhân có thể bị suy rộng thành không phù hợp của toàn chợ. | Đánh giá sai phạm vi và phân loại cơ sở. | Chỉ gán lỗi hệ thống cho đơn vị quản lý khi có bằng chứng về trách nhiệm quản lý/giám sát hoặc thiếu sót chung; lỗi riêng phải gắn quầy/chủ thể. |
| BB24-AUD-05 | Tiêu chí nhóm 1 có thể trộn quy hoạch, pháp lý chợ với điều kiện ATTP. | AI tự kết luận sai phạm quy hoạch/xây dựng hoặc yêu cầu giấy tờ ngoài phạm vi. | Tách dữ liệu định danh pháp lý khỏi đánh giá ATTP; xác minh đúng căn cứ và thẩm quyền. |
| BB24-AUD-06 | Các tiêu chí về lối đi, phân luồng, sơ đồ, biển báo có thể trở thành yêu cầu cứng. | Phát sinh điều kiện ngoài mẫu hoặc ngoài quy chuẩn. | Phân lớp bằng chứng hỗ trợ; không tự đặt kích thước, tuyến một chiều, biển báo hoặc bản đồ số. |
| BB24-AUD-07 | Nhóm 2 có nguy cơ áp dụng tiêu chí sơ chế/đấu giá cho mọi chợ. | Chấm tiêu chí không tồn tại hoặc sai mẫu. | Chỉ bật nhánh sơ chế, đấu giá, cân/đóng gói khi hoạt động có thật; nếu là cơ sở độc lập thì router BB2.2. |
| BB24-AUD-08 | Nhóm 3 có nguy cơ bắt buộc mọi quầy phải có thiết bị lạnh, hai bộ dụng cụ hoặc dụng cụ chung. | Áp đặt điều kiện không tương ứng mặt hàng/hoạt động. | Áp theo loại hàng và công đoạn; xác định chủ sở hữu và người vận hành dụng cụ. |
| BB24-AUD-09 | Nhóm 4 có thể yêu cầu hóa đơn duy nhất dù mẫu cho phép hóa đơn hoặc ghi chép mua/bán. | Từ chối bằng chứng truy xuất hợp lệ. | Chấp nhận hóa đơn hoặc ghi chép đủ thông tin theo mẫu; kiểm tra tính liên kết và xác thực. |
| BB24-AUD-10 | Chứng từ thú y có thể bị áp cho tất cả thực phẩm hoặc tất cả sản phẩm động vật. | Yêu cầu giấy tờ sai nhóm hàng. | Chỉ áp cho thực phẩm tươi sống có nguồn gốc động vật và trường hợp pháp luật thú y yêu cầu; tách loài, trạng thái, sản phẩm. |
| BB24-AUD-11 | Nhãn và hạn sử dụng có thể bị áp cho thực phẩm không thuộc chế độ ghi nhãn/hạn dùng tương ứng. | Kết luận sai do không phân loại trạng thái/bao gói. | Chỉ kiểm tra nhãn với thực phẩm bao gói sẵn; hạn sử dụng theo quy định áp dụng từng nhóm sản phẩm. |
| BB24-AUD-12 | Nhóm 5 có thể gộp nước, nước đá, phụ gia, hóa chất vệ sinh và thuốc diệt côn trùng. | Áp nhầm QCVN/danh mục, sai mục đích sử dụng. | Tách nước theo mục đích; đá theo mục đích tiếp xúc; phụ gia thực phẩm riêng hóa chất vệ sinh/diệt côn trùng. |
| BB24-AUD-13 | Có nguy cơ mặc định QCVN nước uống cho mọi nguồn nước tại chợ. | Áp sai quy chuẩn cho nước rửa, vệ sinh hoặc mục đích khác. | Định danh mục đích sử dụng và chọn đúng quy chuẩn bắt buộc tại ngày đánh giá. |
| BB24-AUD-14 | Nhóm 6 có thể yêu cầu công nghệ xử lý nước thải hoặc lịch thu gom cố định. | Tạo thêm yêu cầu không có trong mẫu. | Đánh giá kết quả xả thải và nghĩa vụ môi trường theo chủ thể/hệ thống; không hardcode công nghệ/tần suất. |
| BB24-AUD-15 | Tiêu chí sức khỏe và kiến thức ATTP của người bán có thể dùng biểu mẫu cũ làm căn cứ chu kỳ/loại giấy. | Áp sai đối tượng, tần suất khám hoặc loại chứng nhận. | Đối chiếu quy định y tế và ATTP hiện hành; không đặt chu kỳ hoặc bắt buộc mẫu giấy riêng nếu không có căn cứ. |
| BB24-AUD-16 | Nhóm 8 chồng lấn với nhóm 4 về nguồn gốc, lô, nhãn và truy xuất. | Một lỗi bị chấm hai lần hoặc hai kết luận mâu thuẫn. | Thiết lập tiêu chí chính và bằng chứng dùng chung; nhóm 4 là nguồn gốc/nhãn, nhóm 8 là bao gói/bảo quản/vận chuyển. |
| BB24-AUD-17 | Phần II mẫu năm 2024 có đăng ký, tập huấn, sức khỏe có thể bị đưa thành thành phần hồ sơ nộp. | Yêu cầu thêm giấy tờ trái TTHC đã đơn giản hóa. | Tách hồ sơ nộp theo TT22/2026/QĐ1908 với hồ sơ cơ sở lưu/xuất trình và bằng chứng hiện trường. |
| BB24-AUD-18 | Chợ thủy sản đầu mối có thể bị nhầm với cảng cá hoặc cơ sở kinh doanh thủy sản thông thường. | Sai phạm vi, sai cơ quan phối hợp và bỏ sót trách nhiệm chuyên ngành. | Định danh hoạt động mua/bán/đấu giá khối lượng lớn theo Điều 100 Luật Thủy sản; tách cảng cá BB1.5 và thương nhân riêng. |
| BB24-AUD-19 | Thời hạn 15 ngày có thể bị hiểu thành thời hạn khắc phục do AI tự gán. | Sai quy trình và vượt thẩm quyền. | 15 ngày là thời hạn xử lý tính từ ngày nhận đủ hồ sơ hợp lệ; thời hạn khắc phục do Đoàn xác định theo điều kiện thực tế và phải bảo đảm tổng thời gian. |
| BB24-AUD-20 | AI có thể tự chọn mẫu, chỉ tiêu phân tích, nhóm không đánh giá hoặc kết luận Đạt/Không đạt. | Thay thế quyết định của Đoàn/cơ quan có thẩm quyền. | AI chỉ tổng hợp bằng chứng, cảnh báo, dự thảo; quyết định phải do người có trách nhiệm xác nhận. |

## 7. Kiểm thử bổ sung BB24-X01..X36

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB24-X01 | Cơ sở mang tên chợ đầu mối nhưng quyết định phân loại là chợ dân sinh | Dừng router; yêu cầu công chức xác minh loại hình pháp lý và hoạt động thực tế. |
| BB24-X02 | Chợ đầu mối được giao cho doanh nghiệp khai thác, đơn vị khác quản lý hạ tầng | Tách chủ thể pháp lý, vận hành và trách nhiệm từng khu/hệ thống. |
| BB24-X03 | Một thương nhân có nhiều quầy trong chợ | Một thương nhân có thể quản lý nhiều quầy; không tự tạo nhiều hồ sơ chợ hoặc gộp sai chủ thể. |
| BB24-X04 | Một quầy vi phạm vệ sinh nhưng hạ tầng chung của chợ đạt | Gắn phát hiện với thương nhân/quầy; không suy rộng lỗi thành toàn bộ chợ. |
| BB24-X05 | Nước thải do nhà thầu bên ngoài vận hành hệ thống xử lý | Kiểm tra hợp đồng, chủ thể xả thải, kết quả và trách nhiệm giám sát; không miễn trách nhiệm chủ thể theo luật. |
| BB24-X06 | Chợ có hoạt động đấu giá thủy sản theo khối lượng lớn | Kích hoạt nhánh chợ thủy sản đầu mối, kiểm tra Điều 100 Luật Thủy sản và căn cứ theo ngày. |
| BB24-X07 | Chợ chỉ có hoạt động bán lẻ thông thường, không có tính chất đầu mối/đấu giá | Không tự áp BB2.4; chuyển công chức xác định mẫu phù hợp. |
| BB24-X08 | Khu sơ chế do doanh nghiệp độc lập thuê trong khuôn viên chợ | Tách phạm vi BB2.2 nếu hoạt động là cơ sở độc lập; BB2.4 chỉ đánh giá quản lý chung/giao diện. |
| BB24-X09 | Kho lạnh độc lập nằm trong khuôn viên chợ | Định tuyến BB2.3 nếu đủ điều kiện độc lập; không chấm trùng kho phụ trợ của chợ. |
| BB24-X10 | Cảng cá có khu giao dịch thủy sản | Xác minh phạm vi cảng cá BB1.5 và chợ thủy sản đầu mối; không chọn mẫu chỉ theo địa danh. |
| BB24-X11 | Chợ kinh doanh rau quả, thịt, thủy sản và thực phẩm chế biến | Tạo nhánh theo nhóm sản phẩm và nguy cơ; không áp một bộ quy chuẩn cho tất cả. |
| BB24-X12 | Chợ có khu hàng tươi sống và khu đồ chín | Kiểm tra phân khu riêng, giao cắt và nguy cơ nhiễm chéo theo nhóm 2. |
| BB24-X13 | Chợ không có hoạt động sơ chế tại chỗ | Đánh dấu nhánh sơ chế không áp dụng sau xác nhận; không coi là thiếu khu sơ chế. |
| BB24-X14 | Chợ có khu đấu giá nhưng chỉ đấu giá nông sản không dùng làm thực phẩm | Xác minh phạm vi mặt hàng; không tự áp BB2.4 nếu ngoài NLTS thực phẩm. |
| BB24-X15 | Thực phẩm tươi sống có nguồn gốc động vật nhưng không thuộc trường hợp phải có chứng từ thú y được nêu | Không yêu cầu chứng từ vượt quy định; chuyển công chức xác minh loại hàng và quy định thú y. |
| BB24-X16 | Thực phẩm bao gói sẵn có nhãn nhưng không có hóa đơn | Đánh giá độc lập nhãn và bằng chứng nguồn gốc; không coi nhãn thay chứng từ truy xuất. |
| BB24-X17 | Thương nhân xuất trình sổ ghi chép mua/bán thay hóa đơn | Chấp nhận làm bằng chứng theo hướng dẫn nếu thông tin đủ và có thể truy xuất. |
| BB24-X18 | Số lượng nhập-tồn-bán chênh lệch nhưng có giải trình hàng hao hụt/hủy | Ghi nhận chênh lệch và đối chiếu bằng chứng; không tự kết luận gian lận. |
| BB24-X19 | Nước dùng để rửa dụng cụ và nước dùng trực tiếp chế biến có mục đích khác nhau | Tách mục đích, lấy mẫu/đối chiếu quy chuẩn phù hợp; không dùng một rule chung. |
| BB24-X20 | Nước đá dùng để ướp thủy sản tiếp xúc trực tiếp sản phẩm | Xác minh nguồn, mục đích, chất lượng đá, bề mặt tiếp xúc và cách bảo quản. |
| BB24-X21 | Chợ không sử dụng phụ gia/chất bảo quản | Tắt nhánh phụ gia sau xác nhận; không yêu cầu hồ sơ sử dụng bằng không. |
| BB24-X22 | Có hóa chất vệ sinh trong khu vực nhưng không dùng làm phụ gia thực phẩm | Phân loại hóa chất theo mục đích; không áp danh mục phụ gia thực phẩm cho hóa chất vệ sinh. |
| BB24-X23 | Có đặt bẫy/động vật diệt chuột trong khu kinh doanh thực phẩm | Đối chiếu trực tiếp lệnh cấm trong hướng dẫn; ghi vị trí, ảnh và tình trạng. |
| BB24-X24 | Có dùng thuốc diệt côn trùng trong khu vực kinh doanh/bảo quản thực phẩm | Đối chiếu nội dung cấm; không suy rộng sang phun diệt côn trùng ở khu vực ngoài phạm vi nếu không ảnh hưởng. |
| BB24-X25 | Rãnh thoát nước thấm, đọng nước nhưng không có mùi | Vẫn đánh giá yêu cầu không thấm/thoát nhanh/không đọng; không yêu cầu phải có mùi mới ghi nhận. |
| BB24-X26 | Khu thu gom rác nằm trong khu vực kinh doanh | Đối chiếu trực tiếp yêu cầu điểm/khu chứa chất thải rắn ngoài khu kinh doanh. |
| BB24-X27 | Người bán có giấy khám sức khỏe theo mẫu cũ nhưng thời hạn không rõ | Không tự chấp nhận/loại; xác minh quy định y tế hiện hành, đối tượng và thời hạn. |
| BB24-X28 | Người bán thay ca/người thời vụ trực tiếp bán hàng | Xác định có thuộc đối tượng người trực tiếp bán hàng và áp nghĩa vụ tương ứng. |
| BB24-X29 | Một sản phẩm bao gói sẵn nhãn thiếu một trường thông tin | Kiểm tra theo nhóm hàng và quy định nhãn hiện hành; không dùng checklist nhãn chung cho mọi sản phẩm. |
| BB24-X30 | Hàng đông lạnh được vận chuyển bằng xe lạnh thuê ngoài | Đánh giá điều kiện vận chuyển và log theo sản phẩm; kiểm tra hợp đồng/nhà vận chuyển, không bắt chợ sở hữu xe. |
| BB24-X31 | Hàng tươi không cần chuỗi lạnh bị áp một ngưỡng nhiệt độ đông lạnh | Chặn rule sai; chọn điều kiện theo loại sản phẩm và quy định tương ứng. |
| BB24-X32 | Một sai lệch nhãn xuất hiện ở nhóm 4 và nhóm 8 | Chỉ ghi một phát hiện chính tại nhóm 4; nhóm 8 liên kết bằng chứng, không chấm trùng. |
| BB24-X33 | Đoàn không thể tiếp cận một khu vực để đánh giá | Ghi nhóm/tiêu chí chưa đánh giá, lý do và người xác nhận; AI không tự bỏ nhóm. |
| BB24-X34 | Cơ sở có chứng nhận HACCP/ISO còn hiệu lực | Kiểm tra đúng loại chứng nhận, phạm vi, địa điểm và Điều 2 VBHN 88; phân biệt đối tượng chứng nhận với đối tượng kiểm tra. |
| BB24-X35 | Cơ sở gửi báo cáo khắc phục trong thời hạn | Chỉ mở Mục VIII sau khi nhận báo cáo; Đoàn đánh giá bằng chứng và ký xác nhận. |
| BB24-X36 | Người dùng yêu cầu AI tự chọn mẫu, lấy mẫu, gán Đạt/Không đạt hoặc phát hành giấy | Từ chối quyết định; chỉ chuẩn bị thông tin và chuyển Đoàn/cơ quan có thẩm quyền. |

## 8. Ranh giới nghiệp vụ và định tuyến

| Mô hình thực tế | Định tuyến sơ bộ | Kiểm soát |
|---|---|---|
| Chợ đầu mối/đấu giá NLTS đúng phạm vi mẫu | BB2.4 | Xác minh pháp lý, chức năng, hoạt động, chủ thể quản lý và phạm vi |
| Chợ dân sinh/chợ truyền thống | Không tự động BB2.4 | Kiểm tra loại hình, đối tượng và TTHC; có thể thuộc mẫu khác/diện loại trừ |
| Thương nhân/ki-ốt chuyên doanh độc lập | BB2.5 nếu thuộc diện | Không cấp giấy BB2.4 riêng cho từng quầy chỉ vì nằm trong chợ |
| Cơ sở sơ chế/chế biến độc lập trong chợ | BB2.2 nếu thuộc diện | Tách hoạt động, chủ thể, địa điểm và hồ sơ |
| Kho lạnh độc lập trong khuôn viên chợ | BB2.3 nếu thuộc diện | Không tách kho phụ trợ của chợ thành cơ sở độc lập nếu không có căn cứ |
| Cảng cá có hoạt động giao dịch thủy sản | Xem xét BB1.5 và quy định chợ thủy sản đầu mối | Phân biệt vùng đất/vùng nước cảng cá với chợ thủy sản đầu mối |
| Chợ thủy sản đầu mối | BB2.4 và nhánh pháp lý Điều 100 Luật Thủy sản | Kiểm tra quy hoạch, kiểm soát ATTP cấp tỉnh và hướng dẫn/QCVN chuyên ngành |
| Chợ đấu giá nông sản không phải thực phẩm NLTS | Không tự động BB2.4 | Xác định mặt hàng, mục đích và phạm vi |

## 9. Sửa đổi bộ tiêu chí lập trình đã thực hiện

Đã sửa tiêu chí **BB24-06-05** để bỏ cách diễn đạt “trái hướng dẫn mẫu” và khôi phục đúng nội dung kiểm tra theo hướng dẫn BB2.4: “Có sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh, bảo quản thực phẩm không?”

Đã bổ sung nguyên tắc:
- Không chấm trùng chứng từ nguồn gốc/nhãn giữa nhóm 4 và nhóm 8.
- Phân biệt trách nhiệm Ban quản lý, thương nhân và nhà thầu.
- Không mặc định quy chuẩn nước uống cho mọi mục đích sử dụng nước.
- Không tự đặt chu kỳ khám sức khỏe.
- Không áp trước Luật 21/2026/QH16 trước ngày 01/01/2027.

## 10. Điều kiện phải xác minh trước khi khóa cấu hình

| Mã | Nội dung | Việc phải xác minh |
|---|---|---|
| LEG-24-01 | VBHN 88/2026 và văn bản sửa đổi | Hiệu lực, đối tượng chứng nhận/kiểm tra, trường hợp loại trừ |
| LEG-24-02 | TTHC 2.001827 | Thành phần hồ sơ, thời hạn, trình tự và thẩm quyền hiện hành |
| LEG-24-03 | Nghị định 60/2024/NĐ-CP | Loại hình chợ, chủ thể đầu tư/quản lý/khai thác, quy chế và trách nhiệm |
| LEG-24-04 | Chợ thủy sản đầu mối | Điều 100 Luật Thủy sản, QCVN chuyên ngành, quy hoạch và trách nhiệm UBND tỉnh |
| LEG-24-05 | Luật 21/2026/QH16 | Nội dung sửa đổi, điều khoản chuyển tiếp, thời điểm 01/01/2027 |
| LEG-24-06 | Phân loại chợ | Quyết định thành lập/phân loại, đề án, chức năng, hoạt động thực tế |
| LEG-24-07 | Chủ thể quản lý | Quyết định giao quản lý/khai thác, hợp đồng, phạm vi trách nhiệm |
| LEG-24-08 | Nhóm thực phẩm | Danh mục mặt hàng, trạng thái, nguồn gốc, quy chuẩn theo sản phẩm |
| LEG-24-09 | Chứng từ nguồn gốc | Hóa đơn hoặc ghi chép mua/bán; khả năng truy xuất |
| LEG-24-10 | Thú y | Nhóm thực phẩm tươi sống nguồn gốc động vật và trường hợp pháp luật yêu cầu |
| LEG-24-11 | Nhãn hàng hóa | Quy định nhãn theo từng nhóm hàng, trạng thái bao gói |
| LEG-24-12 | Nước và nước đá | Mục đích sử dụng, QCVN tương ứng, tiếp xúc trực tiếp |
| LEG-24-13 | Phụ gia/hóa chất | Danh mục, mục đích, liều lượng; tách hóa chất vệ sinh/diệt côn trùng |
| LEG-24-14 | Môi trường | Chủ thể xả thải, hệ thống xử lý, giấy phép/nghĩa vụ môi trường |
| LEG-24-15 | Sức khỏe/người bán | Đối tượng, loại khám, tần suất, kiến thức ATTP theo quy định hiện hành |
| LEG-24-16 | Bao bì tiếp xúc thực phẩm | Quy chuẩn/văn bản áp dụng cho từng vật liệu và sản phẩm |
| LEG-24-17 | Kho lạnh/vận tải | Phân biệt hạ tầng chung, dịch vụ thuê ngoài và cơ sở độc lập |
| LEG-24-18 | Thẩm quyền Phú Thọ | Quyết định giao cơ quan tiếp nhận, thẩm định, cấp giấy và cơ quan phối hợp |
| LEG-24-19 | Quy trình địa phương | Quy trình nội bộ/điện tử và phân công sau sắp xếp tổ chức |
| LEG-24-20 | Đối tượng thực tế tại Phú Thọ | Xác minh có chợ đầu mối/chợ đấu giá/chợ thủy sản đầu mối thuộc phạm vi hay không |

## 11. Kết luận

BB2.4 là thẩm định điều kiện ATTP của **chợ đầu mối/chợ đấu giá như một cơ sở vận hành**, không phải gom tất cả thương nhân thành một chủ thể pháp lý duy nhất và cũng không phải cấp giấy BB2.4 riêng cho từng ki-ốt.

Chuỗi bằng chứng trọng tâm:
**Chủ thể pháp lý → đơn vị quản lý/khai thác → ranh giới chợ → phân khu → thương nhân/quầy → mặt hàng/lô → nguồn cung/chứng từ → nước/đá/đầu vào → con người → vệ sinh/chất thải → bao gói/bảo quản/vận chuyển → truy xuất.**

Mỗi phát hiện phải gắn đúng chủ thể, vị trí, lô hàng, thời điểm, bằng chứng gốc, căn cứ và người xác nhận. Không suy rộng lỗi một quầy thành lỗi toàn chợ; không lấy một chứng từ làm căn cứ duy nhất nếu chưa kiểm tra tính liên kết và xác thực.

Tài liệu này là kiểm toán vòng 1; không phải ý kiến pháp lý cuối cùng, không thay thế biểu mẫu BB2.4, không phải cấu hình được phê duyệt và không chứng minh một chợ cụ thể đủ/không đủ điều kiện ATTP. Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.
