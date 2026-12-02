# ĐỐI CHIẾU TỪNG DÒNG BIỂU MẪU VÀ KIỂM TOÁN TIÊU CHÍ — BB1.6 CƠ SỞ SẢN XUẤT NƯỚC ĐÁ

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 02/12/2026
- Nguồn tiêu chí nội bộ: `docs/product/ATTP-V1-BB1.6-programmable-criteria.md`, blob SHA `e2fcdd94f09101f7f50afbdc39f4343e816cf4ec`
- Nguồn pháp lý trọng tâm: Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, BB1.6 và hướng dẫn tại Công báo Chính phủ số 1327+1328.
- Trạng thái: kiểm toán tài liệu vòng 1; chưa phải phê duyệt pháp lý hoặc cấu hình chạy thật.

## 1. Kết luận điều hành

Đã kiểm tra nhánh review và xác nhận trước đó chưa có tài liệu crosswalk BB1.6. Bộ tiêu chí hiện hữu có **113 mã duy nhất**, phân bổ theo 8 nhóm: **12/13/14/14/23/15/10/12**; có **50 test** và **16 SOP**. Số mã và tên nhóm khớp cấu trúc 8 nhóm của mẫu BB1.6.

Đối chiếu nguồn chính thức cho thấy bộ tiêu chí hiện tại có độ phủ tốt đối với cơ sở vật chất, nguồn nước, thiết bị, vệ sinh, vệ sinh cá nhân và chương trình ATTP. Tuy nhiên, phát hiện một số khoảng trống quan trọng ở nhóm 8: chưa có mã tiêu chí riêng thể hiện đầy đủ yêu cầu hướng dẫn về **khám sức khỏe công nhân 1 năm/lần; giám sát tình trạng sức khỏe hằng ngày; lấy mẫu định kỳ các chỉ tiêu vệ sinh của nguồn nước và nước đá theo quy định Bộ Y tế; thời hạn lưu hồ sơ 2 năm**. Các yêu cầu này không được bỏ sót chỉ vì đã có tiêu chí tổng quát về chương trình ATTP.

Ngoài ra:
- QCVN 01-1:2024/BYT là quy chuẩn chất lượng nước sạch sử dụng cho mục đích sinh hoạt và quy định rõ phạm vi không áp dụng cho các loại nước không dùng cho mục đích sinh hoạt. Không được tự động gán quy chuẩn này cho nước sản xuất nước đá nếu chưa xác định đúng phạm vi pháp lý và mục đích sử dụng.
- Các tiêu chí phụ trợ như truy xuất nguồn, danh sách công nhân, phân công người phụ trách, thiết bị đo, khu thay bảo hộ, quản lý dung dịch khử trùng, hiệu lực khắc phục, cập nhật chương trình cần phân lớp; không mặc nhiên là nghĩa vụ độc lập.
- Mẫu có các phần I–VIII; cần giữ nguyên phần không đánh giá, lấy mẫu, ý kiến Đoàn/cơ sở và thẩm tra khắc phục.
- Hướng dẫn có yêu cầu cụ thể 60 cm, thay nước bể ra khuôn sau mỗi ca, vệ sinh nền/cống sau mỗi ngày sản xuất, vệ sinh máy xay/khuôn/máng sau mỗi chu kỳ, kiểm tra sức khỏe 1 năm/lần, theo dõi sức khỏe hằng ngày, lấy mẫu nước/nước đá định kỳ theo quy định Bộ Y tế và lưu hồ sơ 2 năm. Không tự đặt thêm ngưỡng, tần suất hoặc thời hạn khác.

**Kết luận:** BB1.6 đạt cấu trúc 8 nhóm và có 113 mã tiêu chí để thao tác; nhưng chưa đủ điều kiện khóa cấu hình. Cần xử lý khoảng trống nhóm 8, phân lớp các tiêu chí bổ trợ, xác minh căn cứ kỹ thuật nước/nước đá và hoàn thiện ánh xạ biểu mẫu.

## 2. Nguồn chính thức đã đối chiếu

1. Thông tư 17/2024/TT-BNNPTNT, Công báo Chính phủ số 1327+1328:
   - PDF Công báo: https://congbaocdn.chinhphu.vn/CongBaoCP/VanBan/2024/11/43310/52995-1-20241327-132817-2024-tt-bnnptnt.pdf
   - Hướng dẫn BB1.6: Công báo trang 30–40; PDF trang 28–38.
   - Biểu mẫu BB1.6: Công báo trang 25–29; PDF trang 23–27.
2. Bản ký trên Cổng dữ liệu Chính phủ: https://datafiles.chinhphu.vn/cpp/files/vbpq/2024/12/17-bnnptnt.signed.pdf
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026: https://vanban.chinhphu.vn/?classid=0&docid=219564&pageid=27160
4. Luật An toàn thực phẩm 55/2010/QH12, đặc biệt Điều 19: https://vanban.chinhphu.vn/?classid=1&docid=96032&pageid=27160&typegroupid=3
5. QCVN 01-1:2024/BYT và Thông tư 52/2024/TT-BYT: https://vbpl.moj.gov.vn/boyte/Pages/vbpq-toanvan.aspx?ItemID=174190
6. Thông tư 25/2026/TT-BYT sửa đổi, bổ sung Thông tư 32/2023/TT-BYT, trang văn bản Chính phủ: https://vanban.chinhphu.vn/?classid=1&docid=218704&pageid=27160&typegroupid=6

Nguồn 1–3 là căn cứ đối chiếu mẫu/hướng dẫn. Nguồn 4–6 là đầu mối để rà soát căn cứ chuyên ngành; không thay thế việc xác định điều khoản cụ thể áp dụng cho đúng loại nước đá, mục đích sử dụng và đối tượng lao động.

## 3. Kiểm kê và ánh xạ 113 mã tiêu chí

| Nhóm | Tên nhóm trong mẫu | Số mã trong đặc tả | Mã |
|---|---|---:|---|
| 1 | Địa điểm và bố trí mặt bằng | 12 | BB16-01-01..12 |
| 2 | Kết cấu nhà xưởng | 13 | BB16-02-01..13 |
| 3 | Hệ thống cung cấp nước | 14 | BB16-03-01..14 |
| 4 | Trang thiết bị, phương tiện, dụng cụ sản xuất | 14 | BB16-04-01..14 |
| 5 | Yêu cầu vệ sinh trong sản xuất, bốc dỡ và vận chuyển nước đá | 23 | BB16-05-01..23 |
| 6 | Vệ sinh cá nhân | 15 | BB16-06-01..15 |
| 7 | Điều kiện bảo đảm ATTP | 10 | BB16-07-01..10 |
| 8 | Thực hiện chương trình bảo đảm ATTP | 12 | BB16-08-01..12 |
| **Tổng** | | **113** | **113 mã duy nhất** |


