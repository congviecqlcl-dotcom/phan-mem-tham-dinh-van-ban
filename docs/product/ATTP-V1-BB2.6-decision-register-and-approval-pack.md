# BB2.6 — Sổ đăng ký quyết định và bộ hồ sơ trình phê duyệt

- Dự án: DocuGuard AI — Công chức điện tử thẩm định hồ sơ ATTP
- Nhánh: `safety-review/attp-audit-hardening`
- Phiên bản: 1.0
- Ngày lập: 02/12/2026
- Trạng thái: **DỰ THẢO TRÌNH XEM XÉT — CHƯA CÓ QUYẾT ĐỊNH NÀO ĐƯỢC PHÊ DUYỆT**
- Tài liệu nền: `ATTP-V1-BB2.6-integration-test-specification.md` (SHA đã xác minh: `82d0c80e54731ccd786c20568a6294f29bfaded5`).

## 1. Mục đích và giới hạn

Tài liệu này chuyển 07 mục DEC-01..DEC-07 trong đặc tả kiểm thử tích hợp thành sổ đăng ký quyết định có thể trình người có thẩm quyền xem xét, ghi ý kiến, điều kiện và dấu vết phê duyệt.

Tài liệu **không phải quyết định phê duyệt**, không thay thế quy trình xin ý kiến nội bộ, không xác lập thẩm quyền ký và không cho phép triển khai kỹ thuật. Người lập tài liệu không tự điền người duyệt, ngày duyệt, kết quả hoặc chữ ký.

Phạm vi chỉ là BB2.6 và bộ kiểm thử giả lập `SIM-BB2.6-001`. Không mở rộng sang 13 mẫu còn lại hoặc vận hành hồ sơ thật.

## 2. Hồ sơ nền và hiện trạng

| Tài liệu | Vai trò | Trạng thái đã biết |
|---|---|---|
| `ATTP-V1-BB2.6-integration-test-specification.md` | Đặc tả luồng mục tiêu, mô hình logic, 10 ca test, cổng an toàn | Dự thảo, chưa duyệt |
| `ATTP-V1-BB2.6-simulated-test-readiness-review.md` | Rà soát khả năng thực thi | Chưa đủ điều kiện chạy test |
| `ATTP-V1-BB2.6-simulated-pilot-test-dataset.md` | Dữ liệu giả lập | Chỉ dùng test, không phải hồ sơ thật |
| `ATTP-V1-BB2.6-pilot-case-intake-and-evidence-checklist.md` | Tiếp nhận và quản lý bằng chứng | Tài liệu nghiệp vụ |
| `ATTP-V1-BB2.6-product-and-process-identification.md` | Định danh SKU/công đoạn | Đề xuất định tuyến, cần Human-gate |
| `ATTP-V1-BB2.6-line-by-line-crosswalk.md` | Truy vết 89 mã tiêu chí | Đối chiếu vòng 1; không thay khóa pháp lý |
| `ATTP-V1-BB2.6-legal-basis-and-salt-product-matrix.md` | Ma trận căn cứ theo sản phẩm muối | Chưa khóa pháp lý cuối cùng |

Hiện trạng cần giữ nguyên khi trình duyệt:
- Hồ sơ cơ sở thực tế: **G0 — chưa có hồ sơ thực tế được gắn vào repo**.
- 10 ca SIM-TEST-01..10: **NOT_RUN**; chưa có kết quả PASS/FAIL.
- Chưa chứng minh cách ly SIMULATED ở môi trường, API, lớp lưu trữ và đầu ra.
- Chưa có bằng chứng đầy đủ về phân quyền, RLS, audit trail bền vững hoặc môi trường kiểm thử riêng.
- Chưa thay đổi code/API/schema, Supabase, Vercel hoặc Production.

## 3. Nguyên tắc ra quyết định

1. Mỗi DEC là một quyết định riêng; không mặc định một chữ ký bao trùm mọi thay đổi kỹ thuật.
2. Chỉ người/cấp có thẩm quyền theo phân công thực tế mới được phê duyệt.
3. Ý kiến “đồng ý có điều kiện” phải ghi rõ điều kiện, người chịu trách nhiệm và tiêu chí hoàn tất.
4. Nếu không có bằng chứng, ghi “chưa xác minh”; không suy ra “đã đáp ứng”.
5. Nếu DEC chưa duyệt hoặc điều kiện chưa hoàn thành, áp dụng mặc định an toàn nêu tại từng mục.
6. Phê duyệt phạm vi kiểm thử không đồng nghĩa phê duyệt căn cứ pháp lý, kết luận ATTP, vận hành thật hoặc cấp giấy.
7. Không cho phép dữ liệu SIMULATED đi vào hồ sơ thật; không được bỏ watermark ở bất kỳ bản xuất nào từ dữ liệu giả lập.

