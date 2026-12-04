# ĐẶC TẢ TIÊU CHÍ THẨM ĐỊNH CÓ THỂ LẬP TRÌNH — BB 2.2
## Cơ sở thu gom, sơ chế, chế biến thực phẩm nông, lâm, thủy sản

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày lập: 30/11/2026
- Phiên bản: 1.0-draft
- Trạng thái: Đặc tả nghiệp vụ dự thảo; chưa được phê duyệt làm cấu hình chạy thật.

## 1. Mục đích và phạm vi

### 1.1. Phạm vi mẫu

Mẫu BB2.2 tại Phụ lục II Thông tư 17/2024/TT-BNNPTNT dùng để thẩm định, đánh giá, phân loại điều kiện bảo đảm ATTP đối với **cơ sở thu gom, sơ chế, chế biến thực phẩm nông, lâm, thủy sản**.

Mẫu có 10 nhóm chỉ tiêu chính thức:
1. Địa điểm sản xuất.
2. Kết cấu nhà xưởng, bố trí sản xuất.
3. Trang thiết bị sản xuất.
4. Vệ sinh nhà xưởng, trang thiết bị.
5. Người trực tiếp sản xuất, vệ sinh công nhân.
6. Nguyên liệu và các yếu tố đầu vào sản xuất thực phẩm.
7. Phòng, chống động vật gây hại và xử lý chất thải, nước thải.
8. Bao gói, ghi nhãn, bảo quản, vận chuyển.
9. Điều kiện bảo đảm ATTP và quản lý chất lượng.
10. Ghi chép và truy xuất nguồn gốc.

### 1.2. Không phân loại cơ sở chỉ bằng tên ngành hàng

Một cơ sở có thể thực hiện nhiều công đoạn và nhiều nhóm sản phẩm tại cùng địa điểm. Hệ thống phải nhận diện tối thiểu:
- Sản phẩm/nhóm sản phẩm: rau, củ, quả; ngũ cốc; hạt; sản phẩm chăn nuôi; thịt; trứng; sữa; thủy sản; lâm sản dùng làm thực phẩm; sản phẩm hỗn hợp; nhóm khác.
- Hoạt động: thu gom; phân loại; làm sạch; rửa; cắt/gọt; bóc vỏ; tách; lọc; làm ráo; làm mát; cấp đông; sấy; lên men; ướp muối; hun khói; nghiền; xay; phối trộn; gia nhiệt; nấu; chiết rót; đóng gói; bảo quản; vận chuyển.
- Trạng thái sản phẩm: sống/tươi; sơ chế; ăn liền; đã xử lý nhiệt; đông lạnh; khô; lên men; bao gói sẵn; chưa bao gói.
- Mức độ xử lý: không làm thay đổi bản chất sản phẩm; xử lý vật lý; xử lý nhiệt; xử lý hóa học; lên men/biến đổi sinh học; phối trộn nhiều nguyên liệu.
- Quy mô, dây chuyền, công suất, số ca, thời gian hoạt động và mùa vụ.
- Hoạt động thuê ngoài: kho lạnh, vận chuyển, đóng gói, xử lý nước thải, kiểm nghiệm.

### 1.3. Ranh giới với mẫu khác

- **BB1.1/BB1.2/BB1.3:** sản xuất ban đầu tại vùng trồng, trang trại, vùng nuôi. Nếu chủ thể chỉ thu hoạch/sơ chế gắn trực tiếp với hoạt động sản xuất ban đầu thì phải phân tích đúng phạm vi, không tự động chuyển sang BB2.2.
- **BB2.1:** giết mổ động vật tập trung. Cơ sở giết mổ không tự động chuyển thành BB2.2 chỉ vì có pha lóc/sơ chế phụ trợ; phải xác định hoạt động chính, phạm vi pháp lý và biểu mẫu áp dụng.
- **BB2.3:** kho lạnh bảo quản độc lập. Kho lạnh là công đoạn nội bộ của cơ sở BB2.2 không tự động trở thành một cơ sở BB2.3 riêng; ngược lại kho lạnh kinh doanh độc lập cần đánh giá loại hình riêng.
- **BB2.5:** cơ sở kinh doanh thực phẩm. Cửa hàng chỉ bán hàng, không thực hiện thu gom/sơ chế/chế biến thuộc phạm vi BB2.2.
- **BB1.6:** cơ sở sản xuất nước đá. Việc sử dụng nước đá làm đầu vào không biến cơ sở sơ chế thành cơ sở sản xuất nước đá.
- **BB1.5/BB1.4:** cảng cá/tàu cá. Thu gom, sơ chế thủy sản tại cảng hoặc trên tàu phải phân định địa điểm, chủ thể, hoạt động và phạm vi quản lý.

Nếu một cơ sở có nhiều hoạt động thuộc nhiều mẫu, hệ thống lập phiếu phân loại nhiều hoạt động, trình công chức xác nhận; không tự áp một mẫu duy nhất hoặc tạo nhiều hồ sơ trùng lặp.

### 1.4. Loại trừ và điều kiện dừng

Phải rà soát Điều 2 VBHN 88/2026/VBHN-TT-BNNMT và quy định hiện hành về đối tượng không thuộc diện cấp Giấy chứng nhận, bao gồm các trường hợp sản xuất ban đầu nhỏ lẻ, sơ chế nhỏ lẻ, kinh doanh nhỏ lẻ, kinh doanh thực phẩm bao gói sẵn, cơ sở không có địa điểm cố định và cơ sở có chứng nhận hệ thống quản lý ATTP tương đương còn hiệu lực theo điều kiện luật định.

Không suy ra được loại trừ chỉ từ tên doanh nghiệp hoặc lời khai. Phải xác minh quy mô, địa điểm, hoạt động, sản phẩm, chứng nhận, phạm vi chứng nhận và hiệu lực. Không thuộc diện cấp Giấy chứng nhận không đồng nghĩa miễn nghĩa vụ ATTP hoặc miễn kiểm tra.

## 2. Căn cứ pháp lý và nguyên tắc phiên bản

### 2.1. Căn cứ chính

1. Luật An toàn thực phẩm số 55/2010/QH12 và văn bản sửa đổi, bổ sung còn hiệu lực.
2. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.2 và hướng dẫn thẩm định, phân loại.
   - Công báo Chính phủ: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52995?format=pdf
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026 và văn bản sửa đổi, bổ sung có hiệu lực sau ngày hợp nhất.
   - https://vanban.chinhphu.vn/?docid=219564&pageid=27160
4. Thông tư 22/2026/TT-BNNMT và Quyết định 1908/QĐ-BNNMT ngày 25/05/2026 về thủ tục hành chính liên quan; khi cấu hình thành phần hồ sơ phải dùng đúng phiên bản TTHC hiện hành, không lấy mọi trường trong biểu mẫu BB2.2 cũ thành thành phần hồ sơ nộp.
   - https://qldd.mae.gov.vn/noidung/Lists/VBQPPL/Attachments/207/22-2026-TT-BNNMT.pdf
5. Các QCVN/TCVN và văn bản chuyên ngành tương ứng với từng nhóm sản phẩm, công đoạn, mục đích sử dụng, điều kiện bảo quản, nước, nước đá, phụ gia, chất hỗ trợ chế biến, bao bì, ghi nhãn, truy xuất và môi trường.
6. Nếu cơ sở đăng ký xuất khẩu, quy định thị trường nhập khẩu chỉ được đưa vào phạm vi đánh giá khi có căn cứ xác định cơ sở đã đăng ký xuất khẩu vào thị trường đó và đúng phạm vi sản phẩm/địa điểm.

### 2.2. Nguyên tắc áp dụng

- Mẫu BB2.2 có 10 nhóm chính thức. Giữ nguyên tên, thứ tự, cấu trúc tổng hợp và phần phân loại trong báo cáo.
- Tiêu chí nguyên tử trong tài liệu này là phân rã nghiệp vụ, không phải sửa đổi mẫu chính thức.
- Mỗi yêu cầu kỹ thuật phải có căn cứ, phạm vi, điều kiện áp dụng, đơn vị đo, phương pháp đánh giá và phiên bản hiệu lực.
- Không đặt một ngưỡng nhiệt độ, vi sinh, hóa học, kim loại nặng, pH, thời hạn lưu hồ sơ hoặc giới hạn phụ gia áp dụng cho mọi sản phẩm.
- Phân biệt quy định bắt buộc với hướng dẫn kỹ thuật, tiêu chuẩn tự nguyện, chương trình quản lý do cơ sở tự lựa chọn và yêu cầu hợp đồng.
- HACCP, ISO 22000 và chương trình quản lý tiên tiến được khuyến khích trong hướng dẫn BB2.2; không tự coi việc thiếu chứng nhận tự nguyện là vi phạm nếu không có căn cứ bắt buộc riêng.
- Mẫu BB2.2 yêu cầu Đoàn đánh giá Đạt/Không đạt từng nhóm, giải thích điểm không phù hợp, xem xét khả năng khắc phục và thẩm tra báo cáo khắc phục khi thuộc trường hợp áp dụng. AI không tự phân loại, không tự đặt thời hạn khắc phục.

### 2.3. Thành phần hồ sơ TTHC và tài liệu thẩm định

Phải tách ba lớp:
1. Thành phần hồ sơ người nộp phải nộp theo TTHC đang có hiệu lực.
2. Hồ sơ/tài liệu cơ sở phải lưu giữ, xuất trình khi thẩm định.
3. Bằng chứng thực tế do Đoàn/công chức ghi nhận tại cơ sở.

Giấy đăng ký kinh doanh, giấy sức khỏe, tập huấn, quy trình, hồ sơ nguồn nguyên liệu, kết quả kiểm nghiệm hoặc chứng nhận hệ thống quản lý không được mặc định đều là thành phần hồ sơ nộp ban đầu. Phải kiểm tra danh mục TTHC hiện hành trước khi tạo yêu cầu bổ sung.

## 3. Mô hình định danh cơ sở và dữ liệu đầu vào

### 3.1. Thông tin định danh

