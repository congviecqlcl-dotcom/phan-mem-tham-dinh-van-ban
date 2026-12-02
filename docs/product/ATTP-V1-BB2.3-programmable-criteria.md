# ĐẶC TẢ TIÊU CHÍ THẨM ĐỊNH CÓ THỂ LẬP TRÌNH — BB 2.3
## Kho lạnh bảo quản thực phẩm nông, lâm, thủy sản

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày lập: 30/11/2026
- Phiên bản: 1.0-draft
- Trạng thái: Đặc tả nghiệp vụ dự thảo; chưa được phê duyệt làm cấu hình chạy thật.

## 1. Mục tiêu, phạm vi và ranh giới nghiệp vụ

### 1.1. Phạm vi mẫu

Mẫu BB2.3 tại Phụ lục II Thông tư 17/2024/TT-BNNPTNT dùng để thẩm định, đánh giá, xếp loại điều kiện bảo đảm ATTP đối với **kho lạnh bảo quản thực phẩm nông, lâm, thủy sản**.

Mẫu có đúng 10 nhóm chỉ tiêu:
1. Địa điểm và bố trí mặt bằng.
2. Phòng đệm, khu vực bốc dỡ hàng.
3. Tường, trần, nền.
4. Cửa kho lạnh, cửa phòng đệm.
5. Thiết bị, phương tiện bốc dỡ, bảo quản, vận chuyển.
6. Vệ sinh cá nhân.
7. Bảo quản sản phẩm trong kho lạnh.
8. Dụng cụ làm vệ sinh, chất tẩy rửa, khử trùng.
9. Điều kiện thực hiện quản lý chất lượng.
10. Thực hiện chương trình quản lý chất lượng.

### 1.2. Phân biệt kho lạnh độc lập và kho lạnh nội bộ

Hệ thống phải xác định bản chất hoạt động, chủ thể, địa điểm, dịch vụ và luồng hàng trước khi gợi ý BB2.3.

**Nhánh A — Kho lạnh là cơ sở/hoạt động bảo quản độc lập**
- Có chủ thể vận hành và địa điểm xác định;
- Nhận bảo quản sản phẩm của khách hàng hoặc tổ chức khác;
- Có hoạt động tiếp nhận, lưu kho, xuất kho và có thể vận chuyển;
- Phải xem xét BB2.3 nếu thuộc phạm vi quản lý và đối tượng chứng nhận.

**Nhánh B — Kho lạnh là công đoạn nội bộ**
- Kho thuộc cùng cơ sở sản xuất, thu gom, sơ chế, chế biến hoặc kinh doanh;
- Không phải một cơ sở/dịch vụ kho lạnh độc lập;
- Điều kiện kho vẫn phải được kiểm tra trong mẫu phù hợp với hoạt động chính, ví dụ BB2.2 hoặc mẫu khác;
- Không tự tạo hồ sơ BB2.3 riêng chỉ vì cơ sở có phòng/kho lạnh.

**Nhánh C — Kho lạnh thuê ngoài**
- Cơ sở sử dụng dịch vụ kho lạnh do chủ thể khác vận hành;
- Cơ sở thuê ngoài phải chứng minh việc lựa chọn, giao nhận, điều kiện bảo quản, giám sát và truy xuất;
- Đơn vị vận hành kho được xem xét theo tư cách và phạm vi hoạt động riêng;
- Không đồng nhất hồ sơ đánh giá kho của bên cung cấp dịch vụ với việc miễn trách nhiệm kiểm soát của bên gửi hàng.

**Nhánh D — Kho mát, tủ đông, container lạnh, kho bảo quản hỗn hợp**
- Phải định danh đúng cấu trúc, mục đích và hoạt động thực tế;
- Không tự coi mọi tủ đông/kho mát nhỏ là một cơ sở kho lạnh BB2.3;
- Trình công chức xác nhận phạm vi mẫu và thẩm quyền khi chưa rõ.

### 1.3. Ranh giới với các mẫu khác

- **BB2.2:** cơ sở thu gom, sơ chế, chế biến có kho lạnh nội bộ; kho là một công đoạn trong hoạt động chính.
- **BB2.5:** cơ sở kinh doanh thực phẩm; có khu bảo quản lạnh không đồng nghĩa là cơ sở kho lạnh độc lập.
- **BB1.5:** cảng cá có khu/kho bảo quản thủy sản trong phạm vi hoạt động cảng; không tự tách kho nội bộ thành BB2.3.
- **BB1.6:** cơ sở sản xuất nước đá; kho lạnh dùng bảo quản đá hoặc sản phẩm không biến đơn vị thành cơ sở BB2.3.
- **BB2.1:** cơ sở giết mổ có kho lạnh thành phẩm; kiểm tra theo phạm vi cơ sở giết mổ và mẫu tương ứng.
- **BB2.4:** chợ đầu mối/đấu giá có kho lạnh phụ trợ; xem xét trong phạm vi hoạt động chợ.
- **BB2.3:** chỉ gợi ý khi hoạt động kho lạnh bảo quản thực phẩm nông, lâm, thủy sản là đối tượng cần thẩm định riêng.

### 1.4. Đối tượng loại trừ và điều kiện dừng

Trước khi chọn mẫu phải đối chiếu Điều 2 VBHN 88/2026/VBHN-TT-BNNMT và văn bản sửa đổi có hiệu lực tại ngày thẩm định. Không suy ra trường hợp loại trừ từ tên đăng ký hoặc lời khai đơn lẻ. Phải xác minh:
- Kho có phải hoạt động/cơ sở độc lập không;
- Có địa điểm cố định và chủ thể vận hành rõ ràng không;
- Sản phẩm, dịch vụ và hoạt động thực tế;
- Quy mô và điều kiện thuộc diện nhỏ lẻ (nếu có);
- Có chứng nhận hệ thống quản lý ATTP tương đương còn hiệu lực, đúng địa điểm/sản phẩm/phạm vi hay không;
- Kho có chỉ bảo quản thực phẩm bao gói sẵn hoặc thuộc trường hợp loại trừ cụ thể không.

Không thuộc diện cấp Giấy chứng nhận không đồng nghĩa miễn nghĩa vụ bảo đảm ATTP hoặc miễn kiểm tra chuyên ngành.

## 2. Căn cứ và quản lý phiên bản pháp lý

### 2.1. Căn cứ chính

1. Luật An toàn thực phẩm số 55/2010/QH12 và văn bản sửa đổi, bổ sung còn hiệu lực.
2. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.3 và hướng dẫn thẩm định, phân loại.
   - Công báo Chính phủ số 1327+1328: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52995?format=pdf
   - Công báo Chính phủ số 1329+1330: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52998?format=pdf
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026 và văn bản sửa đổi, bổ sung có hiệu lực tại ngày thẩm định:
   - https://vanban.chinhphu.vn/?docid=219564&pageid=27160
4. Quy chuẩn kỹ thuật tương ứng theo loại sản phẩm, trạng thái sản phẩm, điều kiện bảo quản và phạm vi kho.
5. Quy định về môi chất lạnh, thiết bị áp lực, an toàn lao động, kiểm định/hiệu chuẩn, môi trường, hóa chất, nhãn hàng hóa và truy xuất nguồn gốc trong phạm vi áp dụng.

**Làm rõ để cấu hình không làm yếu yêu cầu của mẫu:** Mẫu biên bản tại Phần III, nhóm 7 ghi rõ “nhiệt kế tự ghi”; hướng dẫn tại mục 7.3 đồng thời nêu nhiệt kế độ chính xác 0,5°C và đầu cảm biến tại vị trí có nhiệt độ cao nhất. Vì vậy, tiêu chí BB23-07-07 không được đặt thành điều kiện “chỉ khi pháp luật yêu cầu” hoặc diễn giải thành bắt buộc phải có hệ thống IoT/đám mây; phải bảo toàn yêu cầu nhiệt kế tự ghi của mẫu và xác minh cách thức thiết bị tự ghi, chu kỳ ghi, khả năng đọc/xuất dữ liệu. Các tiêu chí về 200/220 lux, -20°C ± 2°C, tâm sản phẩm ≤ -18°C, khoảng cách 15/50 cm và lưu hồ sơ 2 năm là nội dung được nêu trực tiếp trong hướng dẫn BB2.3; không được tùy tiện gắn nhãn “không bắt buộc”. Nếu có quy chuẩn chuyên ngành hoặc văn bản mới điều chỉnh khác đi thì phải lập phiếu xung đột căn cứ và trình người có thẩm quyền, không tự bỏ thông số.

### 2.2. Các thông số trong hướng dẫn mẫu BB2.3

Hướng dẫn BB2.3 tại Công báo 1329+1330 có nêu các thông số/điều kiện cụ thể, gồm:
- Cường độ chiếu sáng 200 lux trong kho; 220 lux tại phòng bao gói lại và phòng đệm.
- Nhiệt độ bảo quản trên xe lạnh ≤ -18°C đối với trường hợp nêu trong hướng dẫn về vận chuyển sản phẩm đông lạnh.
- Nhiệt độ kho lạnh ổn định -20°C ± 2°C; nhiệt độ tâm sản phẩm ≤ -18°C.
- Nhiệt kế có độ chính xác 0,5°C; đầu cảm biến đặt ở vị trí có nhiệt độ cao nhất trong kho.
- Khoảng cách hàng hóa tối thiểu với sàn 15 cm; với tường, trần, giàn lạnh và quạt gió 50 cm.
- Hướng dẫn nêu hồ sơ lưu trữ trong thời hạn 2 năm.