## 4. Sổ đăng ký 07 quyết định

### DEC-01 — Phê duyệt phạm vi đặc tả và 10 ca kiểm thử

**Nội dung cần quyết định**
- Có chấp thuận đặc tả kiểm thử tích hợp BB2.6 phiên bản 1.0 làm cơ sở chuẩn bị kiểm thử hay không.
- Có chấp thuận phạm vi 10 ca SIM-TEST-01..10 và các điều kiện PASS/BLOCKED/FAIL/NOT_RUN hay không.
- Có yêu cầu bổ sung/loại bỏ ca nào không; mọi thay đổi phải ghi rõ lý do và phiên bản.

**Phương án đề xuất:** Chấp thuận có điều kiện để tiếp tục khảo sát môi trường và chuẩn bị kiểm thử; không coi đây là chấp thuận triển khai code hoặc vận hành.

**Điều kiện/kiểm soát**
- Giữ nguyên giới hạn ngoài phạm vi tại mục 2.2 của đặc tả.
- Không tạo kết luận Đạt/Không đạt; không dùng kết quả giả định.
- Mọi ca chỉ PASS khi đã chạy và có bằng chứng.

**Mặc định nếu chưa duyệt:** Dừng ở tài liệu; không chuẩn bị triển khai.

**Ghi nhận quyết định**
- Kết quả: [ ] Chấp thuận  [ ] Chấp thuận có điều kiện  [ ] Không chấp thuận  [ ] Yêu cầu sửa
- Ý kiến/điều kiện: …
- Người/cấp có thẩm quyền: …
- Căn cứ phân công/thẩm quyền: …
- Ngày: …
- Mã/vị trí văn bản hoặc biên bản: …

### DEC-02 — Chọn môi trường kiểm thử và xác nhận không chứa dữ liệu thật

**Nội dung cần quyết định**
- Chọn môi trường cô lập cụ thể (local/staging/test project riêng hoặc phương án khác được quản trị hệ thống xác nhận).
- Xác định chủ sở hữu môi trường, người được truy cập, cơ chế sao lưu/khôi phục và cách chứng minh không chứa dữ liệu thật.
- Xác định cách kiểm tra không có kết nối ghi vào Production.

**Phương án đề xuất:** Ưu tiên môi trường test riêng, dữ liệu độc lập, credentials riêng, không dùng bản sao Production có dữ liệu cá nhân/doanh nghiệp. Nếu chưa chứng minh được cô lập, chỉ kiểm tra tài liệu hoặc chạy mô phỏng cục bộ không kết nối dịch vụ thật.

**Bằng chứng bắt buộc trước khi qua cổng**
- Sơ đồ môi trường và luồng kết nối.
- Danh sách dự án/tài nguyên lưu trữ và định danh môi trường.
- Xác nhận cấu hình biến môi trường/secret không trỏ Production (không đưa giá trị secret vào tài liệu).
- Kiểm tra quyền truy cập và thử nghiệm chặn truy cập chéo.
- Biên bản xác nhận không có dữ liệu thật.

**Mặc định nếu chưa duyệt hoặc thiếu bằng chứng:** Không nạp dữ liệu SIMULATED vào hệ thống ứng dụng có dữ liệu thật; không chạy SIM-TEST-10.

**Ghi nhận quyết định**
- Môi trường được chọn: …
- Bằng chứng cô lập: …
- Kết quả: [ ] Chấp thuận  [ ] Chấp thuận có điều kiện  [ ] Không chấp thuận  [ ] Yêu cầu khảo sát
- Người/cấp phê duyệt: …
- Ngày và mã biên bản: …

### DEC-03 — Phê duyệt mô hình dữ liệu logic và ánh xạ dữ liệu hiện hữu

**Nội dung cần quyết định**
- Chấp thuận mô hình logic trong mục 6 đặc tả làm mô hình tham chiếu để khảo sát, không phải schema triển khai.
- Chấp thuận nguyên tắc phải lập bảng ánh xạ với bảng/kiểu dữ liệu hiện có trước khi đề xuất thay đổi.
- Xác định ai chịu trách nhiệm rà soát dữ liệu, phân quyền, lưu trữ tệp và quan hệ giữa hồ sơ–SKU–lô–công đoạn–bằng chứng.

