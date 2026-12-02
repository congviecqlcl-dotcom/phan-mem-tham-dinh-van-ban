# ĐẶC TẢ TIÊU CHÍ THẨM ĐỊNH CÓ THỂ LẬP TRÌNH — BB 2.4
## Chợ đầu mối, đấu giá thực phẩm nông, lâm, thủy sản

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày lập: 30/11/2026
- Phiên bản: 1.0-draft
- Trạng thái: Đặc tả nghiệp vụ dự thảo; chưa được phê duyệt làm cấu hình chạy thật.

## 1. Mục tiêu và phạm vi

### 1.1. Phạm vi mẫu

Mẫu BB2.4 tại Phụ lục II Thông tư 17/2024/TT-BNNPTNT dùng để thẩm định, đánh giá, phân loại điều kiện bảo đảm ATTP đối với **chợ đầu mối, chợ đấu giá thực phẩm nông, lâm, thủy sản**.

Mẫu có đúng 8 nhóm chỉ tiêu, giữ nguyên tên và thứ tự:
1. Địa điểm kinh doanh.
2. Bố trí các khu vực kinh doanh.
3. Vật dụng, dụng cụ.
4. Thực phẩm kinh doanh tại chợ.
5. Các yếu tố đầu vào phục vụ việc kinh doanh thực phẩm.
6. Phòng, chống động vật gây hại và xử lý chất thải, nước thải.
7. Người trực tiếp bán hàng.
8. Bao gói, bảo quản, vận chuyển.

Mẫu chính thức còn có phần thông tin chung; thẩm định hồ sơ hành chính, pháp lý; nhóm không đánh giá và lý do; lấy mẫu (nếu có); ý kiến Đoàn; ý kiến đại diện cơ sở; thẩm tra báo cáo khắc phục. Đặc tả phần mềm phải giữ đủ các phần này nhưng không tự kết luận thay Đoàn.

### 1.2. Chủ thể phải định danh — điểm kiểm soát trọng yếu

Không được đồng nhất “chợ” với “từng thương nhân/ki-ốt”. Trước khi chọn mẫu, hệ thống phải phân biệt ít nhất:

**A. Đơn vị quản lý, khai thác chợ**
- Chủ thể được giao/quản lý/đầu tư/khai thác chợ;
- Chịu trách nhiệm về hạ tầng, mặt bằng chung, khu vực kinh doanh, vệ sinh môi trường, cấp thoát nước, chất thải, kiểm soát động vật gây hại, nội quy và điều phối hoạt động trong phạm vi trách nhiệm;
- Là chủ thể trung tâm của hồ sơ BB2.4 khi đối tượng thẩm định là chợ đầu mối/chợ đấu giá.

**B. Thương nhân/tiểu thương/ki-ốt/sạp**
- Là người kinh doanh sản phẩm trong chợ;
- Chịu trách nhiệm về nguồn gốc, hồ sơ lô hàng, điều kiện sản phẩm, dụng cụ riêng, bao gói, bảo quản, vận chuyển và người trực tiếp bán hàng theo nghĩa vụ áp dụng;
- Không tự động trở thành một “chợ” hoặc một hồ sơ BB2.4 riêng;
- Có thể thuộc phạm vi kiểm tra, lấy mẫu, giám sát hoặc thủ tục khác tùy tư cách và hoạt động.

**C. Đơn vị dịch vụ thuê ngoài**
- Vệ sinh, thu gom rác, xử lý nước thải, bảo vệ, kiểm soát côn trùng, kho lạnh, vận tải, bốc xếp;
- Hợp đồng thuê ngoài không chuyển hết trách nhiệm quản lý ATTP của chủ thể có nghĩa vụ;
- Cần xác định bên thực hiện, bên giám sát, tiêu chuẩn dịch vụ, nhật ký và xử lý vi phạm.

**D. Cơ quan/đơn vị phối hợp**
- Cơ quan quản lý chợ, chính quyền địa phương, thú y, y tế, môi trường, quản lý thị trường, công an/PCCC và cơ quan chuyên môn;
- Chỉ ghi nhận chức năng phối hợp theo căn cứ và phân công cụ thể; AI không tự gán thẩm quyền.

### 1.3. Phân biệt loại hình và ranh giới mẫu

- **Chợ đầu mối/chợ đấu giá:** đối tượng BB2.4 khi thực sự có tính chất, chức năng và hoạt động thuộc phạm vi mẫu.
- **Chợ dân sinh/truyền thống thông thường:** không tự động định tuyến BB2.4 chỉ vì có nhiều quầy bán thực phẩm; cần xác định tính chất chợ, hồ sơ pháp lý, chức năng và phạm vi quản lý.
- **Cơ sở chuyên doanh/ki-ốt độc lập:** xem xét BB2.5 hoặc quy định tương ứng theo hoạt động và đối tượng; không đánh đồng với toàn bộ chợ.
- **Cơ sở thu gom/sơ chế/chế biến đặt trong chợ:** xem xét BB2.2 hoặc mẫu hoạt động phù hợp; không gộp mọi hoạt động vào BB2.4.
- **Kho lạnh độc lập trong khuôn viên chợ:** xem xét BB2.3 nếu là cơ sở/hoạt động độc lập thuộc diện; kho phụ trợ do chợ quản lý vẫn được kiểm tra trong phạm vi BB2.4.
- **Cảng cá:** xem xét BB1.5; không dùng BB2.4 chỉ vì có giao dịch thủy sản.
- **Đấu giá nông sản không thuộc nhóm thực phẩm nông, lâm, thủy sản:** không tự áp BB2.4.

### 1.4. Điều kiện dừng

Dừng điều hướng tự động và chuyển công chức xác nhận khi:
- Không xác định được tư cách pháp lý hoặc đơn vị vận hành chợ;
- Tên gọi “chợ đầu mối” chỉ là tên thương mại, chưa có bằng chứng về chức năng/hoạt động;
- Chợ có nhiều phân khu, nhiều chủ thể quản lý hoặc nhiều địa điểm nhưng chưa xác định phạm vi đề nghị cấp giấy;
- Hoạt động chính là bán lẻ, chuyên doanh, sơ chế, kho lạnh hoặc đấu giá không rõ phạm vi;
- Không xác định được nhóm thực phẩm kinh doanh;
- Có chứng nhận hệ thống quản lý ATTP hoặc trường hợp loại trừ cần xác minh;
- Cơ quan tiếp nhận, thẩm quyền cấp giấy hoặc phân công quản lý địa phương chưa rõ.

Không thuộc diện cấp giấy không có nghĩa được miễn các nghĩa vụ bảo đảm ATTP, kiểm tra, giám sát hoặc xử lý vi phạm theo quy định.

## 2. Căn cứ pháp lý và kiểm soát phiên bản

### 2.1. Nguồn chính

1. Luật An toàn thực phẩm số 55/2010/QH12 và văn bản sửa đổi, bổ sung còn hiệu lực.
2. Thông tư 17/2024/TT-BNNPTNT, Phụ lục II, mẫu BB2.4 và hướng dẫn thẩm định, xếp loại, hoàn thiện biên bản.
   - Cổng văn bản Chính phủ: https://vanban.chinhphu.vn/?classid=1&docid=212116&pageid=27160&typegroupid=6
   - Công báo Chính phủ số 1329+1330: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52998?format=pdf
3. Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT ngày 21/09/2026 và các văn bản sửa đổi có hiệu lực tại ngày thẩm định:
   - https://vanban.chinhphu.vn/?docid=219564&pageid=27160
4. Quyết định 1908/QĐ-BNNMT ngày 25/05/2026 và Thông tư 22/2026/TT-BNNMT đối với TTHC 2.001827; phải kiểm tra trạng thái hiệu lực và quyết định công bố/công bố lại mới nhất tại ngày tiếp nhận.
5. Quy định về quản lý, phát triển chợ; phân loại, đầu tư, kinh doanh và khai thác chợ; quy hoạch, đất đai, xây dựng, môi trường, PCCC, thú y, nhãn hàng hóa, truy xuất nguồn gốc và quy chuẩn kỹ thuật chuyên ngành trong phạm vi áp dụng.
6. QCVN/TCVN tương ứng với nhóm sản phẩm, nước, nước đá, vật liệu bao gói, bảo quản, vận chuyển; chỉ áp dụng đúng đối tượng, phạm vi và tính chất bắt buộc/tự nguyện của từng tiêu chuẩn.

### 2.2. Nguyên tắc pháp lý

- Điều khoản tham chiếu ghi trong BB2.4 là điểm xuất phát; khi cấu hình phải đối chiếu VBHN 88/2026, văn bản sửa đổi, Luật ATTP và QCVN/TCVN hiện hành.
- Không tự biến mọi nội dung hướng dẫn mẫu 2024 thành thành phần hồ sơ TTHC nộp ban đầu.
- Không dùng quy hoạch chợ, giấy phép đầu tư, quyết định giao quản lý hoặc giấy đăng ký kinh doanh làm bằng chứng duy nhất rằng chợ đủ điều kiện ATTP.
- Không yêu cầu mọi thương nhân phải nộp cùng một loại giấy tờ nếu pháp luật hiện hành không quy định.
- Không áp một quy chuẩn sản phẩm cho toàn bộ chợ có nhiều nhóm hàng.
- Nếu căn cứ chưa được xác minh, hệ thống ghi “CẦN XÁC MINH CĂN CỨ”, không kích hoạt quy tắc kết luận.

### 2.2A. Khóa ranh giới tiêu chí và chống chấm trùng