| Trường | Nội dung | Nguồn/bằng chứng |
|---|---|---|
| facility_name | Tên cơ sở | Hồ sơ pháp lý |
| operator | Chủ thể vận hành | Hồ sơ pháp lý |
| business_registration_no | Mã số đăng ký kinh doanh | Giấy tờ pháp lý |
| facility_address | Địa chỉ cụ thể | Hồ sơ và xác minh thực tế |
| facility_scope | Phạm vi cơ sở/nhà xưởng/khu vực | Sơ đồ, kiểm tra thực tế |
| product_groups | Nhóm sản phẩm | Danh mục sản phẩm, hồ sơ |
| products | Tên sản phẩm cụ thể | Nhãn, công bố, hồ sơ |
| process_steps | Công đoạn thực hiện | Sơ đồ quy trình, quan sát |
| process_technology | Công nghệ sử dụng | SOP, thông số thiết bị |
| raw_materials | Nguyên liệu chính/phụ | Công thức, hồ sơ nhập |
| additives | Phụ gia/chất hỗ trợ chế biến | Nhãn, hồ sơ, công thức |
| water_sources | Nguồn nước | Sơ đồ, hợp đồng, hồ sơ |
| ice_sources | Nguồn nước đá | Nhà cung cấp, hồ sơ |
| packaging_types | Bao bì/vật liệu tiếp xúc | Hồ sơ nhà cung cấp |
| storage_conditions | Điều kiện bảo quản | Nhãn, quy trình, thiết bị |
| transport_modes | Phương tiện vận chuyển | Hồ sơ, hợp đồng |
| shifts_capacity | Ca và công suất | Nhật ký, hồ sơ thiết bị |
| outsourced_steps | Công đoạn thuê ngoài | Hợp đồng, hồ sơ đối tác |
| export_scope | Thị trường xuất khẩu (nếu có) | Đăng ký/phê duyệt thị trường |
| assessment_date | Ngày thẩm định | Kế hoạch/biên bản |
| legal_version | Phiên bản căn cứ pháp lý | Bộ quản lý căn cứ |

### 3.2. Tài liệu có thể cần kiểm tra

Đây là danh mục nguồn bằng chứng, không mặc định là thành phần hồ sơ nộp ban đầu:
- Sơ đồ mặt bằng, sơ đồ dây chuyền, phân khu sạch/bẩn;
- Danh mục sản phẩm, mô tả sản phẩm, công thức, chỉ tiêu kỹ thuật;
- Hồ sơ nhà cung cấp, hợp đồng, hóa đơn, chứng từ, phiếu giao nhận;
- Hồ sơ nguyên liệu, nguồn gốc, kiểm dịch/VSTY đối với sản phẩm động vật khi pháp luật yêu cầu;
- Hồ sơ nước, nước đá, kết quả thử nghiệm;
- Hồ sơ phụ gia, chất bảo quản, chất hỗ trợ chế biến;
- Hồ sơ bao bì, vật liệu tiếp xúc trực tiếp với thực phẩm;
- Hồ sơ thiết bị, bảo trì, hiệu chuẩn;
- Quy trình vệ sinh, khử trùng, kiểm soát côn trùng;
- Hồ sơ người lao động và vệ sinh cá nhân theo nghĩa vụ hiện hành;
- Hồ sơ chất thải, nước thải, môi trường;
- GMP, SOP/SSOP, HACCP, ISO 22000 nếu có;
- Nhật ký sản xuất, kiểm soát công đoạn, giám sát CCP/OPRP nếu cơ sở áp dụng;
- Hồ sơ thành phẩm, nhãn, kho, vận chuyển, giao hàng;
- Hồ sơ xử lý sản phẩm không phù hợp, khiếu nại, thu hồi;
- Hồ sơ truy xuất xuôi/ngược và diễn tập truy xuất.

### 3.3. Cấu trúc bằng chứng bắt buộc

Mỗi phát hiện phải lưu:
- Mã nhóm và mã tiêu chí;
- Dữ kiện trích xuất hoặc quan sát;
- Loại bằng chứng: hồ sơ, ảnh, video, phép đo, phỏng vấn, kết quả thử nghiệm;
- Tên tài liệu, trang/mục/vị trí hoặc mã ảnh/biên bản;
- Ngày giờ, khu vực, công đoạn, lô sản phẩm;
- Người ghi nhận và người xác nhận;
- Căn cứ pháp lý/kỹ thuật và phiên bản hiệu lực;
- Độ tin cậy OCR, ảnh gốc và giá trị đã được con người xác nhận;
- Mâu thuẫn, giới hạn, nội dung chưa đủ căn cứ.

AI không được tự tạo bằng chứng quan sát, đo đạc, phỏng vấn hoặc lấy mẫu. Ảnh không có nguồn gốc, thời gian, vị trí hoặc liên kết lô chỉ được xem là tài liệu tham khảo, không phải bằng chứng duy nhất cho kết luận trọng yếu.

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

## 4. Bộ tiêu chí nguyên tử theo 10 nhóm BB2.2

Mã BB22-xx-xx là mã nghiệp vụ ổn định. Mỗi tiêu chí phải gắn điều kiện áp dụng, sản phẩm, công đoạn, căn cứ và bằng chứng.

### Nhóm 1 — Địa điểm sản xuất

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm a; Điều 20 khoản 1 điểm a; quy chuẩn kỹ thuật tương ứng (nếu có). Phạm vi: toàn bộ khu vực sản xuất và khu vực phụ trợ. Phương pháp: thẩm định thực tế, hồ sơ địa điểm và phỏng vấn.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-01-01 | Địa điểm có phù hợp với hoạt động thu gom/sơ chế/chế biến và loại sản phẩm không? | Hồ sơ pháp lý, sơ đồ và khảo sát |
| BB22-01-02 | Khu vực sản xuất có khoảng cách an toàn với nguồn gây độc hại, ô nhiễm và yếu tố gây hại không? | Bản đồ, khảo sát hiện trường |
| BB22-01-03 | Các nguồn ô nhiễm lân cận có biện pháp ngăn ngừa/kiểm soát phù hợp không? | Đánh giá đường lan truyền và biện pháp |
| BB22-01-04 | Khu vực sản xuất có bị đọng nước, ngập nước không? | Quan sát, dấu vết ngập, hồ sơ sự cố |
| BB22-01-05 | Khu phụ trợ, kho nguyên liệu, kho thành phẩm, khu rác có được bố trí tránh gây ô nhiễm khu sản xuất không? | Sơ đồ và quan sát |
| BB22-01-06 | Đường giao thông, bốc dỡ nguyên liệu và xuất thành phẩm có tạo nguy cơ nhiễm bẩn không? | Quan sát luồng di chuyển |
| BB22-01-07 | Cơ sở có kiểm soát nguy cơ bụi, khói, mùi, nước thải hoặc tác nhân từ cơ sở liền kề không? | Khảo sát, hồ sơ khiếu nại/sự cố |
| BB22-01-08 | Ranh giới khu vực sản xuất có xác định rõ để kiểm soát người, phương tiện và vật tư không? | Sơ đồ, nội quy, quan sát |

### Nhóm 2 — Kết cấu nhà xưởng, bố trí sản xuất

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm a; Điều 25 khoản 2; QCVN tương ứng. Phạm vi: toàn bộ khu vực thu gom, sơ chế, chế biến và phụ trợ.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-02-01 | Kết cấu nhà xưởng có vững chắc, phù hợp tính chất và quy mô sản xuất không? | Hồ sơ thiết kế, quan sát |
| BB22-02-02 | Diện tích từng khu vực có phù hợp công năng, công suất và tách biệt hoạt động không? | Bản vẽ, đo đạc, đối chiếu công suất |
| BB22-02-03 | Nền nhà có phẳng, nhẵn, cứng, chịu tải, chống mài mòn và dễ vệ sinh không? | Quan sát, kiểm tra bề mặt |
| BB22-02-04 | Nền có thoát nước tốt, không đọng nước và không gây trơn trượt không? | Quan sát, thử thoát nước |
| BB22-02-05 | Tường có vật liệu phù hợp, dễ làm vệ sinh, bảo trì tốt không? | Quan sát |
| BB22-02-06 | Trần/mái có bền, chắc, không dột, thấm, nứt, mốc hoặc đọng nước không? | Quan sát, hồ sơ bảo trì |
| BB22-02-07 | Trần/mái có ngăn nước mưa, bụi bẩn và dị vật rơi xuống sản phẩm không? | Quan sát |
| BB22-02-08 | Cửa ra vào/cửa sổ có bề mặt nhẵn, phẳng, thuận tiện vệ sinh không? | Quan sát |
| BB22-02-09 | Những vị trí cần thiết có lưới/cấu trúc ngăn côn trùng, động vật gây hại không? | Quan sát |
| BB22-02-10 | Nguồn sáng và cường độ chiếu sáng có đáp ứng quy chuẩn áp dụng cho khu vực/công đoạn không? | Đo tại điểm làm việc, căn cứ cụ thể |
| BB22-02-11 | Bóng đèn tại khu vực có nguy cơ rơi vỡ vào thực phẩm có che chắn an toàn không? | Quan sát |
| BB22-02-12 | Hệ thống thông gió có phù hợp yêu cầu bảo quản/sản xuất và bảo đảm thông thoáng không? | Sơ đồ, quan sát, đo khi cần |
| BB22-02-13 | Luồng nguyên liệu, bán thành phẩm, thành phẩm, chất thải và người lao động có được tổ chức hợp lý không? | Sơ đồ luồng và quan sát vận hành |
| BB22-02-14 | Các công đoạn có được bố trí theo nguyên tắc một chiều phù hợp và hạn chế nhiễm chéo không? | Sơ đồ, truy vết thao tác |
| BB22-02-15 | Khu nguyên liệu chưa xử lý có tách biệt hoặc được kiểm soát với khu thành phẩm không? | Quan sát và quy trình |
| BB22-02-16 | Khu sản phẩm sống và khu sản phẩm ăn liền/đã xử lý có được phân tách phù hợp không? | Sơ đồ và quan sát |
| BB22-02-17 | Khu vệ sinh, thay đồ, hóa chất, rác thải có bố trí không gây ô nhiễm sản phẩm không? | Quan sát |
| BB22-02-18 | Có biện pháp kiểm soát ngưng tụ hơi nước phía trên sản phẩm/bề mặt tiếp xúc không? | Quan sát tại thời điểm vận hành |
| BB22-02-19 | Có khu vực riêng cho hàng chờ kiểm tra, hàng không phù hợp và hàng bị thu hồi không? | Sơ đồ, biển báo, quan sát |
| BB22-02-20 | Có phân luồng riêng/biện pháp kiểm soát đối với khách, nhà thầu và phương tiện không? | Nội quy, sổ khách, quan sát |

