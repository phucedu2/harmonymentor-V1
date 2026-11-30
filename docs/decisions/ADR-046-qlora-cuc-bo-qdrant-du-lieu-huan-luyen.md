# ADR-046 · Provider QLoRA cục bộ, thí nghiệm Qdrant và dữ liệu huấn luyện (thang-music)

- Ngày: 29/11/2026 · Trạng thái: **BẢN NHÁP do Claude soạn thay Thắng; Thắng phải điền các chỗ `[Thắng điền]` và xác nhận trước khi gộp.** Mọi số đo và việc đã duyệt chưa có bằng chứng trong repo đều để trống, không tự điền.

## Bối cảnh
Thắng thêm bộ khởi đầu huấn luyện (`data/hm_training/`, `scripts/ai/hm_training/`, `docs/hm_training/HUONG_DAN.md`) và hai đường chạy mới: mô hình Qwen3-4B tinh chỉnh LoRA chạy cục bộ làm provider cho AI Tutor, và thí nghiệm Qdrant. Mục đích: AI Tutor không phụ thuộc khóa Gemini (hạn mức 500 lượt/ngày) và so sánh truy xuất.

## Quyết định
1. **Provider QLoRA** (`app/ai/tutor/qlora_provider.py`, nhánh `local_qlora` trong `get_provider`): bật bằng `TUTOR_LLM_PROVIDER=local_qlora` cùng `LOCAL_QLORA_ADAPTER_DIR`, `LOCAL_QLORA_SNAPSHOT_ROOT`, `LOCAL_QLORA_WSL_PYTHON`. **Mặc định vẫn `gemini`**, nên `AI_ENABLED=false` và CI không cần GPU. Chỉ dùng cho AI Tutor, không dùng cho AI soạn bài ở Admin (`authoring=True` bỏ qua nhánh này). Mọi câu trả lời vẫn qua JSON schema, kiểm trích dẫn và Music Engine như Gemini (nguyên tắc 1, 2).
2. **Qdrant**: `TUTOR_VECTOR_BACKEND` mặc định `memory`; `qdrant_pilot.py` chỉ là thí nghiệm riêng, chưa nối vào Tutor (tài liệu của Thắng: Tutor hiện dùng cosine/BM25). Việc nối thật cần lập chỉ mục cả bài đã xuất bản trong CSDL, không chỉ `LESSON_SPECS`.
3. **Dữ liệu huấn luyện**: `examples.step8-approved-54.jsonl` (54 câu đã duyệt, chia 50 train / 14 dev / 2 test theo `group_id`). Bản `examples.demo.jsonl` chưa duyệt, không dùng làm bằng chứng độ chính xác.

## Cần Thắng điền
- Ai đã duyệt 54 câu và ngày duyệt; nguồn, bản quyền từng câu (`source_manifest`): `[Thắng điền]`.
- Kết quả đo thật trên 14 dev / 2 test: lệnh, ngày chạy, máy/GPU, số liệu so với Gemini: `[Thắng điền]`. Chưa có số thì ghi "chưa đo".
- Giữ hay bỏ `data/hm_training/step13-smoke-prepared`, `step14-isolated-smoke-prepared`: tài liệu của Thắng tự ghi không đưa dữ liệu huấn luyện đã chuẩn bị vào Git. `[Thắng chọn]`
- Đã bỏ đường dẫn máy riêng `/home/thang/...` khỏi mặc định `LOCAL_QLORA_WSL_PYTHON` (30/11, Claude): mặc định rỗng, chạy QLoRA trên Windows mà thiếu biến này sẽ báo lỗi rõ ràng. `[Thắng đặt biến trong .env và thử lại provider local_qlora]`

## Hệ quả và rủi ro đã biết
- `requirements-train.txt`, `requirements-rag.txt` chưa pin phiên bản và không vào Docker.
- 4 test training ở `tests/` thư mục gốc chưa được CI chạy (CI chỉ chạy `backend/tests`). `[Thắng chọn]` chuyển vào `backend/tests` hoặc ghi chạy tay.
- Trọng số mô hình và adapter không được vào Git (đã chặn trong `.gitignore`).
