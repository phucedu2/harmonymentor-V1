# ADR-045 · Music Engine: số La Mã theo giọng thứ tự nhiên và dấu hóa kép

- Ngày: 29/11/2026 · Trạng thái: **Đề xuất, chờ Thắng xác nhận** (thay đổi Engine từ thang-music, CLAUDE.md yêu cầu test + ADR)

## Bối cảnh
MVP chỉ hỗ trợ số La Mã trong giọng trưởng (QĐ-2.2 = A); giọng thứ trả `NOT_SUPPORTED_IN_MVP`. AI Tutor và bài tập gặp câu như "Cmaj7 trong giọng A thứ là bậc mấy" nên cần mở rộng, nhưng chỉ ở mức an toàn.

## Quyết định
1. `roman.py`, `tools.py`, `grading.py` nhận tham số `mode` ∈ {`major`, `natural_minor`} (mặc định `major`, nên mọi lời gọi cũ không đổi). Giọng thứ hòa âm/giai điệu vẫn `NOT_SUPPORTED_IN_MVP`.
2. Bậc tính trên âm giai thứ tự nhiên của chính âm đã chọn. Ví dụ A thứ tự nhiên, bảy hợp âm: i, ii°, III, iv, v, VI, VII; có bảy: i7, iiø7, IIIM7, iv7, v7, VIM7, VII7. Hợp âm ngoài giọng (ví dụ E7 trong A thứ, vì v là Em) vẫn `NOT_DIATONIC`, không bị báo "sai" tuyệt đối.
3. `RomanNumeral` có thêm trường `mode`; thông báo lỗi nói đúng "trưởng" hay "thứ tự nhiên"; `get_roman_numeral` và `grade_roman_numeral` truyền `mode` xuống.
4. `chord.py`: biểu thức nhận nốt gốc và bass thêm `##` (thăng kép) và `bb` (giáng kép), để các giọng nhiều dấu hóa (ví dụ Dbb7/Ab) không bị từ chối.

## Hệ quả
- Frontend/LLM vẫn không tự tính: bài tập số La Mã gửi `mode`, Engine quyết đáp án.
- Test: `test_natural_minor_roman.py`, `test_tutor_roman_determine.py` (thang-music) và `test_adr045_chord_dau_hoa_kep.py` (mới, cho mục 4).
- Chưa làm: giọng thứ hòa âm/giai điệu, hợp âm đảo (QĐ-2.3).
