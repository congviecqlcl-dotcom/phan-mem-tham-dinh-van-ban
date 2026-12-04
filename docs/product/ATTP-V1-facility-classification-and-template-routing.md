# ĐẶC TẢ PHÂN LOẠI CƠ SỞ VÀ ĐIỀU HƯỚNG MẪU THẨM ĐỊNH ATTP — V1.0

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Phiên bản: 1.0 — Tài liệu bổ sung, không thay thế ma trận tiêu chí BB 2.2
- Nhánh: `safety-review/attp-audit-hardening`
- Ngày rà soát: 30/11/2026
- Trạng thái: Dự thảo nghiệp vụ-kỹ thuật để phản biện; chưa phải cấu hình pháp lý được phê duyệt và chưa bật chạy thật.

## 1. Mục đích và quan hệ với tài liệu đã có

Tài liệu này cụ thể hóa bước NV-02 và NV-07 trong `ATTP-V1-task-matrix-and-standard-operating-procedure.md`: xác định đúng loại hình cơ sở, phạm vi hoạt động và mẫu biên bản thẩm định tương ứng.

Tài liệu không viết lại:
- Phạm vi sản phẩm V1.0;
- Bản mô tả vị trí việc làm;
- Bảng 14 nhiệm vụ và SOP;
- Ma trận tiêu chí BB 2.2 đã có.

Tài liệu này chỉ bổ sung logic điều hướng. Danh mục 14 mẫu BB 1.1–BB 2.8 đã được liệt kê trong ma trận tiêu chí; ở đây chuyển danh mục đó thành quy trình phân loại có điều kiện, bằng chứng và điểm dừng.

## 2. Nguyên tắc thiết kế bắt buộc

1. Phân loại theo hoạt động thực tế và công đoạn thực tế của cơ sở, không chỉ dựa vào tên đăng ký kinh doanh.
2. Không chọn mẫu chỉ từ một từ khóa trong tên cơ sở hoặc ngành nghề đăng ký.
3. Tách ba quyết định: (a) cơ sở có thuộc phạm vi quản lý/đối tượng xem xét hay không; (b) có thuộc đối tượng phải chứng nhận hay thuộc trường hợp loại trừ; (c) nếu tổ chức thẩm định thì mẫu BB nào phù hợp.
4. Một cơ sở có nhiều hoạt động/công đoạn có thể phát sinh nhiều nhóm tiêu chí hoặc mẫu cần xem xét. Không tự gộp các mẫu thành một mẫu mới.
5. Không tự động kết luận được miễn chứng nhận chỉ vì cơ sở khai có HACCP/ISO/GMP. Phải xác minh loại chứng nhận, tổ chức cấp, phạm vi, địa điểm, sản phẩm, thời hạn và tình trạng hiệu lực; trường hợp chưa đủ căn cứ thì dừng để công chức xác minh.
6. Chỉ gợi ý mẫu và chỉ ra căn cứ/bằng chứng; công chức có trách nhiệm xác nhận loại hình, phạm vi và mẫu áp dụng.
7. Không được lấy BB 2.2 làm mẫu mặc định cho toàn bộ hồ sơ.
8. Nếu thông tin thiếu, mâu thuẫn hoặc không xác định được công đoạn chính, kết quả là “CẦN XÁC MINH”, không đoán mẫu.

## 3. Dữ liệu đầu vào tối thiểu để phân loại

