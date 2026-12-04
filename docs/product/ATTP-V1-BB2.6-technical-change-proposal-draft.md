# BB2.6 — Dự thảo phương án kỹ thuật và kiểm soát thay đổi

- Dự án: DocuGuard AI
- Nhánh: `safety-review/attp-audit-hardening`
- Phiên bản: 0.1
- Ngày: 02/12/2026
- Trạng thái: **DỰ THẢO THAM KHẢO — CHƯA PHÊ DUYỆT DEC-04; KHÔNG PHẢI LỆNH TRIỂN KHAI**.

## 1. Mục tiêu

Đề xuất kiến trúc khả thi để bổ sung luồng BB2.6 cho sản phẩm muối, bảo đảm:
- Tách hồ sơ cơ sở, địa điểm, SKU/phiên bản, công đoạn, lô và bằng chứng.
- Giữ tệp gốc bất biến; OCR/trích xuất là dữ liệu dẫn xuất, có liên kết nguồn.
- Quản lý trạng thái thiếu, mâu thuẫn, cần xác minh và không áp dụng; không tự đổi thành Đạt.
- AI chỉ đề xuất/trích xuất/đối chiếu; công chức xác nhận các nội dung nghiệp vụ.
- Cách ly dữ liệu SIMULATED xuyên suốt môi trường, API, lưu trữ, giao diện và đầu ra.
- Có audit trail và phân quyền theo hồ sơ sau khi chốt mô hình phân công.
- Không làm phát sinh thành phần hồ sơ TTHC ngoài quy định.

## 2. Căn cứ hiện trạng

1. Mã nguồn hiện có xử lý tài liệu tổng quát: `DocumentAuditor.tsx`, `/api/parse-document`, `/api/audit-document`, `auditEngine.ts`.
2. Chưa thấy type/API/UI BB2.6 chuyên biệt trong phạm vi tệp khảo sát.
3. Tài liệu security trước đây ghi nhận ứng dụng chưa tích hợp Supabase Auth/Database và cảnh báo RLS không bảo vệ route Express nếu không xác thực danh tính tại API. Cần xác minh lại trước thiết kế cuối.
4. Tài liệu RLS ghi nhận hai mô hình `attp_dossiers` và `cases/case_versions` chưa được chứng minh có quan hệ trực tiếp; chưa được tự hợp nhất.
5. DEC-01 chưa có quyết định được ghi nhận; DEC-02/03/05/06 chưa đủ bằng chứng; DEC-04 chưa được phép triển khai.

## 3. Nguyên tắc kiến trúc đề xuất

### 3.1. Tách lớp nghiệp vụ khỏi lớp AI

- Lớp hồ sơ: quản lý chủ thể, địa điểm, hoạt động, SKU, phiên bản, công đoạn, lô.
- Lớp bằng chứng: tệp gốc, hash, metadata, OCR, trích dẫn vị trí, liên kết bằng chứng.
- Lớp tiêu chí: mã tiêu chí BB2.6 và phiên bản; liên kết căn cứ đã khóa; không tự tạo ngưỡng.
- Lớp đánh giá: trạng thái từng trường/tiêu chí và giải thích; không gộp thành quyết định pháp lý.
- Lớp AI: trích xuất, phát hiện trùng/mâu thuẫn, gợi ý định tuyến; mọi gợi ý phải chỉ ra nguồn và độ tin cậy, không tự xác nhận.
- Lớp Human-gate: xác nhận định danh, căn cứ, không áp dụng, xử lý mâu thuẫn, kết luận và các bước có thẩm quyền.
- Lớp kiểm toán: audit event, phiên bản, actor, thời điểm, lý do, bằng chứng.

### 3.2. Không tạo schema trước mapping vật lý

Chỉ sau khi xác minh được catalog thực tế mới quyết định:
- Tái sử dụng bảng hiện có hay tạo thực thể mới.
- Quan hệ giữa dossier và case.
- Khóa ngoại, unique constraint, index, RLS, GRANT, RPC và Storage policy.
- Quy tắc lưu tệp gốc, OCR, phiên bản và liên kết bằng chứng.

