# BB2.6 — Phiếu định danh sản phẩm muối và công đoạn sản xuất/chế biến

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: safety-review/attp-audit-hardening
- Phiên bản: 1.0 — tài liệu bổ sung chuyên biệt cho BB2.6
- Ngày lập: 02/12/2026
- Trạng thái: MẪU THU THẬP DỮ LIỆU VÀ ĐỊNH TUYẾN SƠ BỘ — CHƯA PHÊ DUYỆT PHÁP LÝ, CHƯA ĐƯỢC DÙNG ĐỂ TỰ ĐỘNG KẾT LUẬN
- Tài liệu liên kết:
  - ATTP-V1-facility-classification-and-template-routing.md: phân loại cơ sở và điều hướng 14 mẫu ở cấp tổng thể.
  - ATTP-V1-BB2.6-legal-basis-and-salt-product-matrix.md: ma trận căn cứ kỹ thuật theo nhóm sản phẩm muối.
  - ATTP-V1-BB2.6-line-by-line-crosswalk.md: đối chiếu mẫu BB2.6 và hướng dẫn.
  - ATTP-V1-BB2.6-programmable-criteria.md: bộ tiêu chí nguồn BB2.6.

## 1. Mục đích, phạm vi và nguyên tắc không trùng lặp

Tài liệu này bổ sung phiếu định danh ở cấp từng sản phẩm/SKU và từng công đoạn để làm đầu vào xác định nhánh căn cứ kỹ thuật của BB2.6. Tài liệu không thay thế bộ điều hướng cơ sở toàn hệ thống và không viết lại 89 mã tiêu chí, 18 SOP hoặc crosswalk BB2.6.

Phân biệt ba tầng dữ liệu:

1. Cơ sở/địa điểm/hoạt động: quản lý theo tài liệu phân loại cơ sở hiện có.
2. Sản phẩm/SKU/lô: xác định bản chất, thành phần, mục đích sử dụng, nhãn, công bố, quy cách và bằng chứng.
3. Công đoạn/đơn vị thực hiện: xác định dây chuyền, địa điểm, chủ thể trực tiếp thực hiện hoặc thuê ngoài, đầu vào/đầu ra và điểm kiểm soát.

Nguyên tắc bắt buộc:

- Không định danh sản phẩm chỉ từ tên thương mại, tên đăng ký kinh doanh hoặc lời khai.
- Không dùng riêng mã HS để kết luận bản chất sản phẩm hoặc phạm vi quy chuẩn. Mã HS là dữ liệu đối chiếu, phải kiểm tra hồ sơ phân loại hàng hóa và danh mục thuế/xuất nhập khẩu có hiệu lực tại thời điểm liên quan.
- Không mặc định mọi sản phẩm có tên “muối ăn”, “muối tinh”, “muối i-ốt”, “muối gia vị” đều cùng một nhánh quy chuẩn.
- Không suy đoán thành phần, dạng i-ốt, phụ gia, tỷ lệ phối trộn, công đoạn hoặc mục đích sử dụng khi hồ sơ không thể hiện.
- Một cơ sở có nhiều SKU hoặc dây chuyền thì lập bản ghi riêng; không gộp dữ liệu của SKU này sang SKU khác.
- Dịch vụ thuê ngoài phải ghi rõ bên thực hiện, địa điểm, phạm vi trách nhiệm và hồ sơ chứng minh; không mặc định cơ sở phải sở hữu phương tiện/kho/thiết bị thuê.
- Kết quả định tuyến chỉ là đề xuất có điều kiện. Công chức phải xác nhận trước khi chọn căn cứ và tiêu chí áp dụng.
- Thiếu/mâu thuẫn dữ liệu phải trả về trạng thái chưa đủ dữ liệu/cần xác minh; không tự chuyển thành “đạt”.

## 2. Phiếu thu thập dữ liệu định danh sản phẩm

Mỗi SKU/sản phẩm thương mại lập một phiếu. Các trường không có thông tin để trống và gắn trạng thái “CHƯA CUNG CẤP”, không tự điền.

### 2.1. Định danh và mục đích sử dụng