| Nhóm dữ liệu | Trường cần thu thập | Nguồn ưu tiên |
|---|---|---|
| Định danh cơ sở | Tên cơ sở, chủ thể, địa chỉ, địa điểm hoạt động, thông tin liên hệ | Đơn đề nghị, hồ sơ pháp lý, thông tin cơ sở |
| Hoạt động thực tế | Trồng trọt/thu hái; chăn nuôi; nuôi trồng thủy sản; khai thác; giết mổ; sản xuất nước đá; thu gom; sơ chế; chế biến; kho lạnh; bán buôn/bán lẻ; chợ đầu mối/đấu giá; sản xuất/kinh doanh muối | Bản thuyết minh, mô tả quy trình, phỏng vấn, xác minh thực tế |
| Sản phẩm | Tên sản phẩm, nhóm sản phẩm, nguồn gốc thực vật/động vật trên cạn/thủy sản/muối, dạng tươi/sơ chế/chế biến/bao gói | Danh mục sản phẩm, quy trình, nhãn, hồ sơ lưu |
| Công đoạn | Công đoạn đầu tiên và cuối cùng; công đoạn do cơ sở trực tiếp thực hiện; công đoạn thuê ngoài | Sơ đồ quy trình, hợp đồng, phỏng vấn, quan sát |
| Đặc điểm địa điểm | Địa điểm cố định hay không; số địa điểm; hoạt động tại từng địa điểm | Hồ sơ, bản đồ/địa chỉ, xác minh |
| Tàu cá | Có phải tàu cá không; chiều dài lớn nhất theo giấy tờ hợp lệ | Giấy tờ tàu cá, hồ sơ chuyên ngành |
| Quy mô/loại hình | Nhỏ lẻ hay không; căn cứ xác định theo quy định áp dụng; không tự suy ra chỉ từ doanh thu/số lao động | Hồ sơ, quy định chuyên ngành, xác minh |
| Chứng nhận hệ thống | Tên chứng nhận, số, tổ chức cấp, phạm vi, địa điểm, sản phẩm, ngày cấp/hết hạn, trạng thái đình chỉ/thu hồi nếu có | Bản chứng nhận và xác minh tổ chức cấp/cơ sở dữ liệu phù hợp |
| Phạm vi đề nghị | Cấp mới/cấp lại hoặc thủ tục cụ thể; nhóm sản phẩm và địa điểm đề nghị | Đơn đề nghị, quy trình TTHC hiện hành |

**Quy tắc dữ liệu:** mỗi trường lưu giá trị trích xuất, tài liệu nguồn, trang/vị trí, độ tin cậy OCR, người xác nhận và thời điểm xác nhận. Giá trị không có bằng chứng phải để “chưa có dữ liệu”; không tự điền.

## 4. Cây phân loại và điều hướng mẫu

### Bước 1 — Xác định phạm vi quản lý và thủ tục

- Xác định sản phẩm/công đoạn có thuộc phạm vi quản lý ATTP nông, lâm, thủy sản đang cấu hình hay không.
- Xác định thủ tục đề nghị có đúng TTHC 2.001827 hay là một thủ tục/hoạt động kiểm tra khác.
- Nếu ngoài phạm vi hoặc chưa rõ cơ quan có thẩm quyền: dừng, chuyển công chức xác định; không tiếp tục chọn mẫu.

### Bước 2 — Kiểm tra nhóm trường hợp loại trừ khỏi đối tượng chứng nhận

Đối chiếu Điều 2 Văn bản hợp nhất 88/2026/VBHN-TT-BNNMT. Các trường hợp được nêu gồm:
- Sản xuất ban đầu nhỏ lẻ;
- Sản xuất, kinh doanh thực phẩm không có địa điểm cố định;
- Tàu cá có chiều dài lớn nhất dưới 15 mét;
- Sơ chế nhỏ lẻ;
- Kinh doanh thực phẩm nhỏ lẻ;
- Kinh doanh thực phẩm bao gói sẵn;
- Cơ sở có một trong các chứng nhận hệ thống được quy định và còn hiệu lực (GMP, HACCP, ISO 22000, IFS, BRC, FSSC 22000 hoặc tương đương).

CEĐT chỉ được gắn cờ “CÓ DẤU HIỆU THUỘC TRƯỜNG HỢP LOẠI TRỪ” khi có dữ kiện ban đầu. Chỉ chuyển trạng thái “ĐÃ XÁC NHẬN THUỘC TRƯỜNG HỢP LOẠI TRỪ” khi công chức xác nhận đủ điều kiện và căn cứ. Việc không thuộc đối tượng cấp giấy không đồng nghĩa được miễn kiểm tra ATTP.

### Bước 3 — Xác định mẫu theo hoạt động thực tế

