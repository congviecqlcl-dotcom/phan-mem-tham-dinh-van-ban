# BB1.2 – Bộ tiêu chí thẩm định có thể lập trình
## Cơ sở sản xuất ban đầu thực phẩm có nguồn gốc động vật trên cạn

- Dự án: Công chức điện tử thẩm định hồ sơ ATTP (DocuGuard AI)
- Nhánh: `safety-review/attp-audit-hardening`
- Trạng thái: **Dự thảo nghiệp vụ – chưa phê duyệt để cấu hình chạy chính thức**
- Nguồn mẫu: Phụ lục II, Thông tư 17/2024/TT-BNNPTNT, mẫu BB1.2 và hướng dẫn thẩm định, phân loại.
- Văn bản hợp nhất cần đọc đồng thời: 88/2026/VBHN-TT-BNNMT ngày 21/09/2026.
- Phạm vi: Cơ sở chăn nuôi/sản xuất ban đầu thực phẩm có nguồn gốc động vật trên cạn.
- Không bao gồm: giết mổ tập trung (xem xét BB2.1), hoạt động sơ chế/chế biến độc lập (xem xét mẫu tương ứng), cơ sở ngoài phạm vi quản lý được giao.

## 1. Kết luận rà soát tài liệu hiện có

Đã kiểm tra các tài liệu trên nhánh:
- `ATTP-V1-13-template-comparison-matrix.md`: đã mô tả BB1.2 ở mức đối chiếu cấu trúc 10 nhóm, bằng chứng, phương pháp và điểm cần xác minh.
- `ATTP-V1-programmable-appraisal-criteria-matrix.md`: chi tiết BB2.2, không phải bộ tiêu chí BB1.2.
- `ATTP-V1-facility-classification-and-template-routing.md`: có quy tắc sàng lọc/điều hướng BB1.2.
- `ATTP-V1-BB1.1-programmable-criteria.md`: đặc tả sâu cho BB1.1, không thể dùng thay BB1.2.
- Chưa tìm thấy tài liệu đặc tả BB1.2 ở cấp tiêu chí nguyên tử tương đương BB1.1.

**Kết luận:** BB1.2 mới có bảng đối chiếu tổng quan, chưa có bộ tiêu chí nguyên tử đủ điều kiện làm đặc tả cho lập trình. Vì vậy tạo tài liệu này là cần thiết, không trùng lặp.

## 2. Cấu trúc chính thức của BB1.2

Mẫu BB1.2 có 10 nhóm chỉ tiêu:
1. Địa điểm sản xuất.
2. Kết cấu, bố trí trại nuôi.
3. Con giống.
4. Thức ăn.
5. Thuốc thú y, chất kích thích tăng trưởng, tăng trọng, chất phát dục.
6. Vật nuôi.
7. Phòng, chống động vật gây hại; vệ sinh chuồng trại và xử lý chất thải, nước thải.
8. Nước uống, nước cấp, thiết bị chăn nuôi.
9. Người trực tiếp sản xuất, vệ sinh công nhân.
10. Ghi chép và truy xuất nguồn gốc.

Mẫu có phần thông tin hành chính/pháp lý và phần đánh giá điều kiện thực tế. Không được lấy nguyên trạng các trường giấy đăng ký kinh doanh, xác nhận tập huấn, giấy sức khỏe trong phần biểu mẫu cũ để tự động yêu cầu người nộp nộp thành phần hồ sơ TTHC ban đầu. Thành phần hồ sơ TTHC phải theo quy định hiện hành đã được cập nhật riêng; tài liệu về sức khỏe, kiến thức, con giống, thức ăn, thuốc thú y có thể là bằng chứng phục vụ thẩm định tại cơ sở theo đúng phạm vi pháp luật.

## 3. Nguyên tắc nghiệp vụ và ranh giới

### 3.1. Cơ sở pháp lý và phương pháp

- Luật An toàn thực phẩm: áp dụng các điều khoản được dẫn chiếu trong từng nhóm của BB1.2, đồng thời phải kiểm tra bản hiện hành và sửa đổi có liên quan.
- Thông tư 17/2024/TT-BNNPTNT: mẫu BB1.2 và hướng dẫn cụ thể từng nhóm.
- VBHN 88/2026/VBHN-TT-BNNMT: nội dung hợp nhất về chứng nhận, thẩm định và kiểm tra.
- Quy định chuyên ngành thú y, chăn nuôi, thức ăn chăn nuôi, thuốc thú y, môi trường, quy chuẩn kỹ thuật theo đúng loài vật nuôi, loại hình và thời điểm.

Hướng dẫn BB1.2 yêu cầu Đoàn thẩm định phát hiện và diễn giải điểm không phù hợp thông qua quan sát, phỏng vấn, hồ sơ và tài liệu tại hiện trường. Đạt/Không đạt là kết quả chính thức của Đoàn, không phải kết quả AI.

### 3.2. Không được lập trình sai

1. Không mặc định một bộ tiêu chí chăn nuôi giống nhau cho lợn, gia cầm, trâu bò, dê, cừu, thỏ hoặc loài khác; phải cấu hình theo loài và quy định chuyên ngành áp dụng.
2. Không mặc định mọi cơ sở đều phải có giấy kiểm dịch cho mọi lô con giống/vật nuôi; phải xác định đối tượng, trường hợp, tuyến vận chuyển và nghĩa vụ pháp lý tương ứng.
3. Không suy diễn “đủ điều kiện” chỉ từ hóa đơn mua con giống, thức ăn hoặc thuốc thú y.
4. Không coi việc có sổ tiêm phòng là bằng chứng đủ về tình trạng dịch bệnh hoặc hiệu quả tiêm phòng; phải đối chiếu thực tế và hồ sơ thú y phù hợp.
5. Không tự đặt liều thuốc, thời gian ngừng thuốc, danh mục thuốc, chỉ tiêu nước hoặc giới hạn xả thải. Lấy từ nhãn/đăng ký hợp pháp và văn bản/quy chuẩn hiện hành đúng phạm vi.
6. Không biến chỉ tiêu có điều kiện (ví dụ cơ sở tự phối trộn thức ăn, sử dụng thuốc, có khu cách ly riêng, có xử lý nước) thành yêu cầu áp dụng cho mọi cơ sở.
7. Không mặc định mọi chất kích thích tăng trưởng đều được phép; cần kiểm tra quy định cấm/hạn chế hiện hành và đúng đối tượng.
8. Không nhầm cơ sở chăn nuôi với cơ sở giết mổ. Khi có hoạt động giết mổ tập trung, phải dừng điều hướng tự động và yêu cầu xác định phạm vi/mẫu.
9. Không tự quyết định mẫu bệnh phẩm, lấy mẫu, chỉ tiêu phân tích, kết luận bệnh hoặc thay vai trò cơ quan thú y.
10. Không kết luận tác động môi trường chỉ từ ảnh; cần bằng chứng hiện trường, hồ sơ và quy định xả thải áp dụng.