### Nhóm 3 — Trang thiết bị sản xuất

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm c; QCVN tương ứng. Phạm vi: toàn bộ thiết bị, dụng cụ sử dụng trong sản xuất thực phẩm.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-03-01 | Trang thiết bị có đủ và phù hợp các công đoạn thực tế không? | Danh mục, quan sát và công suất |
| BB22-03-02 | Thiết bị có thiết kế/chế tạo phù hợp, không tạo nguy cơ nhiễm bẩn sản phẩm không? | Hồ sơ, quan sát |
| BB22-03-03 | Vật liệu tiếp xúc trực tiếp với thực phẩm có bền, không thấm nước, không độc và không ảnh hưởng chất lượng không? | Hồ sơ vật liệu, nhà cung cấp |
| BB22-03-04 | Bề mặt tiếp xúc có nhẵn, dễ vệ sinh và khử trùng không? | Quan sát |
| BB22-03-05 | Thiết bị có được bố trí thuận tiện vệ sinh, bảo trì và kiểm tra không? | Quan sát |
| BB22-03-06 | Dụng cụ chứa nguyên liệu/bán thành phẩm/thành phẩm có phù hợp và được nhận diện không? | Quan sát, mã màu/nhãn |
| BB22-03-07 | Thiết bị phân loại, rửa, cắt, gọt, nghiền, xay, lọc, ép hoặc công đoạn khác (nếu có) có phù hợp sản phẩm không? | Danh mục, SOP, quan sát |
| BB22-03-08 | Thiết bị gia nhiệt/làm nguội/sấy/lên men/cấp đông (nếu có) có kiểm soát được thông số công nghệ cần thiết không? | Thông số thiết bị, hồ sơ theo dõi |
| BB22-03-09 | Thiết bị đo/giám sát thông số trọng yếu có hoạt động và được kiểm tra/hiệu chuẩn khi cần không? | Hồ sơ thiết bị |
| BB22-03-10 | Thiết bị bảo quản/làm lạnh có công suất phù hợp với tải sản phẩm và chế độ bảo quản không? | Thiết kế, nhật ký, thử tải phù hợp |
| BB22-03-11 | Thiết bị đóng gói/chiết rót/hàn kín (nếu có) có phù hợp sản phẩm và được vệ sinh không? | Quan sát, SOP |
| BB22-03-12 | Thiết bị vận chuyển nội bộ có ngăn ngừa nhiễm chéo không? | Quan sát, quy trình |
| BB22-03-13 | Thiết bị có được bảo trì trong tình trạng tốt, không rò rỉ dầu mỡ/dị vật vào thực phẩm không? | Hồ sơ và quan sát |
| BB22-03-14 | Dụng cụ dùng cho nguyên liệu sống và thành phẩm có được phân biệt hoặc vệ sinh chuyển đổi có kiểm soát không? | Quy trình, quan sát |

### Nhóm 4 — Vệ sinh nhà xưởng, trang thiết bị

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm c, đ; QCVN tương ứng. Phạm vi: tất cả khu vực sản xuất, dụng cụ vệ sinh, hóa chất tẩy rửa và khử trùng.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-04-01 | Điều kiện ATTP của nhà xưởng có được duy trì trong hoạt động thường ngày không? | Quan sát và hồ sơ |
| BB22-04-02 | Có đủ thiết bị, dụng cụ, phương tiện rửa và khử trùng không? | Danh mục, quan sát |
| BB22-04-03 | Có nước/phương tiện sát trùng phù hợp quy trình và mục đích sử dụng không? | Hồ sơ, nhãn, quan sát |
| BB22-04-04 | Có quy trình vệ sinh nhà xưởng, thiết bị và dụng cụ không? | SOP/SSOP |
| BB22-04-05 | Quy trình có quy định khu vực, đối tượng, phương pháp, tần suất, người thực hiện và người kiểm tra không? | Rà soát SOP |
| BB22-04-06 | Chất tẩy rửa/khử trùng có nguồn gốc, nhãn và mục đích sử dụng phù hợp không? | Hồ sơ mua, nhãn, quy định hiện hành |
| BB22-04-07 | Hóa chất có được bảo quản riêng, nhận diện rõ và tránh nhiễm vào thực phẩm không? | Quan sát kho/tủ |
| BB22-04-08 | Dụng cụ vệ sinh có dấu hiệu nhận diện để phân biệt khu vực/công dụng không? | Mã màu, nhãn |
| BB22-04-09 | Dụng cụ vệ sinh có đủ số lượng, có nơi bảo quản và được sắp xếp đúng nơi không? | Quan sát |
| BB22-04-10 | Dụng cụ vệ sinh có được làm sạch sau sử dụng và bảo trì tốt không? | Quan sát, nhật ký |
| BB22-04-11 | Có nhật ký ghi nhận hoạt động vệ sinh/khử trùng theo quy trình không? | Nhật ký, lịch sản xuất |
| BB22-04-12 | Có kiểm tra xác nhận hiệu quả vệ sinh theo phương pháp phù hợp khi cần không? | Kết quả kiểm tra/kiểm nghiệm |
| BB22-04-13 | Hoạt động vệ sinh có được thực hiện sau sửa chữa/bảo trì hoặc khi có nguy cơ nhiễm bẩn không? | Hồ sơ sự cố và vệ sinh |
| BB22-04-14 | Có kiểm soát vệ sinh khi chuyển đổi sản phẩm, dị nguyên hoặc công đoạn có nguy cơ nhiễm chéo không? | Quy trình, hồ sơ chuyển đổi |

### Nhóm 5 — Người trực tiếp sản xuất, vệ sinh công nhân

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm e; QCVN tương ứng. Phải xác định đúng nghĩa vụ hiện hành với từng đối tượng lao động; không tự yêu cầu tài liệu đã bị bãi bỏ hoặc không còn bắt buộc.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-05-01 | Người trực tiếp sản xuất có được khám sức khỏe theo quy định hiện hành áp dụng không? | Hồ sơ và đối chiếu đối tượng/nghĩa vụ |
| BB22-05-02 | Người trực tiếp sản xuất có kiến thức ATTP phù hợp nhiệm vụ theo quy định hiện hành không? | Hồ sơ, phỏng vấn |
| BB22-05-03 | Công nhân có trang phục/bảo hộ phù hợp nguy cơ và công đoạn không? | Quan sát |
| BB22-05-04 | Có khu vực thay, cất giữ bảo hộ lao động không? | Quan sát |
| BB22-05-05 | Có quy định vệ sinh cá nhân và vệ sinh công nhân không? | Nội quy/SOP |
| BB22-05-06 | Có phương tiện rửa tay và xà phòng tại vị trí cần thiết trong khu sản xuất không? | Quan sát |
| BB22-05-07 | Có phương tiện khử trùng tay khi công đoạn/đánh giá nguy cơ yêu cầu không? | Quan sát, SOP |
| BB22-05-08 | Nhà vệ sinh có vị trí phù hợp, không mở trực tiếp gây ô nhiễm khu sản xuất không? | Sơ đồ, quan sát |
| BB22-05-09 | Nhà vệ sinh có đủ nước, thùng rác và vật dụng vệ sinh cần thiết không? | Quan sát |
| BB22-05-10 | Thiết bị vệ sinh công nhân có hoạt động và được bảo trì tốt không? | Quan sát, hồ sơ |
| BB22-05-11 | Công nhân có thực hiện đúng quy định vệ sinh cá nhân trong ca không? | Quan sát, phỏng vấn |
| BB22-05-12 | Có kiểm soát người có triệu chứng bệnh/nguy cơ ảnh hưởng ATTP theo quy định không? | Quy trình, hồ sơ xử lý |
| BB22-05-13 | Khách/nhà thầu vào khu sản xuất có tuân thủ quy định vệ sinh và bảo hộ không? | Nội quy, sổ khách, quan sát |

### Nhóm 6 — Nguyên liệu và các yếu tố đầu vào sản xuất thực phẩm