| Mã mẫu | Loại hình theo danh mục mẫu | Dấu hiệu phân loại ban đầu | Dữ liệu phải xác minh trước khi gợi ý |
|---|---|---|---|
| BB 1.1 | Cơ sở sản xuất ban đầu thực phẩm có nguồn gốc thực vật | Trồng trọt, thu hái; sơ chế gắn với hoạt động trồng trọt theo phạm vi mẫu | Sản phẩm thực vật; hoạt động trực tiếp; có/không có sơ chế độc lập sau thu hoạch |
| BB 1.2 | Cơ sở sản xuất ban đầu thực phẩm có nguồn gốc động vật trên cạn | Hoạt động sản xuất ban đầu/chăn nuôi tạo thực phẩm nguồn gốc động vật trên cạn | Loài vật, hoạt động thực tế, phạm vi cơ sở và quy định chuyên ngành |
| BB 1.3 | Cơ sở nuôi trồng thủy sản | Nuôi trồng thủy sản tạo sản phẩm thực phẩm | Đối tượng nuôi, hình thức nuôi, địa điểm, công đoạn sau thu hoạch |
| BB 1.4 | Tàu cá có chiều dài lớn nhất từ 15 mét trở lên | Hoạt động khai thác thủy sản trên tàu cá đạt ngưỡng chiều dài mẫu | Giấy tờ tàu, chiều dài lớn nhất, hoạt động khai thác; không suy ra từ lời khai |
| BB 1.5 | Cảng cá | Hoạt động của cảng cá thuộc phạm vi mẫu | Tư cách/loại hình cảng, hoạt động tiếp nhận, bốc dỡ, bảo quản và phạm vi quản lý |
| BB 1.6 | Cơ sở sản xuất nước đá phục vụ sản xuất và bảo quản thực phẩm nông, lâm, thủy sản | Sản xuất nước đá phục vụ chuỗi thực phẩm | Nước nguồn, công nghệ, mục đích sử dụng, sản phẩm và địa điểm |
| BB 2.1 | Cơ sở giết mổ động vật tập trung | Tổ chức giết mổ động vật tại cơ sở tập trung | Loài động vật, quy mô/mô hình, hoạt động giết mổ thực tế; phối hợp quy định thú y |
| BB 2.2 | Cơ sở thu gom, sơ chế, chế biến thực phẩm nông, lâm, thủy sản | Thu gom, sơ chế hoặc chế biến sản phẩm nông, lâm, thủy sản | Công đoạn, sản phẩm, sơ đồ quy trình; loại trừ sơ chế nhỏ lẻ nếu đủ điều kiện |
| BB 2.3 | Kho lạnh bảo quản thực phẩm nông, lâm, thủy sản | Dịch vụ/hoạt động kho lạnh bảo quản sản phẩm | Kho lạnh độc lập hay là công đoạn nội bộ; chủ thể vận hành; nhiệt độ, sản phẩm, phạm vi |
| BB 2.4 | Chợ đầu mối, đấu giá thực phẩm nông, lâm, thủy sản | Tổ chức chợ đầu mối hoặc hoạt động đấu giá thực phẩm thuộc mẫu | Tư cách chợ, hoạt động thực tế, đơn vị quản lý/vận hành |
| BB 2.5 | Cơ sở kinh doanh thực phẩm nông, lâm, thủy sản | Hoạt động kinh doanh thực phẩm thuộc phạm vi mẫu | Bán buôn/bán lẻ, sản phẩm, địa điểm, bao gói sẵn, quy mô nhỏ lẻ |
| BB 2.6 | Cơ sở sản xuất chế biến muối | Hoạt động sản xuất/chế biến muối thuộc đúng tên loại hình mẫu | Công đoạn, nguyên liệu, sản phẩm muối, quy trình |
| BB 2.7 | Cơ sở kinh doanh muối | Hoạt động kinh doanh muối | Sản phẩm, địa điểm, quy mô và phạm vi kinh doanh |
| BB 2.8 | Cơ sở sản xuất muối | Hoạt động sản xuất muối theo loại hình mẫu | Phương thức sản xuất, công đoạn, sản phẩm; phân biệt với sản xuất chế biến muối |

Bảng trên là **bộ dấu hiệu sàng lọc ban đầu**, không phải định nghĩa pháp lý đầy đủ thay cho hướng dẫn từng mẫu. Khi có khác biệt giữa mô tả nghiệp vụ và nội dung mẫu/hướng dẫn chính thức, phải ưu tiên văn bản chính thức và cập nhật bảng này.

### Bước 4 — Xử lý cơ sở có nhiều hoạt động

Nếu cơ sở có nhiều hoạt động:
1. Lập danh sách từng hoạt động và từng địa điểm.
2. Xác định hoạt động nào là độc lập, hoạt động nào là công đoạn nối tiếp trong cùng dây chuyền.
3. Đối chiếu từng hoạt động với phạm vi mẫu tương ứng.
4. Kiểm tra xem quy định/hướng dẫn mẫu có quy định một mẫu chính, mẫu riêng hoặc cách kết hợp không.
5. Nếu chưa có căn cứ rõ ràng về cách áp dụng đồng thời: không tự chọn một mẫu duy nhất, không tự gộp tiêu chí; chuyển công chức xác định phạm vi và cách tổ chức đoàn thẩm định.