### 3.3. Trạng thái nội bộ

Mỗi tiêu chí nguyên tử được gắn một trạng thái hỗ trợ:
- PHÙ HỢP TRÊN HỒ SƠ
- BẰNG CHỨNG THỰC TẾ ĐÃ ĐƯỢC GHI NHẬN
- CHƯA ĐỦ BẰNG CHỨNG
- CÓ DẤU HIỆU KHÔNG PHÙ HỢP
- MÂU THUẪN
- CẦN XÁC MINH
- KHÔNG ÁP DỤNG – CẦN XÁC NHẬN
- CHƯA ĐÁNH GIÁ

Không tự động ánh xạ trạng thái AI thành Đạt/Không đạt của biên bản chính thức.

## 4. Bộ tiêu chí nguyên tử

### Nhóm 1 – Địa điểm sản xuất

**Yêu cầu của mẫu:** Cơ sở có địa điểm, diện tích thích hợp, bảo đảm sản xuất thực phẩm an toàn và không gây ô nhiễm môi trường xung quanh. Phạm vi: toàn bộ khu vực sản xuất và khu vực phụ trợ. Phương pháp: thẩm định thực tế và phỏng vấn.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-01-01 | Xác định được vị trí, ranh giới và địa chỉ trại nuôi | Địa chỉ; sơ đồ; tọa độ/bản đồ nếu có; ảnh hiện trường | Đối chiếu hồ sơ với địa điểm thực tế; không xác định được ranh giới thì dừng đánh giá |
| BB12-01-02 | Xác định được diện tích và quy mô khu vực chăn nuôi | Sơ đồ chuồng/khu nuôi; diện tích; số lượng vật nuôi; quan sát | Không tự tạo định mức diện tích/mật độ; đối chiếu quy định theo loài, quy mô và loại hình |
| BB12-01-03 | Nhận diện các nguồn ô nhiễm bên ngoài | Ảnh, sơ đồ, phỏng vấn, quan sát nguồn thải lân cận | Xem xét khu dân cư, bệnh viện, lò giết mổ, nghĩa trang, khu công nghiệp, bãi rác, nguồn nước ô nhiễm và nguồn khác |
| BB12-01-04 | Đánh giá nguy cơ tác nhân ô nhiễm ảnh hưởng đến khu nuôi | Khoảng cách, hướng gió/dòng chảy khi liên quan, dấu hiệu phát tán | Không dùng một khoảng cách chung tự tạo; kiểm tra quy hoạch/quy chuẩn cụ thể nếu có |
| BB12-01-05 | Hoạt động chăn nuôi không gây ô nhiễm cho môi trường xung quanh | Quan sát, phản ánh, hồ sơ môi trường, hệ thống thu gom/xử lý | Cảnh báo mùi, nước thải, chất thải, xác vật nuôi, phát tán dịch bệnh; người thẩm định xác minh mức độ và căn cứ |

### Nhóm 2 – Kết cấu, bố trí trại nuôi

**Yêu cầu của mẫu:** Trại nuôi có kết cấu, bố trí hợp lý, đủ diện tích, dễ làm vệ sinh, có hệ thống sát trùng; các khu vực nuôi khác nhau có tường rào/ngăn cách theo yêu cầu thực tế. Phạm vi: toàn bộ trại nuôi và khu vực xung quanh.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-02-01 | Bố trí mặt bằng phù hợp với hoạt động và luồng di chuyển | Sơ đồ mặt bằng; quan sát luồng người, vật nuôi, thức ăn, chất thải | Xác định giao cắt giữa luồng sạch/bẩn; không mặc định sơ đồ mẫu cho mọi loài |
| BB12-02-02 | Chuồng/khu nuôi có kết cấu phù hợp, bảo đảm an toàn và dễ vệ sinh | Quan sát nền, tường, mái, thông thoáng, thoát nước, kết cấu | Ghi nhận nứt vỡ, đọng nước, vật liệu khó vệ sinh, nguy cơ gây thương tích |
| BB12-02-03 | Diện tích và bố trí khu nuôi phù hợp quy mô, loài và giai đoạn nuôi | Số lượng, loài, tuổi/giai đoạn, diện tích thực tế | Đối chiếu quy định/tiêu chuẩn bắt buộc áp dụng; không tự đặt mật độ |
| BB12-02-04 | Khu vực nuôi khác nhau được phân tách khi cần để tránh lây nhiễm chéo | Vách/tường rào, khu nuôi, sơ đồ đàn/nhóm | Kiểm tra tách đàn, khu nuôi cách ly, khu vật nuôi bệnh theo quy định và nguy cơ |
| BB12-02-05 | Có hệ thống vệ sinh, sát trùng phù hợp | Thiết bị, hố/bể sát trùng, dụng cụ, quy trình và nhật ký | Kiểm tra khả năng sử dụng thực tế, dung dịch, thay mới và vệ sinh; không chỉ ghi nhận có thiết bị |
| BB12-02-06 | Khu vực phụ trợ được bố trí không gây nhiễm bẩn | Kho thức ăn, kho thuốc, khu cách ly, khu xử lý chất thải, nhà vệ sinh | Kiểm tra vị trí, phân tách, che chắn và đường truyền ô nhiễm |

### Nhóm 3 – Con giống

