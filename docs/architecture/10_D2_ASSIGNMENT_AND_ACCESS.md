# DocuGuard AI – Giai đoạn D2a: phân công và quyền truy cập hồ sơ

**Ngày triển khai:** 08/12/2026  
**Nhánh:** `feature/attp-audit-trail-v2`  
**Nền:** `feature/attp-audit-trail-v1`, commit D1 `2cdb52fb5b809d64f6094aa4cef8f9535e95c565`  
**Supabase DEV:** `nresxqsvdhzqoetsvhhr`  
**Trạng thái:** Đã áp dụng 06 migration lên DEV; đã kiểm tra cấu hình và chạy thử giao dịch rollback; đã có các RPC đọc phân công/nhật ký với kiểm tra quyền phía CSDL; chưa nghiệm thu JWT thực tế hai tài khoản; chưa có giao diện.

## 1. Kết luận kiểm kê

Trước D2a, DEV chưa có bảng phân công hồ sơ. Quyền đọc hồ sơ đang dựa chủ yếu vào người tạo và vai trò lãnh đạo/quản trị. Chính sách Storage cũ cho phép đọc tài liệu nếu người dùng là owner của object **hoặc** chỉ cần đường dẫn trỏ đến một dossier tồn tại; nhánh EXISTS không xác minh người đọc có quyền trên hồ sơ. Đây là lỗ hổng kiểm soát truy cập theo đối tượng (BOLA/IDOR).

DEV tại thời điểm triển khai có một hồ sơ và một tài khoản hoạt động mang cả vai trò CONG_CHUC và QUAN_TRI; chưa có tài khoản LANH_DAO hoạt động. Không có dữ liệu phân công lịch sử để chuyển đổi. D2a không tạo phân công giả và không sửa hồ sơ thật.

## 2. Cấu trúc dữ liệu mới

### 2.1. `public.attp_dossier_assignments`

Lưu trạng thái phân công hiện hành và lịch sử trạng thái:
- `dossier_id`: hồ sơ được giao.
- `assignee_user_id`: công chức nhận nhiệm vụ.
- `assignment_type`: `CHU_TRI` hoặc `PHOI_HOP`.
- `assignment_status`: `ACTIVE`, `COMPLETED`, `REVOKED`.
- `assigned_by_user_id`, `assigned_at`, `accepted_at`.
- `due_at`, `completed_at`, `revoked_at`, `note`.

Ràng buộc:
- Mỗi hồ sơ chỉ có tối đa một phân công CHU_TRI đang ACTIVE.
- Không tạo hai phân công ACTIVE cùng loại cho cùng một công chức trên cùng hồ sơ.
- Người được phân công phải là tài khoản đang hoạt động và có vai trò CONG_CHUC.
- Không tự động chuyển hồ sơ cũ thành phân công cho người tạo hồ sơ.

### 2.2. `public.attp_dossier_assignment_events`

Bảng sự kiện append-only, ghi người thao tác, thời điểm, hồ sơ, nhiệm vụ, loại phân công, người giao/người nhận, hạn xử lý, lý do và mã hành động:
- `ASSIGN`: giao việc.
- `TRANSFER`: chuyển người chủ trì.
- `ACCEPT`: công chức xác nhận nhận việc.
- `COMPLETE`: hoàn thành nhiệm vụ.
- `REVOKE`: thu hồi phân công.
- `DUE_DATE_CHANGED`: thay đổi hạn xử lý.

Không ghi nội dung hồ sơ hoặc văn bản OCR vào sự kiện. Bảng bật RLS, không cấp quyền đọc/ghi trực tiếp cho anon, authenticated hoặc service_role. UPDATE/DELETE bị trigger từ chối.

## 3. Hàm nghiệp vụ và kiểm soát quyền

Các hàm phân công được thực hiện trong giao dịch CSDL, danh tính lấy từ `auth.uid()`, không nhận actor từ trình duyệt:
- `public.assign_attp_dossier(...)`: chỉ LANH_DAO/QUAN_TRI được giao; chuyển người chủ trì sẽ thu hồi phân công cũ và tạo phân công mới trong cùng giao dịch.
- `public.accept_attp_dossier_assignment(...)`: chỉ người được giao mới xác nhận nhận việc.
- `public.complete_attp_dossier_assignment(...)`: người được giao hoặc lãnh đạo/quản trị có thể hoàn thành.
- `public.revoke_attp_dossier_assignment(...)`: chỉ lãnh đạo/quản trị, bắt buộc ghi lý do.
- `public.change_attp_assignment_due_date(...)`: chỉ lãnh đạo/quản trị, bắt buộc ghi lý do.