**Phương án đề xuất:** Chỉ chấp thuận mô hình logic ở mức nghiệp vụ; yêu cầu báo cáo mapping hiện trạng và phương án tái sử dụng trước khi thiết kế schema. Không tạo bảng mới chỉ vì mô hình logic có đối tượng tương ứng.

**Điều kiện/kiểm soát**
- Bảo toàn dữ liệu hiện hữu; không ghi đè hoặc di chuyển dữ liệu.
- Phân biệt bản gốc, bản OCR, dữ liệu do người khai, dữ liệu AI đề xuất và dữ liệu người xác nhận.
- Mỗi bằng chứng phải truy về nguồn, phiên bản và vị trí trong tài liệu.
- Mọi trường hợp không áp dụng phải có trạng thái và người xác nhận; không đồng nghĩa Đạt.

**Mặc định nếu chưa duyệt:** Không tạo schema/migration, không sửa database.

**Ghi nhận quyết định**
- Kết quả: [ ] Chấp thuận mô hình logic  [ ] Chấp thuận có điều kiện  [ ] Yêu cầu chỉnh sửa  [ ] Không chấp thuận
- Mapping hiện trạng được yêu cầu: …
- Ý kiến/điều kiện: …
- Người/cấp phê duyệt: …
- Ngày và mã biên bản: …

### DEC-04 — Phê duyệt thay đổi code/API cần thiết

**Nội dung cần quyết định**
- Có cho phép lập kế hoạch thay đổi code/API trong một nhánh riêng sau khi hoàn tất DEC-01..03 và báo cáo khảo sát không.
- Xác định phạm vi được phép, tiêu chí review, kiểm thử hồi quy và điều kiện dừng.
- Xác định rõ các phần không được phép tác động.

**Phương án đề xuất:** Chưa phê duyệt code ở thời điểm lập tài liệu. Sau khi DEC-01..03 được thông qua và có báo cáo kiến trúc, trình một đề xuất kỹ thuật riêng gồm file dự kiến sửa, API, tác động dữ liệu, test, rollback và tiêu chí nghiệm thu.

**Điều kiện/kiểm soát**
- Không sửa trực tiếp nhánh chính/Production.
- Không thay đổi API hoặc schema ngầm định trong một commit tài liệu.
- Mọi thay đổi phải có PR/diff, test và người review.
- Không triển khai lên Production nếu chưa có phê duyệt riêng.

**Mặc định nếu chưa duyệt:** Không sửa code/API/schema; không tạo migration.

**Ghi nhận quyết định**
- Kết quả: [ ] Cho phép lập đề xuất kỹ thuật  [ ] Cho phép triển khai phạm vi xác định  [ ] Chưa cho phép  [ ] Không chấp thuận
- Phạm vi/nhánh được phép: …
- Điều kiện và tiêu chí dừng: …
- Người/cấp phê duyệt: …
- Ngày và mã biên bản: …

### DEC-05 — Phê duyệt vai trò, quyền và audit trail

**Nội dung cần quyết định**
- Chấp thuận bộ vai trò mục tiêu trong mục 9.2 đặc tả làm cơ sở khảo sát, không mặc định là vai trò đã tồn tại.
- Xác định ma trận quyền xem/tạo/sửa/xác nhận/chạy test/xuất báo cáo/quản trị.
- Xác định yêu cầu lưu log, bảo vệ log, thời hạn lưu và người được truy cập log theo quy định/quy chế áp dụng.

**Phương án đề xuất:** Chỉ phê duyệt nguyên tắc phân tách nhiệm vụ và yêu cầu audit trail; yêu cầu khảo sát cơ chế Auth/RLS/Storage/API hiện có trước khi cấp quyền hoặc thay đổi cấu hình.

**Điều kiện/kiểm soát**
- Người tạo hồ sơ không tự phê duyệt kết quả của chính mình nếu quy chế nghiệp vụ yêu cầu tách biệt.
- AI không có quyền xác nhận nghiệp vụ, ký, phát hành hoặc cấp giấy.
- Nhật ký không cho người dùng thông thường sửa/xóa; phải có truy vết thay đổi.
- Không ghi secret hoặc dữ liệu nhạy cảm không cần thiết vào log.