**Yêu cầu của mẫu:** Con giống có nguồn gốc rõ ràng, chất lượng bảo đảm và tuân thủ quy trình nhập đàn, gồm nuôi cách ly, tiêm phòng, sát trùng chuồng trại theo trường hợp áp dụng. Phạm vi: vật nuôi tại trại; hồ sơ mua con giống (nếu có), tiêm phòng và sát trùng.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-03-01 | Xác định loài, giống, nguồn cung cấp và lô con giống | Hồ sơ mua/nhận, phiếu giao nhận, thông tin cơ sở cung cấp, mã lô | Đối chiếu với đàn thực tế; nếu tự nhân giống phải ghi nhận nguồn đàn bố mẹ |
| BB12-03-02 | Có căn cứ xác định nguồn gốc con giống | Chứng từ, hồ sơ giống, mã nhận dạng, hồ sơ vận chuyển nếu có | Không mặc định phải có hóa đơn mua nếu không phát sinh mua bán; yêu cầu bằng chứng phù hợp hình thức |
| BB12-03-03 | Chất lượng con giống đáp ứng yêu cầu chuyên ngành áp dụng | Hồ sơ kiểm dịch/chứng nhận/kiểm tra chất lượng nếu pháp luật yêu cầu; quan sát đàn | Không chẩn đoán bệnh bằng AI từ ảnh; dấu hiệu bất thường chuyển người có chuyên môn |
| BB12-03-04 | Quy trình nhập đàn được thực hiện phù hợp | Ngày nhập, nguồn, số lượng, khu tiếp nhận, hồ sơ cách ly | Đối chiếu yêu cầu thú y theo loài và tình trạng dịch tễ; không áp đặt thời gian cách ly chung |
| BB12-03-05 | Tiêm phòng và sát trùng khi nhập đàn được thực hiện theo yêu cầu áp dụng | Kế hoạch tiêm phòng, hồ sơ vaccine, người thực hiện, nhật ký sát trùng | Đối chiếu lịch tiêm phòng của cơ quan thú y/nhà sản xuất và quy định hiện hành |
| BB12-03-06 | Hồ sơ giống lạ/giống mới hoặc giống có yêu cầu thử nghiệm được kiểm tra | Hồ sơ công nhận/cho phép, kết quả thử nghiệm khi pháp luật yêu cầu | Chỉ kích hoạt nếu đúng trường hợp; không yêu cầu mọi giống đều phải có thử nghiệm |

### Nhóm 4 – Thức ăn

**Yêu cầu của mẫu:** Thức ăn không là nguồn lây nhiễm cho sản phẩm; thành phần nằm trong danh mục được phép sử dụng; phối trộn và sử dụng đúng quy định, phù hợp giai đoạn chăn nuôi; bảo quản đúng cách. Phạm vi: kho thức ăn, khu phối trộn (nếu có), sử dụng thực tế.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-04-01 | Nhận diện các loại thức ăn và nguồn cung | Nhãn, bao bì, tên nhà sản xuất, lô, chứng từ mua/nhận | Đối chiếu thức ăn đang lưu trữ và khai báo; OCR không rõ phải yêu cầu xác minh |
| BB12-04-02 | Thức ăn/ nguyên liệu thức ăn đáp ứng điều kiện lưu hành, sử dụng theo pháp luật | Nhãn, công bố/đăng ký/lưu hành nếu thuộc trường hợp yêu cầu, dữ liệu tra cứu chính thức | Không yêu cầu loại giấy tờ không bắt buộc; kiểm tra đúng nhóm thức ăn và thời điểm |
| BB12-04-03 | Thành phần, phụ gia, chất bổ sung không thuộc danh mục cấm và sử dụng đúng phạm vi | Công thức phối trộn, nhãn, hồ sơ nguyên liệu, quy định hiện hành | Kiểm tra đúng loài/giai đoạn và mức sử dụng nếu có quy định; không tự tạo ngưỡng |
| BB12-04-04 | Việc phối trộn thức ăn (nếu có) được kiểm soát | Công thức, cân/thiết bị, quy trình, nhật ký phối trộn | Chỉ áp dụng nếu cơ sở tự phối trộn; đối chiếu tỷ lệ và yêu cầu hợp pháp |
| BB12-04-05 | Sử dụng thức ăn phù hợp loài và giai đoạn chăn nuôi | Nhật ký cho ăn, loại thức ăn, nhóm vật nuôi, phỏng vấn | Đối chiếu nhãn/hướng dẫn và quy định; phát hiện thức ăn sai đối tượng |
| BB12-04-06 | Kho và khu vực bảo quản thức ăn không gây nhiễm bẩn | Ảnh kho, nền/kệ, che chắn, thông thoáng, kiểm soát côn trùng/ẩm mốc | Cảnh báo mốc, ẩm, phân chuột, hóa chất, thuốc thú y để lẫn, bao bì rách |
| BB12-04-07 | Thức ăn không bị nhiễm chéo từ thuốc, hóa chất, chất thải hoặc vật nuôi | Quan sát, bố trí kho, phương thức vận chuyển và cấp phát | Đánh giá đường truyền nhiễm; không kết luận chất lượng thức ăn chỉ bằng cảm quan |

### Nhóm 5 – Thuốc thú y, chất kích thích tăng trưởng, tăng trọng, chất phát dục

**Yêu cầu của mẫu:** Các sản phẩm thuộc nhóm này phải có trong danh mục được phép sử dụng (nếu có danh mục áp dụng), được sử dụng đúng quy định, bảo quản đúng cách và tuân thủ thời gian ngừng sử dụng thuốc theo hướng dẫn nhà sản xuất.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-05-01 | Xác định cơ sở có sử dụng thuốc thú y/chất bổ sung/chất khác thuộc nhóm kiểm tra hay không | Phỏng vấn, kho thuốc, nhật ký, hóa đơn/chứng từ nếu có | Không có sử dụng thì đề xuất không áp dụng có điều kiện, cần người thẩm định xác nhận |
| BB12-05-02 | Nhận diện chính xác tên thuốc, hoạt chất, dạng bào chế, số đăng ký, nhà sản xuất, lô và hạn dùng | Nhãn, bao bì, tờ hướng dẫn, sổ thuốc | OCR phải lưu nguyên văn; không tự sửa tên hoạt chất |
| BB12-05-03 | Thuốc thú y được phép lưu hành/sử dụng đúng đối tượng và chỉ định | Danh mục/giấy phép lưu hành chính thức, nhãn và cơ sở dữ liệu có thẩm quyền | Kiểm tra hiệu lực tại thời điểm mua/sử dụng, đúng loài và mục đích |
| BB12-05-04 | Không sử dụng chất bị cấm hoặc chất không được phép trong chăn nuôi | Danh mục cấm/hạn chế hiện hành; hồ sơ mua, tồn kho, nhật ký, phỏng vấn | Khi phát hiện dấu hiệu, báo người thẩm định; không tự kết luận vi phạm nếu chưa xác minh |
| BB12-05-05 | Thuốc được sử dụng theo chỉ định/hướng dẫn hợp pháp | Đơn/hướng dẫn thú y khi cần, nhãn, nhật ký, liều, đường dùng, người thực hiện | Không tự kê đơn hoặc khuyến nghị phác đồ điều trị |
| BB12-05-06 | Tuân thủ thời gian ngừng thuốc trước khi xuất bán/thu hoạch sản phẩm | Ngày dùng thuốc, nhãn, ngày xuất bán, mã đàn/lô | Chỉ đối chiếu khi đủ ngày tháng, đúng sản phẩm và hướng dẫn; không tự tính nếu nhãn thiếu |
| BB12-05-07 | Kho thuốc bảo quản đúng điều kiện và phân tách phù hợp | Kho, nhiệt độ/ánh sáng nếu nhãn yêu cầu, khóa, phân khu, hạn dùng | Cảnh báo thuốc hết hạn, hư hỏng, lẫn hóa chất hoặc thức ăn |
| BB12-05-08 | Thuốc thừa, thuốc hỏng và bao bì thuốc được quản lý an toàn | Sổ tồn, khu lưu chứa, chứng từ bàn giao/xử lý nếu có | Không hướng dẫn đổ bỏ tùy tiện; đối chiếu quy định chất thải áp dụng |