Các hàm kiểm tra tài khoản hoạt động và vai trò trong bảng nội bộ; hàm hỗ trợ quyền đặt trong schema `private`, SECURITY DEFINER, `search_path` rỗng, thu hồi quyền mặc định và chỉ cấp EXECUTE cần thiết cho authenticated. Không sử dụng user_metadata làm căn cứ phân quyền.

### Ma trận quyền hồ sơ V1 sau D2a

| Chủ thể | Đọc hồ sơ/tài liệu | Sửa hồ sơ/tài liệu | Phân công |
|---|---|---|---|
| Người tạo hồ sơ, tài khoản còn hoạt động | Có | Có | Không |
| Công chức được giao ACTIVE | Có | Có | Không |
| Công chức có phân công COMPLETED | Có để tra cứu | Không theo quyền phân công | Không |
| Công chức bị thu hồi phân công | Không còn quyền do phân công | Không | Không |
| Lãnh đạo | Có | Không mặc định sửa dữ liệu nghiệp vụ | Có |
| Quản trị viên | Có | Có | Có |
| Tài khoản không hoạt động/không có vai trò hợp lệ | Không | Không | Không |

Lưu ý: người tạo hồ sơ vẫn giữ quyền theo quy tắc V1 hiện tại. Đây là chính sách chuyển tiếp để không khóa hồ sơ đã tạo trước khi có phân công. Cần xem xét thay đổi chính sách này sau khi nghiệp vụ phê duyệt mô hình bàn giao hồ sơ chính thức.

## 4. Khắc phục quyền Storage

Đã thay chính sách đọc/ghi của bucket `attp-dossiers-private`:
- Đọc: phải thuộc đúng bucket, đường dẫn bắt đầu bằng UUID hồ sơ hợp lệ và người dùng phải có quyền đọc hồ sơ theo hàm `private.can_access_attp_dossier`.
- Tải lên: cùng điều kiện đường dẫn và phải có quyền sửa hồ sơ theo `private.can_edit_attp_dossier`.
- Không còn coi `owner_id` của object là căn cứ độc lập để đọc tài liệu khi người dùng không có quyền trên hồ sơ.

Giới hạn: chưa kiểm thử HTTP Storage API thực tế với hai JWT khác nhau; hiện mới xác minh định nghĩa policy và hàm phân quyền trong DB. Cần kiểm thử upload/download, signed URL, object path sai định dạng và truy cập chéo.

## 5. Nhật ký D1 được mở rộng

Đã gắn trigger audit D1 vào hai bảng mới:
- `attp_dossier_assignments`
- `attp_dossier_assignment_events`

Như vậy thay đổi trạng thái phân công và lịch sử sự kiện đều có thêm dấu vết trong `attp_audit_events`. Bảng audit chỉ ghi tên trường thay đổi và metadata kỹ thuật, không ghi giá trị trước/sau.

## 6. API đọc nhật ký và phân công

Đã bổ sung các RPC chỉ cho authenticated:
- `get_attp_dossier_audit_timeline(dossier_id, before, limit)`: phân trang tối đa 100 sự kiện, kiểm tra `private.can_access_attp_dossier`; chỉ trả actor, vai trò tại thời điểm ghi, loại sự kiện, đối tượng, thao tác và tên trường thay đổi. Không trả nội dung OCR, giá trị trước/sau hoặc metadata tự do.
- `get_attp_dossier_assignments(dossier_id)`: trả trạng thái phân công cùng tên người được giao/người giao.
- `get_attp_dossier_assignment_events(dossier_id)`: trả lịch sử giao/nhận/chuyển/thu hồi/hoàn thành/đổi hạn, có tên người liên quan và lý do.

Các hàm SECURITY DEFINER đặt `search_path` rỗng, kiểm tra `auth.uid()` và quyền trên dossier trước khi truy vấn. Bảng `attp_audit_events` vẫn không được cấp SELECT trực tiếp cho browser. Đây là RPC ở lớp CSDL, chưa phải API Express route và chưa có UI gọi các RPC.

## 7. Migration đã áp dụng