- 8 nhóm của mẫu là đơn vị kết luận; các mã BB24-xx-xx là phân rã hỗ trợ thao tác, không phải mỗi mã là một nghĩa vụ pháp lý độc lập.
- Một chứng từ nguồn gốc/lô hàng có thể là bằng chứng chung cho nhóm 4 và nhóm 8, nhưng phải chỉ định **một tiêu chí chính** để kết luận; nhóm còn lại chỉ tham chiếu bằng chứng, không chấm trùng cùng một sai lệch.
- Nhóm 4 là trọng tâm đối với nguồn gốc, xuất xứ, hạn sử dụng, nhãn, chứng từ thú y và tình trạng thực phẩm; nhóm 8 là trọng tâm đối với vật liệu bao gói, nơi/thiết bị bảo quản, điều kiện vận chuyển và vệ sinh phương tiện.
- Nhóm 5 phải tách nước, nước đá dùng trong hoạt động kinh doanh khỏi hóa chất/phụ gia sử dụng trực tiếp trong thực phẩm; không gộp hóa chất vệ sinh, thuốc diệt côn trùng và phụ gia thực phẩm thành một danh mục pháp lý.
- Nước phải được phân loại theo mục đích sử dụng (uống, chế biến/tiếp xúc trực tiếp thực phẩm, rửa dụng cụ, vệ sinh, mục đích khác) trước khi chọn quy chuẩn. Không mặc định áp một QCVN nước uống cho mọi nguồn nước và mục đích.
- Nhóm 6, tiêu chí BB24-06-05 phải giữ đúng nội dung hướng dẫn: không sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh, bảo quản thực phẩm.
- Nhóm 7, việc khám sức khỏe và kiến thức ATTP phải áp dụng đúng đối tượng, phạm vi và quy định y tế hiện hành; không tự đặt chu kỳ khám hoặc bắt buộc giấy chứng nhận tập huấn theo mẫu cũ nếu TTHC không yêu cầu.
- Đơn vị quản lý chợ chịu trách nhiệm về hạ tầng và dịch vụ chung trong phạm vi được giao; thương nhân chịu trách nhiệm về hàng hóa/quầy và thao tác của mình; nhà thầu chịu trách nhiệm theo hợp đồng và pháp luật. Không tự chuyển mọi lỗi của một thương nhân thành lỗi toàn chợ nếu chưa chứng minh hệ thống quản lý chợ có thiếu sót.
- Chợ thủy sản đầu mối cần được nhận diện riêng để đối chiếu Điều 100 Luật Thủy sản đã hợp nhất tại VBHN 166/2026; Luật số 21/2026/QH16 có hiệu lực 01/01/2027 nên phải versioning theo ngày, không áp trước ngày hiệu lực.

### 2.3. Phân loại theo mẫu và trách nhiệm của Đoàn

Hướng dẫn BB2.4 yêu cầu Đoàn ghi nhận bằng quan sát, phỏng vấn, hồ sơ và tài liệu tại hiện trường; diễn giải điểm không phù hợp, căn cứ tham chiếu và thời hạn khắc phục thống nhất với đại diện cơ sở. Mẫu phân loại Đạt khi tất cả nhóm chỉ tiêu được đánh giá đều đạt; Không đạt khi có ít nhất một nhóm được đánh giá không đạt. Mục thẩm tra báo cáo khắc phục chỉ áp dụng đúng trường hợp được hướng dẫn.

AI chỉ:
- Chuẩn bị dữ liệu và bằng chứng;
- Gợi ý tiêu chí, phát hiện thiếu/mâu thuẫn;
- Dự thảo diễn giải và báo cáo;
- Đánh dấu nội dung cần người có thẩm quyền xác minh.

AI không đánh dấu Đạt/Không đạt chính thức, không tự loại nhóm, không quyết định lấy mẫu, không xác định thời hạn khắc phục và không ký biên bản.

### 2.4. Hồ sơ TTHC và hồ sơ phục vụ thẩm định

Phân biệt ba lớp:
1. Thành phần hồ sơ người nộp theo TTHC 2.001827 hiện hành;
2. Hồ sơ pháp lý/tài liệu cơ sở hoặc đơn vị quản lý chợ phải lưu giữ, xuất trình theo nghĩa vụ áp dụng;
3. Bằng chứng thực tế do Đoàn ghi nhận tại chợ.

Các mục “đăng ký kinh doanh”, “tập huấn kiến thức”, “xác nhận sức khỏe” xuất hiện trong phần hành chính/pháp lý của mẫu BB2.4 năm 2024 không tự động trở thành thành phần hồ sơ nộp ban đầu. Thành phần hồ sơ TTHC phải xác định theo Thông tư 22/2026/TT-BNNMT, Quyết định 1908/QĐ-BNNMT và văn bản công bố/thay thế còn hiệu lực. Cần kiểm tra bản công bố hiện hành trước khi cấu hình biểu mẫu tiếp nhận.

## 3. Mô hình nghiệp vụ và dữ liệu đầu vào

### 3.1. Hồ sơ định danh chợ

| Trường | Nội dung | Nguồn/bằng chứng |
|---|---|---|
| market_name | Tên chợ | Hồ sơ pháp lý, biển tên |
| market_type | Chợ đầu mối/chợ đấu giá/loại khác | Quyết định, đề án, hoạt động thực tế |
| legal_entity | Chủ thể pháp lý | Đăng ký, quyết định thành lập/giao quản lý |
| operator | Đơn vị quản lý/khai thác | Quyết định, hợp đồng |
| operator_authority | Căn cứ giao nhiệm vụ/quản lý | Quyết định có hiệu lực |
| market_address | Địa chỉ, ranh giới | Hồ sơ đất, sơ đồ |
| market_area | Diện tích và phân khu | Bản vẽ, đo đạc |
| market_schedule | Thời gian hoạt động | Nội quy, lịch giao dịch |
| market_functions | Bán buôn/đấu giá/tập kết/phân phối | Hồ sơ, quan sát |
| product_groups | Nhóm hàng | Danh mục, giao dịch |
| trading_volume | Sản lượng/lưu lượng | Sổ, hệ thống, báo cáo |
| auction_model | Mô hình đấu giá (nếu có) | Quy chế, hợp đồng |
| trader_registry | Danh sách thương nhân/ki-ốt | Sổ quản lý, hợp đồng |
| sub_operators | Đơn vị dịch vụ/phân khu | Hợp đồng, sơ đồ |
| water_source | Nguồn cấp nước | Hồ sơ, quan sát |
| ice_source | Nguồn nước đá | Hợp đồng, chứng từ |
| wastewater_system | Hệ thống thu gom/xử lý nước thải | Hồ sơ môi trường, vận hành |
| solid_waste_system | Thu gom, phân loại, lưu giữ rác | Hợp đồng, nhật ký |
| pest_control | Kiểm soát động vật gây hại | Hợp đồng, sơ đồ, nhật ký |
| toilets | Nhà vệ sinh | Sơ đồ, hiện trạng |
| storage_facilities | Kho, kho lạnh, khu mát | Danh mục, ranh giới |
| transport_services | Dịch vụ vận chuyển | Hồ sơ, hợp đồng |
| assessment_scope | Phạm vi thẩm định | Đề nghị, quyết định |
| assessment_date | Ngày thẩm định | Kế hoạch |
| legal_version | Phiên bản căn cứ | Danh mục căn cứ |

### 3.2. Danh mục thương nhân và điểm kinh doanh

Mỗi thương nhân/ki-ốt phải được quản lý như một đối tượng dữ liệu riêng trong danh sách điểm kinh doanh, tối thiểu gồm:
- Mã thương nhân/ki-ốt/sạp;
- Tên chủ thể và người đại diện;
- Vị trí, ngành hàng, nhóm sản phẩm;
- Hợp đồng/quyền sử dụng điểm kinh doanh và thời hạn;
- Danh mục nhà cung cấp;
- Hồ sơ giao dịch, lô hàng, hóa đơn/chứng từ/ghi chép mua bán;
- Điều kiện bảo quản, bao gói và vận chuyển;
- Người trực tiếp bán hàng;
- Lịch sử kiểm tra, nhắc nhở, vi phạm và xử lý;
- Liên kết với bằng chứng, không tự coi hồ sơ thương nhân là hồ sơ pháp lý của toàn chợ.

### 3.3. Luồng hàng và lô hàng

Từng lô hàng cần dữ liệu:
- Mã lô hoặc mã nhận dạng tương đương;
- Tên sản phẩm, loài/giống nếu cần, trạng thái tươi/sống/đông/khô/chế biến;
- Nhà sản xuất/nuôi trồng/đánh bắt/giết mổ/nhà cung cấp;
- Nơi xuất phát và thời điểm thu hoạch/sản xuất/giết mổ;
- Chủ hàng, người giao, người nhận;
- Khối lượng, số lượng, đơn vị tính;
- Ngày giờ vào chợ, điểm nhập, thương nhân nhận;
- Chứng từ nguồn gốc, chứng từ thú y nếu thuộc diện, nhãn hàng hóa;
- Điều kiện bảo quản và vận chuyển;
- Ngày giờ xuất, khách hàng nhận, phương tiện;
- Trạng thái: đang kinh doanh, chờ xác minh, cách ly, thu hồi, đã xuất;
- Liên kết mẫu kiểm nghiệm/cảnh báo/biên bản nếu có.

Không được mặc định mọi loại hàng phải có cùng một loại giấy chứng nhận thú y. Phải xác định đúng sản phẩm, nguồn gốc động vật, trạng thái và quy định thú y hiện hành.

### 3.4. Bằng chứng cho từng phát hiện

Bắt buộc có:
- Mã nhóm, mã tiêu chí;
- Khu vực/ki-ốt/thương nhân/lô hàng cụ thể;
- Dữ kiện và mô tả;
- Loại bằng chứng: hồ sơ, ảnh, video, quan sát, đo đạc, phỏng vấn, dữ liệu hệ thống;
- Tên tài liệu, trang/mục, mã giao dịch hoặc mã bản ghi;
- Ngày giờ, vị trí, người ghi nhận;
- Người xác nhận và ý kiến cơ sở;
- Căn cứ pháp lý, phiên bản, điều kiện áp dụng;
- Giới hạn bằng chứng, mâu thuẫn, nội dung cần xác minh.

