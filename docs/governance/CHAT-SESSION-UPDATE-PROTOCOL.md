# QUY TRÌNH BÀN GIAO VÀ CẬP NHẬT PHIÊN CHAT

## Bắt đầu phiên mới
1. Đọc MASTER-PROJECT-RECORD.md, DOCUGUARD-MASTER-MEMORY.md, PROJECT-LEDGER.md, CHANGELOG.md và register liên quan.
2. Kiểm tra GitHub branch/HEAD/PR/commit/CI; kiểm tra Vercel Preview/Supabase khi nhiệm vụ yêu cầu.
3. Đối chiếu tài liệu với code/runtime; không coi đặc tả là triển khai.
4. Xác định việc đang làm, việc hoàn thành, việc tồn đọng và HUMAN-GATE.
5. Không hỏi lại thông tin đã có bằng chứng; không làm lại việc đã xong.

## Trong phiên
- Ghi quyết định ngay khi người dùng chấp thuận.
- Phân biệt đề xuất, chấp thuận, đặc tả, lập trình, kiểm thử, nghiệm chứng, phê duyệt.
- Mọi kết luận kỹ thuật phải có file/commit/PR/test run.
- Nếu bộ nhớ mâu thuẫn repository, xác minh nguồn mới hơn và ghi changelog hiệu chỉnh.
- Không tự ý merge main, Production, sửa DB/RLS/quyền/secrets hoặc chạy SQL có tác động.

## Kết thúc phiên
Cập nhật theo thứ tự:
1. Tài liệu chuyên môn/đặc tả/test report.
2. PROJECT-LEDGER.md.
3. DOCUGUARD-MASTER-MEMORY.md nếu thay đổi mục tiêu/phạm vi/kiến trúc/quyết định.
4. CHANGELOG.md ghi file, commit, test, kết quả.
5. MASTER-PROJECT-RECORD.md cập nhật liên kết/bước tiếp theo khi cần.
6. Fetch lại file đã cập nhật để xác minh.

## Mẫu nhật ký phiên
Ngày/giờ; tên phiên; mục tiêu; branch và HEAD trước; việc làm; file thay đổi; commit; CI/test; Preview/runtime; quyết định người dùng; vấn đề còn mở; rủi ro/HUMAN-GATE; việc tiếp theo; bằng chứng/URL.

## Khi không truy xuất được nguồn
Ghi rõ nguồn nào không truy cập được, nội dung nào thiếu. Không dựng transcript từ trí nhớ. Bản tóm tắt chỉ là chỉ dẫn tìm nguồn. Tiếp tục phần việc không phụ thuộc nhưng không đóng các mục thiếu bằng chứng.
