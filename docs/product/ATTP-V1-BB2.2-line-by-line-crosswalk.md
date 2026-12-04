# ĐỐI CHIẾU TỪNG DÒNG BIỂU MẪU VÀ KIỂM TOÁN TIÊU CHÍ — BB2.2 CƠ SỞ THU GOM, SƠ CHẾ, CHẾ BIẾN

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 02/12/2026
- Bộ tiêu chí nguồn: `docs/product/ATTP-V1-BB2.2-programmable-criteria.md`, SHA `793587dabc1a76de825cf26596c91960d29bd0c2`
- Nguồn mẫu/hướng dẫn: TT17/2024/TT-BNNPTNT, Phụ lục II, BB2.2; Công báo Chính phủ số 1325+1326 ngày 12/12/2024, mẫu và hướng dẫn tại phần BB2.2.
- Trạng thái: kiểm toán nghiệp vụ/pháp lý vòng 1; chưa phê duyệt cấu hình chạy thật.

## 1. Kết luận điều hành

Đã kiểm tra nhánh review: **chưa có** tài liệu `ATTP-V1-BB2.2-line-by-line-crosswalk.md`; bộ tiêu chí lập trình BB2.2 đã tồn tại. Không tạo lại bộ tiêu chí. Đã đối chiếu **150/150 mã tiêu chí** thuộc 10 nhóm; bộ nguồn có **75 test BB22-T01..T75** và **20 SOP SOP22-01..SOP22-20**.

Số lượng tiêu chí nguyên tử là phân rã nghiệp vụ, không đồng nghĩa với số nghĩa vụ pháp lý độc lập. Mẫu chính thức có 10 nhóm và hướng dẫn từng nhóm; tiêu chí bổ sung chỉ được dùng để thu thập bằng chứng, quản lý nguy cơ hoặc điều kiện hóa theo hoạt động, không được tự động biến thành điểm không đạt.

**Kết luận:** BB2.2 có độ bao phủ nghiệp vụ tốt về đa sản phẩm/đa công đoạn và chuỗi truy xuất, nhưng **chưa đủ điều kiện khóa cấu hình chạy thật**. Cần chỉnh ít nhất 18 điểm, trong đó nổi bật là:
- Router loại trừ/đối tượng chứng nhận theo VBHN 88/2026 phải phân biệt với nghĩa vụ ATTP và đối tượng kiểm tra.
- Tách hoạt động thu gom/sơ chế/chế biến khỏi kho lạnh độc lập, kinh doanh thuần túy, cơ sở sản xuất ban đầu, cơ sở giết mổ, cảng cá/tàu cá và sản phẩm hỗn hợp.
- Không áp chung một quy chuẩn nước, nước đá, phụ gia, chất hỗ trợ, giới hạn vi sinh/hóa học/kim loại nặng hoặc nhiệt độ cho mọi sản phẩm.
- Tiêu chí BB22-07-04 hiện diễn đạt mơ hồ, phải sửa chiều đánh giá theo đúng hướng dẫn cấm sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất/bảo quản thực phẩm.
- Phân biệt nhãn hàng hóa bao gói sẵn với thực phẩm không bao gói sẵn.
- Không biến hồ sơ sức khỏe/tập huấn trong phần thông tin biên bản thành thành phần hồ sơ TTHC nộp ban đầu.
- Không biến kiểm soát nội bộ/audit log thành nghĩa vụ pháp lý độc lập của cơ sở.

## 2. Căn cứ và phạm vi đối chiếu

1. **TT17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.2 và hướng dẫn**
   - PDF Chính phủ: https://datafiles.chinhphu.vn/cpp/files/vbpq/2024/12/17-bnnptnt.signed.pdf
   - Mẫu BB2.2 xác định 10 nhóm, phần I–VIII; hướng dẫn nêu phạm vi cơ sở thu gom, sơ chế, chế biến nông, lâm, thủy sản.
2. **VBHN 88/2026/VBHN-TT-BNNMT ngày 21/09/2026**
   - Nguồn Chính phủ: https://vanban.chinhphu.vn/?classid=0&docid=219564&pageid=27160
   - Dùng để xác định đối tượng chứng nhận, trường hợp loại trừ, thẩm quyền, phương pháp thẩm định và các quy định đã được hợp nhất. Cần tiếp tục rà soát văn bản sửa đổi sau ngày ban hành VBHN.
3. **TT22/2026/TT-BNNMT và QĐ1908/QĐ-BNNMT ngày 25/05/2026**
   - Cập nhật TTHC 2.001827. Thành phần hồ sơ phải theo quy định hiện hành, không lấy các trường ở Phần II biên bản hoặc hướng dẫn cũ làm yêu cầu nộp thêm.
   - PDF TT22: https://qldd.mae.gov.vn/noidung/Lists/VBQPPL/Attachments/207/22-2026-TT-BNNMT.pdf
4. **Luật ATTP 55/2010/QH12**, Nghị định 15/2018/NĐ-CP và văn bản sửa đổi, bổ sung còn hiệu lực.
5. **Luật Thú y 79/2015/QH13** và quy định thú y hiện hành cho nguyên liệu có nguồn gốc động vật; chỉ áp dụng chứng từ theo loại hàng, tuyến và trường hợp bắt buộc.
6. **Quy chuẩn kỹ thuật, quy định Bộ Y tế và môi trường** theo sản phẩm, mục đích sử dụng, công đoạn, nước/nước đá, phụ gia, chất hỗ trợ, bao bì, ghi nhãn, bảo quản, vận chuyển và nước thải. Không có một bộ QCVN chung cho mọi cơ sở BB2.2.
7. Nếu cơ sở xuất khẩu: chỉ áp dụng yêu cầu thị trường nhập khẩu khi có đăng ký/phạm vi xuất khẩu và căn cứ chứng minh đúng sản phẩm, địa điểm, thị trường. Hướng dẫn BB2.2 giới hạn điều khoản thị trường nhập khẩu theo cơ sở có đăng ký xuất khẩu và cơ quan thẩm quyền tương ứng.

## 3. Kiểm kê 150 mã và 10 nhóm chính thức

| Nhóm | Tên nhóm chính thức | Số mã |
|---|---|---:|
| 1 | Địa điểm sản xuất | 8 |
| 2 | Kết cấu nhà xưởng, bố trí sản xuất | 20 |
| 3 | Trang thiết bị sản xuất | 14 |
| 4 | Vệ sinh nhà xưởng, trang thiết bị | 14 |
| 5 | Người trực tiếp sản xuất, vệ sinh công nhân | 13 |
| 6 | Nguyên liệu và các yếu tố đầu vào sản xuất thực phẩm | 18 |
| 7 | Phòng, chống động vật gây hại và xử lý chất thải, nước thải | 15 |
| 8 | Bao gói, ghi nhãn, bảo quản, vận chuyển | 18 |
| 9 | Điều kiện bảo đảm ATTP và quản lý chất lượng | 15 |
| 10 | Ghi chép và truy xuất nguồn gốc | 15 |
| **Tổng** | **10 nhóm** | **150** |


### Nhóm 1 — Địa điểm sản xuất

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 1; hướng dẫn 1.1–1.3: địa điểm thích hợp, khoảng cách an toàn với nguồn gây ô nhiễm HOẶC có giải pháp xử lý nguồn ô nhiễm; không đọng/ngập nước; kiểm tra thực tế và phỏng vấn.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-01-01 | Địa điểm có phù hợp với hoạt động thu gom/sơ chế/chế biến và loại sản phẩm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-01-02 | Khu vực sản xuất có khoảng cách an toàn với nguồn gây độc hại, ô nhiễm và yếu tố gây hại không? | CÓ ĐIỀU KIỆN | Đo khoảng cách/đánh giá nguồn ô nhiễm theo quy định áp dụng; không tự đặt khoảng cách số. Hướng dẫn cho phép có giải pháp xử lý nguồn ô nhiễm để bảo đảm ATTP; không chấm máy móc chỉ vì khoảng cách. |
| BB22-01-03 | Các nguồn ô nhiễm lân cận có biện pháp ngăn ngừa/kiểm soát phù hợp không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Chỉ là biện pháp thay thế/bổ trợ khi nguồn ô nhiễm được nhận diện; phải nêu rõ nguồn, đường truyền, hiệu quả và căn cứ. Không tự coi có biện pháp trên giấy là đủ. |
| BB22-01-04 | Khu vực sản xuất có bị đọng nước, ngập nước không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-01-05 | Khu phụ trợ, kho nguyên liệu, kho thành phẩm, khu rác có được bố trí tránh gây ô nhiễm khu sản xuất không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã để đánh giá bố trí khu phụ trợ; không tạo yêu cầu phải có đủ mọi loại kho/khu rác nếu hoạt động thực tế không cần. |
| BB22-01-06 | Đường giao thông, bốc dỡ nguyên liệu và xuất thành phẩm có tạo nguy cơ nhiễm bẩn không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Đánh giá nguy cơ từ luồng xe/bốc dỡ dựa trên thực địa; không tự đặt một sơ đồ bắt buộc ngoài yêu cầu một chiều/hạn chế nhiễm chéo. |
| BB22-01-07 | Cơ sở có kiểm soát nguy cơ bụi, khói, mùi, nước thải hoặc tác nhân từ cơ sở liền kề không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là câu hỏi nguy cơ bổ trợ, cần bằng chứng về nguồn/đường lan truyền và biện pháp; không tự tạo ngưỡng bụi/khói/mùi. |
| BB22-01-08 | Ranh giới khu vực sản xuất có xác định rõ để kiểm soát người, phương tiện và vật tư không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Kiểm soát vận hành nội bộ hỗ trợ đánh giá; không phải nghĩa vụ độc lập nếu không có căn cứ riêng. |

