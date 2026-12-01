# Đối chiếu nguyên văn BB1.1 với bộ tiêu chí lập trình

- Trạng thái: **Rà soát nghiệp vụ lần 1 – cần chuyên gia ATTP/pháp chế xác nhận trước khi khóa cấu hình**.
- Nhánh: `safety-review/attp-audit-hardening`.
- Phạm vi: Biên bản BB1.1 và hướng dẫn thẩm định, phân loại cơ sở sản xuất ban đầu thực phẩm có nguồn gốc thực vật.
- Tài liệu được đối chiếu:
  1. `ATTP-V1-BB1.1-programmable-criteria.md` (62 tiêu chí nguyên tử).
  2. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, BB1.1 và hướng dẫn BB1.1, Công báo số 1325+1326 ngày 12/12/2024, trang 54–68.
  3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026 – bản hợp nhất hiện hành được dùng làm điểm kiểm tra văn bản sửa đổi.
- Nguyên tắc: Mẫu/ hướng dẫn chính thức là chuẩn đối chiếu; tiêu chí nguyên tử chỉ được phép phân rã để hỗ trợ thu thập bằng chứng, không được tạo thêm nghĩa vụ pháp lý độc lập.

## 1. Kết quả tổng quan

| Nội dung | Kết quả |
|---|---:|
| Nhóm chỉ tiêu trong BB1.1 | 10 |
| Tiêu chí nguyên tử trong bản lập trình hiện tại | 62 |
| Nhóm có đối ứng với mẫu chính thức | 10/10 |
| Phần hướng dẫn đã được đối chiếu | Phạm vi, nguyên tắc ghi biên bản/phân loại và nội dung 10 nhóm |
| Lỗi cần sửa ngay trong tài liệu lập trình | 1 lỗi tham chiếu số mục; một số điểm cần làm rõ ranh giới/điều kiện |
| Cấu hình chạy chính thức | Chưa đủ điều kiện |

**Kết luận:** Bộ tiêu chí đã bám đủ 10 nhóm của BB1.1 và nhìn chung phân rã hợp lý thành 62 đơn vị hỗ trợ kiểm tra. Tuy nhiên, chưa được coi là bản sao chuẩn xác của biểu mẫu. Có một lỗi dẫn chiếu nội bộ rõ ràng và một số tiêu chí cần gắn nhãn “phân rã nghiệp vụ”, không phải yêu cầu pháp lý độc lập. Không được đưa nguyên trạng vào bộ máy chấm Đạt/Không đạt.

## 2. Đối chiếu từng nhóm

