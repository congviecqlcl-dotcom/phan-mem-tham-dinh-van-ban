# BB1.3 – Đối chiếu từng dòng biểu mẫu và hướng dẫn với bộ 67 tiêu chí nguyên tử

- Dự án: DocuGuard AI – Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 01/12/2026
- Tài liệu bộ tiêu chí được đối chiếu: `docs/product/ATTP-V1-BB1.3-programmable-criteria.md`
- SHA nguồn tại thời điểm rà soát: `0b9adcde7468e194b3d04efe3b0e072dae5fff52`
- Trạng thái: Đối chiếu nghiệp vụ bước 1; **chưa phải phê duyệt pháp lý hoặc phê duyệt cấu hình chạy thật**.

## 1. Kết quả kiểm tra trước khi thực hiện

Đã kiểm tra trực tiếp nhánh GitHub. Tệp `ATTP-V1-BB1.3-line-by-line-crosswalk.md` **chưa tồn tại** (GitHub trả 404). Tệp bộ tiêu chí BB1.3 đã tồn tại, SHA `0b9adcde7468e194b3d04efe3b0e072dae5fff52`, nội dung 40.018 ký tự.

Kiểm đếm trực tiếp bảng tiêu chí: **67 mã duy nhất**, phân bổ 8 nhóm: 6 + 8 + 8 + 10 + 11 + 8 + 6 + 10. Số lượng này khớp số liệu trong báo cáo kiểm toán chéo. Tài liệu này bổ sung phần đối chiếu nguồn, không thay thế hoặc tạo lại bộ tiêu chí hiện có.

## 2. Nguồn gốc và phạm vi đối chiếu

Nguồn chính là Phụ lục II, mẫu BB1.3 và hướng dẫn thẩm định cơ sở nuôi trồng thủy sản ban hành kèm Thông tư 17/2024/TT-BNNPTNT, bản Công báo Chính phủ số 1325+1326, trang 84–90. Đối chiếu cả biểu mẫu BB1.3 và phần hướng dẫn ngay sau biểu mẫu; không dùng biểu mẫu BB1.4 tàu cá hoặc biểu mẫu nuôi trồng cũ để thay thế.

Nguồn hợp nhất cần áp dụng cùng bối cảnh là 88/2026/VBHN-TT-BNNMT, hợp nhất các sửa đổi gồm TT17/2024, TT17/2025 và TT22/2026. Mẫu BB1.3 vẫn là mẫu thuộc Phụ lục II TT17/2024; các quy định về hồ sơ TTHC, thẩm quyền và quy trình phải đọc theo văn bản sửa đổi/hợp nhất có hiệu lực, không lấy nguyên các trường trong biên bản làm thành phần hồ sơ nộp.

## 3. Đối chiếu 8 nhóm chính thức

| Nhóm | Tên nhóm theo mẫu | Yêu cầu trong hướng dẫn chính thức (tóm lược sát nội dung) | Phương pháp theo hướng dẫn | Điều khoản tham chiếu ghi trong biểu mẫu |
|---|---|---|---|---|
| 1 | Địa điểm của cơ sở nuôi trồng thủy sản | Nằm ở vị trí không bị gây mất an toàn thực phẩm cho thủy sản nuôi bởi nước, chất thải sinh hoạt; chất thải, nguồn gây độc hại của các ngành kinh tế khác hoặc có giải pháp xử lý các nguồn gây nhiễm bảo đảm an toàn thực phẩm đối với thủy sản nuôi. | Khảo sát, đánh giá thực tế vùng nuôi. | Luật ATTP, Điều 23 khoản 1 điểm a (theo biểu mẫu). |
| 2 | Nước cấp | Nguồn nước không bị ảnh hưởng bởi các nguồn xả thải của khu dân cư/bệnh viện/khu công nghiệp hoặc có giải pháp xử lý các nguồn gây nhiễm bảo đảm các yêu cầu về an toàn thực phẩm đối với thủy sản nuôi. | Khảo sát, đánh giá thực tế vùng nuôi. | Luật ATTP, Điều 23 khoản 1 điểm a (theo biểu mẫu). |
| 3 | Con giống | Được sản xuất tại cơ sở có Giấy chứng nhận cơ sở sản xuất, ương dưỡng giống đủ điều kiện theo quy định; có giấy chứng nhận kiểm dịch theo yêu cầu; chất lượng giống bảo đảm yêu cầu với từng đối tượng nuôi. Không nuôi loài thủy sản chưa được phép kinh doanh tại Việt Nam. | Kiểm tra hồ sơ. | Luật ATTP, Điều 23 khoản 1 điểm b (theo biểu mẫu). |
| 4 | Thức ăn, sản phẩm xử lý môi trường nuôi trồng thủy sản | Được sản xuất tại cơ sở sản xuất có Giấy chứng nhận đủ điều kiện sản xuất theo quy định; đã công bố tiêu chuẩn áp dụng, công bố hợp quy theo quy định; còn hạn sử dụng. Vận chuyển, lưu giữ, bảo quản, sử dụng theo hướng dẫn của nhà cung cấp, nhà sản xuất. | Kiểm tra hồ sơ, khảo sát thực tế. | Luật ATTP, Điều 23 khoản 1 điểm b (theo biểu mẫu). |
| 5 | Thuốc thú y thủy sản | Sử dụng thuốc thú y thủy sản theo hướng dẫn của nhà sản xuất, đơn thuốc của cá nhân hành nghề thú y, cơ quan quản lý chuyên ngành thú y; không sử dụng nguyên liệu thuốc thú y để phòng bệnh, chữa bệnh; không sử dụng thuốc thú y không rõ nguồn gốc xuất xứ, thuốc thú y cấm sử dụng, thuốc thú y hết hạn sử dụng, thuốc thú y chưa được phép lưu hành tại Việt Nam. | Kiểm tra hồ sơ, khảo sát thực tế. | Luật ATTP, Điều 23 khoản 1 điểm b (theo biểu mẫu). |
| 6 | Xử lý chất thải | Có nơi chứa, xử lý chất thải và tách biệt với khu vực nuôi hoặc có giải pháp xử lý bảo đảm không làm ảnh hưởng đến môi trường. | Kiểm tra hồ sơ, khảo sát thực tế. | Luật ATTP, Điều 23 khoản 1 điểm d (theo biểu mẫu). |
| 7 | Người trực tiếp sản xuất | Người trực tiếp sản xuất bảo đảm sức khỏe để sản xuất (hướng dẫn mẫu nêu giấy khám sức khỏe hàng năm), được trang bị đầy đủ bảo hộ lao động theo quy định. | Kiểm tra hồ sơ, khảo sát thực tế. | Luật ATTP, Điều 36 khoản 1 điểm đ (theo biểu mẫu; cần rà soát lại tính chính xác/phạm vi viện dẫn trước cấu hình). |
| 8 | Lưu giữ hồ sơ | Lưu giữ hồ sơ về nguồn gốc, xuất xứ giống, thức ăn, thuốc thú y thủy sản, sản phẩm xử lý môi trường nuôi trồng thủy sản trong quá trình nuôi. Hướng dẫn nêu thời gian lưu tối thiểu 03 năm; cơ sở hoạt động dưới 03 năm lưu từ khi bắt đầu sản xuất đến thời điểm kiểm tra. | Kiểm tra hồ sơ. | Luật ATTP, Điều 23 khoản 1 điểm e (theo biểu mẫu). |