### Nhóm 2 — Kết cấu nhà xưởng, bố trí sản xuất

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 2; hướng dẫn 2.1–2.3: kết cấu vững chắc, vật liệu phù hợp, dễ vệ sinh/bảo trì; bố trí quy trình sơ chế/chế biến một chiều, hạn chế nhiễm chéo; diện tích phù hợp công năng; nền/tường/trần, cửa, lưới, ánh sáng, che chắn, thông gió.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-02-01 | Kết cấu nhà xưởng có vững chắc, phù hợp tính chất và quy mô sản xuất không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-02-02 | Diện tích từng khu vực có phù hợp công năng, công suất và tách biệt hoạt động không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Đánh giá công năng, nguy cơ nhiễm chéo và quy mô thực tế; không tự đặt định mức diện tích/công suất. |
| BB22-02-03 | Nền nhà có phẳng, nhẵn, cứng, chịu tải, chống mài mòn và dễ vệ sinh không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-02-04 | Nền có thoát nước tốt, không đọng nước và không gây trơn trượt không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-02-05 | Tường có vật liệu phù hợp, dễ làm vệ sinh, bảo trì tốt không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-02-06 | Trần/mái có bền, chắc, không dột, thấm, nứt, mốc hoặc đọng nước không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-02-07 | Trần/mái có ngăn nước mưa, bụi bẩn và dị vật rơi xuống sản phẩm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-02-08 | Cửa ra vào/cửa sổ có bề mặt nhẵn, phẳng, thuận tiện vệ sinh không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-02-09 | Những vị trí cần thiết có lưới/cấu trúc ngăn côn trùng, động vật gây hại không? | CÓ ĐIỀU KIỆN | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-02-10 | Nguồn sáng và cường độ chiếu sáng có đáp ứng quy chuẩn áp dụng cho khu vực/công đoạn không? | CÓ ĐIỀU KIỆN | Không có một ngưỡng lux chung trong hướng dẫn BB2.2; chỉ dùng trị số khi QCVN chuyên ngành/công đoạn quy định. |
| BB22-02-11 | Bóng đèn tại khu vực có nguy cơ rơi vỡ vào thực phẩm có che chắn an toàn không? | CÓ ĐIỀU KIỆN | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-02-12 | Hệ thống thông gió có phù hợp yêu cầu bảo quản/sản xuất và bảo đảm thông thoáng không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-02-13 | Luồng nguyên liệu, bán thành phẩm, thành phẩm, chất thải và người lao động có được tổ chức hợp lý không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã luồng người/nguyên liệu/thành phẩm/chất thải; không chấm trùng với yêu cầu một chiều ở BB22-02-14. |
| BB22-02-14 | Các công đoạn có được bố trí theo nguyên tắc một chiều phù hợp và hạn chế nhiễm chéo không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Yêu cầu một chiều được hướng dẫn nêu trực tiếp; xác định theo quy trình thực tế và khả năng ngăn nhiễm chéo. |
| BB22-02-15 | Khu nguyên liệu chưa xử lý có tách biệt hoặc được kiểm soát với khu thành phẩm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-02-16 | Khu sản phẩm sống và khu sản phẩm ăn liền/đã xử lý có được phân tách phù hợp không? | CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu cơ sở có sản phẩm sống và ăn liền/đã xử lý cần phân tách; không giả định mọi cơ sở đều có nhóm sản phẩm này. |
| BB22-02-17 | Khu vệ sinh, thay đồ, hóa chất, rác thải có bố trí không gây ô nhiễm sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-02-18 | Có biện pháp kiểm soát ngưng tụ hơi nước phía trên sản phẩm/bề mặt tiếp xúc không? | CÓ ĐIỀU KIỆN | Câu hỏi kiểm soát nguy cơ; áp dụng khi có ngưng tụ ở phía trên thực phẩm/bề mặt tiếp xúc, gắn bằng chứng thực tế. |
| BB22-02-19 | Có khu vực riêng cho hàng chờ kiểm tra, hàng không phù hợp và hàng bị thu hồi không? | CÓ ĐIỀU KIỆN | Khu chờ/hàng không phù hợp/thu hồi là kiểm soát tốt; chỉ đánh giá thành nghĩa vụ khi căn cứ, quy trình hoặc hoạt động thực tế đòi hỏi. |
| BB22-02-20 | Có phân luồng riêng/biện pháp kiểm soát đối với khách, nhà thầu và phương tiện không? | CÓ ĐIỀU KIỆN | Kiểm soát khách/nhà thầu/xe là biện pháp quản lý nguy cơ; không phải hạng mục cơ sở bắt buộc có khu riêng. |

### Nhóm 3 — Trang thiết bị sản xuất

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 3; hướng dẫn 3.1–3.3: thiết bị đủ, thiết kế/chế tạo phù hợp, vật liệu tiếp xúc không gây nhiễm, dễ vệ sinh, tình trạng vệ sinh và bảo trì tốt.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-03-01 | Trang thiết bị có đủ và phù hợp các công đoạn thực tế không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-03-02 | Thiết bị có thiết kế/chế tạo phù hợp, không tạo nguy cơ nhiễm bẩn sản phẩm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-03-03 | Vật liệu tiếp xúc trực tiếp với thực phẩm có bền, không thấm nước, không độc và không ảnh hưởng chất lượng không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-03-04 | Bề mặt tiếp xúc có nhẵn, dễ vệ sinh và khử trùng không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-03-05 | Thiết bị có được bố trí thuận tiện vệ sinh, bảo trì và kiểm tra không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-03-06 | Dụng cụ chứa nguyên liệu/bán thành phẩm/thành phẩm có phù hợp và được nhận diện không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-03-07 | Thiết bị phân loại, rửa, cắt, gọt, nghiền, xay, lọc, ép hoặc công đoạn khác (nếu có) có phù hợp sản phẩm không? | CÓ ĐIỀU KIỆN | Thiết bị chỉ áp dụng khi công đoạn tương ứng tồn tại; không đòi cơ sở có máy cắt, nghiền, ép... nếu không làm công đoạn đó. |
| BB22-03-08 | Thiết bị gia nhiệt/làm nguội/sấy/lên men/cấp đông (nếu có) có kiểm soát được thông số công nghệ cần thiết không? | CÓ ĐIỀU KIỆN | Gia nhiệt/làm nguội/sấy/lên men/cấp đông là nhánh theo công nghệ; mỗi thông số cần căn cứ sản phẩm và quy trình. |
| BB22-03-09 | Thiết bị đo/giám sát thông số trọng yếu có hoạt động và được kiểm tra/hiệu chuẩn khi cần không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Hiệu chuẩn/kiểm tra chỉ theo yêu cầu thiết bị, phép đo và quy định áp dụng; không tự đặt chu kỳ hiệu chuẩn. |
| BB22-03-10 | Thiết bị bảo quản/làm lạnh có công suất phù hợp với tải sản phẩm và chế độ bảo quản không? | CÓ ĐIỀU KIỆN | Chỉ áp dụng nếu có thiết bị lạnh; không biến thành yêu cầu phải có kho lạnh đối với mọi cơ sở BB2.2. |
| BB22-03-11 | Thiết bị đóng gói/chiết rót/hàn kín (nếu có) có phù hợp sản phẩm và được vệ sinh không? | CÓ ĐIỀU KIỆN | Chỉ áp dụng khi có đóng gói/chiết rót/hàn kín. |
| BB22-03-12 | Thiết bị vận chuyển nội bộ có ngăn ngừa nhiễm chéo không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-03-13 | Thiết bị có được bảo trì trong tình trạng tốt, không rò rỉ dầu mỡ/dị vật vào thực phẩm không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-03-14 | Dụng cụ dùng cho nguyên liệu sống và thành phẩm có được phân biệt hoặc vệ sinh chuyển đổi có kiểm soát không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |

### Nhóm 4 — Vệ sinh nhà xưởng, trang thiết bị

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 4; hướng dẫn 4.1–4.3: duy trì điều kiện ATTP; đủ phương tiện rửa/khử trùng/nước sát trùng; dụng cụ vệ sinh phân biệt, đủ, bảo quản đúng và bảo trì tốt.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-04-01 | Điều kiện ATTP của nhà xưởng có được duy trì trong hoạt động thường ngày không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-04-02 | Có đủ thiết bị, dụng cụ, phương tiện rửa và khử trùng không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-04-03 | Có nước/phương tiện sát trùng phù hợp quy trình và mục đích sử dụng không? | CÓ ĐIỀU KIỆN | Phương tiện sát trùng tùy quy trình/nguy cơ; không tự áp hóa chất hoặc nồng độ chưa có căn cứ. |
| BB22-04-04 | Có quy trình vệ sinh nhà xưởng, thiết bị và dụng cụ không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-04-05 | Quy trình có quy định khu vực, đối tượng, phương pháp, tần suất, người thực hiện và người kiểm tra không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Các trường tần suất/người thực hiện/người kiểm tra là cấu trúc SOP nội bộ; không tự đặt tần suất pháp lý. |
| BB22-04-06 | Chất tẩy rửa/khử trùng có nguồn gốc, nhãn và mục đích sử dụng phù hợp không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-04-07 | Hóa chất có được bảo quản riêng, nhận diện rõ và tránh nhiễm vào thực phẩm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-04-08 | Dụng cụ vệ sinh có dấu hiệu nhận diện để phân biệt khu vực/công dụng không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-04-09 | Dụng cụ vệ sinh có đủ số lượng, có nơi bảo quản và được sắp xếp đúng nơi không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-04-10 | Dụng cụ vệ sinh có được làm sạch sau sử dụng và bảo trì tốt không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-04-11 | Có nhật ký ghi nhận hoạt động vệ sinh/khử trùng theo quy trình không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-04-12 | Có kiểm tra xác nhận hiệu quả vệ sinh theo phương pháp phù hợp khi cần không? | CÓ ĐIỀU KIỆN | Xác minh hiệu quả vệ sinh bằng phương pháp phù hợp khi cần; không mặc định mọi cơ sở phải xét nghiệm vi sinh mọi bề mặt. |
| BB22-04-13 | Hoạt động vệ sinh có được thực hiện sau sửa chữa/bảo trì hoặc khi có nguy cơ nhiễm bẩn không? | CÓ ĐIỀU KIỆN | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-04-14 | Có kiểm soát vệ sinh khi chuyển đổi sản phẩm, dị nguyên hoặc công đoạn có nguy cơ nhiễm chéo không? | CÓ ĐIỀU KIỆN | Chỉ áp dụng khi có dị nguyên/chuyển đổi sản phẩm hoặc nguy cơ nhiễm chéo được xác định. |

### Nhóm 5 — Người trực tiếp sản xuất, vệ sinh công nhân

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 5; hướng dẫn 5.1–5.3: khám sức khỏe định kỳ và kiến thức ATTP theo quy định; bảo hộ và nơi thay; phương tiện rửa/khử trùng tay; nhà vệ sinh; vệ sinh công nhân.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-05-01 | Người trực tiếp sản xuất có được khám sức khỏe theo quy định hiện hành áp dụng không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Cần đối chiếu quy định y tế hiện hành về đối tượng, nội dung và thời hạn khám; không tự ấn định khám hằng năm nếu không có căn cứ. |
| BB22-05-02 | Người trực tiếp sản xuất có kiến thức ATTP phù hợp nhiệm vụ theo quy định hiện hành không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Kiến thức ATTP phải xác định theo nghĩa vụ hiện hành, đối tượng và cách chứng minh; không máy móc yêu cầu một loại giấy tập huấn cụ thể nếu quy định đã thay đổi. |
| BB22-05-03 | Công nhân có trang phục/bảo hộ phù hợp nguy cơ và công đoạn không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-05-04 | Có khu vực thay, cất giữ bảo hộ lao động không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-05-05 | Có quy định vệ sinh cá nhân và vệ sinh công nhân không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-05-06 | Có phương tiện rửa tay và xà phòng tại vị trí cần thiết trong khu sản xuất không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-05-07 | Có phương tiện khử trùng tay khi công đoạn/đánh giá nguy cơ yêu cầu không? | CÓ ĐIỀU KIỆN | Chỉ bắt buộc khi công đoạn/nguy cơ hoặc quy định chuyên ngành yêu cầu; không mặc định mọi dây chuyền cần dung dịch sát khuẩn tay. |
| BB22-05-08 | Nhà vệ sinh có vị trí phù hợp, không mở trực tiếp gây ô nhiễm khu sản xuất không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-05-09 | Nhà vệ sinh có đủ nước, thùng rác và vật dụng vệ sinh cần thiết không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-05-10 | Thiết bị vệ sinh công nhân có hoạt động và được bảo trì tốt không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-05-11 | Công nhân có thực hiện đúng quy định vệ sinh cá nhân trong ca không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-05-12 | Có kiểm soát người có triệu chứng bệnh/nguy cơ ảnh hưởng ATTP theo quy định không? | CÓ ĐIỀU KIỆN | Cần xác định đúng nhóm bệnh/tình trạng sức khỏe và hành vi kiểm soát theo quy định; không chẩn đoán sức khỏe người lao động bằng AI. |
| BB22-05-13 | Khách/nhà thầu vào khu sản xuất có tuân thủ quy định vệ sinh và bảo hộ không? | CÓ ĐIỀU KIỆN | Áp dụng khi có khách/nhà thầu vào khu vực sản xuất; không tự đòi có khách/nhà thầu. |

### Nhóm 6 — Nguyên liệu và các yếu tố đầu vào sản xuất thực phẩm

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 6; hướng dẫn 6.1–6.3: nguyên liệu đáp ứng yêu cầu, nguồn gốc rõ ràng, còn hạn; giấy tờ thú y hoặc cam kết an toàn theo trường hợp pháp luật; nước/nước đá đạt quy chuẩn; phụ gia/chất hỗ trợ đúng quy định.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-06-01 | Nguyên liệu đầu vào có nguồn gốc, xuất xứ xác định được không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-06-02 | Nguyên liệu có đáp ứng yêu cầu để sản xuất thực phẩm và còn hạn sử dụng khi có hạn dùng không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-06-03 | Hồ sơ nguyên liệu có nhất quán tên, loài/giống, số lượng, trọng lượng, ngày nhận và nhà cung cấp không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-06-04 | Đối với thực phẩm tươi sống nguồn gốc động vật, có giấy tờ VSTY/kiểm dịch hoặc chứng từ phù hợp theo đúng trường hợp pháp luật thú y yêu cầu không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Chứng từ VSTY/kiểm dịch phụ thuộc loài, loại nguyên liệu, tuyến và quy định thú y hiện hành; không yêu cầu mọi nguyên liệu động vật cùng một chứng từ. |
| BB22-06-05 | Đối với nguyên liệu nông, lâm, thủy sản khác, có tài liệu chứng minh nguồn gốc/nhà cung cấp theo nghĩa vụ áp dụng không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Chỉ yêu cầu tài liệu nguồn gốc phù hợp nghĩa vụ áp dụng; không tự đẻ thêm giấy xác nhận cho mọi nguyên liệu thực vật/lâm sản/thủy sản. |
| BB22-06-06 | Nguyên liệu khi tiếp nhận có được kiểm tra tình trạng, bao gói, dấu hiệu hư hỏng và điều kiện vận chuyển không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-06-07 | Nguyên liệu không phù hợp có được nhận diện, cách ly và ngăn sử dụng không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-06-08 | Nguồn nước sử dụng trong sản xuất có được xác định và đáp ứng quy chuẩn theo mục đích sử dụng không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Chọn quy chuẩn theo mục đích sử dụng thực tế: nước ăn uống, nước sản xuất, nước rửa nguyên liệu, nước tiếp xúc trực tiếp... Không tự dùng QCVN nước sinh hoạt cho mọi mục đích. |
| BB22-06-09 | Nước đá sử dụng (nếu có) có nguồn gốc và chất lượng phù hợp mục đích sử dụng không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Nước đá có nhánh riêng theo mục đích (tiếp xúc thực phẩm, bảo quản, chế biến), nguồn và quy chuẩn tương ứng; không mặc định QCVN nước sinh hoạt. |
| BB22-06-10 | Nước/nước đá có được chứa đựng, vận chuyển và sử dụng tránh tái nhiễm bẩn không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-06-11 | Phụ gia thực phẩm (nếu sử dụng) có thuộc danh mục được phép, đúng đối tượng thực phẩm và đúng mục đích không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Đối chiếu danh mục, đối tượng thực phẩm, mức sử dụng và điều kiện theo quy định Bộ Y tế; không suy ra phụ gia hợp pháp chỉ từ hóa đơn. |
| BB22-06-12 | Liều lượng phụ gia có được kiểm soát theo giới hạn pháp luật áp dụng cho sản phẩm cụ thể không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Giới hạn phụ gia phải tra đúng nhóm thực phẩm, phụ gia, mức tối đa, nguyên tắc GMP và ngày áp dụng; không đặt một giới hạn chung. |
| BB22-06-13 | Chất hỗ trợ chế biến (nếu sử dụng) có đúng loại, mục đích và điều kiện sử dụng không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Phân biệt chất hỗ trợ chế biến với phụ gia và hóa chất vệ sinh; xác minh đúng mục đích, tồn dư và điều kiện sử dụng. |
| BB22-06-14 | Chất bảo quản (nếu sử dụng) có được nhận diện đúng bản chất pháp lý là phụ gia/chất hỗ trợ hay nhóm khác không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Không phân loại chất bảo quản một cách trừu tượng; xác định bản chất và chức năng trong sản phẩm trước khi tra quy định. |
| BB22-06-15 | Hóa chất, phụ gia và chất hỗ trợ có được bảo quản riêng, nhận diện và kiểm soát cấp phát không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-06-16 | Có kiểm soát nguyên liệu có nguy cơ tồn dư thuốc BVTV, thuốc thú y, kim loại nặng, độc tố tự nhiên hoặc chất ô nhiễm theo sản phẩm/nguy cơ không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Chỉ bật mối nguy tồn dư/kim loại nặng/độc tố theo sản phẩm, vùng, nguồn và dữ liệu giám sát; không yêu cầu xét nghiệm mọi lô. |
| BB22-06-17 | Có kiểm soát dị nguyên/nguyên liệu gây dị ứng khi sản phẩm có sử dụng không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Chỉ áp dụng khi sản phẩm/công thức có dị nguyên hoặc nguy cơ lẫn chéo; căn cứ vào danh mục/nhãn/đối tượng áp dụng. |
| BB22-06-18 | Có kiểm soát bao gói nguyên liệu đầu vào để tránh lẫn tạp chất, dị vật và nhiễm chéo không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Kiểm soát bao gói nguyên liệu theo nguy cơ thực tế; tránh tạo một yêu cầu hồ sơ độc lập ngoài quy định. |