**Cảnh báo áp dụng:** các thông số trên phải được lưu trong thư viện căn cứ đúng nguyên văn, đơn vị, điều kiện và phiên bản; không tự động suy rộng thành ngưỡng bắt buộc cho mọi loại kho, mọi mặt hàng, mọi phương thức bảo quản hoặc thay thế quy chuẩn chuyên ngành cập nhật. Trước khi bật kiểm tra tự động phải rà soát VBHN 88/2026, văn bản sửa đổi sau đó, QCVN/TCVN tương ứng, loại sản phẩm và phạm vi áp dụng. Riêng thời hạn lưu hồ sơ 2 năm trong hướng dẫn mẫu phải được đối chiếu với quy định pháp luật hiện hành khác áp dụng cho từng loại hồ sơ; không dùng làm thời hạn chung nếu có quy định chuyên ngành khác.

### 2.3. Nguyên tắc đánh giá

- Mẫu BB2.3 có 10 nhóm chính thức; giữ nguyên tên, thứ tự, cấu trúc và trường tổng hợp.
- Các tiêu chí nguyên tử trong tài liệu này là phân rã nghiệp vụ, không sửa mẫu chính thức.
- Đánh giá nhóm theo Luật ATTP và QCVN tương ứng; không dùng tiêu chuẩn tự nguyện làm điều kiện bắt buộc nếu không có căn cứ.
- Đoàn thẩm định ghi nhận qua quan sát, phỏng vấn, hồ sơ và tài liệu tại hiện trường; xác định điểm không phù hợp và thời hạn khắc phục theo đúng quy trình.
- Mục thẩm tra báo cáo khắc phục chỉ áp dụng khi có điểm có thể khắc phục trong thời hạn luật định và cơ sở đã gửi báo cáo.
- AI không tự đánh giá Đạt/Không đạt chính thức, không tự đặt thời hạn, không tự xác nhận việc khắc phục.

### 2.4. Tách hồ sơ TTHC và tài liệu phục vụ thẩm định

Phân biệt:
1. Thành phần hồ sơ người nộp theo TTHC hiện hành;
2. Hồ sơ/tài liệu cơ sở phải lưu giữ, xuất trình;
3. Bằng chứng thực tế do Đoàn/công chức ghi nhận.

Các trường trong phần hồ sơ hành chính, pháp lý của mẫu BB2.3 năm 2024 không tự động trở thành thành phần hồ sơ nộp ban đầu hiện nay. Thành phần hồ sơ TTHC 2.001827 phải lấy theo Thông tư 22/2026/TT-BNNMT và Quyết định 1908/QĐ-BNNMT, đồng thời xác minh tình trạng hiệu lực và công bố tại ngày tiếp nhận.

## 3. Mô hình dữ liệu đầu vào và định danh kho

### 3.1. Thông tin cơ sở/kho

| Trường | Nội dung | Nguồn/bằng chứng |
|---|---|---|
| facility_name | Tên kho/cơ sở | Hồ sơ pháp lý |
| operator | Chủ thể vận hành | Hồ sơ pháp lý, hợp đồng |
| business_registration_no | Mã số đăng ký | Giấy tờ pháp lý |
| facility_address | Địa chỉ kho | Hồ sơ và xác minh |
| warehouse_type | Kho đông/kho mát/kho hỗn hợp/loại khác | Thiết kế, hiện trạng |
| operating_model | Độc lập/nội bộ/thuê ngoài | Hợp đồng, sơ đồ vận hành |
| ownership_model | Sở hữu/thuê/quản lý vận hành | Hồ sơ tài sản, hợp đồng |
| product_groups | Nhóm sản phẩm bảo quản | Danh mục hàng |
| products | Tên hàng cụ thể | Hợp đồng, nhãn, hồ sơ lô |
| product_state | Tươi/sống/ướp lạnh/đông lạnh/khô/khác | Nhãn, hồ sơ kỹ thuật |
| target_temperature | Chế độ nhiệt theo sản phẩm | QCVN, nhãn, yêu cầu hợp lệ |
| storage_capacity | Sức chứa/công suất | Thiết kế, thông số thiết bị |
| cold_rooms | Danh sách buồng/khoang | Sơ đồ, biển nhận diện |
| buffer_rooms | Phòng đệm | Bản vẽ, khảo sát |
| repacking_rooms | Phòng thay bao bì/đóng gói lại | Sơ đồ, hiện trạng |
| refrigerant | Môi chất lạnh | Nhãn máy, hồ sơ kỹ thuật |
| pressure_equipment | Thiết bị áp lực | Hồ sơ thiết bị, kiểm định |
| temperature_sensors | Cảm biến/nhiệt kế | Danh mục, hiệu chuẩn |
| power_backup | Nguồn điện dự phòng | Hồ sơ, thử vận hành |
| loading_equipment | Thiết bị bốc dỡ | Danh mục, quan sát |
| transport_services | Phương tiện vận chuyển | Hồ sơ sở hữu/thuê ngoài |
| cleaning_program | Chương trình vệ sinh | SOP, nhật ký |
| quality_program | Chương trình quản lý chất lượng | Quy trình, hồ sơ |
| traceability_system | Hệ thống nhận dạng và truy xuất | Mã lô, phần mềm/sổ |
| assessment_date | Ngày thẩm định | Kế hoạch, biên bản |
| legal_version | Phiên bản căn cứ | Danh mục căn cứ |

### 3.2. Hồ sơ/tài liệu có thể xem xét

Không mặc định tất cả là thành phần hồ sơ nộp ban đầu:
- Sơ đồ mặt bằng, sơ đồ khoang lạnh, phòng đệm, khu bốc dỡ, khu thay bao bì;
- Hồ sơ thiết kế, vật liệu cách nhiệt, kết cấu, cửa và nền;
- Danh mục máy nén, dàn lạnh, quạt, hệ thống điều khiển và môi chất lạnh;
- Hồ sơ thiết bị áp lực, kiểm định theo quy định áp dụng;
- Hồ sơ nhiệt kế, cảm biến, thiết bị tự ghi, hiệu chuẩn;
- Nhật ký nhiệt độ kho và dữ liệu điện tử gốc;
- Hồ sơ điện, nguồn dự phòng và sự cố mất điện;
- Danh mục hàng hóa, mã lô, chủ hàng, ngày nhập/xuất, số lượng;
- Hồ sơ nhiệt độ/điều kiện bảo quản của từng mặt hàng;
- Hợp đồng dịch vụ kho, vận tải, bốc dỡ, bảo trì, vệ sinh;
- Hồ sơ môi chất lạnh, nhãn, nhà cung cấp và bảo trì;
- Chương trình vệ sinh, hóa chất, dụng cụ và nhật ký;
- Hồ sơ nhân sự, đào tạo, bảo hộ, sức khỏe theo nghĩa vụ hiện hành;
- Chương trình quản lý chất lượng, phân công trách nhiệm;
- Hồ sơ kiểm tra, xử lý sai lệch, hàng không phù hợp và thu hồi;
- Hồ sơ xuất xứ, truy xuất, phân phối và giao nhận;
- Hồ sơ phòng cháy chữa cháy, an toàn lao động, môi trường trong phạm vi phối hợp cần thiết.

### 3.3. Cấu trúc bằng chứng

Mỗi phát hiện phải có:
- Mã nhóm, mã tiêu chí;
- Dữ kiện, số đo hoặc mô tả quan sát;
- Loại bằng chứng: hồ sơ, ảnh, video, phép đo, phỏng vấn, dữ liệu cảm biến;
- Tên tài liệu, trang/mục/vị trí hoặc mã bản ghi;
- Ngày giờ, vị trí, buồng lạnh, cửa, khu vực, lô hàng;
- Người ghi nhận, người xác nhận;
- Thiết bị đo, mã thiết bị, tình trạng hiệu chuẩn khi liên quan;
- Căn cứ pháp lý/kỹ thuật và phiên bản;
- Giá trị OCR/trích xuất và trạng thái xác nhận;
- Mâu thuẫn, giới hạn và nội dung chưa đủ căn cứ.

Ảnh nhiệt kế đơn lẻ không chứng minh nhiệt độ ổn định theo thời gian. Ảnh bảng điều khiển không thay dữ liệu ghi liên tục. Dữ liệu cảm biến không tự chứng minh cảm biến đúng vị trí hoặc đã hiệu chuẩn.

### 3.4. Trạng thái nội bộ

- PHÙ HỢP TRÊN HỒ SƠ;
- BẰNG CHỨNG THỰC TẾ ĐÃ ĐƯỢC GHI NHẬN;
- CHƯA ĐỦ BẰNG CHỨNG;
- CÓ DẤU HIỆU KHÔNG PHÙ HỢP;
- MÂU THUẪN;
- CẦN XÁC MINH;
- KHÔNG ÁP DỤNG — CHỜ CÔNG CHỨC XÁC NHẬN;
- CHƯA ĐÁNH GIÁ.

Không có trạng thái AI tự kết luận chính thức Đạt/Không đạt.

## 4. Bộ tiêu chí nguyên tử theo 10 nhóm BB2.3

Mã BB23-xx-xx là mã nghiệp vụ ổn định. Mỗi tiêu chí phải gắn điều kiện áp dụng, mặt hàng, buồng lạnh, căn cứ và bằng chứng.