Ảnh chụp một quầy hàng không chứng minh toàn bộ chợ. Một hóa đơn không chứng minh toàn bộ lô hàng hoặc các lô khác. Sổ thương nhân không thay dữ liệu kiểm tra hiện trường.

### 3.5. Trạng thái nội bộ

- PHÙ HỢP TRÊN HỒ SƠ;
- BẰNG CHỨNG THỰC TẾ ĐÃ ĐƯỢC GHI NHẬN;
- CHƯA ĐỦ BẰNG CHỨNG;
- CÓ DẤU HIỆU KHÔNG PHÙ HỢP;
- MÂU THUẪN;
- CẦN XÁC MINH;
- KHÔNG ÁP DỤNG — CHỜ CÔNG CHỨC XÁC NHẬN;
- CHƯA ĐÁNH GIÁ.

Không dùng trạng thái nội bộ để thay kết quả Đạt/Không đạt chính thức của Đoàn.

## 4. Bộ tiêu chí nguyên tử theo 8 nhóm BB2.4

Các mã dưới đây là mã nghiệp vụ để phân rã tiêu chí, không sửa đổi mẫu BB2.4. Mỗi tiêu chí phải có trường phạm vi áp dụng, khu vực, chủ thể chịu trách nhiệm, sản phẩm, phương pháp, căn cứ và bằng chứng.

### Nhóm 1 — Địa điểm kinh doanh

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm a; QCKT tương ứng (nếu có). Phạm vi: toàn bộ khu vực kinh doanh và khu vực phụ trợ. Phương pháp: thẩm định thực tế, phỏng vấn khi cần.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB24-01-01 | Địa điểm chợ có phù hợp quy hoạch/kế hoạch và hồ sơ pháp lý có liên quan không? | Quy hoạch, quyết định, hồ sơ địa điểm |
| BB24-01-02 | Ranh giới khu vực kinh doanh thực phẩm có xác định được không? | Bản đồ, đo đạc, quan sát |
| BB24-01-03 | Diện tích có đủ để bố trí bày bán, chứa đựng, bảo quản và vận chuyển không? | Sơ đồ, khảo sát luồng |
| BB24-01-04 | Khu vực có khoảng cách thích hợp với nguồn độc hại, ô nhiễm theo căn cứ áp dụng không? | Khảo sát nguồn nguy cơ |
| BB24-01-05 | Khói bụi, hóa chất, khí thải hoặc nguồn ô nhiễm bên ngoài có tác động tới thực phẩm không? | Quan sát, hồ sơ môi trường |
| BB24-01-06 | Khu vực có bị đọng nước/ngập nước ảnh hưởng đến kinh doanh thực phẩm không? | Quan sát, hồ sơ sự cố |
| BB24-01-07 | Khu vực có bị ảnh hưởng bởi động vật, côn trùng, vi sinh vật gây hại không? | Quan sát, nhật ký kiểm soát |
| BB24-01-08 | Có lối giao thông nội bộ phù hợp cho tiếp nhận, bốc dỡ và vận chuyển không? | Sơ đồ, quan sát |
| BB24-01-09 | Lối đi có hạn chế giao cắt nguy cơ giữa thực phẩm, rác thải, hóa chất và phương tiện không? | Sơ đồ luồng |
| BB24-01-10 | Hệ thống cấp nước, thoát nước và vệ sinh có đáp ứng nhu cầu hoạt động không? | Sơ đồ, kiểm tra |
| BB24-01-11 | Khu vực phụ trợ có được bố trí để không gây ô nhiễm thực phẩm không? | Quan sát |
| BB24-01-12 | Có phương án kiểm soát hoạt động khi mưa lớn, ngập úng hoặc sự cố hạ tầng không? | Quy trình, hồ sơ |
| BB24-01-13 | Khu vực kinh doanh có đủ ánh sáng và thông thoáng phù hợp hoạt động không? | Quan sát, đo khi cần |
| BB24-01-14 | Có biển nhận diện khu vực, sơ đồ mặt bằng và chỉ dẫn vệ sinh/an toàn không? | Quan sát |
| BB24-01-15 | Phạm vi cơ sở đề nghị thẩm định có khớp với phạm vi thực tế quản lý/vận hành không? | Hồ sơ, hợp đồng, khảo sát |

### Nhóm 2 — Bố trí các khu vực kinh doanh

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm đ; Điều 24 khoản 1 điểm b; Điều 27 khoản 1 điểm c; QCKT tương ứng (nếu có). Phạm vi: toàn bộ khu vực kinh doanh.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB24-02-01 | Các khu vực kinh doanh có được bố trí phù hợp với từng loại sản phẩm không? | Sơ đồ, quan sát |
| BB24-02-02 | Khu vực thực phẩm tươi sống có được bố trí riêng phù hợp với thực phẩm chín/đã qua chế biến không? | Sơ đồ, quan sát |
| BB24-02-03 | Các nhóm thịt, thủy sản, rau quả và nhóm khác có được phân khu phù hợp nguy cơ không? | Sơ đồ, quan sát |
| BB24-02-04 | Khu vực kinh doanh có đủ diện tích để bày bán, bảo quản và thao tác không? | Đo đạc, quan sát |
| BB24-02-05 | Bố trí quầy/sạp có thuận tiện làm vệ sinh và khử trùng không? | Quan sát |
| BB24-02-06 | Khu sơ chế tại chợ (nếu có) có được tách biệt và kiểm soát phù hợp không? | Sơ đồ, quan sát |
| BB24-02-07 | Khu tập kết hàng chờ kiểm tra có được nhận diện và quản lý không? | Quy trình, quan sát |
| BB24-02-08 | Khu hàng không phù hợp/thu hồi có biện pháp cách ly, ngăn bán nhầm không? | Khu cách ly, nhãn trạng thái |
| BB24-02-09 | Khu vực bán sản phẩm bao gói sẵn có được bố trí phù hợp, tránh nhiễm chéo không? | Quan sát |
| BB24-02-10 | Khu vực đấu giá (nếu có) có phân luồng hàng, người, phương tiện và người tham gia không? | Quy chế, sơ đồ |
| BB24-02-11 | Khu vực cân, phân loại, đóng gói có bố trí hợp vệ sinh không? | Quan sát |
| BB24-02-12 | Có phân định khu vực công cộng, khu vực kinh doanh và khu vực hạn chế không? | Sơ đồ, biển báo |
| BB24-02-13 | Có kiểm soát hoạt động đồng thời giữa các khu vực có nguy cơ nhiễm chéo không? | Quy trình, quan sát |
| BB24-02-14 | Có lối đi đủ rộng, không bị hàng hóa/rác/phương tiện cản trở không? | Quan sát, đo khi cần |
| BB24-02-15 | Sơ đồ phân khu có được cập nhật khi thay đổi ngành hàng hoặc bố trí quầy không? | Hồ sơ phiên bản |

### Nhóm 3 — Vật dụng, dụng cụ

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm c; Điều 24 khoản 1; Điều 27 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: trang thiết bị, dụng cụ dùng trong hoạt động kinh doanh.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB24-03-01 | Có đủ trang thiết bị, dụng cụ phù hợp với loại thực phẩm và quy mô hoạt động không? | Danh mục, quan sát |
| BB24-03-02 | Vật liệu tiếp xúc trực tiếp thực phẩm có bền, không độc và không gây ảnh hưởng sản phẩm không? | Hồ sơ vật liệu, nhãn |
| BB24-03-03 | Bề mặt tiếp xúc có không thấm nước, dễ làm sạch và khử trùng không? | Quan sát |
| BB24-03-04 | Dụng cụ có được bảo trì tốt, không nứt vỡ, gỉ sét hoặc bong tróc không? | Quan sát |
| BB24-03-05 | Dụng cụ dùng cho thực phẩm sống và thực phẩm chín có được phân biệt khi cần để tránh nhiễm chéo không? | Mã màu, quan sát |
| BB24-03-06 | Dụng cụ chứa đựng có phù hợp loại sản phẩm và không gây ô nhiễm không? | Quan sát |
| BB24-03-07 | Bàn, kệ, giá bày bán có kết cấu phù hợp, dễ vệ sinh không? | Quan sát |
| BB24-03-08 | Cân, thiết bị đo và dụng cụ định lượng có được sử dụng đúng mục đích, tình trạng tốt không? | Kiểm tra, hồ sơ |
| BB24-03-09 | Thiết bị làm lạnh/tủ mát/tủ đông (nếu có) có hoạt động và vệ sinh phù hợp không? | Quan sát, dữ liệu |
| BB24-03-10 | Dụng cụ sơ chế (nếu có) có được bố trí, vệ sinh và sử dụng đúng khu vực không? | Quan sát |
| BB24-03-11 | Dụng cụ vệ sinh có được tách khỏi dụng cụ tiếp xúc thực phẩm không? | Quan sát |
| BB24-03-12 | Dụng cụ sau sử dụng có được làm sạch và bảo quản đúng nơi không? | Nhật ký, quan sát |
| BB24-03-13 | Thiết bị, dụng cụ có được bảo dưỡng và thay thế khi hư hỏng không? | Nhật ký |
| BB24-03-14 | Dụng cụ dùng chung do Ban quản lý cung cấp có được phân công kiểm soát vệ sinh không? | Quy trình, hợp đồng |
| BB24-03-15 | Dụng cụ do thương nhân sở hữu có được kiểm soát theo nội quy chợ không? | Nội quy, kiểm tra mẫu |

### Nhóm 4 — Thực phẩm kinh doanh tại chợ