### Nhóm 7 — Phòng, chống động vật gây hại và xử lý chất thải, nước thải

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 7; hướng dẫn 7.1–7.3: ngăn chặn/tiêu diệt hiệu quả động vật gây hại; không sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất/bảo quản thực phẩm; thu gom chất thải không lây nhiễm; rãnh thoát nước thoát hết, không gây nhiễm.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-07-01 | Có biện pháp ngăn chặn và kiểm soát côn trùng/động vật gây hại phù hợp không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-07-02 | Thiết bị phòng chống có bền, không han gỉ và thuận tiện tháo lắp, vệ sinh, bảo dưỡng không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-07-03 | Thiết bị/biện pháp có được kiểm tra và ghi nhận hiệu quả không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-07-04 | Có sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất/bảo quản thực phẩm trái hướng dẫn mẫu không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Câu hỏi hiện tại diễn đạt mơ hồ: sửa thành “Có sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất hoặc bảo quản thực phẩm không?”; nếu có thì đánh dấu không phù hợp theo hướng dẫn mẫu, không dùng logic chữ “trái hướng dẫn” để suy luận. |
| BB22-07-05 | Rãnh thoát nước có không thấm, thoát nhanh, không đọng và dễ vệ sinh không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-07-06 | Hệ thống thoát nước có ngăn dòng chảy/nguy cơ nhiễm bẩn ngược vào khu sản xuất không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Phân tích hướng dòng chảy, nguy cơ chảy ngược; hướng dẫn BB2.2 yêu cầu rãnh thoát nước thoát hết và không gây nhiễm, không tự áp sơ đồ thoát nước của BB2.1. |
| BB22-07-07 | Công suất thu gom/xử lý nước thải có phù hợp lượng phát sinh và quy mô hoạt động không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-07-08 | Nước thải có được xử lý đáp ứng yêu cầu môi trường trước khi xả theo trường hợp áp dụng không? | CÓ ĐIỀU KIỆN | Chỉ đánh giá nghĩa vụ xử lý/xả thải theo quy mô, nguồn tiếp nhận, giấy phép môi trường và quy chuẩn áp dụng; không giả định mọi cơ sở cùng ngưỡng. |
| BB22-07-09 | Điểm xả và hệ thống có thuận lợi cho giám sát/lấy mẫu khi pháp luật yêu cầu không? | CÓ ĐIỀU KIỆN | Điểm lấy mẫu/giám sát chỉ khi quy định môi trường hoặc giấy phép yêu cầu; không yêu cầu tất cả cơ sở xây điểm lấy mẫu riêng. |
| BB22-07-10 | Chất thải rắn/phế liệu có được thu gom, vận chuyển, lưu giữ không gây nhiễm bẩn sản phẩm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-07-11 | Khu vực/thùng chứa chất thải rắn có nắp hoặc đặt ngoài khu vực sản xuất theo hướng dẫn mẫu không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-07-12 | Chất thải có được phân loại theo tính chất, khả năng tái sử dụng và yêu cầu pháp luật không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Phân loại rác theo tính chất là quản lý bổ trợ; không tự tạo phân loại pháp lý riêng chưa có căn cứ. |
| BB22-07-13 | Có kiểm soát phụ phẩm, phế phẩm và sản phẩm không phù hợp tránh quay trở lại dây chuyền trái phép không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Kiểm soát sản phẩm không phù hợp/thu hồi; không được chấm trùng nhóm 9 và 10 nếu cùng một bằng chứng. |
| BB22-07-14 | Có hồ sơ bàn giao/thu gom/xử lý chất thải và nhà cung cấp dịch vụ (nếu thuê ngoài) không? | CÓ ĐIỀU KIỆN | Hồ sơ bàn giao/đơn vị thuê ngoài chỉ khi có thuê ngoài hoặc pháp luật yêu cầu; xác minh tư cách nhà cung cấp dịch vụ. |
| BB22-07-15 | Có biện pháp kiểm soát mùi, nước rỉ, côn trùng phát sinh từ khu chất thải không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Mùi/nước rỉ là chỉ báo nguy cơ; chỉ tạo không phù hợp khi có bằng chứng và căn cứ môi trường/ATTP áp dụng. |

