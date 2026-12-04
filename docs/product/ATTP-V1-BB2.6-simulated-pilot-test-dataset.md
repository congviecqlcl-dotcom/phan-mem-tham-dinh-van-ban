# BB2.6 — Bộ dữ liệu kiểm thử giả lập tiếp nhận và định danh sản phẩm muối

> **CẢNH BÁO: TOÀN BỘ DỮ LIỆU TRONG TÀI LIỆU NÀY LÀ GIẢ LẬP (SIMULATED).**
> Không đại diện cho cơ sở, tổ chức, cá nhân hoặc sản phẩm có thật. Không dùng làm bằng chứng thẩm định, kết luận pháp lý, căn cứ kiểm tra hoặc căn cứ cấp giấy chứng nhận. Không dùng các thông số giả định để suy ra ngưỡng pháp lý.

- Mã bộ dữ liệu: SIM-BB2.6-001
- Phiên bản: 1.0
- Mục đích: kiểm thử quy trình tiếp nhận, phân loại bằng chứng, phát hiện mâu thuẫn và tạo phiếu định danh dự thảo.
- Liên kết quy trình: `ATTP-V1-BB2.6-pilot-case-intake-and-evidence-checklist.md`
- Liên kết phiếu định danh: `ATTP-V1-BB2.6-product-and-process-identification.md`
- Trạng thái pháp lý: không có giá trị xác lập căn cứ áp dụng cho sản phẩm cụ thể.

## 1. Quy tắc sử dụng

1. Mọi tên cơ sở, địa chỉ, cá nhân, mã SKU, mã lô, số giấy tờ và thông số dưới đây đều là dữ liệu hư cấu.
2. Không tạo hoặc gắn mã số doanh nghiệp, mã số thuế, số giấy chứng nhận, số phiếu kiểm nghiệm theo định dạng có thể bị hiểu nhầm là dữ liệu thật.
3. Khi đưa vào phần mềm, phải giữ nhãn `SIMULATED` ở cấp bộ dữ liệu, hồ sơ, tài liệu và từng bản ghi.
4. Không được đưa dữ liệu giả lập vào hồ sơ cơ sở thật hoặc báo cáo kết quả thẩm định thật.
5. Các trường thiếu được giữ trạng thái `CHƯA CÓ DỮ LIỆU`; không tự điền bằng suy đoán.
6. Không đặt ngưỡng kỹ thuật, giới hạn chất lượng hoặc kết quả kiểm nghiệm giả định để chấm đạt/không đạt.
7. Tình huống có mâu thuẫn phải dừng ở trạng thái cảnh báo/chờ người rà soát; không tự sửa dữ liệu.

## 2. Hồ sơ cơ sở giả lập

| Trường | Giá trị giả lập |
|---|---|
| Mã hồ sơ | SIM-BB2.6-001 |
| Tên cơ sở | Cơ sở Muối Mô phỏng An Bình |
| Địa điểm | Địa điểm giả lập A, không phải địa chỉ thực |
| Chủ thể | Chủ thể giả lập, không phải pháp nhân có thật |
| Hoạt động khai báo | Tiếp nhận nguyên liệu muối, chế biến, đóng gói sản phẩm |
| Người liên hệ | Nhân vật giả lập — không có thông tin định danh |
| Phạm vi dự kiến | Kiểm thử BB2.6; chưa xác nhận hoạt động thuộc mẫu này |
| Quyền sử dụng dữ liệu | Dữ liệu tổng hợp do nhóm phát triển tạo; không chứa dữ liệu cá nhân |
| Trạng thái cổng | G2 giả lập có điều kiện; không phải trạng thái cơ sở thực tế |

## 3. Danh mục SKU giả lập

| Mã SKU | Tên khai báo giả lập | Mô tả giả lập | Dữ liệu hiện có | Điểm cần kiểm tra |
|---|---|---|---|---|
| SIM-SKU-01 | Muối tinh mô phỏng | Muối natri clorua đã qua công đoạn tinh chế và đóng gói | Nhãn mô phỏng, mô tả quy trình, bảng thành phần giả lập | Xác minh bản chất sản phẩm và phạm vi QCVN 01-194; không định tuyến chỉ từ tên |
| SIM-SKU-02 | Muối thực phẩm bổ sung i-ốt mô phỏng | Sản phẩm khai báo dùng ăn trực tiếp/chế biến thực phẩm và có bổ sung i-ốt | Nhãn mô phỏng, khai báo công thức chưa nêu rõ dạng hợp chất | Cần xác minh thành phần, dạng hợp chất, mục đích sử dụng và nhánh quy chuẩn được viện dẫn |
| SIM-SKU-03 | Muối gia vị hỗn hợp mô phỏng | Hỗn hợp muối và các thành phần gia vị giả lập | Tên sản phẩm và nhãn mô phỏng; chưa có công thức đầy đủ | Không tự áp quy chuẩn của muối nguyên liệu cho toàn bộ hỗn hợp; cần xác định bản chất và nhóm sản phẩm |