| Trường | Dữ liệu cần thu thập | Bằng chứng ưu tiên |
|---|---|---|
| Mã bản ghi sản phẩm | Mã nội bộ duy nhất do hồ sơ/cơ sở cung cấp | Danh mục sản phẩm |
| Tên thương mại | Tên in trên nhãn và tên đang kinh doanh | Nhãn/bao bì thực tế |
| Tên kỹ thuật/bản chất | Muối NaCl; muối tinh; muối thực phẩm; hỗn hợp gia vị; sản phẩm khác | Công thức, tiêu chuẩn công bố, phiếu thử nghiệm |
| Mục đích sử dụng | Ăn trực tiếp; chế biến thực phẩm; nguyên liệu sản xuất; công nghiệp/phi thực phẩm; mục đích khác | Nhãn, công bố, hợp đồng, hướng dẫn sử dụng |
| Đối tượng khách hàng | Người tiêu dùng; cơ sở chế biến thực phẩm; cơ sở công nghiệp; khách hàng khác | Hợp đồng/đơn hàng |
| Trạng thái sản phẩm | Nguyên liệu; bán thành phẩm; thành phẩm; sản phẩm phối trộn | Sơ đồ quy trình, hồ sơ sản xuất |
| Dạng vật lý | Tinh thể/hạt/bột/dung dịch/khác | Mô tả kỹ thuật, ảnh/quan sát |
| SKU/quy cách | Khối lượng tịnh, bao gói, số SKU | Nhãn và quy cách đóng gói |
| Thị trường | Trong nước; xuất khẩu; cả hai | Hợp đồng, hồ sơ xuất khẩu |
| Mã HS khai báo | Mã, mô tả, thời điểm, người khai | Tờ khai hải quan/văn bản phân loại nếu có |
| Nhóm sản phẩm cơ sở đề nghị | BB2.6 hoặc nhóm khác, kèm lý do | Đơn đề nghị/bản thuyết minh |

### 2.2. Nguồn nguyên liệu và truy xuất

| Trường | Dữ liệu cần thu thập | Bằng chứng |
|---|---|---|
| Nguồn muối/nguyên liệu chính | Nước biển; nước mặn ngầm; mỏ muối; muối thô mua ngoài; nguồn khác | Hồ sơ vùng/nguồn, hợp đồng, hóa đơn |
| Nhà cung cấp | Tên, địa chỉ, mã số (nếu có) | Hợp đồng, hóa đơn, hồ sơ nhà cung cấp |
| Loại nguyên liệu nhận | Muối thô, muối đã rửa, muối tinh, dung dịch muối, nguyên liệu khác | Phiếu nhập, tiêu chuẩn nguyên liệu |
| Lô nguyên liệu | Mã lô, ngày nhận, khối lượng, phương tiện | Phiếu nhập kho, chứng từ giao nhận |
| Chỉ tiêu/phiếu kiểm nghiệm | Chỉ tiêu, kết quả, phương pháp, ngày thử, mẫu/lô | Phiếu thử nghiệm gốc |
| Điều kiện bảo quản nguyên liệu | Khu vực, bao gói, kiểm soát ẩm/nhiễm bẩn | Hồ sơ kho, quan sát thực tế |
| Truy xuất ngược | Từ thành phẩm về lô nguyên liệu/nhà cung cấp | Hồ sơ truy xuất |
| Truy xuất xuôi | Từ lô nguyên liệu đến SKU/lô thành phẩm/khách hàng | Lệnh sản xuất, xuất kho |

### 2.3. Thành phần và công thức

| Trường | Dữ liệu cần thu thập | Quy tắc |
|---|---|---|
| Hàm lượng NaCl công bố | Giá trị, đơn vị, cơ sở tính (chất khô/khối lượng) | Không tự quy đổi nếu thiếu cơ sở |
| Độ ẩm | Giá trị công bố/kết quả thử | Ghi riêng giá trị công bố và kết quả thử |
| Thành phần khác | Tên chất, hàm lượng, chức năng | Không suy luận từ tên thương mại |
| Có bổ sung i-ốt? | Có/không/chưa rõ | Phải có công thức/nhãn/bằng chứng |
| Dạng hợp chất i-ốt | Ghi đúng dạng được hồ sơ chứng minh (ví dụ KIO3 nếu hồ sơ ghi) | Không tự thay bằng KI hoặc dạng khác |
| Hàm lượng i-ốt | Giá trị, đơn vị, cơ sở tính, thời điểm kiểm nghiệm | Không nhập ngưỡng pháp lý vào trường dữ liệu sản phẩm |
| Phụ gia/chất chống vón | Tên, mã INS nếu được khai báo, chức năng, tỷ lệ | Xác minh danh mục và điều kiện sử dụng theo quy định hiện hành |
| Chất hỗ trợ chế biến | Tên, mục đích, công đoạn, khả năng tồn dư | Không đồng nhất chất hỗ trợ với phụ gia |
| Thành phần phối trộn | Từng thành phần và tỷ lệ | Bắt buộc đối với sản phẩm hỗn hợp/gia vị |
| Thay đổi công thức | Ngày hiệu lực, phiên bản trước/sau, người phê duyệt | Mỗi công thức là một phiên bản có lịch sử |