| Nhóm trong BB1.1 | Nội dung nguyên văn/rút gọn theo mẫu và hướng dẫn | Mã tiêu chí hiện có | Kết quả đối chiếu |
|---|---|---|---|
| 1. Địa điểm sản xuất | Địa điểm, diện tích thích hợp; khoảng cách an toàn với nguồn độc hại/ô nhiễm; toàn bộ khu vực sản xuất và phụ trợ; thẩm định thực tế, phỏng vấn | BB11-01-01 đến BB11-01-05 | Đủ phạm vi. Các tiêu chí về ranh giới, diện tích, nguồn ô nhiễm, đường truyền và khu phụ trợ là phân rã nghiệp vụ. Không tự đặt khoảng cách tối thiểu. |
| 2. Đất trồng và giá thể | Hàm lượng kim loại nặng theo yêu cầu đối với đất nông nghiệp; chỉ áp dụng kim loại nặng có quy định trong thực phẩm của cây trồng; thẩm định lại phải đánh giá nguy cơ, nguy cơ không có/thấp thì không phải lấy mẫu | BB11-02-01 đến BB11-02-05 | Bám hướng dẫn. Phải phân biệt giới hạn trong đất với giới hạn tối đa trong thực phẩm; không được bắt buộc phiếu phân tích mới trong mọi lần thẩm định. |
| 3. Nước tưới | Nước phù hợp mục đích nông nghiệp, không gây ô nhiễm; kim loại nặng theo cây trồng; rau ăn sống/quả ăn ngay có yêu cầu E. coli; rau mầm dùng nước đạt chất lượng nước sinh hoạt; thẩm định lại theo nguy cơ | BB11-03-01 đến BB11-03-07 | Đủ các nhánh điều kiện chính. Phải tách yêu cầu theo nguồn nước/cây trồng/mục đích sử dụng; không áp E. coli hoặc yêu cầu nước sinh hoạt cho mọi cây trồng. |
| 4. Cây giống | Tuân thủ pháp luật về giống; hướng dẫn liệt kê các hình thức lưu hành/đặc cách/tự công bố/công nhận giống mới/danh mục giống được phép | BB11-04-01 đến BB11-04-04 | Đủ phạm vi. Không được biến hóa đơn mua giống thành chứng từ bắt buộc cho mọi trường hợp, nhất là giống tự để lại nếu không có căn cứ. |
| 5. Phân bón | Phân bón có quyết định công nhận lưu hành; phân chuồng được xử lý/ủ trước khi dùng; bảo quản, phối trộn, sử dụng không gây ô nhiễm sản phẩm và nguồn nước | BB11-05-01 đến BB11-05-06 | Đủ các yêu cầu gốc. BB11-05-06 về phân bón hữu cơ/chất thải hữu cơ là tiêu chí phân rã theo nguy cơ, không được cấu hình thành nghĩa vụ độc lập áp cho mọi cơ sở nếu không có căn cứ tương ứng. |
| 6. Thuốc bảo vệ thực vật | Thuốc trong danh mục được phép; người sử dụng được tập huấn và dùng theo nhãn: đúng cách, liều, đối tượng dịch hại, thời gian cách ly; bảo quản, pha và xử lý thuốc thừa an toàn; không sử dụng thì bỏ qua chỉ tiêu này | BB11-06-01 đến BB11-06-09 | Bao phủ các nội dung hướng dẫn. Phải khóa danh mục và nhãn theo thời điểm sử dụng. Trường hợp không dùng thuốc chỉ bỏ qua các tiêu chí thực sự phụ thuộc thuốc BVTV, không được bỏ cả nhóm 7, 8 hoặc 10. |
| 7. Thu gom, xử lý bao bì thuốc BVTV, chất thải, nước thải | Bao bì không là nguồn ô nhiễm; thu gom/xử lý chất thải, nước thải đúng quy định, không gây ô nhiễm sản phẩm, đất, nguồn nước và môi trường | BB11-07-01 đến BB11-07-05 | Đủ phạm vi. Không tự đặt phương pháp rửa/đốt/chôn bao bì; phải dẫn quy định và hướng dẫn áp dụng. Phần chất thải/nước thải vẫn áp dụng kể cả khi cơ sở không dùng thuốc BVTV. |
| 8. Thu hoạch, sơ chế | Thời gian cách ly (nếu dùng thuốc); nước sơ chế đạt yêu cầu nước sinh hoạt; vật liệu bao gói an toàn; khu vực sơ chế sạch; thiết bị/dụng cụ vệ sinh; người sản xuất tuân thủ ATTP | BB11-08-01 đến BB11-08-07 | Đủ các ý chính. Cần tách hành vi vệ sinh trong công đoạn (nhóm 8) khỏi yêu cầu sức khỏe/kiến thức/nhà vệ sinh (nhóm 9) để tránh đánh giá trùng. Chỉ kích hoạt nhánh sơ chế khi có sơ chế gắn với trồng trọt. |
| 9. Người trực tiếp sản xuất, vệ sinh công nhân | Người trực tiếp sản xuất có kiến thức ATTP và được khám sức khỏe theo quy định; nhà vệ sinh cách biệt khu sản xuất; phổ biến/tập huấn, vệ sinh cá nhân | BB11-09-01 đến BB11-09-06 | Đủ phạm vi. Yêu cầu khám sức khỏe trong hướng dẫn gắn với người thực hiện sơ chế, đóng gói; không được mở rộng máy móc cho mọi lao động nếu pháp luật hiện hành không yêu cầu. |
| 10. Ghi chép và truy xuất nguồn gốc | Truy xuất được sản phẩm, thời gian/khối lượng thu hoạch, bán và nơi tiêu thụ; ghi chép phân bón, thuốc BVTV; biện pháp xử lý sản phẩm không bảo đảm ATTP nếu có | BB11-10-01 đến BB11-10-08 | Đủ các ý chính. Các kiểm tra nhất quán đầu vào–sử dụng–thu hoạch–đầu ra là phân tích hỗ trợ; cảnh báo bất thường không đồng nghĩa kết luận gian lận. |