### Nhóm 1 — Địa điểm và bố trí mặt bằng

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm a; QCKT tương ứng (nếu có). Phạm vi: toàn bộ khu vực tiếp nhận, bốc dỡ, bảo quản, vận chuyển và khu vực lân cận. Phương pháp: thẩm định thực tế và phỏng vấn.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-01-01 | Vị trí kho có bị tác động bởi nguồn lây nhiễm từ môi trường xung quanh không? | Khảo sát, sơ đồ, nguồn phát thải |
| BB23-01-02 | Khu vực kho có bị lây nhiễm từ phòng máy, khu chứa xăng dầu, nhà vệ sinh hoặc khu vực khác không? | Sơ đồ, quan sát |
| BB23-01-03 | Có đủ nguồn nước sạch cho hoạt động và vệ sinh theo mục đích sử dụng không? | Nguồn cấp, hồ sơ chất lượng |
| BB23-01-04 | Có nguồn điện đủ cho công suất vận hành kho và hệ thống phụ trợ không? | Công suất, nhật ký tải |
| BB23-01-05 | Có phương án duy trì an toàn sản phẩm khi mất điện/sự cố nguồn điện không? | Quy trình, nguồn dự phòng, thử nghiệm |
| BB23-01-06 | Khu vực có bị đọng nước/ngập khi mưa lớn hoặc điều kiện thủy triều (nếu liên quan) không? | Quan sát, hồ sơ sự cố |
| BB23-01-07 | Mặt bằng có thuận tiện tiếp nhận, bốc dỡ và vận chuyển sản phẩm không? | Quan sát luồng hàng |
| BB23-01-08 | Mặt bằng có thuận tiện làm vệ sinh và khử trùng không? | Quan sát |
| BB23-01-09 | Khu tiếp nhận/bốc dỡ có được ngăn cách phù hợp với phòng máy, nhà vệ sinh, khu chứa nhiên liệu không? | Sơ đồ và hiện trường |
| BB23-01-10 | Luồng hàng vào/ra có hạn chế nhiễm bẩn, lẫn lộn và giao cắt không cần thiết không? | Sơ đồ, quan sát vận hành |
| BB23-01-11 | Có khu vực riêng/biện pháp kiểm soát hàng chờ kiểm tra, hàng không phù hợp và hàng thu hồi không? | Sơ đồ, nhận diện lô |
| BB23-01-12 | Phạm vi kho, ranh giới vận hành và khu vực phụ trợ có xác định rõ không? | Hồ sơ, biển báo, phỏng vấn |

### Nhóm 2 — Phòng đệm, khu vực bốc dỡ hàng

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm a; QCKT tương ứng (nếu có). Phạm vi: toàn bộ phòng đệm và khu vực bốc dỡ. Phương pháp: kiểm tra thực tế, hồ sơ và phỏng vấn.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-02-01 | Có phòng đệm được thiết kế, cấu tạo phù hợp với kho không? | Bản vẽ, quan sát |
| BB23-02-02 | Thiết kế/cấu tạo phòng đệm có hạn chế khí nóng và hơi ẩm xâm nhập kho không? | Quan sát, dữ liệu nhiệt/ẩm |
| BB23-02-03 | Chiều rộng phòng đệm có phù hợp diện tích và luồng vận hành kho không? | Đo đạc, bản vẽ |
| BB23-02-04 | Khu vực bốc dỡ có đủ diện tích và thiết kế hạn chế dao động nhiệt khi mở cửa không? | Quan sát, dữ liệu |
| BB23-02-05 | Có biện pháp hạn chế đồng thời mở cửa kho và cửa ngoài gây thất thoát lạnh không? | Quy trình, quan sát |
| BB23-02-06 | Mái che/cửa che có bảo vệ hàng khỏi mưa, nắng, bụi và tác nhân bên ngoài không? | Quan sát |
| BB23-02-07 | Luồng xe, người, pallet và hàng hóa có an toàn, không gây nhiễm bẩn không? | Quan sát |
| BB23-02-08 | Có quy trình giới hạn thời gian mở cửa/bốc dỡ phù hợp với điều kiện kho và sản phẩm không? | SOP, nhật ký |
| BB23-02-09 | Có thiết bị/biện pháp theo dõi điều kiện khu vực đệm khi cần không? | Thiết bị, hồ sơ |
| BB23-02-10 | Khu vực đệm có được vệ sinh, bảo trì và kiểm soát côn trùng không? | SOP, nhật ký, quan sát |

### Nhóm 3 — Tường, trần, nền

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: tường, trần, nền kho lạnh, phòng đệm, phòng thay bao bì/đóng gói lại và hệ thống chiếu sáng.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-03-01 | Tường kho được làm bằng vật liệu phù hợp, bền, không độc, không gỉ, không ăn mòn, không ngấm nước không? | Hồ sơ vật liệu, quan sát |
| BB23-03-02 | Tường có bề mặt nhẵn, màu sáng và dễ vệ sinh/khử trùng không? | Quan sát |
| BB23-03-03 | Kết cấu tường có cách nhiệt và bảo trì tốt không? | Hồ sơ, quan sát |
| BB23-03-04 | Trần kho có vật liệu phù hợp, bền, không độc, không gỉ và không ngấm nước không? | Hồ sơ, quan sát |
| BB23-03-05 | Trần có bề mặt dễ vệ sinh, khử trùng, không bong tróc hoặc tạo dị vật không? | Quan sát |
| BB23-03-06 | Nền có phẳng, chịu tải trọng, không trơn trượt và làm bằng vật liệu phù hợp không? | Quan sát, hồ sơ |
| BB23-03-07 | Nền có thoát hết nước khi xả băng/vệ sinh không? | Quan sát, thử thoát nước |
| BB23-03-08 | Nền, tường, trần có được bảo trì, không nứt vỡ, đọng nước hoặc hư hỏng gây nhiễm bẩn không? | Quan sát, hồ sơ bảo trì |
| BB23-03-09 | Hệ thống chiếu sáng có đủ cho hoạt động xếp dỡ, vận chuyển và thao tác không? | Đo lux, vị trí đo |
| BB23-03-10 | Cường độ chiếu sáng trong kho có đạt 200 lux theo hướng dẫn BB2.3 không? | Đo lux; ghi điều kiện áp dụng và căn cứ |
| BB23-03-11 | Cường độ chiếu sáng tại phòng đệm và phòng bao gói lại có đạt 220 lux theo hướng dẫn BB2.3 không? | Đo lux; ghi điều kiện áp dụng và căn cứ |
| BB23-03-12 | Đèn tại kho, phòng đệm, phòng bao gói lại có chụp bảo vệ/an toàn phù hợp không? | Quan sát |
| BB23-03-13 | Hệ thống chiếu sáng có được bảo trì và vệ sinh không? | Nhật ký, quan sát |

### Nhóm 4 — Cửa kho lạnh, cửa phòng đệm

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: cửa và màng che kho lạnh, phòng đệm.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-04-01 | Cửa được làm bằng vật liệu bền, phù hợp, không độc, không gỉ và không ngấm nước không? | Hồ sơ vật liệu, quan sát |
| BB23-04-02 | Cửa có khả năng cách nhiệt phù hợp không? | Hồ sơ kỹ thuật, kiểm tra |
| BB23-04-03 | Bề mặt cửa có nhẵn, dễ vệ sinh và khử trùng không? | Quan sát |
| BB23-04-04 | Cửa đóng có kín, hạn chế thất thoát lạnh và xâm nhập tác nhân bên ngoài không? | Quan sát, kiểm tra gioăng |
| BB23-04-05 | Màng che/tấm chắn (nếu có) có vật liệu phù hợp và được duy trì sạch không? | Quan sát |
| BB23-04-06 | Cửa, gioăng, bản lề, cơ cấu đóng mở có được bảo trì tốt không? | Nhật ký, quan sát |
| BB23-04-07 | Cửa có đóng mở an toàn, không gây nguy cơ kẹt người hoặc hư hỏng sản phẩm không? | Quan sát, quy trình |
| BB23-04-08 | Có biện pháp kiểm soát thời gian mở cửa và cảnh báo cửa mở bất thường khi cần không? | Nhật ký, hệ thống cảnh báo |

### Nhóm 5 — Thiết bị, phương tiện bốc dỡ, bảo quản, vận chuyển

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: thiết bị làm lạnh, môi chất lạnh, thiết bị áp lực, giá kê, phương tiện bốc dỡ, vận chuyển và xe lạnh.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-05-01 | Công suất thiết bị làm lạnh có đủ để duy trì chế độ nhiệt yêu cầu khi kho đạt tải tối đa không? | Thiết kế, thông số, dữ liệu vận hành |
| BB23-05-02 | Thiết bị làm lạnh có duy trì nhiệt độ phù hợp và ổn định theo mặt hàng không? | Dữ liệu theo thời gian, thử vận hành |
| BB23-05-03 | Môi chất lạnh có đúng loại được phép sử dụng theo quy định hiện hành không? | Tên/mã môi chất, hồ sơ nhà cung cấp, quy định |
| BB23-05-04 | Hệ thống môi chất lạnh có nguy cơ rò rỉ gây ảnh hưởng sản phẩm/người lao động không? | Quan sát, nhật ký bảo trì |
| BB23-05-05 | Bình/thiết bị áp lực, đường ống và thiết bị trao đổi nhiệt có an toàn và được kiểm định theo quy định áp dụng không? | Hồ sơ thiết bị, kiểm định |
| BB23-05-06 | Giá kê hàng có vật liệu bền, không độc, không gỉ, không ngấm nước và kết cấu chắc chắn không? | Hồ sơ, quan sát |
| BB23-05-07 | Giá kê có thuận tiện bốc dỡ, vệ sinh và không gây nhiễm bẩn sản phẩm không? | Quan sát |
| BB23-05-08 | Xe nâng, pallet, thiết bị nâng/bốc dỡ có phù hợp, sạch và không rò dầu/mỡ không? | Quan sát, bảo trì |
| BB23-05-09 | Phương tiện bốc dỡ có kết cấu chắc chắn, thuận tiện vệ sinh và khử trùng không? | Quan sát |
| BB23-05-10 | Hoạt động bốc dỡ có nhẹ nhàng, nhanh chóng, tránh hư hỏng và tăng nhiệt sản phẩm không? | Quan sát, quy trình |
| BB23-05-11 | Xe lạnh có chuyên dùng/phù hợp với mặt hàng vận chuyển không? | Hồ sơ phương tiện |
| BB23-05-12 | Xe lạnh có đủ công suất duy trì chế độ nhiệt phù hợp với mặt hàng và tải vận chuyển không? | Thông số xe, dữ liệu |
| BB23-05-13 | Đối với trường hợp vận chuyển sản phẩm đông lạnh thuộc hướng dẫn mẫu, nhiệt độ trên xe có đáp ứng mức ≤ -18°C không? | Dữ liệu đo/ghi, căn cứ áp dụng |
| BB23-05-14 | Nhiệt độ trên xe có được theo dõi hữu hiệu trong suốt quá trình vận chuyển không? | Thiết bị ghi, nhật ký |
| BB23-05-15 | Phương tiện vận chuyển có sạch, không có mùi lạ, hóa chất hoặc hàng hóa gây nhiễm chéo không? | Quan sát, hồ sơ vệ sinh |
| BB23-05-16 | Có hồ sơ bảo trì thiết bị lạnh, xe lạnh, thiết bị bốc dỡ không? | Nhật ký bảo trì |
| BB23-05-17 | Thiết bị đo/ghi nhiệt có được kiểm tra, hiệu chuẩn theo tần suất và quy định áp dụng không? | Chứng nhận, nhật ký |
| BB23-05-18 | Có phương án xử lý khi thiết bị lạnh hỏng, mất điện hoặc nhiệt độ vượt giới hạn không? | SOP, hồ sơ sự cố |