### 2.4. Công đoạn và dây chuyền

Với từng công đoạn, ghi một dòng theo đúng thứ tự thực tế. Danh mục dưới đây là gợi ý thu thập, không phải khẳng định mọi cơ sở đều phải có toàn bộ công đoạn.

| STT | Công đoạn có thể phát sinh | Có/Không | Thực hiện tại đâu | Chủ thể thực hiện | Thuê ngoài? | Đầu vào/đầu ra | Bằng chứng |
|---:|---|---|---|---|---|---|---|
| 1 | Sản xuất muối ban đầu/thu hoạch |  |  |  |  |  |  |
| 2 | Tiếp nhận/thu gom nguyên liệu |  |  |  |  |  |  |
| 3 | Rửa/làm sạch |  |  |  |  |  |  |
| 4 | Hòa tan/tạo dung dịch |  |  |  |  |  |  |
| 5 | Lọc/lắng |  |  |  |  |  |  |
| 6 | Kết tinh/cô đặc |  |  |  |  |  |  |
| 7 | Ly tâm/tách nước |  |  |  |  |  |  |
| 8 | Sấy/làm khô |  |  |  |  |  |  |
| 9 | Nghiền/sàng/phân cỡ |  |  |  |  |  |  |
| 10 | Tinh chế/tinh luyện |  |  |  |  |  |  |
| 11 | Bổ sung i-ốt/vi chất |  |  |  |  |  |  |
| 12 | Phối trộn gia vị/phụ gia |  |  |  |  |  |  |
| 13 | Đóng gói/dán nhãn |  |  |  |  |  |  |
| 14 | Bảo quản/lưu kho |  |  |  |  |  |  |
| 15 | Vận chuyển/giao hàng |  |  |  |  |  |  |

Quy tắc ghi nhận: “Không” phải có xác nhận của cơ sở hoặc căn cứ hồ sơ; “Chưa rõ” không được hiểu là “Không”. Công đoạn thuê ngoài phải ghi tên đơn vị, địa chỉ thực hiện, hợp đồng, tiêu chuẩn dịch vụ, hồ sơ giao nhận và trách nhiệm kiểm soát của cơ sở.

### 2.5. Nước, bao bì, kho và vận chuyển

**Nước:** lập bản ghi riêng theo từng nguồn và mục đích: nước tham gia chế biến; nước tiếp xúc trực tiếp với sản phẩm/thiết bị; nước vệ sinh; nước sinh hoạt. Ghi nguồn cấp, xử lý tại chỗ/thuê ngoài, điểm sử dụng, tần suất lấy mẫu, chỉ tiêu, phương pháp và phiếu thử nghiệm. Không chọn quy chuẩn nước chỉ dựa vào tên “nước sạch”; phải xác định mục đích sử dụng và quy định áp dụng.

**Bao bì:** ghi vật liệu tiếp xúc trực tiếp, lớp bao bì, nhà cung cấp, quy cách, hồ sơ phù hợp/kiểm nghiệm (nếu thuộc trường hợp yêu cầu), điều kiện bảo quản và bằng chứng truy xuất. Không tự yêu cầu một chứng nhận cụ thể nếu chưa xác định căn cứ bắt buộc.

**Kho/vận chuyển:** ghi kho thuộc cơ sở hay thuê; loại kho; điều kiện bảo quản; phương tiện thuộc sở hữu hay thuê; hợp đồng; trách nhiệm vệ sinh, chống nhiễm bẩn, giao nhận và truy xuất.