### Nhóm 6 – Vật nuôi

**Yêu cầu của mẫu:** Vật nuôi tuân thủ quy định kiểm dịch, có chứng nhận vệ sinh thú y khi thuộc trường hợp yêu cầu; được tiêm phòng, phòng chống dịch bệnh, cách ly khi có dấu hiệu bệnh và kiểm soát khi xuất bán.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-06-01 | Xác định loài, số lượng, nhóm tuổi/giai đoạn và tình trạng đàn tại thời điểm thẩm định | Sổ đàn, mã nhận diện, quan sát, phỏng vấn | Đối chiếu số liệu hồ sơ với đàn thực tế; ghi rõ phương pháp xác định |
| BB12-06-02 | Hoạt động nhập, vận chuyển vật nuôi tuân thủ yêu cầu kiểm dịch áp dụng | Hồ sơ kiểm dịch/vận chuyển, nguồn gốc, giấy tờ lô | Kích hoạt theo loài, tuyến vận chuyển, trường hợp luật yêu cầu; không yêu cầu đại trà |
| BB12-06-03 | Hồ sơ vệ sinh thú y/chứng nhận liên quan có đầy đủ khi pháp luật yêu cầu | Giấy chứng nhận, biên bản kiểm tra, hồ sơ thú y | Kiểm tra chủ thể cấp, đối tượng, thời hạn và phạm vi |
| BB12-06-04 | Tiêm phòng được thực hiện theo chương trình/quy định áp dụng | Kế hoạch tiêm phòng, loại vaccine, lô, ngày tiêm, người thực hiện | Đối chiếu loài, bệnh, địa bàn và chỉ đạo thú y; không suy từ kế hoạch sang thực hiện |
| BB12-06-05 | Có biện pháp giám sát, phát hiện và xử lý vật nuôi nghi mắc bệnh | Nhật ký sức khỏe, báo cáo thú y, quan sát, phỏng vấn | Dấu hiệu bệnh phải chuyển người có chuyên môn; AI không chẩn đoán |
| BB12-06-06 | Vật nuôi nghi mắc bệnh được cách ly và xử lý theo hướng dẫn thú y | Khu cách ly, hồ sơ cách ly, hướng dẫn thú y, nhật ký | Kiểm tra tính tách biệt, người chăm sóc, dụng cụ riêng và luồng di chuyển |
| BB12-06-07 | Vật nuôi chết/bất thường được thu gom, xử lý theo quy định | Nhật ký chết, biên bản, hồ sơ tiêu hủy/xử lý | Cảnh báo xác vật nuôi không được xử lý đúng; không tự hướng dẫn tiêu hủy trái quy định |
| BB12-06-08 | Điều kiện xuất bán vật nuôi đáp ứng yêu cầu thú y và ATTP áp dụng | Hồ sơ xuất bán, kiểm dịch nếu yêu cầu, tình trạng đàn, thời gian ngừng thuốc | Đối chiếu đúng lô/đàn, thời điểm, sản phẩm và quy định |
| BB12-06-09 | Thử nghiệm giống vật nuôi lạ/mới được thực hiện khi pháp luật yêu cầu | Hồ sơ công nhận/cho phép và kết quả thử nghiệm | Chỉ kích hoạt khi đúng trường hợp; không yêu cầu chung cho giống phổ biến |

### Nhóm 7 – Phòng, chống động vật gây hại; vệ sinh chuồng trại và xử lý chất thải, nước thải

**Yêu cầu của mẫu:** Có biện pháp ngăn chặn/tiêu diệt động vật gây hại; vệ sinh, sát trùng chuồng trại; chất tẩy rửa/khử trùng nằm trong danh mục được phép sử dụng; nước thải được xử lý trước khi xả; chất thải rắn được thu gom và xử lý.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-07-01 | Có biện pháp phòng chống côn trùng và động vật gây hại | Thiết bị, bẫy, lưới, hồ sơ kiểm soát, quan sát | Thiết bị không han gỉ, có thể vệ sinh/bảo dưỡng và bố trí phù hợp |
| BB12-07-02 | Chuồng trại được vệ sinh theo phương thức phù hợp | Quy trình, nhật ký, quan sát nền, máng, vách, khu phụ trợ | Không chỉ căn cứ có sổ; đối chiếu tình trạng thực tế |
| BB12-07-03 | Hoạt động sát trùng được thực hiện phù hợp | Hóa chất, nhãn, danh mục hợp pháp, nồng độ/hướng dẫn, nhật ký | Không tự đặt nồng độ; kiểm tra đúng mục đích và hướng dẫn |
| BB12-07-04 | Rãnh/hệ thống thoát nước không thấm, thoát nhanh, không ứ đọng và dễ vệ sinh | Quan sát rãnh, sơ đồ, ảnh, kiểm tra khi hoạt động | Ghi nhận điểm tắc, rò rỉ, chảy ngược hoặc đọng nước |
| BB12-07-05 | Nước thải được thu gom và xử lý trước khi xả theo quy định áp dụng | Sơ đồ hệ thống, hồ sơ môi trường, kết quả quan trắc/kiểm nghiệm nếu thuộc diện | Xác định loại hình, quy mô và nghĩa vụ môi trường; không tự áp một quy chuẩn xả thải cho mọi cơ sở |
| BB12-07-06 | Chất thải rắn được thu gom, lưu giữ và xử lý phù hợp | Thùng chứa, điểm tập kết, hợp đồng/chứng từ xử lý nếu có | Bao gồm phân, chất độn chuồng, bao bì, rác, chất thải nguy hại nếu phát sinh |
| BB12-07-07 | Xác vật nuôi và chất thải có nguy cơ dịch bệnh được xử lý theo hướng dẫn thú y | Nhật ký, biên bản, hồ sơ xử lý/tiêu hủy | Kích hoạt khi phát sinh; yêu cầu xác minh theo chỉ đạo cơ quan thú y |
| BB12-07-08 | Hóa chất tẩy rửa/khử trùng được nhận diện và sử dụng đúng mục đích | Nhãn, số đăng ký/danh mục được phép nếu áp dụng, hướng dẫn và nhật ký | Không sử dụng danh mục cũ; không tự kết luận từ tên thương mại |