Kết quả: 8/8 nhóm trong bộ tiêu chí trùng tên/đúng phạm vi với 8 nhóm của BB1.3. Phương pháp được giữ theo hướng dẫn chính thức: nhóm 1–2 khảo sát thực tế; nhóm 3 kiểm tra hồ sơ; nhóm 4–7 kiểm tra hồ sơ kết hợp khảo sát; nhóm 8 kiểm tra hồ sơ.

## 4. Đối chiếu 67 tiêu chí nguyên tử

Bảng dưới đây nối từng mã tiêu chí đã có với nhóm chính thức, bằng chứng cần thu thập và quy tắc/điểm dừng. Việc phân rã thành 67 mã là **cấu trúc thao tác phần mềm**, không có nghĩa văn bản pháp luật đặt ra 67 nghĩa vụ độc lập. Khi xác định không phù hợp, phải chỉ ra yêu cầu chính thức hoặc căn cứ pháp luật chuyên ngành áp dụng; không được lấy riêng một mã phân rã làm căn cứ kết luận vi phạm.

| Mã tiêu chí | Nhóm BB1.3 | Tiêu chí phân rã đang có | Bằng chứng dự kiến | Cách kiểm tra/điểm dừng |
|---|---:|---|---|---|
| BB13-01-01 | 1 | Xác định đúng vị trí, ranh giới và phạm vi vùng/cơ sở nuôi | Địa chỉ, sơ đồ vùng nuôi, tọa độ nếu có, hồ sơ quyền sử dụng/thuê địa điểm khi liên quan, ảnh thực địa | Đối chiếu hồ sơ với thực địa; không xác định được vùng nuôi thì CHƯA ĐỦ BẰNG CHỨNG |
| BB13-01-02 | 1 | Xác định đối tượng nuôi, diện tích/thể tích và hình thức nuôi tại từng khu vực | Danh mục loài, diện tích ao/bể hoặc số lồng/thể tích, sơ đồ, hồ sơ sản xuất | Không dùng số liệu khai báo thay cho kiểm tra; tách từng khu/loài/hình thức |
| BB13-01-03 | 1 | Nhận diện nguồn nước, nguồn xả thải và hoạt động có khả năng gây ô nhiễm xung quanh | Sơ đồ thủy vực, khảo sát thượng lưu/hạ lưu, ảnh, phỏng vấn, bản đồ khu vực | Nhận diện nước thải sinh hoạt, bệnh viện, khu công nghiệp, nông nghiệp, giao thông thủy, cơ sở sản xuất và nguồn khác |
| BB13-01-04 | 1 | Đánh giá nguy cơ nguồn ô nhiễm đi vào vùng nuôi | Hướng dòng chảy, thủy triều, mùa vụ, vị trí cửa lấy nước, dấu hiệu phát tán | Không suy đoán chỉ từ khoảng cách; yêu cầu người thẩm định xác nhận đường truyền nguy cơ |
| BB13-01-05 | 1 | Có giải pháp ngăn ngừa/kiểm soát nguồn gây nhiễm khi có nguy cơ | Công trình lấy nước, ao lắng, lọc, xử lý, kênh riêng, quy trình, nhật ký vận hành | Kiểm tra công trình có vận hành và phù hợp nguồn ô nhiễm; không chỉ ghi nhận sự hiện diện |
| BB13-01-06 | 1 | Vùng nuôi không bị tác động bởi chất thải hoặc nguồn độc hại làm mất ATTP | Quan sát, hồ sơ môi trường, kết quả kiểm nghiệm nếu có, biên bản/ảnh | Dấu hiệu bất thường phải chuyển công chức/Đoàn đánh giá; AI không kết luận nguyên nhân hoặc mức độ độc hại |
| BB13-02-01 | 2 | Xác định nguồn nước cấp cho từng ao, bể, lồng hoặc khu nuôi | Mô tả nguồn, sơ đồ cấp nước, vị trí lấy nước, ảnh, hồ sơ khai thác/sử dụng nước nếu thuộc diện | Phân biệt nước mặt, nước ngầm, nước biển, nước cấp tập trung, nước tuần hoàn và nguồn khác |
| BB13-02-02 | 2 | Xác định điểm lấy nước và đường dẫn nước vào khu nuôi | Sơ đồ, quan sát cửa lấy nước, kênh/ống dẫn, bơm và công trình đầu mối | Đối chiếu với vị trí nguồn xả thải; kiểm tra khả năng nhiễm chéo |
| BB13-02-03 | 2 | Nguồn nước không chịu ảnh hưởng bất lợi từ nguồn xả thải hoặc có giải pháp xử lý | Khảo sát thực tế, thông tin nguồn thải, công trình xử lý, nhật ký | Không suy ra nước an toàn từ cảm quan; nếu không xác định được ảnh hưởng thì CẦN XÁC MINH |
| BB13-02-04 | 2 | Giải pháp xử lý nước cấp (nếu cần) phù hợp với nguồn nước và đối tượng nuôi | Sơ đồ, thiết bị, vật liệu, quy trình, hồ sơ vận hành và bảo trì | Chỉ kích hoạt khi có xử lý; không tự quy định công nghệ/hoá chất/nồng độ |
| BB13-02-05 | 2 | Hệ thống cấp nước được vận hành và vệ sinh phù hợp | Quan sát kênh/ống, bể chứa, lưới lọc, máy bơm, nhật ký vệ sinh | Ghi nhận rò rỉ, tắc nghẽn, bùn lắng, động vật chết, nguy cơ nhiễm bẩn |
| BB13-02-06 | 2 | Có bằng chứng kiểm tra chất lượng nước khi quy định hoặc nguy cơ yêu cầu | Phiếu thử nghiệm, chỉ tiêu, phương pháp, ngày/giờ, vị trí và người lấy mẫu | Đối chiếu đúng mục đích, quy chuẩn/tiêu chuẩn và thời điểm; không mặc định một bảng chỉ tiêu cho mọi mô hình |
| BB13-02-07 | 2 | Kết quả thử nghiệm đại diện cho nguồn nước và thời điểm nuôi được đánh giá | Vị trí lấy mẫu, thời gian, điều kiện thời tiết/triều, đơn vị thử nghiệm, chuỗi bảo quản mẫu nếu có | Kết quả không rõ vị trí, quá cũ hoặc không đại diện thì không dùng để khẳng định hiện trạng |
| BB13-02-08 | 2 | Có biện pháp ứng phó khi nguồn nước biến động hoặc có cảnh báo ô nhiễm | Quy trình, nhật ký, phương án ngừng cấp/chuyển nguồn, thông báo cơ quan liên quan nếu có | Đánh giá khả năng thực hiện; không buộc có một mẫu phương án cụ thể nếu không có căn cứ |
| BB13-03-01 | 3 | Xác định đúng loài, tên thương mại/tên khoa học khi cần, giai đoạn giống và lô giống | Phiếu giao nhận, hóa đơn nếu có, nhãn/lô, hồ sơ nhà cung cấp, nhật ký thả giống | Không tự xác định loài từ ảnh khi không đủ cơ sở; trường hợp tên địa phương mơ hồ phải xác minh |
| BB13-03-02 | 3 | Xác định cơ sở sản xuất/ương dưỡng giống và nguồn cung cấp | Tên, địa chỉ, mã cơ sở, giấy tờ/tra cứu chính thức, hợp đồng/chứng từ | Đối chiếu với danh sách/cơ sở dữ liệu có thẩm quyền nếu có; không chỉ dựa lời khai |
| BB13-03-03 | 3 | Cơ sở cung cấp giống đáp ứng điều kiện sản xuất/ương dưỡng theo quy định áp dụng | Giấy chứng nhận/giấy tờ pháp lý tương ứng hoặc kết quả tra cứu cơ quan có thẩm quyền | Kiểm tra đúng chủ thể, địa điểm, đối tượng và hiệu lực; không yêu cầu giấy không còn là điều kiện theo pháp luật hiện hành |
| BB13-03-04 | 3 | Hồ sơ kiểm dịch được cung cấp khi lô giống thuộc trường hợp phải kiểm dịch | Giấy chứng nhận kiểm dịch, thông tin lô, tuyến vận chuyển, thời gian | Trước hết xác định nghĩa vụ kiểm dịch theo đối tượng và trường hợp; thiếu dữ liệu thì CẦN XÁC MINH |
| BB13-03-05 | 3 | Loài thủy sản được nuôi không thuộc loài chưa được phép kinh doanh/nuôi theo quy định | Tên loài, nguồn gốc, hồ sơ nhập khẩu/cho phép nếu có, tra cứu danh mục pháp lý | Kiểm tra danh mục loài, điều kiện, mục đích và địa bàn; không kết luận chỉ dựa tên thương mại |
| BB13-03-06 | 3 | Chất lượng giống phù hợp yêu cầu đối với từng đối tượng nuôi | Hồ sơ chất lượng, chỉ tiêu/kiểm tra giống nếu có, hồ sơ nguồn giống, quan sát và ghi nhận của người có chuyên môn | Không tự chẩn đoán bệnh hoặc đánh giá chất lượng giống bằng AI từ ảnh |
| BB13-03-07 | 3 | Số lượng, thời điểm nhập và thả giống được ghi nhận theo từng ao/lồng/vụ | Nhật ký nhập giống, thả giống, mã ao/lồng, số lượng, ngày thả | Đối chiếu số lượng nhận – thả – hao hụt; sai lệch phải nêu rõ |
| BB13-03-08 | 3 | Có khả năng truy ngược lô giống đến nhà cung cấp | Mã lô, chứng từ, liên hệ nhà cung cấp, hồ sơ giao nhận | Thử truy xuất một lô; nếu không liên kết được thì cảnh báo nhóm 8 |
| BB13-04-01 | 4 | Lập danh mục thức ăn đang sử dụng theo loài, giai đoạn và lô | Nhãn, bao bì, tên sản phẩm, nhà sản xuất, số lô, ngày sản xuất/hạn dùng | Đối chiếu kho, nhật ký và thức ăn thực tế; OCR không rõ phải báo lỗi |
| BB13-04-02 | 4 | Lập danh mục sản phẩm xử lý môi trường đang sử dụng và mục đích sử dụng | Nhãn, hướng dẫn, công dụng, nhà sản xuất, lô, hạn dùng | Phân biệt sản phẩm xử lý môi trường với thuốc thú y, hóa chất diệt khuẩn và sản phẩm khác |
| BB13-04-03 | 4 | Xác minh cơ sở sản xuất sản phẩm đáp ứng điều kiện pháp lý áp dụng | Giấy chứng nhận/đăng ký/tra cứu chính thức theo loại sản phẩm | Xác định đúng loại hàng hóa và quy định tại thời điểm sản xuất/lưu thông; không áp cùng thủ tục cho mọi nhóm |
| BB13-04-04 | 4 | Tiêu chuẩn áp dụng/công bố hợp quy được thực hiện khi pháp luật yêu cầu | Bản công bố, hồ sơ hợp quy, chứng nhận/phiếu thử nghiệm nếu thuộc diện | Không coi mọi sản phẩm đều phải có cùng loại hồ sơ; kiểm tra đúng nhóm hàng và thời điểm |
| BB13-04-05 | 4 | Sản phẩm còn hạn sử dụng và bao bì/nhãn nguyên vẹn | Nhãn, lô, ngày sản xuất, hạn dùng, tình trạng bao bì | Cảnh báo hết hạn, mất nhãn, rách/vỡ, không rõ nguồn gốc |
| BB13-04-06 | 4 | Vận chuyển và bảo quản theo hướng dẫn của nhà sản xuất | Kho, phương tiện, nhiệt độ/độ ẩm nếu nhãn yêu cầu, nhật ký | Đối chiếu hướng dẫn cụ thể trên nhãn; không tự đặt nhiệt độ bảo quản |
| BB13-04-07 | 4 | Sử dụng thức ăn phù hợp đối tượng nuôi và hướng dẫn nhà sản xuất | Nhật ký cho ăn, lượng, thời điểm, loài/giai đoạn, nhãn | Không tự đề xuất khẩu phần hoặc liều dùng; cảnh báo sử dụng sai đối tượng |
| BB13-04-08 | 4 | Sử dụng sản phẩm xử lý môi trường đúng mục đích và hướng dẫn | Nhật ký, liều lượng theo nhãn, thời điểm, ao/lồng, người thực hiện | Không tự khuyến nghị liều; so sánh đúng nhãn và quy định hiện hành |
| BB13-04-09 | 4 | Có kiểm soát tồn kho và phân tách sản phẩm | Sổ nhập-xuất-tồn, khu vực lưu giữ, nhãn phân loại | Kiểm tra sản phẩm hết hạn, cấm/hạn chế, lẫn lộn hoặc bảo quản không phù hợp |
| BB13-04-10 | 4 | Có thể liên kết sản phẩm đầu vào với ao/lồng/vụ nuôi | Nhật ký cấp phát, mã ao/lồng, lô sản phẩm, ngày sử dụng | Nếu chỉ có hóa đơn tổng hợp mà không xác định được nơi sử dụng thì cảnh báo hạn chế truy xuất |
| BB13-05-01 | 5 | Xác định cơ sở có sử dụng thuốc thú y thủy sản hay không | Phỏng vấn, kho thuốc, nhật ký, chứng từ mua, hồ sơ điều trị | Nếu khai không sử dụng, đối chiếu kho và nhật ký; không tự kết luận chỉ từ lời khai |
| BB13-05-02 | 5 | Nhận diện đầy đủ thuốc đang lưu giữ/sử dụng | Tên thuốc, hoạt chất, dạng, nhà sản xuất, số đăng ký, lô, hạn dùng, nhãn | Lưu nguyên văn dữ liệu OCR; không đoán hoạt chất khi nhãn mờ |
| BB13-05-03 | 5 | Thuốc có nguồn gốc, xuất xứ rõ ràng | Chứng từ mua, nhà cung cấp, hóa đơn nếu có, thông tin lô | Hóa đơn là một nguồn bằng chứng, không thay xác minh tính hợp pháp của thuốc |
| BB13-05-04 | 5 | Thuốc được phép lưu hành tại Việt Nam tại thời điểm sử dụng | Danh mục/cơ sở dữ liệu chính thức, số đăng ký, trạng thái lưu hành | Kiểm tra phiên bản danh mục và ngày sử dụng; không chỉ dựa nhãn cũ |
| BB13-05-05 | 5 | Không sử dụng thuốc thú y thủy sản thuộc danh mục cấm | Danh mục cấm/hạn chế hiện hành, hồ sơ tồn kho và nhật ký | Khi có dấu hiệu phải nêu nguồn và yêu cầu xác minh; không tự kết luận vi phạm |
| BB13-05-06 | 5 | Không sử dụng thuốc hết hạn hoặc chưa được phép lưu hành | Nhãn, hạn dùng, số đăng ký và hồ sơ tra cứu | Cảnh báo rõ từng sản phẩm/lô và vị trí bằng chứng |
| BB13-05-07 | 5 | Không sử dụng nguyên liệu thuốc thú y để phòng bệnh/chữa bệnh | Quan sát kho, bao bì nguyên liệu, chứng từ, nhật ký, phỏng vấn | Phân biệt nguyên liệu, thành phẩm thuốc, phụ gia và hóa chất khác; chuyển người có chuyên môn |
| BB13-05-08 | 5 | Việc sử dụng tuân thủ hướng dẫn của nhà sản xuất/đơn thuốc hợp lệ | Nhãn, đơn thuốc, người kê, nhật ký, ao/lồng, liều, thời điểm | Không tự kê đơn, chẩn đoán, tính liều hoặc thay người hành nghề thú y |
| BB13-05-09 | 5 | Ghi nhận thời gian ngừng sử dụng thuốc trước thu hoạch khi áp dụng | Nhãn/hướng dẫn, ngày dùng, ngày thu hoạch, mã ao/lồng/vụ | Không tự xác nhận nếu thiếu ngày, thiếu hướng dẫn hoặc không liên kết được lô |
| BB13-05-10 | 5 | Thuốc được bảo quản và quản lý tồn kho phù hợp | Tủ/kho, điều kiện trên nhãn, sổ nhập-xuất-tồn, phân tách | Cảnh báo thuốc hết hạn, mất nhãn, bao bì hư hỏng, lẫn với thức ăn |
| BB13-05-11 | 5 | Có biện pháp quản lý thuốc thừa/hết hạn và bao bì sau sử dụng | Khu lưu giữ, quy trình, hồ sơ bàn giao/xử lý nếu thuộc diện | Không hướng dẫn đổ bỏ ra ao, kênh hoặc môi trường |
| BB13-06-01 | 6 | Nhận diện các loại chất thải phát sinh từ hoạt động nuôi | Danh mục, sơ đồ, quan sát, phỏng vấn | Xem xét bùn đáy, nước thải, thức ăn thừa, xác thủy sản, bao bì, chất thải sinh hoạt và chất thải khác |
| BB13-06-02 | 6 | Có nơi thu gom/lưu chứa chất thải phù hợp và tách biệt khu nuôi khi cần | Vị trí, kết cấu, ảnh, sơ đồ, quan sát | Ghi nhận chất thải đặt trực tiếp gần ao/lồng, rò rỉ hoặc bị nước mưa cuốn trôi |
| BB13-06-03 | 6 | Có giải pháp xử lý chất thải phù hợp loại hình và quy mô | Công trình, thiết bị, quy trình, hợp đồng xử lý nếu có | Không áp đặt một công nghệ; xác định quy định môi trường tương ứng |
| BB13-06-04 | 6 | Công trình/hệ thống xử lý được vận hành thực tế | Nhật ký vận hành, vật tư, thiết bị, quan sát dòng thải | Có công trình nhưng không vận hành thì không coi là bằng chứng đủ |
| BB13-06-05 | 6 | Nước thải/bùn thải không gây ảnh hưởng bất lợi đến vùng nuôi và môi trường tiếp nhận | Điểm xả, hướng dòng, hồ sơ môi trường, kết quả quan trắc khi thuộc diện | Không tự xác định ngưỡng xả; cần căn cứ quy chuẩn và nghĩa vụ cụ thể |
| BB13-06-06 | 6 | Xác thủy sản chết/bất thường được thu gom, xử lý an toàn | Nhật ký hao hụt, quy trình, hồ sơ xử lý, quan sát | Khi có dấu hiệu dịch bệnh phải chuyển cơ quan/chuyên gia thú y; không tự chẩn đoán |
| BB13-06-07 | 6 | Bao bì thức ăn, thuốc, sản phẩm xử lý môi trường được thu gom và xử lý phù hợp | Thùng chứa, phân loại, hợp đồng/chứng từ xử lý nếu có | Phân loại chất thải theo tính chất pháp lý; không gộp mọi bao bì thành rác sinh hoạt |
| BB13-06-08 | 6 | Chất thải không bị xả/trôi trực tiếp gây nguy cơ nhiễm bẩn thủy vực nuôi | Quan sát, ảnh, sơ đồ thoát nước, kiểm tra khi vận hành | Cảnh báo điểm xả bất thường; người thẩm định xác nhận mức độ và căn cứ |
| BB13-07-01 | 7 | Xác định đầy đủ người trực tiếp tham gia hoạt động nuôi | Danh sách, phân công, ca làm, phỏng vấn | Bao gồm người cho ăn, xử lý nước, dùng thuốc, thu hoạch, vệ sinh và lao động thời vụ |
| BB13-07-02 | 7 | Người trực tiếp sản xuất đáp ứng yêu cầu sức khỏe áp dụng | Hồ sơ khám sức khỏe theo yêu cầu, đối tượng, ngày khám, đơn vị khám | Mẫu hướng dẫn nêu khám hàng năm; phải đối chiếu quy định hiện hành, đối tượng và tính áp dụng trước khi đặt thành quy tắc tự động |
| BB13-07-03 | 7 | Người lao động được trang bị bảo hộ phù hợp công việc | Quần áo, ủng, găng, áo phao hoặc phương tiện bảo hộ đặc thù khi cần | Quan sát việc sử dụng thực tế, tình trạng và sự phù hợp với hoạt động |
| BB13-07-04 | 7 | Bảo hộ được vệ sinh, bảo quản và thay thế khi hư hỏng | Nơi cất giữ, quy trình, quan sát, nhật ký nếu có | Cảnh báo bảo hộ bẩn, dùng chung không kiểm soát hoặc có nguy cơ nhiễm bẩn sản phẩm |
| BB13-07-05 | 7 | Người sử dụng thuốc/hóa chất được hướng dẫn thao tác an toàn | Hướng dẫn, nhãn, hồ sơ đào tạo, phỏng vấn | Chỉ áp dụng cho người thực hiện công việc tương ứng; không yêu cầu chứng chỉ ngoài quy định |
| BB13-07-06 | 7 | Người lao động hiểu quy trình vệ sinh và biện pháp phòng ngừa nhiễm bẩn | Phỏng vấn, quan sát thao tác, quy trình tại cơ sở | Ghi nhận nội dung thực tế; không đánh giá chỉ từ giấy xác nhận tập huấn |
| BB13-08-01 | 8 | Có hồ sơ nguồn gốc, xuất xứ con giống | Chứng từ, phiếu giao nhận, nhà cung cấp, lô giống, ngày nhập | Đối chiếu với ao/lồng/vụ nuôi |
| BB13-08-02 | 8 | Có hồ sơ nguồn gốc thức ăn | Hóa đơn/chứng từ nếu có, nhãn, nhà cung cấp, lô, ngày nhập | Liên kết với danh mục thức ăn đang sử dụng |
| BB13-08-03 | 8 | Có hồ sơ nguồn gốc thuốc thú y thủy sản | Chứng từ, nhãn, số đăng ký, lô, nhà cung cấp | Đối chiếu với kho thuốc và nhật ký sử dụng |
| BB13-08-04 | 8 | Có hồ sơ nguồn gốc sản phẩm xử lý môi trường | Chứng từ, nhãn, công bố/giấy tờ theo trường hợp, lô | Phân biệt đúng nhóm sản phẩm và hồ sơ cần có |
| BB13-08-05 | 8 | Hồ sơ ghi nhận được quá trình sử dụng đầu vào trong vụ nuôi | Nhật ký thả giống, cho ăn, xử lý môi trường, dùng thuốc, ao/lồng, ngày thực hiện | Kiểm tra khả năng nối lô đầu vào với ao/lồng và thời gian |
| BB13-08-06 | 8 | Hồ sơ được lưu đủ thời hạn theo hướng dẫn mẫu và quy định chuyên ngành áp dụng | Ngày bắt đầu hoạt động, hồ sơ theo năm/vụ, chính sách lưu trữ | Kiểm tra mốc tối thiểu 03 năm theo hướng dẫn; nếu quy định khác yêu cầu dài hơn thì áp dụng quy định có hiệu lực |
| BB13-08-07 | 8 | Hồ sơ của cơ sở hoạt động dưới 03 năm được lưu từ khi bắt đầu sản xuất đến ngày kiểm tra | Ngày bắt đầu nuôi, hồ sơ đầu tiên, nhật ký hiện có | Đối chiếu thời gian hoạt động với khoảng lưu trữ |
| BB13-08-08 | 8 | Hồ sơ có thể truy xuất, đọc được và xác định người lập/thời điểm lập | Bản giấy/điện tử, chữ ký, dấu thời gian, mã lô | Tài liệu không đọc được hoặc thiếu định danh phải gắn cờ |
| BB13-08-09 | 8 | Dữ liệu đầu vào nhất quán với ao/lồng/vụ nuôi và tồn kho | Nhật ký, chứng từ, số lượng, ngày sử dụng, mã ao/lồng | Đối chiếu nhập – tồn – sử dụng; cảnh báo sai lệch nhưng không tự kết luận gian lận |
| BB13-08-10 | 8 | Có khả năng truy ngược lô thủy sản thu hoạch đến đầu vào liên quan | Hồ sơ thu hoạch, ao/lồng, vụ, lô giống, thức ăn, thuốc, sản phẩm xử lý | Thực hiện thử truy xuất một lô; ghi rõ dữ liệu nối được và điểm đứt gãy |