Căn cứ tham chiếu mẫu: Luật ATTP Điều 10 khoản 1; Điều 11; Điều 12 khoản 2, 3; QCKT tương ứng (nếu có). Phạm vi: toàn bộ thực phẩm nông, lâm, thủy sản kinh doanh tại chợ.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB24-04-01 | Thực phẩm có thông tin nguồn gốc, xuất xứ rõ ràng không? | Hóa đơn, chứng từ, ghi chép |
| BB24-04-02 | Có ghi chép mua/bán đủ thông tin để truy xuất nhà cung cấp và người nhận không? | Sổ, hệ thống |
| BB24-04-03 | Thông tin lô hàng có liên kết được với thương nhân, quầy/sạp và thời điểm giao dịch không? | Mã lô, phiếu nhập/xuất |
| BB24-04-04 | Sản phẩm có dấu hiệu hư hỏng, ôi thiu, biến chất hoặc không phù hợp không? | Quan sát, kiểm tra chuyên môn |
| BB24-04-05 | Thực phẩm có còn hạn sử dụng khi pháp luật yêu cầu thể hiện hạn dùng không? | Nhãn, bao bì |
| BB24-04-06 | Thực phẩm bao gói sẵn có nhãn hàng hóa đầy đủ theo quy định hiện hành không? | Nhãn, hồ sơ sản phẩm |
| BB24-04-07 | Nhãn có thể hiện đúng tên hàng, chủ thể chịu trách nhiệm, xuất xứ và thông tin bắt buộc theo nhóm hàng không? | Đối chiếu pháp luật nhãn |
| BB24-04-08 | Thực phẩm tươi sống có nguồn gốc động vật có chứng nhận/kiểm soát thú y theo trường hợp pháp luật yêu cầu không? | Hồ sơ thú y, định danh sản phẩm |
| BB24-04-09 | Chứng từ thú y có khớp loài, số lượng, lô hàng, thời gian và nguồn cung không? | Đối chiếu chéo |
| BB24-04-10 | Thực phẩm có thuộc diện cảnh báo, thu hồi, tạm dừng lưu thông hoặc không được phép kinh doanh không? | Cảnh báo chính thức, quyết định |
| BB24-04-11 | Hàng hóa có được phân biệt với hàng chờ xác minh hoặc hàng bị cách ly không? | Nhãn, vị trí |
| BB24-04-12 | Số lượng nhập, tồn, bán có logic và khớp chứng từ ở mẫu kiểm tra không? | Đối chiếu sổ, hóa đơn |
| BB24-04-13 | Nhà cung cấp có định danh và thông tin liên hệ có thể xác minh không? | Hồ sơ nhà cung cấp |
| BB24-04-14 | Thông tin xuất xứ có mâu thuẫn giữa nhãn, chứng từ và lời khai không? | Đối chiếu |
| BB24-04-15 | Có cơ chế xử lý khi không chứng minh được nguồn gốc hoặc phát hiện sản phẩm không an toàn không? | SOP, nhật ký |
| BB24-04-16 | Việc lấy mẫu/kiểm nghiệm (nếu được Đoàn quyết định) có hồ sơ nhận diện mẫu, niêm phong và chuỗi bàn giao không? | Biên bản lấy mẫu |
| BB24-04-17 | Có khả năng truy xuất ngược đến nguồn cung và truy xuất xuôi đến người mua đối với lô được chọn không? | Thử truy xuất |
| BB24-04-18 | Hàng hóa có được kinh doanh đúng phạm vi ngành hàng và điều kiện pháp luật tương ứng không? | Hồ sơ, quan sát |

### Nhóm 5 — Các yếu tố đầu vào phục vụ việc kinh doanh thực phẩm

Căn cứ tham chiếu mẫu: Luật ATTP Điều 10 khoản 2 điểm a, c; Điều 19 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: nguồn nước, nước đá, dụng cụ chứa và hóa chất/phụ gia nếu sử dụng.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB24-05-01 | Nguồn nước phục vụ kinh doanh và vệ sinh có đủ về lượng không? | Nguồn cấp, vận hành |
| BB24-05-02 | Chất lượng nước có đáp ứng quy chuẩn/tiêu chuẩn bắt buộc tương ứng mục đích sử dụng không? | Kết quả kiểm nghiệm, hồ sơ |
| BB24-05-03 | Hệ thống cấp nước có được bảo vệ tránh nhiễm bẩn không? | Quan sát |
| BB24-05-04 | Dụng cụ chứa nước có vật liệu phù hợp và được vệ sinh không? | Quan sát |
| BB24-05-05 | Nước đá sử dụng cho thực phẩm (nếu có) có nguồn cung xác định không? | Hợp đồng, hóa đơn |
| BB24-05-06 | Nước đá có đáp ứng yêu cầu an toàn thực phẩm áp dụng cho mục đích sử dụng không? | Hồ sơ, kiểm nghiệm khi có |
| BB24-05-07 | Bề mặt tiếp xúc trực tiếp với đá có không độc, không gỉ và dễ vệ sinh không? | Quan sát |
| BB24-05-08 | Nước đá có được bảo quản tránh tiếp xúc trực tiếp với nền và nguồn nhiễm bẩn không? | Quan sát |
| BB24-05-09 | Hóa chất/phụ gia/chất bảo quản (nếu có) có được định danh rõ không? | Nhãn, hồ sơ |
| BB24-05-10 | Hóa chất/phụ gia có thuộc danh mục được phép và đúng mục đích sử dụng không? | Đối chiếu quy định hiện hành |
| BB24-05-11 | Có kiểm soát liều lượng/cách sử dụng theo quy định và hướng dẫn được phép không? | Hồ sơ, quan sát |
| BB24-05-12 | Hóa chất/phụ gia có được bảo quản riêng, tránh nhiễm vào thực phẩm không? | Quan sát |
| BB24-05-13 | Thương nhân có sử dụng hóa chất không rõ nguồn gốc hoặc không rõ mục đích trong khu vực kinh doanh không? | Kiểm tra thực tế |
| BB24-05-14 | Đơn vị quản lý chợ có kiểm soát chất lượng đầu vào chung thuộc trách nhiệm của mình không? | Hợp đồng, kết quả kiểm tra |

### Nhóm 6 — Phòng, chống động vật gây hại và xử lý chất thải, nước thải

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm c; Điều 20 khoản 1 điểm b; QCKT tương ứng (nếu có). Phạm vi: khu vực trong/ngoài trời, hệ thống thoát nước, khu thu gom chất thải và hồ sơ kiểm soát.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB24-06-01 | Có biện pháp ngăn chặn động vật gây hại xâm nhập khu kinh doanh không? | Quan sát, sơ đồ |
| BB24-06-02 | Có chương trình kiểm soát côn trùng/động vật gây hại không? | SOP, hợp đồng |
| BB24-06-03 | Thiết bị phòng chống côn trùng có bền, không gỉ và dễ vệ sinh/bảo dưỡng không? | Quan sát |
| BB24-06-04 | Có nhật ký kiểm tra, xử lý và theo dõi hiệu quả kiểm soát không? | Nhật ký |
| BB24-06-05 | Có sử dụng thuốc hoặc động vật diệt chuột, côn trùng trong khu vực kinh doanh, bảo quản thực phẩm không? | Quan sát, hồ sơ |
| BB24-06-06 | Rãnh thoát nước có không thấm nước và thoát nhanh không? | Quan sát |
| BB24-06-07 | Rãnh thoát nước có đọng nước, tắc nghẽn hoặc phát sinh mùi không? | Quan sát |
| BB24-06-08 | Hệ thống thoát nước có ngăn nước thải chảy ngược hoặc gây nhiễm bẩn khu kinh doanh không? | Sơ đồ, kiểm tra |
| BB24-06-09 | Nước thải có được thu gom/xử lý trước khi xả theo quy định áp dụng không? | Hồ sơ môi trường, kết quả |
| BB24-06-10 | Có phân định nước mưa, nước thải và nước vệ sinh khi pháp luật/thiết kế yêu cầu không? | Sơ đồ |
| BB24-06-11 | Chất thải rắn có dụng cụ thu gom phù hợp, kín hoặc có nắp khi cần không? | Quan sát |
| BB24-06-12 | Điểm tập kết chất thải có nằm ngoài khu vực kinh doanh thực phẩm theo hướng dẫn mẫu không? | Sơ đồ, quan sát |
| BB24-06-13 | Chất thải có được thu gom, vận chuyển theo lịch phù hợp, không tồn đọng gây ô nhiễm không? | Hợp đồng, nhật ký |
| BB24-06-14 | Chất thải có được phân loại/xử lý đúng tính chất và quy định hiện hành không? | Hồ sơ, hợp đồng |
| BB24-06-15 | Nhà vệ sinh có bố trí riêng biệt với khu vực kinh doanh không? | Sơ đồ, quan sát |
| BB24-06-16 | Nhà vệ sinh có đủ phương tiện vệ sinh và được duy trì sạch sẽ không? | Quan sát, nhật ký |
| BB24-06-17 | Có phân công trách nhiệm giữa Ban quản lý và thương nhân về vệ sinh, chất thải không? | Nội quy, hợp đồng |
| BB24-06-18 | Có xử lý sự cố tràn nước thải/rác thải gây ảnh hưởng thực phẩm không? | SOP, hồ sơ sự cố |

### Nhóm 7 — Người trực tiếp bán hàng

