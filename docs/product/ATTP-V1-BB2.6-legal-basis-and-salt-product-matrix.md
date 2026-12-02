# BB2.6 — Ma trận căn cứ pháp lý và định danh sản phẩm muối

- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 02/12/2026
- Trạng thái: **RÀ SOÁT NGUỒN VÒNG 1 — CHƯA PHÊ DUYỆT PHÁP LÝ / CHƯA ĐỦ ĐIỀU KIỆN CẤU HÌNH CHẠY THẬT**
- Phạm vi: hỗ trợ khóa căn cứ cho biểu mẫu BB2.6; không thay thế ý kiến pháp lý, quyết định của cơ quan có thẩm quyền hoặc việc xác định sản phẩm/công đoạn tại cơ sở cụ thể.

## 1. Kết quả kiểm tra trước khi thực hiện

Đã kiểm tra danh mục `docs/product` trên nhánh review. Đã có:
- `ATTP-V1-BB2.6-programmable-criteria.md`
- `ATTP-V1-BB2.6-line-by-line-crosswalk.md`
- `ATTP-V1-TTHC-2.001827-legal-and-authority-lock.md`
- `ATTP-V1-cross-template-audit-report.md`

Chưa có tài liệu chuyên biệt tổng hợp căn cứ kỹ thuật theo từng loại muối, nhánh i-ốt, kim loại nặng, phụ gia, nước và phương pháp thử. Vì vậy tạo tài liệu này; không tạo lại crosswalk hoặc bộ tiêu chí nguồn.

## 2. Nguyên tắc phân loại trước khi chọn quy chuẩn

Không được định tuyến chỉ bằng tên thương mại “muối”. Trước khi chọn căn cứ, hồ sơ cơ sở phải xác định tối thiểu:

1. Sản phẩm là muối thực phẩm dùng ăn trực tiếp/chế biến thực phẩm, muối ăn bổ sung i-ốt, muối tinh, muối gia vị/phối trộn, hay muối dùng mục đích phi thực phẩm.
2. Công đoạn thực tế: sản xuất từ nước biển/nước mặn/mỏ; làm sạch; nghiền; sấy; tinh chế; bổ sung i-ốt/phụ gia; phối trộn; đóng gói; bảo quản; phân phối.
3. Thành phần/công thức, chỉ tiêu công bố, mục đích sử dụng, đối tượng khách hàng và trạng thái sản phẩm trước/sau công đoạn.
4. Chủ thể thực hiện từng công đoạn và địa điểm thực hiện; phân biệt tự làm với thuê ngoài.
5. Lô/mẫu/phiếu thử nghiệm có liên kết và đại diện cho sản phẩm đang đánh giá hay không.

**Không áp dụng tự động BB2.6** cho hoạt động chỉ khai thác/sản xuất muối ban đầu hoặc chỉ mua bán muối; phải đối chiếu phạm vi BB2.8/BB2.7 theo đúng hoạt động. Sản phẩm muối công nghiệp/phi thực phẩm không được mặc nhiên coi là thực phẩm.

## 3. Ma trận căn cứ kỹ thuật đã xác minh sơ bộ

**Bổ sung trọng yếu sau rà soát:** Thông tư 08/2021/TT-BNNPTNT ban hành đồng thời QCVN 01-193:2021/BNNPTNT (muối thực phẩm) và QCVN 01-194:2021/BNNPTNT (muối tinh). Vì vậy, không thể chỉ dùng QCVN 01-193 làm nhánh chuẩn cho toàn bộ cơ sở chế biến muối. Phải phân loại riêng muối thực phẩm và muối tinh trước khi chọn bộ chỉ tiêu. QCVN 01-194 có định nghĩa muối tinh và chỉ tiêu kỹ thuật riêng.