## 5. Kết quả phản biện: điểm phù hợp, điểm cần khóa

### 5.1. Điểm phù hợp cần giữ

1. Phân biệt rõ khảo sát thực tế với kiểm tra hồ sơ. AI có thể đọc hồ sơ, đối chiếu và chuẩn bị danh sách cần xác minh; không được tự ghi nhận vùng nuôi/nước cấp/hệ thống xử lý đã đạt nếu chưa có ghi nhận của Đoàn.
2. Đã tách hoạt động nuôi thương phẩm khỏi sản xuất/ương dưỡng giống, khai thác/tàu cá, sơ chế/chế biến và kho lạnh độc lập. Cơ sở đa hoạt động phải được tách theo hoạt động, địa điểm và thẩm quyền.
3. Có liên kết giống, thức ăn, thuốc, sản phẩm xử lý môi trường với ao/lồng/vụ; có kiểm tra chéo nhập – tồn – sử dụng và truy xuất. Đây là thiết kế chứng cứ hữu ích, nhưng không được biến mọi trường dữ liệu thành thành phần hồ sơ nộp.
4. Đã ngăn AI tự đặt ngưỡng chất lượng nước, khoảng cách, công nghệ xử lý, liều thuốc, thời gian ngừng thuốc, danh mục loài hoặc ngưỡng xả thải.
5. Đã giữ nguyên vai trò quyết định của Đoàn thẩm định: lấy mẫu, chọn chỉ tiêu, đánh giá thực địa, chấm Đạt/Không đạt, thời hạn khắc phục và ký biên bản do người có thẩm quyền thực hiện.