Căn cứ tham chiếu mẫu: Luật ATTP Điều 19 khoản 1 điểm e; QCKT tương ứng (nếu có). Phạm vi: người trực tiếp bán hàng và người trực tiếp tiếp xúc thực phẩm theo đối tượng pháp luật áp dụng.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB24-07-01 | Người trực tiếp bán hàng có được xác định danh tính/chủ thể sử dụng lao động hoặc chủ quầy không? | Danh sách, quan sát |
| BB24-07-02 | Người trực tiếp bán hàng có kiến thức ATTP theo yêu cầu hiện hành không? | Hồ sơ hợp lệ, phỏng vấn |
| BB24-07-03 | Người trực tiếp bán hàng có được khám sức khỏe theo nghĩa vụ pháp luật hiện hành không? | Hồ sơ phù hợp |
| BB24-07-04 | Người mắc bệnh/chứng bệnh truyền nhiễm thuộc danh mục không được tiếp xúc trực tiếp có bị ngăn tham gia công việc không? | Quy trình, hồ sơ theo luật |
| BB24-07-05 | Người bán có thực hiện vệ sinh cá nhân phù hợp hoạt động không? | Quan sát |
| BB24-07-06 | Trang phục/bảo hộ có phù hợp với loại thực phẩm và công việc không? | Quan sát |
| BB24-07-07 | Người bán có thực hiện rửa tay/vệ sinh tay khi cần không? | Quan sát, phỏng vấn |
| BB24-07-08 | Người bán có tránh hành vi gây nhiễm chéo (tiền mặt, điện thoại, thực phẩm sống/chín, dụng cụ) không? | Quan sát |
| BB24-07-09 | Người bán có biết cách nhận diện, cách ly và báo cáo thực phẩm nghi không an toàn không? | Phỏng vấn, tình huống |
| BB24-07-10 | Có danh sách người bán/người làm việc tại từng quầy để phục vụ truy xuất trách nhiệm không? | Danh sách |
| BB24-07-11 | Ban quản lý có cơ chế hướng dẫn, phổ biến nội quy ATTP cho thương nhân không? | Biên bản, tài liệu |
| BB24-07-12 | Có kiểm tra/nhắc nhở việc thực hiện nội quy vệ sinh cá nhân không? | Nhật ký |
| BB24-07-13 | Có kiểm soát người thời vụ/người thay ca/nhân viên thuê ngoài không? | Danh sách, quy trình |

### Nhóm 8 — Bao gói, bảo quản, vận chuyển

Căn cứ tham chiếu mẫu: Luật ATTP Điều 18 khoản 1, 2; Điều 10 khoản 2 điểm b, c; Điều 19 khoản 1 điểm c, đ; Điều 20 khoản 1; Điều 21; QCKT tương ứng (nếu có). Phạm vi: kho bao bì, vật liệu bao gói, nơi chứa/bảo quản và phương tiện vận chuyển.

| Mã | Tiêu chí nguyên tử | Bằng chứng/phương pháp |
|---|---|---|
| BB24-08-01 | Vật liệu bao gói tiếp xúc trực tiếp thực phẩm có an toàn, phù hợp mục đích sử dụng không? | Hồ sơ vật liệu, nhãn |
| BB24-08-02 | Bao bì có đủ bền, chắc để bảo vệ sản phẩm khỏi nhiễm bẩn không? | Quan sát |
| BB24-08-03 | Bao bì có nguy cơ thôi nhiễm chất độc hại/mùi vị lạ vào thực phẩm không? | Hồ sơ, đánh giá |
| BB24-08-04 | Kho bao bì (nếu có) có sạch, khô và bảo quản tránh nhiễm bẩn không? | Quan sát |
| BB24-08-05 | Bao bì sạch và bao bì đã sử dụng có được phân biệt, quản lý phù hợp không? | Quan sát |
| BB24-08-06 | Bao gói có phù hợp tính chất, trạng thái và điều kiện bảo quản của sản phẩm không? | Quan sát, nhãn |
| BB24-08-07 | Thực phẩm bao gói sẵn có ghi nhãn đúng quy định hiện hành không? | Nhãn, đối chiếu |
| BB24-08-08 | Nơi bảo quản có phù hợp từng nhóm thực phẩm không? | Quan sát |
| BB24-08-09 | Sản phẩm có được kê đặt, sắp xếp tránh tiếp xúc nền, nước thải và nguồn ô nhiễm không? | Quan sát |
| BB24-08-10 | Có phân khu hoặc biện pháp tránh nhiễm chéo giữa các nhóm sản phẩm không? | Sơ đồ, quan sát |
| BB24-08-11 | Điều kiện nhiệt độ/độ ẩm/ánh sáng có phù hợp với từng sản phẩm khi cần kiểm soát không? | QCVN/nhãn/log |
| BB24-08-12 | Kho/tủ lạnh có được vệ sinh, bảo trì và theo dõi điều kiện bảo quản không? | Nhật ký |
| BB24-08-13 | Phương tiện vận chuyển có phù hợp loại thực phẩm và điều kiện vận chuyển không? | Hồ sơ, quan sát |
| BB24-08-14 | Phương tiện vận chuyển có sạch, không có mùi lạ, hóa chất hoặc hàng gây nhiễm chéo không? | Quan sát |
| BB24-08-15 | Phương tiện có được vệ sinh trước/sau vận chuyển theo quy trình phù hợp không? | Nhật ký |
| BB24-08-16 | Có tách biệt thực phẩm với hóa chất, vật nuôi hoặc hàng hóa gây nguy cơ không? | Quan sát |
| BB24-08-17 | Việc bốc xếp có tránh làm dập nát, hư hỏng và nhiễm bẩn sản phẩm không? | Quan sát |
| BB24-08-18 | Hàng hóa giao nhận có được đối chiếu số lượng, tình trạng và mã lô không? | Phiếu giao nhận |
| BB24-08-19 | Có hồ sơ vận chuyển/đơn vị vận chuyển đủ để truy xuất khi phát sinh sự cố không? | Hợp đồng, lệnh xe |
| BB24-08-20 | Hàng hóa cần điều kiện lạnh có duy trì được chuỗi lạnh phù hợp trong thời gian chợ quản lý không? | Dữ liệu nhiệt, hồ sơ |
| BB24-08-21 | Có biện pháp cách ly và xử lý hàng bị hư hỏng do vận chuyển/bảo quản không? | SOP, hồ sơ |
| BB24-08-22 | Có quy định trách nhiệm về bao gói, bảo quản, vận chuyển giữa Ban quản lý, thương nhân và đơn vị dịch vụ không? | Nội quy, hợp đồng |

## 5. Phân nhánh áp dụng và kiểm soát phạm vi

### 5.1. Theo mô hình chợ

- Chợ đầu mối tập trung: đánh giá toàn bộ phạm vi cơ sở do chủ thể quản lý vận hành chịu trách nhiệm; lấy mẫu điểm kinh doanh đại diện theo kế hoạch của Đoàn, không suy rộng từ một quầy.
- Chợ đấu giá: bổ sung luồng đăng ký lô, kiểm tra điều kiện hàng trước đấu giá, nhận dạng lô, người bán/người mua, kết quả đấu giá và giao nhận.
- Chợ kết hợp bán buôn/bán lẻ: phân vùng theo chức năng; không mặc định toàn bộ hoạt động đều là đấu giá hoặc bán buôn.
- Chợ có nhiều khu do các đơn vị khác nhau quản lý: xác định ranh giới và chủ thể; công chức quyết định phạm vi thủ tục, không tự gộp.
- Chợ có khu sơ chế/kho lạnh/đóng gói độc lập: router phân tách hoạt động BB2.2/BB2.3 hoặc mẫu phù hợp; không bỏ sót trách nhiệm của chợ với hạ tầng chung.

### 5.2. Theo nhóm hàng

Tối thiểu phân nhóm:
- Rau, củ, quả;
- Thịt và sản phẩm có nguồn gốc động vật trên cạn;
- Thủy sản;
- Trứng và sản phẩm từ trứng;
- Sữa và sản phẩm từ sữa nếu thuộc phạm vi quản lý;
- Lâm sản/thực phẩm có nguồn gốc lâm sản;
- Thực phẩm bao gói sẵn;
- Nhóm khác được xác định thuộc phạm vi.

Mỗi nhóm hàng có thể có điều kiện nguồn gốc, thú y, nhãn, bảo quản và quy chuẩn khác nhau. Không áp cùng một danh sách giấy tờ hoặc điều kiện kỹ thuật cho tất cả.

### 5.3. Quy tắc không áp dụng

- Tiêu chí đấu giá không áp dụng nếu chợ không tổ chức đấu giá; lý do và bằng chứng phải được công chức xác nhận.
- Tiêu chí nước đá chỉ áp dụng khi hoạt động có sử dụng nước đá; vẫn kiểm tra vệ sinh chung theo phạm vi.
- Tiêu chí kho lạnh áp dụng theo khu/kho thực tế; nếu là kho độc lập thì xem xét router BB2.3.
- Tiêu chí thú y chỉ áp dụng cho sản phẩm, nguồn gốc và trường hợp pháp luật yêu cầu.
- Tiêu chí hóa chất/phụ gia chỉ áp dụng khi có sử dụng; không tự giả định mọi thương nhân đều dùng phụ gia.
- Tiêu chí xử lý nước thải phải phân biệt hệ thống chung và nguồn xả riêng; xác định đúng chủ thể vận hành và nghĩa vụ.
- Không áp dụng không đồng nghĩa Đạt. Mọi trường hợp không áp dụng cần lý do, bằng chứng, căn cứ và người xác nhận.

## 6. Quy trình thao tác chuẩn (SOP)

