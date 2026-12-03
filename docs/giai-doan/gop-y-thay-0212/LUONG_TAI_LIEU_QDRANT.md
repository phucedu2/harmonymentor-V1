# Luồng tài liệu: từ file PDF tới Qdrant

Tài liệu này để trả lời các câu thầy hỏi ở phần Admin (ghi âm `gop-y-admin` 00:20–04:53): cắt tài liệu thế nào, có chồng lấn
không, lưu ở đâu, nạp vào Qdrant ra sao, thêm hoặc sửa tài liệu thì luồng chạy thế nào. Mọi con số dưới đây lấy từ code
nhánh `phuc-music` (02/12/2026); số đoạn đo bằng lệnh ghi ở mục 6.

## 1. Tóm tắt một câu

Tài liệu tải lên được **tách chữ theo trang và lưu trong PostgreSQL** (bảng `source_documents`, cột `pages`), **không** lưu
thành file `.md`. AI soạn bài nháp theo từng **phần** (chương). Bài được duyệt và xuất bản thì khối lý thuyết của bài được
**cắt thành đoạn, nhúng thành vector rồi nạp vào Qdrant** để AI Tutor tìm lại khi học sinh hỏi.

```
PDF/DOCX/MD/TXT ≤ 10 MB
   │ tách chữ từng trang (OCR nếu là ảnh)          → PostgreSQL: source_documents.pages (danh sách chữ từng trang)
   ▼
Chia PHẦN theo chương (plan_parts)                 → mỗi phần ≤ 15 trang và ≤ 24.000 ký tự, KHÔNG chồng lấn
   │ mỗi phần 1 lần gọi Gemini
   ▼
Bản nháp bài học (ai_lesson_drafts) → Quản trị viên duyệt → Xuất bản → bảng lessons / lesson_blocks
   │ khi bài được HIỆN (sync_lesson)
   ▼
Cắt ĐOẠN 80–100 từ theo câu → nhúng e5-small (384 chiều) → Qdrant collection "harmony_knowledge"
```

## 2. Có hai kiểu "cắt", mục đích khác nhau

| | Cắt PHẦN để AI soạn bài | Cắt ĐOẠN để nạp Qdrant |
|---|---|---|
| Code | `backend/app/admin/ai_job.py` (`plan_parts`) | `backend/app/ai/tutor/chunker.py` (`chunk_block`), `backend/app/rag/chunker.py` (`chunk_text`) |
| Đơn vị | Chương/mục: nhận dòng "Chương 2", "Bài 3", "Chapter 4"… ở đầu trang | Câu: gom câu tới 80–100 từ, không cắt giữa câu |
| Kích thước | ≤ 15 trang, ≤ 24.000 ký tự; phần < 1.500 ký tự gộp với phần sau | Bài học: 80–100 từ. Kho tài liệu thô: ≤ 320 token |
| Chồng lấn | **Không**. Mỗi phần thành một bài riêng; chồng lấn sẽ làm hai bài dạy lặp cùng một đoạn | Bài học: **không**. Kho tài liệu thô: **có, 48 token** (lặp lại vài câu cuối của đoạn trước) |
| Bỏ qua | Bìa, mục lục, lời nói đầu, tài liệu tham khảo, trang trống, trang không phải nhạc lý | Đoạn trùng nội dung (`dedupe`) |

**Vì sao đoạn bài học không chồng lấn mà kho tài liệu thô thì có?** Khối lý thuyết của bài học đã được viết gọn, mỗi khối một
ý, nên cắt theo câu là đủ. Tài liệu thô (sách, PDF dài) thì một ý thường kéo qua ranh giới đoạn, nên lặp lại 48 token để
đoạn sau vẫn còn ngữ cảnh.

Ví dụ chồng lấn (chạy `chunk_text` với 120 từ, chồng 20 từ, trên một đoạn 59 câu): đoạn 0 là câu 1–9, đoạn 1 bắt đầu lại
từ **câu 9** tới câu 17, đoạn 2 bắt đầu từ **câu 17**. Câu cuối của đoạn trước được lặp ở đầu đoạn sau.

**Cắt PHẦN có lặp đoạn nào không?** Không. Phần sau bắt đầu ngay trang kế tiếp sau trang cuối của phần trước (đúng như Phúc
trả lời thầy). Để AI không soạn lặp kiến thức đã có, trước khi soạn mỗi phần máy lấy các đoạn **đã có** giống nhất (bước
Retrieve) gửi kèm cho AI, rồi sau khi soạn còn soát độ giống một lần nữa (bước Dedup) và bỏ khối trùng.

## 3. Lưu ở đâu

| Dữ liệu | Nơi lưu |
|---|---|
| File gốc người tải lên | Không lưu file; chỉ lưu chữ từng trang + mã SHA-256 để nhận ra file trùng (`source_documents`) |
| Phần, trạng thái từng phần, nhật ký từng bước | `ai_summary_jobs` |
| Bản nháp bài | `ai_lesson_drafts` |
| Bài đã xuất bản | `lessons`, `lesson_blocks`, `exercises`, `exercise_versions` |
| Vector để AI Tutor tìm | Qdrant, collection `harmony_knowledge`, volume Docker `qdrantdata` |