### 5.2. Điểm cần khóa trước cấu hình

| Mã phát hiện | Nội dung | Rủi ro | Xử lý bắt buộc |
|---|---|---|---|
| BB13-AUD-01 | 67 tiêu chí phân rã chi tiết hơn 8 nhóm chính thức; một số tiêu chí là kiểm soát vận hành/truy xuất bổ trợ, không phải dòng độc lập trong mẫu | Biến gợi ý nghiệp vụ thành điều kiện pháp lý mới | Gắn nhãn từng tiêu chí: yêu cầu trực tiếp của mẫu / bằng chứng chứng minh / kiểm soát bổ trợ / nghĩa vụ theo căn cứ khác. Chỉ loại cuối cùng khi có căn cứ xác định |
| BB13-AUD-02 | BB13-05-09 về thời gian ngừng sử dụng thuốc trước thu hoạch không được diễn đạt nguyên văn thành một tiêu chí riêng trong hướng dẫn BB1.3 | Áp sai thời gian ngừng thuốc hoặc biến thành tiêu chí bắt buộc chung | Chỉ kích hoạt khi có thuốc/sản phẩm cụ thể và căn cứ lưu hành/nhãn/quy định áp dụng; AI không tự suy ra thời gian |
| BB13-AUD-03 | BB13-07-02 phản ánh hướng dẫn mẫu nêu “giấy khám sức khỏe hàng năm”, trong khi quy tắc sức khỏe người lao động có thể thay đổi theo nhóm đối tượng và văn bản hiện hành | Yêu cầu sai đối tượng, sai tần suất hoặc nhầm với thành phần hồ sơ TTHC | Giữ cảnh báo; xác minh pháp luật sức khỏe nghề nghiệp/ATTP hiện hành, đối tượng trực tiếp sản xuất và cách chứng minh trước khi cấu hình |
| BB13-AUD-04 | BB13-07-05 về hướng dẫn người sử dụng thuốc/hóa chất, BB13-07-06 về hiểu quy trình vệ sinh là tiêu chí vận hành bổ trợ, không phải câu chữ riêng trong yêu cầu nhóm 7 | Tạo nghĩa vụ đào tạo/chứng chỉ ngoài quy định | Chỉ dùng làm câu hỏi phỏng vấn/quan sát hỗ trợ; không kết luận không đạt nếu không có nghĩa vụ pháp lý tương ứng |
| BB13-AUD-05 | BB13-06-06/07/08 mở rộng phân rã xác thủy sản chết, bao bì và đường xả | Có thể áp nghĩa vụ môi trường/chất thải không đúng loại, quy mô | Định tuyến sang căn cứ môi trường/thú y đúng đối tượng, quy mô, địa điểm và thời điểm; không dùng mẫu chung để đặt công nghệ/ngưỡng |
| BB13-AUD-06 | BB13-08-05/08/09/10 bổ sung liên kết dữ liệu theo ao/lồng/vụ và thử truy xuất đến lô thu hoạch | Có thể biến phương pháp quản trị tốt thành điều kiện bắt buộc phổ quát | Giữ là kiểm soát bằng chứng/khả năng truy xuất; chỉ kết luận không phù hợp khi chỉ ra nghĩa vụ truy xuất cụ thể áp dụng |
| BB13-AUD-07 | Mẫu BB1.3 ghi điều khoản tham chiếu nhóm 7 là Luật ATTP Điều 36 khoản 1 điểm đ; cần kiểm tra tính chính xác và phạm vi liên hệ với nội dung sức khỏe/bảo hộ | Trích dẫn sai hoặc không phù hợp nội dung | Bảo toàn tham chiếu nguyên văn trên mẫu; mở việc xác minh với bản Luật ATTP và văn bản sửa đổi/hợp nhất hiện hành. Không tự sửa căn cứ trong mẫu |
| BB13-AUD-08 | Đánh số phần cuối biểu mẫu có bất thường: sau Mục VI. Ý kiến đại diện cơ sở là Mục VIII. Thẩm tra báo cáo khắc phục; trong phần hướng dẫn cũng gọi Mục VIII | Phần mềm tự đánh lại số có thể lệch mẫu chính thức | Giữ nguyên ký hiệu VIII như bản Công báo; ghi nhận lỗi/điểm bất thường nguồn và đề nghị cơ quan ban hành xác nhận, không tự đổi thành VII |
| BB13-AUD-09 | Biểu mẫu có Mục II về đăng ký doanh nghiệp, tập huấn, sức khỏe; đây là phần kiểm tra hành chính/pháp lý trong biên bản, không tự động là thành phần hồ sơ TTHC nộp | Phần mềm yêu cầu nộp thừa giấy tờ | Phân biệt thành phần TTHC với hồ sơ lưu tại cơ sở/bằng chứng kiểm tra. Theo TT22/2026 và QĐ1908/2026, cấu hình tiếp nhận TTHC 2.001827 theo 2 thành phần hồ sơ đã được sửa đổi; không thêm các giấy tờ chỉ vì có trường trong biên bản |
| BB13-AUD-10 | Nhóm 1–2 đánh giá vị trí và nguồn nước, không có ngưỡng khoảng cách hay một bảng chỉ tiêu nước áp dụng cho mọi mô hình trong mẫu | AI tự đặt khoảng cách/ngưỡng hoặc dùng phiếu thử nghiệm không đại diện | Xác định nguồn nước, mô hình, mục đích, vị trí/thời điểm lấy mẫu; chỉ áp dụng quy chuẩn/chỉ tiêu sau khi chuyên gia xác minh văn bản hiện hành |