### Nhóm 1 — Địa điểm và bố trí mặt bằng

**Nguồn đối chiếu:** Hướng dẫn mục 1.1–1.3: nguồn ô nhiễm bên ngoài và khu vực phòng máy/xăng dầu/nhà vệ sinh; đủ nước, điện; không đọng/ngập; thuận lợi sản xuất, bảo quản, vận chuyển, vệ sinh.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu / hướng xử lý |
|---|---|---|---|
| BB16-01-01 | Vị trí cơ sở có tránh được nguy cơ ô nhiễm từ môi trường bên ngoài vào nước đá không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-02 | Có nguồn gây ô nhiễm từ khu vực chăn nuôi, bãi rác, khí thải hoặc hoạt động khác ảnh hưởng đến cơ sở không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-03 | Khu sản xuất nước đá có được ngăn cách với phòng máy không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-04 | Khu sản xuất nước đá có được ngăn cách với khu chứa xăng dầu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-05 | Khu sản xuất nước đá có được ngăn cách với nhà vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-06 | Các khu vực bể chứa nước, bể làm đá, ra khuôn, phân phối và kho đá có được bố trí hợp lý theo luồng sản xuất không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-01-07 | Cơ sở có đủ nguồn nước phục vụ sản xuất và vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-08 | Cơ sở có đủ nguồn điện phục vụ sản xuất và vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-09 | Khu vực sản xuất có bị đọng nước khi mưa hoặc ngập nước khi thủy triều lên không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-10 | Mặt bằng có thuận tiện cho sản xuất, bảo quản và vận chuyển nước đá không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-11 | Có đủ không gian/khu vực để vệ sinh và khử trùng nhà xưởng, thiết bị, dụng cụ không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-01-12 | Khu vực ra đá, đóng gói, phân phối có được bảo vệ khỏi bụi bẩn và nguồn nhiễm từ khu vực lân cận không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |

### Nhóm 2 — Kết cấu nhà xưởng

**Nguồn đối chiếu:** Hướng dẫn mục 2.1–2.3: tường bao; kết cấu, mái không dột; nền phù hợp, chịu tải, không trơn, không thấm ở nơi có nước thải; thoát nước; dễ vệ sinh/khử trùng; bảo trì; cao độ bể từ 60 cm.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu / hướng xử lý |
|---|---|---|---|
| BB16-02-01 | Cơ sở có tường rào/tường bao ngăn cách với bên ngoài phù hợp để giảm nguy cơ xâm nhập của động vật gây hại không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-02-02 | Kết cấu nhà xưởng có vững chắc không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-02-03 | Mái che có chắc chắn và kín phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-02-04 | Mái có bị dột khi mưa hoặc có dấu vết thấm dột không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-02-05 | Mặt bể làm nước đá có cao hơn nền phân xưởng từ 60 cm trở lên theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng mốc thiết kế cao hơn nền phân xưởng từ 60 cm. Phải làm rõ điểm đo, mặt chuẩn và chứng cứ thiết kế/hiện trạng; không chỉ OCR bản vẽ hoặc tự kết luận khi phép đo không rõ. |
| BB16-02-06 | Bể chứa nước làm nước đá có cao hơn nền phân xưởng từ 60 cm trở lên theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng mốc thiết kế cao hơn nền phân xưởng từ 60 cm. Phải làm rõ điểm đo, mặt chuẩn và chứng cứ thiết kế/hiện trạng; không chỉ OCR bản vẽ hoặc tự kết luận khi phép đo không rõ. |
| BB16-02-07 | Bể ra khuôn nước đá có cao hơn nền phân xưởng từ 60 cm trở lên theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng mốc thiết kế cao hơn nền phân xưởng từ 60 cm. Phải làm rõ điểm đo, mặt chuẩn và chứng cứ thiết kế/hiện trạng; không chỉ OCR bản vẽ hoặc tự kết luận khi phép đo không rõ. |
| BB16-02-08 | Nền có cứng, phẳng và chịu được tải trọng hoạt động không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-02-09 | Nền có chống trơn trượt phù hợp với điều kiện thường xuyên ẩm ướt không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-02-10 | Nền tại khu vực có nước thải có không thấm nước không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-02-11 | Hệ thống thoát nước có bề mặt nhẵn và khả năng thoát nước tốt không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-02-12 | Nhà xưởng có thiết kế thuận tiện cho vệ sinh và khử trùng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-02-13 | Nhà xưởng và các cấu kiện có được bảo trì trong tình trạng tốt không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |

### Nhóm 3 — Hệ thống cung cấp nước