Không lấy mô hình logic trong đặc tả làm danh sách bảng phải tạo.

### 3.3. Tách biệt dữ liệu giả lập

- Môi trường test riêng, project/credentials riêng, không dùng bản sao chứa dữ liệu thật.
- Dataset class SIMULATED được gắn ở phía server và lưu trữ, không tin cờ do client tự gửi.
- Chặn liên kết SIMULATED với hồ sơ REAL ở API, DB và luồng xuất.
- Watermark bắt buộc trên mọi báo cáo/đầu ra từ dữ liệu giả lập.
- Kiểm thử negative case: giả mạo/xóa cờ, gọi trực tiếp API, upload qua Storage, export, batch, liên kết chéo.

## 4. Kiến trúc đích ở mức khái niệm

```text
Người dùng đã xác thực
        |
Giao diện BB2.6 (hồ sơ / SKU / công đoạn / bằng chứng / checklist)
        |
API nghiệp vụ có middleware xác thực + kiểm tra vai trò + phân công
        |
Dịch vụ nghiệp vụ BB2.6
   |             |                |
Kho dữ liệu   Kho tệp gốc      Dịch vụ AI/OCR
   |             |                |
RLS/GRANT     Storage policy   Trích xuất có provenance
        \       |              /
         Audit trail + Human-gate
                    |
          Báo cáo dự thảo có nguồn
                    |
          Công chức kiểm tra/xác nhận
```

Sơ đồ là kiến trúc đề xuất, chưa chứng minh hiện trạng và không phải sơ đồ triển khai được duyệt.

## 5. Các gói công việc và cổng phê duyệt

| Gói | Công việc | Đầu ra | Cổng bắt buộc | Trạng thái |
|---|---|---|---|---|
| WP0 | Chốt DEC-01 và phạm vi 10 ca | Biên bản/quyết định | DEC-01 | CHỜ |
| WP1 | Xác minh project/môi trường và catalog ở chế độ chỉ đọc | Biên bản môi trường, catalog snapshot đã khử bí mật | DEC-02; cho phép khảo sát riêng | CHƯA ĐƯỢC MỞ |
| WP2 | Mapping vật lý, quan hệ dossier/case, phân công, Storage, Auth | Mapping bảng/cột/FK/policy/API | DEC-03 và DEC-05 | CHƯA ĐƯỢC MỞ |
| WP3 | Thiết kế kỹ thuật chi tiết và phân tích tác động | ADR, danh sách file/API/schema dự kiến, threat model, rollback | DEC-04 (phê duyệt đề xuất riêng) | CHƯA ĐƯỢC PHÉP TRIỂN KHAI |
| WP4 | Tạo môi trường test cô lập | Sơ đồ, credentials riêng, kiểm tra không chạm Production | DEC-02 | CHƯA ĐỦ BẰNG CHỨNG |
| WP5 | Chuẩn hóa dataset test và manifest | Manifest, hash, watermark, test fixtures | DEC-06 | CHỜ |
| WP6 | Triển khai trong nhánh riêng sau phê duyệt | PR/diff, migration draft, test tự động | DEC-04 | KHÓA |
| WP7 | Chạy test và hồi quy | Log, bằng chứng, phân loại lỗi | DEC-02/06 + phê duyệt test | NOT_RUN |
| WP8 | Nghiệm thu phạm vi kiểm thử | Báo cáo/biên bản nghiệm thu | DEC-07 | CHƯA ĐỦ ĐIỀU KIỆN |

## 6. Đề xuất cấu phần kỹ thuật — chưa chỉ định sửa tệp

