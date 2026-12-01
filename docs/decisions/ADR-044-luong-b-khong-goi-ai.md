# ADR-044 · Luồng B (câu âm nhạc ngoài bài) không gọi AI

- Ngày: 29/11/2026 · Trạng thái: **Đề xuất, chờ Thắng và nhóm xác nhận** (Phúc đã chọn "theo Thắng" khi gộp PR #90)
- Thay thế: ADR-020 (AI Tutor trả lời câu âm nhạc ngoài bài bằng Gemini). Các chú thích "ADR-021" trước đây trong code của thang-music nay là ADR-044 (số 021 đã dùng cho chấm ký hiệu).

## Bối cảnh
Luồng B là câu hỏi về âm nhạc mà kho bài đã duyệt chưa dạy. ADR-020 cho Gemini trả lời bằng kiến thức chung, dán nhãn "chưa có trong bài học" và để Music Engine quét mọi nốt/hợp âm. Thắng thấy phần chữ ngoài nốt (khái niệm, lịch sử, lời khuyên) không kiểm được, trái nguyên tắc "AI chỉ nói điều có nguồn đã duyệt", và đo groundedness thấp hơn.

## Quyết định
Luồng B không gọi AI. Thứ tự trả lời:
1. Dữ kiện Music Engine nếu tính được ("Ngoài bài học, theo Music Engine: Csus4 gồm các nốt C, F, G").
2. FAQ đã duyệt khớp nguyên câu.
3. Kiến thức bổ sung đã duyệt (kèm nguồn).
4. Trỏ bài sẽ học ("Bạn sẽ học nội dung này ở bài L07").
5. Nếu không có gì: nói rõ "chưa có nội dung đã duyệt", gợi ý bài gần nhất.
Luồng A: AI nói "không biết" mà không trích được đoạn nào thì cũng nói "chưa có nội dung đã duyệt", không hỏi lại kiến thức chung.

## Hệ quả
- Mất khả năng demo "AI trả lời ngoài bài". Đổi lại mọi câu trả lời đều có nguồn đã duyệt hoặc do Engine tính, và không tốn lượt Gemini cho luồng B (hạn mức 500/ngày).
- `_general_answer` vẫn còn trong `ai_tutor_service.py`. Khôi phục ADR-020 = đổi node `general` và `unknown_fallback` trong `ai_pipeline.py` về gọi `_general_answer` và trả lại các test cũ (xem lịch sử PR #46).
- Test đã đổi theo: `test_ai_gd1_router`, `test_ai_gd3_tutor_api`, `test_ra_soat_14_11`, `test_g8_cham_nhac_ly` (calls 2 → 0).
- Chỉ số eval `groundedness_structural` tính câu "Theo Music Engine" không trích bài là có căn cứ.