| Nhánh sản phẩm/đối tượng | Căn cứ tìm được | Nội dung có thể xác nhận từ nguồn | Trạng thái áp dụng cho BB2.6 |
|---|---|---|---|
| Muối (Natri clorua) thực phẩm | QCVN 01-193:2021/BNNPTNT, ban hành kèm Thông tư 08/2021/TT-BNNPTNT | Phạm vi bao gồm tổ chức/cá nhân sản xuất chế biến, kinh doanh, xuất nhập khẩu muối thực phẩm. Quy chuẩn nêu các chỉ tiêu NaCl, độ ẩm, chất không tan, i-ốt, As, Pb, Cd, Hg, Cu; kèm phương pháp thử và lấy mẫu | **CĂN CỨ CHÍNH CẦN ĐỐI CHIẾU** khi sản phẩm đúng định nghĩa/phạm vi muối thực phẩm. Trước khi cấu hình phải kiểm tra hiệu lực, văn bản sửa đổi/thay thế tại ngày thẩm định và phạm vi sản phẩm cụ thể |
| Muối (Natri clorua) tinh | QCVN 01-194:2021/BNNPTNT, ban hành kèm Thông tư 08/2021/TT-BNNPTNT | Quy chuẩn riêng cho muối tinh; phạm vi áp dụng đối với tổ chức/cá nhân sản xuất chế biến, kinh doanh, nhập khẩu, xuất khẩu muối tinh. Định nghĩa muối tinh gắn với mã HS 2501.0092. Chỉ tiêu gồm NaCl tối thiểu 99,00%; độ ẩm tối đa 5,00%; chất không tan tối đa 0,20%; Ca²⁺ tối đa 0,20%; Mg²⁺ tối đa 0,25%; sulfat tối đa 0,80%; As ≤0,5 mg/kg; Pb ≤2,0 mg/kg; Cd ≤0,5 mg/kg; Hg ≤0,1 mg/kg | **CĂN CỨ RIÊNG CẦN ĐỐI CHIẾU** khi sản phẩm đúng định nghĩa/phạm vi muối tinh. Không dùng thay QCVN 01-193 cho mọi muối thực phẩm; cần phân loại sản phẩm theo thành phần, công đoạn, hồ sơ sản phẩm và mã HS, đồng thời kiểm tra hiệu lực/sửa đổi tại ngày thẩm định |
| Muối ăn bổ sung i-ốt | QCVN 9-1:2011/BYT, ban hành kèm Thông tư 04/2011/TT-BYT | Có quy định riêng về muối i-ốt, chỉ tiêu kỹ thuật, kali iodat, phương pháp thử và ghi nhãn. Nguồn Công báo được tra cứu thể hiện NaCl tối thiểu 97%, i-ốt 20–40 mg/kg cùng các giới hạn tạp chất | **CẦN ĐỐI CHIẾU SONG SONG**, đặc biệt vì QCVN 01-193 cũng có dòng i-ốt 20–40 mg/kg và định nghĩa muối thực phẩm có nội dung liên quan i-ốt. Không tự hợp nhất hai bộ chỉ tiêu hoặc tự chọn ngưỡng khi chưa có ý kiến pháp lý về quan hệ/phạm vi áp dụng |
| Chỉ tiêu kim loại nặng trong muối thực phẩm | QCVN 01-193:2021/BNNPTNT; QCVN 8-2:2011/BYT | QCVN 01-193 có bảng chỉ tiêu riêng cho muối thực phẩm: As ≤0,5 mg/kg; Pb ≤2,0 mg/kg; Cd ≤0,5 mg/kg; Hg ≤0,1 mg/kg; Cu ≤2,0 mg/kg. QCVN 8-2 là quy chuẩn chung về giới hạn ô nhiễm kim loại nặng trong thực phẩm và có mục “muối ăn” trong bảng tương ứng | Không chép ngưỡng từ nhóm thực phẩm khác. Phải lập phiếu rà soát quan hệ quy chuẩn chuyên ngành và quy chuẩn chung, đối chiếu từng chất, dạng sản phẩm, đơn vị, phương pháp và quy định sửa đổi. Không tự chọn mức nghiêm/ngặt hơn hoặc cộng dồn hai bảng |
| Phụ gia bổ sung vào muối thực phẩm | QCVN 01-193:2021/BNNPTNT; Thông tư 24/2019/TT-BYT đã được hợp nhất tại 09/VBHN-BYT (06/09/2024) | QCVN 01-193 dẫn chiếu quy định quản lý/sử dụng phụ gia thực phẩm; văn bản hợp nhất 09/VBHN-BYT quy định danh mục và quản lý sử dụng phụ gia | Phải xác định tên/mã phụ gia, chức năng, nhóm thực phẩm, mức sử dụng tối đa hoặc nguyên tắc GMP theo đúng phụ lục/điều khoản còn hiệu lực. Không suy ra phụ gia được phép chỉ vì có trong một danh mục chung; phải đối chiếu đúng nhóm thực phẩm và công dụng |
| I-ốt bổ sung | QCVN 01-193; QCVN 9-1:2011/BYT; QCVN 3-6:2011/BYT được QCVN 01-193 viện dẫn đối với kali iodat | QCVN 01-193 nêu yêu cầu kỹ thuật đối với kali iodat theo QCVN 3-6:2011/BYT; QCVN 9-1 nêu chỉ sử dụng dạng kali iodat | Cần xác minh phiên bản QCVN 3-6 và quy định hiện hành về tăng cường vi chất trước khi cấu hình; không tự mặc định mọi sản phẩm muối đều phải bổ sung i-ốt ngoài phạm vi quy định áp dụng |
| Nước sử dụng trong chế biến/vệ sinh/sinh hoạt | Chưa khóa được một căn cứ duy nhất phù hợp mọi mục đích | Mẫu BB2.6 yêu cầu xem xét nước; tiêu chuẩn áp dụng phụ thuộc mục đích, điểm sử dụng, mức tiếp xúc trực tiếp với thực phẩm và hệ thống cấp nước | **CHƯA KHÓA**. Phải tách nguồn nước chế biến/tiếp xúc trực tiếp, nước vệ sinh thiết bị/sàn và nước sinh hoạt; xác minh quy chuẩn nước tương ứng tại ngày thẩm định. Không dùng một phiếu thử nghiệm để đại diện mọi nguồn/mục đích |
| Bao bì tiếp xúc trực tiếp với muối | Chưa khóa đầy đủ theo vật liệu và công năng | Cần xác định vật liệu (nhựa, giấy, kim loại, vật liệu ghép), lớp tiếp xúc thực phẩm, nhà sản xuất bao bì và công bố/kiểm nghiệm liên quan | **CHƯA KHÓA**. Chọn quy chuẩn/văn bản theo vật liệu và phạm vi tiếp xúc; không dùng một chuẩn chung cho mọi loại bao bì |
| Nhãn sản phẩm | QCVN 9-1:2011/BYT có yêu cầu riêng về ghi nhãn muối i-ốt; quy định chung về nhãn cần kiểm tra theo phiên bản hiện hành | Nhãn muối i-ốt có nội dung nhận diện riêng theo QCVN 9-1; các thông tin còn lại phụ thuộc pháp luật nhãn hàng hóa và công bố sản phẩm | **CHƯA KHÓA TOÀN BỘ**. Cần rà soát Nghị định 43/2017/NĐ-CP và văn bản sửa đổi tại ngày thẩm định, đồng thời phân biệt nhãn hàng hóa với nội dung bắt buộc riêng của quy chuẩn |
| Muối công nghiệp/phi thực phẩm | Chưa xác định căn cứ cụ thể nếu chưa biết mục đích và cấp chất lượng | QCVN 01-193 áp dụng cho muối thực phẩm theo phạm vi/định nghĩa của quy chuẩn, không phải căn cứ mặc định cho mọi loại NaCl | Không đưa vào luồng thẩm định ATTP nếu sản phẩm không thuộc phạm vi thực phẩm; cần xác minh phân loại và thẩm quyền quản lý khác |