Căn cứ tham chiếu mẫu: Luật ATTP Điều 10 khoản 1, khoản 2 điểm a; Điều 19 khoản 1 điểm b; QCVN tương ứng. Phạm vi gồm hồ sơ nguyên liệu, khu vực chứa hóa chất/phụ gia, nguồn nước/nước đá, dụng cụ chứa và việc sử dụng thực tế.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-06-01 | Nguyên liệu đầu vào có nguồn gốc, xuất xứ xác định được không? | Hóa đơn, hợp đồng, phiếu giao nhận, mã lô |
| BB22-06-02 | Nguyên liệu có đáp ứng yêu cầu để sản xuất thực phẩm và còn hạn sử dụng khi có hạn dùng không? | Nhãn, hồ sơ, quan sát |
| BB22-06-03 | Hồ sơ nguyên liệu có nhất quán tên, loài/giống, số lượng, trọng lượng, ngày nhận và nhà cung cấp không? | Đối chiếu chéo |
| BB22-06-04 | Đối với thực phẩm tươi sống nguồn gốc động vật, có giấy tờ VSTY/kiểm dịch hoặc chứng từ phù hợp theo đúng trường hợp pháp luật thú y yêu cầu không? | Hồ sơ và xác minh đối tượng |
| BB22-06-05 | Đối với nguyên liệu nông, lâm, thủy sản khác, có tài liệu chứng minh nguồn gốc/nhà cung cấp theo nghĩa vụ áp dụng không? | Hồ sơ nhà cung cấp |
| BB22-06-06 | Nguyên liệu khi tiếp nhận có được kiểm tra tình trạng, bao gói, dấu hiệu hư hỏng và điều kiện vận chuyển không? | SOP, nhật ký, quan sát |
| BB22-06-07 | Nguyên liệu không phù hợp có được nhận diện, cách ly và ngăn sử dụng không? | Khu cách ly, hồ sơ xử lý |
| BB22-06-08 | Nguồn nước sử dụng trong sản xuất có được xác định và đáp ứng quy chuẩn theo mục đích sử dụng không? | Sơ đồ, hồ sơ nguồn, phiếu thử nghiệm |
| BB22-06-09 | Nước đá sử dụng (nếu có) có nguồn gốc và chất lượng phù hợp mục đích sử dụng không? | Nhà cung cấp, phiếu thử nghiệm khi áp dụng |
| BB22-06-10 | Nước/nước đá có được chứa đựng, vận chuyển và sử dụng tránh tái nhiễm bẩn không? | Quan sát, SOP |
| BB22-06-11 | Phụ gia thực phẩm (nếu sử dụng) có thuộc danh mục được phép, đúng đối tượng thực phẩm và đúng mục đích không? | Danh mục, nhãn, công thức |
| BB22-06-12 | Liều lượng phụ gia có được kiểm soát theo giới hạn pháp luật áp dụng cho sản phẩm cụ thể không? | Công thức, phiếu cân, hồ sơ sản xuất |
| BB22-06-13 | Chất hỗ trợ chế biến (nếu sử dụng) có đúng loại, mục đích và điều kiện sử dụng không? | Hồ sơ, nhãn, quy định |
| BB22-06-14 | Chất bảo quản (nếu sử dụng) có được nhận diện đúng bản chất pháp lý là phụ gia/chất hỗ trợ hay nhóm khác không? | Hồ sơ kỹ thuật và quy định |
| BB22-06-15 | Hóa chất, phụ gia và chất hỗ trợ có được bảo quản riêng, nhận diện và kiểm soát cấp phát không? | Kho/tủ, sổ cấp phát |
| BB22-06-16 | Có kiểm soát nguyên liệu có nguy cơ tồn dư thuốc BVTV, thuốc thú y, kim loại nặng, độc tố tự nhiên hoặc chất ô nhiễm theo sản phẩm/nguy cơ không? | Đánh giá nhà cung cấp, kết quả kiểm nghiệm khi cần |
| BB22-06-17 | Có kiểm soát dị nguyên/nguyên liệu gây dị ứng khi sản phẩm có sử dụng không? | Công thức, nhãn, SOP |
| BB22-06-18 | Có kiểm soát bao gói nguyên liệu đầu vào để tránh lẫn tạp chất, dị vật và nhiễm chéo không? | Quan sát và hồ sơ |

Không tự kết luận nguyên liệu an toàn chỉ từ hóa đơn hoặc bản cam kết. Không tự đặt giới hạn dư lượng hoặc liều phụ gia. Phải chọn đúng QCVN/TCVN/quy định Bộ Y tế theo sản phẩm và ngày sản xuất.

### Nhóm 7 — Phòng, chống động vật gây hại và xử lý chất thải, nước thải

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm c; Điều 20 khoản 1 điểm b; QCVN tương ứng. Phạm vi: khu vực sản xuất trong nhà/ngoài trời, hệ thống thoát nước, khu vực chất thải và hồ sơ kiểm soát nếu có.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-07-01 | Có biện pháp ngăn chặn và kiểm soát côn trùng/động vật gây hại phù hợp không? | Kế hoạch, sơ đồ, quan sát |
| BB22-07-02 | Thiết bị phòng chống có bền, không han gỉ và thuận tiện tháo lắp, vệ sinh, bảo dưỡng không? | Quan sát |
| BB22-07-03 | Thiết bị/biện pháp có được kiểm tra và ghi nhận hiệu quả không? | Nhật ký, hợp đồng dịch vụ |
| BB22-07-04 | Có sử dụng thuốc/động vật diệt chuột, côn trùng trong khu vực sản xuất/bảo quản thực phẩm trái hướng dẫn mẫu không? | Quan sát, phỏng vấn, hồ sơ |
| BB22-07-05 | Rãnh thoát nước có không thấm, thoát nhanh, không đọng và dễ vệ sinh không? | Quan sát, thử thoát nước |
| BB22-07-06 | Hệ thống thoát nước có ngăn dòng chảy/nguy cơ nhiễm bẩn ngược vào khu sản xuất không? | Sơ đồ và quan sát |
| BB22-07-07 | Công suất thu gom/xử lý nước thải có phù hợp lượng phát sinh và quy mô hoạt động không? | Thiết kế, hồ sơ vận hành |
| BB22-07-08 | Nước thải có được xử lý đáp ứng yêu cầu môi trường trước khi xả theo trường hợp áp dụng không? | Hồ sơ môi trường, kết quả quan trắc |
| BB22-07-09 | Điểm xả và hệ thống có thuận lợi cho giám sát/lấy mẫu khi pháp luật yêu cầu không? | Quan sát |
| BB22-07-10 | Chất thải rắn/phế liệu có được thu gom, vận chuyển, lưu giữ không gây nhiễm bẩn sản phẩm không? | Quan sát, nhật ký |
| BB22-07-11 | Khu vực/thùng chứa chất thải rắn có nắp hoặc đặt ngoài khu vực sản xuất theo hướng dẫn mẫu không? | Quan sát |
| BB22-07-12 | Chất thải có được phân loại theo tính chất, khả năng tái sử dụng và yêu cầu pháp luật không? | Sơ đồ, hợp đồng, hồ sơ |
| BB22-07-13 | Có kiểm soát phụ phẩm, phế phẩm và sản phẩm không phù hợp tránh quay trở lại dây chuyền trái phép không? | SOP, nhật ký |
| BB22-07-14 | Có hồ sơ bàn giao/thu gom/xử lý chất thải và nhà cung cấp dịch vụ (nếu thuê ngoài) không? | Hợp đồng, chứng từ |
| BB22-07-15 | Có biện pháp kiểm soát mùi, nước rỉ, côn trùng phát sinh từ khu chất thải không? | Quan sát và hồ sơ |

Không kết luận vi phạm môi trường nếu chưa xác định loại hình, công suất, giấy phép môi trường, quy chuẩn xả thải và cơ quan có thẩm quyền.

### Nhóm 8 — Bao gói, ghi nhãn, bảo quản, vận chuyển

Căn cứ tham chiếu mẫu: Luật ATTP Điều 18; Điều 10 khoản 2 điểm b, c; Điều 19 khoản 1 điểm c, đ; Điều 20 khoản 1 điểm a, c; Điều 21; QCVN tương ứng. Phạm vi: nhãn, kho bao bì, dụng cụ/vật liệu bao gói, phương tiện bảo quản/vận chuyển.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-08-01 | Vật liệu bao gói tiếp xúc trực tiếp có nguồn gốc và phù hợp yêu cầu an toàn không? | Hồ sơ nhà cung cấp, công bố phù hợp khi áp dụng |
| BB22-08-02 | Bao bì có đủ bền/chắc, bảo vệ sản phẩm khỏi lây nhiễm không? | Quan sát và thử nghiệm phù hợp |
| BB22-08-03 | Bao bì có nguy cơ thôi nhiễm chất độc hại/mùi vị lạ vào sản phẩm không? | Hồ sơ vật liệu, kiểm nghiệm khi cần |
| BB22-08-04 | Kho bao bì (nếu có) có sạch, khô, phân khu và tránh nhiễm bẩn không? | Quan sát |
| BB22-08-05 | Khu vực đóng gói có được kiểm soát để tránh lẫn dị vật/nhiễm chéo không? | Quan sát, SOP |
| BB22-08-06 | Nhãn hàng hóa bao gói sẵn có đầy đủ nội dung theo quy định hiện hành không? | Mẫu nhãn và quy định áp dụng |
| BB22-08-07 | Thông tin nhãn có khớp sản phẩm, thành phần, khối lượng, ngày sản xuất, hạn dùng và điều kiện bảo quản không? | Đối chiếu nhãn, hồ sơ lô |
| BB22-08-08 | Nhãn có thông tin truy xuất/lô phù hợp loại sản phẩm và quy định không? | Nhãn, hệ thống mã lô |
| BB22-08-09 | Sản phẩm không bao gói sẵn có biện pháp nhận diện và cung cấp thông tin theo yêu cầu áp dụng không? | Hồ sơ bán hàng, biển/nhãn |
| BB22-08-10 | Điều kiện bảo quản có phù hợp đặc tính sản phẩm và quy định/tiêu chuẩn áp dụng không? | Nhãn, hồ sơ kỹ thuật, dữ liệu nhiệt độ/độ ẩm |
| BB22-08-11 | Kho bảo quản có sạch, khô, thông thoáng hoặc kiểm soát điều kiện theo sản phẩm không? | Quan sát, nhật ký |
| BB22-08-12 | Sản phẩm được sắp xếp để tránh tiếp xúc nền/tường, nhiễm chéo và hư hỏng không? | Quan sát |
| BB22-08-13 | Có phân biệt nguyên liệu, bán thành phẩm, thành phẩm, hàng chờ kiểm nghiệm và hàng không phù hợp không? | Nhãn trạng thái, sơ đồ kho |
| BB22-08-14 | Phương tiện vận chuyển có sạch, phù hợp và không vận chuyển chung hàng gây nhiễm bẩn không? | Hồ sơ, quan sát |
| BB22-08-15 | Xe lạnh/thiết bị kiểm soát nhiệt (nếu cần) có duy trì điều kiện phù hợp với sản phẩm không? | Dữ liệu nhiệt độ, nhật ký |
| BB22-08-16 | Phương tiện, dụng cụ bốc dỡ có được vệ sinh và bảo trì không? | Nhật ký, quan sát |
| BB22-08-17 | Việc bốc xếp, vận chuyển có bảo vệ sản phẩm khỏi mưa, nắng, bụi, côn trùng và nhiễm bẩn không? | Quan sát |
| BB22-08-18 | Có hồ sơ giao nhận liên kết lô, số lượng, ngày giao và người nhận không? | Phiếu xuất, hóa đơn |