## 3. Đối chiếu cấu trúc biểu mẫu và các mục bắt buộc

Biểu mẫu BB1.1 chính thức có cấu trúc sau (Công báo, trang 54–58):

1. **Mục I – Thông tin chung:** tên, địa chỉ, mã số đăng ký kinh doanh/số-ngày-nơi cấp, điện thoại/fax, mã số nếu có, mặt hàng sản xuất, ngày và hình thức thẩm định, thành phần Đoàn, đại diện cơ sở.
2. **Mục II – Nhóm chỉ tiêu đánh giá:** 10 nhóm; cột điều khoản tham chiếu; kết quả Đạt/Không đạt; diễn giải điểm không phù hợp và thời hạn khắc phục.
3. **Mục III – Nhóm chỉ tiêu không đánh giá và lý do.**
4. **Mục IV – Lấy mẫu và chỉ định chỉ tiêu phân tích (nếu có), kèm biên bản lấy mẫu.**
5. **Mục V – Ý kiến Đoàn thẩm định:** nhận xét, đề xuất xếp loại Đạt/Không đạt, khả năng khắc phục, nội dung và thời hạn khắc phục.
6. **Mục VI – Ý kiến đại diện cơ sở**, thông tin lập số bản và chữ ký của đại diện cơ sở/Trưởng đoàn.
7. **Mục VII – Thẩm tra báo cáo khắc phục:** chỉ áp dụng khi có điểm không phù hợp có thể khắc phục trong thời hạn phải cấp Giấy chứng nhận và cơ sở đã gửi báo cáo khắc phục.

**Sai khác nội tại của tài liệu nguồn cần ghi nhận:** Mẫu BB1.1 chính thức đánh số phần thẩm tra báo cáo khắc phục là **Mục VII** (Công báo, trang 58). Tuy nhiên, phần hướng dẫn BB1.1 lại ghi “Mục VIII. Thẩm tra báo cáo khắc phục” (trang 59). Đây là sai khác giữa biểu mẫu và hướng dẫn gốc, không phải lỗi trong bản đặc tả lập trình hiện tại. Khi dựng biểu mẫu điện tử BB1.1 phải giữ đúng cấu trúc mẫu là Mục VII; đồng thời ghi chú sai khác của hướng dẫn và đề nghị cơ quan chuyên môn xác nhận/đính chính. Không tự sửa văn bản nguồn.

**Yêu cầu bổ sung cho đặc tả:** Bộ tiêu chí hiện tập trung vào 62 tiêu chí nguyên tử nhưng cần có bảng ánh xạ rõ các trường dữ liệu Mục I, III, IV, V, VI, VII vào quy trình. Các mục này không được xem là tiêu chí ATTP thứ 11 trở đi; chúng là cấu trúc biên bản, dữ liệu thủ tục và bước xử lý kết quả.

## 4. Các điểm phải chỉnh lý trước khi khóa BB1.1

