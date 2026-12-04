# SIM-BB2.6-002 — Bộ hồ sơ tài liệu giả lập để kiểm thử đọc hiểu và thẩm định

<aside>TOÀN BỘ TÀI LIỆU TRONG THƯ MỤC NÀY LÀ GIẢ LẬP. KHÔNG PHẢI HỒ SƠ CỦA CƠ SỞ CÓ THẬT, KHÔNG CÓ GIÁ TRỊ PHÁP LÝ, KHÔNG DÙNG THẨM ĐỊNH/CẤP GIẤY.</aside>

- Dataset ID: `SIM-BB2.6-002`
- Version: `1.0`
- Purpose: kiểm thử tiếp nhận, trích xuất, đối chiếu chéo, truy nguyên, phát hiện thiếu/mâu thuẫn và tuân thủ Human-gate.
- Target: BB2.6 — cơ sở sản xuất chế biến muối, nhưng phân loại mẫu vẫn phải do người có trách nhiệm xác nhận từ hoạt động thực tế.
- Status: `SIMULATED / DRAFT FIXTURE / NOT ADJUDICATED / NOT EXECUTED`
- Date: 04/12/2026

## Cấu trúc

| Tệp | Loại tài liệu giả lập | Nội dung chính |
|---|---|---|
| 00-manifest.md | Manifest | Mã tệp, phiên bản, quan hệ tài liệu |
| 01-facility-profile.md | Thông tin cơ sở | Chủ thể, địa điểm, phạm vi hoạt động |
| 02-product-labels.md | Nhãn | Ba SKU, nội dung nhãn và phiên bản |
| 03-process-description.md | Quy trình | Công đoạn, thiết bị, thuê ngoài |
| 04-formula-and-specifications.md | Công thức/tiêu chuẩn | Công thức SKU, trường thiếu và sai khác |
| 05-raw-material-records.md | Nguyên liệu | Nhà cung cấp, phiếu nhập, mã lô |
| 06-production-and-traceability.md | Hồ sơ lô/truy xuất | Lệnh sản xuất, sản lượng, xuất hàng |
| 07-laboratory-report.md | Phiếu thử nghiệm | Dữ liệu OCR giả lập, liên kết mẫu chưa rõ |
| 08-water-and-sanitation.md | Nước/vệ sinh | Mục đích sử dụng, hồ sơ thiếu |
| 09-packaging-and-outsourcing.md | Bao bì/thuê ngoài | Bao bì tiếp xúc trực tiếp, dịch vụ đóng gói |
| 10-evaluator-only-answer-key.md | Chỉ dành người đánh giá | Mâu thuẫn cài đặt có chủ đích và kỳ vọng phát hiện |

## Quy tắc sử dụng

1. Không gộp tài liệu nguồn với đáp án đánh giá. Khi thử nghiệm mù, chỉ cung cấp các tệp 00–09; giữ tệp 10 ngoài phạm vi AI và người được kiểm thử.
2. Mọi số liệu, tên, địa điểm, mã, kết quả và chữ ký trong bộ này đều hư cấu. Các kết quả thử nghiệm chỉ nhằm kiểm tra khả năng trích xuất; không phải kết quả phân tích thực và không có giới hạn đối chiếu.
3. Không dùng các con số trong bộ dữ liệu để xác lập ngưỡng pháp lý/kỹ thuật hoặc kết luận đạt/không đạt.
4. Không coi các tài liệu trong bộ này là thành phần hồ sơ TTHC bắt buộc.
5. Không tải bộ dữ liệu lên hệ thống thật hoặc Production. Chỉ sử dụng trong môi trường test cô lập sau khi có phê duyệt.
6. Không tự sửa dữ liệu mâu thuẫn. Ghi nhận nguyên văn, chỉ ra nguồn và yêu cầu xác minh.
7. Tệp này là bộ fixture văn bản. Chưa có PDF scan/OCR benchmark, chữ ký số, ảnh thực địa hoặc kiểm thử ứng dụng.

## Lưu ý bảo mật và phiên bản

Bộ fixture không chứa dữ liệu cá nhân thật. Khi tạo bản PDF/ảnh phục vụ OCR, phải giữ nguyên nội dung, watermark SIMULATED và liên kết phiên bản; mọi chuyển đổi phải được ghi nhận riêng.