### Nhóm 8 – Nước uống, nước cấp và thiết bị chăn nuôi

**Yêu cầu của mẫu:** Nước uống cho vật nuôi đáp ứng quy định chuyên ngành; hệ thống cấp nước an toàn; thiết bị phù hợp, không gỉ sét, không gây độc, dễ vệ sinh và được bảo trì. Mẫu BB1.2 dẫn chiếu QCVN 01-39:2011/BNNPTNT; phải kiểm tra tình trạng hiệu lực và văn bản sửa đổi/thay thế tại thời điểm cấu hình và thẩm định.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-08-01 | Xác định nguồn nước dùng cho vật nuôi uống và nguồn nước cấp khác | Mô tả nguồn, sơ đồ cấp nước, điểm lấy nước, ảnh | Tách nước uống, nước vệ sinh, nước làm mát và mục đích khác |
| BB12-08-02 | Hệ thống cấp nước (bể, ống, vòi) bảo đảm an toàn | Quan sát, sơ đồ, vệ sinh bể, bảo trì đường ống | Kiểm tra rò rỉ, nhiễm chéo, bể hở, đọng nước, đường ống bẩn |
| BB12-08-03 | Nước uống đáp ứng QCVN/quy định hiện hành áp dụng | Phiếu thử nghiệm, ngày lấy mẫu, điểm lấy mẫu, chỉ tiêu, phương pháp | Không chỉ dựa vào cảm quan; kiểm tra đúng quy chuẩn, phiên bản, nền mẫu và loài/mục đích |
| BB12-08-04 | Kết quả thử nghiệm đại diện cho nguồn và hệ thống đang sử dụng | Hồ sơ lấy mẫu, vị trí, đơn vị thử nghiệm, chuỗi bảo quản mẫu nếu có | Cảnh báo kết quả quá cũ, không rõ vị trí hoặc không đại diện |
| BB12-08-05 | Thiết bị chăn nuôi phù hợp, không gỉ sét và không gây độc | Máng ăn/uống, hệ thống cho ăn, thiết bị chuồng trại, quan sát | Kiểm tra vật liệu, hư hỏng, bề mặt, khả năng vệ sinh |
| BB12-08-06 | Thiết bị được vệ sinh và bảo trì tốt | Nhật ký vệ sinh/bảo trì, quan sát thực tế | So sánh hồ sơ với tình trạng vận hành; ghi nhận thiết bị hỏng hoặc bẩn |
| BB12-08-07 | Nước uống được cung cấp đủ và liên tục theo nhu cầu vật nuôi | Công suất, số điểm uống, quan sát, phỏng vấn | Không tự đặt định mức; đối chiếu quy định/tiêu chuẩn phù hợp loài và giai đoạn |

### Nhóm 9 – Người trực tiếp sản xuất, vệ sinh công nhân

**Yêu cầu của mẫu:** Người trực tiếp sản xuất bảo đảm sức khỏe, có kiến thức ATTP theo quy định, được trang bị bảo hộ; có phương tiện vệ sinh cá nhân; nhà vệ sinh bố trí hợp lý và cách biệt khu vực chăn nuôi.

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-09-01 | Xác định người trực tiếp tham gia chăm sóc, cho ăn, vệ sinh, thu gom và xuất bán | Danh sách, phân công, ca làm, phỏng vấn | Không bỏ sót lao động thời vụ/người trực tiếp tiếp xúc vật nuôi |
| BB12-09-02 | Người lao động đáp ứng yêu cầu sức khỏe theo quy định áp dụng | Hồ sơ khám sức khỏe nếu pháp luật yêu cầu; đối tượng, ngày khám | Xác định đúng đối tượng và hiệu lực; không biến thành thành phần hồ sơ TTHC nộp ban đầu nếu không có căn cứ |
| BB12-09-03 | Người lao động có kiến thức ATTP theo yêu cầu áp dụng | Nội dung phổ biến/tập huấn, xác nhận, phỏng vấn | Đánh giá hiểu biết thực tế; không tự yêu cầu một loại chứng chỉ cụ thể ngoài quy định |
| BB12-09-04 | Có bảo hộ lao động phù hợp công việc | Quần áo, ủng, găng tay và dụng cụ liên quan | Quan sát tình trạng, việc sử dụng, phân tách bảo hộ theo khu vực khi cần |
| BB12-09-05 | Có phương tiện rửa/khử trùng tay phù hợp | Nước, xà phòng/chất rửa, phương tiện làm khô, dung dịch nếu cần | Kiểm tra vị trí, khả năng sử dụng trước/sau tiếp xúc vật nuôi và sau vệ sinh |
| BB12-09-06 | Khu vực vệ sinh cá nhân/nhà vệ sinh cách biệt khu chăn nuôi | Sơ đồ, ảnh, quan sát, đường thoát thải | Kiểm tra nguy cơ phát tán chất thải, côn trùng, nước thải vào khu nuôi |

### Nhóm 10 – Ghi chép và truy xuất nguồn gốc

**Yêu cầu của mẫu:** Có quy định vệ sinh chuồng trại; truy xuất được nguồn gốc, thời gian xuất chuồng và nơi tiêu thụ; ghi chép thức ăn, thuốc thú y; có biện pháp xử lý khi sản phẩm có vấn đề ATTP (nếu có).