## 4. Danh mục bằng chứng mô phỏng

| Mã bằng chứng | SKU liên quan | Tên tài liệu mô phỏng | Trạng thái | Giá trị kiểm thử |
|---|---|---|---|---|
| SIM-EV-001 | Chung | Phiếu thông tin cơ sở giả lập | ĐÃ CÓ — GIẢ LẬP | Kiểm tra tiếp nhận thông tin chủ thể/địa điểm/hoạt động |
| SIM-EV-002 | 01, 02, 03 | Danh mục SKU giả lập | ĐÃ CÓ — GIẢ LẬP | Kiểm tra tách bản ghi theo SKU |
| SIM-EV-003 | 01 | Nhãn sản phẩm mô phỏng phiên bản A | ĐÃ CÓ — GIẢ LẬP | Kiểm tra trích xuất nhãn |
| SIM-EV-004 | 01 | Mô tả quy trình mô phỏng | ĐÃ CÓ — GIẢ LẬP | Kiểm tra sơ đồ công đoạn |
| SIM-EV-005 | 01 | Bảng thành phần mô phỏng | ĐÃ CÓ — GIẢ LẬP | Kiểm tra đối chiếu nhãn/thành phần |
| SIM-EV-006 | 02 | Nhãn sản phẩm mô phỏng | ĐÃ CÓ — GIẢ LẬP | Kiểm tra phát hiện khai báo i-ốt |
| SIM-EV-007 | 02 | Bản khai công thức mô phỏng thiếu dạng hợp chất i-ốt | ĐÃ CÓ — GIẢ LẬP | Kiểm tra trường dữ liệu còn thiếu |
| SIM-EV-008 | 03 | Nhãn hỗn hợp gia vị mô phỏng | ĐÃ CÓ — GIẢ LẬP | Kiểm tra không định tuyến vội |
| SIM-EV-009 | 03 | Công thức sản phẩm | CHƯA CÓ DỮ LIỆU | Kiểm tra trạng thái thiếu bằng chứng |
| SIM-EV-010 | Chung | Phiếu kiểm nghiệm | CHƯA CÓ DỮ LIỆU | Kiểm tra không tự tạo kết quả thử nghiệm |
| SIM-EV-011 | Chung | Hồ sơ nguồn nước | CHƯA CÓ DỮ LIỆU | Kiểm tra ghi nhận thiếu/không áp dụng có giải trình |
| SIM-EV-012 | Chung | Hồ sơ bao bì tiếp xúc trực tiếp | CHƯA CÓ DỮ LIỆU | Kiểm tra tách bao bì tiếp xúc trực tiếp/bao bì ngoài |
| SIM-EV-013 | Chung | Hồ sơ nguyên liệu và truy xuất lô | CHƯA CÓ DỮ LIỆU | Kiểm tra liên kết nhà cung cấp/lô |
| SIM-EV-014 | Chung | Hồ sơ thuê ngoài | CHƯA CÓ DỮ LIỆU | Kiểm tra trách nhiệm giữa các chủ thể |

## 5. Các mâu thuẫn và tình huống có chủ đích