### Lưu ý về giới hạn

Các con số ở dòng QCVN 01-193 chỉ được ghi nhận đúng theo bảng của quy chuẩn cho **muối thực phẩm thuộc phạm vi quy chuẩn**. Không được áp dụng cho muối công nghiệp, muối gia vị phối trộn hoặc sản phẩm khác khi chưa chứng minh thuộc đúng nhóm. Đối với muối i-ốt, QCVN 9-1 và QCVN 01-193 có các nội dung giao nhau; cần rà soát pháp lý chuyên sâu để xác định cách áp dụng đồng thời, không tự động chọn một ngưỡng.

## 4. Phương pháp thử và quản trị phiếu kết quả

QCVN 01-193 liệt kê phương pháp thử theo từng chỉ tiêu, gồm các TCVN đối với NaCl, độ ẩm, chất không tan, i-ốt, As, Pb, Cd, Hg và Cu; cho phép phương pháp khác có độ chính xác tương đương hoặc cao hơn theo quy chuẩn. Khi tiếp nhận phiếu thử nghiệm, phải kiểm tra tối thiểu:

- Tên/mã sản phẩm và quy cách mẫu.
- Mã lô, ngày sản xuất, ngày lấy mẫu, ngày thử nghiệm.
- Chỉ tiêu, đơn vị, phương pháp thử và giới hạn định lượng/độ không đảm bảo (nếu có trong phiếu).
- Đơn vị thử nghiệm và phạm vi năng lực phù hợp.
- Mối liên hệ giữa mẫu thử và lô/sản phẩm/công đoạn được đánh giá.