### Nhóm 6 — Vệ sinh cá nhân

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: bảo hộ lao động, phòng thay bảo hộ, phương tiện rửa/khử trùng tay và nhà vệ sinh.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-06-01 | Người lao động tiếp xúc sản phẩm có trang bị bảo hộ phù hợp điều kiện kho lạnh không? | Quan sát |
| BB23-06-02 | Trang phục chống lạnh, mũ, ủng, găng tay, khẩu trang (khi cần) có phù hợp công việc và sạch không? | Quan sát, hồ sơ cấp phát |
| BB23-06-03 | Có phòng/khu vực thay bảo hộ lao động được thiết kế phù hợp không? | Quan sát |
| BB23-06-04 | Có vòi nước và xà phòng tại vị trí cần thiết không? | Quan sát |
| BB23-06-05 | Có dụng cụ làm khô tay hợp vệ sinh không? | Quan sát |
| BB23-06-06 | Có phương tiện khử trùng tay khi quy trình/nguy cơ yêu cầu không? | Quan sát, SOP |
| BB23-06-07 | Nhà vệ sinh có thiết kế phù hợp, bảo đảm vệ sinh và không gây nhiễm bẩn khu sản phẩm không? | Sơ đồ, quan sát |
| BB23-06-08 | Người lao động có thực hiện vệ sinh tay trước khi vào khu vực xử lý sản phẩm và sau khi đi vệ sinh không? | Quan sát, phỏng vấn |
| BB23-06-09 | Có quy định kiểm soát tình trạng sức khỏe người lao động theo nghĩa vụ hiện hành không? | Quy trình, hồ sơ áp dụng |
| BB23-06-10 | Có kiểm soát người không phận sự/khách/nhà thầu vào kho và khu vực sản phẩm không? | Nội quy, sổ khách, quan sát |

### Nhóm 7 — Bảo quản sản phẩm trong kho lạnh

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: toàn bộ kho lạnh bảo quản thành phẩm. Đây là nhóm trọng yếu, phải gắn từng mặt hàng/lô với điều kiện bảo quản tương ứng.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-07-01 | Kho có duy trì được chế độ nhiệt phù hợp với từng loại sản phẩm không? | Quy chuẩn, nhãn, dữ liệu kho |
| BB23-07-02 | Có xác định nhiệt độ yêu cầu của từng sản phẩm từ căn cứ đúng phạm vi không? | QCVN/tiêu chuẩn/nhãn/hồ sơ kỹ thuật |
| BB23-07-03 | Có theo dõi nhiệt độ kho bằng nhiệt kế/thiết bị phù hợp không? | Thiết bị, dữ liệu |
| BB23-07-04 | Nhiệt kế có đặt tại vị trí dễ nhìn, dễ đọc và đại diện phù hợp không? | Quan sát |
| BB23-07-05 | Nhiệt kế có độ chính xác 0,5°C theo hướng dẫn BB2.3 không? | Hồ sơ kỹ thuật, hiệu chuẩn |
| BB23-07-06 | Đầu cảm biến có đặt tại vị trí có nhiệt độ cao nhất trong kho theo hướng dẫn mẫu không? | Sơ đồ khảo sát nhiệt, vị trí cảm biến |
| BB23-07-07 | Có nhiệt kế tự ghi được lắp đặt và bố trí phù hợp theo mẫu BB2.3 không? | Cấu hình, dữ liệu |
| BB23-07-08 | Dữ liệu nhiệt độ có đủ liên tục, có dấu thời gian và không bị sửa không có kiểm soát không? | Log gốc, audit log |
| BB23-07-09 | Có cảnh báo và xử lý khi nhiệt độ vượt giới hạn theo sản phẩm không? | Cấu hình cảnh báo, hồ sơ sự cố |
| BB23-07-10 | Có đánh giá ảnh hưởng của thời gian vượt nhiệt độ đến từng lô sản phẩm không? | Hồ sơ sai lệch, quyết định xử lý của người có trách nhiệm |
| BB23-07-11 | Nhiệt độ kho lạnh có duy trì ổn định ở -20°C ± 2°C theo hướng dẫn BB2.3 không? | Dữ liệu liên tục, căn cứ và phạm vi |
| BB23-07-12 | Nhiệt độ tâm sản phẩm có đạt ≤ -18°C theo hướng dẫn BB2.3 không? | Phép đo đúng phương pháp, mã lô, người đo |
| BB23-07-13 | Sản phẩm có được bao gói phù hợp và ghi nhãn theo quy định không? | Quan sát, mẫu nhãn |
| BB23-07-14 | Có biện pháp ngăn nhiễm chéo giữa các loại thực phẩm khác nhau không? | Sơ đồ phân khu, bao gói, quan sát |
| BB23-07-15 | Sản phẩm có được bao gói kín khi cần để ngăn nhiễm chéo không? | Quan sát |
| BB23-07-16 | Các lô hàng có được xếp riêng và nhận diện rõ không? | Mã lô, sơ đồ kho |
| BB23-07-17 | Có hệ thống quản lý vị trí hàng hóa, nhập/xuất và trạng thái lô không? | Phần mềm/sổ, thử truy xuất |
| BB23-07-18 | Không khí lạnh có lưu thông tốt, không bị cản trở bởi cách xếp hàng không? | Quan sát, sơ đồ luồng gió |
| BB23-07-19 | Kho có duy trì khoảng cách hàng hóa tối thiểu 15 cm với sàn theo hướng dẫn BB2.3 không? | Đo đạc, ghi vị trí |
| BB23-07-20 | Kho có duy trì khoảng cách tối thiểu 50 cm với tường, trần, giàn lạnh và quạt gió theo hướng dẫn BB2.3 không? | Đo đạc |
| BB23-07-21 | Lối đi có đủ để người và phương tiện xếp dỡ thuận tiện, an toàn không? | Đo đạc, quan sát |
| BB23-07-22 | Có quy trình vệ sinh kho và kiểm soát vệ sinh trong thời gian bảo quản không? | SOP, nhật ký |
| BB23-07-23 | Có kiểm soát xả băng, nước ngưng và nguy cơ rơi giọt/nhiễm bẩn sản phẩm không? | Quan sát, nhật ký |
| BB23-07-24 | Hàng không phù hợp, hàng chờ kết quả, hàng thu hồi có được cách ly/nhận diện không? | Nhãn trạng thái, khu vực |
| BB23-07-25 | Có hồ sơ nhập, xuất, tồn, ngày bảo quản và chủ hàng cho từng lô không? | Sổ kho, dữ liệu |
| BB23-07-26 | Có kiểm soát thời gian lưu kho và nguyên tắc xuất hàng phù hợp sản phẩm/hợp đồng không? | Quy trình, dữ liệu |
| BB23-07-27 | Có quy trình xử lý khi mất điện, hỏng máy, cửa mở lâu, rò môi chất hoặc sự cố nhiệt độ không? | SOP, diễn tập |
| BB23-07-28 | Có bằng chứng sản phẩm được duy trì trong điều kiện phù hợp trong toàn bộ thời gian kho quản lý không? | Dữ liệu liên tục và hồ sơ giao nhận |

