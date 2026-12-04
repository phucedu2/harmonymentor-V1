# Góp ý thầy 04/12/2026: AI soạn bài, thẻ ghi nhớ, công tắc chatbot

Nguồn: một file ghi âm 17 phút, chép lời tự động (`PHAN_TICH_GOP_Y.md` có bảng đối chiếu từng ý). Phúc trả lời 11 câu làm rõ
ngày 04/12/2026: 2A (sửa code rồi viết tài liệu), 3A, 4A, 5A, 6B, 7A, 8A, 9A, 10B, 11A. Đối chiếu nhánh `phuc-music` tại `d4d77b0`.

## 1. Đã làm

| Góp ý | Việc | File chính |
|---|---|---|
| Tài liệu toán được ~60/100 | Từ mạnh/yếu, ký hiệu chỉ tính khi có từ nhạc lý, nhúng không tự tạo điểm | `admin/relevance/lexicon.py`, `scorer.py` |
| Đọc 3 trang đầu, lạc đề thì loại cả cuốn | Xem nhanh 3 trang nội dung đầu (bỏ bìa, lời cảm ơn; giữ mục lục, lời nói đầu) | `admin/relevance/gate.py`, `admin/ai_job.py` |
| Ngưỡng phải có lý do, không theo cảm giác | Bộ 68 tài liệu có nhãn + script chọn ngưỡng theo lề lớn nhất → 0,38 / 0,62 | `app/eval/hieu_chinh_cong.py`, `eval/cong_nhac_ly/`, ADR-047 |
| Thẻ chưa nhớ cần chỗ bổ sung kiến thức | Hết lượt: liệt kê thẻ chưa nhớ + đáp án + nút "Xem lại kiến thức" mở đúng đoạn giảng | `services/learning_service.py` (`card_block`), `FlashcardDeck.tsx` |
| Chatbot có 2 lựa chọn: Gemini hoặc mô hình cục bộ | Hai công tắc trong Admin › AI soạn bài, loại trừ nhau; tắt cả hai = luật dự phòng | `core/tutor_engine.py`, `api/ai_tutor.py`, `admin/router.py`, `AiDraftTab.tsx` |
| Overlap dùng để làm gì | Mục 3 dưới đây + mục mới trong tài liệu ôn bảo vệ | `docs/bao-ve/PHUC_ON_BAO_VE.md` |

Không làm (Phúc chọn 11A): micro luyện "nguyên bài" (mục 5).

## 2. Cổng nhạc lý: số đo trước và sau

Cùng 68 tài liệu, cùng mô hình e5 (chạy `python -m app.eval.hieu_chinh_cong` trong `backend/`, 04/12/2026):

| | Code cũ (0,35 / 0,60) | Code mới (0,38 / 0,62) |
|---|---|---|
| Lạc đề bị tự nhận | 1 (O28, toán ma trận có Am/A7: 0,669) | 0 |
| Lạc đề vào "chờ duyệt" | 11/30 | 0/30 |
| Nhạc lý bị từ chối | 0 | 0 |
| Nhạc lý chỉ được "chờ duyệt" | 2 (M17 nhịp kép, M31 sách có lời cảm ơn) | 0 |
| Ép nhúng = 1,0, lạc đề vượt ngưỡng từ chối | 30/30 | 0/30 |
| Lạc đề cao nhất / nhạc lý thấp nhất | 0,669 / 0,423 (chồng nhau) | 0,000 / 0,753 (tách sạch) |

Lý do chọn từng con số: ADR-047 mục "Vì sao chọn 0,38 và 0,62". Bộ đo do nhóm tự viết, **chưa chứng minh chất lượng với tài
liệu thật của Admin**.

## 3. Overlap (chồng lấn) để làm gì (thầy hỏi 14:18, Phúc chưa trả lời được)

**Một câu:** khi cắt tài liệu dài thành đoạn để nạp Qdrant, đoạn sau lặp lại vài câu cuối của đoạn trước, để một ý nằm vắt
qua chỗ cắt vẫn còn đủ ngữ cảnh trong ít nhất một đoạn.

**Vì sao cần:** AI Tutor tìm theo TỪNG đoạn. Một đoạn bắt đầu bằng "Cách đi này..." mà mất câu trước thì khi học sinh hỏi,
máy tìm được đoạn đó nhưng đoạn đó không tự giải thích được, AI trả lời thiếu hoặc sai.

**Ví dụ chạy thật** (`backend/app/rag/chunker.py: chunk_text`, đếm theo từ, mỗi đoạn tối đa 32 từ):