### 2.6. Hồ sơ sản phẩm, nhãn và kiểm nghiệm

| Hồ sơ | Trường cần trích xuất | Kiểm soát |
|---|---|---|
| Bản tự công bố/hồ sơ sản phẩm (nếu thuộc diện) | Số/ngày, chủ thể, tên sản phẩm, công thức, chỉ tiêu | Đối chiếu đúng SKU và phiên bản |
| Tiêu chuẩn cơ sở/tiêu chuẩn áp dụng | Mã, phiên bản, ngày ban hành | Không coi tiêu chuẩn cơ sở thay thế QCVN bắt buộc |
| Nhãn/bao bì | Tên, thành phần, định lượng, NSX/HSD, hướng dẫn, cảnh báo, chủ thể chịu trách nhiệm | Lưu ảnh hai mặt và bản nhãn gốc |
| Phiếu kiểm nghiệm | Mẫu, lô, ngày lấy mẫu, ngày thử, chỉ tiêu, kết quả, phương pháp, đơn vị thử | Đánh giá tính đại diện; không coi một phiếu là đại diện mọi lô |
| Hồ sơ sản xuất | Lệnh sản xuất, công thức, nhật ký lô, sản lượng | Đối chiếu đầu vào/đầu ra |
| Hồ sơ khiếu nại/thu hồi | Mã lô, nguyên nhân, xử lý, khách hàng | Truy xuất và lịch sử khắc phục |

## 3. Ma trận định tuyến sơ bộ — chỉ là nhánh kiểm tra, không phải kết luận

| Tình huống nhận diện | Hướng xem xét ban đầu | Điểm dừng bắt buộc |
|---|---|---|
| Muối thực phẩm đúng định nghĩa/phạm vi QCVN 01-193:2021/BNNPTNT | Đối chiếu QCVN 01-193; quy chuẩn này mô tả muối thực phẩm bổ sung i-ốt dùng ăn trực tiếp/chế biến thực phẩm | Xác nhận thành phần, mục đích, nhãn, hồ sơ và phiên bản căn cứ |
| Muối tinh đúng định nghĩa/phạm vi QCVN 01-194:2021/BNNPTNT | Đối chiếu QCVN 01-194 | Không chỉ dựa tên “muối tinh”; xác minh sản phẩm đã qua chế biến và phạm vi áp dụng |
| Muối thực phẩm có bổ sung i-ốt | Xem xét đồng thời nội dung QCVN 01-193, QCVN 9-1:2011/BYT và yêu cầu về hợp chất bổ sung i-ốt theo QCVN 3-6:2011/BYT được QCVN 01-193 viện dẫn | Không tự hợp nhất/ghi đè chỉ tiêu; rà soát phiên bản và văn bản thay thế trước khi khóa |
| Muối tinh có phụ gia | Đối chiếu yêu cầu phụ gia trong QCVN 01-194 và văn bản quản lý phụ gia hiện hành | Xác minh từng phụ gia, chức năng, nhóm thực phẩm, mức dùng và điều kiện |
| Muối gia vị/hỗn hợp/phối trộn | Chưa tự động định tuyến sang QCVN 01-193 hoặc 01-194 | Công chức xác minh bản chất sản phẩm, công thức, nhóm thực phẩm, mục đích và quy chuẩn liên quan |
| Muối công nghiệp/phi thực phẩm | Không tự động định tuyến vào nhánh ATTP chỉ vì thành phần chính là NaCl | Xác minh mục đích sử dụng và phạm vi quản lý |
| Muối thô/hoạt động sản xuất muối ban đầu | Xem xét ranh giới BB2.8 và BB2.6 theo hoạt động/công đoạn thực tế | Tách công đoạn sản xuất ban đầu với tinh chế/chế biến/đóng gói |
| Chỉ mua bán muối, không sản xuất/chế biến | Xem xét BB2.7 theo hoạt động kinh doanh | Không gán BB2.6 chỉ vì sản phẩm là muối |
| Cơ sở vừa sản xuất ban đầu, vừa tinh chế/chế biến, vừa kinh doanh | Ghi nhận từng hoạt động, địa điểm, chủ thể, SKU và công đoạn; lập các mẫu ứng viên | Công chức xác định phạm vi, mẫu áp dụng và cách tổ chức thẩm định; không tự chạy đồng thời |
| Mã HS và bản chất sản phẩm không khớp | Gắn cờ mâu thuẫn | Dừng định tuyến; yêu cầu hồ sơ phân loại/giải trình và công chức xác minh |