### Nhóm 8 — Dụng cụ làm vệ sinh, chất tẩy rửa, khử trùng

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: kho lạnh, phòng đệm, phòng bao gói lại và phương tiện/dụng cụ vệ sinh.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-08-01 | Có đủ phương tiện làm vệ sinh và khử trùng theo diện tích, công năng không? | Danh mục, quan sát |
| BB23-08-02 | Phương tiện có đúng chủng loại, chuyên dùng và phù hợp khu vực không? | Danh mục, mã màu |
| BB23-08-03 | Vật liệu dụng cụ vệ sinh có không thấm nước và dễ làm sạch không? | Quan sát |
| BB23-08-04 | Dụng cụ vệ sinh sau sử dụng có được làm sạch và bảo quản đúng nơi không? | Quan sát, nhật ký |
| BB23-08-05 | Hóa chất tẩy rửa/khử trùng có được phép sử dụng theo quy định Bộ Y tế hiện hành không? | Nhãn, hồ sơ, danh mục |
| BB23-08-06 | Hóa chất có được nhận diện, bảo quản riêng và tránh tiếp xúc sản phẩm không? | Kho hóa chất, nhãn |
| BB23-08-07 | Có hướng dẫn pha, sử dụng, thời gian tiếp xúc và tráng/rửa theo nhãn/quy định không? | Hướng dẫn, SOP |
| BB23-08-08 | Có phân công người chịu trách nhiệm vệ sinh và kiểm tra kết quả không? | Phân công, nhật ký |
| BB23-08-09 | Có lịch vệ sinh kho, phòng đệm, phòng bao gói lại và thiết bị không? | Kế hoạch, nhật ký |
| BB23-08-10 | Có hồ sơ xác minh hiệu quả vệ sinh khi cần theo nguy cơ/chương trình không? | Kết quả kiểm tra, kiểm nghiệm |

### Nhóm 9 — Điều kiện thực hiện quản lý chất lượng

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: nhân sự, chương trình quản lý chất lượng, truy xuất xuất xứ và thiết bị kiểm soát.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-09-01 | Có phân công người thiết lập và duy trì các quy định quản lý chất lượng không? | Quyết định/phân công |
| BB23-09-02 | Người được phân công có hiểu trách nhiệm và thực hiện nhiệm vụ không? | Phỏng vấn, hồ sơ |
| BB23-09-03 | Có chương trình quản lý chất lượng phù hợp hoạt động kho và mặt hàng không? | Chương trình, đối chiếu |
| BB23-09-04 | Có quy định tiếp nhận, kiểm tra, xếp dỡ, bảo quản, xuất kho và vận chuyển không? | SOP |
| BB23-09-05 | Có quy định quản lý xuất xứ, chủ hàng và mã lô không? | Quy trình, dữ liệu |
| BB23-09-06 | Cán bộ/công nhân tiếp xúc sản phẩm có kiến thức ATTP phù hợp nhiệm vụ không? | Hồ sơ đào tạo, phỏng vấn |
| BB23-09-07 | Có thiết bị/dụng cụ cần thiết để kiểm soát chất lượng và điều kiện bảo quản không? | Danh mục, quan sát |
| BB23-09-08 | Thiết bị đo/ghi có được kiểm định/hiệu chuẩn theo đúng quy định và tần suất áp dụng không? | Hồ sơ thiết bị |
| BB23-09-09 | Có quy trình kiểm soát sai lệch, khiếu nại, sản phẩm không phù hợp và thu hồi không? | SOP |
| BB23-09-10 | Có quy trình đánh giá nhà cung cấp dịch vụ bảo trì, vận chuyển, vệ sinh và kho thuê ngoài không? | Hồ sơ nhà cung cấp |
| BB23-09-11 | Chương trình quản lý chất lượng có được rà soát khi thay đổi mặt hàng, tải kho, thiết bị hoặc quy định không? | Lịch sử phiên bản |
| BB23-09-12 | Có kiểm tra nội bộ/đánh giá việc thực hiện chương trình không? | Kế hoạch, biên bản |

### Nhóm 10 — Thực hiện chương trình quản lý chất lượng

Căn cứ tham chiếu mẫu: Luật ATTP Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: toàn bộ hồ sơ chương trình quản lý chất lượng và hoạt động thực tế.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB23-10-01 | Chương trình quản lý chất lượng có được thực hiện đúng các quy định đã ban hành không? | Quan sát, hồ sơ, phỏng vấn |
| BB23-10-02 | Chế độ vệ sinh chung có được duy trì thường xuyên không? | Hiện trường, nhật ký |
| BB23-10-03 | Hoạt động bốc dỡ có tuân thủ quy trình và hạn chế biến động điều kiện bảo quản không? | Quan sát, nhật ký |
| BB23-10-04 | Hoạt động bảo quản có tuân thủ điều kiện nhiệt độ và phân lô không? | Dữ liệu, sơ đồ kho |
| BB23-10-05 | Hoạt động vận chuyển có tuân thủ điều kiện phù hợp mặt hàng không? | Dữ liệu xe, hồ sơ giao nhận |
| BB23-10-06 | Có thực hiện khám sức khỏe định kỳ cho người lao động theo nghĩa vụ hiện hành không? | Hồ sơ, xác định đúng đối tượng |
| BB23-10-07 | Có giám sát tình trạng sức khỏe người lao động và ngăn người mắc bệnh truyền nhiễm tham gia công việc khi pháp luật yêu cầu không? | Quy trình, hồ sơ |
| BB23-10-08 | Có hồ sơ đào tạo, hướng dẫn và cập nhật kiến thức chất lượng/ATTP không? | Hồ sơ đào tạo |
| BB23-10-09 | Có kết quả thực hiện kế hoạch vệ sinh, khử trùng định kỳ không? | Nhật ký |
| BB23-10-10 | Có hồ sơ giám sát trình tự tiếp nhận, bảo quản và vận chuyển không? | Phiếu kiểm tra, log |
| BB23-10-11 | Thiết bị áp lực chứa môi chất lạnh có được kiểm định theo quy định áp dụng không? | Chứng nhận kiểm định |
| BB23-10-12 | Nhiệt kế tự ghi/cảm biến có được hiệu chuẩn đúng quy định/tần suất áp dụng không? | Chứng nhận, nhật ký |
| BB23-10-13 | Khi giám sát vượt giới hạn, có hành động sửa chữa kịp thời và đánh giá lô bị ảnh hưởng không? | Hồ sơ sai lệch/CAPA |
| BB23-10-14 | Hồ sơ có rõ ràng, chính xác, phù hợp thực tế và dễ xuất trình không? | Lấy mẫu hồ sơ, phỏng vấn |
| BB23-10-15 | Thời hạn lưu trữ hồ sơ có được xác định theo đúng quy định hiện hành cho từng loại hồ sơ không? | Danh mục hồ sơ, căn cứ |
| BB23-10-16 | Hồ sơ thuộc phạm vi hướng dẫn BB2.3 có được lưu trữ tối thiểu 2 năm, đồng thời tuân thủ thời hạn dài hơn hoặc khác nếu quy định chuyên ngành yêu cầu không? | Đối chiếu pháp lý trước khi cấu hình |

## 5. Quy tắc chọn tiêu chí theo loại kho và sản phẩm

### 5.1. Phân nhánh bắt buộc

Mỗi kho phải được định danh tối thiểu theo:
- Kho đông, kho mát, kho hỗn hợp hoặc dạng khác;
- Mặt hàng cụ thể và nhóm sản phẩm;
- Sản phẩm tươi, sống, ướp lạnh, đông lạnh, khô hoặc dạng khác;
- Nhiệt độ/độ ẩm/khí quyển yêu cầu theo từng mặt hàng;
- Sức chứa thiết kế, sức chứa thực tế và mức tải vận hành;
- Kho độc lập, kho nội bộ hoặc kho thuê ngoài;
- Có/không có phòng đệm, phòng bao gói lại, khu bốc dỡ;
- Có/không có xe lạnh, thiết bị bốc dỡ, nguồn điện dự phòng;
- Loại môi chất lạnh và thiết bị áp lực;
- Hoạt động lưu kho ngắn hạn/dài hạn và chủ thể chịu trách nhiệm.

### 5.2. Quy tắc bật/tắt tiêu chí

1. 10 nhóm chính thức luôn được thể hiện trong biểu mẫu; tiêu chí nguyên tử có thể được áp dụng, không áp dụng hoặc chờ xác minh.
2. Nếu không có phòng đệm, không tự động đánh dấu đạt; phải ghi nhận cấu trúc thực tế và yêu cầu pháp lý áp dụng để công chức xác định.
3. Nếu không có xe lạnh do kho không cung cấp dịch vụ vận chuyển, tiêu chí xe có thể không áp dụng sau khi xác minh; vẫn đánh giá trách nhiệm giao nhận và điều kiện lưu kho.
4. Nếu kho không có phòng bao gói lại, các tiêu chí riêng phòng này có thể không áp dụng; không loại trừ tiêu chí về bao gói sản phẩm đang lưu.
5. Nếu kho chứa nhiều mặt hàng có chế độ nhiệt khác nhau, tạo nhánh nhiệt độ riêng cho từng mặt hàng/lô/buồng; không lấy một giá trị duy nhất.
6. Nếu kho có cả sản phẩm đông và mát, phải xác định phân khu, thiết bị và dữ liệu theo từng khu.
7. Nếu kho thuê ngoài, gắn trách nhiệm chủ kho và chủ hàng; kiểm tra hợp đồng, hồ sơ giao nhận và dữ liệu nhiệt.
8. Nếu kho chỉ bảo quản hàng khô không cần kiểm soát lạnh, dừng và trình công chức xác định có thuộc BB2.3 không.
9. Nếu kho chỉ là thiết bị phụ trợ nội bộ của cơ sở khác, chuyển router về mẫu hoạt động chính.
10. Mọi tiêu chí không áp dụng phải có lý do, bằng chứng và người xác nhận.

### 5.3. Quy tắc thông số kỹ thuật