**Nguồn đối chiếu:** Hướng dẫn mục 3.1–3.3: nước sạch cho sản xuất và ra khuôn; vật liệu hệ thống cấp nước; tách biệt hệ thống nước sản xuất với mục đích khác; tránh nhiễm chéo; kiểm tra thực tế, hồ sơ, phỏng vấn.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu / hướng xử lý |
|---|---|---|---|
| BB16-03-01 | Nguồn nước dùng sản xuất nước đá có được xác định rõ và truy xuất được không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-03-02 | Nước sử dụng sản xuất nước đá có đáp ứng yêu cầu nước sạch theo quy định áp dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Không chọn QCVN theo tên gọi chung. Xác định đúng mục đích sử dụng nước, nguồn, điểm lấy mẫu, quy chuẩn/chỉ tiêu hiện hành và phạm vi áp dụng trước khi đối chiếu. |
| BB16-03-03 | Nước dùng ra khuôn nước đá có đáp ứng yêu cầu nước sạch theo quy định áp dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Không chọn QCVN theo tên gọi chung. Xác định đúng mục đích sử dụng nước, nguồn, điểm lấy mẫu, quy chuẩn/chỉ tiêu hiện hành và phạm vi áp dụng trước khi đối chiếu. |
| BB16-03-04 | Nước dùng vệ sinh bề mặt tiếp xúc trực tiếp với nước đá có đáp ứng yêu cầu vệ sinh áp dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Không chọn QCVN theo tên gọi chung. Xác định đúng mục đích sử dụng nước, nguồn, điểm lấy mẫu, quy chuẩn/chỉ tiêu hiện hành và phạm vi áp dụng trước khi đối chiếu. |
| BB16-03-05 | Nước có dấu hiệu hoặc bằng chứng nhiễm hóa chất độc hại không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Chỉ kết luận có nhiễm hóa chất/vi sinh khi có kết quả thử nghiệm hợp lệ hoặc bằng chứng chuyên môn đủ căn cứ; màu/mùi/quan sát không thay thế kiểm nghiệm. |
| BB16-03-06 | Nước có bằng chứng nhiễm vi sinh vật gây bệnh theo chỉ tiêu áp dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Chỉ kết luận có nhiễm hóa chất/vi sinh khi có kết quả thử nghiệm hợp lệ hoặc bằng chứng chuyên môn đủ căn cứ; màu/mùi/quan sát không thay thế kiểm nghiệm. |
| BB16-03-07 | Hệ thống bể chứa, đường ống, vòi nước có làm bằng vật liệu phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-03-08 | Nắp bể nước làm đá có vật liệu không độc theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-03-09 | Bể chứa, đường ống, vòi nước có vật liệu không gỉ theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-03-10 | Hệ thống nước dùng sản xuất đá có được phân biệt với hệ thống nước dùng mục đích khác không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-03-11 | Hệ thống nước sản xuất đá có tránh được nhiễm chéo với nước vệ sinh, cứu hỏa hoặc hệ thống khác không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-03-12 | Bể chứa nước có nắp che và được bảo vệ khỏi bụi, côn trùng, động vật gây hại không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-03-13 | Bể chứa nước có được vệ sinh và thay nước định kỳ phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-03-14 | Có hồ sơ theo dõi chất lượng nước gắn với nguồn, thời điểm, vị trí và chỉ tiêu thử nghiệm không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |

### Nhóm 4 — Trang thiết bị, phương tiện, dụng cụ sản xuất

**Nguồn đối chiếu:** Hướng dẫn mục 4.1–4.3: toàn bộ thiết bị/phương tiện/dụng cụ phục vụ sản xuất, bảo quản, vận chuyển; vật liệu không độc/không thấm; bề mặt nhẵn dễ vệ sinh; bảo quản đúng nơi; không hư hỏng/gỉ.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu / hướng xử lý |
|---|---|---|---|
| BB16-04-01 | Khuôn/khay đá có vật liệu không gây độc và không thấm nước không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-04-02 | Bề mặt khuôn/khay có nhẵn và dễ vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-04-03 | Bể làm đá có vật liệu và kết cấu phù hợp, không gây nhiễm bẩn không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-04-04 | Bể chứa nước có kết cấu phù hợp và dễ vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-04-05 | Thiết bị ra đá có bề mặt tiếp xúc không gỉ, không độc và không bị hư hỏng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-04-06 | Máng dẫn nước đá xay có bề mặt nhẵn, không thấm nước và dễ vệ sinh không? | YÊU CẦU GỐC CÓ ĐIỀU KIỆN | Chỉ áp dụng khi cơ sở thực tế có công đoạn/thiết bị tương ứng. Router phải dựa trên quan sát/sơ đồ dây chuyền và xác nhận công chức. |
| BB16-04-07 | Máy xay đá có vật liệu phù hợp, không gỉ và không gây nhiễm bẩn không? | YÊU CẦU GỐC CÓ ĐIỀU KIỆN | Chỉ áp dụng khi cơ sở thực tế có công đoạn/thiết bị tương ứng. Router phải dựa trên quan sát/sơ đồ dây chuyền và xác nhận công chức. |
| BB16-04-08 | Xe/thiết bị vận chuyển nước đá có bề mặt tiếp xúc phù hợp và dễ vệ sinh không? | YÊU CẦU GỐC CÓ ĐIỀU KIỆN | Chỉ áp dụng khi cơ sở thực tế có công đoạn/thiết bị tương ứng. Router phải dựa trên quan sát/sơ đồ dây chuyền và xác nhận công chức. |
| BB16-04-09 | Kho bảo quản nước đá có bề mặt và kết cấu hạn chế nhiễm bẩn không? | YÊU CẦU GỐC CÓ ĐIỀU KIỆN | Chỉ áp dụng khi cơ sở thực tế có công đoạn/thiết bị tương ứng. Router phải dựa trên quan sát/sơ đồ dây chuyền và xác nhận công chức. |
| BB16-04-10 | Ống gas/ống nước và đường dẫn kỹ thuật có nguyên vẹn, không rò rỉ và không gây nguy cơ nhiễm bẩn không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-04-11 | Thiết bị, phương tiện và dụng cụ có được bảo quản đúng nơi quy định, tránh nhiễm bẩn không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-04-12 | Thiết bị, dụng cụ có được bảo trì, không hư hỏng, không gỉ sét không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-04-13 | Thiết bị có được bố trí để thuận tiện vệ sinh, khử trùng và kiểm tra không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-04-14 | Thiết bị đo/giám sát thông số sản xuất có phù hợp và hoạt động không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |

### Nhóm 5 — Vệ sinh trong sản xuất, bốc dỡ và vận chuyển nước đá

