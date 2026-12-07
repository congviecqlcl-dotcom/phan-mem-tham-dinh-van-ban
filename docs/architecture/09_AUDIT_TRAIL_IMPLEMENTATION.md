# DocuGuard AI – Nhật ký kiểm soát ATTP (Giai đoạn D)

**Phiên bản:** D1 – bản triển khai thử nghiệm trên nhánh riêng  
**Ngày:** 07/12/2026  
**Nhánh:** `feature/attp-audit-trail-v1`  
**Trạng thái:** D1 đã áp dụng trên Supabase DEV và đã kiểm tra cấu hình tĩnh; chưa nghiệm thu runtime đầy đủ/Production.

## 1. Kết luận kiểm kê

Schema DEV trước khi triển khai có bảng `public.audit_events` với 10 bản ghi thử nghiệm. Bảng này không có `actor_user_id`, không có cơ chế tự động ghi sự kiện cho các bảng hồ sơ ATTP và không có chính sách ghi nghiệp vụ từ ứng dụng. Ngoài ra đã có các bảng chuyên biệt `finding_support_link_review_events` và `storage_factor_review_transition_log`, nhưng chúng chưa tạo thành một dòng thời gian thống nhất của hồ sơ.

Mã nguồn ứng dụng chưa có lời gọi ghi `audit_events` trong các luồng hồ sơ/OCR/thẩm định đã kiểm tra.

Vì vậy, bảng `audit_events` hiện hữu được giữ nguyên, không đổi cấu trúc và không tái sử dụng cho nhật ký ATTP mới.

## 2. Phần đã triển khai trong nhánh D1

Migration `supabase/migrations/20261207100701_attp_audit_trail_v1.sql` tạo bảng `public.attp_audit_events` và trigger ghi sự kiện cho các bảng hiện có:

- Hồ sơ: `attp_dossiers`.
- Tài liệu: `attp_dossier_documents`.
- Checklist: `attp_dossier_checklist_items`.
- Liên kết tài liệu/checklist: `attp_dossier_document_links`.
- Phiên bản và lượt đánh giá: `cases`, `case_versions`, `assessment_runs`, `assessment_rule_runs`.
- Phát hiện và chứng cứ: `findings`, `evidence_items`, `finding_support_links`.
- Sự kiện rà soát con người hiện có: `finding_support_link_review_events`, `storage_factor_review_transition_log`.

Trigger ghi INSERT/UPDATE/DELETE, danh tính lấy từ `auth.uid()`, vai trò chụp tại thời điểm ghi, bảng/đối tượng, mã hồ sơ khi cột hiện hữu cho phép xác định, thao tác, tên các trường thay đổi và thời điểm.

**Không ghi** nội dung tài liệu, văn bản OCR, Base64, token, khóa bí mật hoặc giá trị trước/sau. Mục đích là có dấu vết ai đã tác động, tác động lên đối tượng nào, thao tác gì và trường nào thay đổi, tránh nhân bản dữ liệu hồ sơ nhạy cảm vào nhật ký.

## 3. Kiểm soát bảo mật

- Bảng nhật ký bật RLS.
- Thu hồi quyền trực tiếp của `PUBLIC`, `anon`, `authenticated`.
- Chỉ cấp quyền SELECT cho `service_role` để máy chủ tin cậy có thể đọc; không cấp quyền ghi trực tiếp.
- Hàm trigger ghi nhật ký đặt trong schema `private`, `SECURITY DEFINER` chỉ dùng cho trigger, `search_path` rỗng và tham chiếu schema đầy đủ.
- Thu hồi EXECUTE của hàm trigger khỏi các vai trò ứng dụng.
- Trigger riêng từ chối UPDATE/DELETE trên nhật ký.
- Không cấp quyền TRUNCATE cho vai trò ứng dụng.

Cơ chế này là **append-only đối với các vai trò ứng dụng**, không phải kho lưu trữ chống giả mạo tuyệt đối trước chủ sở hữu cơ sở dữ liệu hoặc quản trị viên đặc quyền. Nếu cần mức chứng cứ chống can thiệp cao hơn, phải bổ sung xuất nhật ký sang kho độc lập/WORM, ký số hoặc chuỗi hash có kiểm chứng và quy trình đối soát.

## 4. Giới hạn còn lại – không được hiểu nhầm là đã hoàn tất toàn bộ D

1. Bảng phân công `attp_dossier_assignments` và lịch sử phân công chưa được tạo; migration này chưa ghi được sự kiện phân công/chuyển giao/thu hồi.
2. Các bảng lưu từng lượt OCR, kết quả từng trang, nội dung xác nhận và lịch sử tái xử lý chưa được triển khai; do đó chưa có sự kiện OCR đầy đủ.
3. Các bảng `cases`/đánh giá hiện chưa được liên kết chắc chắn với `attp_dossiers`; sự kiện đánh giá có thể có `dossier_id = NULL`. Không được suy diễn quan hệ hồ sơ từ tên hoặc thời gian.
4. Các thao tác nghiệp vụ thực hiện ngoài các bảng có trigger, ví dụ gọi Gemini nhưng không ghi kết quả vào bảng, chưa được ghi nhận bởi migration này.
5. Sự kiện thực hiện bằng service role không có JWT người dùng sẽ có `actor_user_id = NULL` và `actor_source = SERVICE_OR_SYSTEM`. Không được gán người thực hiện bằng cách tin dữ liệu do trình duyệt gửi.
6. Chưa có API đọc dòng thời gian nhật ký cho lãnh đạo/công chức; chưa có bộ lọc theo quyền hồ sơ.
7. Chưa có kiểm thử runtime hai tài khoản, kiểm thử rollback, kiểm thử truy cập chéo và kiểm thử tính append-only trên DEV.