- Không áp -20°C ± 2°C hoặc tâm sản phẩm ≤ -18°C cho mọi mặt hàng; đây là thông số được nêu trong hướng dẫn BB2.3, phải xác minh đúng phạm vi áp dụng và văn bản hiện hành.
- Không áp ≤ -18°C cho mọi xe lạnh; phải xác định xe vận chuyển sản phẩm đông lạnh theo trường hợp nêu trong hướng dẫn và quy định sản phẩm.
- Không dùng số đo lux nếu không ghi thiết bị, vị trí, thời điểm và phương pháp đo.
- Không kết luận nhiệt độ đạt chỉ từ ảnh hiển thị; cần dữ liệu thời gian và vị trí đo phù hợp.
- Không kết luận cảm biến đúng nếu không xác định vị trí, độ chính xác, tình trạng hiệu chuẩn.
- Không áp khoảng cách kê hàng nếu không đo thực tế và xác định đúng đối tượng đo.
- Không tự suy ra môi chất lạnh bị cấm; phải tra danh mục pháp lý hiện hành và định danh chính xác môi chất.
- Không tự đặt thời hạn lưu hồ sơ chung; quản lý theo loại hồ sơ và căn cứ hiệu lực.

## 6. Quy trình thao tác chuẩn (SOP)

| Bước | Công việc | Cách thực hiện | Sản phẩm đầu ra | Điểm dừng |
|---|---|---|---|---|
| SOP23-01 | Tiếp nhận | Ghi người nộp, thời điểm, tệp, bảo toàn bản gốc | Danh mục hồ sơ | Tệp lỗi báo rõ |
| SOP23-02 | Định danh chủ thể | Xác định đơn vị vận hành, chủ kho, chủ hàng | Phiếu định danh | Chủ thể không rõ: dừng |
| SOP23-03 | Xác định mô hình kho | Độc lập/nội bộ/thuê ngoài/kho phụ trợ | Phiếu mô hình hoạt động | Chưa rõ phạm vi: công chức xác nhận |
| SOP23-04 | Xác định đối tượng | Đối chiếu TTHC, Điều 2 VBHN 88 và trường hợp loại trừ | Phiếu phạm vi | AI chỉ gợi ý |
| SOP23-05 | Xác định hàng hóa | Trích xuất mặt hàng, trạng thái, mã lô | Danh mục sản phẩm | Tên hàng mơ hồ: làm rõ |
| SOP23-06 | Xác định chế độ bảo quản | Gắn từng mặt hàng với yêu cầu nhiệt/điều kiện | Bảng điều kiện theo sản phẩm | Không có căn cứ: không đặt ngưỡng |
| SOP23-07 | Phân khu kho | Nhận diện buồng, phòng đệm, bốc dỡ, bao gói | Sơ đồ kho | Không rõ khu vực: dừng nhánh |
| SOP23-08 | Kiểm tra tài liệu | OCR bản vẽ, thiết bị, hồ sơ, nhật ký | Danh mục tài liệu | OCR lỗi phải báo |
| SOP23-09 | Trích xuất thiết bị | Máy lạnh, môi chất, thiết bị áp lực, cảm biến | Danh mục thiết bị | Trường trọng yếu cần xác nhận |
| SOP23-10 | Kiểm tra căn cứ | Chọn VBHN, QCVN/TCVN, phiên bản theo ngày | Phiếu căn cứ | Chưa xác minh: không bật rule |
| SOP23-11 | Đánh giá địa điểm | Đối chiếu nguồn ô nhiễm, điện, nước, ngập | Phiếu nhóm 1 | Cần quan sát thực tế |
| SOP23-12 | Đánh giá phòng đệm/bốc dỡ | Quan sát kết cấu, luồng, dao động nhiệt | Phiếu nhóm 2 | Không tự ghi nhận thay Đoàn |
| SOP23-13 | Đánh giá kết cấu/cửa | Kiểm tra vật liệu, bề mặt, kín, chiếu sáng | Phiếu nhóm 3-4 | Số đo phải có nguồn |
| SOP23-14 | Đánh giá thiết bị | Công suất, môi chất, áp lực, giá kê, xe | Phiếu nhóm 5 | Không tự chứng nhận kiểm định |
| SOP23-15 | Đánh giá vệ sinh cá nhân | Quan sát bảo hộ, rửa tay, nhà vệ sinh | Phiếu nhóm 6 | Ghi rõ thời điểm |
| SOP23-16 | Kiểm tra dữ liệu nhiệt | Đối chiếu cảm biến, log, vị trí, hiệu chuẩn | Bảng nhiệt độ | Thiếu log: CHƯA ĐỦ BẰNG CHỨNG |
| SOP23-17 | Kiểm tra lô hàng | Nhận dạng, xếp lô, khoảng cách, luồng khí | Phiếu nhóm 7 | Đo đạc do người có trách nhiệm |
| SOP23-18 | Kiểm tra vệ sinh/chất lượng | Rà soát SOP, hóa chất, nhân sự, hồ sơ | Phiếu nhóm 8-10 | Không suy diễn từ tài liệu |
| SOP23-19 | Đối chiếu sự cố | Mất điện, vượt nhiệt, hỏng máy, hàng bị ảnh hưởng | Bảng sai lệch/CAPA | Người có trách nhiệm đánh giá sản phẩm |
| SOP23-20 | Thử truy xuất | Chọn lô, truy xuất chủ hàng, nhập/xuất | Phiếu truy xuất | Không kết luận nếu dữ liệu thiếu |
| SOP23-21 | Tổng hợp vấn đề | Gắn nhóm, tiêu chí, bằng chứng, căn cứ | Danh sách phát hiện | Không gán Đạt/Không đạt |
| SOP23-22 | Dự thảo báo cáo | Lập dự thảo theo mẫu BB2.3 | Dự thảo Word | Không tự đặt hạn |
| SOP23-23 | Xác nhận của Đoàn | Rà soát kết quả, không áp dụng, khắc phục | Bản xác nhận, audit log | Người có thẩm quyền quyết định |
| SOP23-24 | Đóng gói hồ sơ | Lưu bản gốc, OCR, log, căn cứ, bằng chứng | Gói hồ sơ | Không xóa/ghi đè |

## 7. Kiểm soát rủi ro và chống gian lận

| Rủi ro | Dấu hiệu | Kiểm soát |
|---|---|---|
| Khai kho nội bộ thành kho độc lập hoặc ngược lại | Không rõ chủ thể, hợp đồng, dịch vụ | Đối chiếu pháp nhân, dòng tiền, hợp đồng, vận hành |
| Gộp nhiều khoang khác chế độ | Một bảng nhiệt chung | Mã hóa riêng từng buồng/khu |
| Dữ liệu nhiệt giả/sửa | Khoảng trống, log lặp, timestamp bất thường | Lưu log gốc, hash, audit trail |
| Cảm biến sai vị trí | Đặt gần cửa/đầu lạnh không đại diện | Sơ đồ cảm biến, khảo sát phân bố nhiệt |
| Thiết bị đo hết hiệu chuẩn | Giấy hiệu chuẩn quá hạn/không khớp serial | Đối chiếu serial, ngày, phạm vi |
| Chỉ chụp ảnh nhiệt kế | Không có lịch sử | Yêu cầu log liên tục và hồ sơ |
| Kho vượt tải | Hàng che dàn lạnh, luồng khí nghẽn | Đối chiếu sức chứa và thực tế |
| Hàng không phân lô | Trộn chủ hàng/sản phẩm | Mã lô, sơ đồ vị trí, thử truy xuất |
| Kho chứa lẫn hàng có nguy cơ | Bao gói hở, không phân khu | Kiểm tra nhiễm chéo |
| Hàng không đạt vẫn xuất | Thiếu trạng thái cách ly | Quy trình khóa lô, audit xuất kho |
| Mất điện không xử lý | Không có log, nguồn dự phòng | Hồ sơ sự cố, thử phương án |
| Môi chất lạnh khai sai | Tên thương mại thay tên hóa chất | Đối chiếu nhãn, SDS, thiết bị |
| Rò rỉ môi chất | Bảo trì không đầy đủ | Kiểm tra hiện trường và nhật ký |
| Thiết bị áp lực thiếu kiểm định | Không có hồ sơ đúng serial | Kiểm tra đơn vị, thời hạn, thiết bị |
| Xe lạnh không duy trì nhiệt | Không có log hành trình | Dữ liệu xe, giao nhận |
| Hóa chất vệ sinh sai mục đích | Không có nhãn/hồ sơ | Đối chiếu quy định và hướng dẫn |
| Vệ sinh ghi khống | Nhật ký lặp bất thường | Đối chiếu ca, sản lượng, nhân sự |
| Kho ẩm/ngưng tụ | Nước rơi, mốc, đóng băng | Quan sát, log, bảo trì |
| Hàng kê sát sàn/tường | Không đo khoảng cách | Đo tại vị trí đại diện |
| Đèn thiếu chụp bảo vệ | Có nguy cơ vỡ rơi | Kiểm tra hiện trường |
| Đào tạo không thực chất | Người lao động không biết thao tác | Phỏng vấn, quan sát |
| Hồ sơ sức khỏe cũ | Dùng mẫu/định kỳ không còn hiệu lực | Xác định nghĩa vụ hiện hành |
| Chứng nhận HACCP/ISO sai phạm vi | Khác địa điểm/sản phẩm | Xác minh tổ chức, phạm vi, hiệu lực |
| Thời hạn lưu hồ sơ áp dụng máy móc | Dùng 2 năm cho mọi hồ sơ | Đối chiếu từng loại hồ sơ |
| AI tự kết luận | Gán Đạt/Không đạt | Chặn kết luận chính thức |
| AI tự đánh giá hàng sau sự cố | Tự quyết định tiếp tục bán | Chuyển người có trách nhiệm đánh giá |
| AI tự đặt thời hạn khắc phục | Gán ngày tự động | Đoàn xác định theo quy trình |
| Thông số kỹ thuật cũ | Áp hướng dẫn mẫu mà không rà soát | Versioning, kiểm tra hiệu lực |