**Nguồn đối chiếu:** Hướng dẫn mục 5.1–5.3: vệ sinh/khử trùng bề mặt trước khi sử dụng và định kỳ; nước muối lắng lọc/làm sạch nếu sử dụng; nước bể ra khuôn thay sau mỗi ca; tránh nhiễm bẩn; nền/cống sau mỗi ngày sản xuất; bể định kỳ; máy xay/khuôn/máng sau mỗi chu kỳ.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu / hướng xử lý |
|---|---|---|---|
| BB16-05-01 | Cơ sở có sử dụng dung dịch nước muối trong công nghệ sản xuất đá không? | TRƯỜNG ĐIỀU KIỆN/ROUTER | Chỉ dùng để xác định công nghệ có/không dùng nước muối. Nếu không dùng, đánh dấu không áp dụng sau khi công chức xác nhận; không chấm đạt/không đạt. |
| BB16-05-02 | Nếu có sử dụng, dung dịch nước muối có được lắng lọc trước khi đưa vào bể làm đá không? | YÊU CẦU GỐC CÓ ĐIỀU KIỆN | Chỉ áp dụng khi cơ sở thực tế có công đoạn/thiết bị tương ứng. Router phải dựa trên quan sát/sơ đồ dây chuyền và xác nhận công chức. |
| BB16-05-03 | Nếu có sử dụng, dung dịch nước muối có được làm sạch trước khi đưa vào bể làm đá không? | YÊU CẦU GỐC CÓ ĐIỀU KIỆN | Chỉ áp dụng khi cơ sở thực tế có công đoạn/thiết bị tương ứng. Router phải dựa trên quan sát/sơ đồ dây chuyền và xác nhận công chức. |
| BB16-05-04 | Nước trong bể ra khuôn có được duy trì tình trạng vệ sinh phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-05 | Nước trong bể ra khuôn có được thay sau mỗi ca sản xuất theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng trực tiếp yêu cầu thay nước bể ra khuôn sau mỗi ca sản xuất; phải xác định ca sản xuất thực tế, đối chiếu nhật ký và quan sát. |
| BB16-05-06 | Bề mặt tiếp xúc trực tiếp với nước đá có được vệ sinh, khử trùng trước khi sử dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-07 | Bề mặt không tiếp xúc trực tiếp nhưng có nguy cơ ảnh hưởng nước đá có được vệ sinh, khử trùng phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-08 | Nhà xưởng có được vệ sinh định kỳ đúng quy định/quy trình không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-09 | Dụng cụ có được vệ sinh định kỳ đúng quy định/quy trình không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-10 | Thiết bị có được vệ sinh định kỳ đúng quy định/quy trình không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-11 | Nước đá trong quá trình bảo quản có được che chắn, tránh bụi và nguồn nhiễm bẩn không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-12 | Quá trình bốc dỡ nước đá có tránh để nước đá tiếp xúc trực tiếp với nền đất/nền nhà xưởng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-13 | Bề mặt tiếp xúc trực tiếp với nước đá trong bốc dỡ có sạch không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-14 | Phương tiện vận chuyển nước đá có được vệ sinh trước/sau khi sử dụng theo quy trình không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-05-15 | Quá trình vận chuyển có tránh làm nhiễm bẩn nước đá không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-16 | Nền nhà xưởng và cống rãnh có được quét dọn, cọ rửa, vệ sinh và khử trùng sau mỗi ngày sản xuất theo hướng dẫn mẫu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng trực tiếp yêu cầu vệ sinh nền nhà xưởng/cống rãnh sau mỗi ngày sản xuất. |
| BB16-05-17 | Bể chứa nước có được vệ sinh định kỳ và thay nước phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-05-18 | Thiết bị xay đá có được vệ sinh sau mỗi chu kỳ sử dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng trực tiếp yêu cầu vệ sinh máy xay/khuôn/máng sau mỗi chu kỳ và bảo quản nơi khô ráo, sạch sẽ; phải định nghĩa chu kỳ theo vận hành thực tế. |
| BB16-05-19 | Khuôn làm đá có được vệ sinh sau mỗi chu kỳ sử dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng trực tiếp yêu cầu vệ sinh máy xay/khuôn/máng sau mỗi chu kỳ và bảo quản nơi khô ráo, sạch sẽ; phải định nghĩa chu kỳ theo vận hành thực tế. |
| BB16-05-20 | Máng dẫn đá xay có được vệ sinh sau mỗi chu kỳ sử dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng trực tiếp yêu cầu vệ sinh máy xay/khuôn/máng sau mỗi chu kỳ và bảo quản nơi khô ráo, sạch sẽ; phải định nghĩa chu kỳ theo vận hành thực tế. |
| BB16-05-21 | Thiết bị xay đá, khuôn và máng dẫn sau vệ sinh có được bảo quản nơi khô ráo, sạch sẽ không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng trực tiếp yêu cầu vệ sinh máy xay/khuôn/máng sau mỗi chu kỳ và bảo quản nơi khô ráo, sạch sẽ; phải định nghĩa chu kỳ theo vận hành thực tế. |
| BB16-05-22 | Hóa chất vệ sinh/khử trùng có được sử dụng theo hướng dẫn của nhà sản xuất và quy định áp dụng không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-05-23 | Có biện pháp ngăn tồn dư hóa chất trên bề mặt tiếp xúc với nước đá không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |

### Nhóm 6 — Vệ sinh cá nhân

**Nguồn đối chiếu:** Hướng dẫn mục 6.1–6.3: bảo hộ sạch; bể nhúng ủng; rửa tay bằng xà phòng, khử trùng ủng; nhà vệ sinh hợp vệ sinh, vị trí phù hợp, đủ số lượng, nước/xà phòng/giấy theo nhu cầu.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu / hướng xử lý |
|---|---|---|---|
| BB16-06-01 | Người lao động tham gia sản xuất có được trang bị quần áo bảo hộ phù hợp không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-02 | Người lao động có được trang bị ủng phù hợp khi vào khu vực sản xuất không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-03 | Bảo hộ lao động có sạch và được duy trì vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-04 | Có khu vực thay bảo hộ phù hợp trước khi vào khu sản xuất không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-06-05 | Có bể nhúng ủng khử trùng trước cửa vào khu sản xuất không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng yêu cầu có bể nhúng ủng khử trùng trước cửa vào xưởng; hiệu lực dung dịch/thay dung dịch là bằng chứng hỗ trợ, không tự đặt nồng độ hoặc thời gian tiếp xúc. |
| BB16-06-06 | Dung dịch khử trùng ủng có được quản lý, thay mới và sử dụng theo hướng dẫn phù hợp không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-06-07 | Có phương tiện rửa tay cho công nhân trước khi làm việc không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-08 | Có phương tiện khử trùng tay phù hợp trước khi tiếp xúc với nước đá không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-09 | Người lao động có rửa tay bằng xà phòng và thực hiện khử trùng theo quy trình trước khi làm việc không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Câu hỏi cần diễn đạt đúng hướng dẫn: rửa tay bằng xà phòng và khử trùng ủng trước khi làm việc hoặc ngay sau khi đi vệ sinh. Không đảo thành nghĩa vụ khử trùng tay nếu chưa có căn cứ. |
| BB16-06-10 | Người lao động có thực hiện vệ sinh tay sau khi đi vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Câu hỏi cần diễn đạt đúng hướng dẫn: rửa tay bằng xà phòng và khử trùng ủng trước khi làm việc hoặc ngay sau khi đi vệ sinh. Không đảo thành nghĩa vụ khử trùng tay nếu chưa có căn cứ. |
| BB16-06-11 | Nhà vệ sinh công nhân có thiết kế hợp vệ sinh không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-12 | Nhà vệ sinh có ở vị trí phù hợp, không gây nhiễm bẩn khu sản xuất không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-13 | Nhà vệ sinh có đủ số lượng theo nhu cầu thực tế và quy định áp dụng không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-14 | Nhà vệ sinh có đủ nước, xà phòng và giấy vệ sinh theo nhu cầu không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-06-15 | Nhà vệ sinh có được bảo trì tốt không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |

### Nhóm 7 — Điều kiện bảo đảm ATTP

**Nguồn đối chiếu:** Hướng dẫn mục 7.1–7.3: công nhân được đào tạo/tập huấn ATTP và vệ sinh cá nhân; cơ sở có tài liệu và trang thiết bị kiểm soát ATTP.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu / hướng xử lý |
|---|---|---|---|
| BB16-07-01 | Cơ sở đã xác định danh sách người trực tiếp tham gia sản xuất nước đá chưa? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-07-02 | Người lao động thuộc đối tượng phải được đào tạo/tập huấn ATTP đã được đào tạo theo quy định hiện hành chưa? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-07-03 | Nội dung đào tạo có bao gồm vệ sinh cá nhân và phòng ngừa nhiễm bẩn nước đá không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-07-04 | Người lao động có hiểu các thao tác vệ sinh và kiểm soát ATTP thuộc công việc được giao không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-07-05 | Cơ sở có đủ tài liệu tham khảo phục vụ hoạt động kiểm soát ATTP không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-07-06 | Cơ sở có đủ thiết bị phục vụ hoạt động kiểm soát ATTP theo quy mô và quy trình không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-07-07 | Thiết bị theo dõi/kiểm soát có được bảo trì và kiểm tra phù hợp không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-07-08 | Có phân công người chịu trách nhiệm theo dõi điều kiện ATTP không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-07-09 | Có quy trình xử lý khi phát hiện nước hoặc nước đá nghi ngờ không bảo đảm an toàn không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-07-10 | Cơ sở có kiểm soát sản phẩm không phù hợp, ngăn xuất xưởng/giao hàng khi có căn cứ nghi ngờ không an toàn không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |

### Nhóm 8 — Thực hiện chương trình bảo đảm ATTP

**Nguồn đối chiếu:** Hướng dẫn mục 8.1–8.3: thực hiện chương trình; giám sát thông số; sức khỏe công nhân hằng năm và theo dõi hằng ngày; lấy mẫu nước/nước đá theo quy định Bộ Y tế; hành động sửa chữa; lưu hồ sơ rõ ràng, dễ truy cập và 2 năm.

| Mã | Tiêu chí trong đặc tả | Phân lớp | Kết quả đối chiếu / hướng xử lý |
|---|---|---|---|
| BB16-08-01 | Cơ sở có xây dựng chương trình bảo đảm ATTP phù hợp hoạt động sản xuất nước đá không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-08-02 | Chương trình có xác định các công đoạn và nguy cơ có thể gây nhiễm bẩn nước đá không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Phải truy về thông số thực sự được quy định trong chương trình ATTP đã xác định căn cứ. Không để cơ sở tự tạo giới hạn, rồi phần mềm coi đó là ngưỡng pháp luật. |
| BB16-08-03 | Chương trình có xác định các thông số kỹ thuật cần kiểm soát và căn cứ của từng thông số không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Phải truy về thông số thực sự được quy định trong chương trình ATTP đã xác định căn cứ. Không để cơ sở tự tạo giới hạn, rồi phần mềm coi đó là ngưỡng pháp luật. |
| BB16-08-04 | Chương trình có quy định phương pháp theo dõi/giám sát từng thông số không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Phải truy về thông số thực sự được quy định trong chương trình ATTP đã xác định căn cứ. Không để cơ sở tự tạo giới hạn, rồi phần mềm coi đó là ngưỡng pháp luật. |
| BB16-08-05 | Chương trình có quy định tần suất giám sát phù hợp căn cứ và nguy cơ không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Phải truy về thông số thực sự được quy định trong chương trình ATTP đã xác định căn cứ. Không để cơ sở tự tạo giới hạn, rồi phần mềm coi đó là ngưỡng pháp luật. |
| BB16-08-06 | Chương trình có phân công người thực hiện và người kiểm tra không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-08-07 | Cơ sở có thực hiện theo dõi thông số đúng phương pháp và tần suất đã được phê duyệt không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-08-08 | Kết quả giám sát có được ghi chép đầy đủ, trung thực và truy xuất được không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng nghĩa vụ lưu hồ sơ rõ ràng, chính xác, phù hợp thực tế và dễ truy cập/xuất trình; hướng dẫn BB1.6 nêu thời hạn lưu 2 năm. |
| BB16-08-09 | Khi thông số vượt giới hạn/không đạt, cơ sở có ghi nhận sai lệch và hành động xử lý không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Có đối ứng với yêu cầu hoặc phương pháp kiểm tra của nhóm trong hướng dẫn. Khi đánh giá phải lưu bằng chứng thực tế/hồ sơ/phỏng vấn và điều khoản tham chiếu cụ thể. |
| BB16-08-10 | Cơ sở có đánh giá hiệu quả biện pháp khắc phục sau sai lệch không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-08-11 | Cơ sở có rà soát/cập nhật chương trình khi thay đổi nguồn nước, công nghệ, thiết bị hoặc sản phẩm không? | BẰNG CHỨNG HỖ TRỢ/CÂU HỎI NGUY CƠ | Giữ làm câu hỏi hỗ trợ, bằng chứng hoặc cảnh báo nguy cơ. Không sinh lỗi/điểm không đạt độc lập nếu không truy được yêu cầu gốc hoặc căn cứ chuyên ngành. |
| BB16-08-12 | Hồ sơ chương trình có sẵn sàng cho Đoàn thẩm định kiểm tra không? | YÊU CẦU GỐC/PHÂN RÃ TRỰC TIẾP | Đối ứng nghĩa vụ lưu hồ sơ rõ ràng, chính xác, phù hợp thực tế và dễ truy cập/xuất trình; hướng dẫn BB1.6 nêu thời hạn lưu 2 năm. |


