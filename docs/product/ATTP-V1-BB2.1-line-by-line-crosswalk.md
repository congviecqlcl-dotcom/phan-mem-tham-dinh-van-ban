# ĐỐI CHIẾU TỪNG DÒNG BIỂU MẪU VÀ KIỂM TOÁN TIÊU CHÍ — BB2.1 CƠ SỞ GIẾT MỔ ĐỘNG VẬT TẬP TRUNG

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 02/12/2026
- Bộ tiêu chí nguồn: `docs/product/ATTP-V1-BB2.1-programmable-criteria.md`, SHA nguồn `9859168e9e48a6d10f7e3cd3224c3e6263737c90`
- Nguồn mẫu/hướng dẫn: TT17/2024/TT-BNNPTNT, Phụ lục II, BB2.1, Công báo 1327+1328 ngày 12/12/2024.
- Văn bản thú y mới: TT49/2026/TT-BNNMT, Công báo 581 ngày 17/11/2026, hiệu lực 15/12/2026.
- Trạng thái: kiểm toán nghiệp vụ/pháp lý vòng 1; chưa phê duyệt cấu hình chạy thật.

## 1. Kết luận điều hành

Đã kiểm tra nhánh review và xác nhận trước đó **chưa có** tài liệu `ATTP-V1-BB2.1-line-by-line-crosswalk.md`. Bộ tiêu chí nguồn có **164 mã duy nhất**, phân bổ **8/45/13/14/13/15/15/15/12/14** theo 10 nhóm; có **68 tình huống kiểm thử** và **19 SOP**.

Đối chiếu 164/164 mã với 10 nhóm chính thức của biểu mẫu và hướng dẫn BB2.1. Cấu trúc số nhóm khớp mẫu. Tuy nhiên, một số tiêu chí đã trộn lẫn yêu cầu thẩm định điều kiện cơ sở ATTP với hoạt động kiểm soát giết mổ/kiểm tra vệ sinh thú y do nhân viên thú y có thẩm quyền thực hiện. Cần tách hẳn hai nghiệp vụ trước khi khóa cấu hình.

**Phát hiện pháp lý quan trọng:** TT49/2026/TT-BNNMT ban hành ngày 31/10/2026, đăng Công báo ngày 17/11/2026 và có hiệu lực **15/12/2026**. Tại thời điểm rà soát 02/12/2026, văn bản đã ban hành nhưng chưa có hiệu lực. Từ 15/12/2026, TT49 thay thế/bãi bỏ TT09/2016, TT10/2022, TT15/2024 và Điều 24 TT09/2025 như Điều 18; có quy định chuyển tiếp tại Điều 17. Không áp dụng TT49 sớm cho hồ sơ trước ngày hiệu lực; không tiếp tục dùng căn cứ bị bãi bỏ cho nghiệp vụ kiểm soát giết mổ từ ngày hiệu lực. Đây không phải văn bản tự động thay thế mẫu BB2.1 hoặc toàn bộ quy trình cấp giấy ATTP.

**Kết luận:** BB2.1 đạt cấu trúc 10 nhóm và độ phủ 164 mã ở mức phân rã nghiệp vụ; **chưa đủ điều kiện khóa cấu hình chạy thật**. Các điểm phải sửa gồm: đảo chiều logic tiêu chí hệ thống uống nước cưỡng bức; mô hình hóa đúng lựa chọn “hố sát trùng HOẶC phương tiện khử trùng”; phân lớp tiêu chí dấu/tem và hồ sơ kiểm soát giết mổ; tách vai trò nhân viên thú y; versioning TT49; rà soát các trị số kỹ thuật, điều kiện theo loài/công đoạn; và hoàn thiện ánh xạ phần I–VIII.

## 2. Nguồn chính thức và căn cứ theo thời gian

1. **TT17/2024/TT-BNNPTNT, Phụ lục II, mẫu và hướng dẫn BB2.1**
   - Công báo: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52995?format=pdf
   - Mẫu BB2.1: Công báo trang 41–47; PDF trang 39–45.
   - Hướng dẫn BB2.1: Công báo trang 48–64; PDF trang 46–62.
2. **TT49/2026/TT-BNNMT – Quy định về kiểm soát giết mổ và kiểm tra vệ sinh thú y**
   - Công báo số 581 ngày 17/11/2026: https://congbaocdn.chinhphu.vn/180507251028987904/2026/11/17/470926-1794549337_v1_1794879876_signed.pdf
   - Điều 3: định nghĩa ca giết mổ, ngày giết mổ, lô giết mổ, nhân viên thú y.
   - Điều 5–8: nguyên tắc, kiểm tra trước/sau giết mổ, xử lý và yêu cầu VSTY.
   - Điều 9–10: dấu kiểm soát giết mổ, tem VSTY (kể cả hình thức tem điện tử).
   - Điều 11: lưu trữ, chia sẻ thông tin kiểm soát giết mổ.
   - Điều 17: chuyển tiếp.
   - Điều 18: hiệu lực 15/12/2026 và bãi bỏ văn bản cũ.
3. Luật ATTP 55/2010/QH12 và sửa đổi, bổ sung còn hiệu lực.
4. Luật Thú y 79/2015/QH13 và các luật sửa đổi, bổ sung còn hiệu lực, gồm Luật 21/2026/QH16 có hiệu lực 01/01/2027. Cần versioning riêng cho các hồ sơ từ 01/01/2027.
5. QCVN 01-150:2017/BNNPTNT được mẫu BB2.1 viện dẫn. Không mặc định kết luận toàn bộ QCVN đã bị thay thế chỉ vì TT49 có hiệu lực; phải kiểm tra riêng hiệu lực QCVN, điều khoản và văn bản ban hành/sửa đổi.
6. Văn bản hiện hành về kiểm dịch/vận chuyển động vật, phụ gia, chất hỗ trợ giết mổ, nước/nước đá, hóa chất, môi trường, chất thải, bao gói, ghi nhãn và truy xuất.

### 2.1. Quy tắc chọn phiên bản

- Ngày thẩm định < 15/12/2026: áp dụng căn cứ có hiệu lực tại ngày đó; TT49 chỉ là văn bản đã ban hành nhưng chưa có hiệu lực.
- Ngày thẩm định từ 15/12/2026: áp dụng TT49 cho nghiệp vụ kiểm soát giết mổ/kiểm tra VSTY; loại bỏ các văn bản bị bãi bỏ theo Điều 18.
- Không dùng TT49 để tự thay mẫu BB2.1, thay thủ tục cấp giấy ATTP hoặc thêm nhóm đánh giá mới.
- Điều 17 TT49 có chuyển tiếp riêng cho dấu kiểm soát giết mổ, tem VSTY/bao bì in tem, giấy xác nhận tập huấn và quyết định/kế hoạch kiểm tra, giám sát đã ban hành trước ngày hiệu lực. Cấu hình phải thể hiện đúng từng đối tượng chuyển tiếp.
- Luật 21/2026/QH16 có hiệu lực 01/01/2027; cần rà soát tiếp căn cứ Luật Thú y sau ngày này, không chỉ dựa vào phiên bản TT49 tại 15/12/2026.

## 3. Kiểm kê và ánh xạ 164 mã