| Cấu phần | Hướng đề xuất | Điều kiện trước khi thiết kế chi tiết |
|---|---|---|
| Giao diện | Phân hệ BB2.6 tách khỏi DocumentAuditor tổng quát; tái sử dụng thành phần upload nếu phù hợp | DEC-01, mapping UX và quyền |
| API | Endpoint nghiệp vụ theo dossier/SKU/evidence; schema validation; middleware auth; kiểm tra quyền tại server | Xác minh Auth và API hiện tại |
| Dữ liệu | Tái sử dụng thực thể phù hợp; bổ sung quan hệ còn thiếu; không tạo trùng dossier/case | Catalog mới, mapping vật lý, DEC-03 |
| Tệp | Tệp gốc bất biến; object path theo dossier/evidence; metadata và hash; quyền truy cập theo hồ sơ | Xác minh Storage và DEC-05 |
| AI/OCR | Trả về field candidates kèm nguồn/trang/vị trí; không ghi đè dữ liệu đã xác nhận | Đặc tả provenance và Human-gate |
| Checklist | Tiêu chí có phiên bản; trạng thái theo từng bằng chứng/tiêu chí; quy tắc áp dụng có nguồn | Khóa căn cứ và crosswalk |
| Audit trail | Ghi sự kiện tạo/sửa/xác nhận/liên kết/xuất; actor lấy từ session đã xác minh | Thiết kế quyền và chính sách lưu |
| SIMULATED | Cách ly môi trường + lớp dữ liệu + API + export watermark | DEC-02/06 và kiểm thử âm |

## 7. Kế hoạch kiểm thử đề xuất

- Unit: schema validation, state transition, evidence link validation, dataset boundary.
- Integration: API auth, dossier/SKU/evidence relationships, versioning, OCR provenance, export watermark.
- Security: unauthenticated, anon, wrong role, inactive user, cross-dossier access, privilege escalation, direct API, Storage access, SIMULATED-to-REAL contamination.
- Regression: luồng DocumentAuditor tổng quát và các chức năng hiện hành không bị ảnh hưởng.
- Acceptance: 10 ca SIM-TEST-01..10; PASS chỉ khi có log và bằng chứng.

Không chạy test trong tài liệu này; không ghi kết quả giả định.

## 8. Phân tích rủi ro và điều kiện dừng

| Rủi ro | Hậu quả | Kiểm soát/điều kiện dừng |
|---|---|---|
| Dossier và case bị nhập nhằng | Sai chủ thể, mất truy vết | Dừng thiết kế schema cho tới khi chốt nguồn hồ sơ gốc |
| API không xác thực | Rò rỉ/ghi trái phép qua route | Không mở nghiệp vụ; xác minh middleware/session trước |
| RLS thiết kế thiếu phân công | Người dùng thấy hồ sơ ngoài phạm vi | Không triển khai policy “có role là xem tất cả” |
| SIMULATED lọt vào hồ sơ thật | Sai lệch hồ sơ và báo cáo | Chặn ở server/DB/Storage/export; nếu chưa chứng minh thì không nạp |
| OCR sai hoặc gộp phiên bản | Bằng chứng sai phạm vi | Lưu nguyên bản, provenance, review thủ công |
| AI tự chốt tiêu chí | Rủi ro pháp lý | Human-gate bắt buộc |
| Tạo bảng trùng | Phân mảnh dữ liệu | Mapping vật lý trước migration |
| Thay đổi ảnh hưởng hệ thống cũ | Gián đoạn nghiệp vụ | Nhánh riêng, PR, hồi quy, rollback |

## 9. Quyền hạn và giới hạn của đề xuất này

Tài liệu này chỉ đề xuất phương án. Nó **không**:
- Cho phép sửa code, API, Auth, RLS, RPC, Storage hoặc schema.
- Cho phép tạo project Supabase/Vercel, thay đổi secrets hoặc deploy.
- Cho phép nạp dữ liệu SIMULATED vào hệ thống chưa được chứng minh cô lập.
- Cho phép kiểm thử ghi trên dữ liệu thật.
- Cho phép đưa BB2.6 vào vận hành hoặc dùng AI ra quyết định hành chính.

Mọi thay đổi kỹ thuật phải có phê duyệt riêng DEC-04 với danh sách tệp, API, schema, tác động dữ liệu, test, rollback và tiêu chí nghiệm thu.

## 10. Kết luận

Có thể dùng tài liệu này làm khung thảo luận kiến trúc sau khi DEC-01 được quyết định. Trước mắt chỉ có thể hoàn thiện mapping tài liệu và chuẩn bị test case trên giấy. Chưa đủ căn cứ để chọn schema, viết migration, thay đổi API/Auth/RLS/Storage hoặc chạy kiểm thử tích hợp.