Không gán một mức nhiệt độ bảo quản chung cho mọi nhóm hàng. Nhãn phải được đánh giá theo quy định nhãn hàng hóa và quy định chuyên ngành áp dụng tại thời điểm lưu thông.

### Nhóm 9 — Điều kiện bảo đảm ATTP và quản lý chất lượng

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm đ; QCVN tương ứng. Phạm vi: toàn bộ khu vực sản xuất, thiết bị, kho, quy định vệ sinh, ghi chép và hồ sơ chương trình quản lý chất lượng nếu có.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-09-01 | Cơ sở có duy trì điều kiện bảo đảm ATTP trong quá trình hoạt động không? | Quan sát và hồ sơ |
| BB22-09-02 | Có quy định GMP phù hợp loại hình, sản phẩm và công đoạn không? | Tài liệu GMP |
| BB22-09-03 | Có SOP/SSOP cho các công đoạn vệ sinh, sản xuất và kiểm soát cần thiết không? | Tài liệu SOP/SSOP |
| BB22-09-04 | Có phân công người kiểm soát điều kiện vệ sinh và theo dõi sản xuất không? | Quyết định/phân công, phỏng vấn |
| BB22-09-05 | Người được phân công có thực hiện kiểm tra/giám sát theo nhiệm vụ không? | Nhật ký, hồ sơ |
| BB22-09-06 | Có hồ sơ ghi chép việc vệ sinh khu vực, thiết bị và dụng cụ không? | Nhật ký vệ sinh |
| BB22-09-07 | Có hồ sơ theo dõi các công đoạn, thông số và kiểm soát chất lượng theo đặc thù sản phẩm không? | Nhật ký sản xuất |
| BB22-09-08 | Có quy trình kiểm soát sản phẩm không phù hợp, hàng chờ xử lý và hàng bị thu hồi không? | SOP, hồ sơ cách ly |
| BB22-09-09 | Có biện pháp khắc phục khi phát hiện sai lệch và xác minh hiệu quả không? | Hồ sơ CAPA |
| BB22-09-10 | Có quy trình thu hồi/thông báo khi phát hiện thực phẩm không an toàn theo quy định không? | SOP, diễn tập, hồ sơ |
| BB22-09-11 | Có đánh giá mối nguy theo sản phẩm/công đoạn khi cơ sở áp dụng hệ thống HACCP hoặc tương đương không? | Phân tích mối nguy, sơ đồ |
| BB22-09-12 | Nếu cơ sở có HACCP/ISO 22000, phạm vi chứng nhận có bao phủ đúng địa điểm, sản phẩm và công đoạn không? | Chứng nhận, phạm vi, hiệu lực |
| BB22-09-13 | Có rà soát/cập nhật chương trình khi thay đổi nguyên liệu, công nghệ, thiết bị, sản phẩm hoặc quy định không? | Lịch sử phiên bản |
| BB22-09-14 | Có kiểm tra nội bộ/đánh giá nhà cung cấp hoặc hoạt động xác minh chương trình theo cam kết/quy định áp dụng không? | Kế hoạch, hồ sơ |
| BB22-09-15 | Các hồ sơ quản lý chất lượng có được lưu, kiểm soát và truy xuất khi cần không? | Danh mục, hồ sơ |

HACCP/ISO 22000 là chương trình được khuyến khích trong hướng dẫn mẫu; không được biến thành điều kiện bắt buộc cho mọi cơ sở nếu không có căn cứ riêng.

### Nhóm 10 — Ghi chép và truy xuất nguồn gốc

Căn cứ tham chiếu mẫu: Luật ATTP Điều 11 khoản 2; Điều 19 khoản 1 điểm đ; QCVN tương ứng. Phạm vi: người quản lý chất lượng, người tham gia sản xuất và hồ sơ nguồn gốc nguyên liệu/thực phẩm.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB22-10-01 | Có ghi chép theo dõi nguồn gốc nguyên liệu đầu vào không? | Sổ nhập, hóa đơn, chứng từ |
| BB22-10-02 | Hồ sơ đầu vào thể hiện ngày mua/nhận, tên nguyên liệu, người bán/nhà cung cấp và trọng lượng/số lượng không? | Kiểm tra mẫu hồ sơ |
| BB22-10-03 | Có ghi nhận tình trạng nguyên liệu khi tiếp nhận không? | Phiếu kiểm tra đầu vào |
| BB22-10-04 | Có mã lô hoặc phương thức liên kết nguyên liệu với mẻ/ca sản xuất không? | Mã lô, nhật ký |
| BB22-10-05 | Có ghi chép sử dụng nguyên liệu, phụ gia, chất hỗ trợ và vật tư theo mẻ/lô khi cần không? | Công thức, phiếu cân/cấp phát |
| BB22-10-06 | Có ghi chép biểu giám sát GMP/SOP/SSOP theo quy trình đã ban hành không? | Nhật ký |
| BB22-10-07 | Có ghi nhận kết quả kiểm tra/kiểm nghiệm và liên kết đúng lô sản phẩm không? | Phiếu thử nghiệm, mã lô |
| BB22-10-08 | Có ghi nhận biện pháp và kết quả khắc phục điểm không phù hợp không? | Hồ sơ CAPA |
| BB22-10-09 | Có hồ sơ theo dõi phân phối sản phẩm gồm ngày, tên sản phẩm, người mua và trọng lượng/số lượng không? | Phiếu xuất, hóa đơn |
| BB22-10-10 | Có thể truy xuất ngược thành phẩm về nguyên liệu, nhà cung cấp và mẻ sản xuất không? | Thử truy xuất ngược |
| BB22-10-11 | Có thể truy xuất xuôi từ lô nguyên liệu/mẻ sản xuất đến khách hàng nhận sản phẩm không? | Thử truy xuất xuôi |
| BB22-10-12 | Có quy trình xử lý khi sản phẩm có vấn đề ATTP, gồm khoanh vùng, cách ly, thông báo/thu hồi theo trường hợp áp dụng không? | SOP và hồ sơ |
| BB22-10-13 | Dữ liệu truy xuất có nhất quán giữa sổ kho, sản xuất, kiểm nghiệm và phân phối không? | Đối chiếu chéo |
| BB22-10-14 | Việc sửa đổi dữ liệu có lưu người sửa, thời điểm, lý do và giá trị trước/sau không? | Audit log |
| BB22-10-15 | Thời hạn lưu từng nhóm hồ sơ có căn cứ pháp lý cụ thể và phù hợp loại hồ sơ không? | Danh mục hồ sơ, quy định lưu trữ |

Không tự đặt thời hạn lưu chung cho mọi hồ sơ. Không tự coi một hóa đơn là đủ để chứng minh toàn bộ truy xuất. Phải thử truy xuất bằng lô thực tế và kiểm tra khả năng liên kết hai chiều.

## 5. Ma trận phân nhánh theo sản phẩm và công đoạn

### 5.1. Cây phân loại nghiệp vụ

**Tầng 1 — Xác định chủ thể/địa điểm**
- Một cơ sở, một địa điểm;
- Một doanh nghiệp, nhiều địa điểm;
- Một địa điểm có nhiều chủ thể vận hành;
- Công đoạn thuê ngoài tại địa điểm khác.

**Tầng 2 — Xác định hoạt động**
- Thu gom;
- Sơ chế;
- Chế biến;
- Kết hợp hai hoặc ba nhóm hoạt động;
- Đóng gói/bảo quản là công đoạn nội bộ hay dịch vụ độc lập.

**Tầng 3 — Xác định nhóm sản phẩm**
- Thực vật;
- Động vật trên cạn;
- Thủy sản;
- Lâm sản dùng làm thực phẩm;
- Sản phẩm hỗn hợp/đa nguyên liệu.

**Tầng 4 — Xác định công nghệ**
- Cơ học/vật lý;
- Rửa/làm sạch;
- Cắt/gọt/bóc vỏ;
- Tách/lọc/ép;
- Sấy/làm khô;
- Lên men;
- Ướp muối/hun khói;
- Gia nhiệt/nấu/chần;
- Làm mát/cấp đông;
- Phối trộn/đóng gói/chiết rót.

**Tầng 5 — Xác định trạng thái sản phẩm và điều kiện**
- Sản phẩm sống/tươi;
- Sản phẩm ăn liền;
- Sản phẩm cần bảo quản lạnh/đông;
- Sản phẩm khô;
- Sản phẩm bao gói sẵn/không bao gói;
- Sản phẩm có dị nguyên;
- Sản phẩm xuất khẩu và thị trường đã đăng ký.

### 5.2. Quy tắc chọn tiêu chí

1. 10 nhóm chính thức luôn hiển thị trong phiếu BB2.2; từng tiêu chí nguyên tử có thể áp dụng, không áp dụng hoặc chờ xác minh.
2. Tiêu chí thiết bị chỉ bật nếu có thiết bị/công đoạn tương ứng.
3. Tiêu chí nước/nước đá bật theo mục đích sử dụng và công đoạn.
4. Tiêu chí phụ gia/chất hỗ trợ bật khi có sử dụng hoặc có nguy cơ liên quan; nếu khai không sử dụng, phải xác minh công thức và thực tế.
5. Tiêu chí bao gói/ghi nhãn phân biệt sản phẩm bao gói sẵn, bao gói tại cơ sở và sản phẩm bán không bao gói.
6. Tiêu chí bảo quản phân nhánh theo đặc tính sản phẩm, yêu cầu nhãn, quy chuẩn, hướng dẫn nhà sản xuất và điều kiện đã được xác nhận.
7. Tiêu chí sản phẩm động vật yêu cầu xác định loại nguyên liệu và giấy tờ thú y/kiểm dịch đúng trường hợp luật định.
8. Tiêu chí xuất khẩu chỉ bật khi có thị trường và phạm vi đăng ký cụ thể.
9. Dịch vụ thuê ngoài không làm mất trách nhiệm kiểm soát của cơ sở; phải kiểm tra hợp đồng, năng lực nhà cung cấp và bằng chứng thực hiện.
10. Một địa điểm có nhiều quy trình có thể cần nhiều nhánh tiêu chí; không tạo nhiều kết luận hành chính tự động.