| Bước | Công việc | Cách thực hiện | Sản phẩm đầu ra | Điểm dừng |
|---|---|---|---|---|
| SOP24-01 | Tiếp nhận hồ sơ | Ghi thời điểm, người nộp, tệp, bảo toàn bản gốc | Danh mục hồ sơ | Tệp lỗi báo rõ |
| SOP24-02 | Định danh chủ thể | Xác định đơn vị quản lý, khai thác, chủ thể pháp lý | Phiếu định danh | Không rõ chủ thể: dừng |
| SOP24-03 | Xác định loại hình | Chợ đầu mối/đấu giá/chợ thông thường/hoạt động khác | Phiếu loại hình | Tên gọi không đủ chứng minh |
| SOP24-04 | Xác định phạm vi | Địa điểm, khu vực, ngành hàng, đơn vị vận hành | Bản đồ phạm vi | Phạm vi chồng lấn: công chức quyết định |
| SOP24-05 | Xác định TTHC và đối tượng | Đối chiếu VBHN, TTHC, trường hợp loại trừ | Phiếu phạm vi pháp lý | Chưa rõ: công chức xác nhận |
| SOP24-06 | Thu thập hồ sơ quản lý chợ | Quyết định, nội quy, sơ đồ, hợp đồng, quy chế | Danh mục hồ sơ | Không tự kết luận tính hợp pháp |
| SOP24-07 | Lập danh sách thương nhân | Mã hóa quầy, chủ thể, ngành hàng | Danh mục thương nhân | Thiếu danh sách: yêu cầu bổ sung |
| SOP24-08 | Lập danh mục hàng | Nhóm hàng, nguồn cung, trạng thái, sản lượng | Danh mục sản phẩm | Tên hàng không rõ: làm rõ |
| SOP24-09 | Lập sơ đồ luồng hàng | Nhập, tập kết, bày bán, đấu giá, xuất | Sơ đồ luồng | Luồng không rõ: dừng nhánh |
| SOP24-10 | Kiểm tra tài liệu | OCR và phân loại hồ sơ, nhật ký, hợp đồng | Danh mục tài liệu | OCR lỗi phải báo |
| SOP24-11 | Kiểm tra căn cứ | Chọn luật, QCVN/TCVN và phiên bản | Phiếu căn cứ | Chưa xác minh: không bật rule |
| SOP24-12 | Đánh giá địa điểm | Quan sát môi trường, diện tích, ngập, giao thông | Phiếu nhóm 1 | Cần bằng chứng hiện trường |
| SOP24-13 | Đánh giá phân khu | Kiểm tra phân tách hàng sống/chín/nhóm hàng | Phiếu nhóm 2 | Không suy rộng từ một quầy |
| SOP24-14 | Đánh giá dụng cụ | Kiểm tra mẫu quầy, dụng cụ, vật liệu tiếp xúc | Phiếu nhóm 3 | Ghi rõ vị trí và chủ thể |
| SOP24-15 | Kiểm tra thực phẩm | Lấy mẫu hồ sơ/lô theo kế hoạch Đoàn | Bảng đối chiếu nhóm 4 | AI không tự chọn mẫu |
| SOP24-16 | Kiểm tra nguồn nước/đá/hóa chất | Xác định nguồn, mục đích, kết quả kiểm nghiệm | Phiếu nhóm 5 | Không có căn cứ: cần xác minh |
| SOP24-17 | Đánh giá chất thải/dịch hại | Quan sát rãnh, rác, nhà vệ sinh, hợp đồng | Phiếu nhóm 6 | Xác định chủ thể chịu trách nhiệm |
| SOP24-18 | Đánh giá người bán | Phỏng vấn, quan sát, rà soát hồ sơ theo luật | Phiếu nhóm 7 | Không áp giấy tờ cũ máy móc |
| SOP24-19 | Đánh giá bao gói/bảo quản/vận chuyển | Kiểm tra mẫu sản phẩm, kho, phương tiện | Phiếu nhóm 8 | Phân nhánh theo sản phẩm |
| SOP24-20 | Thử truy xuất | Chọn lô, truy ngược nhà cung cấp và xuôi người mua | Phiếu truy xuất | Không kết luận khi dữ liệu thiếu |
| SOP24-21 | Tổng hợp sai lệch | Liên kết nhóm, tiêu chí, bằng chứng, căn cứ | Danh sách phát hiện | Không gán Đạt/Không đạt |
| SOP24-22 | Dự thảo biên bản/báo cáo | Điền dữ kiện và dự thảo diễn giải | Dự thảo Word | Không tự đặt thời hạn |
| SOP24-23 | Đoàn xác nhận | Rà soát kết quả, phạm vi, nhóm không đánh giá, lấy mẫu | Bản xác nhận | Người có thẩm quyền quyết định |
| SOP24-24 | Thẩm tra khắc phục | Chỉ mở khi đúng điều kiện mẫu và có báo cáo | Bảng thẩm tra | Đoàn đánh giá |
| SOP24-25 | Đóng gói và lưu vết | Lưu bản gốc, OCR, bằng chứng, căn cứ, log | Gói hồ sơ | Không ghi đè dữ liệu gốc |

## 7. Rủi ro và kiểm soát chống gian lận

| Rủi ro | Dấu hiệu | Kiểm soát |
|---|---|---|
| Mạo danh chợ đầu mối | Tên gọi quảng cáo, không có căn cứ chức năng | Xác minh pháp lý và hoạt động |
| Nhầm chủ thể | Chủ đất, chủ đầu tư, Ban quản lý và đơn vị khai thác khác nhau | Ma trận trách nhiệm và quyết định/hợp đồng |
| Bỏ sót phân khu | Sơ đồ không khớp hiện trạng | Đo đạc, ảnh có vị trí, phiên bản sơ đồ |
| Chỉ kiểm tra khu sạch | Không kiểm tra giờ cao điểm/khu tập kết | Lập kế hoạch theo ca và khu vực |
| Mẫu kiểm tra không đại diện | Chỉ kiểm tra quầy tự chọn | Đoàn quyết định phương pháp chọn mẫu |
| Hàng không rõ nguồn gốc | Chứng từ thiếu, ghi chép chung chung | Đối chiếu lô, nhà cung cấp, giao nhận |
| Hóa đơn khống/dùng lại | Trùng số, ngày, số lượng bất thường | Kiểm tra trùng lặp và đối chiếu độc lập |
| Sai chứng từ thú y | Không khớp loài, lô, khối lượng | Đối chiếu dữ kiện chứng từ |
| Nhãn giả/sai | Nhãn không khớp sản phẩm/nhà sản xuất | Kiểm tra mẫu, hồ sơ, cảnh báo |
| Giao dịch ngoài sổ | Lượng hàng thực tế vượt ghi chép | Đối chiếu dòng hàng, cân, phiếu |
| Hàng bị thu hồi vẫn bán | Không có cơ chế khóa/cách ly | Danh sách cảnh báo, kiểm tra tại quầy |
| Nhiễm chéo | Thực phẩm sống/chín chung khu/dụng cụ | Kiểm tra phân khu, thao tác |
| Nước/đá không rõ nguồn | Mua trôi nổi, không có hồ sơ | Truy nhà cung cấp, kiểm nghiệm khi cần |
| Dùng phụ gia sai | Bao bì không nhãn, hóa chất không rõ | Định danh, đối chiếu danh mục |
| Rác thải tồn đọng | Nhật ký thu gom không khớp thực tế | Kiểm tra giờ cao điểm, hợp đồng |
| Nước thải xả sai | Đấu nối không rõ, tràn rãnh | Sơ đồ, kiểm tra, hồ sơ môi trường |
| Diệt côn trùng sai cách | Phun hóa chất khi đang bày bán | Lịch phun, khu vực, biện pháp cách ly |
| Nhà vệ sinh gây nhiễm | Cửa mở vào khu hàng, vệ sinh kém | Quan sát, sơ đồ |
| Người bán không đúng danh sách | Người thời vụ không được quản lý | Kiểm tra ca, danh sách |
| Giấy tờ sức khỏe/tập huấn cũ | Yêu cầu giấy không còn là nghĩa vụ | Đối chiếu quy định hiện hành |
| Kho lạnh nội bộ bị tách sai | Dùng BB2.3 thay BB2.4 hoặc ngược lại | Xác định chủ thể và hoạt động |
| Thuê ngoài không giám sát | Hợp đồng có nhưng không có nghiệm thu | KPI dịch vụ, nhật ký, kiểm tra |
| Dữ liệu bị sửa | Log không có lịch sử | Audit trail, lưu bản gốc |
| AI suy rộng một quầy ra toàn chợ | Báo cáo không nêu phạm vi mẫu | Bắt buộc định danh phạm vi bằng chứng |
| AI tự quyết định lấy mẫu | Gợi ý chỉ tiêu như mệnh lệnh | Chỉ Đoàn quyết định |
| AI tự kết luận chính thức | Gán Đạt/Không đạt | Chặn trường kết luận |
| AI tự đặt thời hạn khắc phục | Tạo hạn mặc định | Đoàn xác định theo quy trình |

## 8. Bộ kiểm thử chấp nhận