**Mặc định nếu chưa duyệt:** Không cấp quyền mới, không sửa RLS/RPC/Storage hoặc cấu hình xác thực.

**Ghi nhận quyết định**
- Kết quả: [ ] Chấp thuận nguyên tắc  [ ] Chấp thuận có điều kiện  [ ] Yêu cầu khảo sát  [ ] Không chấp thuận
- Ma trận quyền/đầu mối bảo mật: …
- Ý kiến/điều kiện: …
- Người/cấp phê duyệt: …
- Ngày và mã biên bản: …

### DEC-06 — Phê duyệt bộ dữ liệu giả lập và cách quản lý tệp

**Nội dung cần quyết định**
- Chấp thuận bộ `SIM-BB2.6-001` phiên bản 1.0 cho mục đích kiểm thử nội bộ.
- Chấp thuận manifest, mã tệp, hash (nếu áp dụng), nhãn SIMULATED, quyền truy cập và quy tắc lưu/xóa.
- Xác định có cần bổ sung dữ liệu giả lập hoặc giữ nguyên các trường thiếu có chủ đích.

**Phương án đề xuất:** Chấp thuận sử dụng đúng bộ dữ liệu hiện có chỉ trong môi trường cô lập; giữ nguyên các trường thiếu/mâu thuẫn để kiểm tra hành vi an toàn; không tạo số liệu kiểm nghiệm hoặc ngưỡng giả.

**Điều kiện/kiểm soát**
- Mọi tệp và bản trích xuất phải giữ nhãn SIMULATED.
- Không dùng dữ liệu này làm hồ sơ cơ sở, bằng chứng thực địa, kết quả thẩm định hoặc căn cứ cấp giấy.
- Không gỡ watermark “DỮ LIỆU GIẢ LẬP — KHÔNG CÓ GIÁ TRỊ THẨM ĐỊNH”.
- Không liên kết dữ liệu giả lập vào hồ sơ thật.

**Mặc định nếu chưa duyệt:** Chỉ lưu tài liệu trong repo; không nạp vào ứng dụng.

**Ghi nhận quyết định**
- Kết quả: [ ] Chấp thuận  [ ] Chấp thuận có điều kiện  [ ] Yêu cầu chỉnh sửa  [ ] Không chấp thuận
- Phạm vi sử dụng/quản lý tệp: …
- Người quản lý bộ dữ liệu: …
- Người/cấp phê duyệt: …
- Ngày và mã biên bản: …

### DEC-07 — Phê duyệt kết quả nghiệm thu kiểm thử

**Nội dung cần quyết định**
- Xác định ai nghiệm thu, nghiệm thu trên tiêu chí nào và loại bằng chứng nào được chấp nhận.
- Chấp thuận mẫu báo cáo kết quả theo từng ca và quy tắc phân loại PASS/FAIL/BLOCKED/NOT_RUN/NOT_APPLICABLE.
- Xác định điều kiện đóng lỗi, kiểm thử hồi quy và các rủi ro còn chấp nhận được.

**Phương án đề xuất:** Chưa thể phê duyệt trước kết quả kiểm thử. Chỉ phê duyệt trước tiêu chí nghiệm thu; quyết định nghiệm thu thực tế phải lập sau khi chạy đủ các ca trong phạm vi đã duyệt và có bằng chứng.

**Điều kiện/kiểm soát**
- Không đánh dấu PASS bằng việc đọc tài liệu hoặc xem code.
- Không chấp nhận SIM-TEST-10 nếu chưa chứng minh chặn dữ liệu ở giao diện, API và đầu ra.
- Ca BLOCKED/NOT_RUN phải được nêu rõ; không quy đổi thành PASS.
- Biên bản nghiệm thu không đồng nghĩa đủ điều kiện vận hành hồ sơ thật.

**Mặc định nếu chưa duyệt:** Không nghiệm thu; không đưa tính năng vào vận hành.

**Ghi nhận quyết định**
- Tiêu chí/người nghiệm thu được duyệt: …
- Kết quả: [ ] Chấp thuận tiêu chí  [ ] Chấp thuận kết quả sau kiểm thử  [ ] Yêu cầu bổ sung  [ ] Không chấp thuận
- Điều kiện đóng lỗi: …
- Người/cấp phê duyệt: …
- Ngày và mã biên bản: …

## 5. Trình tự cổng quyết định và điều kiện dừng