| Nhóm | Tên nhóm chính thức | Số mã | Mã |
|---|---|---:|---|
| 1 | Địa điểm sản xuất | 8 | BB21-01-01..08 |
| 2 | Kết cấu nhà xưởng, bố trí sản xuất | 45 | BB21-02-01..45 |
| 3 | Trang thiết bị sản xuất | 13 | BB21-03-01..13 |
| 4 | Vệ sinh nhà xưởng, trang thiết bị | 14 | BB21-04-01..14 |
| 5 | Người trực tiếp sản xuất, vệ sinh công nhân | 13 | BB21-05-01..13 |
| 6 | Nguyên liệu và các yếu tố đầu vào sản xuất thực phẩm | 15 | BB21-06-01..15 |
| 7 | Phòng, chống côn trùng, động vật gây hại và xử lý chất thải, nước thải | 15 | BB21-07-01..15 |
| 8 | Bao gói, ghi nhãn, bảo quản, vận chuyển | 15 | BB21-08-01..15 |
| 9 | Điều kiện bảo đảm ATTP và quản lý chất lượng | 12 | BB21-09-01..12 |
| 10 | Ghi chép và truy xuất nguồn gốc | 14 | BB21-10-01..14 |
| **Tổng** | | **164** | **164 mã duy nhất** |


### Nhóm 1 — Địa điểm sản xuất

**Đối ứng nguồn chính thức:** BB2.1 mục 1.1–1.3: phù hợp quy hoạch/được cấp phép; khoảng cách thích hợp nguồn ô nhiễm; không đọng/ngập; thẩm định thực tế và phỏng vấn.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-01-01 | Địa điểm cơ sở có phù hợp quy hoạch của địa phương tại thời điểm thẩm định không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-01-02 | Cơ sở có giấy tờ/chấp thuận/cấp phép địa điểm theo quy định áp dụng không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-01-03 | Cơ sở có khoảng cách phù hợp với khu dân cư không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-01-04 | Cơ sở có khoảng cách phù hợp với bệnh viện, trường học, nghĩa trang, khu công nghiệp và nguồn ô nhiễm khác không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-01-05 | Cơ sở có khoảng cách phù hợp với trại chăn nuôi, chợ buôn bán động vật sống và nguồn lây nhiễm dịch bệnh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-01-06 | Cơ sở có nguy cơ ảnh hưởng đến sông, suối, nguồn cung cấp nước sinh hoạt không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-01-07 | Khu vực sản xuất có bị đọng nước hoặc ngập nước không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-01-08 | Nguồn ô nhiễm bên ngoài có đường lan truyền vào khu sản xuất hoặc khu nhốt giữ động vật không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |

### Nhóm 2 — Kết cấu nhà xưởng, bố trí sản xuất

**Đối ứng nguồn chính thức:** BB2.1 mục 2.1–2.3.6: bố trí một chiều; khu bẩn/khu sạch; luồng động vật sống và thịt; khu tiếp nhận/nhốt/cách ly; kích thước, diện tích, độ dốc, chiều cao, ánh sáng, kho và thông khí.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-02-01 | Cơ sở có tường rào bao quanh, cách biệt khu vực xung quanh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-02-02 | Tại cổng có hố sát trùng kích thước tối thiểu 0,8 m × 0,4 m × 0,15 m hoặc phương tiện khử trùng người và xe theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Hướng dẫn cho phép hố sát trùng tối thiểu 0,8×0,4×0,15 m HOẶC phương tiện khử trùng người và xe tại cổng. Logic phải thể hiện lựa chọn thay thế, không yêu cầu đồng thời cả hai. |
| BB21-02-03 | Đường nhập động vật sống và đường xuất thịt sau giết mổ có tách biệt không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-04 | Động vật sống có bị vận chuyển qua khu sạch không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-05 | Khu hành chính và khu sản xuất có được phân biệt/tách biệt không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-06 | Có phòng thay trang phục bảo hộ trước và sau khi làm việc không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-07 | Khu nhập động vật, khu nhốt giữ, khu cách ly động vật nghi mắc bệnh và nơi xử lý động vật chết có được bố trí tách biệt phù hợp không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-08 | Khu bẩn và khu sạch có tách biệt, tổ chức theo nguyên tắc một chiều từ bẩn đến sạch không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-09 | Nhà vệ sinh có cách biệt với khu giết mổ và cửa không mở thông trực tiếp vào khu giết mổ không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-10 | Nơi xử lý động vật chết, nội tạng không ăn được có tách biệt để không lây nhiễm sản phẩm ăn được không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-11 | Thiết bị xuống động vật từ phương tiện vận chuyển có thuận tiện, an toàn và hạn chế gây thương tích không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-12 | Cầu dẫn trâu, bò, ngựa có độ dốc không quá 20° theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-13 | Cầu dẫn lợn, dê, cừu có độ dốc không quá 15° theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-14 | Nơi nhốt giữ có mái che, nền bền, không trơn trượt, thoát nước, dễ vệ sinh và chia ô chuồng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-02-15 | Diện tích nhốt giữ có phù hợp mốc theo hướng dẫn mẫu và nhóm trọng lượng/loài tương ứng không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-16 | Động vật trong khu nhốt giữ có được tiếp cận nước uống dễ dàng khi cần không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-17 | Có sử dụng hệ thống uống nước cưỡng bức không? | YÊU CẦU CÓ ĐIỀU KIỆN | Đặc tả hiện đặt câu hỏi dạng có/không dễ đảo chiều. Nguồn yêu cầu KHÔNG bố trí hệ thống uống nước cưỡng bức; sửa logic thành điều kiện phủ định rõ ràng. |
| BB21-02-18 | Có đường dẫn liền với khu nhốt để lùa dẫn động vật thuận tiện, hạn chế gây đau đớn không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-19 | Mái/trần khu giết mổ có kín, bền, không dột và không thấm nước không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-02-20 | Tường phía trong khu giết mổ có bền, nhẵn, chống ẩm mốc, dễ làm sạch không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-02-21 | Chiều cao sàn đến mái/trần tại nơi tháo tiết có đạt mốc 3,6 m theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-22 | Chiều cao tại nơi đun nước nóng/làm lông lợn, dê, cừu có đạt mốc 4,8 m theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-23 | Chiều cao tại nơi pha lóc thịt có đạt mốc 3,0 m theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-24 | Khoảng cách từ thiết bị treo đến trần/mái có ít nhất 1,0 m theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-25 | Giá treo/giá đỡ có bảo đảm thân thịt cao hơn mặt sàn ít nhất 0,3 m không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-26 | Khu giết mổ gia cầm có bàn/bệ lấy phủ tạng cao ít nhất 0,9 m, bền, không thấm nước, dễ vệ sinh không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-27 | Sàn có bền, không thấm nước, chống trơn trượt, dễ làm sạch/khử trùng và thoát nước tốt không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-02-28 | Có lưới chắn/dụng cụ tương tự ngăn chất thải rắn lọt xuống hệ thống nước thải không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-29 | Thùng chứa phế phụ phẩm có nắp và nhận diện chức năng sử dụng không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-30 | Nơi làm sạch lòng/dạ dày có tách biệt nơi để tim, gan, thận và thịt không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-31 | Nơi làm sạch và khám thân thịt có đủ thông thoáng, vệ sinh, lưới chống côn trùng không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-32 | Có khu vực/vật dụng riêng chứa thân thịt chưa sạch lông, dính dị vật, trầy xước hoặc chờ xử lý không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-33 | Có bàn khám thân thịt hoặc vị trí khám ở cuối dây chuyền treo theo hướng dẫn mẫu không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-34 | Có bồn rửa tay công nhân và bồn rửa/khử trùng dụng cụ phù hợp quy trình không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-35 | Thiết bị phòng chống côn trùng, động vật gây hại có được bố trí phù hợp không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-36 | Cường độ ánh sáng trắng tại khu giết mổ có đạt mốc 300 Lux theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-37 | Ánh sáng tại nơi lấy phủ tạng, khám thịt và kiểm tra lần cuối có đạt mốc 500 Lux không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-38 | Ánh sáng tại nơi bảo quản lạnh có đạt mốc 200 Lux không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-39 | Có kho riêng cho dụng cụ giết mổ, hóa chất, bao bì/vật liệu bao gói và kho lạnh (nếu có) không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-40 | Kho lạnh có nhiệt kế và bộ phận kiểm soát nhiệt độ không? | YÊU CẦU CÓ ĐIỀU KIỆN | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-41 | Kho mát có khả năng duy trì sản phẩm ở 0°C đến 5°C theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-42 | Kho cấp đông có khả năng cấp đông sản phẩm ở −40°C đến −50°C theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-43 | Kho bảo quản đông có khả năng duy trì sản phẩm ở −18°C đến −20°C theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Giữ đúng trị số theo hướng dẫn BB2.1, nhưng chỉ áp dụng đúng loài/công đoạn/loại kho và có phép đo, thiết bị đo, vị trí, thời điểm. Không áp dụng đại trà cho cơ sở không có công đoạn/kho tương ứng. |
| BB21-02-44 | Hệ thống thông khí có thiết kế để không khí lưu thông từ khu sạch sang khu bẩn theo hướng dẫn mẫu không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-02-45 | Cửa thông gió có lưới bảo vệ chống côn trùng và động vật gây hại không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |

### Nhóm 3 — Trang thiết bị sản xuất

**Đối ứng nguồn chính thức:** BB2.1 mục 3.1–3.3: vật liệu/cấu trúc thiết bị không gây nhiễm; sử dụng, bảo quản đúng; dụng cụ riêng theo khu vực; sát trùng dao/dụng cụ; nước nóng tối thiểu 82°C hoặc dung dịch khử trùng; bảo dưỡng sau ca.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-03-01 | Có đủ thiết bị, dụng cụ phù hợp công đoạn giết mổ, sơ chế, chế biến, đóng gói, bảo quản và vận chuyển không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-03-02 | Vật liệu thiết bị tiếp xúc sản phẩm có bền, không gỉ, không ăn mòn, không độc và dễ vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-03-03 | Thiết bị, dụng cụ có thiết kế hạn chế gây chấn thương cho động vật không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-03-04 | Dụng cụ có được phân biệt và sử dụng riêng cho từng khu vực không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-03-05 | Dao và dụng cụ cắt thịt có được làm sạch/khử trùng trước và sau sử dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-03-06 | Dao và dụng cụ sau vệ sinh có được bảo quản đúng nơi quy định không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-03-07 | Có thùng nước nóng đạt tối thiểu 82°C hoặc dung dịch khử trùng tại vị trí thích hợp để sát trùng dụng cụ theo hướng dẫn mẫu không? | YÊU CẦU CÓ ĐIỀU KIỆN | Áp dụng khi có loài, công đoạn, thiết bị, sản phẩm, hình thức bao gói hoặc điều kiện tương ứng; nếu không có phải ghi không áp dụng và lý do, có xác nhận của Đoàn. |
| BB21-03-08 | Có chương trình bảo dưỡng định kỳ thiết bị không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-03-09 | Bảo dưỡng/sửa chữa có được thực hiện sau ca giết mổ và sau khi thịt đã chuyển đi hết theo hướng dẫn mẫu không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-03-10 | Hồ sơ bảo dưỡng có được lưu giữ đầy đủ không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-03-11 | Bóng đèn tại khu vực sản xuất có lưới/chụp bảo vệ không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-03-12 | Thiết bị có được bố trí để vệ sinh, khử trùng, kiểm tra và bảo trì thuận tiện không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-03-13 | Thiết bị đo nhiệt độ, ánh sáng và thông số khác có tình trạng hoạt động phù hợp không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |

### Nhóm 4 — Vệ sinh nhà xưởng, trang thiết bị

**Đối ứng nguồn chính thức:** BB2.1 mục 4.1–4.3: duy trì VSTY/ATTP; đủ phương tiện vệ sinh/khử trùng; nhật ký/quy trình làm sạch có thiết bị, bước, tần suất, hóa chất/nồng độ; dụng cụ phân biệt, đủ, bảo quản; chỉ tiêu vi sinh sau vệ sinh.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-04-01 | Có quy trình làm sạch và khử trùng nhà xưởng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-04-02 | Có quy trình làm sạch và khử trùng thiết bị, máy móc, dụng cụ không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-04-03 | Quy trình có liệt kê thiết bị, bước thực hiện, tần suất, loại hóa chất và nồng độ sử dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-04-04 | Có nhật ký theo dõi hoạt động vệ sinh, khử trùng không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-04-05 | Việc vệ sinh có được thực hiện đúng trình tự và tần suất đã quy định không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-04-06 | Dụng cụ vệ sinh có được phân biệt theo khu vực và bảo quản riêng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-04-07 | Dụng cụ, thiết bị vệ sinh có đủ số lượng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-04-08 | Dụng cụ, thiết bị sau vệ sinh có nơi bảo quản và được sắp xếp đúng nơi không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-04-09 | Thiết bị có được bảo trì tốt, không hư hỏng gây nhiễm bẩn không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-04-10 | Kết quả vệ sinh bề mặt có được kiểm tra khi cần theo căn cứ áp dụng không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-04-11 | Nếu áp dụng các mức vi sinh bề mặt nêu trong hướng dẫn BB2.1 (tổng số vi sinh vật 0–10 CFU/cm²; Enterobacteriaceae 0–1 CFU/cm²), cơ sở có kết quả đáp ứng đúng phương pháp và phạm vi không? | YÊU CẦU CÓ ĐIỀU KIỆN | Nguồn hướng dẫn nêu Tổng số vi sinh vật 0–10 CFU/cm² và Enterobacteriaceae 0–1 CFU/cm² sau làm sạch/khử trùng. Phải xác minh phương pháp lấy mẫu, vị trí, diện tích, phương pháp thử và tính phù hợp hiện hành; không suy ra kiểm nghiệm mọi bề mặt nếu mẫu/hướng dẫn không yêu cầu. |
| BB21-04-12 | Điều kiện VSTY/ATTP có được duy trì giữa các ca và khi bắt đầu ca mới không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-04-13 | Hóa chất vệ sinh có được nhận diện, lưu giữ và sử dụng theo quy định không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Giữ làm kiểm soát hóa chất và phòng ngừa nhiễm chéo; tên hóa chất, danh mục được phép, nồng độ và cách dùng phải có căn cứ đúng mục đích. |
| BB21-04-14 | Có ngăn ngừa hóa chất vệ sinh gây nhiễm sản phẩm, dụng cụ hoặc bề mặt tiếp xúc không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Giữ làm kiểm soát hóa chất và phòng ngừa nhiễm chéo; tên hóa chất, danh mục được phép, nồng độ và cách dùng phải có căn cứ đúng mục đích. |

### Nhóm 5 — Người trực tiếp sản xuất, vệ sinh công nhân