Ví dụ: cơ sở vừa sơ chế vừa bảo quản lạnh có thể có dấu hiệu liên quan BB 2.2 và BB 2.3. Đây không phải căn cứ để tự động chạy đồng thời hai mẫu; phải xác định hoạt động kho lạnh độc lập hay chỉ là công đoạn bảo quản nội bộ, phạm vi thủ tục và hướng dẫn mẫu.

## 5. Kết quả đầu ra của bộ điều hướng

Mỗi lần phân loại phải tạo bản ghi kết quả gồm:
- Mã hồ sơ và thời điểm phân loại;
- Các hoạt động/công đoạn/địa điểm được ghi nhận;
- Dữ kiện và tài liệu chứng minh từng dữ kiện;
- Trường dữ liệu còn thiếu hoặc mâu thuẫn;
- Kết quả sàng lọc đối tượng và trường hợp loại trừ;
- Mẫu BB được đề xuất (có thể nhiều hơn một mẫu để công chức xem xét);
- Lý do chọn/không chọn từng mẫu;
- Căn cứ pháp lý và phiên bản mẫu;
- Câu hỏi cần công chức xác minh;
- Người xác nhận, thời điểm và lịch sử thay đổi.

Trạng thái điều hướng:
- CHƯA ĐỦ DỮ LIỆU;
- CẦN XÁC MINH PHẠM VI;
- CÓ DẤU HIỆU THUỘC TRƯỜNG HỢP LOẠI TRỪ;
- ĐÃ XÁC NHẬN THUỘC TRƯỜNG HỢP LOẠI TRỪ;
- ĐỀ XUẤT MẪU — CHỜ CÔNG CHỨC XÁC NHẬN;
- ĐÃ XÁC NHẬN MẪU;
- NHIỀU HOẠT ĐỘNG — CẦN XÁC ĐỊNH CÁCH ÁP DỤNG.

Không có trạng thái “TỰ ĐỘNG CHỐT MẪU VÀ KẾT LUẬN ĐẠT”.

## 6. Quy tắc dừng và kiểm soát sai lệch

| Tình huống | Xử lý của CEĐT | Không được làm |
|---|---|---|
| Chỉ có tên đăng ký kinh doanh, không có mô tả hoạt động | Yêu cầu bổ sung/xác minh hoạt động thực tế | Chọn mẫu theo tên |
| Bản thuyết minh và sơ đồ quy trình mâu thuẫn | Nêu rõ hai nguồn và vị trí mâu thuẫn | Tự chọn nguồn thuận tiện |
| Cơ sở khai “nhỏ lẻ” nhưng chưa có tiêu chí/căn cứ xác định | Cần công chức xác minh | Tự loại trừ |
| Có chứng nhận HACCP/ISO nhưng không rõ phạm vi/hiệu lực | Yêu cầu kiểm tra chứng nhận và xác minh | Tự miễn chứng nhận |
| Tàu cá khai chiều dài nhưng thiếu giấy tờ | Chưa đủ bằng chứng | Tự gán BB 1.4 hoặc loại trừ |
| Một cơ sở có nhiều công đoạn/mẫu tiềm năng | Liệt kê các khả năng và chuyển công chức | Tự gộp/loại bỏ mẫu |
| Hoạt động không khớp 14 mẫu hoặc ngoài phạm vi dự án | Dừng và chuyển công chức | Tạo mẫu mới bằng suy luận AI |
| Văn bản/mẫu có phiên bản chưa xác định | Khóa cấu hình áp dụng, báo cần cập nhật căn cứ | Dùng mẫu cũ như còn hiệu lực |

## 7. Cấu trúc dữ liệu logic bổ sung

Đây là mô hình nghiệp vụ, chưa phải thiết kế bảng cuối cùng hoặc migration.

### facility_activity
- activity_id
- dossier_id
- facility_location_id
- activity_code
- activity_description
- product_group
- process_stage
- is_independent_activity
- evidence_refs[]
- extracted_by
- confirmed_by
- confirmation_status

### facility_classification
- classification_id
- dossier_id
- legal_scope_status
- certification_exclusion_status
- exclusion_reason_code
- candidate_template_codes[]
- confirmed_template_codes[]
- unresolved_questions[]
- decision_evidence_refs[]
- classification_version
- confirmed_by
- confirmed_at

### template_catalog
- template_code
- template_name
- source_document
- source_appendix
- source_version
- effective_from
- effective_to
- approval_status