## 5. Việc phải hoàn thành ở D2

- Khi tạo bảng phân công, bổ sung trigger ghi sự kiện giao việc, nhận việc, chuyển giao, thu hồi, hoàn thành và thay đổi hạn xử lý.
- Khi triển khai OCR theo trang, ghi sự kiện bắt đầu/kết thúc/lỗi, phiên bản bộ OCR, số trang, phương thức trích xuất, trang cần kiểm tra, xác nhận/sửa nội dung và người xác nhận. Không đưa toàn bộ nội dung OCR vào audit log.
- Khi tích hợp assessment orchestration, ghi sự kiện tạo phiên bản hồ sơ, tạo lượt thẩm định, chạy quy tắc/AI, phát hiện, liên kết chứng cứ, công chức xác nhận/sửa/bác bỏ và lãnh đạo xem xét.
- Tạo API truy vấn audit timeline, luôn lọc theo quyền truy cập hồ sơ; không expose bảng nhật ký trực tiếp cho browser.
- Thêm request/correlation ID do máy chủ tạo, cùng mã phiên xử lý; không dùng ID do client tự khai làm bằng chứng danh tính.
- Có kiểm soát thời hạn lưu, sao lưu, xuất và đối soát nhật ký theo chính sách được phê duyệt.
- Kiểm thử actor attribution cho cả JWT người dùng và tác vụ hệ thống; không chấp nhận sự kiện quan trọng bị ghi nhận vô danh mà không có lý do.

## 6. Kịch bản nghiệm thu D1

| Mã | Thử nghiệm | Kết quả bắt buộc |
|---|---|---|
| D01 | INSERT hồ sơ | Có một sự kiện INSERT, actor khớp auth.uid() |
| D02 | UPDATE hồ sơ | Có sự kiện UPDATE và chỉ tên trường thay đổi |
| D03 | DELETE/gỡ tài liệu | Có sự kiện DELETE nếu thao tác là DELETE; gỡ mềm là UPDATE |
| D04 | Liên kết tài liệu/checklist | Có sự kiện và entity key phân biệt được cặp liên kết |
| D05 | Công chức không có quyền đọc nhật ký | Không đọc được bảng nhật ký |
| D06 | authenticated thử INSERT/UPDATE/DELETE | Bị từ chối |
| D07 | service_role thử UPDATE/DELETE | Bị trigger từ chối |
| D08 | Kiểm tra nội dung metadata | Không chứa extracted_text, Base64, token hoặc dữ liệu hồ sơ |
| D09 | Thao tác hệ thống không có JWT | Actor null và source SERVICE_OR_SYSTEM; không giả mạo người dùng |
| D10 | Ghi lỗi trong trigger | Giao dịch nghiệp vụ phải rollback; không âm thầm mất audit event |

## 7. Trạng thái triển khai

- Đã tạo nhánh riêng `feature/attp-audit-trail-v1` từ `feature/pdf-photo-ocr-hybrid`.
- Đã áp dụng migration `attp_audit_trail_v1` (version `20261207100701`) lên Supabase DEV.
- Sau khi kiểm tra quyền mặc định, phát hiện `service_role` vẫn có quyền ghi do default privileges; đã khắc phục bằng migration `attp_audit_trail_service_role_read_only` (version `20261207100725`).
- Đã xác minh bảng bật RLS, chỉ `service_role` có SELECT trong các vai trò ứng dụng được kiểm tra; không cấp quyền trực tiếp cho `anon`/`authenticated`.
- Đã xác minh trigger được gắn vào 13 bảng hiện hữu trong phạm vi migration.
- Đã chạy phép thử giao dịch có rollback: INSERT checklist tạo event với actor_user_id/role lấy từ JWT context; UPDATE audit event bị trigger từ chối; dữ liệu thử không được giữ lại.
- Có script kiểm thử lặp lại tại `docs/database/attp_audit_trail_v1_verify.sql`.
- Chưa có kiểm thử runtime bằng JWT của công chức/lãnh đạo; chưa có API đọc timeline; chưa có actor attribution cho các tác vụ service-role không truyền danh tính tin cậy.
- Chưa merge PR; chưa deploy Vercel; chưa thay đổi Production.
- Nhánh OCR hiện chưa mang toàn bộ 47 migration gốc; cần đối chiếu với nhánh archive và hợp nhất lịch sử migration trước khi xem đây là nhánh triển khai schema chuẩn.