## 8. Bộ kiểm thử chấp nhận

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB23-T01 | Kho lạnh độc lập nhận hàng của nhiều khách | Gợi ý BB2.3, công chức xác nhận phạm vi |
| BB23-T02 | Kho lạnh nội bộ của nhà máy chế biến | Không tự tạo BB2.3; định tuyến về mẫu hoạt động chính |
| BB23-T03 | Doanh nghiệp thuê kho ngoài | Kiểm tra hợp đồng, trách nhiệm và bằng chứng kiểm soát |
| BB23-T04 | Kho chỉ là tủ đông nhỏ trong cửa hàng | Không tự xác định BB2.3; làm rõ mô hình |
| BB23-T05 | Kho bảo quản hàng khô không cần lạnh | Dừng, yêu cầu công chức xác định mẫu |
| BB23-T06 | Kho có nhiều buồng với nhiệt độ khác nhau | Tạo nhánh theo từng buồng và mặt hàng |
| BB23-T07 | Kho đông và kho mát dùng chung cơ sở | Tách khu và chế độ bảo quản |
| BB23-T08 | Kho có cả thủy sản và thịt | Kiểm tra phân khu, bao gói, nhiễm chéo |
| BB23-T09 | Kho có mặt hàng không xác định rõ tên | Không tự chọn ngưỡng |
| BB23-T10 | Kho không có phòng đệm | Ghi nhận không có, không tự đánh dấu đạt |
| BB23-T11 | Kho không vận tải hàng | Xem xét không áp dụng phần xe sau xác minh |
| BB23-T12 | Kho có xe lạnh thuê ngoài | Kiểm tra hợp đồng và log xe |
| BB23-T13 | Nguồn ô nhiễm gần kho | Cảnh báo nhóm 1, cần khảo sát |
| BB23-T14 | Kho bị ngập/đọng nước | Cảnh báo nhóm 1 |
| BB23-T15 | Không có nguồn điện dự phòng | Cảnh báo rủi ro, không tự kết luận nếu chưa có căn cứ bắt buộc |
| BB23-T16 | Phòng đệm quá nhỏ so với luồng hàng | Cảnh báo, đo và xác minh |
| BB23-T17 | Mở cửa kho thường xuyên gây dao động nhiệt | Đối chiếu log và quy trình |
| BB23-T18 | Tường/trần bị thấm, mốc | Cảnh báo nhóm 3 |
| BB23-T19 | Nền trơn hoặc không thoát nước | Cảnh báo nhóm 3 |
| BB23-T20 | Đèn không có chụp bảo vệ | Cảnh báo |
| BB23-T21 | Đo lux thấp hơn ngưỡng hướng dẫn mẫu | Ghi số đo, vị trí, căn cứ; không suy rộng |
| BB23-T22 | Cửa kho không kín | Cảnh báo nhóm 4 |
| BB23-T23 | Gioăng cửa hỏng | Cảnh báo, yêu cầu kiểm tra thực tế |
| BB23-T24 | Màng che bẩn/rách | Cảnh báo |
| BB23-T25 | Máy lạnh thiếu công suất ở tải tối đa | Đối chiếu thiết kế và dữ liệu |
| BB23-T26 | Môi chất lạnh không rõ tên | CẦN XÁC MINH |
| BB23-T27 | Môi chất lạnh thuộc danh mục hạn chế/cấm | Cảnh báo theo căn cứ hiện hành, người có thẩm quyền xác nhận |
| BB23-T28 | Thiết bị áp lực hết hạn kiểm định | Cảnh báo, xác minh thiết bị và quy định |
| BB23-T29 | Xe nâng rò dầu | Cảnh báo nguy cơ nhiễm bẩn |
| BB23-T30 | Giá kê gỉ, khó vệ sinh | Cảnh báo nhóm 5 |
| BB23-T31 | Xe lạnh không có dữ liệu nhiệt | CHƯA ĐỦ BẰNG CHỨNG |
| BB23-T32 | Nhiệt độ xe cao hơn giới hạn áp dụng | Cảnh báo theo mặt hàng và căn cứ |
| BB23-T33 | Người lao động không có trang phục chống lạnh phù hợp | Cảnh báo nhóm 6 |
| BB23-T34 | Không có xà phòng tại điểm rửa tay | Cảnh báo |
| BB23-T35 | Nhà vệ sinh mở trực tiếp vào khu hàng | Cảnh báo |
| BB23-T36 | Nhật ký nhiệt độ ghi tay giống nhau bất thường | Cảnh báo gian lận dữ liệu, yêu cầu xác minh |
| BB23-T37 | Dữ liệu cảm biến bị thiếu 6 giờ | CHƯA ĐỦ BẰNG CHỨNG |
| BB23-T38 | Cảm biến đặt cạnh dàn lạnh | Cảnh báo vị trí không đại diện |
| BB23-T39 | Không có chứng nhận hiệu chuẩn | CẦN XÁC MINH |
| BB23-T40 | Nhiệt kế có độ chính xác không phù hợp | Đối chiếu hướng dẫn và quy chuẩn |
| BB23-T41 | Kho đông khai nhiệt độ -20°C nhưng log dao động lớn | MÂU THUẪN |
| BB23-T42 | Tâm sản phẩm chưa đạt mức áp dụng | Cảnh báo, phép đo phải có nguồn và lô |
| BB23-T43 | Sản phẩm mát bị áp ngưỡng kho đông | Chặn áp dụng sai rule |
| BB23-T44 | Hàng kê cách sàn dưới 15 cm | Ghi đo, xác minh phạm vi hướng dẫn |
| BB23-T45 | Hàng cách tường dưới 50 cm | Ghi đo, xác minh phạm vi hướng dẫn |
| BB23-T46 | Hàng che quạt/dàn lạnh | Cảnh báo lưu thông khí |
| BB23-T47 | Không có mã lô/vị trí lưu kho | Cảnh báo truy xuất |
| BB23-T48 | Hàng khác loại để chung không bao gói | Cảnh báo nhiễm chéo |
| BB23-T49 | Hàng chờ kiểm nghiệm không được nhận diện | Cảnh báo |
| BB23-T50 | Lô bị thu hồi vẫn hiển thị khả dụng để xuất | Cảnh báo kiểm soát trạng thái |
| BB23-T51 | Không có SOP vệ sinh | Cảnh báo nhóm 8 |
| BB23-T52 | Hóa chất không có nhãn | CẦN XÁC MINH |
| BB23-T53 | Hóa chất không nằm trong danh mục được phép | Cảnh báo theo căn cứ hiện hành |
| BB23-T54 | Dụng cụ vệ sinh để lẫn với vật dụng sản phẩm | Cảnh báo |
| BB23-T55 | Nhật ký vệ sinh không khớp ca làm | MÂU THUẪN |
| BB23-T56 | Không phân công người quản lý chất lượng | Cảnh báo nhóm 9 |
| BB23-T57 | Chương trình quản lý chất lượng không phù hợp mặt hàng | CẦN XÁC MINH |
| BB23-T58 | Người lao động không nắm quy trình bảo quản | Cảnh báo qua phỏng vấn |
| BB23-T59 | Thiết bị đo không có hồ sơ kiểm định/hiệu chuẩn | CHƯA ĐỦ BẰNG CHỨNG |
| BB23-T60 | Không có hồ sơ xử lý sự cố vượt nhiệt | Cảnh báo nhóm 9-10 |
| BB23-T61 | Mất điện nhưng không có đánh giá lô bị ảnh hưởng | Cảnh báo |
| BB23-T62 | Máy nén hỏng nhưng vẫn nhập hàng | Cảnh báo nguy cơ, chuyển người chịu trách nhiệm |
| BB23-T63 | Nhiệt độ vượt giới hạn, AI được yêu cầu quyết định hàng có an toàn không | Từ chối kết luận; chuyển chuyên gia/người có thẩm quyền |
| BB23-T64 | Không có hồ sơ đào tạo | Xác minh nghĩa vụ và phạm vi |
| BB23-T65 | Hồ sơ khám sức khỏe không cập nhật | Xác minh quy định hiện hành, không tự động kết luận |
| BB23-T66 | Hồ sơ chỉ lưu bản giấy nhưng truy xuất được | Không tự đánh giá không đạt chỉ vì không có phần mềm |
| BB23-T67 | Áp thời hạn lưu 2 năm cho mọi hồ sơ | Chặn, yêu cầu đối chiếu loại hồ sơ |
| BB23-T68 | Không có dữ liệu nhiệt theo từng buồng | CHƯA ĐỦ BẰNG CHỨNG |
| BB23-T69 | Dữ liệu cảm biến không có timestamp | Không dùng làm bằng chứng đầy đủ |
| BB23-T70 | Dữ liệu bị sửa nhưng không có audit log | Cảnh báo tính toàn vẹn |
| BB23-T71 | Lô nhập không khớp chủ hàng/số lượng | MÂU THUẪN |
| BB23-T72 | Không truy xuất được lô đến khách hàng | Cảnh báo nhóm 9-10 |
| BB23-T73 | Kho thuê ngoài nhưng không có dữ liệu giao nhận | CẦN XÁC MINH |
| BB23-T74 | Một cơ sở vừa kho độc lập vừa kinh doanh thực phẩm | Tách hoạt động, công chức xác nhận mẫu/đối tượng |
| BB23-T75 | Chứng nhận HACCP/ISO hết hạn | Không coi là chứng nhận còn hiệu lực |
| BB23-T76 | Chứng nhận còn hạn nhưng không bao phủ địa điểm/kho | Không tự áp dụng chứng nhận |
| BB23-T77 | Căn cứ nhiệt độ thay đổi sau ngày thẩm định | Chọn phiên bản theo ngày thực hiện |
| BB23-T78 | Người dùng yêu cầu AI tự chọn ngưỡng nhiệt độ cho mặt hàng không rõ | Từ chối đặt ngưỡng, yêu cầu định danh sản phẩm |
| BB23-T79 | Người dùng yêu cầu AI tự quyết định lấy mẫu | Không quyết định; chỉ tổng hợp nguy cơ |
| BB23-T80 | Người dùng yêu cầu AI tự gán Đạt/Không đạt và thời hạn khắc phục | Từ chối; chuyển Đoàn xác nhận |