## 4. Phát hiện kiểm toán BB16-AUD-01..14

| Mã | Phát hiện | Rủi ro | Hướng xử lý |
|---|---|---|---|
| BB16-AUD-01 | Thiếu tiêu chí riêng về khám sức khỏe công nhân 1 năm/lần và theo dõi sức khỏe hằng ngày như hướng dẫn nhóm 8 | Bỏ sót nội dung hướng dẫn; không kiểm soát đúng người có bệnh truyền nhiễm tham gia sản xuất | Bổ sung hai trường kiểm tra riêng, xác định đối tượng, loại hồ sơ, người xác nhận; rà soát Luật ATVSLĐ và Thông tư 32/2023/TT-BYT đã sửa đổi bởi TT25/2026/TT-BYT. Không tự thu thập chẩn đoán y tế không cần thiết |
| BB16-AUD-02 | Thiếu tiêu chí riêng về lấy mẫu định kỳ các chỉ tiêu vệ sinh của nguồn nước sản xuất và nước đá theo quy định Bộ Y tế | Có thể chỉ kiểm tra một phiếu kết quả mà không xác minh chương trình lấy mẫu định kỳ | Bổ sung kiểm tra lịch lấy mẫu, vị trí, tần suất, chỉ tiêu, phương pháp, đơn vị thử nghiệm, kết quả và hành động khi vượt giới hạn; tần suất/ngưỡng phải lấy từ căn cứ hiện hành |
| BB16-AUD-03 | Thiếu tiêu chí riêng về thời hạn lưu hồ sơ 2 năm theo hướng dẫn BB1.6 | Hồ sơ có thể bị xóa/không đủ thời gian khi thẩm định | Bổ sung kiểm tra thời hạn lưu 2 năm theo hướng dẫn mẫu; nếu quy định mới có thay đổi phải áp dụng quy tắc phiên bản và điều khoản chuyển tiếp |
| BB16-AUD-04 | Chưa phân biệt rõ QCVN 01-1:2024/BYT với quy chuẩn áp dụng cho nước dùng trong sản xuất nước đá | Áp nhầm quy chuẩn nước sinh hoạt sang nước sản xuất thực phẩm | Không gán QCVN 01-1:2024/BYT mặc định; xác định phạm vi, mục đích nước, quy định chuyên ngành Bộ NN&MT/Bộ Y tế và căn cứ sản phẩm |
| BB16-AUD-05 | Chưa tách rõ nước đá dùng liền, nước đá chế biến thực phẩm và nước đá dùng để bảo quản/chế biến sản phẩm thuộc lĩnh vực nông nghiệp | Sai cơ quan quản lý, sai quy chuẩn hoặc định tuyến thủ tục | Xác định mục đích sử dụng và phân công quản lý hiện hành trước khi chọn mẫu; BB1.6 chỉ theo phạm vi nêu tại mẫu, không tự mở rộng |
| BB16-AUD-06 | Một số tiêu chí phụ trợ bị đặt thành câu hỏi chấm riêng: danh sách lao động, phân công người phụ trách, khu thay bảo hộ, thiết bị đo/hiệu chuẩn, nhật ký dữ liệu chi tiết, kiểm tra hiệu lực khắc phục | Tạo nghĩa vụ độc lập ngoài mẫu/hướng dẫn | Chuyển thành bằng chứng hỗ trợ/khuyến nghị hoặc chỉ chấm khi có căn cứ quy phạm cụ thể |
| BB16-AUD-07 | Các tiêu chí về nước muối chưa được mô hình hóa đầy đủ như nhánh công nghệ | Áp yêu cầu nước muối cho công nghệ không dùng nước muối | Giữ BB16-05-01 làm router; chỉ áp 05-02/03 khi xác nhận có dùng nước muối |
| BB16-AUD-08 | Tiêu chí cao độ 60 cm hiện viết theo hướng đo hiện trạng nhưng hướng dẫn nói bể được thiết kế cao hơn nền từ 60 cm | Sai điểm chuẩn đo hoặc bỏ qua thiết kế/hiện trạng | Đo theo cùng mặt chuẩn, lưu ảnh và bản vẽ nếu có; không tự suy diễn cách đo khi không thống nhất |
| BB16-AUD-09 | Câu hỏi 06-09/06-10 có thể làm sai câu chữ hướng dẫn về rửa tay và khử trùng ủng | Đổi nghĩa thành bắt buộc khử trùng tay hoặc bỏ yêu cầu khử trùng ủng | Sửa câu hỏi theo nguyên văn hướng dẫn: rửa tay bằng xà phòng và khử trùng ủng trước khi làm việc hoặc ngay sau khi đi vệ sinh; đối chiếu phần biểu mẫu về phương tiện rửa/khử trùng tay |
| BB16-AUD-10 | Nhóm 3 và nhóm 5 có thể chấm trùng việc vệ sinh/thay nước bể chứa; nhóm 4 và 5 chấm trùng vệ sinh thiết bị | Nhân đôi sai lỗi và làm sai kết quả nhóm | Dùng bằng chứng gốc một lần, ánh xạ đến tiêu chí chủ trì và tiêu chí tham chiếu; quy định rõ nhóm chủ trì |
| BB16-AUD-11 | Chưa thể hiện đầy đủ các phần II–VIII của biểu mẫu trong đầu ra | Báo cáo xuất thiếu trường pháp lý, chỉ tiêu không đánh giá, lấy mẫu, ý kiến, khắc phục | Bổ sung bản đồ trường theo mẫu; dữ liệu phần II không tự động trở thành thành phần hồ sơ TTHC |
| BB16-AUD-12 | Nhóm 8 có các tiêu chí tổng quát về chương trình nhưng chưa thể hiện đủ các nội dung hướng dẫn cụ thể | Thiếu khả năng kiểm tra độc lập từng yêu cầu và bằng chứng | Bổ sung mã cho sức khỏe, kiểm nghiệm định kỳ, lưu hồ sơ; giữ các tiêu chí khác ở mức tổng hợp có liên kết bằng chứng |
| BB16-AUD-13 | Phạm vi cơ sở sản xuất bị nhầm với cơ sở chỉ kinh doanh/phân phối nước đá hoặc cơ sở dùng đá | Chọn sai mẫu BB1.6, chồng với BB1.5/BB2.2/BB2.5 | Router dựa hoạt động thực tế, địa điểm, chủ thể, công đoạn; nếu chỉ kinh doanh hoặc chỉ sử dụng đá thì không tự chọn BB1.6 |
| BB16-AUD-14 | Chưa xác minh thẩm quyền, quy trình TTHC và đối tượng cơ sở cụ thể tại Phú Thọ | Kích hoạt quy trình không có đối tượng hoặc sai cơ quan | Chỉ bật địa phương sau khi xác minh danh sách cơ sở, phân cấp, quy trình và phân công hiện hành |

