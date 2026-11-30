# Báo cáo gộp `thang-music` vào `phuc-music` (29/11/2026)

Nhánh `gop-thang-vao-phuc` = `origin/phuc-music` + `origin/thang-music` (điểm chung 4245967, PR #53). Draft PR vào `phuc-music`, **chưa gộp**.

## Cách giải 11 xung đột

| File | Cách giải |
|---|---|
| `.gitignore` | Giữ cả hai phía. Bỏ dòng `backend/models/` của Thắng (chặn nhầm thư mục mô hình). Thêm `*.sql` (bản sao lưu CSDL có email và băm mật khẩu). |
| `ai/tutor/prompt.py` | Giữ lời lẽ của phuc-music, thêm quy ước "thứ tự nhiên" và chế độ `natural_minor`. |
| `api/ai_tutor.py` | Công tắc AI (ADR-036) giữ nguyên; khóa bộ nhớ đệm provider thêm `tutor_llm_provider` và `local_qlora_adapter_dir`. Test `test_admin_quyen_ai` cập nhật theo khóa mới. |
| `ai/tutor/llm.py` | Giữ bộ đếm lượt Gemini (ADR-042). `get_provider(cfg, *, authoring=False)`: nhánh `local_qlora` của Thắng chỉ dùng cho AI Tutor, không dùng cho soạn bài Admin. |
| `ai/tutor/notes.py` | Hợp hai regex số La Mã (lookbehind của phuc, lookahead của Thắng); giữ cả `SHELL_LIST_AFTER` lẫn `normalize_key_names`. |
| `ai/tutor/guardrail.py` | Hợp danh sách import từ `notes`. |
| `ai/tutor/engine_query.py` | Giữ khối G8/chức năng hòa âm của phuc-music và `mode` (trưởng / thứ tự nhiên), `context`, câu hỏi "từ đứng đầu" của Thắng. |
| `services/practice_service.py` | Chấm số La Mã có `mode`; giữ chấm theo cao độ của phuc-music. |
| `services/ai_tutor_service.py` | Hợp hai phía (đủ dữ kiện G8 + `BehaviorIssue`, `_chat_behavior_issue`, theo dõi câu nối tiếp). `answer_question` nay chuyển cho `ai_pipeline.run(..., context=)`. `_fact_lines` dùng `fact_text` của Thắng ("C7 gồm các nốt ..."). |
| `FloatingTutorDrawer.tsx`, `LessonRunner.tsx` | Giữ cửa sổ kéo thả/đổi cỡ (ADR-029) và thêm ngữ cảnh Tutor, chọn giọng của Thắng. |

`services/ai_pipeline.py` không xung đột chữ nhưng phải dựng lại logic của Thắng thành node: `supplemental`, `clarify_context`, `faq_priority`, kiểm hành vi (`_chat_behavior_issue`) trong `safety`, truyền `context` vào `prompt`.

## Quyết định cần nhóm xác nhận

1. **Luồng B: ADR-020 (Phúc) hay "ADR-021" (Thắng)?** Hai bên loại trừ nhau: Thắng bỏ việc để Gemini trả lời câu âm nhạc ngoài bài, thay bằng dữ kiện Engine, FAQ đã duyệt, trỏ bài sẽ học, hoặc câu "chưa có nội dung đã duyệt"; các test của Thắng đã viết lại theo hướng đó. Bản gộp **theo Thắng** (đã nói trước với Phúc). `_general_answer` còn trong code nên khôi phục ADR-020 chỉ là đổi hai node (`general`, `unknown_fallback`) và trả lại các test cũ. Lưu ý số hiệu: tệp `ADR-021` đang có là "chấm ký hiệu theo nội dung"; Quyết định này nay là ADR-044.
2. **Music Engine:** Thắng đổi `roman.py`, `tools.py`, `grading.py` (chế độ thứ tự nhiên). CLAUDE.md yêu cầu test mới + ADR cho mọi thay đổi Engine. Có test, **thiếu ADR**: Thắng viết trước khi gộp vào nhánh chung.
3. **Chỉ mục embedding:** `python -m app.ai.build_index rehash` đã đổi hash 80 đoạn không đổi văn bản; còn **2 đoạn** (L07-B03, L08 do Thắng sửa) cần nhúng lại bằng khóa Gemini trên máy Phúc: `cd backend && AI_ENABLED=1 GEMINI_API_KEY=... python -m app.ai.build_index`. Đến khi làm, 2 test `test_ai_gd3_knowledge` (chỉ mục khớp, rơi về BM25) đỏ.

## Chỉnh sửa test và chỉ số khi gộp

- `test_g8_cham_nhac_ly::test_pipeline_ai_tu_choi_hai_lan...`: kết quả Engine vẫn đúng, nhưng luồng B không còn gọi AI nên `calls == 0` (trước là 2).
- Chỉ số `groundedness_structural` (`app/eval/run.py`): câu chỉ có dữ kiện Engine, nhãn "Theo Music Engine", không trích bài học, nay tính là có căn cứ (Engine kiểm) nếu không bị Engine bác. Baseline giữ 100.
- `ci.yml`: `--min-passed` 1701 → 1985.

## Kết quả chạy (cloud, SQLite)

- Backend: 1985 đạt, 2 đỏ (chỉ mục embedding, xem mục 3), 47 bỏ qua (PostgreSQL).
- Frontend: Vitest 340 đạt; `npm run build` thành công.
- Chưa chạy: PostgreSQL, Docker, Gemini thật, QLoRA (cần GPU và trọng số), bộ đánh giá `eval` với khóa thật.

## Đưa vào cùng

Dữ liệu và script huấn luyện QLoRA (`data/hm_training`, `scripts/ai/hm_training`, `requirements-train.txt`), thí điểm Qdrant, FAQ-09, provider `local_qlora` giữ nguyên như Thắng viết, mặc định tắt. Không có trọng số mô hình trong git.

## Cập nhật 30/11/2026

- Chỉ mục embedding đã nhúng lại (commit 4fe062a, 2 đoạn L07-B03 và L08, 1 lượt Gemini): `test_ai_gd3_knowledge` 13/13.
- `tests/test_tutor_isolated_api_safety.py` (Thắng) chỉ chạy khi đặt biến riêng nên CI thấy "1 skip" và từ chối; chạy thật thì nó đã lỗi ngay trên nhánh thang-music (giả lập `ts.decide` không còn tác dụng, kỳ vọng gọi AI 2 lần). Phúc chọn "Claude sửa theo ADR-044": bỏ cổng biến môi trường, viết lại kỳ vọng (0 lần gọi AI, "chưa có nội dung đã duyệt", `fallback_reason=not_approved`). Việc sửa lộ ra lỗ hổng thật: câu hỏi nói rõ về bài học ("Bài học của mình nói gì về fugue?") bị coi là lạc đề rồi để AI tự nói "Bài học chưa có nội dung…". Nay node `off_topic` không gọi AI cho loại câu này và Guard không chặn sớm câu hỏi về bài học/giáo trình.