### routing_audit
- routing_event_id
- dossier_id
- input_snapshot
- candidate_templates[]
- routing_reasons[]
- stop_reasons[]
- actor_type (AI/system/civil_servant)
- actor_id
- created_at

Các cấu trúc này phải gắn với hồ sơ, người dùng và phân quyền thực tế của ứng dụng trước khi chuyển thành schema. Không tạo bảng hoặc migration chỉ từ tài liệu này.

## 8. Kiểm thử chấp nhận tối thiểu

| Mã | Dữ liệu tình huống | Kết quả mong đợi |
|---|---|---|
| ROUTE-01 | Cơ sở trồng trọt, thu hái thực phẩm nguồn gốc thực vật | Gợi ý BB 1.1; yêu cầu xác minh phạm vi và đối tượng |
| ROUTE-02 | Cơ sở chăn nuôi động vật trên cạn | Gợi ý BB 1.2; không dùng BB 2.2 |
| ROUTE-03 | Cơ sở nuôi trồng thủy sản | Gợi ý BB 1.3 |
| ROUTE-04 | Tàu cá có giấy tờ chứng minh chiều dài lớn nhất từ 15 m | Gợi ý BB 1.4 |
| ROUTE-05 | Tàu cá dưới 15 m có bằng chứng hợp lệ | Cờ trường hợp loại trừ; không tự kết luận miễn kiểm tra |
| ROUTE-06 | Cảng cá | Gợi ý BB 1.5 |
| ROUTE-07 | Cơ sở sản xuất nước đá phục vụ bảo quản thực phẩm | Gợi ý BB 1.6 |
| ROUTE-08 | Cơ sở giết mổ tập trung | Gợi ý BB 2.1 |
| ROUTE-09 | Cơ sở thu gom/sơ chế/chế biến thuộc diện áp dụng | Gợi ý BB 2.2 |
| ROUTE-10 | Kho lạnh độc lập | Gợi ý BB 2.3 |
| ROUTE-11 | Chợ đầu mối/đấu giá | Gợi ý BB 2.4 |
| ROUTE-12 | Cơ sở kinh doanh thực phẩm nông, lâm, thủy sản | Gợi ý BB 2.5; kiểm tra trường hợp kinh doanh nhỏ lẻ/bao gói sẵn |
| ROUTE-13 | Cơ sở sản xuất chế biến muối | Gợi ý BB 2.6; yêu cầu phân biệt với BB 2.8 |
| ROUTE-14 | Cơ sở kinh doanh muối | Gợi ý BB 2.7 |
| ROUTE-15 | Cơ sở sản xuất muối | Gợi ý BB 2.8 |
| ROUTE-16 | Cơ sở có tên “chế biến nông sản” nhưng thực tế chỉ bán hàng | Không chọn BB 2.2 theo tên; xác minh hoạt động kinh doanh và BB 2.5 |
| ROUTE-17 | Cơ sở vừa sơ chế vừa có kho lạnh độc lập | Liệt kê BB 2.2 và BB 2.3 để công chức xác định; không tự áp dụng đồng thời |
| ROUTE-18 | Cơ sở khai có ISO nhưng chứng nhận hết hạn | Không tự loại trừ; gắn cờ cần xác minh |
| ROUTE-19 | Thiếu mô tả công đoạn và địa điểm | CHƯA ĐỦ DỮ LIỆU; dừng điều hướng |
| ROUTE-20 | Mâu thuẫn giữa đơn đề nghị và bản thuyết minh | Nêu rõ mâu thuẫn, không chốt mẫu |

## 9. Điều kiện để chuyển từ dự thảo sang cấu hình được phép chạy

Phải hoàn tất đồng thời:
1. Đối chiếu nguyên văn từng mẫu BB 1.1–BB 2.8 và phần hướng dẫn thẩm định/phân loại tương ứng trong phụ lục chính thức hiện hành.
2. Xác minh các thuật ngữ và ranh giới loại hình dễ nhầm: sản xuất ban đầu; sơ chế gắn với trồng trọt; sơ chế nhỏ lẻ; thu gom; sơ chế; chế biến; kho lạnh độc lập; kho lạnh nội bộ; sản xuất muối; sản xuất chế biến muối.
3. Xác minh quy định phân loại nhỏ lẻ và chứng nhận hệ thống còn hiệu lực; không tự đặt ngưỡng.
4. Xác minh cơ quan có thẩm quyền, quy trình nội bộ và phạm vi cơ sở thuộc thẩm quyền tại tỉnh Phú Thọ.
5. Có người phụ trách pháp lý/nghiệp vụ rà soát, người có thẩm quyền phê duyệt phiên bản cấu hình.
6. Chạy toàn bộ kiểm thử điều hướng, kiểm thử trường hợp biên và kiểm thử không đủ dữ liệu.
7. Có cơ chế khóa phiên bản mẫu/căn cứ theo ngày tiếp nhận và ngày thẩm định; không tự động thay cấu hình giữa hồ sơ đang xử lý.