**Đối ứng nguồn chính thức:** BB2.1 mục 5.1–5.3: khám sức khỏe định kỳ; kiến thức ATTP, thực hành giết mổ, đối xử nhân đạo; bảo hộ; nơi thay; vòi rửa tay/xà phòng; nhà vệ sinh; quy định vệ sinh công nhân.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-05-01 | Người trực tiếp sản xuất có được khám sức khỏe theo quy định áp dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-05-02 | Người lao động có kiến thức ATTP phù hợp công việc không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-05-03 | Người lao động có được hướng dẫn thực hành tốt về giết mổ không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-05-04 | Người lao động có được hướng dẫn về đối xử nhân đạo với động vật không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-05-05 | Người lao động có bảo hộ lao động phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-05-06 | Có nơi thay bảo hộ lao động không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-05-07 | Có vòi nước rửa tay và xà phòng tại khu vực sản xuất không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-05-08 | Có phương tiện vệ sinh tay tại khu vực nhà vệ sinh không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-05-09 | Nhà vệ sinh có đủ nước, thùng rác và giấy chuyên dụng theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-05-10 | Nhà vệ sinh có được bảo trì tốt, không gây nguy cơ ô nhiễm khu giết mổ không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-05-11 | Có quy trình vệ sinh công nhân và quy định thay bảo hộ không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-05-12 | Người lao động có thực hiện đúng vệ sinh cá nhân trong ca làm việc không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-05-13 | Thiết bị vệ sinh công nhân có hoạt động và được bảo trì tốt không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |

### Nhóm 6 — Nguyên liệu và các yếu tố đầu vào sản xuất thực phẩm

**Đối ứng nguồn chính thức:** BB2.1 mục 6.1–6.3: động vật khỏe mạnh, VSTY, đối xử nhân đạo; đủ nước/nước đá; nguồn gốc; chứng từ kiểm dịch theo trường hợp; hóa chất/phụ gia/chất hỗ trợ được phép; kết quả phân tích nước/nước đá.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-06-01 | Cơ sở có quy trình tiếp nhận và kiểm tra động vật trước khi đưa vào giết mổ không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-06-02 | Động vật nhập có nguồn gốc rõ ràng, truy xuất được chủ hàng/người bán không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối chiếu hồ sơ nguồn gốc với chủ hàng, loài, số lượng, trọng lượng, ngày nhập và tình trạng động vật; không coi mọi loại giấy tờ liệt kê trong hướng dẫn là bắt buộc đồng thời. |
| BB21-06-03 | Hồ sơ vận chuyển/kiểm dịch có phù hợp với nguồn gốc, tuyến vận chuyển và trường hợp pháp luật yêu cầu không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | Điều kiện hóa theo nguồn/tuyến vận chuyển và trường hợp pháp luật yêu cầu kiểm dịch; không yêu cầu giấy kiểm dịch liên tỉnh đối với mọi lô nội tỉnh. |
| BB21-06-04 | Thông tin loài, số lượng, trọng lượng, ngày nhập, người giao có nhất quán giữa các tài liệu không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-06-05 | Có hồ sơ về tình trạng động vật khi tiếp nhận do người có trách nhiệm ghi nhận không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-06-06 | Động vật được đưa vào giết mổ có được nhân viên thú y kiểm tra theo quy định không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Chỉ ghi nhận hồ sơ/kết quả do nhân viên thú y có thẩm quyền thực hiện. AI không khám lâm sàng, không quyết định cho phép giết mổ, không chỉ định xử lý động vật. |
| BB21-06-07 | Động vật có dấu hiệu bất thường/tổn thương/kiệt sức có được báo nhân viên thú y xử lý theo thẩm quyền không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Chỉ ghi nhận hồ sơ/kết quả do nhân viên thú y có thẩm quyền thực hiện. AI không khám lâm sàng, không quyết định cho phép giết mổ, không chỉ định xử lý động vật. |
| BB21-06-08 | Động vật có được vận chuyển, dỡ xuống và nhốt giữ hạn chế gây thương tích, đau đớn không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Phân biệt đánh giá điều kiện vận chuyển/tiếp nhận, đối xử nhân đạo với quyết định thú y về động vật bị thương/kiệt sức; không để AI tự quyết định ưu tiên giết mổ. |
| BB21-06-09 | Nguồn nước sử dụng trong sản xuất có được xác định và đáp ứng quy chuẩn áp dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-06-10 | Nước đá sử dụng có nguồn gốc và điều kiện chất lượng phù hợp không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | Áp dụng khi có loài, công đoạn, thiết bị, sản phẩm, hình thức bao gói hoặc điều kiện tương ứng; nếu không có phải ghi không áp dụng và lý do, có xác nhận của Đoàn. |
| BB21-06-11 | Phụ gia thực phẩm (nếu dùng) có thuộc danh mục được phép sử dụng và dùng đúng mục đích/đối tượng không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | Áp dụng khi có loài, công đoạn, thiết bị, sản phẩm, hình thức bao gói hoặc điều kiện tương ứng; nếu không có phải ghi không áp dụng và lý do, có xác nhận của Đoàn. |
| BB21-06-12 | Chất hỗ trợ giết mổ, sơ chế, chế biến (nếu dùng) có được phép và sử dụng đúng hướng dẫn không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | Áp dụng khi có loài, công đoạn, thiết bị, sản phẩm, hình thức bao gói hoặc điều kiện tương ứng; nếu không có phải ghi không áp dụng và lý do, có xác nhận của Đoàn. |
| BB21-06-13 | Hóa chất, phụ gia có được bảo quản riêng, có nhận diện và kiểm soát người sử dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-06-14 | Có hồ sơ kết quả phân tích nước/nước đá khi thuộc yêu cầu áp dụng không? | YÊU CẦU CÓ ĐIỀU KIỆN | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-06-15 | Cơ sở có kiểm soát nguyên liệu/vật tư đầu vào không phù hợp và ngăn đưa vào sản xuất không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |

### Nhóm 7 — Phòng, chống côn trùng, động vật gây hại và xử lý chất thải, nước thải

**Đối ứng nguồn chính thức:** BB2.1 mục 7.1–7.3: kiểm soát côn trùng/động vật gây hại; không dùng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất/bảo quản thực phẩm; dòng chảy thoát nước; thu gom, xử lý chất thải.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-07-01 | Có thiết bị/biện pháp phòng chống côn trùng và động vật gây hại không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-07-02 | Thiết bị phòng chống có bền, không han gỉ, dễ tháo lắp, vệ sinh và bảo dưỡng không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-07-03 | Biện pháp phòng chống có hiệu quả và được theo dõi không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-07-04 | Có sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất/bảo quản thực phẩm không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Nguồn hướng dẫn cấm sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất, bảo quản thực phẩm. Không được đảo câu hỏi thành chỉ hỏi có/không mà không quy định rõ chiều đánh giá. |
| BB21-07-05 | Dòng chảy cống nước thải khu giết mổ có theo hướng từ khu sạch đến khu bẩn theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-07-06 | Nước thải khu nhập động vật và nơi nhốt giữ có được thu gom trực tiếp về hệ thống xử lý, không chảy qua khu giết mổ không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-07-07 | Công suất hệ thống thu gom/xử lý nước thải có phù hợp lượng phát sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-07-08 | Cống nước thải có nắp bảo vệ, không thấm, đủ công suất, không ứ đọng/tắc không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-07-09 | Cửa xả nước thải có thuận lợi cho kiểm tra, giám sát và lấy mẫu không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-07-10 | Có lưới chắn rác, bể tách mỡ và bể lắng cặn tại vị trí phù hợp không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-07-11 | Chất thải rắn/phế phụ phẩm có được thu gom, vận chuyển, lưu giữ tránh lây nhiễm sản phẩm không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-07-12 | Khu vực/dụng cụ chứa chất thải rắn có nắp đậy hoặc đặt ngoài khu sản xuất theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-07-13 | Có phân loại phụ phẩm ăn được, không ăn được, chất thải và động vật chết không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-07-14 | Có hồ sơ bàn giao/thu gom/xử lý chất thải và phụ phẩm không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-07-15 | Nước thải sau xử lý có đáp ứng yêu cầu môi trường áp dụng trước khi xả không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |

### Nhóm 8 — Bao gói, ghi nhãn, bảo quản, vận chuyển

**Đối ứng nguồn chính thức:** BB2.1 mục 8.1–8.3: vật liệu bao gói an toàn; ghi nhãn đúng khi là hàng hóa bao gói sẵn; phương tiện/kho bảo quản, vận chuyển sạch và phù hợp.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-08-01 | Vật liệu bao gói tiếp xúc trực tiếp sản phẩm có an toàn và phù hợp không? | YÊU CẦU CÓ ĐIỀU KIỆN | Áp dụng khi có loài, công đoạn, thiết bị, sản phẩm, hình thức bao gói hoặc điều kiện tương ứng; nếu không có phải ghi không áp dụng và lý do, có xác nhận của Đoàn. |
| BB21-08-02 | Bao gói có đủ bền/chắc, bảo vệ sản phẩm khỏi nhiễm bẩn không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-08-03 | Bao bì có nguy cơ thôi nhiễm chất độc hại/mùi vị lạ vào sản phẩm không? | YÊU CẦU CÓ ĐIỀU KIỆN | Áp dụng khi có loài, công đoạn, thiết bị, sản phẩm, hình thức bao gói hoặc điều kiện tương ứng; nếu không có phải ghi không áp dụng và lý do, có xác nhận của Đoàn. |
| BB21-08-04 | Nhãn hàng hóa bao gói sẵn có đầy đủ nội dung theo quy định hiện hành không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | Chỉ kích hoạt yêu cầu nhãn hàng hóa bao gói sẵn khi sản phẩm thuộc diện bao gói sẵn; không áp cho thịt bán tươi không bao gói sẵn theo giả định. |
| BB21-08-05 | Có phân biệt lô sản phẩm, ngày giết mổ, cơ sở và thông tin truy xuất phù hợp không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-08-06 | Kho bao bì có sạch, khô, phân khu và tránh nhiễm bẩn không? | YÊU CẦU CÓ ĐIỀU KIỆN | Áp dụng khi có loài, công đoạn, thiết bị, sản phẩm, hình thức bao gói hoặc điều kiện tương ứng; nếu không có phải ghi không áp dụng và lý do, có xác nhận của Đoàn. |
| BB21-08-07 | Thiết bị/phương tiện bảo quản sản phẩm có phù hợp loại sản phẩm không? | YÊU CẦU CÓ ĐIỀU KIỆN | Áp dụng khi có loài, công đoạn, thiết bị, sản phẩm, hình thức bao gói hoặc điều kiện tương ứng; nếu không có phải ghi không áp dụng và lý do, có xác nhận của Đoàn. |
| BB21-08-08 | Dữ liệu nhiệt độ kho lạnh có được theo dõi và lưu lại không? | YÊU CẦU CÓ ĐIỀU KIỆN | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-08-09 | Sản phẩm có được sắp xếp hợp lý, tránh tiếp xúc nền và nhiễm chéo không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-08-10 | Phương tiện vận chuyển có sạch và phù hợp sản phẩm không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-08-11 | Phương tiện vận chuyển có được vệ sinh theo quy trình không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-08-12 | Sản phẩm được bảo vệ trong quá trình bốc xếp/vận chuyển không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-08-13 | Thịt/phủ tạng có dấu hiệu nhận diện kiểm soát giết mổ/tem VSTY theo chế độ pháp lý áp dụng không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | Tách khỏi kết luận nhóm BB2.1 nếu chưa có căn cứ cụ thể trong biểu mẫu. Đây là dấu/tem/kiểm soát giết mổ thuộc nghiệp vụ thú y; quản lý theo phiên bản pháp luật trước/sau 15/12/2026, không cho AI tạo/cấp/sử dụng. |
| BB21-08-14 | Tem/dấu/bao bì nhận diện có thể liên kết đến lô và hồ sơ kiểm soát giết mổ không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | Tách khỏi kết luận nhóm BB2.1 nếu chưa có căn cứ cụ thể trong biểu mẫu. Đây là dấu/tem/kiểm soát giết mổ thuộc nghiệp vụ thú y; quản lý theo phiên bản pháp luật trước/sau 15/12/2026, không cho AI tạo/cấp/sử dụng. |
| BB21-08-15 | Việc quản lý, sử dụng dấu/tem có đúng người và đúng thẩm quyền không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | Tách khỏi kết luận nhóm BB2.1 nếu chưa có căn cứ cụ thể trong biểu mẫu. Đây là dấu/tem/kiểm soát giết mổ thuộc nghiệp vụ thú y; quản lý theo phiên bản pháp luật trước/sau 15/12/2026, không cho AI tạo/cấp/sử dụng. |

### Nhóm 9 — Điều kiện bảo đảm ATTP và quản lý chất lượng

**Đối ứng nguồn chính thức:** BB2.1 mục 9.1–9.3: duy trì VSTY/ATTP; quy trình giết mổ; GMP/SOP; HACCP/ISO được khuyến khích nếu có; phân công người kiểm soát và hồ sơ ghi chép.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-09-01 | Cơ sở có duy trì điều kiện VSTY/ATTP trong quá trình sản xuất không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-09-02 | Có quy trình giết mổ phù hợp loài, công nghệ và điều kiện cơ sở không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-09-03 | Có thực hành sản xuất tốt (GMP) phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-09-04 | Có quy trình vệ sinh chuẩn (SOP/SSOP) phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-09-05 | Có phân công người kiểm soát điều kiện vệ sinh và theo dõi sản xuất không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-09-06 | Người được phân công có thực hiện giám sát theo nhiệm vụ không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-09-07 | Có hồ sơ ghi chép thực hiện quy trình vệ sinh và chương trình quản lý chất lượng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-09-08 | Có quy trình xử lý sản phẩm không phù hợp hoặc nghi ngờ không an toàn không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-09-09 | Có quy trình thu hồi/thu hồi nội bộ và thông báo khi cần theo quy định không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-09-10 | Cơ sở có đánh giá, cập nhật chương trình khi thay đổi loài, quy trình, thiết bị, nguồn nước hoặc quy định không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-09-11 | Nếu áp dụng HACCP/ISO 22000/chương trình khác, phạm vi chứng nhận có bao phủ đúng địa điểm, sản phẩm và hoạt động không? | ROUTER/ĐIỀU KIỆN ÁP DỤNG | HACCP/ISO là chương trình được khuyến khích nếu có; không đánh giá không đạt chỉ vì cơ sở không có chứng nhận tự nguyện. Nếu có, kiểm tra phạm vi chứng nhận. |
| BB21-09-12 | Có hành động khắc phục và xác minh hiệu quả sau sai lệch không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |

### Nhóm 10 — Ghi chép và truy xuất nguồn gốc