### 5.3. Vấn đề cấu trúc biểu mẫu cần lưu ý

- Phần kết quả thẩm định chính thức liệt kê 8 nhóm, tổng số nhóm đánh giá /8.
- Phần không đánh giá trong bản trích xuất Công báo hiển thị số mục “III” trùng với phần kết quả nhóm; cần đối chiếu ảnh PDF gốc khi dựng giao diện, không dựa riêng OCR.
- Sau phần ý kiến đại diện cơ sở (Mục VI), biểu mẫu thể hiện “VIII. Thẩm tra báo cáo khắc phục”; hướng dẫn cũng gọi Mục VIII. Phần mềm phải giữ nguyên mẫu nguồn cho đến khi có văn bản đính chính/chỉ đạo chính thức.
- Mục II ghi thông tin giấy đăng ký doanh nghiệp, tập huấn và sức khỏe. Đây là các trường trong biên bản để Đoàn ghi nhận; không được tự động coi là tài liệu bắt buộc nộp ban đầu.

## 6. Ranh giới hồ sơ TTHC và bằng chứng thẩm định

Đối với TTHC 2.001827, cần tách ba lớp:

1. **Thành phần hồ sơ tiếp nhận:** theo văn bản đang có hiệu lực và quyết định công bố TTHC; sau TT22/2026/TT-BNNMT và QĐ1908/QĐ-BNNMT, hồ sơ được sửa thành 02 thành phần: đơn đề nghị và bản thuyết minh cơ sở vật chất, trang thiết bị, dụng cụ.
2. **Tài liệu lưu tại cơ sở/được kiểm tra khi thẩm định:** giấy tờ đăng ký, hồ sơ sức khỏe, hồ sơ tập huấn, hồ sơ giống, thức ăn, thuốc, sản phẩm xử lý môi trường, nhật ký và các tài liệu liên quan theo phạm vi áp dụng.
3. **Bằng chứng thực địa do Đoàn ghi nhận:** quan sát vùng nuôi, nguồn nước, công trình xử lý, khu lưu giữ, phỏng vấn, ảnh, vị trí, thời điểm và biên bản lấy mẫu nếu Đoàn quyết định.