### Lưu ý đặc biệt về mã HS

QCVN 01-193 nêu mã HS 25010010 hoặc 2501.00.91 tại phần giải thích muối thực phẩm; QCVN 01-194 nêu mã HS 2501.0092 tại phần giải thích muối tinh. Tuy nhiên, danh mục hàng hóa kiểm tra chuyên ngành được công bố sau đó có thể thể hiện mã HS khác. Vì vậy phiếu phải lưu mã theo văn bản nguồn, mã cơ sở khai báo, mã trong danh mục chuyên ngành tại thời điểm kiểm tra và tài liệu phân loại; không tự sửa hoặc tự chọn một mã làm mã duy nhất. Mâu thuẫn mã HS là điểm cần xác minh pháp lý/chuyên ngành, không phải lý do tự kết luận sản phẩm thuộc/không thuộc QCVN.

## 4. Trạng thái dữ liệu và quy tắc xác thực

Mỗi trường dữ liệu dùng một trong các trạng thái:

- DA_CO_BANG_CHUNG: có tài liệu/quan sát gắn nguồn.
- CO_LOI_KHAI: chỉ có lời khai, chưa có tài liệu xác minh.
- CHUA_CUNG_CAP: chưa có dữ liệu.
- KHONG_AP_DUNG_CO_GIAI_TRINH: cơ sở khai không áp dụng, có lý do và người xác nhận.
- MAU_THUAN: các nguồn dữ liệu không thống nhất.
- CAN_CONG_CHUC_XAC_MINH: cần xác minh nghiệp vụ/pháp lý.

Quy tắc:

1. Mọi giá trị trích xuất phải liên kết tệp nguồn, trang/vị trí, đoạn/ảnh, thời điểm tải, người tải và độ tin cậy OCR.
2. Giá trị do AI trích xuất không được coi là dữ kiện đã xác nhận cho đến khi có người kiểm tra hoặc bằng chứng có thể kiểm chứng theo quy trình được duyệt.
3. Khi nhãn, công thức, hồ sơ công bố, phiếu thử nghiệm và mã HS không thống nhất, phải hiển thị đồng thời các giá trị, không tự chọn giá trị thuận tiện.
4. Không có đủ dữ liệu định danh thì không tính toán/đối chiếu ngưỡng kỹ thuật.
5. “Không áp dụng” phải có lý do, căn cứ và người xác nhận; không quy đổi thành “đạt”.
6. Sửa công thức, nhà cung cấp, nguồn nguyên liệu, công đoạn hoặc nhãn phải tạo phiên bản mới, không ghi đè lịch sử.
7. Phiếu kiểm nghiệm phải gắn đúng SKU/lô/mẫu/thời điểm; đánh dấu rõ giới hạn đại diện của mẫu.
8. AI chỉ đưa ra cảnh báo và danh sách cần xác minh; công chức xác nhận định danh, phạm vi quy chuẩn và tiêu chí áp dụng.

## 5. Đầu ra bắt buộc của bước định danh

Mỗi sản phẩm/SKU phải tạo tối thiểu:

1. Bản ghi định danh sản phẩm: tên thương mại, bản chất, mục đích, thành phần, SKU, nhãn, hồ sơ công bố và mã HS kèm trạng thái bằng chứng.
2. Sơ đồ dòng công đoạn: thứ tự công đoạn, địa điểm, đơn vị thực hiện, công đoạn thuê ngoài, đầu vào/đầu ra.
3. Ma trận trách nhiệm: cơ sở, nhà cung cấp, nhà gia công, đơn vị kho/vận chuyển, người chịu trách nhiệm kiểm soát.
4. Bản đồ hồ sơ bằng chứng: mỗi thông tin liên kết đến tài liệu/trang/ảnh/phiếu thử nghiệm/lô.
5. Đề xuất định tuyến căn cứ: nhánh quy chuẩn có khả năng áp dụng, điều kiện áp dụng, điểm chưa rõ và lý do dừng.
6. Phiếu xác nhận của công chức: kết quả rà soát, căn cứ đã chọn, nội dung loại trừ, người xác nhận, ngày giờ và phiên bản.