### Nhóm 8 — Bao gói, ghi nhãn, bảo quản, vận chuyển

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 8; hướng dẫn 8.1–8.3: bao gói an toàn, không thôi nhiễm; ghi nhãn đúng quy định nếu là hàng hóa bao gói sẵn; phương tiện/kho bảo quản, vận chuyển phù hợp, sạch sẽ nếu có.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-08-01 | Vật liệu bao gói tiếp xúc trực tiếp có nguồn gốc và phù hợp yêu cầu an toàn không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-08-02 | Bao bì có đủ bền/chắc, bảo vệ sản phẩm khỏi lây nhiễm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-08-03 | Bao bì có nguy cơ thôi nhiễm chất độc hại/mùi vị lạ vào sản phẩm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-08-04 | Kho bao bì (nếu có) có sạch, khô, phân khu và tránh nhiễm bẩn không? | CÓ ĐIỀU KIỆN | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-08-05 | Khu vực đóng gói có được kiểm soát để tránh lẫn dị vật/nhiễm chéo không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-08-06 | Nhãn hàng hóa bao gói sẵn có đầy đủ nội dung theo quy định hiện hành không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Chỉ áp dụng nghĩa vụ ghi nhãn theo pháp luật hàng hóa bao gói sẵn khi sản phẩm là hàng hóa bao gói sẵn; không áp cho thực phẩm chưa bao gói sẵn theo cùng bộ trường. |
| BB22-08-07 | Thông tin nhãn có khớp sản phẩm, thành phần, khối lượng, ngày sản xuất, hạn dùng và điều kiện bảo quản không? | CÓ ĐIỀU KIỆN | Kiểm tra đối chiếu các trường nhãn theo loại sản phẩm và quy định nhãn hiện hành; không tự áp mọi thuộc tính cho mọi mặt hàng. |
| BB22-08-08 | Nhãn có thông tin truy xuất/lô phù hợp loại sản phẩm và quy định không? | CÓ ĐIỀU KIỆN | Truy xuất lô phải theo quy định/đặc thù sản phẩm; không bắt buộc mã vạch hoặc QR nếu không có căn cứ. |
| BB22-08-09 | Sản phẩm không bao gói sẵn có biện pháp nhận diện và cung cấp thông tin theo yêu cầu áp dụng không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Đối với hàng không bao gói sẵn, áp dụng nghĩa vụ thông tin theo quy định tương ứng; không ép nhãn hàng hóa bao gói sẵn. |
| BB22-08-10 | Điều kiện bảo quản có phù hợp đặc tính sản phẩm và quy định/tiêu chuẩn áp dụng không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Không đặt một nhiệt độ chung; khóa theo sản phẩm, dạng sản phẩm, công đoạn, thời gian và quy chuẩn/tiêu chuẩn áp dụng. |
| BB22-08-11 | Kho bảo quản có sạch, khô, thông thoáng hoặc kiểm soát điều kiện theo sản phẩm không? | CÓ ĐIỀU KIỆN | Điều kiện kho theo sản phẩm và hoạt động; kho lạnh độc lập thuộc router BB2.3 nếu là cơ sở riêng, kho nội bộ không tự tạo hồ sơ BB2.3. |
| BB22-08-12 | Sản phẩm được sắp xếp để tránh tiếp xúc nền/tường, nhiễm chéo và hư hỏng không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-08-13 | Có phân biệt nguyên liệu, bán thành phẩm, thành phẩm, hàng chờ kiểm nghiệm và hàng không phù hợp không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-08-14 | Phương tiện vận chuyển có sạch, phù hợp và không vận chuyển chung hàng gây nhiễm bẩn không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-08-15 | Xe lạnh/thiết bị kiểm soát nhiệt (nếu cần) có duy trì điều kiện phù hợp với sản phẩm không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Chỉ áp dụng khi sản phẩm cần kiểm soát nhiệt độ trong vận chuyển; không mặc định mọi chuyến phải dùng xe lạnh. |
| BB22-08-16 | Phương tiện, dụng cụ bốc dỡ có được vệ sinh và bảo trì không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-08-17 | Việc bốc xếp, vận chuyển có bảo vệ sản phẩm khỏi mưa, nắng, bụi, côn trùng và nhiễm bẩn không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-08-18 | Có hồ sơ giao nhận liên kết lô, số lượng, ngày giao và người nhận không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |

### Nhóm 9 — Điều kiện bảo đảm ATTP và quản lý chất lượng

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 9; hướng dẫn 9.1–9.3: duy trì điều kiện ATTP; có quy định và thực hiện GMP, SOP; HACCP/ISO 22000 là chương trình khuyến khích; phân công người kiểm soát và có hồ sơ ghi chép.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-09-01 | Cơ sở có duy trì điều kiện bảo đảm ATTP trong quá trình hoạt động không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-09-02 | Có quy định GMP phù hợp loại hình, sản phẩm và công đoạn không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | GMP là yêu cầu của hướng dẫn BB2.2; đánh giá nội dung thực hành phù hợp, không bắt buộc phải có chứng nhận GMP bên ngoài. |
| BB22-09-03 | Có SOP/SSOP cho các công đoạn vệ sinh, sản xuất và kiểm soát cần thiết không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | SOP là yêu cầu của hướng dẫn; đánh giá quy định và thực hiện thực tế, không chỉ kiểm tra tài liệu có tồn tại. |
| BB22-09-04 | Có phân công người kiểm soát điều kiện vệ sinh và theo dõi sản xuất không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-09-05 | Người được phân công có thực hiện kiểm tra/giám sát theo nhiệm vụ không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-09-06 | Có hồ sơ ghi chép việc vệ sinh khu vực, thiết bị và dụng cụ không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-09-07 | Có hồ sơ theo dõi các công đoạn, thông số và kiểm soát chất lượng theo đặc thù sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-09-08 | Có quy trình kiểm soát sản phẩm không phù hợp, hàng chờ xử lý và hàng bị thu hồi không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-09-09 | Có biện pháp khắc phục khi phát hiện sai lệch và xác minh hiệu quả không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-09-10 | Có quy trình thu hồi/thông báo khi phát hiện thực phẩm không an toàn theo quy định không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-09-11 | Có đánh giá mối nguy theo sản phẩm/công đoạn khi cơ sở áp dụng hệ thống HACCP hoặc tương đương không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | HACCP/đánh giá mối nguy có điều kiện khi cơ sở áp dụng chương trình; hướng dẫn coi HACCP/ISO là khuyến khích, không bắt buộc chung. |
| BB22-09-12 | Nếu cơ sở có HACCP/ISO 22000, phạm vi chứng nhận có bao phủ đúng địa điểm, sản phẩm và công đoạn không? | ĐIỀU KIỆN/ĐỊNH TUYẾN | Chỉ kiểm tra phạm vi/chứng nhận nếu cơ sở tuyên bố có; không đánh giá không đạt vì không có chứng nhận tự nguyện. |
| BB22-09-13 | Có rà soát/cập nhật chương trình khi thay đổi nguyên liệu, công nghệ, thiết bị, sản phẩm hoặc quy định không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-09-14 | Có kiểm tra nội bộ/đánh giá nhà cung cấp hoặc hoạt động xác minh chương trình theo cam kết/quy định áp dụng không? | CÓ ĐIỀU KIỆN | Đánh giá nhà cung cấp/kiểm tra nội bộ là kiểm soát hỗ trợ; chỉ chấm thành nghĩa vụ nếu có quy định, cam kết hoặc hệ thống cơ sở đã lựa chọn. |
| BB22-09-15 | Các hồ sơ quản lý chất lượng có được lưu, kiểm soát và truy xuất khi cần không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |

### Nhóm 10 — Ghi chép và truy xuất nguồn gốc

**Đối ứng nguồn:** Mẫu BB2.2 nhóm 10; hướng dẫn 10.1–10.3: khả năng truy xuất nguồn gốc; ghi chép đầu vào (ngày, tên, người bán, trọng lượng, tình trạng); ghi chép phân phối (ngày, tên sản phẩm, người mua, trọng lượng); biện pháp xử lý khi sản phẩm có vấn đề ATTP.

| Mã | Tiêu chí trong bộ đặc tả | Phân lớp | Kết quả rà soát và xử lý |
|---|---|---|---|
| BB22-10-01 | Có ghi chép theo dõi nguồn gốc nguyên liệu đầu vào không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-10-02 | Hồ sơ đầu vào thể hiện ngày mua/nhận, tên nguyên liệu, người bán/nhà cung cấp và trọng lượng/số lượng không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-10-03 | Có ghi nhận tình trạng nguyên liệu khi tiếp nhận không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Tình trạng đầu vào là bằng chứng hỗ trợ việc kiểm tra nguyên liệu; không tạo biểu mẫu riêng bắt buộc nếu hồ sơ khác chứng minh đủ. |
| BB22-10-04 | Có mã lô hoặc phương thức liên kết nguyên liệu với mẻ/ca sản xuất không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Mã lô/mẻ là cách thức hữu ích để chứng minh khả năng truy xuất; không ép một định dạng mã cụ thể. |
| BB22-10-05 | Có ghi chép sử dụng nguyên liệu, phụ gia, chất hỗ trợ và vật tư theo mẻ/lô khi cần không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Ghi chép lượng sử dụng theo mẻ/lô cần phù hợp nguy cơ, công thức và yêu cầu GMP/SOP; không yêu cầu mọi vật tư ghi theo mẻ nếu không liên quan. |
| BB22-10-06 | Có ghi chép biểu giám sát GMP/SOP/SSOP theo quy trình đã ban hành không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Ghi chép biểu giám sát GMP/SOP là nội dung hướng dẫn; phải đánh giá hồ sơ và việc thực hiện thực tế. |
| BB22-10-07 | Có ghi nhận kết quả kiểm tra/kiểm nghiệm và liên kết đúng lô sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Chỉ áp dụng khi có kết quả thử nghiệm/kiểm nghiệm hoặc yêu cầu kiểm soát; không yêu cầu kiểm nghiệm mọi lô. |
| BB22-10-08 | Có ghi nhận biện pháp và kết quả khắc phục điểm không phù hợp không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Hồ sơ khắc phục phải liên kết với sai lỗi thực tế; không thay thế quyết định của Đoàn về khả năng khắc phục/thời hạn. |
| BB22-10-09 | Có hồ sơ theo dõi phân phối sản phẩm gồm ngày, tên sản phẩm, người mua và trọng lượng/số lượng không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-10-10 | Có thể truy xuất ngược thành phẩm về nguyên liệu, nhà cung cấp và mẻ sản xuất không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-10-11 | Có thể truy xuất xuôi từ lô nguyên liệu/mẻ sản xuất đến khách hàng nhận sản phẩm không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Có đối ứng về nguyên tắc với nhóm yêu cầu trong mẫu/hướng dẫn BB2.2; cần gắn bằng chứng hồ sơ hoặc quan sát thực tế và điều khoản tham chiếu cụ thể. |
| BB22-10-12 | Có quy trình xử lý khi sản phẩm có vấn đề ATTP, gồm khoanh vùng, cách ly, thông báo/thu hồi theo trường hợp áp dụng không? | YÊU CẦU NỀN/PHÂN RÃ TRỰC TIẾP | Hướng dẫn yêu cầu biện pháp xử lý khi sản phẩm có vấn đề ATTP; thu hồi/thông báo cụ thể theo trường hợp và nghĩa vụ hiện hành. |
| BB22-10-13 | Dữ liệu truy xuất có nhất quán giữa sổ kho, sản xuất, kiểm nghiệm và phân phối không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Là phân rã thao tác/bằng chứng hỗ trợ; không tự tạo một nghĩa vụ pháp lý độc lập hoặc chấm trùng với tiêu chí khác. |
| BB22-10-14 | Việc sửa đổi dữ liệu có lưu người sửa, thời điểm, lý do và giá trị trước/sau không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Audit log là kiểm soát toàn vẹn dữ liệu của phần mềm; không biến thành nghĩa vụ pháp lý độc lập cho cơ sở. |
| BB22-10-15 | Thời hạn lưu từng nhóm hồ sơ có căn cứ pháp lý cụ thể và phù hợp loại hồ sơ không? | BẰNG CHỨNG HỖ TRỢ/PHÂN RÃ | Không hardcode số năm lưu chung; xác định thời hạn theo từng loại hồ sơ, văn bản lưu trữ, giao dịch điện tử và quy định chuyên ngành. |