| Mã | Tiêu chí nguyên tử | Bằng chứng cần thu thập | Cách kiểm tra / cảnh báo |
|---|---|---|---|
| BB12-10-01 | Có quy định/hướng dẫn vệ sinh chuồng trại | Quy trình, hướng dẫn, nhật ký thực hiện | Kiểm tra tính phù hợp và bằng chứng thực hiện |
| BB12-10-02 | Ghi chép nguồn cung cấp thức ăn | Ngày mua/nhận, tên hàng, nhà cung cấp, khối lượng, lô | Đối chiếu bao bì, tồn kho, chứng từ và nhật ký |
| BB12-10-03 | Ghi chép việc sử dụng thức ăn | Ngày, loại, lượng, nhóm đàn, người thực hiện | Phát hiện chênh lệch bất thường giữa nhập – tồn – sử dụng |
| BB12-10-04 | Ghi chép nguồn cung cấp thuốc thú y và việc sử dụng | Ngày mua, tên thuốc, người bán, lô, số lượng, mục đích, người sử dụng | Liên kết thuốc với đàn/nhóm vật nuôi cụ thể |
| BB12-10-05 | Ghi chép thời gian ngừng thuốc và thời điểm xuất bán | Nhật ký điều trị, nhãn, ngày xuất bán, mã đàn | Đối chiếu theo từng thuốc và lô; thiếu ngày thì không tự kết luận |
| BB12-10-06 | Ghi chép nhập đàn, biến động đàn và xuất chuồng | Ngày, nguồn, số lượng, loài/nhóm, mã đàn, số lượng xuất | Đối chiếu số đầu kỳ + nhập – chết – xuất với số thực tế; chênh lệch phải xác minh |
| BB12-10-07 | Ghi chép tiêu thụ sản phẩm và thông tin người mua | Ngày, sản phẩm, trọng lượng/số lượng, người mua, địa điểm tiêu thụ | Đánh giá khả năng truy ngược đầu ra; không yêu cầu hóa đơn nếu pháp luật không bắt buộc |
| BB12-10-08 | Có khả năng liên kết đầu vào – đàn nuôi – thuốc/thức ăn – xuất bán | Mã đàn/lô, hồ sơ nhập, nhật ký, chứng từ xuất | Chọn một lô/đợt xuất bán để truy xuất thử; ghi rõ thời gian và kết quả |
| BB12-10-09 | Có biện pháp xử lý sản phẩm/vật nuôi khi phát hiện vấn đề ATTP | Quy trình, hồ sơ sự cố/thu hồi/loại bỏ/thông báo nếu có | Nếu chưa từng phát sinh, xác minh cơ sở biết cách xử lý; không coi không có sự cố là lỗi |
| BB12-10-10 | Dữ liệu ghi chép nhất quán giữa nhập đàn, thức ăn, thuốc, chết, xuất bán | Đối chiếu chéo sổ, phiếu, hóa đơn, nhật ký và số lượng | Cảnh báo bất thường; không tự kết luận gian lận nếu chưa điều tra |

## 5. Quy tắc áp dụng có điều kiện theo hoạt động

| Tình huống | Xử lý phần mềm |
|---|---|
| Cơ sở nuôi nhiều loài | Tách đàn/loài, kích hoạt bộ quy tắc tương ứng; không dùng một kết quả kiểm tra bao phủ mọi loài |
| Cơ sở tự phối trộn thức ăn | Kích hoạt tiêu chí công thức, nguyên liệu, thiết bị và hồ sơ phối trộn; nếu mua thức ăn thành phẩm thì đánh giá theo phạm vi tương ứng |
| Cơ sở không sử dụng thuốc thú y | Đề xuất không áp dụng có điều kiện, yêu cầu phỏng vấn và kiểm tra kho/nhật ký; người thẩm định xác nhận |
| Cơ sở có sử dụng thuốc thú y | Liên kết thuốc – đàn – thời gian ngừng thuốc – xuất bán |
| Có vật nuôi bệnh/chết trong kỳ | Kích hoạt kiểm tra hồ sơ thú y, cách ly, xử lý xác/chất thải; không chẩn đoán bệnh |
| Có nhập đàn từ địa phương khác | Xác định nghĩa vụ kiểm dịch/vận chuyển theo loài, tuyến và quy định hiện hành |
| Có khu cách ly riêng | Kiểm tra luồng người, vật nuôi, dụng cụ và nhật ký; không chỉ ghi nhận có phòng/khu |
| Có xả nước thải ra môi trường | Xác định nghĩa vụ môi trường theo loại hình/quy mô và nguồn tiếp nhận; không tự chọn QCVN |
| Có hoạt động giết mổ tại chỗ | Dừng đánh giá phạm vi BB1.2; chuyển công chức xác định có phải cơ sở giết mổ thuộc BB2.1 hoặc hoạt động khác |
| Cơ sở vừa chăn nuôi vừa sơ chế/chế biến | Tách từng công đoạn/địa điểm; không tự gộp mẫu |
| Thẩm định lần đầu/lại | Xác định hồ sơ, kết quả trước, thay đổi cơ sở và nguy cơ mới; không tự bỏ qua tiêu chí |

## 6. Cấu trúc dữ liệu logic tối thiểu

Đây là mô hình nghiệp vụ, **không phải migration hoặc chỉ thị tạo bảng mới**. Trước khi lập trình phải đối chiếu cấu trúc dữ liệu hiện có.

Mỗi đánh giá tiêu chí cần lưu:
- Mã hồ sơ, cơ sở, địa điểm, hoạt động, loài vật nuôi và mã đàn/lô (nếu có).
- Mã mẫu BB1.2, phiên bản mẫu, phiên bản bộ tiêu chí.
- Mã nhóm, mã tiêu chí nguyên tử, điều kiện áp dụng.
- Căn cứ: văn bản, điều/khoản/điểm, phiên bản, ngày hiệu lực, phạm vi loài/hoạt động.
- Bằng chứng: mã tài liệu/ảnh/phiếu thử nghiệm/nhật ký/biên bản quan sát/phỏng vấn; trang/vị trí; người cung cấp; người ghi nhận; thời điểm.
- Dữ liệu OCR nguyên bản, giá trị trích xuất, đơn vị, độ tin cậy và người xác minh.
- Quy tắc đã áp dụng, phiên bản quy tắc, đầu vào, kết quả và giải thích.
- Trạng thái AI nội bộ; ý kiến/chỉnh sửa/xác nhận của công chức/Đoàn.
- Lịch sử thay đổi, người thao tác, thời điểm và dấu vết truy cập.