Không phát sinh kết luận chính thức Đạt/Không đạt từ phiếu định danh này.

## 6. Bộ kiểm thử chấp nhận

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| SALT-ID-01 | Hồ sơ có tên thương mại “muối ăn” nhưng không có công thức/nhãn | CHƯA ĐỦ DỮ LIỆU; không chọn QCVN tự động |
| SALT-ID-02 | Hồ sơ chứng minh muối thực phẩm bổ sung i-ốt, dùng ăn trực tiếp/chế biến | Đề xuất nhánh QCVN 01-193 và căn cứ được viện dẫn; chờ công chức xác nhận |
| SALT-ID-03 | Sản phẩm được khai là muối tinh, có quy trình chế biến và hồ sơ thành phần | Đề xuất kiểm tra phạm vi QCVN 01-194; không kết luận chỉ từ tên |
| SALT-ID-04 | Mã HS khai báo không khớp mã nêu trong QCVN/danh mục chuyên ngành | MAU_THUAN; dừng và yêu cầu xác minh |
| SALT-ID-05 | Muối công nghiệp, nhãn ghi không dùng cho thực phẩm | Không tự định tuyến ATTP; công chức xác minh mục đích/phạm vi |
| SALT-ID-06 | Muối gia vị có nhiều thành phần | Không tự áp QCVN muối tinh/muối thực phẩm cho toàn bộ hỗn hợp |
| SALT-ID-07 | Có bổ sung i-ốt nhưng không ghi rõ hợp chất | Yêu cầu công thức/phiếu nguyên liệu; không suy đoán KIO3/KI |
| SALT-ID-08 | Phiếu kiểm nghiệm không ghi mã lô/SKU | Cảnh báo không xác định được tính đại diện; không gắn kết quả vào mọi sản phẩm |
| SALT-ID-09 | Một cơ sở có 5 SKU với 5 công thức khác nhau | Tạo 5 bản ghi sản phẩm độc lập |
| SALT-ID-10 | Cơ sở thuê ngoài công đoạn sấy | Ghi đơn vị/địa điểm/hợp đồng/trách nhiệm; không yêu cầu mặc định cơ sở sở hữu máy sấy |
| SALT-ID-11 | Cơ sở thuê kho và vận chuyển | Tách chủ thể, hợp đồng, trách nhiệm và bằng chứng; không tự chấm không đạt vì không sở hữu |
| SALT-ID-12 | Sơ đồ quy trình ghi có rửa nhưng phỏng vấn khai không rửa | MAU_THUAN; yêu cầu xác minh tại cơ sở |
| SALT-ID-13 | Nước dùng vệ sinh bị gộp chung với nước tham gia chế biến | Yêu cầu tách nguồn/mục đích/điểm sử dụng |
| SALT-ID-14 | Bao bì tiếp xúc trực tiếp và bao bì ngoài không phân biệt | Yêu cầu phân lớp vật liệu và phạm vi tiếp xúc |
| SALT-ID-15 | Sản phẩm có thay đổi công thức nhưng dùng lại phiếu thử nghiệm cũ | Cảnh báo sai phiên bản; yêu cầu xác định phạm vi đại diện |
| SALT-ID-16 | Cơ sở vừa thu hoạch muối vừa tinh chế và đóng gói | Tách công đoạn/địa điểm/chủ thể; xem xét BB2.8 và BB2.6, chờ công chức quyết định |
| SALT-ID-17 | Cơ sở chỉ kinh doanh muối thành phẩm | Đề xuất xem xét BB2.7, không mặc định BB2.6 |
| SALT-ID-18 | Cơ sở khai “không áp dụng” bổ sung i-ốt nhưng nhãn ghi muối i-ốt | MAU_THUAN; không cho qua tự động |
| SALT-ID-19 | Có mã HS nhưng không có hồ sơ công thức/mục đích | Không dùng mã HS đơn độc để định danh |
| SALT-ID-20 | Dữ liệu đầy đủ nhưng chưa có công chức xác nhận | ĐỀ XUẤT ĐỊNH DANH — CHỜ CÔNG CHỨC XÁC NHẬN |

## 7. Điều kiện nghiệm thu tài liệu và điều kiện chuyển bước

Tài liệu được xem là hoàn thành ở mức mẫu thu thập và kiểm soát dữ liệu khi:

- Có đủ trường định danh sản phẩm, nguyên liệu, công thức, công đoạn, nước, bao bì, kho/vận chuyển, hồ sơ và kiểm nghiệm.
- Có phân biệt cơ sở/địa điểm, sản phẩm/SKU/lô và công đoạn/chủ thể thực hiện.
- Có quy tắc bằng chứng, trạng thái dữ liệu, xử lý mâu thuẫn, phiên bản và Human-gate.
- Có tối thiểu 20 tình huống kiểm thử.
- Được liên kết với router tổng thể, ma trận căn cứ BB2.6 và crosswalk hiện hữu.

Chưa đủ điều kiện khóa pháp lý hoặc cấu hình chạy thật cho đến khi có dữ liệu sản phẩm thực tế, xác minh hiệu lực/phạm vi từng căn cứ, xử lý giao nhau QCVN và được người có thẩm quyền phê duyệt.

## 8. Dữ liệu cần yêu cầu cơ sở cung cấp khi áp dụng thực tế

Không tự tạo dữ liệu minh họa thay cho cơ sở. Tối thiểu cần yêu cầu:

1. Danh mục toàn bộ sản phẩm/SKU đang sản xuất/chế biến.
2. Ảnh nhãn/bao bì các mặt và bản nhãn điện tử.
3. Công thức/thành phần và tiêu chuẩn cơ sở hoặc hồ sơ sản phẩm.
4. Sơ đồ quy trình thực tế và mô tả từng công đoạn.
5. Hồ sơ nguồn nguyên liệu, nhà cung cấp, lô nhập và truy xuất.
6. Phiếu kiểm nghiệm có thông tin mẫu/lô, chỉ tiêu, phương pháp và đơn vị thử.
7. Hồ sơ nước theo nguồn và mục đích sử dụng.
8. Hồ sơ bao bì tiếp xúc trực tiếp.
9. Hợp đồng và hồ sơ các công đoạn thuê ngoài/kho/vận chuyển.
10. Mã HS và hồ sơ phân loại hàng hóa nếu có.

## 9. Nguồn căn cứ và giới hạn sử dụng

- Thông tư 08/2021/TT-BNNPTNT ban hành QCVN 01-193:2021/BNNPTNT và QCVN 01-194:2021/BNNPTNT; có hiệu lực từ 04/08/2022. Bản Công báo Chính phủ là nguồn gốc để đối chiếu phạm vi, định nghĩa, chỉ tiêu và phương pháp thử.
- QCVN 01-193:2021/BNNPTNT mô tả muối thực phẩm là muối bổ sung tăng cường vi chất i-ốt dùng ăn trực tiếp và dùng trong chế biến thực phẩm; có viện dẫn QCVN 9-1:2011/BYT về i-ốt và QCVN 3-6:2011/BYT về kali iodat.
- QCVN 01-194:2021/BNNPTNT định nghĩa muối tinh là muối đã qua chế biến, có hàm lượng các chất theo quy chuẩn; văn bản nêu mã HS 2501.0092.
- Danh mục hàng hóa kiểm tra chuyên ngành ban hành sau có thể thể hiện mã HS khác; phải đối chiếu phiên bản danh mục có hiệu lực tại thời điểm thực hiện, không sửa ngược nội dung QCVN và không dùng mã HS độc lập để định danh.
- Các căn cứ trên mới là nguồn định tuyến sơ bộ; trước khi cấu hình cần kiểm tra hiệu lực, sửa đổi/thay thế, văn bản viện dẫn, phạm vi sản phẩm và quy định chuyên ngành khác.

Nguồn Công báo đã kiểm tra: Thông tư 08/2021/TT-BNNPTNT và hai QCVN kèm theo, Công báo Chính phủ số 717+718 ngày 18/08/2021. Bản trực tuyến: https://congbao.chinhphu.vn/tai-ve-van-ban-so-08-2021-tt-bnnptnt-34152-36536?format=pdf

Tài liệu này là công cụ thu thập dữ liệu và hỗ trợ công chức xác minh. Không thay thế văn bản quy phạm pháp luật, không phải ý kiến pháp lý cuối cùng, không thay thế kết quả kiểm tra thực tế và không được dùng để tự động kết luận/cấp giấy.