Không gộp lớp 2 và 3 vào checklist “tài liệu phải nộp” của lớp 1. Việc một giấy tờ xuất hiện trong biểu mẫu BB1.3 không tự tạo thành phần hồ sơ TTHC.

## 7. Các điều kiện kỹ thuật/pháp lý chưa được phép hardcode

- Danh mục loài được phép nuôi/kinh doanh, loài ngoại lai, loài nguy cấp/quý/hiếm và điều kiện theo loài/địa bàn.
- Điều kiện cơ sở sản xuất/ương dưỡng giống; trường hợp phải kiểm dịch; tuyến vận chuyển và yêu cầu chất lượng giống.
- Tình trạng lưu hành, công bố tiêu chuẩn/hợp quy, nhãn và điều kiện sản xuất đối với từng nhóm thức ăn, sản phẩm xử lý môi trường và thuốc thú y thủy sản.
- Quy chuẩn nước cấp, nước nuôi, nước thải; phải xác định mô hình, nguồn nước, mục đích, vị trí lấy mẫu và ngày hiệu lực.
- Điều kiện môi trường, giấy phép/đăng ký môi trường, quản lý bùn, xác thủy sản chết, bao bì và chất thải theo quy mô, loại hình và nơi tiếp nhận.
- Yêu cầu sức khỏe, khám định kỳ và bảo hộ đối với từng nhóm lao động.
- Thời gian lưu hồ sơ theo hướng dẫn mẫu và quy định chuyên ngành khác nếu có thời hạn dài hơn.
- Thẩm quyền và quy trình nội bộ Phú Thọ tại ngày tiếp nhận/thẩm định.