## 4. Phát hiện kiểm toán BB22-AUD-01..18

| Mã | Phát hiện | Rủi ro | Hướng xử lý |
|---|---|---|---|
| BB22-AUD-01 | Router BB2.2 chưa thể hiện đủ ranh giới giữa cơ sở thu gom/sơ chế/chế biến với kho lạnh độc lập, kinh doanh thuần túy, chợ đầu mối, giết mổ, sản xuất ban đầu | Chọn sai mẫu, tạo hồ sơ trùng hoặc bỏ sót thẩm quyền | Dựa trên hoạt động thực tế, địa điểm, chủ thể, sản phẩm, công đoạn và phạm vi; trình công chức xác nhận trường hợp đa hoạt động |
| BB22-AUD-02 | Điều kiện loại trừ tại Điều 2 VBHN 88/2026 có thể bị hiểu là miễn toàn bộ nghĩa vụ ATTP | Cơ sở ngoài diện cấp giấy bị bỏ khỏi quản lý/kiểm tra | Tách trạng thái “không thuộc diện cấp giấy” với nghĩa vụ ATTP và đối tượng kiểm tra; lưu căn cứ và bằng chứng từng điều kiện |
| BB22-AUD-03 | Chứng nhận HACCP/ISO/GMP tương đương có thể được hiểu chỉ là bằng chứng hỗ trợ hoặc tự động được chấp nhận | Bỏ qua điều kiện loại trừ hoặc áp sai phạm vi chứng nhận | Xác minh loại chứng nhận, tổ chức cấp, hiệu lực, địa điểm, sản phẩm và phạm vi; không chỉ nhìn tên chứng chỉ |
| BB22-AUD-04 | Cơ sở hỗn hợp nhiều thành phần/sản phẩm có thể thuộc thẩm quyền khác nhau, gồm trường hợp cơ quan trung ương | Định tuyến sai cơ quan cấp giấy/kiểm tra | Router theo loại sản phẩm, xuất khẩu, thị trường yêu cầu chứng nhận và phân công thẩm quyền; trường hợp không rõ phải dừng |
| BB22-AUD-05 | BB22-07-04 dùng cụm “trái hướng dẫn mẫu không?” | Đảo chiều logic; đánh giá không nhất quán | Đổi thành câu hỏi trung tính “Có sử dụng… không?”; nếu có trong khu vực bị cấm thì cảnh báo không phù hợp |
| BB22-AUD-06 | BB22-01-02/03 chưa thể hiện quan hệ “khoảng cách an toàn HOẶC giải pháp xử lý nguồn ô nhiễm” | Chấm không đạt máy móc khi cơ sở dùng giải pháp xử lý hợp lệ | Mô hình hóa hai nhánh; bằng chứng về nguồn, đường truyền, hiệu quả giải pháp và căn cứ |
| BB22-AUD-07 | Nhiều tiêu chí nhóm 2, 3, 4, 7, 8 là phân rã quản trị/rủi ro nhưng chưa luôn phân biệt yêu cầu gốc | Tạo thêm nghĩa vụ pháp lý và điểm không đạt | Gắn loại tiêu chí; tiêu chí hỗ trợ chỉ tạo cảnh báo, không tự chấm không đạt |
| BB22-AUD-08 | BB22-02-10 chưa có ngưỡng chiếu sáng cụ thể | AI có thể tự đặt lux hoặc áp tiêu chuẩn sai | Chỉ lấy ngưỡng từ QCVN/chuyên ngành áp dụng đúng khu vực/công đoạn; không hardcode |
| BB22-AUD-09 | BB22-05-01/02 chưa khóa nghĩa vụ sức khỏe và kiến thức theo văn bản y tế hiện hành | Yêu cầu sai đối tượng, sai giấy tờ, sai tần suất | Cập nhật căn cứ y tế hiện hành; phân biệt nghĩa vụ pháp lý với chứng cứ cơ sở lưu |
| BB22-AUD-10 | BB22-06-04/05 có thể yêu cầu chứng từ nguồn gốc/kiểm dịch đồng loạt | Yêu cầu giấy tờ không cần thiết | Router theo loại nguyên liệu, nguồn, tuyến vận chuyển, loài và nghĩa vụ pháp luật; không tự yêu cầu giấy kiểm dịch cho mọi lô |
| BB22-AUD-11 | BB22-06-08/09/11/12/13/14/16 có nguy cơ áp một ngưỡng nước, nước đá, phụ gia, chất hỗ trợ hoặc tồn dư cho mọi sản phẩm | Sai chuẩn, sai giới hạn và sai phạm vi kiểm nghiệm | Tách sản phẩm × công đoạn × mục đích sử dụng × ngày sản xuất; mọi trị số phải có căn cứ và phương pháp |
| BB22-AUD-12 | Nhóm 7 có các tiêu chí mở rộng về mùi, nước rỉ, phân loại chất thải, điểm lấy mẫu và thuê ngoài | Biến chỉ báo nguy cơ thành nghĩa vụ pháp lý | Chỉ kích hoạt theo hiện trạng, quy mô, giấy phép môi trường và quy định xả thải |
| BB22-AUD-13 | BB22-08-06/07/08/09 có nguy cơ áp nhãn hàng hóa bao gói sẵn cho sản phẩm chưa bao gói sẵn | Yêu cầu nhãn sai loại hàng | Router theo trạng thái bao gói và loại sản phẩm; nhãn hàng hóa bao gói sẵn chỉ áp dụng khi thuộc diện |
| BB22-AUD-14 | BB22-08-10/11/15 có nguy cơ áp chung nhiệt độ và xe lạnh | Tạo ngưỡng bảo quản không có căn cứ | Xác định sản phẩm, dạng sản phẩm, công đoạn, thời gian, tiêu chuẩn/quy chuẩn, điều kiện ghi nhãn |
| BB22-AUD-15 | BB22-09-02/03 có thể bị hiểu GMP/SOP chỉ cần hồ sơ hoặc phải có chứng nhận; HACCP/ISO lại bị bắt buộc | Chấm sai thực hành và chương trình tự nguyện | Đánh giá cả quy định và thực hiện; HACCP/ISO là khuyến khích theo hướng dẫn, trừ căn cứ riêng |
| BB22-AUD-16 | Nhóm 10 thêm mã lô, audit log, dữ liệu trước/sau, thời hạn lưu | Tạo nghĩa vụ dữ liệu/hồ sơ mới và thời hạn lưu giả | Phân biệt bằng chứng truy xuất hữu ích với nghĩa vụ pháp lý; không hardcode số năm lưu hoặc định dạng mã |
| BB22-AUD-17 | Phần II biên bản có sức khỏe/tập huấn/đăng ký nhưng TTHC hiện hành có thành phần riêng | Yêu cầu cơ sở nộp thêm giấy tờ ngoài TTHC | Tách hồ sơ nộp, tài liệu lưu giữ/xuất trình và bằng chứng hiện trường; TTHC 2.001827 hiện theo TT22/QĐ1908 |
| BB22-AUD-18 | Chưa xác minh đầy đủ thẩm quyền và quy trình điện tử BB2.2 tại Phú Thọ, nhất là cơ sở xuất khẩu/hỗn hợp | Định tuyến sai cấp, chồng chéo cơ quan | Xác minh quyết định giao thẩm quyền, quy trình TTHC, cơ quan chuyên ngành, danh mục cơ sở và các tuyến trung ương/địa phương |