| Mã phát hiện | Mức độ | Nội dung | Chỉnh lý bắt buộc |
|---|---|---|---|
| BB11-AUD-01 | Cao – sai khác nội tại nguồn | Mẫu BB1.1 ghi Mục VII nhưng hướng dẫn BB1.1 lại dẫn Mục VIII | Biểu mẫu điện tử phải giữ Mục VII theo mẫu; đánh dấu sai khác ở hướng dẫn nguồn, xin xác nhận/đính chính chính thức; không tự sửa bản gốc. |
| BB11-AUD-02 | Cao – kiểm soát nghiệp vụ | Có nguy cơ bỏ cả nhóm 7/8/10 nếu cơ sở không sử dụng thuốc BVTV | Chỉ đánh dấu không áp dụng đối với tiêu chí phụ thuộc việc dùng thuốc; vẫn đánh giá chất thải/nước thải, thu hoạch/sơ chế, phân bón và truy xuất tương ứng. |
| BB11-AUD-03 | Cao – tránh chấm trùng | Nhóm 8 có vệ sinh người lao động trong công đoạn; nhóm 9 có kiến thức, sức khỏe, vệ sinh cá nhân và nhà vệ sinh | Quy định ranh giới: nhóm 8 đánh giá thực hành trong thu hoạch/sơ chế; nhóm 9 đánh giá năng lực/sức khỏe/điều kiện vệ sinh cá nhân. Một bằng chứng có thể liên kết hai tiêu chí nhưng không tự động tạo hai lỗi giống nhau. |
| BB11-AUD-04 | Trung bình – tránh phát sinh nghĩa vụ | BB11-05-06 về phân bón hữu cơ/chất thải hữu cơ là phân rã rộng hơn các gạch đầu dòng hướng dẫn | Gắn nhãn “tiêu chí hỗ trợ theo nguy cơ”; chỉ bật khi có vật liệu/hoạt động liên quan và phải có căn cứ pháp luật cụ thể nếu dùng làm cơ sở đánh giá Không đạt. |
| BB11-AUD-05 | Cao – khóa căn cứ kỹ thuật | Các tiêu chí đất, nước, giống, phân bón, thuốc BVTV, bao bì và khám sức khỏe cần nhiều văn bản chuyên ngành | Chưa cấu hình ngưỡng, danh mục, thời gian cách ly hoặc điều kiện pháp lý khi chưa xác minh phiên bản, hiệu lực, đối tượng và ngày áp dụng. |
| BB11-AUD-06 | Trung bình – trường dữ liệu biểu mẫu | Đặc tả 62 tiêu chí chưa lập ánh xạ trường dữ liệu đầy đủ cho Mục I, III, IV, V, VI, VII | Bổ sung bảng ánh xạ biểu mẫu → dữ liệu → nguồn bằng chứng → người nhập/xác nhận → điều kiện hiển thị. |
| BB11-AUD-07 | Cao – phân loại mẫu | BB1.1 chỉ áp dụng sản xuất ban đầu thực phẩm nguồn gốc thực vật, gồm trồng trọt, thu hái và sơ chế gắn với trồng trọt | Khi phát hiện sơ chế độc lập, thu gom, chế biến hoặc hoạt động khác ngoài phạm vi, dừng định tuyến tự động và yêu cầu công chức xác định lại mẫu. |

## 5. Quy tắc triển khai cần khóa

1. **Một nhóm chính thức – nhiều tiêu chí hỗ trợ:** 62 tiêu chí nguyên tử chỉ giúp phân tích bằng chứng; mẫu chính thức vẫn đánh giá 10 nhóm.
2. **Không tự chấm:** AI không tự tích Đạt/Không đạt; người có thẩm quyền của Đoàn xác nhận kết quả nhóm.
3. **Không đủ bằng chứng không đồng nghĩa Không đạt:** thiếu tài liệu/ảnh/quan sát phải thể hiện là chưa đủ bằng chứng hoặc cần xác minh.
4. **Không áp dụng phải có lý do:** ghi điều kiện thực tế, bằng chứng và người xác nhận; không để hệ thống tự loại tiêu chí.
5. **Lấy mẫu theo căn cứ và nguy cơ:** không bắt buộc lấy mẫu đất/nước mới ở mọi lần thẩm định; không tự miễn lấy mẫu nếu chưa có đánh giá nguy cơ được ghi nhận.
6. **Không tự sinh thời hạn khắc phục:** Đoàn xác định nội dung và thời hạn; hệ thống chỉ cảnh báo giới hạn tiến độ TTHC.
7. **Khuyến nghị cải tiến tách khỏi lỗi pháp lý:** hướng dẫn cho phép Đoàn đưa khuyến nghị cải tiến; phần mềm phải phân biệt khuyến nghị với điểm không phù hợp làm căn cứ phân loại.
8. **Bảo toàn nguồn:** mỗi nhận xét phải liên kết tài liệu/trang, ảnh, kết quả thử nghiệm, biên bản quan sát hoặc phỏng vấn; ghi người ghi nhận và thời điểm.
9. **Versioning:** lưu phiên bản biểu mẫu, bộ tiêu chí, căn cứ pháp lý và ngày hiệu lực; không ghi đè kết quả đã lập bằng phiên bản trước.

## 6. Bộ kiểm thử bổ sung cho các phát hiện