| Version | Tên | Nội dung |
|---|---|---|
| `20261208030032` | `attp_assignment_and_dossier_access_v1` | Tạo bảng phân công/sự kiện, hàm quyền, RPC, thay policy hồ sơ/tài liệu/Storage, trigger audit và append-only |
| `20261208030101` | `attp_assignment_history_corrections_v1` | Giữ quyền đọc tra cứu cho người đã hoàn thành phân công; chuẩn hóa sự kiện chuyển giao; bổ sung RPC đổi hạn có lý do |
| `20261208030245` | `attp_audit_timeline_read_api_v1` | RPC đọc dòng thời gian audit, trạng thái phân công và lịch sử phân công có kiểm tra quyền dossier |
| `20261208030345` | `attp_assignment_policy_performance_v1` | Bổ sung chỉ mục FK assignment event và tối ưu auth.uid() trong policy INSERT tài liệu |
| `20261208030415` | `attp_rpc_security_definer_private_schema_v1` | Chuyển 8 hàm SECURITY DEFINER vào schema private; public RPC chỉ còn wrapper SECURITY INVOKER |
| `20261208030415` | `attp_rpc_security_definer_private_schema_v1` | Chuyển 8 hàm SECURITY DEFINER vào schema private; public RPC chỉ còn wrapper SECURITY INVOKER |

Hai file migration được lưu cùng version trong `supabase/migrations/`. Không chạy lại thủ công trên DEV hoặc Production.

## 8. Kiểm thử và Advisor đã thực hiện

- Xác minh hai bảng phân công bật RLS.
- Xác minh anon/authenticated/service_role không có quyền SELECT trực tiếp vào hai bảng phân công; bảng audit D1 vẫn chỉ service_role có SELECT.
- Xác minh hàm hỗ trợ quyền không cho anon EXECUTE; authenticated có EXECUTE cần thiết.
- Xác minh policy SELECT/UPDATE hồ sơ, SELECT/INSERT/UPDATE tài liệu và SELECT/INSERT Storage dùng hàm kiểm tra quyền theo hồ sơ.
- Chạy giao dịch thử có rollback bằng JWT context mô phỏng của tài khoản DEV hiện có: tạo PHOI_HOP, nhận việc, đổi hạn có lý do, hoàn thành; kiểm tra đủ bốn sự kiện. Giao dịch rollback thành công.
- Sau rollback: 0 assignment, 0 assignment event và 0 audit event được giữ lại.

**Giới hạn quan trọng:** đây là thử nghiệm trong SQL Editor với JWT claims được mô phỏng, không phải kiểm thử HTTP bằng JWT đã ký. Vì DEV chỉ có một tài khoản hoạt động và không có lãnh đạo độc lập, chưa thể chứng minh phân công thật giữa hai người, chuyển giao, thu hồi và truy cập chéo. Không tuyên bố đã nghiệm thu bảo mật runtime.

## 9. Việc còn thiếu trong D2

D2a mới hoàn thành nền dữ liệu và phân quyền. Các phần sau chưa triển khai:
1. API phía máy chủ để đọc danh sách phân công, gọi RPC có xác thực và trả dữ liệu đã lọc.
2. Giao diện tiếng Việt cho lãnh đạo giao việc, công chức nhận việc, theo dõi hạn, hoàn thành và xem lịch sử.
3. Bảng lưu lượt OCR, kết quả từng trang, phương thức text-layer/OCR, chất lượng, xác nhận/chỉnh sửa, tái xử lý và actor.
4. Liên kết khóa ngoại/quan hệ nghiệp vụ giữa `attp_dossiers` với `cases`, `case_versions`, `assessment_runs`; không suy đoán quan hệ từ mã hoặc thời gian.
5. API đọc `attp_audit_events` theo dossier, xác minh quyền ở máy chủ; không cấp SELECT trực tiếp cho browser.
6. Màn hình dòng thời gian hồ sơ, bộ lọc, phân trang và xuất nhật ký.
7. Kiểm thử runtime bằng hai tài khoản thật: người không được giao, người được giao, người bị thu hồi, lãnh đạo, quản trị; kiểm thử Storage và API truy cập chéo.
8. Quy chế thời hạn lưu, sao lưu, xuất và đối soát nhật ký.

## 10. Phạm vi an toàn

- Chỉ áp dụng Supabase DEV.
- Không tạo dữ liệu phân công giả hoặc sửa hồ sơ nghiệp vụ hiện có.
- Không merge PR, không deploy Vercel, không thay đổi Production.
- Không xem nhánh này là nhánh migration chuẩn cuối cùng cho Production trước khi đối chiếu archive 47 migration gốc.