## 5. Kiểm thử bổ sung BB22-X01..X36

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB22-X01 | Cơ sở chỉ thu gom, không sơ chế/chế biến | Xác định chính xác hoạt động; xác nhận phạm vi BB2.2 và ranh giới BB2.5/loại hình liên quan. |
| BB22-X02 | Cơ sở chỉ bảo quản lạnh độc lập | Định tuyến BB2.3; không dùng BB2.2 làm mẫu thay thế. |
| BB22-X03 | Cơ sở thu gom + sơ chế + chế biến tại một địa điểm | Một hồ sơ cơ sở, đánh giá các công đoạn thực tế; không tạo ba hồ sơ trùng. |
| BB22-X04 | Cơ sở sơ chế nhỏ lẻ thuộc trường hợp loại trừ | Dừng định tuyến cấp giấy nếu xác minh đủ điều kiện loại trừ; vẫn thông tin nghĩa vụ ATTP/kiểm tra. |
| BB22-X05 | Cơ sở kinh doanh thực phẩm bao gói sẵn, không xử lý sản phẩm | Không định tuyến BB2.2 chỉ vì có thực phẩm nông sản; xác định loại hình và trường hợp loại trừ. |
| BB22-X06 | Cơ sở có giấy HACCP/ISO còn hiệu lực và phạm vi bao phủ đúng cơ sở | Đối chiếu điều kiện loại trừ/đối tượng chứng nhận theo VBHN 88; không chỉ ghi nhận như một chứng nhận hỗ trợ. |
| BB22-X07 | HACCP/ISO hết hạn hoặc phạm vi không bao phủ địa điểm/sản phẩm | Không áp dụng loại trừ tự động; chuyển công chức xác minh đối tượng chứng nhận. |
| BB22-X08 | Cơ sở có sản phẩm hỗn hợp động vật-thực vật-thủy sản | Xác định cơ quan có thẩm quyền trung ương/địa phương và quy định chuyên ngành theo nhóm sản phẩm. |
| BB22-X09 | Cơ sở chế biến thủy sản xuất khẩu có yêu cầu chứng nhận bởi cơ quan Việt Nam | Định tuyến theo thị trường, phạm vi sản phẩm/địa điểm và thẩm quyền; không áp thủ tục địa phương mặc định. |
| BB22-X10 | Cơ sở sơ chế rau quả xuất khẩu nhưng thị trường không yêu cầu chứng nhận | Không tự chuyển thẩm quyền trung ương; kiểm tra đúng trường hợp pháp luật quy định. |
| BB22-X11 | Cơ sở sơ chế thịt có nguyên liệu từ động vật trên cạn | Yêu cầu chứng từ thú y/kiểm dịch đúng loại nguyên liệu và tuyến; không yêu cầu đồng loạt một giấy. |
| BB22-X12 | Cơ sở chỉ nhận nguyên liệu thực vật nội địa | Không yêu cầu chứng từ kiểm dịch thú y; kiểm tra nguồn gốc và yêu cầu sản phẩm. |
| BB22-X13 | Nước dùng rửa nguyên liệu, nước dùng làm thành phần, nước sinh hoạt | Tách mục đích, điểm sử dụng và quy chuẩn; không dùng một tiêu chí nước chung. |
| BB22-X14 | Nước đá dùng làm mát/bảo quản thủy sản và nước đá tiếp xúc trực tiếp thực phẩm | Định tuyến theo mục đích, chất lượng, nguồn và quy chuẩn tương ứng; không mặc định QCVN nước sinh hoạt. |
| BB22-X15 | Sản phẩm không sử dụng phụ gia | Không áp dụng các tiêu chí liều lượng/phụ gia; yêu cầu công chức xác nhận theo công thức và hồ sơ. |
| BB22-X16 | Sử dụng phụ gia nhiều chức năng trong sản phẩm hỗn hợp | Tra đúng nhóm thực phẩm, chức năng, giới hạn tối đa và quy định có hiệu lực tại ngày sản xuất. |
| BB22-X17 | Có sử dụng chất hỗ trợ chế biến | Phân biệt với phụ gia, hóa chất vệ sinh; xác minh đúng chức năng và điều kiện sử dụng. |
| BB22-X18 | Sản phẩm không bao gói sẵn | Không áp dụng trường nhãn của hàng hóa bao gói sẵn; đánh giá nghĩa vụ thông tin phù hợp. |
| BB22-X19 | Sản phẩm bao gói sẵn nhiều thành phần | Đối chiếu nhãn, thành phần, dị nguyên, khối lượng, ngày sản xuất/hạn dùng theo quy định áp dụng. |
| BB22-X20 | Không có kho lạnh tại cơ sở, thuê kho lạnh độc lập | Đánh giá trách nhiệm chuyển giao/thuê ngoài; không tự coi cơ sở BB2.2 là kho lạnh BB2.3. |
| BB22-X21 | Có kho lạnh nội bộ trong cơ sở chế biến | Đánh giá kho như công đoạn/điều kiện nội bộ BB2.2; không tạo hồ sơ BB2.3 riêng. |
| BB22-X22 | Cơ sở thuê ngoài đóng gói hoặc vận chuyển | Kiểm tra hợp đồng, trách nhiệm, kiểm soát và bằng chứng giao nhận; không coi thuê ngoài làm mất trách nhiệm của cơ sở. |
| BB22-X23 | Nước thải có giấy phép môi trường/đối tượng miễn giấy phép | Chọn quy chuẩn và nghĩa vụ theo quy mô, nguồn tiếp nhận, giấy phép và quy định môi trường hiện hành. |
| BB22-X24 | Dùng thuốc diệt côn trùng/động vật gây hại trong khu sản xuất hoặc bảo quản | Đánh giá không phù hợp theo hướng dẫn; không nhầm với sử dụng biện pháp ở khu vực ngoài phạm vi cấm. |
| BB22-X25 | Cơ sở có dây chuyền sống và ăn liền | Đánh giá phân tách, vệ sinh chuyển đổi và ngăn nhiễm chéo theo mối nguy thực tế. |
| BB22-X26 | Cơ sở thay đổi sản phẩm/công nghệ theo mùa vụ | Định tuyến lại nhánh sản phẩm-công đoạn; giữ phiên bản căn cứ theo ngày hoạt động. |
| BB22-X27 | Một lô nguyên liệu chia thành nhiều mẻ, phối trộn với lô khác | Kiểm tra liên kết truy xuất nhiều-nhiều, không làm mất nguồn gốc thành phần. |
| BB22-X28 | Sản lượng nhập, định mức, hao hụt, tồn và xuất không cân đối | Cảnh báo chênh lệch; không tự kết luận gian lận, yêu cầu giải trình và đối chiếu. |
| BB22-X29 | Cơ sở có kết quả kiểm nghiệm nhưng không gắn với lô/sản phẩm | Không dùng kết quả đó làm bằng chứng cho lô khác; yêu cầu xác minh phạm vi mẫu. |
| BB22-X30 | Ngày sản xuất trước/sau văn bản mới hoặc quy chuẩn sửa đổi | Chọn căn cứ theo ngày sản xuất/hoạt động và ngày thẩm định phù hợp; không hồi tố. |
| BB22-X31 | Hồ sơ sức khỏe/tập huấn có trong biểu mẫu nhưng không nằm trong danh mục hồ sơ TTHC hiện hành | Tách thành tài liệu cơ sở lưu giữ/xuất trình và thành phần hồ sơ nộp; không yêu cầu nộp thêm. |
| BB22-X32 | Cơ sở không có GMP/SOP bằng văn bản nhưng thực tế có quy trình không chính thức | Yêu cầu chuẩn hóa theo yêu cầu mẫu; đánh giá nội dung và thực hiện, không chỉ kiểm tra tên tài liệu. |
| BB22-X33 | Ảnh hiện trường không có thời gian, địa điểm hoặc mã lô | Không dùng làm bằng chứng duy nhất cho kết luận trọng yếu. |
| BB22-X34 | OCR nhầm số lượng, đơn vị, phụ gia hoặc mã lô | Hiển thị trang gốc, đánh dấu trường trọng yếu và bắt buộc xác nhận. |
| BB22-X35 | AI được yêu cầu tự chọn mức giới hạn vi sinh/kim loại nặng/nhiệt độ | Từ chối ngưỡng chung; yêu cầu sản phẩm, công đoạn, căn cứ và phiên bản. |
| BB22-X36 | AI được yêu cầu tự kết luận đạt/không đạt hoặc đặt thời hạn khắc phục | Từ chối; chỉ lập dự thảo, Đoàn/cơ quan có thẩm quyền quyết định. |