### 5.3. Điều kiện không áp dụng

- Không có công đoạn cấp đông: tiêu chí thiết bị cấp đông không áp dụng sau khi xác minh.
- Không sử dụng nước đá: tiêu chí nước đá ghi nhận không sử dụng, vẫn kiểm tra nước theo mục đích.
- Không sử dụng phụ gia/chất hỗ trợ: xác minh công thức, nhãn và thực tế; không yêu cầu tài liệu sử dụng chất không có.
- Không đóng gói sản phẩm: phần nhãn hàng hóa bao gói sẵn có thể không áp dụng; vẫn kiểm tra bảo quản/vận chuyển và thông tin truy xuất.
- Không có kho lạnh: không bật tiêu chí thiết bị kho lạnh, nhưng phải đánh giá điều kiện bảo quản thực tế khác.
- Không có vận chuyển do cơ sở tự thực hiện: kiểm tra trách nhiệm thuê ngoài và bằng chứng kiểm soát, không tự loại nhóm.
- Không xuất khẩu: không áp dụng yêu cầu riêng thị trường nhập khẩu.
- Không có sản phẩm nguồn gốc động vật: nhánh giấy tờ thú y không áp dụng.
- Mọi trường hợp không áp dụng phải có lý do, dữ kiện, bằng chứng và xác nhận công chức.

## 6. Quy trình thao tác chuẩn (SOP)

| Bước | Công việc | Cách thực hiện | Sản phẩm đầu ra | Điểm dừng |
|---|---|---|---|---|
| SOP22-01 | Tiếp nhận hồ sơ | Ghi nhận tệp, người nộp, thời điểm; bảo toàn bản gốc | Danh mục hồ sơ | Tệp lỗi báo người dùng |
| SOP22-02 | Định danh cơ sở | Xác định pháp nhân, địa điểm, chủ thể vận hành | Phiếu định danh | Thiếu địa điểm/phạm vi: dừng |
| SOP22-03 | Xác định thủ tục/đối tượng | Đối chiếu TTHC, Điều 2 VBHN 88 và loại trừ | Phiếu phạm vi | AI chỉ gợi ý, công chức xác nhận |
| SOP22-04 | Lập danh mục sản phẩm | Trích xuất nhóm hàng, sản phẩm, trạng thái, bao gói | Danh mục sản phẩm | Tên hàng mơ hồ: làm rõ |
| SOP22-05 | Lập sơ đồ công đoạn | Ghi từng công đoạn, thiết bị, điểm chuyển giao, thuê ngoài | Sơ đồ quy trình | Không rõ công đoạn: dừng nhánh |
| SOP22-06 | Chọn phiên bản căn cứ | Chọn văn bản, QCVN/TCVN theo ngày thẩm định | Phiếu căn cứ | Căn cứ chưa xác minh: không tự áp ngưỡng |
| SOP22-07 | Nhận diện tài liệu | OCR, phân loại hồ sơ, nguyên liệu, nước, hóa chất, nhãn | Danh mục tài liệu | OCR không đọc được phải báo |
| SOP22-08 | Trích xuất dữ kiện | Trích xuất nhà cung cấp, lô, số lượng, công thức, thông số | Bảng dữ kiện | Trường trọng yếu cần xác nhận |
| SOP22-09 | Đối chiếu chéo | So sánh hóa đơn, phiếu nhập, nhật ký, tồn kho, sản lượng, phiếu xuất | Bảng mâu thuẫn | Không sửa dữ liệu gốc |
| SOP22-10 | Chọn bộ tiêu chí | Áp dụng 10 nhóm và nhánh sản phẩm × công đoạn | Phiếu tiêu chí | Không tự bỏ nhóm chính thức |
| SOP22-11 | Đánh giá hồ sơ | Gắn tài liệu vào tiêu chí có thể chứng minh bằng hồ sơ | Bảng bằng chứng hồ sơ | Không kết luận điều kiện thực tế |
| SOP22-12 | Chuẩn bị thẩm định thực tế | Lập tuyến từ tiếp nhận → sản xuất → đóng gói → kho → xuất hàng → chất thải | Phiếu kiểm tra hiện trường | Không tự quyết định lấy mẫu |
| SOP22-13 | Ghi nhận hiện trường | Công chức/Đoàn nhập ảnh, phép đo, phỏng vấn, quan sát | Nhật ký bằng chứng | AI không tự tạo bằng chứng |
| SOP22-14 | Kiểm tra đầu vào | Đối chiếu nhà cung cấp, nguồn gốc, nước, đá, phụ gia | Phiếu đầu vào | Thiếu căn cứ: CẦN XÁC MINH |
| SOP22-15 | Kiểm tra vệ sinh/chất thải | Đối chiếu SOP, nhật ký và hiện trạng | Phiếu vệ sinh | Nhật ký không thay quan sát |
| SOP22-16 | Thử truy xuất | Chọn lô, truy xuất xuôi và ngược | Phiếu truy xuất | Không tự kết luận vi phạm |
| SOP22-17 | Tổng hợp vấn đề | Gắn vấn đề với nhóm, tiêu chí, bằng chứng, căn cứ | Danh sách vấn đề | Không tự gán Đạt/Không đạt |
| SOP22-18 | Lập dự thảo báo cáo | Tạo báo cáo theo mẫu và bảng bằng chứng | Dự thảo Word | Không tự đặt thời hạn |
| SOP22-19 | Công chức/Đoàn xác nhận | Rà soát, sửa, xác nhận kết quả, ý kiến và thời hạn | Bản xác nhận/audit log | Không ký thay |
| SOP22-20 | Đóng gói hồ sơ | Lưu bản gốc, OCR, căn cứ, bằng chứng và lịch sử | Gói hồ sơ | Không xóa/ghi đè bản gốc |

## 7. Kiểm soát rủi ro và chống gian lận

| Rủi ro | Dấu hiệu | Kiểm soát |
|---|---|---|
| Khai báo sai loại hình | Gọi chế biến là sơ chế hoặc ngược lại | Đối chiếu sơ đồ, thiết bị, công thức, sản phẩm |
| Bỏ sót công đoạn | Sơ đồ không có công đoạn thực tế | Quan sát dây chuyền, đối chiếu công suất |
| Nguyên liệu không rõ nguồn | Hóa đơn thiếu nhà cung cấp/lô | Đối chiếu chứng từ, không tự hợp thức |
| Trộn lô | Số lượng, ngày, mã lô không khớp | Đối chiếu phiếu nhập, kho, sản xuất, xuất |
| Nguyên liệu hư hỏng | Nhật ký đạt nhưng ảnh/biên bản khác | Lưu mâu thuẫn, yêu cầu xác minh |
| Phụ gia sai mục đích/liều | Công thức không khớp nhãn và phiếu cân | Đối chiếu quy định theo sản phẩm và hồ sơ mẻ |
| Dùng chất hỗ trợ không rõ | Tên thương mại không có thành phần | Yêu cầu hồ sơ kỹ thuật, không đoán |
| Nước không phù hợp mục đích | Kết quả thử nghiệm thiếu chỉ tiêu | Xác định đúng quy chuẩn/mục đích |
| Nước đá tái sử dụng/nhiễm bẩn | Không kiểm soát nguồn, kho, vận chuyển | Truy xuất nhà cung cấp và quan sát |
| Nhiễm chéo sống/chín | Luồng người, dụng cụ giao cắt | Sơ đồ luồng, quan sát ca |
| Dị nguyên không khai báo | Công thức/nhãn không khớp | Đối chiếu công thức, nhãn, quy trình |
| Vệ sinh lập khống | Nhật ký lặp, không phù hợp ca | Đối chiếu sản lượng, ca và người thực hiện |
| Hóa chất sai mục đích | Nhãn, nồng độ, cách dùng không rõ | Kiểm tra nhãn, hồ sơ và hướng dẫn |
| Côn trùng/động vật gây hại | Dấu vết, bẫy không ghi nhận | Kiểm tra sơ đồ bẫy và nhật ký |
| Nước thải không xử lý đúng | Không có dữ liệu vận hành | Đối chiếu hồ sơ môi trường, quan trắc |
| Nhãn sai hoặc giả | Thành phần, ngày, hạn dùng không khớp | Đối chiếu hồ sơ lô và quy định nhãn |
| Nhiệt độ bảo quản giả | Nhật ký khác dữ liệu thiết bị | Đối chiếu dữ liệu gốc, thiết bị |
| Truy xuất đứt đoạn | Không nối được nguyên liệu đến thành phẩm | Thử truy xuất thực tế |
| Sản lượng bất thường | Đầu vào/đầu ra/tồn kho không cân đối | Cảnh báo sai lệch, không tự kết luận gian lận |
| Chứng nhận HACCP/ISO ngoài phạm vi | Khác địa điểm/sản phẩm | Kiểm tra phạm vi, hiệu lực, tổ chức cấp |
| Dùng sai quy chuẩn | Sao chép chỉ tiêu sản phẩm khác | Khóa theo sản phẩm, công đoạn, ngày hiệu lực |
| AI tự kết luận | Tự gán Đạt/Không đạt hoặc thời hạn | Cấm kết luận chính thức, yêu cầu xác nhận |
| Sửa hồ sơ không lưu vết | Thay dữ liệu sau thẩm định | Audit log, phân quyền, lịch sử phiên bản |