Không kết luận một phiếu thử nghiệm đại diện cho nhiều lô hoặc nhiều sản phẩm nếu không có căn cứ lấy mẫu và kế hoạch kiểm soát tương ứng. AI chỉ kiểm tra tính đầy đủ/liên kết và cảnh báo sai khác; việc quyết định lấy mẫu, chỉ tiêu, phòng thử nghiệm và kết luận thuộc người có thẩm quyền.

## 5. Dự thảo QCVN mới năm 2026 — không dùng làm căn cứ bắt buộc

Đã tìm thấy tài liệu công khai tháng 3/2026 về **đề xuất/dự án xây dựng QCVN đối với muối (Natri clorua) thực phẩm**. Tài liệu này thể hiện hoạt động đề xuất xây dựng quy chuẩn, không phải bằng chứng quy chuẩn đã được ban hành và có hiệu lực. Vì vậy:
- Chỉ ghi vào danh mục theo dõi thay đổi.
- Không nhập dự thảo vào danh mục căn cứ bắt buộc.
- Chỉ cập nhật khi có văn bản ban hành chính thức, ngày hiệu lực và điều khoản chuyển tiếp được xác minh.

## 6. Danh mục căn cứ và nguồn tra cứu

1. QCVN 01-193:2021/BNNPTNT — ban hành kèm Thông tư 08/2021/TT-BNNPTNT. Nguồn văn bản gốc: https://vbpl.vn/FileData/TW/Lists/vbpq/Attachments/148711/VanBanGoc_TT-08-2021-QCVN-muoi-TPs.pdf
2. QCVN 01-194:2021/BNNPTNT — muối (Natri clorua) tinh, cùng được ban hành kèm Thông tư 08/2021/TT-BNNPTNT. Nguồn văn bản gốc: https://vbpl.vn/FileData/TW/Lists/vbpq/Attachments/148711/VanBanGoc_TT-08-2021-QCVN-muoi-tinh-s.pdf
3. QCVN 9-1:2011/BYT — ban hành kèm Thông tư 04/2011/TT-BYT. Nguồn Công báo Chính phủ: https://congbao.chinhphu.vn/tai-ve-van-ban-so-04-2011-tt-byt-12880-8256?format=pdf
4. QCVN 8-2:2011/BYT — ban hành kèm Thông tư 02/2011/TT-BYT. CSDL quốc gia về VBPL: https://vbpl.moj.gov.vn/boyte/Pages/vbpq-toanvan.aspx?ItemID=26964
5. 09/VBHN-BYT ngày 06/09/2024 — hợp nhất quy định quản lý và sử dụng phụ gia thực phẩm. Công báo: https://congbao.cdnchinhphu.vn/CongBaoCP/VanBan/2024/9/42798/51897-1-20241081-108209-vbhn-byt.pdf
6. Tài liệu đề xuất xây dựng QCVN muối thực phẩm năm 2026 (chỉ để theo dõi, không phải căn cứ bắt buộc): https://dcrd.gov.vn/upload/dangbai2026/thang3/thang3/C%C3%B4ng%20v%C4%83n%20%20%20%C4%91%E1%BB%81%20xu%E1%BA%A5t%20g%E1%BB%ADi%20V%E1%BB%A5%20KH%20v%C3%A0%20CN%20ve%20bo%20sung%20KH%20QCVN%202026_-_vvtien2_19032026140130__19032026140740_signed.pdf

Nguồn tra cứu trạng thái QCVN 01-193 và QCVN 9-1 tại hệ thống thông tin tiêu chuẩn/quy chuẩn:
- https://tieuchuanxaydung.vsqi.gov.vn/quychuan/view?sohieu=QCVN+01-193%3A+2021%2FBNNPTNT
- https://tieuchuanxaydung.vsqi.gov.vn/quychuan/view?sohieu=QCVN+9-1%3A2011%2FBYT