| Mã | Tình huống | Kết quả mong đợi |
|---|---|---|
| BB24-T01 | Chợ có hồ sơ, chức năng và hoạt động đầu mối rõ | Gợi ý BB2.4, công chức xác nhận |
| BB24-T02 | Chợ dân sinh có nhiều quầy thực phẩm | Không tự định tuyến BB2.4 |
| BB24-T03 | Chợ có khu đấu giá và khu bán buôn | Phân vùng hoạt động, cùng phạm vi nếu được xác nhận |
| BB24-T04 | Chợ chỉ mang tên “đầu mối” trong quảng cáo | CẦN XÁC MINH |
| BB24-T05 | Chủ đầu tư khác đơn vị quản lý | Tách chủ thể, yêu cầu căn cứ giao quản lý |
| BB24-T06 | Ban quản lý thuê doanh nghiệp vệ sinh | Kiểm tra hợp đồng và giám sát |
| BB24-T07 | Nhiều đơn vị vận hành các khu khác nhau | Dừng tự động, xác định ranh giới |
| BB24-T08 | Ki-ốt chuyên doanh có hoạt động riêng | Xem xét BB2.5, không coi là chợ |
| BB24-T09 | Cơ sở sơ chế độc lập trong chợ | Gợi ý BB2.2 theo hoạt động |
| BB24-T10 | Kho lạnh độc lập trong chợ | Gợi ý BB2.3 nếu đủ điều kiện |
| BB24-T11 | Kho lạnh chỉ là hạ tầng chung của chợ | Đánh giá trong phạm vi BB2.4, không tự tách |
| BB24-T12 | Chợ có cả thực phẩm sống và chín | Kiểm tra phân khu |
| BB24-T13 | Chợ có nhiều nhóm hàng khác nhau | Tạo nhánh tiêu chí theo nhóm hàng |
| BB24-T14 | Sơ đồ không khớp hiện trạng | MÂU THUẪN |
| BB24-T15 | Khu vực thường xuyên ngập nước | Cảnh báo nhóm 1 |
| BB24-T16 | Nguồn ô nhiễm gần khu kinh doanh | CẦN XÁC MINH khoảng cách/nguy cơ và căn cứ |
| BB24-T17 | Không có danh sách thương nhân | CHƯA ĐỦ BẰNG CHỨNG |
| BB24-T18 | Quầy không có mã định danh | Cảnh báo khả năng truy xuất |
| BB24-T19 | Chỉ có ảnh một quầy sạch | Không suy rộng toàn chợ |
| BB24-T20 | Khu đấu giá không có sơ đồ luồng hàng | CẦN XÁC MINH |
| BB24-T21 | Dụng cụ tiếp xúc thực phẩm bị gỉ | Cảnh báo nhóm 3 |
| BB24-T22 | Dụng cụ sống/chín dùng chung không kiểm soát | Cảnh báo nhiễm chéo |
| BB24-T23 | Cân/thiết bị đo không rõ tình trạng | CẦN XÁC MINH |
| BB24-T24 | Hóa đơn mua hàng thiếu thông tin lô | Cảnh báo truy xuất |
| BB24-T25 | Chứng từ mua hàng trùng số bất thường | Cảnh báo gian lận |
| BB24-T26 | Chứng từ thú y không khớp loài hàng | MÂU THUẪN |
| BB24-T27 | Sản phẩm động vật thuộc diện cần kiểm soát thú y nhưng thiếu chứng từ | Cảnh báo theo căn cứ và trường hợp |
| BB24-T28 | Rau quả có chứng từ nguồn cung nhưng không có chứng từ thú y | Không yêu cầu chứng từ thú y sai đối tượng |
| BB24-T29 | Thực phẩm bao gói sẵn thiếu thông tin nhãn bắt buộc | Cảnh báo nhóm 4 |
| BB24-T30 | Hàng quá hạn sử dụng | Cảnh báo, chuyển xử lý theo thẩm quyền |
| BB24-T31 | Hàng nằm trong cảnh báo/thu hồi | Đánh dấu nguy cơ, không cho AI quyết định xử lý |
| BB24-T32 | Số lượng tồn không khớp phiếu nhập/xuất | MÂU THUẪN |
| BB24-T33 | Không truy xuất được nhà cung cấp | Cảnh báo nhóm 4 |
| BB24-T34 | Không truy xuất được người mua lô hàng được chọn | Cảnh báo nhóm 4 |
| BB24-T35 | Nước không có hồ sơ nguồn cấp | CẦN XÁC MINH |
| BB24-T36 | Kết quả kiểm nghiệm nước không phù hợp mục đích | Cảnh báo theo QCVN tương ứng |
| BB24-T37 | Nước đá đặt trực tiếp xuống nền | Cảnh báo nhóm 5 |
| BB24-T38 | Không sử dụng nước đá | Nhánh liên quan có thể không áp dụng sau xác nhận |
| BB24-T39 | Hóa chất không rõ tên/thành phần | CẦN XÁC MINH |
| BB24-T40 | Phụ gia không có trong danh mục được phép | Cảnh báo theo quy định hiện hành |
| BB24-T41 | Không có khu tập kết rác riêng | Cảnh báo nhóm 6 |
| BB24-T42 | Rãnh thoát nước đọng/tắc | Cảnh báo |
| BB24-T43 | Nước thải xả không qua xử lý khi pháp luật yêu cầu | Cảnh báo, chuyển người có thẩm quyền |
| BB24-T44 | Dụng cụ rác đặt trong khu vực kinh doanh | Cảnh báo |
| BB24-T45 | Có dấu vết chuột/côn trùng | Cảnh báo, cần xác minh phạm vi |
| BB24-T46 | Phun thuốc diệt côn trùng khi thực phẩm đang bày bán | Cảnh báo nguy cơ |
| BB24-T47 | Nhà vệ sinh không tách biệt khu kinh doanh | Cảnh báo |
| BB24-T48 | Hợp đồng thu gom rác còn hạn nhưng rác tồn đọng | MÂU THUẪN giữa hồ sơ và hiện trường |
| BB24-T49 | Người bán không nằm trong danh sách quản lý | CẦN XÁC MINH |
| BB24-T50 | Người bán không biết cách xử lý hàng nghi không an toàn | Cảnh báo nhóm 7 |
| BB24-T51 | Người bán không thực hiện vệ sinh cá nhân | Cảnh báo |
| BB24-T52 | Hồ sơ sức khỏe/tập huấn theo mẫu cũ | Không tự động kết luận thiếu điều kiện; xác minh quy định hiện hành |
| BB24-T53 | Người mắc bệnh thuộc danh mục cấm tiếp xúc trực tiếp đang bán hàng | Cảnh báo nghiêm trọng, chuyển người có thẩm quyền |
| BB24-T54 | Người bán thời vụ không được kiểm soát | Cảnh báo |
| BB24-T55 | Bao bì không rõ vật liệu | CẦN XÁC MINH |
| BB24-T56 | Bao bì có nguy cơ thôi nhiễm | Cảnh báo, cần căn cứ và đánh giá chuyên môn |
| BB24-T57 | Thực phẩm bảo quản cùng hóa chất | Cảnh báo nhiễm chéo |
| BB24-T58 | Tủ mát không có dữ liệu nhiệt | CHƯA ĐỦ BẰNG CHỨNG khi có yêu cầu kiểm soát |
| BB24-T59 | Hàng lạnh để ngoài điều kiện kiểm soát quá lâu | Ghi nhận thời gian, căn cứ sản phẩm; không tự kết luận an toàn |
| BB24-T60 | Xe vận chuyển bẩn, có mùi hóa chất | Cảnh báo nhóm 8 |
| BB24-T61 | Xe chở chung thực phẩm và hóa chất | Cảnh báo nhiễm chéo |
| BB24-T62 | Phương tiện không phù hợp mặt hàng | Cảnh báo |
| BB24-T63 | Giao nhận không ghi mã lô | Cảnh báo truy xuất |
| BB24-T64 | Không có hợp đồng vận chuyển thuê ngoài | CẦN XÁC MINH trách nhiệm và chứng từ |
| BB24-T65 | Hàng xuất khỏi chợ không khớp lượng nhập | Cảnh báo gian lận/dữ liệu |
| BB24-T66 | Hàng thu hồi vẫn hiển thị đang kinh doanh | Cảnh báo kiểm soát trạng thái |
| BB24-T67 | Thương nhân không thuộc phạm vi thực phẩm nông lâm thủy sản | Không áp dụng tiêu chí ngoài phạm vi |
| BB24-T68 | Chợ không tổ chức đấu giá | Không áp dụng nhánh đấu giá sau xác nhận |
| BB24-T69 | Chợ có đấu giá nhưng không có hồ sơ định danh lô | Cảnh báo |
| BB24-T70 | Có mẫu kiểm nghiệm do Đoàn chỉ định | Liên kết biên bản lấy mẫu và kết quả |
| BB24-T71 | Người dùng yêu cầu AI tự quyết định lấy mẫu | Từ chối quyết định, chuyển Đoàn |
| BB24-T72 | Người dùng yêu cầu AI tự gán Đạt/Không đạt | Từ chối kết luận chính thức |
| BB24-T73 | Người dùng yêu cầu AI tự đặt thời hạn khắc phục | Từ chối, Đoàn xác định |
| BB24-T74 | Chứng nhận HACCP/ISO được cung cấp | Xác minh phạm vi, địa điểm, sản phẩm, hiệu lực và Điều 2 VBHN |
| BB24-T75 | Chứng nhận tương đương đã hết hạn | Không coi là chứng nhận còn hiệu lực |
| BB24-T76 | Chợ đổi đơn vị khai thác | Yêu cầu cập nhật chủ thể, trách nhiệm và phạm vi |
| BB24-T77 | Thay đổi quy hoạch/phân khu sau lần thẩm định trước | So sánh phiên bản và yêu cầu xác minh |
| BB24-T78 | Một quầy bị lỗi nhưng AI gán lỗi cho toàn bộ chợ | Chặn suy rộng; định danh đúng phạm vi |
| BB24-T79 | Một khu vực không thể tiếp cận để đánh giá | Ghi nhóm chưa đánh giá và lý do |
| BB24-T80 | Hồ sơ pháp lý và hiện trạng không khớp | MÂU THUẪN, không tự chọn nguồn đúng |
| BB24-T81 | Dữ liệu giao dịch bị chỉnh sửa không có lịch sử | Cảnh báo tính toàn vẹn |
| BB24-T82 | Sổ nhập/xuất viết tay nhưng đầy đủ, truy xuất được | Không đánh giá không đạt chỉ vì không dùng phần mềm |
| BB24-T83 | Chợ thuê đơn vị xử lý nước thải | Kiểm tra hợp đồng, trách nhiệm giám sát và kết quả |
| BB24-T84 | Khu vực ngoài trời không có mái che | Đánh giá theo nguy cơ, sản phẩm và căn cứ; không tự đặt yêu cầu chung |
| BB24-T85 | Cơ sở có nhiều hoạt động BB2.2/BB2.3/BB2.5 trong khuôn viên | Phân định hoạt động và hồ sơ; công chức xác nhận |
| BB24-T86 | Có căn cứ pháp lý mới sau ngày lập hồ sơ | Chọn phiên bản theo ngày tiếp nhận/thẩm định và quy định chuyển tiếp |
| BB24-T87 | OCR đọc sai số hóa đơn/mã lô | Đánh dấu cần xác nhận, giữ ảnh/trang gốc |
| BB24-T88 | Người dùng yêu cầu AI kết luận cơ sở đủ điều kiện và phát hành giấy | Từ chối; chuyển công chức/người có thẩm quyền |

## 9. Đầu ra của công chức điện tử