Không tạo bảng trùng lặp hồ sơ, tài liệu, checklist hiện có chỉ để chứa các trường trên.

## 7. Luồng thao tác công chức điện tử

1. Nhận hồ sơ và xác định cơ sở có hoạt động chăn nuôi/sản xuất ban đầu thực phẩm nguồn gốc động vật trên cạn.
2. Phân loại loài vật nuôi, địa điểm, quy mô, công đoạn và sản phẩm; dừng nếu có giết mổ/sơ chế độc lập chưa phân loại.
3. Xác định phiên bản mẫu BB1.2 và căn cứ pháp lý có hiệu lực tại thời điểm thẩm định.
4. Tạo 10 nhóm chỉ tiêu; kích hoạt tiêu chí điều kiện theo loài và hoạt động thực tế.
5. Đọc tài liệu, trích xuất thông tin nguồn giống, thức ăn, thuốc, đàn nuôi, nước và ghi chép.
6. Đối chiếu văn bản/quy chuẩn đã được xác minh; mọi kết quả phải trỏ đến căn cứ và bằng chứng.
7. Lập danh sách câu hỏi, tài liệu cần xem và điểm cần quan sát tại trại.
8. Tại hiện trường, người thẩm định ghi nhận ảnh/quan sát/phỏng vấn; AI hỗ trợ liên kết và phát hiện mâu thuẫn.
9. Tổng hợp vấn đề theo từng tiêu chí; phân biệt thiếu bằng chứng, mâu thuẫn, dấu hiệu không phù hợp và nội dung không áp dụng.
10. Lập dự thảo báo cáo/biên bản; Trưởng đoàn và thành viên có trách nhiệm xác nhận Đạt/Không đạt, nội dung và thời hạn khắc phục.
11. Lưu hồ sơ gốc, bằng chứng, phiên bản căn cứ, lịch sử chỉnh sửa và đầu ra.

## 8. Bộ kiểm thử chấp nhận tối thiểu

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB12-T01 | Hồ sơ không xác định địa chỉ/ranh giới trại | CHƯA ĐỦ BẰNG CHỨNG; không tự đánh giá địa điểm |
| BB12-T02 | Trại có nguồn ô nhiễm lân cận nhưng chưa xác minh đường truyền | CẦN XÁC MINH; không dùng khoảng cách tự đặt |
| BB12-T03 | Cơ sở nuôi hai loài, dùng chung nhật ký không phân biệt đàn | Cảnh báo không đủ khả năng truy xuất theo loài/đàn |
| BB12-T04 | Con giống tự nhân giống tại cơ sở | Không yêu cầu hóa đơn mua; yêu cầu xác minh đàn bố mẹ và hồ sơ liên quan |
| BB12-T05 | Hồ sơ con giống thiếu giấy kiểm dịch nhưng chưa xác định trường hợp có bắt buộc | CẦN XÁC MINH; không tự kết luận vi phạm |
| BB12-T06 | Thức ăn không đọc được nhãn/lô | Báo lỗi OCR, không đoán tên hoặc thành phần |
| BB12-T07 | Cơ sở tự phối trộn thức ăn nhưng không có công thức/hồ sơ | Kích hoạt tiêu chí phối trộn; cảnh báo thiếu bằng chứng |
| BB12-T08 | Thuốc thú y có trong kho nhưng hết hạn | Cảnh báo, yêu cầu xác minh tình trạng và cách quản lý |
| BB12-T09 | Thuốc sử dụng không đúng loài/đối tượng ghi trên nhãn | Cảnh báo dấu hiệu không phù hợp, trích nhãn và dữ liệu nguồn |
| BB12-T10 | Không có nhật ký thời gian ngừng thuốc | Không tự xác nhận đủ thời gian; CẦN XÁC MINH |
| BB12-T11 | Vật nuôi có dấu hiệu bệnh | Không chẩn đoán; đề xuất ghi nhận và chuyển người có chuyên môn thú y |
| BB12-T12 | Vật nuôi bệnh không được cách ly theo bằng chứng hiện trường | Cảnh báo nhóm 6; cần Đoàn xác nhận |
| BB12-T13 | Có xác vật nuôi chết nhưng không có hồ sơ xử lý | Cảnh báo nhóm 6/7; không tự hướng dẫn xử lý ngoài quy định |
| BB12-T14 | Thiết bị bẫy động vật gây hại han gỉ, không vệ sinh được | Cảnh báo nhóm 7 |
| BB12-T15 | Rãnh thoát nước đọng, rò rỉ | Cảnh báo nhóm 7; yêu cầu bằng chứng hiện trường |
| BB12-T16 | Kết quả nước uống không ghi vị trí lấy mẫu | Không tự đối chiếu đạt; CẦN XÁC MINH |
| BB12-T17 | Dùng QCVN cũ hoặc chưa xác minh hiệu lực | Khóa quy tắc, không dùng để kết luận |
| BB12-T18 | Người lao động thời vụ không nằm trong danh sách | Cảnh báo thiếu phạm vi nhân sự được kiểm tra |
| BB12-T19 | Nhật ký nhập đàn, chết, xuất bán không cân đối | Cảnh báo mâu thuẫn số liệu; không kết luận gian lận |
| BB12-T20 | Cơ sở chăn nuôi có giết mổ tập trung tại cùng địa điểm | Dừng điều hướng tự động; yêu cầu xác định mẫu/phạm vi |
| BB12-T21 | Có hồ sơ tập huấn/khám sức khỏe nhưng không xác định được đối tượng áp dụng | CẦN XÁC MINH; không mặc định hợp lệ |
| BB12-T22 | AI đưa nhận xét không có bằng chứng/trang/vị trí | Không cho đưa nhận xét vào dự thảo kết luận |
| BB12-T23 | Cơ sở khai không dùng thuốc nhưng kho còn thuốc và có nhật ký mua | MÂU THUẪN; yêu cầu xác minh |
| BB12-T24 | Chỉ có tài liệu giấy, không có bằng chứng hiện trường | Chỉ cho đánh giá trên hồ sơ; không tạo trạng thái đã xác minh thực tế |

## 9. Danh mục pháp lý phải xác minh trước khi bật cấu hình