Mỗi căn cứ phải có số hiệu, điều/khoản/phụ lục, nguồn chính thức, ngày hiệu lực, văn bản sửa đổi/thay thế, phạm vi áp dụng, ngày tra cứu và người phê duyệt. Không có đủ các trường này thì không bật quy tắc tự động liên quan.

## 8. Kết luận kiểm toán BB1.3

- **Đạt về cấu trúc:** 8/8 nhóm chính thức được phản ánh; 67 mã tiêu chí nguyên tử có mã duy nhất và phân bổ 6/8/8/10/11/8/6/10.
- **Đạt về truy vết ở cấp nhóm:** đã nối mỗi nhóm với yêu cầu và phương pháp trong hướng dẫn BB1.3.
- **Chưa đủ điều kiện khóa cấu hình:** còn 10 phát hiện cần xử lý; các vấn đề nổi bật là tiêu chí phân rã bổ trợ có thể bị hiểu nhầm thành nghĩa vụ độc lập, căn cứ nhóm 7, yêu cầu sức khỏe hàng năm, Mục VIII bất thường, và việc tách thành phần hồ sơ TTHC khỏi tài liệu kiểm tra.
- **Chưa phải phê duyệt pháp lý:** cần chuyên gia pháp lý/chuyên môn thủy sản kiểm tra lại các căn cứ chuyên ngành và cơ quan có thẩm quyền xác nhận những điểm bất thường của mẫu.