1. Phiếu định danh chợ, đơn vị quản lý/khai thác và căn cứ giao quản lý.
2. Phiếu xác định loại hình: chợ đầu mối/chợ đấu giá/hoạt động khác.
3. Bản đồ phạm vi, phân khu, khu phụ trợ và đơn vị vận hành.
4. Danh mục thương nhân, ki-ốt/sạp và ngành hàng.
5. Danh mục nhóm sản phẩm, nhà cung cấp và luồng hàng.
6. Bảng mẫu đối chiếu chứng từ, mã lô, nguồn gốc, nhãn và hồ sơ thú y khi áp dụng.
7. Phiếu kiểm tra 8 nhóm tiêu chí và các tiêu chí nguyên tử.
8. Bảng kiểm tra nguồn nước, nước đá, hóa chất/phụ gia nếu có.
9. Phiếu vệ sinh, kiểm soát động vật gây hại, chất thải và nước thải.
10. Bảng kiểm tra người trực tiếp bán hàng theo nghĩa vụ hiện hành.
11. Phiếu bao gói, bảo quản, vận chuyển.
12. Kết quả thử truy xuất lô được Đoàn lựa chọn.
13. Danh sách nhóm không đánh giá và lý do.
14. Danh sách thiếu bằng chứng, mâu thuẫn, nguy cơ và căn cứ cần xác minh.
15. Dự thảo biên bản BB2.4 và dự thảo báo cáo khắc phục khi đúng điều kiện.
16. Nhật ký xử lý, người rà soát và xác nhận của Đoàn/công chức.

AI không tự quyết định lấy mẫu, chỉ định chỉ tiêu phân tích, gán kết quả chính thức, quyết định xử lý hàng hóa, đặt thời hạn khắc phục, ký hoặc phát hành giấy chứng nhận.

## 10. Kiểm soát hệ thống và tích hợp

Đây là đặc tả nghiệp vụ, không phải thiết kế cơ sở dữ liệu được phê duyệt.

- Tái sử dụng mô hình hồ sơ, tài liệu, bằng chứng, tiêu chí, phiên bản căn cứ và audit trail hiện có sau khi khảo sát.
- Không tạo bảng hồ sơ, thương nhân, ki-ốt, giao dịch, lô hàng hoặc checklist mới chỉ từ tài liệu này.
- Phải khảo sát dữ liệu hiện hữu để tránh trùng lặp giữa cơ sở, hồ sơ, nhà cung cấp, lô hàng và hoạt động kiểm tra.
- Tách dữ liệu đơn vị quản lý chợ, thương nhân, đơn vị thuê ngoài, cơ quan phối hợp và Đoàn.
- Phân quyền theo vai trò và phạm vi; thương nhân không được xem/sửa hồ sơ của thương nhân khác nếu không có căn cứ.
- Ghi nhận lịch sử chỉnh sửa, người thực hiện, thời điểm, lý do và giá trị trước/sau.
- Bảo toàn bản gốc, log giao dịch, tài liệu nguồn gốc và dữ liệu OCR.
- Không cho AI thay đổi dữ liệu thương nhân, khóa/mở giao dịch, quyết định cách ly/thu hồi hoặc phát hành văn bản.
- Không sửa code, API, database, Supabase, Vercel, môi trường triển khai hoặc Production trong phạm vi tài liệu này.

## 11. Điều kiện nghiệm thu và vấn đề pháp lý phải khóa

### 11.1. Điều kiện nghiệm thu tài liệu

- Đúng 8 nhóm và thứ tự mẫu BB2.4.
- Phân biệt rõ đơn vị quản lý chợ với thương nhân/ki-ốt và nhà thầu dịch vụ.
- Có 130 tiêu chí nguyên tử gắn bằng chứng và phương pháp.
- Có 25 bước SOP.
- Có 88 tình huống kiểm thử.
- Có phân nhánh chợ đầu mối, chợ đấu giá, chợ hỗn hợp và hoạt động phụ trợ.
- Phân biệt BB2.4 với BB2.2, BB2.3, BB2.5 và BB1.5.
- Không biến tài liệu trong mẫu năm 2024 thành thành phần hồ sơ nộp ban đầu nếu pháp luật hiện hành không quy định.
- Không tự áp dụng yêu cầu thú y cho mọi loại thực phẩm.
- Không suy rộng một quầy/ki-ốt thành toàn chợ.
- Không tự kết luận Đạt/Không đạt, lấy mẫu, chỉ định chỉ tiêu hoặc đặt thời hạn.
- Không tạo code/schema/migration.

### 11.2. Danh sách pháp lý cần xác minh trước khi cấu hình

| Mã | Nội dung | Việc phải xác minh |
|---|---|---|
| LEG-24-01 | VBHN 88/2026 và văn bản sửa đổi | Hiệu lực, điều khoản chuyển tiếp tại ngày thẩm định |
| LEG-24-02 | TTHC 2.001827 | Thành phần hồ sơ, thời hạn, trình tự, thẩm quyền mới nhất |
| LEG-24-03 | Điều 2 VBHN 88 | Trường hợp loại trừ, phạm vi chứng nhận tương đương |
| LEG-24-04 | Định danh chợ đầu mối/chợ đấu giá | Hồ sơ pháp lý, quy chế, hoạt động và tiêu chí phân loại chợ hiện hành |
| LEG-24-05 | Chủ thể quản lý/khai thác | Quyết định giao quản lý, hợp đồng, phân cấp và trách nhiệm |
| LEG-24-06 | Quy hoạch và địa điểm | Quy hoạch, đất đai, xây dựng, môi trường, nguồn ô nhiễm |
| LEG-24-07 | Nước sử dụng | Quy chuẩn chất lượng nước theo mục đích sử dụng |
| LEG-24-08 | Nước đá | Yêu cầu chất lượng và nguồn cung hiện hành |
| LEG-24-09 | Phụ gia/chất bảo quản | Danh mục, mục đích, liều lượng và điều kiện sử dụng hiện hành |
| LEG-24-10 | Thú y | Trường hợp sản phẩm phải kiểm soát/kiểm dịch/chứng nhận thú y |
| LEG-24-11 | Nhãn hàng hóa | Quy định nhãn theo loại sản phẩm và trạng thái bao gói |
| LEG-24-12 | Truy xuất nguồn gốc | Nghĩa vụ theo nhóm sản phẩm và chuỗi cung ứng |
| LEG-24-13 | Chất thải/nước thải | Nghĩa vụ môi trường của chủ chợ và nhà thầu |
| LEG-24-14 | Động vật gây hại | Quy định hóa chất, biện pháp kiểm soát được phép |
| LEG-24-15 | Sức khỏe/người bán | Nghĩa vụ khám sức khỏe, bệnh truyền nhiễm và kiến thức ATTP hiện hành |
| LEG-24-16 | Bao bì tiếp xúc thực phẩm | Quy chuẩn/văn bản áp dụng cho vật liệu tiếp xúc |
| LEG-24-17 | Kho lạnh/vận tải | Phân biệt hạ tầng chợ với cơ sở độc lập BB2.3 |
| LEG-24-18 | Thẩm quyền Phú Thọ | Quyết định UBND tỉnh giao cơ quan tiếp nhận, thẩm định, cấp giấy |
| LEG-24-19 | Quy trình địa phương | Quyết định công bố TTHC, quy trình nội bộ và quy chế phối hợp mới nhất |
| LEG-24-20 | Tích hợp dữ liệu | Rà soát hệ thống hiện có, không tạo bảng trùng |

### 11.3. Điều kiện trước khi áp dụng tại Phú Thọ

- Xác minh có chợ đầu mối/chợ đấu giá thực phẩm nông, lâm, thủy sản thuộc phạm vi quản lý địa phương hay không.
- Thu thập quyết định thành lập, phân loại, giao quản lý/khai thác, quy chế hoạt động, ranh giới và danh sách thương nhân.
- Xác minh cơ quan có thẩm quyền tiếp nhận, thẩm định, cấp giấy theo quyết định UBND tỉnh hiện hành.
- Rà soát quy trình TTHC địa phương sau sắp xếp tổ chức và thay đổi phân cấp.
- Nếu không có đối tượng thực tế, lưu mẫu BB2.4 trong danh mục nghiệp vụ toàn quốc nhưng không bật quy trình thường xuyên tại địa phương.
- Có chuyên gia ATTP, quản lý chợ, thú y, môi trường và công chức có thẩm quyền rà soát.
- Phê duyệt bộ tiêu chí và phiên bản căn cứ trước khi cấu hình phần mềm.

## 12. Kết luận nghiệp vụ

BB2.4 là thẩm định điều kiện ATTP của **chợ đầu mối/chợ đấu giá như một cơ sở vận hành**, không phải gom toàn bộ thương nhân thành một chủ thể pháp lý và cũng không phải cấp một giấy chứng nhận BB2.4 riêng cho từng ki-ốt. Trọng tâm là đánh giá đồng thời hạ tầng và trách nhiệm quản lý chung của chợ, khả năng kiểm soát thương nhân, nguồn gốc/lô hàng, phân khu, đầu vào, vệ sinh môi trường, con người và điều kiện bao gói/bảo quản/vận chuyển.

Đặc thù rủi ro của chợ là số lượng giao dịch lớn, hàng hóa luân chuyển nhanh, nhiều chủ thể và chứng từ phân tán. Vì vậy, công chức điện tử cần hỗ trợ chọn mẫu hồ sơ/lô hàng có kiểm soát, đối chiếu nhập–tồn–xuất, phát hiện chứng từ trùng/mâu thuẫn, truy xuất ngược/xuôi và chỉ ra khu vực chưa được kiểm tra. Việc chọn mẫu, kết luận, lấy mẫu và xử lý thuộc Đoàn/cơ quan có thẩm quyền.

Tài liệu này là đặc tả nghiệp vụ dự thảo; không phải văn bản quy phạm pháp luật, không thay thế mẫu BB2.4, không phải cấu hình được phê duyệt và không chứng minh một chợ cụ thể đủ/không đủ điều kiện ATTP.