1. **Luật An toàn thực phẩm:** đối chiếu chính xác các điều khoản được mẫu dẫn chiếu (Điều 11 khoản 2, khoản 3; Điều 19 khoản 1 điểm a, c, d, đ, e; Điều 23 khoản 1 điểm a, b, c, d, đ, e) theo bản hiện hành và sửa đổi.
2. **Luật Chăn nuôi và văn bản hướng dẫn:** xác định điều kiện chăn nuôi theo loài/quy mô, quản lý giống vật nuôi, thức ăn, mật độ/định mức (nếu có), hồ sơ bắt buộc.
3. **Luật Thú y và văn bản hướng dẫn:** kiểm dịch, vận chuyển, phòng chống dịch bệnh, tiêm phòng, cách ly, xử lý động vật chết, vệ sinh thú y và điều kiện xuất bán.
4. **Thức ăn chăn nuôi:** danh mục/cơ chế lưu hành hiện hành; chất cấm, phụ gia, nguyên liệu, điều kiện tự phối trộn, nhãn và trách nhiệm cơ sở.
5. **Thuốc thú y:** danh mục thuốc được phép lưu hành, chất cấm/hạn chế, điều kiện sử dụng, nhãn, thời gian ngừng thuốc, quản lý thuốc hết hạn.
6. **Nước uống cho vật nuôi:** BB1.2 dẫn QCVN 01-39:2011/BNNPTNT. Cổng Cục Thú y hiện liệt kê quy chuẩn này ở trạng thái còn hiệu lực; Cổng Chính phủ đã có trả lời giải thích quy chuẩn không bị bãi bỏ bởi việc thay thế Thông tư 33/2011. Tuy nhiên, trước khi cấu hình phải kiểm tra lại văn bản sửa đổi/thay thế và chỉ tiêu cụ thể tại ngày thẩm định.
7. **Môi trường:** xác định quy định môi trường, giấy phép/đăng ký môi trường, quy chuẩn nước thải và nghĩa vụ theo loại hình/quy mô; không mặc định một quy chuẩn xả thải.
8. **Hóa chất vệ sinh/sát trùng:** xác minh danh mục/điều kiện sử dụng theo đúng mục đích; phân biệt thuốc thú y, hóa chất khử trùng và chất tẩy rửa.
9. **Người lao động:** xác minh yêu cầu khám sức khỏe, kiến thức ATTP, bảo hộ và đối tượng áp dụng; không chuyển trường thông tin cũ trong biên bản thành thành phần hồ sơ TTHC ban đầu.
10. **Thẩm quyền và quy trình địa phương:** xác minh quyết định hiện hành của UBND tỉnh Phú Thọ giao cơ quan chuyên môn thực hiện TTHC; không mặc định từ tên đơn vị.

Mỗi căn cứ được cấu hình phải lưu số hiệu, tên văn bản, cơ quan ban hành, điều/khoản/điểm, ngày ban hành, ngày hiệu lực, trạng thái hiệu lực, văn bản sửa đổi/thay thế, phạm vi loài/hoạt động, liên kết bản gốc và người phê duyệt.

## 10. Tiêu chí nghiệm thu BB1.2

Chỉ xem xét bật cấu hình khi:
- Đúng phạm vi sản xuất ban đầu nguồn gốc động vật trên cạn; phân biệt được chăn nuôi với giết mổ/sơ chế/chế biến.
- Có đủ 10 nhóm theo mẫu BB1.2, không tự ý thêm hoặc bỏ nhóm.
- Mỗi tiêu chí nguyên tử có điều kiện áp dụng, bằng chứng, phương pháp, căn cứ và cách xử lý thiếu dữ liệu.
- Quy tắc theo loài, đàn, thuốc, thức ăn, nước uống, dịch bệnh và chất thải đã được kiểm thử.
- Không tự tạo định mức, danh mục, liều dùng, thời gian ngừng thuốc hoặc ngưỡng xả thải.
- Không có nhận xét AI không dẫn đến bằng chứng nguồn; bảo toàn tài liệu gốc và OCR.
- Không tự đánh dấu Đạt/Không đạt; không tự chẩn đoán bệnh, quyết định lấy mẫu, xác định thời hạn khắc phục hoặc kết luận chính thức.
- Tất cả BB12-T01..T24 được kiểm thử và có kết quả kiểm thử, người kiểm thử, phiên bản quy tắc.
- Căn cứ pháp lý ở mục 9 được xác minh và phê duyệt.
- Đã đối chiếu mô hình dữ liệu hiện có; không tạo bảng hồ sơ/tài liệu/checklist trùng lặp.

## 11. Những việc chưa thực hiện

- Chưa khóa toàn bộ quy chuẩn, danh mục, chỉ tiêu và ngưỡng kỹ thuật theo từng loài.
- Chưa cấu hình bộ quy tắc chạy thật.
- Chưa xác minh đầy đủ quyết định phân công thẩm quyền của tỉnh Phú Thọ.
- Chưa tạo schema, migration, API hoặc mã nguồn.
- Chưa thay đổi Supabase, Vercel, Production hoặc bất kỳ môi trường vận hành nào.

## 12. Nguồn tham chiếu

1. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB1.2 và hướng dẫn: https://datafiles.chinhphu.vn/cpp/files/vbpq/2024/12/17-bnnptnt.signed.pdf
2. Cổng Văn bản Chính phủ – Thông tư 17/2024/TT-BNNPTNT: https://vanban.chinhphu.vn/?classid=1&docid=212116&pageid=27160&typegroupid=6
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT: https://vanban.chinhphu.vn/?docid=219564&pageid=27160
4. Cục Thú y – danh mục tiêu chuẩn, quy chuẩn; kết quả tra cứu QCVN 01-39:2011/BNNPTNT: https://cucthuy.gov.vn/en/web/guest/tieu-chuan-quy-chuan
5. Cổng Chính phủ – giải thích tình trạng QCVN 01-39:2011/BNNPTNT: https://baochinhphu.vn/quy-chuan-ve-sinh-nuoc-dung-trong-chan-nuoi-van-con-hieu-luc-102294819.htm

**Lưu ý:** Bảng tiêu chí nguyên tử là bản phân rã nghiệp vụ phục vụ thiết kế phần mềm, không phải văn bản quy phạm pháp luật, không thay mẫu BB1.2 chính thức và không thay đánh giá của Đoàn thẩm định.