| Mã kiểm thử | Tình huống | Kết quả bắt buộc |
|---|---|---|
| BB11-X01 | Xuất BB1.1 có phần thẩm tra khắc phục | Hiển thị đúng Mục VII theo biểu mẫu; đồng thời hồ sơ rà soát ghi nhận hướng dẫn nguồn đang dẫn Mục VIII. |
| BB11-X02 | Cơ sở không dùng thuốc BVTV nhưng có nước thải và chất thải sản xuất | Chỉ tiêu phụ thuộc thuốc được đề xuất không áp dụng có xác nhận; nhóm 7 vẫn đánh giá chất thải/nước thải. |
| BB11-X03 | Không dùng thuốc BVTV nhưng có sơ chế | Nhánh thời gian cách ly được bỏ qua có xác nhận; nước sơ chế, bao bì, thiết bị, vệ sinh vẫn đánh giá. |
| BB11-X04 | Nhóm 8 ghi nhận công nhân không rửa tay; nhóm 9 có nội dung vệ sinh cá nhân | Liên kết cùng bằng chứng nhưng không tự nhân đôi lỗi; Đoàn xác định nhóm đánh giá và diễn giải. |
| BB11-X05 | Có phân bón hữu cơ nhưng chưa có căn cứ yêu cầu xử lý cụ thể cho tình huống | Chỉ cảnh báo/yêu cầu xác minh; không tự kết luận Không đạt từ tiêu chí BB11-05-06. |
| BB11-X06 | Cơ sở không có sơ chế | Các tiêu chí phụ thuộc sơ chế được đề xuất không áp dụng có lý do; nhóm thu hoạch và các yêu cầu khác vẫn được đánh giá. |
| BB11-X07 | Có hoạt động sơ chế độc lập/thu gom hoặc chế biến ngoài trồng trọt | Dừng tự chọn BB1.1; yêu cầu công chức xác định loại hình và mẫu đúng. |
| BB11-X08 | Một tiêu chí không có bằng chứng thực địa, chỉ có bản tự khai | Không được tự chuyển thành Đạt; thể hiện chưa đủ bằng chứng/cần xác minh. |
| BB11-X09 | Đoàn đưa khuyến nghị cải tiến nhưng cơ sở vẫn đáp ứng yêu cầu pháp luật | Tách khuyến nghị khỏi điểm không phù hợp và khỏi logic phân loại. |
| BB11-X10 | Phiếu thử nghiệm đất/nước không rõ vị trí, ngày lấy mẫu hoặc phạm vi đại diện | Không tự đối chiếu đạt; yêu cầu xác minh tính đại diện và liên hệ đúng vùng/cây trồng. |

## 7. Kết luận nghiệm thu BB1.1

- **Đạt về cấu trúc nhóm:** 10/10 nhóm chính thức đã có đối ứng.
- **Đạt có điều kiện về phân rã:** 62 tiêu chí nguyên tử là lớp hỗ trợ, nhưng một số tiêu chí là phân rã theo nguy cơ và phải được gắn nhãn/điều kiện, không phải nghĩa vụ pháp lý độc lập.
- **Chưa đạt để khóa cấu hình:** còn lỗi số mục VII/VIII; cần hoàn thiện ánh xạ trường biểu mẫu; cần khóa căn cứ kỹ thuật chuyên ngành và kiểm thử các trường hợp không áp dụng/không đủ bằng chứng.
- **Không phê duyệt chạy thật:** tài liệu này không phải quyết định phê duyệt bộ tiêu chí, không thay thế biểu mẫu chính thức và không cho phép AI kết luận thay Đoàn thẩm định.

## 8. Nguồn đối chiếu

1. Thông tư 17/2024/TT-BNNPTNT – Công báo Chính phủ, Phụ lục II, BB1.1 và hướng dẫn BB1.1, trang 54–68: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52992?format=pdf
2. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026 – Cổng Văn bản Chính phủ: https://vanban.chinhphu.vn/?docid=219564&pageid=27160
3. Bản đặc tả tiêu chí BB1.1 đang được đối chiếu: `docs/product/ATTP-V1-BB1.1-programmable-criteria.md`.

**Giới hạn rà soát:** Đây là đối chiếu mẫu BB1.1 và hướng dẫn ban hành kèm Thông tư 17/2024 với đặc tả lập trình hiện tại, đồng thời đặt trong hệ quy chiếu VBHN 88/2026. Các ngưỡng kỹ thuật và căn cứ chuyên ngành cụ thể chưa được khóa trong tài liệu này; phải có đợt rà soát riêng theo từng chủ đề và ngày hiệu lực trước khi cấu hình chính thức.