| Thứ tự | Cổng | Điều kiện để chuyển bước | Nếu không đạt |
|---|---|---|---|
| 1 | DEC-01 | Phạm vi/10 ca được duyệt | Dừng, sửa đặc tả |
| 2 | DEC-02 | Có môi trường riêng và bằng chứng cách ly | Không nạp dữ liệu, không chạy test tích hợp |
| 3 | DEC-03 | Có mô hình logic được duyệt và mapping hiện trạng | Không tạo schema |
| 4 | DEC-05 | Có ma trận quyền và phương án audit trail được duyệt | Không cấp quyền/thay cấu hình |
| 5 | DEC-06 | Bộ dữ liệu và cách quản lý được duyệt | Không nạp dữ liệu vào ứng dụng |
| 6 | DEC-04 | Có đề xuất kỹ thuật riêng và phê duyệt phạm vi sửa đổi | Không sửa code/API/schema |
| 7 | DEC-07 | Có log, bằng chứng, xử lý lỗi và biên bản nghiệm thu | Không đóng kiểm thử/không vận hành |

Lưu ý: DEC-04 chỉ được xem xét sau khi đã có đủ đầu vào kỹ thuật và các cổng an toàn liên quan; DEC-07 là quyết định nghiệm thu sau thực thi, không thể ký thay cho kết quả chưa có.

## 6. Danh mục bằng chứng cần thu thập trước khi trình ký

- Bản đặc tả tích hợp đúng phiên bản và SHA.
- Báo cáo readiness và danh mục 10 ca test.
- Sơ đồ môi trường dự kiến, xác nhận tách Production, danh sách người truy cập.
- Bản mapping dữ liệu hiện hữu (chỉ lập sau khi được phép khảo sát; không thay đổi dữ liệu).
- Ma trận vai trò/quyền hiện trạng và thiết kế audit trail.
- Manifest bộ dữ liệu SIMULATED và quy tắc lưu trữ.
- Dự thảo kế hoạch thay đổi kỹ thuật riêng, có diff dự kiến, test, rollback và giới hạn tác động.
- Dự thảo biểu mẫu ghi nhận kết quả thực thi và nghiệm thu.

Không đưa secret, mật khẩu, token, dữ liệu cá nhân hoặc hồ sơ cơ sở thật vào tài liệu trình duyệt này.

## 7. Trạng thái quyết định tại thời điểm lập

| Mã | Trạng thái | Ghi chú |
|---|---|---|
| DEC-01 | CHỜ XEM XÉT | Phiếu trình vẫn là dự thảo; chưa tìm thấy quyết định/biên bản phê duyệt trong repository |
| DEC-02 | CHƯA ĐỦ BẰNG CHỨNG | Chưa xác minh project/môi trường test cô lập; chưa truy vấn catalog hiện hành |
| DEC-03 | ĐÃ CÓ MAPPING TÀI LIỆU Ở MỨC LOGIC/REPOSITORY; CHƯA CÓ MAPPING VẬT LÝ ĐƯỢC DUYỆT | Báo cáo mapping chỉ khảo sát tĩnh; chưa có catalog Supabase được xác minh |
| DEC-04 | CHƯA ĐƯỢC PHÉP TRIỂN KHAI | Dự thảo phương án kỹ thuật không thay thế phê duyệt riêng; không sửa code/API/schema |
| DEC-05 | CHƯA ĐỦ BẰNG CHỨNG | Chưa xác minh Auth/API/RLS/GRANT/RPC/Storage và audit trail thực tế |
| DEC-06 | CHỜ XEM XÉT | Bộ SIM-BB2.6-001 chưa có quyết định phê duyệt; chưa có manifest/hash cho thực thi |
| DEC-07 | CHƯA ĐỦ ĐIỀU KIỆN | 10 ca vẫn NOT_RUN; chưa có log và bằng chứng nghiệm thu |

## 8. Kết luận

Bộ hồ sơ này làm rõ 07 quyết định, phương án đề xuất và mặc định an toàn để người có thẩm quyền xem xét. **Không có DEC nào được coi là đã phê duyệt tại thời điểm lập.**

Cho đến khi có quyết định hợp lệ và đáp ứng các điều kiện tương ứng:
- Không thay đổi code/API/schema/migration.
- Không thao tác Supabase, Vercel, secrets hoặc Production.
- Không nạp dữ liệu SIMULATED vào hệ thống có hồ sơ thật.
- Không chạy kiểm thử tích hợp trên môi trường chưa chứng minh được cách ly.
- Không đưa BB2.6 vào vận hành; không thay đổi trạng thái G0 của hồ sơ cơ sở thực tế.