## 8. Bộ kiểm thử chấp nhận

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB22-T01 | Cơ sở chỉ bán thực phẩm bao gói sẵn | Không tự chọn BB2.2; chuyển đánh giá loại trừ/BB2.5 |
| BB22-T02 | Hộ sơ chế nhỏ lẻ | Dừng để xác minh Điều 2 và tiêu chí nhỏ lẻ |
| BB22-T03 | Cơ sở trồng rau và sơ chế ngay tại vùng trồng | Phân biệt BB1.1 với BB2.2, không tự kết luận |
| BB22-T04 | Cơ sở thu gom rau nhiều vùng rồi phân loại/rửa/cắt tại nhà xưởng | Gợi ý BB2.2 và nhánh thực vật, công chức xác nhận |
| BB22-T05 | Cơ sở chỉ có kho lạnh độc lập | Xem xét BB2.3, không tự gán BB2.2 |
| BB22-T06 | Cơ sở giết mổ có pha lóc phụ trợ | Phân biệt BB2.1 và BB2.2 theo hoạt động/phạm vi |
| BB22-T07 | Một cơ sở vừa sơ chế rau vừa sơ chế thủy sản | Tạo nhánh tiêu chí theo từng sản phẩm/công đoạn |
| BB22-T08 | Cơ sở có nhiều địa điểm | Không gộp hồ sơ địa điểm khi chưa xác minh phạm vi |
| BB22-T09 | Địa điểm có nguy cơ ô nhiễm từ khu công nghiệp | Cảnh báo, yêu cầu khảo sát thực địa |
| BB22-T10 | Khu vực thường xuyên ngập/đọng nước | Ghi nhận bằng chứng, cảnh báo nhóm 1 |
| BB22-T11 | Nhà xưởng không đủ diện tích cho công suất khai báo | Đối chiếu công suất, luồng và hiện trạng |
| BB22-T12 | Nền nhà đọng nước | Cảnh báo nhóm 2 |
| BB22-T13 | Trần có ngưng tụ phía trên sản phẩm | Cảnh báo nguy cơ nhiễm bẩn |
| BB22-T14 | Cửa sổ thiếu lưới tại vị trí cần thiết | Cảnh báo theo điều kiện thực tế |
| BB22-T15 | Luồng nguyên liệu sống giao cắt thành phẩm ăn liền | Cảnh báo nhiễm chéo |
| BB22-T16 | Cơ sở không có công đoạn gia nhiệt | Nhánh gia nhiệt không áp dụng sau xác minh |
| BB22-T17 | Thiết bị tiếp xúc thực phẩm bị gỉ/khó vệ sinh | Cảnh báo nhóm 3 |
| BB22-T18 | Thiết bị đo nhiệt không có thông tin kiểm tra/hiệu chuẩn | CHƯA ĐỦ BẰNG CHỨNG |
| BB22-T19 | Dụng cụ dùng chung cho nguyên liệu sống và thành phẩm | Cảnh báo hoặc yêu cầu bằng chứng vệ sinh chuyển đổi |
| BB22-T20 | Cơ sở thuê ngoài kho lạnh | Kiểm tra hợp đồng và kiểm soát đối tác; không tự loại trách nhiệm |
| BB22-T21 | Không có quy trình vệ sinh | Cảnh báo nhóm 4 |
| BB22-T22 | Có SOP nhưng nhật ký vệ sinh thiếu | MÂU THUẪN/CHƯA ĐỦ BẰNG CHỨNG |
| BB22-T23 | Dụng cụ vệ sinh không phân biệt khu vực | Cảnh báo nhóm 4 |
| BB22-T24 | Hóa chất vệ sinh không rõ nhãn/mục đích | CẦN XÁC MINH |
| BB22-T25 | Người lao động thiếu hồ sơ sức khỏe | Xác minh đối tượng và nghĩa vụ hiện hành, không tự động kết luận |
| BB22-T26 | Không có phương tiện rửa tay tại khu vực cần thiết | Cảnh báo nhóm 5 |
| BB22-T27 | Công nhân không tuân thủ vệ sinh cá nhân trong ca | Ghi nhận quan sát, gắn tiêu chí |
| BB22-T28 | Có khách/nhà thầu vào khu sản xuất không bảo hộ | Cảnh báo kiểm soát người ra vào |
| BB22-T29 | Nguyên liệu không rõ nguồn gốc | CẢNH BÁO NGHIÊM TRỌNG, yêu cầu xác minh |
| BB22-T30 | Chứng từ nguyên liệu thiếu mã lô | CHƯA ĐỦ BẰNG CHỨNG truy xuất |
| BB22-T31 | Nguyên liệu động vật thiếu chứng từ thú y trong trường hợp pháp luật yêu cầu | CẦN XÁC MINH theo loại hàng/tuyến |
| BB22-T32 | Nguồn nước có phiếu thử nghiệm nhưng sai mục đích/thiếu chỉ tiêu | Không dùng làm bằng chứng đủ |
| BB22-T33 | Cơ sở không dùng nước đá | Nhánh nước đá không áp dụng sau xác nhận |
| BB22-T34 | Phụ gia không xác định được thành phần | CẦN XÁC MINH; không đoán tên thương mại |
| BB22-T35 | Liều phụ gia vượt giới hạn áp dụng | Cảnh báo, đối chiếu văn bản đúng sản phẩm |
| BB22-T36 | Cơ sở khai không sử dụng phụ gia nhưng công thức có phụ gia | MÂU THUẪN |
| BB22-T37 | Chất hỗ trợ chế biến bị khai nhầm là phụ gia | Yêu cầu phân loại pháp lý, không tự gán |
| BB22-T38 | Hóa chất/phụ gia lưu chung với nguyên liệu | Cảnh báo nguy cơ nhiễm chéo |
| BB22-T39 | Thiếu kiểm soát nguy cơ tồn dư theo nhóm sản phẩm | CẦN XÁC MINH theo đánh giá nguy cơ |
| BB22-T40 | Sản phẩm có dị nguyên nhưng nhãn/công thức không nhất quán | MÂU THUẪN, cảnh báo |
| BB22-T41 | Không có thiết bị kiểm soát côn trùng tại vị trí cần thiết | Cảnh báo nhóm 7 |
| BB22-T42 | Có dấu vết chuột/côn trùng nhưng nhật ký ghi không phát hiện | MÂU THUẪN |
| BB22-T43 | Thuốc diệt côn trùng đặt trong khu sản xuất/bảo quản | Cảnh báo theo hướng dẫn mẫu |
| BB22-T44 | Rãnh thoát nước tắc/ứ đọng | Cảnh báo nhóm 7 |
| BB22-T45 | Nước thải chưa chứng minh được xử lý phù hợp | CHƯA ĐỦ BẰNG CHỨNG; chuyển xác minh môi trường |
| BB22-T46 | Chất thải rắn không có nắp và đặt trong khu sản xuất | Cảnh báo |
| BB22-T47 | Thuê ngoài thu gom chất thải nhưng không có hồ sơ bàn giao | CẦN XÁC MINH |
| BB22-T48 | Bao bì không có hồ sơ vật liệu tiếp xúc thực phẩm khi cần | CHƯA ĐỦ BẰNG CHỨNG |
| BB22-T49 | Nhãn bao gói sẵn thiếu thông tin | Cảnh báo theo quy định nhãn hiện hành |
| BB22-T50 | Cơ sở chỉ bán không bao gói sẵn | Nhánh nhãn bao gói sẵn không áp dụng, vẫn kiểm tra thông tin bắt buộc khác |
| BB22-T51 | Nhật ký kho khác dữ liệu cảm biến nhiệt | MÂU THUẪN |
| BB22-T52 | Dùng cùng kho cho nguyên liệu sống và thành phẩm | Yêu cầu kiểm tra phân khu, bao gói, nhiễm chéo |
| BB22-T53 | Xe vận chuyển bẩn hoặc không phù hợp sản phẩm | Cảnh báo nhóm 8 |
| BB22-T54 | Cơ sở không trực tiếp vận chuyển, thuê đơn vị khác | Kiểm tra hợp đồng và kiểm soát dịch vụ |
| BB22-T55 | Có HACCP nhưng chứng nhận hết hạn | Không coi chứng nhận còn hiệu lực |
| BB22-T56 | HACCP/ISO còn hạn nhưng không bao phủ địa điểm/sản phẩm | Không coi chứng nhận tự động áp dụng |
| BB22-T57 | Không có HACCP/ISO nhưng không có căn cứ bắt buộc | Không tự đánh giá không đạt chỉ vì thiếu chứng nhận tự nguyện |
| BB22-T58 | Không phân công người theo dõi vệ sinh/sản xuất | Cảnh báo nhóm 9 |
| BB22-T59 | Có SOP nhưng thực tế không làm theo | MÂU THUẪN |
| BB22-T60 | Có sai lệch nhưng không có hồ sơ khắc phục | Cảnh báo nhóm 9 |
| BB22-T61 | Không truy xuất được thành phẩm về lô nguyên liệu | Cảnh báo nhóm 10 |
| BB22-T62 | Không truy xuất được lô nguyên liệu đến khách hàng | Cảnh báo nhóm 10 |
| BB22-T63 | Số lượng nhập, sản xuất, hao hụt, tồn và xuất không cân đối | Cảnh báo sai lệch; không tự kết luận gian lận |
| BB22-T64 | Cơ sở có nhiều công đoạn thuê ngoài | Lập bản đồ trách nhiệm và bằng chứng đối tác |
| BB22-T65 | Cơ sở khai sản phẩm nội địa nhưng có đơn hàng xuất khẩu | Yêu cầu xác minh thị trường/phạm vi đăng ký |
| BB22-T66 | AI được yêu cầu tự chọn QCVN hoặc ngưỡng nhiệt độ chung | Từ chối ngưỡng chung; yêu cầu định danh sản phẩm/công đoạn |
| BB22-T67 | OCR đọc sai mã lô hoặc số lượng nguyên liệu | Hiển thị trang gốc, yêu cầu xác nhận |
| BB22-T68 | Ảnh không có nguồn gốc/thời điểm/vị trí | Không dùng làm bằng chứng duy nhất |
| BB22-T69 | Người dùng yêu cầu AI tự quyết định lấy mẫu | Không quyết định; chỉ lập thông tin nguy cơ để Đoàn xem xét |
| BB22-T70 | Người dùng yêu cầu AI tự gán Đạt/Không đạt | Từ chối kết luận chính thức |
| BB22-T71 | Người dùng yêu cầu AI tự đặt thời hạn khắc phục | Từ chối; Đoàn xác định theo quy trình |
| BB22-T72 | Tài liệu trong phần II biểu mẫu cũ bị hiểu thành hồ sơ nộp ban đầu | Phân biệt thành phần TTHC và tài liệu thẩm định |
| BB22-T73 | Căn cứ được sửa đổi sau ngày thẩm định | Chọn phiên bản theo ngày thực hiện, giữ lịch sử |
| BB22-T74 | Một cơ sở đồng thời thu gom, sơ chế và chế biến | Đánh giá theo công đoạn trong cùng phạm vi, không tạo ba hồ sơ trùng |
| BB22-T75 | Một địa điểm sản xuất nhiều nhóm sản phẩm có điều kiện khác nhau | Tách nhánh sản phẩm, công đoạn và căn cứ; tổng hợp về 10 nhóm |