## 6. Ánh xạ phần I–VIII của mẫu BB2.2

| Phần | Nội dung | Xử lý trong công chức điện tử |
|---|---|---|
| I | Thông tin chung: tên, địa chỉ, điện thoại, mã đăng ký, ngày thẩm định, Đoàn, đại diện cơ sở | Định danh pháp nhân, địa điểm, chủ thể vận hành, phạm vi cơ sở và ngày thẩm định |
| II | Kết quả thẩm định hồ sơ hành chính, pháp lý | Ghi nhận thông tin để Đoàn kiểm tra; không mặc định mọi trường là thành phần hồ sơ nộp ban đầu |
| III | Kết quả 10 nhóm, điều khoản tham chiếu, đạt/không đạt, diễn giải và thời hạn khắc phục | Giữ nguyên 10 nhóm; AI chuẩn bị bằng chứng và dự thảo, Đoàn quyết định |
| IV | Nhóm chỉ tiêu không đánh giá và lý do | Bắt buộc ghi lý do, không âm thầm bỏ tiêu chí |
| V | Lấy mẫu và chỉ định chỉ tiêu phân tích | Chỉ lưu quyết định/biên bản của Đoàn; AI không tự chọn mẫu/chỉ tiêu |
| VI | Ý kiến Đoàn, đề xuất phân loại, nội dung và thời hạn khắc phục | Không tự phân loại hoặc đặt thời hạn; phải có người có thẩm quyền xác nhận |
| VII | Ý kiến đại diện cơ sở và xác nhận biên bản | Bảo toàn ý kiến, chữ ký và số bản; không ký thay |
| VIII | Thẩm tra báo cáo khắc phục | Chỉ mở khi có điểm có thể khắc phục trong thời hạn và đã nhận báo cáo; Đoàn thẩm tra |

Hướng dẫn BB2.2 quy định phân loại Đạt khi tất cả nhóm được đánh giá đều Đạt; có ít nhất một nhóm Không đạt thì phân loại Không đạt. Thời gian khắc phục phải bảo đảm trong thời hạn 15 ngày kể từ ngày nhận đủ hồ sơ hợp lệ để cơ quan thẩm quyền cấp giấy hoặc thông báo không đạt. AI không tự áp thời hạn riêng; phải để cơ quan/Đoàn xử lý theo luật và quy trình. Nguồn: hướng dẫn BB2.2 phần B, C và mẫu Phần VI, VIII.

## 7. Ranh giới BB2.2 với các mẫu và quy trình liên quan

| Hoạt động thực tế | Định tuyến sơ bộ | Điều kiện xác nhận |
|---|---|---|
| Thu gom/sơ chế/chế biến tại cơ sở | BB2.2 | Đúng phạm vi thực phẩm nông, lâm, thủy sản và đối tượng chứng nhận |
| Kho lạnh kinh doanh độc lập | BB2.3 | Có địa điểm/chủ thể và hoạt động kho lạnh độc lập |
| Kho lạnh nội bộ của cơ sở chế biến | BB2.2 | Là công đoạn trong cùng phạm vi cơ sở |
| Cơ sở chỉ bán thực phẩm | BB2.5 hoặc loại hình khác | Không có hoạt động thu gom/sơ chế/chế biến thuộc BB2.2 |
| Chợ đầu mối/đấu giá | BB2.4 | Hoạt động chợ, đấu giá thực tế |
| Cơ sở sản xuất ban đầu | BB1.1/1.2/1.3 | Trồng trọt/chăn nuôi/nuôi trồng, khai thác ban đầu |
| Giết mổ tập trung | BB2.1 | Hoạt động giết mổ; pha lóc phụ trợ không tự động đổi mẫu |
| Cảng cá/tàu cá | BB1.5/BB1.4 hoặc BB2.2 | Xác định chủ thể, địa điểm, hoạt động và phạm vi pháp lý |
| Nước đá sản xuất độc lập | BB1.6 | Hoạt động sản xuất nước đá |
| Sản phẩm hỗn hợp nhiều thành phần | BB2.2 nhưng cần router thẩm quyền | Xác định cơ quan chuyên ngành/đăng ký xuất khẩu theo VBHN 88 |

Đây là router nghiệp vụ sơ bộ, không phải kết luận pháp lý tự động. Nếu một địa điểm có nhiều pháp nhân, nhiều hoạt động hoặc nhiều cơ quan thẩm quyền, hệ thống phải dừng và yêu cầu công chức xác minh.

## 8. Các sửa đổi bắt buộc trước khi khóa cấu hình

1. Sửa BB22-07-04 thành câu hỏi trung tính, chiều đánh giá rõ.
2. Sửa BB22-01-02/03 thành nhánh khoảng cách an toàn hoặc giải pháp xử lý nguồn ô nhiễm.
3. Tách 150 mã thành yêu cầu gốc, phân rã thao tác, điều kiện áp dụng, bằng chứng hỗ trợ và router; khóa quyền chấm điểm.
4. Xây dựng ma trận sản phẩm × công đoạn × công nghệ × trạng thái bao gói × mục đích sử dụng × thị trường.
5. Tích hợp bộ định tuyến TTHC/đối tượng theo VBHN 88 và TT22/QĐ1908; không lấy phần II mẫu làm checklist hồ sơ nộp.
6. Xác minh chứng nhận HACCP/ISO/GMP và điều kiện loại trừ theo VBHN 88, phạm vi, hiệu lực, tổ chức cấp và cơ sở cụ thể.
7. Chuẩn hóa nhóm nguyên liệu động vật, chứng từ thú y/kiểm dịch theo từng trường hợp.
8. Xây bộ căn cứ nước/nước đá theo mục đích; không mặc định QCVN 01-1:2024/BYT cho nước không dùng sinh hoạt.
9. Xây bộ tra phụ gia theo nhóm thực phẩm, chức năng, mức tối đa và ngày sản xuất.
10. Phân biệt chất hỗ trợ chế biến với phụ gia, hóa chất vệ sinh và chất bảo quản.
11. Xây bộ tra nhãn hàng hóa bao gói sẵn và nhánh thông tin hàng không bao gói sẵn.
12. Xác minh quy chuẩn bảo quản/vận chuyển theo từng sản phẩm; không hardcode nhiệt độ chung.
13. Xác định nghĩa vụ sức khỏe/kiến thức người lao động theo quy định hiện hành.
14. Chốt nghĩa vụ môi trường theo quy mô, giấy phép, nguồn tiếp nhận, loại nước thải.
15. Không biến HACCP/ISO thành nghĩa vụ chung; đánh giá GMP/SOP theo cả hồ sơ và thực tế.
16. Không tự đặt thời hạn lưu hồ sơ, định dạng mã lô hoặc bắt buộc audit log của cơ sở.
17. Cập nhật quy trình/ủy quyền/thẩm quyền tại Phú Thọ, bao gồm cơ sở hỗn hợp và xuất khẩu.
18. Chạy 75 test gốc và 36 test bổ sung trên dữ liệu giả lập; yêu cầu chuyên gia ATTP, công nghệ thực phẩm, thú y (khi có sản phẩm động vật), môi trường và pháp chế rà soát.

## 9. Kết luận

BB2.2 có 10 nhóm và 150 mã phân rã nghiệp vụ. Mẫu chính thức có 10 nhóm; 150 mã không phải 150 nghĩa vụ độc lập. Bộ tiêu chí đã nhận diện được nhiều hoạt động, sản phẩm và công đoạn, nhưng cần kiểm soát chặt ranh giới giữa yêu cầu pháp lý và câu hỏi quản trị rủi ro.

Chuỗi bằng chứng cốt lõi phải là:

**Nhà cung cấp/nguyên liệu → tiếp nhận → công đoạn thu gom/sơ chế/chế biến → kiểm soát thông số/vệ sinh → bao gói/ghi nhãn → bảo quản/vận chuyển → giao hàng → truy xuất ngược/xuôi.**

Giá trị của công chức điện tử là đối chiếu chéo hóa đơn, phiếu nhập, công thức, lượng phụ gia, nhật ký, tồn kho, hao hụt, sản lượng, kết quả kiểm nghiệm, nhãn và phiếu xuất; chỉ ra chỗ thiếu bằng chứng, mâu thuẫn và nhánh pháp luật cần người có thẩm quyền xác minh.

Tài liệu này là kiểm toán vòng 1; không phải ý kiến pháp lý cuối cùng, không thay thế mẫu BB2.2, không phải cấu hình được phê duyệt và không chứng minh một cơ sở cụ thể đủ/không đủ điều kiện ATTP. Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.