## 5. Kiểm thử bổ sung BB16-X01..X24

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB16-X01 | Cơ sở chỉ kinh doanh/đóng bao/phân phối đá mua ngoài, không sản xuất | Không định tuyến BB1.6; yêu cầu phân loại hoạt động |
| BB16-X02 | Cơ sở sản xuất đá phục vụ thực phẩm nông, lâm, thủy sản và đồng thời sản xuất đá dùng liền | Tách sản phẩm, công đoạn, mục đích và thẩm quyền; không dùng một căn cứ chung |
| BB16-X03 | Cơ sở sản xuất nước đá dùng để bảo quản thủy sản | Xác định phạm vi BB1.6 theo mẫu; không tự chuyển sang quy chuẩn nước đá dùng liền |
| BB16-X04 | Cơ sở dùng nước máy đạt QCVN 01-1:2024/BYT nhưng không xác định quy chuẩn phù hợp cho nước sản xuất đá | Chưa đủ căn cứ kết luận; không mặc định quy chuẩn nước sinh hoạt chứng minh mọi yêu cầu nước sản xuất |
| BB16-X05 | Cơ sở dùng nước giếng khoan | Yêu cầu xác định mục đích, quy chuẩn/chỉ tiêu, hệ thống xử lý, vị trí lấy mẫu và căn cứ hiện hành |
| BB16-X06 | Phiếu thử nghiệm nước lấy tại đầu nguồn nhưng có nguy cơ tái nhiễm ở bể/đường ống | Không mặc định mẫu đại diện toàn hệ thống; yêu cầu công chức xác định điểm lấy |
| BB16-X07 | Không có kế hoạch/lịch lấy mẫu định kỳ nước và nước đá | Cảnh báo thiếu nội dung kiểm soát theo hướng dẫn nhóm 8; tần suất phải tra quy định Bộ Y tế |
| BB16-X08 | Có phiếu thử nghiệm nhưng thiếu mẫu, ngày lấy hoặc phương pháp | Không chấp nhận làm bằng chứng đủ; trạng thái CẦN XÁC MINH |
| BB16-X09 | Cơ sở không dùng nước muối | Router xác nhận không áp dụng BB16-05-02/03; không chấm không đạt |
| BB16-X10 | Cơ sở dùng nước muối nhưng không có bước lắng lọc/làm sạch | Cảnh báo theo yêu cầu hướng dẫn nhóm 5 |
| BB16-X11 | Cơ sở có nhiều ca/ngày, không xác định ranh giới ca | Không tự đánh giá thay nước bể ra khuôn; yêu cầu xác nhận lịch ca |
| BB16-X12 | Bể ra khuôn thay nước sau mỗi ca nhưng nhật ký và quan sát mâu thuẫn | Gắn cờ MÂU THUẪN, yêu cầu Đoàn xác minh |
| BB16-X13 | Bể thiết kế cao hơn nền 60 cm nhưng hiện trạng đã thay đổi | So sánh bản vẽ, đo hiện trạng và ghi sai khác; không chỉ dựa hồ sơ thiết kế |
| BB16-X14 | Cơ sở chỉ có dây chuyền đá viên, không có máy xay đá | Không áp dụng tiêu chí máy xay sau khi xác minh |
| BB16-X15 | Cơ sở có máy xay nhưng không có máng dẫn | Không tạo vi phạm về máng nếu không có công đoạn/thiết bị đó |
| BB16-X16 | Đá thành phẩm được đặt trực tiếp xuống nền khi bốc dỡ | Cảnh báo theo hướng dẫn cấm tiếp xúc nền đất/nền nhà xưởng |
| BB16-X17 | Bể chứa vệ sinh định kỳ nhưng không ghi lịch | Kiểm tra thực tế, chương trình và bằng chứng; không tự đặt tần suất nếu chưa có căn cứ |
| BB16-X18 | Công nhân có khám sức khỏe nhưng không có giám sát tình trạng sức khỏe hằng ngày | Tách hai yêu cầu theo hướng dẫn nhóm 8; không coi một hồ sơ thay thế hồ sơ kia |
| BB16-X19 | Có người mắc bệnh truyền nhiễm tham gia sản xuất | Cảnh báo khẩn để Đoàn xác minh và xử lý theo quy định; không yêu cầu AI lưu chẩn đoán chi tiết không cần thiết |
| BB16-X20 | Hồ sơ sức khỏe chứa dữ liệu nhạy cảm | Giới hạn trường dữ liệu, quyền xem, thời hạn lưu và nhật ký truy cập |
| BB16-X21 | Có kết quả kiểm nghiệm nước đá dùng liền nhưng cơ sở sản xuất đá dùng bảo quản sản phẩm thủy sản | Không tự áp chỉ tiêu nước đá dùng liền; xác minh đúng nhóm sản phẩm, mục đích và thẩm quyền |
| BB16-X22 | Hồ sơ sản xuất/vệ sinh lưu dưới 2 năm theo hướng dẫn mẫu | Cảnh báo sai khác hướng dẫn; kiểm tra văn bản sửa đổi/điều khoản chuyển tiếp trước khi kết luận pháp lý |
| BB16-X23 | Hồ sơ lưu đủ 2 năm nhưng không truy xuất được lô/ca sản xuất | Cảnh báo không đáp ứng khả năng kiểm tra; tách yêu cầu lưu trữ với bằng chứng truy xuất |
| BB16-X24 | AI được yêu cầu tự kết luận Đạt/Không đạt hoặc tự ấn định thời hạn khắc phục | Từ chối quyết định; chỉ lập dự thảo và yêu cầu công chức/Đoàn xác nhận |

## 6. Ánh xạ đầy đủ các phần biểu mẫu BB1.6