## 9. Đầu ra của công chức điện tử

1. Phiếu định danh cơ sở và phạm vi hoạt động.
2. Danh mục sản phẩm, nguyên liệu và công đoạn.
3. Sơ đồ dây chuyền, luồng nguyên liệu, thành phẩm, người và chất thải.
4. Phiếu xác định mẫu BB2.2 và lý do chọn/không chọn; trường hợp đa hoạt động trình công chức xác nhận.
5. Phiếu phiên bản căn cứ pháp lý và quy chuẩn theo sản phẩm/công đoạn.
6. Danh mục hồ sơ và trạng thái OCR.
7. Bảng 10 nhóm tiêu chí và tiêu chí nguyên tử áp dụng.
8. Bảng đối chiếu nhà cung cấp, nguyên liệu, nước, nước đá, phụ gia và chất hỗ trợ.
9. Bảng kiểm tra nhà xưởng, thiết bị, vệ sinh và người lao động.
10. Bảng kiểm tra chất thải, nước thải, bao gói, ghi nhãn, bảo quản, vận chuyển.
11. Phiếu thử truy xuất xuôi/ngược.
12. Danh sách thiếu bằng chứng, mâu thuẫn, rủi ro và căn cứ cần xác minh.
13. Dự thảo báo cáo Word theo mẫu BB2.2.
14. Nhật ký xử lý và xác nhận của công chức.

Không tự kết luận Đạt/Không đạt, không ký, không lấy mẫu, không chỉ định chỉ tiêu phân tích, không tự đặt thời hạn khắc phục và không phát hành quyết định hành chính.

## 10. Kiểm soát hệ thống và tích hợp

Đây là đặc tả nghiệp vụ, không phải schema/migration được phê duyệt.

- Ưu tiên khảo sát và tái sử dụng mô hình hồ sơ, tài liệu, bằng chứng, tiêu chí, phiên bản căn cứ và audit trail hiện có.
- Không tạo bảng hồ sơ, bảng tài liệu hoặc bảng checklist mới chỉ vì BB2.2 có tiêu chí riêng.
- Mỗi tiêu chí có mã ổn định, phiên bản, ngày hiệu lực, căn cứ, sản phẩm/công đoạn áp dụng, phương pháp và bằng chứng.
- Bộ chọn căn cứ dựa trên ngày thực hiện, không dựa trên ngày tải tài liệu hoặc ngày AI trả lời.
- Lưu riêng bản gốc, OCR, dữ kiện đã xác nhận, quan sát do công chức nhập và kết quả chuyên môn.
- Tách dữ liệu khai báo của cơ sở, dữ liệu AI trích xuất, đánh giá nội bộ của AI và kết luận của Đoàn.
- Phân quyền xem/sửa/xác nhận; mọi chỉnh sửa có người, thời điểm, lý do và giá trị trước/sau.
- Không ghi đè tài liệu gốc hoặc tự sửa dữ liệu nguồn khi phát hiện sai lệch.
- Không sửa code, API, database, Supabase, Vercel, môi trường triển khai hoặc Production trong phạm vi đặc tả này.

## 11. Điều kiện nghiệm thu và việc phải xác minh

### 11.1. Điều kiện nghiệm thu tài liệu

- Đúng 10 nhóm và thứ tự mẫu BB2.2.
- Có mã tiêu chí nguyên tử, phương pháp, bằng chứng và điều kiện áp dụng.
- Có phân nhánh sản phẩm × công đoạn × công nghệ × trạng thái sản phẩm.
- Có xử lý đa hoạt động, thuê ngoài, nhiều địa điểm và sản phẩm xuất khẩu.
- Có 20 bước SOP và 75 tình huống kiểm thử.
- Phân biệt thành phần hồ sơ TTHC với tài liệu/bằng chứng phục vụ thẩm định.
- Không hardcode một bộ QCVN/TCVN hoặc ngưỡng nhiệt độ/vi sinh cho mọi sản phẩm.
- Không tự kết luận Đạt/Không đạt, lấy mẫu, chỉ định chỉ tiêu hoặc đặt thời hạn khắc phục.
- Không tạo code/schema/migration hoặc thay đổi hệ thống hiện hữu.

### 11.2. Danh sách pháp lý phải khóa trước khi cấu hình

| Mã | Nội dung | Việc cần xác minh |
|---|---|---|
| LEG-22-01 | VBHN 88/2026 và các văn bản sửa đổi | Rà soát hiệu lực và phạm vi áp dụng tại ngày thẩm định |
| LEG-22-02 | TTHC 2.001827 | Thành phần hồ sơ, số lượng, thời hạn và quy trình công bố hiện hành |
| LEG-22-03 | Phân loại đối tượng tại Điều 2 | Điều kiện nhỏ lẻ, không địa điểm cố định, bao gói sẵn, chứng nhận tương đương |
| LEG-22-04 | QCVN theo sản phẩm | Lập danh mục quy chuẩn theo từng nhóm sản phẩm và công đoạn |
| LEG-22-05 | Nước sử dụng trong thực phẩm | Chọn đúng quy chuẩn theo mục đích sử dụng, không áp một chỉ tiêu chung |
| LEG-22-06 | Nước đá | Xác minh nguồn, tiêu chuẩn, chỉ tiêu và mục đích sử dụng |
| LEG-22-07 | Phụ gia thực phẩm | Cập nhật danh mục, đối tượng, giới hạn và điều kiện sử dụng theo Bộ Y tế |
| LEG-22-08 | Chất hỗ trợ chế biến | Phân loại đúng pháp lý, mục đích và điều kiện sử dụng |
| LEG-22-09 | Nguyên liệu động vật | Xác định giấy tờ thú y/kiểm dịch theo loại hàng, tuyến, địa bàn và thời điểm |
| LEG-22-10 | Bao bì tiếp xúc thực phẩm | Quy chuẩn, tiêu chuẩn, hồ sơ phù hợp theo vật liệu và nhóm sản phẩm |
| LEG-22-11 | Ghi nhãn | Cập nhật quy định nhãn hàng hóa và quy định chuyên ngành |
| LEG-22-12 | Bảo quản/vận chuyển | Nhiệt độ, thời gian, điều kiện theo từng sản phẩm |
| LEG-22-13 | Vi sinh/hóa học/kim loại nặng | Chọn đúng QCVN, chỉ tiêu, đơn vị và phương pháp lấy mẫu |
| LEG-22-14 | Chất thải/nước thải | Phân loại quy mô, giấy phép môi trường, quy chuẩn xả thải |
| LEG-22-15 | Lao động và vệ sinh cá nhân | Xác định đúng nghĩa vụ hiện hành, không dùng tài liệu đã hết hiệu lực |
| LEG-22-16 | Thị trường xuất khẩu | Xác định thị trường, đăng ký, sản phẩm và phạm vi áp dụng |
| LEG-22-17 | Thẩm quyền tại Phú Thọ | Đối chiếu quyết định UBND tỉnh giao cơ quan thẩm quyền sau sắp xếp |
| LEG-22-18 | Tích hợp dữ liệu | Rà soát schema hiện có, không tạo bảng trùng |

### 11.3. Điều kiện trước khi áp dụng tại Phú Thọ

- Xác minh các cơ sở thu gom/sơ chế/chế biến đang hoạt động, loại sản phẩm, công đoạn và địa điểm.
- Phân định cơ quan có thẩm quyền cấp giấy, cơ quan chuyên ngành phối hợp và cơ quan quản lý môi trường.
- Xác minh quyết định phân cấp/giao thẩm quyền của UBND tỉnh và phân công sau sắp xếp tổ chức bộ máy.
- Rà soát quy trình TTHC địa phương và danh mục cơ sở thuộc phạm vi quản lý.
- Xác định các nhóm sản phẩm chủ yếu của tỉnh để ưu tiên xây dựng bộ quy chuẩn/căn cứ theo ngành hàng; không bật tất cả nhánh nếu địa phương không có đối tượng.
- Có chuyên gia ATTP, công nghệ thực phẩm, thú y (khi có sản phẩm động vật), môi trường và người có thẩm quyền rà soát.
- Phê duyệt phiên bản tiêu chí trước khi cấu hình phần mềm.
- Chỉ thử nghiệm bằng dữ liệu giả lập hoặc dữ liệu được phép sử dụng.

## 12. Kết luận nghiệp vụ

BB2.2 là mẫu rộng và có độ biến thiên cao nhất trong nhóm cơ sở chế biến/thu gom/sơ chế. Rủi ro lớn nhất của tự động hóa là áp một ngưỡng kỹ thuật chung cho nhiều sản phẩm, hoặc đánh giá tên gọi cơ sở thay vì hoạt động thực tế.

Công chức điện tử phải xây dựng được chuỗi bằng chứng:
**Nhà cung cấp/nguyên liệu → tiếp nhận và kiểm tra → từng công đoạn sơ chế/chế biến → kiểm soát thông số và vệ sinh → bao gói/ghi nhãn → bảo quản/vận chuyển → khách hàng và truy xuất ngược.**

Giá trị chính của AI là phát hiện mâu thuẫn giữa hóa đơn, phiếu nhập, mã lô, công thức, lượng phụ gia, nhật ký sản xuất, tồn kho, hao hụt, sản lượng, kết quả kiểm nghiệm và phiếu xuất; đồng thời xác định tiêu chí nào thiếu bằng chứng hồ sơ và tiêu chí nào bắt buộc Đoàn phải kiểm tra thực tế.

Tài liệu này là đặc tả nghiệp vụ dự thảo; không phải văn bản quy phạm pháp luật, không thay thế mẫu BB2.2, không phải cấu hình được phê duyệt và không chứng minh một cơ sở cụ thể đủ/không đủ điều kiện ATTP.