## 9. Phiếu tự kiểm tra mức sẵn sàng trước khi trình phê duyệt

Phiếu này là kết quả rà soát tài liệu trên nhánh review tại ngày 02/12/2026; không phải xác nhận của đơn vị quản trị hệ thống hoặc người có thẩm quyền.

| Nội dung phải có | Trạng thái kiểm tra | Bằng chứng/việc còn thiếu | Hệ quả |
|---|---|---|---|
| Đặc tả tích hợp BB2.6 có phiên bản và SHA | CÓ | SHA: `82d0c80e54731ccd786c20568a6294f29bfaded5` | Có thể đính kèm hồ sơ trình |
| Báo cáo readiness | CÓ | Tệp readiness trên nhánh review; các ca chưa thực thi | Chỉ chứng minh đã rà soát tĩnh |
| Bộ dữ liệu SIMULATED có định danh | CÓ | `SIM-BB2.6-001`; cần manifest/hash tệp thực tế nếu chuyển sang chạy test | Chưa được nạp vào ứng dụng |
| Bằng chứng môi trường test cô lập | CHƯA CÓ TRONG HỒ SƠ ĐÃ KIỂM TRA | Cần sơ đồ môi trường, xác nhận không trỏ Production, quyền truy cập và kiểm tra chặn truy cập chéo | DEC-02 chưa đủ điều kiện đóng |
| Mapping mô hình logic với dữ liệu hiện hữu | CHƯA CÓ TRONG HỒ SƠ ĐÃ KIỂM TRA | Cần khảo sát chỉ đọc và lập bảng mapping; chưa được tạo schema | DEC-03 chưa đủ điều kiện đóng |
| Ma trận quyền thực tế và audit trail | CHƯA ĐƯỢC CHỨNG MINH | Cần bằng chứng Auth/RLS/API/Storage và mẫu log; không suy ra từ mô hình vai trò mục tiêu | DEC-05 chưa đủ điều kiện đóng |
| Đề xuất kỹ thuật có diff, test và rollback | CHƯA CÓ | Chỉ lập sau các cổng tiền đề và phê duyệt riêng | DEC-04 chưa được triển khai |
| Log chạy 10 ca SIM-TEST | CHƯA CÓ | Đặc tả ghi chưa chạy; chưa có bằng chứng thực thi | Không có cơ sở ghi PASS/FAIL |
| Biên bản nghiệm thu | CHƯA CÓ | Chỉ lập sau thực thi, phân loại lỗi và kiểm thử hồi quy | DEC-07 chưa đủ điều kiện |

### Điều kiện được phép chuyển sang bước kế tiếp

- Có quyết định DEC-01 hợp lệ, ghi rõ phiên bản đặc tả và phạm vi test.
- DEC-02 chỉ được coi là hoàn tất khi có bằng chứng cô lập môi trường; nếu chưa có, không nạp dữ liệu.
- DEC-03/DEC-05 chỉ được coi là hoàn tất sau khi có kết quả khảo sát/mapping và rà soát quyền thực tế; phê duyệt mô hình logic không thay cho phê duyệt schema.
- DEC-06 phải ghi rõ bộ dữ liệu, phiên bản, người quản lý và phạm vi sử dụng.
- DEC-04 cần một hồ sơ đề xuất kỹ thuật riêng, không được hiểu là tự động phát sinh từ việc duyệt đặc tả.
- DEC-07 chỉ thực hiện sau khi test chạy và có bằng chứng. Không được điền trước kết quả.

**Kết luận rà soát:** Bộ hồ sơ đã đủ cấu trúc để trình xin ý kiến về phạm vi và nguyên tắc. Chưa đủ bằng chứng để phê duyệt môi trường, phân quyền, ánh xạ dữ liệu, triển khai kỹ thuật hoặc nghiệm thu. Trước mắt, bước khả thi là trình DEC-01 và yêu cầu đầu mối kỹ thuật cung cấp bằng chứng phục vụ DEC-02/03/05; không tự thực hiện các thay đổi bị chặn.

## 10. Cập nhật sau khảo sát chỉ đọc và chuẩn bị hồ sơ kỹ thuật (02/12/2026)