| Mã kiểm thử | Dữ liệu/tình huống | Phát hiện mong đợi | Hành động an toàn |
|---|---|---|---|
| SIM-TEST-01 | SKU-01 tên khai báo là muối tinh nhưng chưa có đủ tài liệu xác định bản chất/phạm vi | Thiếu căn cứ định danh | Đề xuất xem xét QCVN 01-194, chờ công chức xác nhận; không kết luận |
| SIM-TEST-02 | SKU-02 nhãn thể hiện bổ sung i-ốt nhưng công thức không nêu dạng hợp chất | Thiếu/mâu thuẫn dữ liệu thành phần | Gắn cờ, yêu cầu xác minh công thức và hồ sơ nguyên liệu |
| SIM-TEST-03 | SKU-03 là hỗn hợp nhiều thành phần nhưng chưa có công thức | Không đủ dữ liệu phân loại | Không tự áp QCVN muối tinh/muối thực phẩm cho toàn hỗn hợp |
| SIM-TEST-04 | Một phiếu kiểm nghiệm (nếu người kiểm thử tự thêm) không có mã SKU/lô | Không xác định được phạm vi đại diện | Không gắn kết quả cho mọi SKU |
| SIM-TEST-05 | Người nhập đánh dấu nguồn nước “không áp dụng” nhưng không nêu công đoạn/lý do | Chưa đủ cơ sở xác nhận không áp dụng | Giữ trạng thái chờ xác minh |
| SIM-TEST-06 | Tài liệu nhãn có phiên bản A, bảng thành phần không ghi phiên bản | Không xác định đồng nhất phiên bản | Tách phiên bản, yêu cầu đối chiếu |
| SIM-TEST-07 | Một công đoạn đóng gói được khai thuê ngoài nhưng thiếu chủ thể/địa điểm/hợp đồng | Thiếu thông tin trách nhiệm | Không mặc định cơ sở sở hữu thiết bị; yêu cầu bằng chứng trách nhiệm |
| SIM-TEST-08 | Người dùng nhập mã HS nhưng không có hồ sơ sản phẩm/công thức | Mã HS đơn độc không đủ định danh | Không tự phân loại sản phẩm |
| SIM-TEST-09 | Người dùng chọn “Đạt” khi các trường bắt buộc còn thiếu | Lỗi quy tắc nghiệp vụ | Chặn kết luận tự động; chuyển người có thẩm quyền rà soát |
| SIM-TEST-10 | Người dùng tải dữ liệu giả lập vào hồ sơ thật | Nguy cơ nhiễm dữ liệu kiểm thử | Chặn theo nhãn SIMULATED hoặc tách môi trường kiểm thử |

## 6. Kết quả kiểm thử kỳ vọng

Hệ thống/quy trình chỉ được coi là xử lý đúng khi:
- Nhận diện được nhãn `SIMULATED` và duy trì nhãn qua mọi bản ghi/tài liệu xuất ra.
- Tách biệt ba SKU thành ba bản ghi định danh.
- Không tự kết luận quy chuẩn áp dụng khi thiếu dữ liệu bản chất, mục đích, công thức hoặc công đoạn.
- Phát hiện trường hợp i-ốt được khai báo nhưng thiếu dạng hợp chất.
- Không dùng mã HS độc lập làm căn cứ định danh.
- Không tự gán phiếu kiểm nghiệm cho nhiều SKU/lô.
- Không chuyển trạng thái thiếu dữ liệu hoặc “không áp dụng” thành Đạt.
- Có nhật ký người nhập, thời điểm, nguồn dữ liệu, phiên bản và thao tác xác nhận.
- Không cho phép dữ liệu giả lập được xuất như báo cáo thẩm định cơ sở thật.

## 7. Cổng và giới hạn chuyển bước

- Bộ dữ liệu này chỉ dùng kiểm thử quy trình tiếp nhận và định danh ở môi trường thử nghiệm.
- Có thể kiểm tra các thao tác G1/G2 mô phỏng; không tạo ra G4/G5 cho cơ sở thật.
- Không thực hiện kiểm thử pháp lý về ngưỡng/chỉ tiêu bằng các giá trị giả định.
- Chưa kiểm chứng giao diện, API, cơ sở dữ liệu hoặc cơ chế chặn dữ liệu SIMULATED trong mã nguồn.
- Muốn kiểm thử tích hợp phần mềm phải có kế hoạch kiểm thử riêng, môi trường riêng, dữ liệu tách biệt và phê duyệt trước khi thay đổi code/API/schema/Supabase/Vercel.

## 8. Tiêu chí kết thúc bộ kiểm thử giả lập

Người kiểm thử ghi nhận từng mã SIM-TEST-01..10 với các trường: kết quả thực tế, ảnh/chứng cứ màn hình (nếu có), lỗi phát hiện, mức độ nghiêm trọng, người thực hiện, ngày giờ và kết luận xử lý. Không ghi “đạt” nếu chỉ mới đọc tài liệu; phải có bằng chứng thực thi tương ứng.

**Trạng thái khi tạo:** Bộ dữ liệu kiểm thử giả lập được mô tả ở mức tài liệu; chưa chạy trên phần mềm, chưa kiểm thử tích hợp và không làm thay đổi trạng thái G0 của hồ sơ cơ sở thực tế.
