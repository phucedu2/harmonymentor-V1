# Phân tích góp ý thầy (buổi xem demo, gửi 02/12/2026)

Nguồn: 3 bản gỡ băng tự động trong cùng thư mục (`go-bang-phan1.md`, `go-bang-phan2.md`, `go-bang-gop-y-admin.md`).
Gỡ băng bằng Whisper large-v3-turbo nên có chữ sai (ví dụ "chân kinh" = chunking, "quy lệnh" = Qdrant, "byline" = pipeline).

Thứ tự 3 file: `phan1` (14 phút) là đầu buổi (trang chủ → Học → nhãn nội bộ → chatbot); `phan2` (14 phút) nối tiếp
(thẻ ôn → Luyện tập → micro → Quiz kỹ năng → Tiến độ → Sáng tác); `gop-y-admin` (10 phút) là phần Admin + việc nhóm.
Hai đoạn im (phan2 07:17–08:02 và 11:08–12:29) là lúc phát nhạc, không có lời.

Đối chiếu code: nhánh `phuc-music` tại `4fef34f`.

## A. Phần người học (ưu tiên)

| # | Góp ý (trích, mốc) | Trang | Hiện trạng code | Loại | Mức |
|---|---|---|---|---|---|
| U1 | "Những cái câu này ở trên UI mình cần bỏ đi… ADR-006… curriculum_specs… interval naming… comment AI trên UI thì bỏ hết, để comment trong code thôi" (phan1 07:08–08:41) | Admin › Bài học › Câu hỏi (thầy xem lúc hỏi đổi câu) | `ExercisesPanel.tsx:124` in "đổi câu qua curriculum_specs… (ADR-006)"; `lesson_admin.py:45` trả lỗi cùng chữ; nhiều chỗ in mã kỹ năng thô (`interval_naming`), mã câu, `skill_id` ở Admin và Thống kê | Lỗi | Cao, dễ |
| U2 | "Toàn bộ câu này là cố định hết… admin có đổi được không?… muốn cập nhật câu hỏi khác thì em làm sao?" (phan1 05:06–07:04, phan2 00:00–00:19) | Học › Kiểm tra nhanh, câu cuối bài; Admin | Câu bài gốc L01–L12 nằm trong code (`curriculum_specs`), Admin chỉ xem. Admin đã thêm/sửa/ẩn câu có phiên bản được cho bài do Admin/AI tạo; chặn ở `_editable()` | Thiếu | Cao, vừa |
| U3 | "Kiểm tra nhanh… thấy nó dễ quá… cho hai câu" (phan1 04:23–04:35) | Học › Kiểm tra nhanh | Mỗi bài 2 câu kiểm tra cố định; phần luyện tập nhanh bên dưới có "đổi câu khác" | Góp ý | Trung bình |
| U4 | "Để cái flashcard tổng hợp vô trong cái chỗ luyện tập này" (phan2 00:29–02:42) | Luyện tập | Thẻ ghi nhớ chỉ có cuối từng bài (4 thẻ) và hàng ôn Leitner ở trang Tiến độ; Luyện tập chưa có thẻ | Thiếu | Cao, vừa |
| U5 | "Không phải ai cũng cần làm nhạc… đọc lại thầy cũng chưa hiểu lắm" vòng lặp và bài hát (phan2 09:16–11:05) | Sáng tác | Có 2 chế độ Vòng lặp / Bài hát nhưng thiếu lời dẫn cho người mới | Thiếu (UX) | Trung bình, dễ |
| U6 | "M1, M2… cố tình đặt hay do con AI đặt?" (phan2 03:00–03:24) | Học, trang chủ | Thầy chấp nhận sau khi nghe giải thích | Đã có | Thấp |
| U7 | "Học xong mô-đun 1 thì nó có đánh dấu gì không?" (phan2 06:00–07:04) | Học, Tiến độ | Có % và mở bài tiếp; chưa có dấu "hoàn thành chặng" | Góp ý | Thấp |
| U8 | "Chỗ này nó có tô một cái màu khác không?" (phan1 00:00) | Trang chủ | Câu không rõ trong băng | Chưa rõ | Thấp |
| U9 | Micro nhận đúng nốt, Phúc đánh sai (phan2 04:37–05:51) | Luyện tập › Micro | Chạy đúng | Đã có | — |

## B. Phần Admin

| # | Góp ý | Hiện trạng | Mức |
|---|---|---|---|
| A1 | Chunking có chồng lấn (overlap) không, cắt theo trang/chương thế nào, lưu ra .md hay vào DB, nạp vào đâu (admin 00:20–02:31) | `rag/chunker.py` có chồng lấn theo token; bài AI cắt theo khối 80–100 từ (`ai_index.py`). Cần tài liệu giải thích cho buổi bảo vệ | Cao (bảo vệ) |
| A2 | "Cần nạp lên Qdrant… mở Docker container Qdrant, nó chưa chạy" (admin 02:36–03:53) | `docker-compose.yml` có service qdrant + `RAG_ENABLED=1`; máy Phúc container chưa chạy hoặc chưa nạp. Cần kiểm thật | Cao |
| A3 | "Thêm 1 tài liệu mới hoặc sửa tài liệu PDF thì luồng chạy như thế nào" (admin 04:35–04:53) | Có `sync_lesson` gỡ/nạp lại khi bài hiện/ẩn; cần viết luồng ra | Trung bình |
| A4 | Giao diện soạn bài AI: "phần UI này ok rồi" (admin 04:20) | Đã có | — |
| A5 | Chia việc Thắng/Phúc, slide theo tài liệu, task list cho buổi trình bày thứ 7 (admin 06:42–07:52) | Việc của nhóm | — |
| A6 | Chatbot/model cục bộ, máy 8 GB, UltraView, pipeline train của Thắng (phan1 09:59–12:33, admin 08:07–10:22) | Phần của Thắng, nhánh riêng | Ngoài thread |