Không chồng lấn:
```
[2] Khi đi về Cmaj7, nốt B đi lên C còn nốt F đi xuống E. Hai nốt B và F vì thế được gọi là nốt dẫn hướng của G7.
[3] Cách đi này gọi là giải quyết át về chủ.          ← "cách đi này" là cách nào? đoạn này đứng một mình vô nghĩa
```
Chồng lấn 12 từ:
```
[2] Vì căng như vậy nên G7 muốn đi về Cmaj7. Khi đi về Cmaj7, nốt B đi lên C còn nốt F đi xuống E.
[3] Hai nốt B và F vì thế được gọi là nốt dẫn hướng của G7. Cách đi này gọi là giải quyết át về chủ.
```
Học sinh hỏi "giải quyết át về chủ là gì?": bản chồng lấn tìm được đoạn [3] có cả nốt dẫn hướng B, F lẫn tên gọi.

**Con số trong code:** đoạn tối đa 320 token, chồng 48 token (`RAG_CHUNK_TOKENS`, `RAG_CHUNK_OVERLAP`, `core/ai_config.py`),
khoảng 15%. Code lặp lại **nguyên câu** (không cắt giữa câu) và không bao giờ chồng quá nửa đoạn. 48 là mức phổ biến 10–20%
của các hệ RAG, **chưa đo trên bộ câu hỏi của nhóm** (khác với ngưỡng cổng nhạc lý ở mục 2). Nếu thầy hỏi "vì sao 48", trả lời
thật: chọn theo thông lệ; cách đo là chạy bộ câu hỏi chuẩn với overlap 0, 24, 48, 96 rồi so HitRate@5.

**Đoạn bài học (80–100 từ) không chồng lấn:** khối lý thuyết đã viết gọn mỗi khối một ý, nên cắt theo câu là đủ. Chồng lấn
chỉ dùng cho tài liệu thô (sách, PDF) nạp vào kho tham khảo. Xem thêm `docs/giai-doan/gop-y-thay-0212/LUONG_TAI_LIEU_QDRANT.md` mục 2.

## 4. Thẻ chưa nhớ và công tắc chatbot

- **Thẻ chưa nhớ.** Mỗi thẻ được gắn với khối giảng gần nhất trong bài (từ chung có trọng số IDF, chỉ xét khối lý thuyết,
  thuật ngữ, khuông nhạc, khám phá; bỏ checkpoint, tóm tắt, khối nháp). Ví dụ: "Dựng hợp âm Cmaj7" → L02-B05 "Giải mã maj7, m7,
  7, ø7"; "Dựng hợp âm F trưởng" → L01-B08 "Hợp âm ba nốt". Không tìm được thì mở đầu bài, không đoán. Vẫn không đổi lịch ôn
  Leitner. Ảnh: `docs/minh-chung/anh/gop-y-0412/`.
- **Công tắc chatbot.** Ba trạng thái lưu ở `app_settings.tutor_engine`: gemini, local, off. Chỉ áp cho AI Tutor; AI soạn bài
  luôn dùng Gemini. Công tắc AI toàn hệ thống vẫn đứng trên. Mô hình cục bộ (Qwen3-4B + QLoRA) là phần của Thắng ở PR #90,
  **chưa có trong `phuc-music`**: công tắc hiện bị khóa và ghi "Máy chủ chưa cài phần chạy mô hình cục bộ". Khi PR #90 gộp và
  `.env` có `LOCAL_QLORA_ADAPTER_DIR`, `LOCAL_QLORA_SNAPSHOT_ROOT`, công tắc tự mở. `TUTOR_LLM_PROVIDER` của Thắng vẫn là mặc
  định khi Admin chưa chọn.

## 5. Hướng phát triển (không làm lần này)

- Micro luyện "nguyên bài": hiện micro chấm từng nốt/quãng. Luyện cả bài cần nhận nhiều nốt liên tiếp, căn nhịp và so với bản
  nhạc mẫu; rủi ro cao trước ngày bảo vệ nên để sau.
- Bộ hiệu chỉnh cổng nhạc lý bằng tài liệu thật của Admin; thêm tài liệu "ranh giới" (vật lý âm thanh) vì đây là chỗ yếu nhất.
- Đo overlap 0/24/48/96 trên bộ câu hỏi chuẩn.

## 6. Kiểm chứng

Xem mục "Lệnh đã chạy" trong mô tả PR (pytest, Vitest, build, script hiệu chỉnh) và ảnh chụp máy tính + điện thoại.
