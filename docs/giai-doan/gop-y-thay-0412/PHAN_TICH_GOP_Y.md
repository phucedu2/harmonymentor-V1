# Phân tích góp ý thầy (file ghi âm gửi 04/12/2026)

Nguồn: `go-bang-gop-y-moi-nhat.md` (Whisper large-v3-turbo, tự động, nhiều chữ sai: "chân kinh" = chunking, "datapay"/"quý rừng" = database/Qdrant, "Zepina"/"GEMINA" = Gemini, "byline" = pipeline). 17 phút. Đoạn 17:09 về sau là tạp âm.
Đối chiếu code: nhánh `phuc-music` tại `d4d77b0`.

## A. Người học

| # | Góp ý (mốc) | Hiện trạng code | Việc |
|---|---|---|---|
| L1 | Thẻ ghi nhớ ở Luyện tập: bấm Nhớ/Chưa nhớ, cuối lượt "nhớ 10/16, còn 6", ôn lại 6 thẻ đó; "làm cái đơn giản nhất, không cần thời gian" (00:06–01:29) | ĐÃ CÓ từ #92 (`FlashcardDeck.tsx`): lọc theo bài, Nhớ/Chưa nhớ, "nhớ x/y", nút "Ôn lại n thẻ chưa nhớ", không đụng Leitner | Không làm lại |
| L2 | Thẻ chưa nhớ thì "thêm một chỗ bổ sung kiến thức", "để biết mình hay thiếu phần nào rồi cho học thêm phần đó trong phần Học" (00:25–00:32, 01:36–01:46) | CHƯA CÓ: kết thúc lượt chỉ có nút ôn lại; thẻ có `skill_id` nhưng không dẫn về bài/khối kiến thức | Thêm "Bổ sung kiến thức" cho thẻ chưa nhớ |
| L3 | Luyện tập ngẫu nhiên, đổi câu, câu khó hơn (02:12–02:35) | ĐÃ CÓ (#92) | — |
| L4 | Micro chỉ luyện từng quãng/nốt, chưa có "nguyên bài"; nguyên bài cần piano; mức dễ/vừa/khó (04:31–05:10) | Micro chấm từng nốt; không có bài liền mạch | Chưa rõ ai nói "sẽ thêm nguyên bài" → hỏi |

## B. Admin › AI soạn bài (cổng nhạc lý, chạy cục bộ, không gọi Gemini)

| # | Góp ý (mốc) | Hiện trạng code | Việc |
|---|---|---|---|
| A1 | Tài liệu toán (không phải nhạc lý) vẫn được ~60/100 → "sao chấm được?" Phải giảm điểm cho tài liệu lạc đề; ký hiệu Am, Am7 trùng với toán (05:34–07:18) | `relevance/scorer.py`: điểm = 0,5 × mật độ từ vựng + 0,5 × độ gần nghĩa e5 với câu neo. Ký hiệu chữ-số ngắn và phần nhúng đẩy điểm tài liệu có nhiều ký hiệu lên. ADR-043 có sàn từ vựng 0,10 chỉ hạ về "chờ duyệt" | Sửa bộ chấm + test tài liệu toán |
| A2 | Đọc 3 trang đầu (mục lục, mở đầu) để biết cả cuốn có liên quan không; không liên quan thì loại luôn → đỡ tốn, chính xác hơn (09:25–10:48, 13:07–13:38) | Cổng chấm mọi trang rồi lấy trung bình; không có bước "xem nhanh". (Cổng không tốn Gemini; Gemini chỉ gọi khi tóm tắt, `ai_job.py` đã bỏ bìa/mục lục/lời nói đầu) | Thêm bước xem nhanh 3 trang đầu |
| A3 | Ngưỡng (Phúc nói "tệp 50, dán chữ 35") phải có lý do: chạy kiểm tra/phân tích trên bộ dữ liệu rồi mới ra con số, không được "cảm giác" (12:02–13:20) | Code dùng CHUNG cho tệp và chữ dán: < 0,35 từ chối, 0,35–0,60 chờ duyệt, ≥ 0,60 nhận (`core/ai_config.py`). G2 tự ghi "chỉ là giá trị ban đầu"; G5 đo trên 16 tài liệu ngắn | Dựng bộ hiệu chỉnh + script, chọn ngưỡng bằng số liệu, ghi ADR |
| A4 | Overlap trong chunking làm gì? Phúc chưa trả lời được → "coi lại" (14:18–14:43) | `rag/chunker.py` có overlap; tài liệu `LUONG_TAI_LIEU_QDRANT.md`, `HOC_QDRANT.md` | Bổ sung giải thích có ví dụ số vào tài liệu ôn |
| A5 | Admin có mục cấu hình chatbot: model cục bộ (của Thắng) hoặc Gemini; demo Gemini trước rồi chuyển (14:47–16:45) | Phần của Thắng (PR #90, nhánh riêng) | Hỏi |
| A6 | Chia demo: Phúc = AI soạn bài, Sáng tác, Admin, trang chủ, đăng nhập; Thắng = học thuật (08:28–08:49) | Việc nhóm | — |