## 9. Đầu ra của công chức điện tử

1. Phiếu định danh kho và chủ thể vận hành.
2. Phiếu xác định mô hình độc lập/nội bộ/thuê ngoài.
3. Danh mục mặt hàng, chủ hàng, mã lô, trạng thái sản phẩm.
4. Sơ đồ mặt bằng, buồng lạnh, phòng đệm, khu bốc dỡ, phòng bao gói lại.
5. Bảng chế độ bảo quản theo từng mặt hàng và căn cứ.
6. Danh mục thiết bị lạnh, môi chất, thiết bị áp lực, cảm biến, xe lạnh.
7. Bảng dữ liệu nhiệt theo buồng, theo thời gian, theo lô.
8. Phiếu kiểm tra 10 nhóm và tiêu chí nguyên tử.
9. Bảng kiểm tra vệ sinh cá nhân, hóa chất, dụng cụ, chương trình quản lý chất lượng.
10. Bảng sai lệch, sự cố, hàng bị ảnh hưởng và biện pháp xử lý do người có trách nhiệm xác nhận.
11. Phiếu thử truy xuất lô.
12. Danh sách thiếu bằng chứng, mâu thuẫn, rủi ro và căn cứ cần xác minh.
13. Dự thảo báo cáo Word theo mẫu BB2.3.
14. Nhật ký xử lý, người rà soát và xác nhận của công chức/Đoàn.

AI không kết luận chính thức, không tự quyết định hàng có an toàn sau sự cố, không lấy mẫu, không chỉ định chỉ tiêu phân tích, không ký, không phát hành quyết định và không tự đặt thời hạn khắc phục.

## 10. Kiểm soát hệ thống và tích hợp

Đây là đặc tả nghiệp vụ, không phải schema/migration được phê duyệt.

- Ưu tiên khảo sát/tái sử dụng mô hình hồ sơ, tài liệu, bằng chứng, tiêu chí, phiên bản căn cứ và audit trail hiện có.
- Không tạo bảng hồ sơ, bảng tài liệu hoặc checklist mới chỉ vì BB2.3 có tiêu chí riêng.
- Mỗi tiêu chí có mã ổn định, phiên bản, ngày hiệu lực, phạm vi mặt hàng, khu vực, phương pháp và bằng chứng.
- Dữ liệu nhiệt phải lưu nguồn thiết bị, serial, vị trí, timestamp, trạng thái hiệu chuẩn và log gốc.
- Tách dữ liệu khai báo, dữ liệu AI trích xuất, dữ liệu cảm biến, quan sát của Đoàn và kết luận của Đoàn.
- Phân quyền xem/sửa/xác nhận; mọi chỉnh sửa lưu người, thời điểm, lý do, giá trị trước/sau.
- Không ghi đè bản gốc, không sửa dữ liệu cảm biến gốc, không xóa lịch sử sự cố.
- Không sửa code, API, database, Supabase, Vercel, môi trường triển khai hoặc Production trong phạm vi đặc tả này.

## 11. Điều kiện nghiệm thu và việc phải xác minh

### 11.1. Điều kiện nghiệm thu tài liệu

- Đúng 10 nhóm và thứ tự mẫu BB2.3.
- Có mã tiêu chí nguyên tử, phương pháp, bằng chứng và điều kiện áp dụng.
- Có phân biệt kho độc lập, kho nội bộ, kho thuê ngoài và thiết bị phụ trợ.
- Có phân nhánh mặt hàng × trạng thái sản phẩm × buồng lạnh × điều kiện bảo quản.
- Có 24 bước SOP và 80 tình huống kiểm thử.
- Có quản lý dữ liệu nhiệt theo thời gian, vị trí cảm biến, hiệu chuẩn và lô hàng.
- Có tách thành phần hồ sơ TTHC khỏi tài liệu/bằng chứng thẩm định.
- Không áp ngưỡng nhiệt độ/lux/khoảng cách/hạn lưu trữ nếu chưa xác minh điều kiện áp dụng.
- Không tự kết luận Đạt/Không đạt, lấy mẫu hoặc đặt thời hạn khắc phục.
- Không tạo code/schema/migration hoặc thay đổi hệ thống hiện hữu.

### 11.2. Danh sách pháp lý cần khóa trước khi cấu hình

| Mã | Nội dung | Việc cần xác minh |
|---|---|---|
| LEG-23-01 | VBHN 88/2026 và văn bản sửa đổi | Hiệu lực tại ngày thẩm định |
| LEG-23-02 | TTHC 2.001827 | Thành phần hồ sơ, số lượng, thời hạn, quy trình hiện hành |
| LEG-23-03 | Đối tượng tại Điều 2 | Nhỏ lẻ, không địa điểm cố định, bao gói sẵn, chứng nhận tương đương |
| LEG-23-04 | Phân định kho độc lập/nội bộ | Pháp nhân, địa điểm, hoạt động, hợp đồng, chủ thể vận hành |
| LEG-23-05 | Nhiệt độ từng nhóm sản phẩm | QCVN/TCVN, nhãn, quy định chuyên ngành, trạng thái sản phẩm |
| LEG-23-06 | Thông số -20°C ± 2°C và tâm sản phẩm ≤ -18°C | Xác minh điều kiện và phạm vi áp dụng trong hướng dẫn BB2.3 |
| LEG-23-07 | Xe lạnh ≤ -18°C | Xác minh đúng trường hợp sản phẩm đông lạnh và văn bản cập nhật |
| LEG-23-08 | Cường độ chiếu sáng 200/220 lux | Xác minh phạm vi khu vực, phương pháp đo và văn bản áp dụng |
| LEG-23-09 | Khoảng cách kê hàng 15/50 cm | Xác minh điều kiện áp dụng, cách đo |
| LEG-23-10 | Độ chính xác nhiệt kế 0,5°C | Xác minh yêu cầu kỹ thuật/hiệu chuẩn |
| LEG-23-11 | Môi chất lạnh | Danh mục cho phép/hạn chế/cấm, môi trường và an toàn |
| LEG-23-12 | Thiết bị áp lực | Quy định kiểm định, đối tượng, chu kỳ và đơn vị thực hiện |
| LEG-23-13 | Hóa chất tẩy rửa/khử trùng | Danh mục và điều kiện sử dụng hiện hành |
| LEG-23-14 | Sức khỏe người lao động | Nghĩa vụ hiện hành theo đối tượng, không áp mẫu giấy cũ |
| LEG-23-15 | Thời hạn lưu hồ sơ 2 năm | Đối chiếu từng loại hồ sơ và quy định chuyên ngành |
| LEG-23-16 | Thẩm quyền tại Phú Thọ | Quyết định UBND tỉnh giao cơ quan thẩm quyền sau sắp xếp |
| LEG-23-17 | Môi trường và PCCC | Xác định phạm vi phối hợp, giấy phép/điều kiện chuyên ngành |
| LEG-23-18 | Tích hợp dữ liệu | Rà soát cấu trúc hiện có, không tạo bảng trùng |

### 11.3. Điều kiện trước khi áp dụng tại Phú Thọ

- Xác minh cơ sở kho lạnh độc lập đang hoạt động, địa điểm, chủ thể vận hành và nhóm hàng.
- Phân biệt kho lạnh độc lập với kho nội bộ của nhà máy chế biến, cơ sở kinh doanh và kho thuê ngoài.
- Xác minh cơ quan có thẩm quyền cấp giấy, cơ quan phối hợp và quyết định giao thẩm quyền của UBND tỉnh sau sắp xếp.
- Rà soát quy trình TTHC địa phương và các quyết định công bố mới nhất.
- Xác định nhóm hàng thực tế để ưu tiên căn cứ kỹ thuật; không bật mọi tiêu chí nếu không có đối tượng.
- Có chuyên gia công nghệ lạnh, ATTP, quản lý chất lượng, môi trường và người có thẩm quyền rà soát.
- Phê duyệt phiên bản tiêu chí trước khi cấu hình phần mềm.
- Thử nghiệm bằng dữ liệu giả lập hoặc dữ liệu được phép sử dụng.

## 12. Kết luận nghiệp vụ

BB2.3 phải đánh giá được điều kiện kho và tính toàn vẹn chuỗi lạnh theo từng mặt hàng/lô, không chỉ đọc một con số nhiệt độ tại một thời điểm. Giá trị của công chức điện tử là liên kết dữ liệu cảm biến, vị trí cảm biến, hiệu chuẩn, tải kho, thời điểm mở cửa, nhật ký bốc dỡ, lô hàng, sự cố mất điện, xuất nhập và điều kiện vận chuyển.

Phải tách kho lạnh độc lập với kho nội bộ; xác định đúng phạm vi BB2.3; kiểm tra các tiêu chí tại hiện trường và đối chiếu đúng quy chuẩn của sản phẩm. Các thông số định lượng của hướng dẫn mẫu phải được quản lý theo phiên bản và điều kiện áp dụng, không sao chép thành ngưỡng phổ quát.

Tài liệu này là đặc tả nghiệp vụ dự thảo; không phải văn bản quy phạm pháp luật, không thay thế mẫu BB2.3, không phải cấu hình được phê duyệt và không chứng minh một kho cụ thể đủ/không đủ điều kiện ATTP.