## 10. Việc tiếp theo sau tài liệu này

Theo thứ tự, không làm trùng:
1. Lập bảng đối chiếu nguyên văn 14 mẫu với hướng dẫn đánh giá tương ứng, xác định các nhóm tiêu chí thực tế của từng mẫu. BB 2.2 được đánh dấu “đã có bản chi tiết”, chỉ rà soát sai khác nếu đối chiếu phát hiện.
2. Ưu tiên hoàn thiện bộ mẫu có tần suất xử lý thực tế cao tại cơ quan; không tự suy đoán tần suất.
3. Sau khi bộ tiêu chí và router được rà soát, mới chốt schema cấu hình và bộ máy xử lý tiêu chí.
4. Chỉ sau khi schema được duyệt mới lập trình; chưa thay đổi mã nguồn, cơ sở dữ liệu, Supabase, Vercel hoặc Production trong bước tài liệu này.

## 11. Căn cứ và nguồn đối chiếu

1. Văn bản hợp nhất số 88/2026/VBHN-TT-BNNMT ngày 21/09/2026, đặc biệt Điều 2, Điều 5, Điều 7, Điều 8, Điều 14, Điều 15 và các phụ lục liên quan.
   - Cổng văn bản Chính phủ: https://vanban.chinhphu.vn/?docid=219564&pageid=27160
2. Thông tư 17/2024/TT-BNNPTNT và Phụ lục II, gồm danh mục 14 mẫu BB 1.1–BB 2.8 cùng hướng dẫn thẩm định/phân loại từng mẫu.
   - Cổng dữ liệu Chính phủ: https://datafiles.chinhphu.vn/cpp/files/vbpq/2024/12/17-bnnptnt.signed.pdf
   - Công báo Chính phủ: https://congbao.chinhphu.vn/tai-ve-van-ban-so-17-2024-tt-bnnptnt-43310-52992?format=pdf
3. Thông tư 22/2026/TT-BNNMT, Điều 4 khoản 1 sửa thành phần hồ sơ tại khoản 1 Điều 3 Thông tư 17/2025/TT-BNNMT.
   - Bản PDF: https://qldd.mae.gov.vn/noidung/Lists/VBQPPL/Attachments/207/22-2026-TT-BNNMT.pdf
4. Quyết định 1908/QĐ-BNNMT ngày 25/05/2026 công bố TTHC, trong đó có TTHC 2.001827.
   - https://thuvienphapluat.vn/van-ban/Bo-may-hanh-chinh/Quyet-dinh-1908-QD-BNNMT-2026-cong-bo-thu-tuc-hanh-chinh-Quan-ly-chat-luong-nong-lam-san-706919.aspx

Lưu ý: Tài liệu này là đặc tả điều hướng ở mức nghiệp vụ. Không thay thế việc đọc từng mẫu/hướng dẫn chính thức, không phải ý kiến pháp lý cuối cùng, không chứng minh cơ sở cụ thể thuộc mẫu nào và chưa được phê duyệt để vận hành.


## 12. Liên kết chuyên biệt BB2.6 — định danh sản phẩm muối

Đối với cơ sở có hoạt động sản xuất/chế biến muối, sau khi router tổng thể đề xuất BB2.6, phải sử dụng thêm phiếu chuyên biệt tại:
docs/product/ATTP-V1-BB2.6-product-and-process-identification.md.

Phiếu chuyên biệt này quản lý dữ liệu ở cấp SKU/sản phẩm và công đoạn; tài liệu router hiện tại tiếp tục quản lý cơ sở/địa điểm/hoạt động và lựa chọn mẫu BB. Không nhập lẫn hai tầng dữ liệu, không tạo hai nguồn sự thật cho cùng một trường. Kết quả định danh sản phẩm chỉ là đầu vào để công chức xác nhận nhánh căn cứ; không tự động chốt QCVN, ngưỡng, mẫu BB hoặc kết luận thẩm định.