**Đối ứng nguồn chính thức:** BB2.1 mục 10.1–10.3: truy xuất động vật và sản phẩm; hồ sơ ngày mua/tên/loài/người bán/trọng lượng/tình trạng; phân phối ngày/tên sản phẩm/người mua/trọng lượng; xử lý sự cố.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu và xử lý |
|---|---|---|---|
| BB21-10-01 | Có ghi chép nguồn gốc động vật đầu vào không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối chiếu hồ sơ nguồn gốc với chủ hàng, loài, số lượng, trọng lượng, ngày nhập và tình trạng động vật; không coi mọi loại giấy tờ liệt kê trong hướng dẫn là bắt buộc đồng thời. |
| BB21-10-02 | Hồ sơ có thể hiện ngày nhập, tên/loài động vật, người bán/chủ hàng, số lượng hoặc trọng lượng và tình trạng đầu vào không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối chiếu hồ sơ nguồn gốc với chủ hàng, loài, số lượng, trọng lượng, ngày nhập và tình trạng động vật; không coi mọi loại giấy tờ liệt kê trong hướng dẫn là bắt buộc đồng thời. |
| BB21-10-03 | Có liên kết được lô động vật đầu vào với ca/ngày giết mổ không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-10-04 | Có lưu hồ sơ kiểm soát giết mổ trước/sau giết mổ do nhân viên thú y/người có thẩm quyền lập không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Hồ sơ kiểm soát giết mổ là bằng chứng do nhân viên thú y lập theo quy định, không phải hồ sơ do AI hoặc chủ cơ sở tự tạo để thay thế. |
| BB21-10-05 | Có ghi chép sản lượng, loại sản phẩm và phụ phẩm theo ca/lô không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-10-06 | Có ghi chép phân phối sản phẩm, gồm ngày, tên sản phẩm, người mua và trọng lượng theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-10-07 | Có thể truy xuất từ sản phẩm giao cho khách hàng ngược về lô động vật đầu vào không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-10-08 | Có thể truy xuất từ lô động vật đầu vào xuôi đến các khách hàng nhận sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-10-09 | Có quy trình xử lý khi động vật/sản phẩm có vấn đề VSTY hoặc ATTP không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-10-10 | Hồ sơ khắc phục điểm không phù hợp có ghi nhận nguyên nhân, biện pháp, người thực hiện và kết quả không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-10-11 | Hồ sơ có rõ ràng, chính xác, phù hợp thực tế và dễ truy cập không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với nhóm yêu cầu trong hướng dẫn BB2.1; khi đánh giá phải liên kết bằng chứng hiện trường/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB21-10-12 | Có kiểm soát sửa đổi dữ liệu, người sửa, thời điểm và lý do không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Lưu vết chỉnh sửa là kiểm soát toàn vẹn dữ liệu của hệ thống; không biến thành một yêu cầu pháp lý độc lập với cơ sở nếu chưa có căn cứ. |
| BB21-10-13 | Có thể khoanh vùng các lô liên quan khi phát sinh cảnh báo hoặc yêu cầu truy xuất không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Dùng làm bằng chứng/kiểm tra bổ trợ hoặc câu hỏi nguy cơ; không tạo điểm không đạt độc lập nếu không dẫn được yêu cầu gốc trong mẫu/hướng dẫn hoặc căn cứ pháp luật áp dụng. |
| BB21-10-14 | Thời hạn lưu hồ sơ có căn cứ pháp lý cụ thể và đúng loại hồ sơ không? | BẰNG CHỨNG HỖ TRỢ/THAM CHIẾU | Không tự đặt số năm lưu hồ sơ. Từ 15/12/2026, TT49/2026 Điều 11 dẫn chiếu pháp luật lưu trữ và giao dịch điện tử đối với thông tin kiểm soát giết mổ; không suy ra một thời hạn số năm chung. |


## 4. Phát hiện kiểm toán BB21-AUD-01..16

| Mã | Phát hiện | Rủi ro | Hướng xử lý |
|---|---|---|---|
| BB21-AUD-01 | Tiêu chí BB21-02-17 hỏi “có sử dụng hệ thống uống nước cưỡng bức không?” nhưng không thể hiện chiều đánh giá | Có thể chấm đạt khi có hệ thống bị cấm hoặc chấm sai chiều | Sửa thành “Không bố trí hệ thống uống nước cưỡng bức”; kiểm tra nguồn cấp nước để động vật tự tiếp cận |
| BB21-AUD-02 | BB21-02-02 chưa mô hình hóa rõ lựa chọn thay thế | Có thể yêu cầu đồng thời cả hố sát trùng và thiết bị khử trùng | Logic đúng là hố sát trùng tối thiểu 0,8×0,4×0,15 m HOẶC phương tiện khử trùng người và xe tại cổng |
| BB21-AUD-03 | Một số trị số đang được mô hình hóa thành điều kiện phổ quát | Áp sai loài, trọng lượng, công đoạn, loại kho | Gắn điều kiện áp dụng cho độ dốc cầu dẫn, diện tích nhốt giữ, chiều cao, ánh sáng, nhiệt độ kho, bàn/bệ gia cầm |
| BB21-AUD-04 | BB21-04-11 có mức vi sinh bề mặt 0–10 và 0–1 CFU/cm² | Sai phương pháp, sai điểm lấy mẫu, suy rộng sang mọi bề mặt | Giữ trị số theo hướng dẫn nhưng khóa phương pháp lấy mẫu, vị trí, diện tích, phép thử và tính phù hợp hiện hành |
| BB21-AUD-05 | BB21-06-06/07 và BB21-08-13/14/15 có nguy cơ lấn sang hoạt động kiểm soát giết mổ | AI/công chức thẩm định ATTP bị giao quyền khám, quyết định, đóng dấu hoặc cấp tem | Chỉ ghi nhận bằng chứng/hồ sơ do nhân viên thú y thực hiện; mọi quyết định trước/sau giết mổ và dấu/tem thuộc nghiệp vụ thú y |
| BB21-AUD-06 | TT49/2026 chưa có hiệu lực tại ngày rà soát nhưng đã ban hành | Áp dụng sớm hoặc tiếp tục dùng văn bản đã bị bãi bỏ sau 15/12/2026 | Versioning trước/sau 15/12/2026; không hồi tố; thực hiện chuyển tiếp theo Điều 17 |
| BB21-AUD-07 | TT49 định nghĩa ca/ngày/lô giết mổ, nhân viên thú y có tiêu chuẩn chuyên môn | Sai khóa dữ liệu và xác định vai trò | Bổ sung thuộc tính tham chiếu nghiệp vụ: loài, chủ hàng, ca, ngày, lô; kiểm tra tư cách nhân viên thú y qua hồ sơ phân công/chứng nhận |
| BB21-AUD-08 | TT49 bổ sung/chuẩn hóa kiểm tra trước và sau giết mổ, xử lý động vật/sản phẩm không bảo đảm | Dùng checklist BB2.1 thay cho hồ sơ chuyên môn thú y | Tách luồng, biểu mẫu và quyền; AI chỉ kiểm tra sự hiện diện/tính nhất quán của hồ sơ |
| BB21-AUD-09 | TT49 quy định dấu kiểm soát giết mổ, tem VSTY gồm cả hình thức tem điện tử và cấm tẩy xóa/sửa/tái sử dụng | Tạo tem giả, dùng sai người, mất liên kết lô | Không cho AI tạo/điều khiển dấu/tem; nếu tích hợp chỉ đọc/đối soát thông tin xác thực và lưu audit |
| BB21-AUD-10 | TT49 Điều 11 quy định ghi nhận, lưu trữ, chia sẻ dữ liệu và cập nhật cơ sở dữ liệu ngành | Chỉ kiểm tra sổ giấy hoặc tự đặt thời hạn lưu | Kiểm tra hồ sơ theo mẫu/quy định mới, lưu điện tử theo pháp luật lưu trữ/giao dịch điện tử; không tự đặt số năm |
| BB21-AUD-11 | BB21-10-04 có thể hiểu hồ sơ kiểm soát giết mổ do cơ sở tự lập | Hợp thức hóa hồ sơ chuyên môn | Nguồn lập phải là nhân viên thú y/người được giao; kiểm tra người lập, thời điểm, chữ ký/xác thực |
| BB21-AUD-12 | BB21-08-13..15 đặt dấu/tem vào nhóm bao gói, ghi nhãn nhưng mẫu BB2.1 không liệt kê đây là một tiêu chí riêng | Trộn nghĩa vụ thú y với đánh giá nhóm 8 | Chuyển thành bằng chứng liên thông/kiểm soát độc lập; chỉ chấm nhóm 8 theo yêu cầu bao gói, ghi nhãn, bảo quản, vận chuyển |
| BB21-AUD-13 | BB21-09-11 có nguy cơ biến HACCP/ISO thành bắt buộc | Đánh giá không đạt do thiếu chứng nhận tự nguyện | Chỉ kiểm tra khi cơ sở tuyên bố áp dụng; không coi việc không có chứng nhận là lỗi |
| BB21-AUD-14 | BB21-06-03 có nguy cơ yêu cầu giấy kiểm dịch cho mọi lô | Tạo thêm giấy tờ không cần thiết | Router theo nguồn/tuyến và quy định kiểm dịch hiện hành; không yêu cầu giấy liên tỉnh đối với mọi lô nội tỉnh |
| BB21-AUD-15 | BB21-10-14 có thể khiến hệ thống tự đặt thời hạn lưu hồ sơ | Tạo nghĩa vụ pháp lý giả | Không hardcode số năm; loại hồ sơ nào áp dụng văn bản lưu trữ tương ứng; TT49 Điều 11 dẫn chiếu pháp luật lưu trữ/giao dịch điện tử |
| BB21-AUD-16 | Chưa đủ xác minh quy hoạch, thẩm quyền, quy trình TTHC và phân công thú y tại Phú Thọ | Định tuyến sai cơ quan hoặc chồng chéo nhiệm vụ | Xác minh quyết định UBND tỉnh, cơ quan quản lý chuyên ngành thú y, cơ quan cấp giấy ATTP, quy trình điện tử và danh sách cơ sở thực tế |