Mỗi điểm trong Qdrant có id **tất định** (`uuid5` của nguồn + vị trí + mã băm nội dung, `rag/store.py: point_id`), nên nạp lại
cùng nội dung thì ghi đè, không nhân đôi. Payload của điểm có `lesson_id`, `block_id`, `title`, `text` để AI Tutor trích dẫn.

## 4. Thêm hoặc sửa tài liệu thì luồng chạy thế nào

1. **Thêm tài liệu mới:** tải lên ở tab "AI soạn bài" → tách chữ → chia phần → AI soạn → Quản trị viên duyệt → Xuất bản.
   Bài mới ở trạng thái ẩn; khi bấm "Hiện cho học sinh", `sync_lesson` (`admin/ai_index.py`) nạp đoạn của bài vào Qdrant.
2. **Sửa tài liệu PDF:** tải lên bản mới (SHA-256 khác nên là tài liệu mới). AI chỉ soạn **kiến thức mới** so với kho đã có;
   phần không còn gì mới thì không tạo bản nháp.
3. **Sửa chữ một bài đã xuất bản:** sửa khối trên web → xuất bản → `sync_lesson` **xóa mọi điểm cũ của bài** trong Qdrant rồi
   nạp lại, nên AI Tutor không còn trích đoạn cũ.
4. **Ẩn hoặc xóa bài:** `sync_lesson` xóa điểm của bài khỏi Qdrant.
5. **Nạp lại toàn bộ** (sau khi khôi phục CSDL hoặc đổi mô hình nhúng):
   `docker compose exec api python -m app.rag.ingest --source all` (thêm `--recreate` để làm lại collection,
   `--stats` để xem số điểm). Đoạn không còn trong nguồn bị xóa (`delete_stale`).

Qdrant tắt hoặc lỗi thì AI Tutor tự dùng đường dự phòng (e5 trong bộ nhớ + BM25 đọc thẳng từ CSDL), nên demo vẫn chạy.
Tắt hẳn Qdrant bằng `RAG_ENABLED=0`.

## 5. Cấu hình (giá trị mặc định trong code)

| Biến | Mặc định | Ý nghĩa |
|---|---|---|
| `QDRANT_URL` | `http://qdrant:6333` (Docker) | Địa chỉ Qdrant |
| `QDRANT_COLLECTION` | `harmony_knowledge` | Tên collection |
| `RAG_EMBED_DIM` | 384 | Số chiều vector (e5-small) |
| `RAG_CHUNK_TOKENS` / `RAG_CHUNK_OVERLAP` | 320 / 48 | Kích thước và phần chồng lấn của đoạn tài liệu thô |
| `RAG_TOP_K` / `RAG_MIN_SCORE` | 4 / 0,60 | Lấy 4 đoạn giống nhất, bỏ đoạn dưới 0,60 |

## 6. Số đo

- 02/12/2026, cloud, `python -c "from app.rag.sources import lesson_records; print(len(lesson_records()))"`:
  **82 đoạn** từ các bài chính thức (L01 nhiều nhất: 16 đoạn).
- 03/12/2026, máy Phúc (Docker Desktop, `docker compose exec api python -m app.rag.ingest --source all --stats`):
  container `hm-phuc-music-qdrant-1` (qdrant v1.12.4) **chạy, healthy**; collection `harmony_knowledge`, 384 chiều,
  **83 điểm** (`lessons` 83, `corpus` 0). Lệch 1 so với 82 đoạn đo trên cloud ngày 02/12 vì máy Phúc có thêm một đoạn bài
  học; chưa tra ra đoạn nào.

## 7. Kiểm Qdrant trên máy Phúc (5 phút)

```bash
cd "D:\aptech\Music Tutor v1\hm-phuc-music"
docker compose ps qdrant                         # phải thấy trạng thái "running"
docker compose up -d qdrant                      # nếu chưa chạy
docker compose exec api python -m app.rag.ingest --source all --stats
# Qdrant KHÔNG mở cổng 6333 ra máy Windows (docker ps chỉ hiện "6333-6334/tcp"), nên curl localhost bị từ chối.
# Hỏi từ bên trong mạng Docker, qua container api:
docker compose exec api python -c "import urllib.request as u; print(u.urlopen('http://qdrant:6333/collections/harmony_knowledge').read().decode())"
```

Thầy nói container Qdrant trên máy chưa chạy: nguyên nhân thường là đã `docker compose up api web` mà không có `qdrant`, hoặc
Docker Desktop dừng container sau khi khởi động lại máy. Chạy `docker compose up -d` (không chỉ tên dịch vụ) để bật đủ.

## 8. Câu thầy có thể hỏi

1. *Cắt có chồng lấn không?* Hai mức: phần để soạn bài không chồng lấn (mỗi phần là một bài); đoạn tài liệu thô nạp Qdrant
   có chồng 48 token; đoạn bài học cắt theo câu 80–100 từ.
2. *Lưu dạng gì?* Chữ từng trang trong PostgreSQL (JSON), không ra file .md. Vector trong Qdrant.
3. *Sửa bài thì vector cũ có còn không?* Không: `sync_lesson` xóa hết điểm của bài rồi nạp lại.
4. *Qdrant chết thì sao?* Tự lùi về e5 trong bộ nhớ + BM25, AI Tutor vẫn trả lời.
5. *Vì sao 80–100 từ?* Tài liệu thiết kế 2.1 quy định; đủ chứa một ý trọn vẹn mà vẫn nằm trong 512 token của e5-small.