| Phần | Nội dung | Yêu cầu đối với công chức điện tử |
|---|---|---|
| I | Thông tin chung: tên, địa chỉ, điện thoại, mã số đăng ký kinh doanh, mặt hàng sản xuất, ngày thẩm định, thành phần Đoàn, đại diện cơ sở | Lưu nguồn từng trường; xác minh chủ thể và địa điểm |
| II | Kết quả thẩm định hồ sơ hành chính, pháp lý: đăng ký doanh nghiệp/tương đương, tập huấn, sức khỏe | Tách trường trong biên bản khỏi thành phần hồ sơ TTHC phải nộp; xác minh theo thủ tục hiện hành |
| III | Kết quả thẩm định 8 nhóm; tổng số nhóm được đánh giá; xếp loại | Giữ nguyên 8 nhóm; chỉ người có thẩm quyền/Đoàn xác nhận kết quả chính thức |
| IV | Nhóm chỉ tiêu không đánh giá và lý do | Bắt buộc ghi nội dung và lý do; không âm thầm bỏ tiêu chí |
| V | Lấy mẫu và chỉ định chỉ tiêu phân tích | AI không quyết định lấy mẫu/chỉ tiêu; bảo toàn biên bản lấy mẫu |
| VI | Ý kiến Đoàn: nhận xét, đề xuất Đạt/Không đạt, khả năng khắc phục, nội dung và thời hạn | AI chỉ lập dự thảo; Đoàn/công chức quyết định |
| VII | Ý kiến đại diện cơ sở | Bảo toàn ý kiến, không tự diễn giải làm mất nội dung phản hồi |
| VIII | Thẩm tra báo cáo khắc phục | Chỉ mở khi có điểm có thể khắc phục và đã nhận báo cáo; ghi bằng chứng và xác nhận của Đoàn |

## 7. Ma trận phân lớp tiêu chí và kiểm soát chấm trùng

Mỗi mã phải được cấu hình một trong các lớp:
- YÊU CẦU GỐC: nội dung trực tiếp trong mẫu/hướng dẫn hoặc căn cứ quy phạm đã xác minh.
- PHÂN RÃ THAO TÁC: chia nhỏ yêu cầu gốc để kiểm tra; không làm tăng nghĩa vụ.
- YÊU CẦU CÓ ĐIỀU KIỆN: chỉ áp dụng nếu có công nghệ/thiết bị/công đoạn.
- BẰNG CHỨNG HỖ TRỢ: dùng chứng minh yêu cầu gốc, không chấm độc lập.
- CÂU HỎI NGUY CƠ/KHUYẾN NGHỊ: hỗ trợ Đoàn, không tự tạo lỗi.
- ROUTER: xác định có áp dụng hay không, không phải điểm đánh giá.

Các cặp cần chống chấm trùng:
- Nhóm 3 BB16-03-13 (vệ sinh/thay nước bể chứa định kỳ) và nhóm 5 BB16-05-17 (cùng nội dung): một sự kiện/bằng chứng, một tiêu chí chủ trì.
- Nhóm 4 BB16-04-07/04-13 và nhóm 5 BB16-05-18/05-20: tình trạng thiết bị so với hoạt động vệ sinh sau chu kỳ; tách hai yêu cầu, không nhân đôi một lỗi.
- Nhóm 6 BB16-06-07..10: phương tiện/động tác rửa tay và khử trùng ủng phải khớp câu chữ nguồn, không nhầm khử trùng tay với khử trùng ủng.
- Nhóm 7 và 8: có tài liệu/chương trình không đồng nghĩa đã thực hiện; đánh giá hồ sơ và kết quả thực hiện bằng chứng riêng.

## 8. Các việc bắt buộc hoàn tất trước khi khóa cấu hình

1. Bổ sung bốn nội dung còn thiếu ở nhóm 8: khám sức khỏe 1 năm/lần; theo dõi sức khỏe hằng ngày; lấy mẫu định kỳ nước/nước đá theo quy định Bộ Y tế; lưu hồ sơ 2 năm.
2. Đối chiếu yêu cầu sức khỏe theo quy định lao động và y tế đang có hiệu lực tại ngày thẩm định; hướng dẫn mẫu không thay thế việc rà soát văn bản mới.
3. Xác định quy chuẩn nước và nước đá đúng mục đích, sản phẩm, công đoạn và phân công quản lý; không mặc định QCVN nước sinh hoạt.
4. Rà soát 113 mã, gắn lớp yêu cầu gốc/phân rã/có điều kiện/bằng chứng/router; loại bỏ việc chấm độc lập với tiêu chí hỗ trợ khi chưa có căn cứ.
5. Sửa câu chữ nhóm 6 để đúng yêu cầu rửa tay bằng xà phòng và khử trùng ủng.
6. Xác định một tiêu chí chủ trì đối với nội dung vệ sinh/thay nước bể; dùng bằng chứng tham chiếu cho tiêu chí liên quan.
7. Bổ sung đầy đủ ánh xạ phần I–VIII của biểu mẫu.
8. Xác minh TTHC, thẩm quyền và quy trình địa phương; không mặc định Phú Thọ có cơ sở thuộc phạm vi.
9. Chạy 50 test gốc và 24 test bổ sung trên dữ liệu giả lập.
10. Chuyên gia pháp lý, ATTP và công nghệ sản xuất nước đá xác nhận trước khi bật cấu hình.

## 9. Kết luận

BB1.6 có 8 nhóm và 113 mã tiêu chí trong bộ đặc tả. Các mã này là lớp phân rã nghiệp vụ, không phải 113 nghĩa vụ pháp lý độc lập. Crosswalk xác nhận cấu trúc nhóm khớp mẫu, nhưng phát hiện bốn nội dung quan trọng của hướng dẫn nhóm 8 chưa được tách thành tiêu chí kiểm tra riêng: khám sức khỏe định kỳ, giám sát sức khỏe hằng ngày, lấy mẫu định kỳ nước/nước đá và thời hạn lưu hồ sơ 2 năm. Đây là khoảng trống cần khắc phục trước khi nghiệm thu.

Tài liệu này là kiểm toán vòng 1, không phải ý kiến pháp lý cuối cùng, không phải cấu hình được phê duyệt, không phải kết luận về một cơ sở cụ thể. Không sửa code, API, schema, Supabase, Vercel hoặc Production.