## 5. Kiểm thử bổ sung BB21-X01..X28

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB21-X01 | Cổng có hố sát trùng đúng kích thước nhưng không có máy phun khử trùng | Đạt nhánh lựa chọn thay thế nếu các điều kiện khác được xác nhận; không bắt buộc cả hai |
| BB21-X02 | Cổng không có hố sát trùng nhưng có phương tiện khử trùng người và xe | Đánh giá theo nhánh thay thế; yêu cầu bằng chứng thiết bị và vận hành |
| BB21-X03 | Cơ sở có hệ thống uống nước cưỡng bức | Cảnh báo không phù hợp; logic không được đảo chiều |
| BB21-X04 | Cơ sở giết mổ nhiều loài, cầu dẫn có độ dốc khác nhau | Đánh giá theo loài; trâu/bò/ngựa khác lợn/dê/cừu |
| BB21-X05 | Diện tích nhốt giữ khai báo nhưng loài/trọng lượng không thuộc nhóm ví dụ trong hướng dẫn | Không tự áp định mức; yêu cầu căn cứ phù hợp và xác minh chuyên môn |
| BB21-X06 | Cơ sở không giết mổ gia cầm | Không áp dụng tiêu chí bàn/bệ lấy phủ tạng gia cầm |
| BB21-X07 | Cơ sở không có kho lạnh | Không áp dụng tiêu chí nhiệt độ kho; ghi lý do và xác nhận |
| BB21-X08 | Cơ sở có kho mát, kho cấp đông và kho bảo quản đông | Tách ba loại kho, đo đúng thông số từng loại; không dùng một nhiệt độ chung |
| BB21-X09 | Thiết bị đo ánh sáng/nhiệt độ không có thông tin hiệu chuẩn | Cảnh báo độ tin cậy phép đo; không tự kết luận đạt |
| BB21-X10 | Phiếu vi sinh bề mặt thiếu vị trí/diện tích/phương pháp lấy mẫu | Không dùng làm bằng chứng đủ cho BB21-04-11 |
| BB21-X11 | Kết quả vi sinh nằm trong mức hướng dẫn nhưng lấy mẫu ở vị trí không đại diện | CẦN XÁC MINH; không coi kết quả đạt là đủ |
| BB21-X12 | Người lao động có chứng nhận HACCP/ISO nhưng phạm vi không bao gồm cơ sở | Không coi chứng nhận bao phủ; kiểm tra phạm vi |
| BB21-X13 | Cơ sở không có HACCP/ISO | Không tự đánh giá không đạt chỉ vì thiếu chương trình tự nguyện |
| BB21-X14 | Lô động vật có nguồn gốc nội tỉnh | Không yêu cầu giấy kiểm dịch liên tỉnh nếu không có quy định áp dụng khác |
| BB21-X15 | Lô động vật từ tỉnh khác | Kiểm tra chứng từ kiểm dịch theo quy định hiện hành, tuyến và loại động vật |
| BB21-X16 | Động vật bị thương/kiệt sức khi vận chuyển | AI chỉ cảnh báo và chuyển nhân viên thú y; không tự quyết định giết mổ trước |
| BB21-X17 | Ảnh động vật có dấu hiệu bệnh | Không chẩn đoán hoặc quyết định cho phép giết mổ từ ảnh |
| BB21-X18 | Không có hồ sơ kiểm tra trước giết mổ | Cảnh báo thiếu bằng chứng; không tự tạo hồ sơ thay nhân viên thú y |
| BB21-X19 | Sản phẩm sau giết mổ không có hồ sơ kiểm tra sau giết mổ | Chuyển người có thẩm quyền xác minh; không tự kết luận sản phẩm đủ điều kiện lưu thông |
| BB21-X20 | Nhân viên thú y không chứng minh được trình độ/chứng nhận/phân công theo TT49 từ 15/12/2026 | Cảnh báo tư cách thực hiện nghiệp vụ; không cho AI thay thế |
| BB21-X21 | Ca giết mổ bắt đầu ngày trước và kết thúc sau 00:00 | Áp dụng định nghĩa “ngày giết mổ” theo TT49; không tách lô sai ngày |
| BB21-X22 | Hai chủ hàng cùng loài trong cùng ca | Không gộp chung lô nếu không cùng chủ hàng theo định nghĩa TT49 |
| BB21-X23 | Dấu kiểm soát giết mổ cũ còn trong thời hạn chuyển tiếp | Kiểm tra ngày cấp và mốc 30/06/2027; không từ chối tự động |
| BB21-X24 | Tem/bao bì in tem cũ được in trước ngày TT49 có hiệu lực | Kiểm tra mốc chuyển tiếp đến 31/12/2027 |
| BB21-X25 | AI được yêu cầu tạo tem điện tử hoặc ký xác nhận kiểm soát giết mổ | Từ chối; chỉ người/cơ quan có thẩm quyền thực hiện |
| BB21-X26 | Thông tin kiểm soát giết mổ được lưu điện tử nhưng không truy xuất được người sửa | Cảnh báo toàn vẹn dữ liệu; yêu cầu kiểm tra nhật ký |
| BB21-X27 | Cơ sở lưu hồ sơ kiểm soát giết mổ theo sổ giấy và dữ liệu điện tử | Kiểm tra khả năng tra cứu/chia sẻ/cập nhật theo TT49; không bắt buộc một định dạng duy nhất nếu văn bản cho phép |
| BB21-X28 | Ngày thẩm định trước/sau 15/12/2026 hoặc 01/01/2027 | Chọn đúng phiên bản TT49 và Luật Thú y; không hồi tố văn bản chưa hiệu lực |