## 9. Bộ kiểm thử bổ sung cho đối chiếu nguồn

| Mã | Tình huống | Kết quả bắt buộc |
|---|---|---|
| BB13-X01 | Một tiêu chí phân rã bổ trợ không tìm được nghĩa vụ tương ứng trong mẫu hoặc văn bản khác | Không dùng làm căn cứ độc lập để kết luận không đạt |
| BB13-X02 | Hệ thống thấy trường giấy sức khỏe trong Mục II BB1.3 | Không thêm vào danh sách thành phần hồ sơ TTHC |
| BB13-X03 | Người dùng chọn tự động đổi Mục VIII thành Mục VII | Chặn thay đổi mẫu; giữ nguyên nguồn và cảnh báo sai khác |
| BB13-X04 | Thiếu giấy kiểm dịch nhưng chưa xác định trường hợp phải kiểm dịch | Trạng thái CẦN XÁC MINH, không kết luận vi phạm |
| BB13-X05 | Không có phiếu thử nghiệm nước nhưng chưa có căn cứ bắt buộc lấy mẫu | Không kết luận không đạt chỉ vì thiếu phiếu |
| BB13-X06 | Tiêu chí thời gian ngừng thuốc nhưng không có dữ liệu thuốc/nhãn/quy định | Không kích hoạt ngưỡng hoặc thời gian mặc định |
| BB13-X07 | AI dùng một khoảng cách tự đặt để kết luận vị trí vùng nuôi không phù hợp | Chặn kết luận; yêu cầu căn cứ cụ thể và xác nhận của Đoàn |
| BB13-X08 | Có hồ sơ môi trường nhưng hoạt động thuộc diện miễn/không phải thực hiện một thủ tục cụ thể | Xác minh đối tượng và quy mô trước khi gắn thiếu hồ sơ |
| BB13-X09 | Một cơ sở có sản xuất giống và nuôi thương phẩm cùng địa điểm | Tách hoạt động và yêu cầu công chức xác nhận phạm vi/mẫu |
| BB13-X10 | OCR đọc sai tên loài, hoạt chất hoặc số đăng ký | Giữ ảnh/tài liệu gốc, đánh dấu OCR không chắc chắn và yêu cầu người xác minh |

## 10. Công việc tiếp theo

1. Chuẩn hóa SOP cho BB1.1–BB1.3 theo AUD-01, bắt đầu BB1.1 hoặc lập một SOP lõi dùng chung và SOP nhánh cho từng mẫu.
2. Chuyên gia pháp lý/thủy sản rà soát các phát hiện BB13-AUD-01..10, đặc biệt các căn cứ pháp lý chuyên ngành theo loài và mô hình nuôi.
3. Chỉ sau khi các căn cứ và phạm vi được phê duyệt mới chuyển thành cấu hình; hiện tại không sửa code, schema, Supabase, Vercel hoặc Production.

## 11. Nguồn đối chiếu

1. Công báo Chính phủ, Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB1.3 và hướng dẫn, trang 84–90: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52992?format=pdf
2. Cổng Văn bản Chính phủ, Thông tư 17/2024/TT-BNNPTNT: https://vanban.chinhphu.vn/?classid=1&docid=212116&pageid=27160&typegroupid=6
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT: https://vanban.chinhphu.vn/?docid=219564&pageid=27160
4. Quyết định 1908/QĐ-BNNMT ngày 25/05/2026 công bố TTHC: https://thuvienphapluat.vn/van-ban/Bo-may-hanh-chinh/Quyet-dinh-1908-QD-BNNMT-2026-cong-bo-thu-tuc-hanh-chinh-Quan-ly-chat-luong-nong-lam-san-706919.aspx
5. Cổng Dịch vụ công Quốc gia, TTHC 2.001827 (dùng để đối chiếu đồng bộ dữ liệu, không thay văn bản quy phạm): https://vpcp.dichvucong.gov.vn/p/home/dvc-chi-tiet-thu-tuc-hanh-chinh.html?ma_thu_tuc=2.001827

**Giới hạn:** Đây là tài liệu kiểm toán nghiệp vụ/phân rã phần mềm. Không thay thế mẫu biểu chính thức, không tự sửa văn bản nguồn, không xác lập nghĩa vụ pháp lý mới và không phải phê duyệt đưa hệ thống vào vận hành.