## 7. Các cổng còn mở — không được tự động đóng

| Mã | Việc phải xác minh | Bằng chứng cần có | Trạng thái |
|---|---|---|---|
| BB26-L01 | Phạm vi và phân loại từng sản phẩm muối của cơ sở | Danh mục sản phẩm, công thức, nhãn, công bố, mục đích sử dụng, sơ đồ công đoạn | CHƯA CÓ DỮ LIỆU CƠ SỞ |
| BB26-L02 | Quan hệ áp dụng QCVN 01-193 và QCVN 9-1 cho muối thực phẩm/muối i-ốt | Ý kiến pháp lý có trích điều khoản, rà soát sửa đổi/thay thế | CHƯA KHÓA |
| BB26-L03 | Quan hệ QCVN 01-193 với QCVN 8-2 về kim loại nặng | Bảng đối chiếu từng chất, phạm vi, quy tắc xử lý xung đột | CHƯA KHÓA |
| BB26-L04 | Phiên bản QCVN 3-6:2011/BYT và yêu cầu kali iodat | Văn bản gốc, tình trạng hiệu lực, phụ lục kỹ thuật | CHƯA KHÓA |
| BB26-L05 | Nước theo từng mục đích | Sơ đồ nguồn nước, điểm dùng, quy chuẩn hiện hành, phiếu thử nghiệm | CHƯA CÓ DỮ LIỆU CƠ SỞ |
| BB26-L06 | Bao bì theo vật liệu | Hồ sơ vật liệu, nhà cung cấp, quy chuẩn/văn bản và bằng chứng phù hợp | CHƯA CÓ DỮ LIỆU CƠ SỞ |
| BB26-L07 | Phụ gia theo công thức thực tế | Danh mục phụ gia, mã INS, công dụng, nhóm thực phẩm, mức sử dụng | CHƯA CÓ DỮ LIỆU CƠ SỞ |
| BB26-L08 | Quy định nhãn và tự công bố sản phẩm hiện hành | Nhãn thực tế, hồ sơ công bố, rà soát văn bản có hiệu lực tại ngày thẩm định | CHƯA KHÓA |
| BB26-L09 | Hiệu lực và văn bản thay thế tại ngày thẩm định | Kết quả tra cứu CSDL VBPL/Công báo, văn bản sửa đổi và chuyển tiếp | CHƯA KHÓA |
| BB26-L10 | TTHC, thẩm quyền và thời hạn tại Phú Thọ | Quyết định công bố TTHC, phân cấp/ủy quyền, quy trình nội bộ hiện hành | CHƯA KHÓA |

## 8. Điều kiện nghiệm thu bước khóa căn cứ

Chỉ được chuyển sang cấu hình khi đồng thời:
- Có danh mục sản phẩm/công đoạn thực tế được công chức xác nhận.
- Mỗi chỉ tiêu có căn cứ, điều khoản/phụ lục, giới hạn, đơn vị, phương pháp, phạm vi và phiên bản hiệu lực.
- Xử lý xong các điểm giao nhau QCVN 01-193 / QCVN 01-194 / QCVN 9-1 / QCVN 8-2.
- Các nhánh nước, bao bì, phụ gia, nhãn được khóa theo bằng chứng cụ thể.
- TTHC, thẩm quyền, thời hạn tại Phú Thọ được xác minh độc lập.
- Người có thẩm quyền/pháp chế phê duyệt ma trận; có ngày hiệu lực áp dụng và lịch sử phiên bản.

## 9. Kết luận vòng rà soát

Đã tìm được các căn cứ kỹ thuật trọng tâm để lập khung áp dụng cho muối thực phẩm và muối i-ốt, nhưng **chưa thể tuyên bố đã khóa pháp lý BB2.6**. Thiếu dữ liệu sản phẩm/công đoạn thực tế; còn điểm cần xử lý về quan hệ giữa các quy chuẩn và căn cứ nước, bao bì, nhãn, phụ gia, TTHC/thẩm quyền địa phương.

Không sửa bộ tiêu chí nguồn, crosswalk, mã nguồn, API, database/schema, Supabase, Vercel, môi trường triển khai hoặc Production. Tài liệu này là bản nghiên cứu/đối chiếu vòng 1 để trình rà soát, không phải quyết định phê duyệt căn cứ pháp lý.
