# ADR-043: Ba sửa sau khi thử AI soạn bài với 5 tài liệu thật

- Trạng thái: Đề xuất (Phúc chọn "sửa 3 lỗi chính" ngày 29/11/2026; chờ nhóm duyệt PR)
- Liên quan: ADR-042, ADR-033 (N1 đối chiếu phần kiểm), cổng nhạc lý T1

## Bối cảnh

Thử 5 tài liệu thật (quãng/hợp âm 44 trang, bậc âm 22 trang, nhịp kép 9 trang, đại số 24 trang, 6 chương 103 trang) ra 13 bản nháp,
161 câu. Ba lỗi do code, không do tài liệu:

1. Đại số Wikipedia ra điểm 0,598, thiếu 0,002 là được nhận. Điểm gộp = 0,5 × từ vựng + 0,5 × nhúng e5; e5 bị nén nên nhúng ~1,0
   dù đề tài là đại số, còn từ vựng nhạc lý bằng 0.
2. Tài liệu nhịp kép bị cắt JSON 2 lần liền (MAX_TOKENS): lần thử lại chỉ nhắc "viết ngắn hơn", vẫn dùng trần 8192 token.
3. Câu về nhịp ("6/8 có mấy phách?") vẫn mang phần kiểm quãng C–C (đề không có ký hiệu nốt nên bước đối chiếu chỉ ghi chú
   "absent"), rồi Engine tự viết lời giải "P1" sai chủ đề.

## Quyết định

1. Cổng nhạc lý: thêm sàn từ vựng `RELEVANCE_LEXICON_FLOOR` (mặc định 0,10). Điểm từ vựng trung bình (theo độ dài đoạn) dưới sàn
   thì tối đa "chờ duyệt", dù điểm gộp ≥ ngưỡng nhận. MusicXML/MIDI không áp dụng. Lý do và điểm từ vựng ghi vào `detail` và
   lý do hiển thị cho Admin. Đo nhanh: câu nhạc lý (Việt/Anh) 0,6–1,0; đoạn đại số 0,0.
2. `call_json`: JSON bị cắt (`finish_reason == MAX_TOKENS`) thì lần thử lại nâng trần token gấp đôi (tối đa 32768), ngoài lời
   nhắc viết ngắn. Chưa đặt `thinking_config` vì chưa thử được với Gemini thật: một số mô hình không cho tắt thinking.
3. `normalize_question`: đề nói về nhịp/phách (6/8, ô nhịp, time signature…) mà không nhắc quãng, trong khi phần kiểm là quãng
   thì bỏ phần kiểm, câu thành "không có Engine kiểm" và đi qua người duyệt, kèm ghi chú.

## Hệ quả

- Tài liệu nhạc lý chỉ có chữ rất ít (ví dụ bản scan OCR kém) nay có thể vào "chờ duyệt" thay vì nhận thẳng.
- Câu về nhịp mất phần kiểm giả; giảm câu "Engine xác nhận" sai chủ đề. Chưa thêm phần kiểm nhịp cho Engine (ngoài phạm vi).
- Chưa sửa (đã báo Phúc): cờ low_grounding bật gần mọi khối với nguồn tiếng Anh, guardrail.scan_reply báo nhầm, `job_view` đánh dấu
  "bị ngắt" việc chạy ở tiến trình khác và phần failed vẫn hiện "done".

## Kiểm chứng

`backend/tests/test_adr043_cong_nhac_ly_nhip.py` (8 test). pytest toàn bộ: 1701 đạt, 46 bỏ qua (CI min 1701). Chưa thử lại với Gemini thật.
