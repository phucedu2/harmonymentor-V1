# ADR-046 · Provider QLoRA cục bộ, thí nghiệm Qdrant và dữ liệu huấn luyện (thang-music)

- Ngày: 29/11/2026 · Trạng thái: **BẢN NHÁP do Claude soạn thay Thắng; Thắng xác nhận và điền các chỗ trong ngoặc vuông trước khi gộp.** Mọi số đo và việc đã duyệt chưa có bằng chứng trong repo đều để trống, không tự điền.

## Bối cảnh
Thắng thêm bộ khởi đầu huấn luyện (`data/hm_training/`, `scripts/ai/hm_training/`, `docs/hm_training/HUONG_DAN.md`) và hai đường chạy mới: mô hình Qwen3-4B tinh chỉnh LoRA chạy cục bộ làm provider cho AI Tutor, và thí nghiệm Qdrant. Mục đích: AI Tutor không phụ thuộc khóa Gemini (hạn mức 500 lượt/ngày) và so sánh truy xuất.

## Quyết định
1. **Provider QLoRA** (`app/ai/tutor/qlora_provider.py`, nhánh `local_qlora` trong `get_provider`): bật bằng `TUTOR_LLM_PROVIDER=local_qlora` cùng `LOCAL_QLORA_ADAPTER_DIR`, `LOCAL_QLORA_SNAPSHOT_ROOT`, `LOCAL_QLORA_WSL_PYTHON`. **Mặc định vẫn `gemini`**, nên `AI_ENABLED=false` và CI không cần GPU. Chỉ dùng cho AI Tutor, không dùng cho AI soạn bài ở Admin (`authoring=True` bỏ qua nhánh này). Mọi câu trả lời vẫn qua JSON schema, kiểm trích dẫn và Music Engine như Gemini (nguyên tắc 1, 2).
2. **Qdrant**: `TUTOR_VECTOR_BACKEND` mặc định `memory`; `qdrant_pilot.py` chỉ là thí nghiệm riêng, chưa nối vào Tutor (tài liệu của Thắng: Tutor hiện dùng cosine/BM25). Việc nối thật cần lập chỉ mục cả bài đã xuất bản trong CSDL, không chỉ `LESSON_SPECS`.
3. **Dữ liệu huấn luyện**: `examples.step8-approved-54.jsonl` (54 câu đã duyệt, chia 50 train / 14 dev / 2 test theo `group_id`). Bản `examples.demo.jsonl` chưa duyệt, không dùng làm bằng chứng độ chính xác.

## Đã chốt (Phúc trả lời 30/11/2026)
- **Duyệt dữ liệu**: trong tệp dữ liệu, cả 66 mẫu ghi người duyệt là "Huynh Toan Thang / CentriX technical review", ngày 23/11/2026 (`user_authorized_internal_and_technical_review`), `rights_cleared: true`. Phúc báo Đạt đã duyệt 54 câu cũ ngày 10/11/2026, nhưng tệp không ghi Đạt hay ngày 10/11. `[Thắng sửa trường reviewer/reviewed_at cho khớp nếu Đạt duyệt thật, hoặc ghi Đạt chưa duyệt]`. Nguồn, bản quyền từng câu (`source_manifest`): `[Thắng điền]`.
- **Chất lượng trả lời chưa đo**: báo cáo huấn luyện của Thắng chưa có kết quả nào cho biết chatbot trả lời tốt hơn. Loss thấp không chứng minh trả lời đúng. Vì vậy AI Tutor **mặc định vẫn dùng Gemini**; QLoRA chỉ là tùy chọn thử nghiệm cho tới khi có số đo so với Gemini trên 14 dev / 2 test.
- **Kết quả huấn luyện** (từ `training_report.json`, lưu ở `docs/minh-chung/qlora-training_report-2026-11-30.json`; chỉ ẩn 3 đường dẫn máy Thắng; chạy 30/11/2026 02:08 UTC, RTX 3060): mô hình gốc `unsloth/Qwen3-4B-Instruct-2507-unsloth-bnb-4bit`, revision `7744afa8566e264af1a92a806d8d9aae00cc7c78`; 50 train / 14 dev (+ 2 test); 4 epoch, 28 bước, learning rate 0,00015, `max_seq_length` 1792, seed 20261116; loss train 0,4646; loss dev cuối (epoch 4) 0,3452; `engine_verified: true`, `production_ready: true`, `demo_or_unapproved: 0`, `adapter_saved: true`, không cảnh báo. Thư viện: torch 2.8.0+cu128, transformers 5.17.0, trl 1.14.2, peft 0.21.3, unsloth 2026.11.7, bitsandbytes 0.50.2. Lệnh đã dùng: `[Thắng điền]` (báo cáo không ghi lệnh). Chưa có số đo chất lượng trả lời.
- **Số mẫu thực tế**: lần huấn luyện 30/11 dùng **66 mẫu** (Phúc xác nhận 30/11), tệp `examples.step9-final-50train-14dev-2test.jsonl` = 54 câu cũ (`examples.step8-approved-54.jsonl`) + 12 câu dev thêm ở bước 9 (nguồn `HM-STEP9-NEW-DEV-INTERNAL`). 12 câu thêm (`dev09`..`dev22`: số La Mã, quãng, chord tone và tension, voicing, hợp âm mượn, dominant phụ, câu thiếu ngữ cảnh/bằng chứng, 2 câu ngoài phạm vi) là bộ dev, mô hình không học từ chúng; Phúc chốt 01/12/2026 rằng Đạt cần duyệt lại 12 câu này, ngày duyệt `[chưa có]`. Báo cáo huấn luyện chỉ liệt kê 4 nguồn, thiếu `HM-STEP4-B-SOURCES`: `[Thắng kiểm lại]`.
- **Dữ liệu đã chuẩn bị**: đã `git rm` `data/hm_training/step13-smoke-prepared` và `step14-isolated-smoke-prepared`, đúng hướng dẫn `docs/hm_training/HUONG_DAN.md` (không đưa dữ liệu huấn luyện đã chuẩn bị vào Git).
- **4 test training ở `tests/` gốc**: giữ nguyên, **chạy tay**, CI không chạy.
- Đã bỏ đường dẫn máy riêng `/home/thang/...` khỏi mặc định `LOCAL_QLORA_WSL_PYTHON` (30/11): mặc định rỗng, chạy QLoRA trên Windows mà thiếu biến này sẽ báo lỗi rõ ràng. Thắng đặt biến trong `.env` và thử lại provider `local_qlora`.

## Hệ quả và rủi ro đã biết
- `requirements-train.txt`, `requirements-rag.txt` chưa pin phiên bản và không vào Docker.
- 4 test training ở `tests/` thư mục gốc chưa được CI chạy (CI chỉ chạy `backend/tests`); đã chọn giữ và chạy tay.
- Trọng số mô hình và adapter không được vào Git (đã chặn trong `.gitignore`).