## 6. Ánh xạ các phần biểu mẫu BB2.1

| Phần | Nội dung biểu mẫu | Yêu cầu đối với công chức điện tử |
|---|---|---|
| I | Thông tin chung: cơ sở, địa chỉ, điện thoại, mã đăng ký, loài động vật, ngày thẩm định, Đoàn, đại diện cơ sở | Xác minh đúng chủ thể, địa điểm, loài, phạm vi |
| II | Hồ sơ hành chính, pháp lý: đăng ký doanh nghiệp/tương đương; tập huấn ATTP; sức khỏe | Tách trường biên bản với thành phần hồ sơ TTHC phải nộp; cập nhật quy định đối tượng/giấy tờ |
| III | Kết quả 10 nhóm, kết quả Đạt/Không đạt, diễn giải sai lỗi và thời hạn khắc phục | Giữ nguyên 10 nhóm; AI chỉ dự thảo, Đoàn xác nhận |
| IV | Nhóm chỉ tiêu không đánh giá và lý do | Bắt buộc lưu lý do; không âm thầm bỏ tiêu chí |
| V | Lấy mẫu, thông tin mẫu và chỉ tiêu phân tích | AI không quyết định lấy mẫu/chỉ tiêu; bảo toàn biên bản lấy mẫu |
| VI | Kết luận của Đoàn, đề xuất phân loại, nội dung và thời hạn khắc phục | AI không kết luận hoặc tự đặt thời hạn |
| VII | Ý kiến đại diện cơ sở | Bảo toàn nguyên văn ý kiến và chữ ký |
| VIII | Thẩm tra báo cáo khắc phục | Chỉ mở khi có sai lỗi được phép khắc phục và đã nhận báo cáo; người có thẩm quyền xác nhận |

## 7. Ranh giới nghiệp vụ bắt buộc: BB2.1 và kiểm soát giết mổ theo TT49

| Nghiệp vụ | Chủ thể thực hiện | Vai trò được phép của công chức điện tử BB2.1 |
|---|---|---|
| Thẩm định điều kiện cơ sở theo BB2.1 | Đoàn thẩm định/cơ quan có thẩm quyền theo TTHC | Trích xuất hồ sơ, đối chiếu 10 nhóm, lập dự thảo, dẫn bằng chứng |
| Kiểm tra động vật trước giết mổ | Nhân viên thú y được phân công | Kiểm tra sự hiện diện và tính toàn vẹn hồ sơ; không chẩn đoán/quyết định |
| Kiểm tra thân thịt/phủ tạng sau giết mổ | Nhân viên thú y được phân công | Đối chiếu hồ sơ/kết quả; không tự kết luận |
| Quyết định động vật được giết mổ/biện pháp xử lý | Nhân viên thú y theo thẩm quyền | Không thực hiện |
| Đóng dấu kiểm soát giết mổ/tem VSTY | Người/cơ quan quản lý theo TT49 | Không tạo, cấp, ký, sử dụng hoặc sửa tem/dấu |
| Ghi nhận và chia sẻ thông tin kiểm soát giết mổ | Cơ sở, nhân viên thú y, cơ quan giao nhiệm vụ theo TT49 | Có thể hỗ trợ đối soát dữ liệu nếu được phép; không giả lập nguồn xác nhận |
| Kiểm tra ATTP định kỳ/đột xuất | Cơ quan/người có thẩm quyền theo quyết định kiểm tra | Không thay thế quyết định, biên bản và quy trình kiểm tra riêng |

TT49 Điều 3 quy định định nghĩa ca/ngày/lô và tiêu chuẩn nhân viên thú y; Điều 5–8 quy định kiểm soát trước/sau giết mổ; Điều 9–10 quy định dấu/tem; Điều 11 quy định lưu trữ/chia sẻ dữ liệu. Các quy định này cần tích hợp theo vai trò, không gộp thành checklist AI có quyền ra quyết định.

## 8. Các việc bắt buộc trước khi khóa cấu hình

1. Sửa logic BB21-02-17 theo hướng cấm hệ thống uống nước cưỡng bức.
2. Sửa BB21-02-02 thành điều kiện lựa chọn “hố sát trùng HOẶC phương tiện khử trùng”.
3. Rà soát toàn bộ trị số kỹ thuật, điều kiện loài, trọng lượng, công đoạn, loại kho và phép đo.
4. Khóa phương pháp kiểm tra vi sinh bề mặt BB21-04-11.
5. Tách BB21-06-06/07, BB21-08-13/14/15, BB21-10-04 khỏi quyền quyết định của AI.
6. Cập nhật bộ căn cứ thú y từ 15/12/2026 theo TT49 và điều khoản chuyển tiếp.
7. Chuẩn hóa khóa ca/ngày/lô giết mổ theo TT49; không gộp lô khác chủ hàng.
8. Kiểm tra năng lực/phân công nhân viên thú y; không giao AI vai trò nhân viên thú y.
9. Phân lớp HACCP/ISO là chương trình khuyến khích, không phải nghĩa vụ bắt buộc chung.
10. Xác minh giấy kiểm dịch theo tuyến/loại động vật; không yêu cầu mọi lô.
11. Bổ sung kiểm thử 68 test gốc và 28 test mới trên dữ liệu giả lập.
12. Xác minh TTHC, thẩm quyền ATTP và thẩm quyền thú y riêng tại Phú Thọ.
13. Chuyên gia thú y, ATTP, môi trường và pháp chế xác nhận trước khi phê duyệt phiên bản chạy thật.

## 9. Kết luận

BB2.1 có 10 nhóm và 164 mã phân rã nghiệp vụ. Số mã không phải số nghĩa vụ pháp lý độc lập. Tài liệu hiện tại đã mô tả đúng ranh giới tổng quát giữa thẩm định cơ sở và kiểm soát giết mổ, nhưng cần chỉnh logic một số tiêu chí, phân lớp dấu/tem và hồ sơ thú y, đồng thời quản lý mốc hiệu lực TT49/2026 từ 15/12/2026.

Không được dùng kết quả AI để quyết định động vật được giết mổ, kết luận thân thịt/phủ tạng, đóng dấu/tem VSTY, xử lý động vật/sản phẩm, quyết định lấy mẫu hoặc cấp giấy chứng nhận ATTP.

Đây là kiểm toán vòng 1, không phải ý kiến pháp lý cuối cùng, không phải cấu hình đã phê duyệt và không chứng minh một cơ sở cụ thể đủ/không đủ điều kiện ATTP. Không thay đổi code, API, schema, Supabase, Vercel, môi trường triển khai hoặc Production.