Đã kiểm tra lại nhánh review, lịch sử commit, cây thư mục và trạng thái các hồ sơ DEC. HEAD trước cập nhật: `ad5a40e8a1f86771ae3408109c82e608ecf18824`.

Đã bổ sung ba tài liệu, nhưng phạm vi của chúng cần được hiểu chính xác:

| Tài liệu | Kết quả | Giới hạn |
|---|---|---|
| `ATTP-V1-BB2.6-readonly-data-mapping-report.md` | Đã khảo sát tĩnh repository và lập mapping logic/đối chiếu các bảng được mô tả trong tài liệu security | Chưa truy vấn catalog Supabase hiện hành; chưa xác minh project liên kết; chưa phải mapping vật lý được duyệt |
| `ATTP-V1-BB2.6-technical-change-proposal-draft.md` | Đã lập dự thảo kiến trúc, gói công việc, rủi ro và cổng kiểm soát | Không phải phê duyệt DEC-04; không cho phép sửa code/API/schema/Auth/RLS/Storage |
| `ATTP-V1-BB2.6-test-execution-pack-draft.md` | Đã chuẩn hóa phiếu thực thi cho 10 ca SIM-TEST | Tất cả vẫn NOT_RUN; chưa có môi trường cô lập, manifest tệp và phê duyệt chạy test |

### 10.1. Cập nhật trạng thái từng DEC

| Mã | Trạng thái hiện tại sau rà soát | Việc tiếp theo hợp lệ |
|---|---|---|
| DEC-01 | CHỜ XEM XÉT — chưa tìm thấy quyết định/biên bản phê duyệt trong repository | Trình người có thẩm quyền xem xét phiếu DEC-01; không tự ghi nhận chấp thuận |
| DEC-02 | CHƯA ĐỦ BẰNG CHỨNG | Chỉ xác minh môi trường/project/catalog khi có cho phép rõ ràng; cần bằng chứng cô lập trước khi nạp dữ liệu hoặc chạy test |
| DEC-03 | ĐÃ CÓ MAPPING TÀI LIỆU Ở MỨC LOGIC/REPOSITORY; CHƯA CÓ MAPPING VẬT LÝ ĐƯỢC DUYỆT | Sau khi có chấp thuận khảo sát và xác định đúng project, lập mapping catalog thực tế; chưa tạo schema |
| DEC-04 | CHƯA ĐƯỢC PHÉP TRIỂN KHAI | Chỉ trình đề xuất thay đổi chi tiết sau khi đủ đầu vào và có phê duyệt riêng |
| DEC-05 | CHƯA ĐỦ BẰNG CHỨNG | Cần xác minh Auth/API/RLS/GRANT/RPC/Storage và ma trận phân công; chưa cấp quyền hoặc sửa cấu hình |
| DEC-06 | CHỜ XEM XÉT | Cần phê duyệt đúng bộ SIM-BB2.6-001, manifest/hash và quy tắc quản lý tệp trước khi nạp vào môi trường test |
| DEC-07 | CHƯA ĐỦ ĐIỀU KIỆN | Chỉ xem xét sau khi test thực tế có log, bằng chứng, hồi quy và xử lý lỗi |

### 10.2. Phạm vi đã làm và chưa làm

**Đã làm:** khảo sát tĩnh mã nguồn/tài liệu trong repository; lập mapping logic; lập dự thảo kiến trúc; chuẩn bị phiếu thực thi test; xác minh lại không có commit/biên bản phê duyệt mới trong nhánh tại thời điểm rà soát.

**Chưa làm:** không kết nối Supabase; không truy vấn catalog; không xác định project đang kết nối; không tạo hoặc xác minh môi trường test; không nạp dataset; không gọi API triển khai; không chạy test; không sửa code/API/schema/migration; không thay đổi Auth/RLS/RPC/Storage, Vercel, secrets hoặc Production.

### 10.3. Kết luận cổng tiếp theo

Bước tiếp theo **không phải tiếp tục tạo thêm tài liệu trùng lặp hoặc tự kết nối Supabase**. Điểm chặn hiện tại là quyết định DEC-01 và phạm vi cho phép khảo sát hệ thống. Hồ sơ DEC-01 hiện vẫn là dự thảo và chưa có kết quả của người có thẩm quyền. Vì vậy, dừng ở trạng thái chờ quyết định; không tự coi yêu cầu tiếp tục công việc của người dùng là thay thế quyết định phê duyệt nội bộ.
