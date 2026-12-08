# Gộp nhánh `phuc-music` vào `main` (08/12/2026)

Phúc ra lệnh gộp ngày 08/12/2026 sau khi Thắng và Đạt đồng ý, chốt 8 câu đều A: gộp bằng PR #18 với merge commit (giữ lịch sử từng PR), kiểm 4 PR cũ trên `main`, chạy thử Docker trước khi gộp, liệt kê migration, giữ nhánh `phuc-music` và gắn tag `v1.0-nop-cuoi` trên `main`.

## 1. Hiện trạng trước khi gộp

| Mục | Kết quả kiểm |
|---|---|
| `main` | `58a6f52` (PR #13, 30/10/2026) |
| `phuc-music` | `179d8a3` (PR #101, 05/12/2026) |
| Commit có trên `main` mà `phuc-music` chưa có | **0** (`git rev-list --left-right --count origin/main...origin/phuc-music` = `0 398`) |
| Xung đột | Không có: `phuc-music` đã chứa toàn bộ `main`, nên gộp là thêm commit, không phải sửa xung đột |
| Thay đổi so với `main` | 2.220 file, khoảng 224 nghìn dòng thêm |

## 2. Bốn PR cũ trên `main`

| PR | Nội dung | Có trong `phuc-music`? | Xử lý |
|---|---|---|---|
| #12 HM-001 ký âm/MIDI B#/Cb | 4 commit | Có, nguyên commit (là tổ tiên của `phuc-music`) | GitHub tự đánh dấu đã gộp khi `main` nhận các commit này; nếu không, đóng kèm bình luận |
| #14 HM-012 Leitner 5 hộp | 2 commit | Có, bản dựng lại `b4af7ed` + `a8da10a`, sau đó còn được sửa tiếp | Đóng kèm bình luận |
| #16 logo "Cuộn I–IV–V–I" | 2 commit | Có, nguyên commit | Như #12 |
| #17 ADR-008 vector 14 nhóm | 5 commit tài liệu | Có, cùng nội dung (`git cherry` báo tương đương cả 5) | Đóng kèm bình luận |

## 3. Chạy thử Docker trên cloud (08/12/2026)

Lệnh: `cp .env.example .env` (đặt `DB_PASSWORD`, `JWT_SECRET` ngẫu nhiên, `AI_ENABLED=false`) rồi `docker compose up --build -d`.

Máy cloud không cho container tự ra mạng, nên lúc build phải đi qua proxy của máy cloud: bỏ bước cài tesseract (OCR, Dockerfile ghi rõ là tùy chọn) và dựng frontend bằng `npm ci && npm run build` ngoài container rồi chép `dist` vào nginx. Hai thay đổi này chỉ nằm trong file tạm trên máy cloud, **không** commit. Trên máy Phúc vẫn dùng lệnh gốc.

| Bước | Kết quả |
|---|---|
| 6 container `db`, `redis`, `qdrant`, `mailpit`, `api`, `web` | đều `healthy`/`Up` |
| `alembic upgrade head` trên PostgreSQL trống | chạy hết chuỗi migration, không lỗi |
| `GET /` (trang web qua nginx) | 200 |
| Đăng ký, đăng nhập | 201, 200 (có `access_token`) |
| Danh sách bài | 200, 9 bài đã phát hành: L01, L02, L03, L05, L11, L06, L04, L07, L08 |
| Bắt đầu L01, xem chi tiết | 200, 200 |
| Nộp L01-Q01 đáp án `M3` / `m3` | đúng (1,0) / sai (0,0, `INCORRECT_ANSWER`) |
| Nộp L01-Q02 dựng G major `G-B-D` | đúng (Music Engine chấm) |
| AI Tutor hỏi "Hợp âm C trưởng gồm những nốt nào?" | 200; AI tắt nên trả lời dự phòng từ bài học, "Theo Music Engine: C = C E G", trích dẫn `L01-B05` |
| Tổng quan học tập | 200, L01 trạng thái `started` |

AI Tutor chạy ở chế độ `AI_ENABLED=false` (không có khóa Gemini trên cloud), đúng nguyên tắc 3 của CLAUDE.md. Chưa thử Gemini thật trong lần này.

## 4. Migration mới so với `main` (17 file)

Chuỗi Alembic của `main` dừng ở `20261027_pr3_exercise_version_snapshot.py`. `phuc-music` thêm:

| File | revision | Nội dung |
|---|---|---|
| `20261031_pm_practice_attempts.py` | `e5f1a2b3c4d6` | practice_attempts: lịch sử Luyện tập |
| `20261031_pm_composition_projects.py` | `f6a2b3c4d5e7` | dự án Harmony Lab (composition_projects, chord_events, drum_events) |
| `20261102_pm_composition_arrangement.py` | `a7c4d5e6f8b9` | seed, energy, mix, arrangement_version (ADR-012) |
| `20261102_pm_composition_song_form.py` | `b8d5e6f7a9c1` | cột JSON `form` cho chế độ Bài hát (ADR-013) |
| `20261104_ai_gd1_mastery.py` | `c1a2b3d4e5f6` | ánh xạ kỹ năng, mastery, lượt is_test, bài kiểm tra đầu vào |
| `20261104_ai_gd2_recommend.py` | `d2b3c4d5e6f7` | vector mục tiêu và nhật ký gợi ý |
| `20261104_ai_gd3_chat.py` | `e3c4d5e6f7a8` | bảng của AI Tutor |
| `20261112_admin_content.py` | `f4d5e6f7a8b9` | bản sửa nội dung bài học, nhật ký thao tác (ADR-023) |
| `20261112_ai_lesson_draft.py` | `a5e6f7a8b9c0` | AI tóm tắt tài liệu thành bài nháp (ADR-025) |
| `20261115_source_document_relevance.py` | `b6f7a8b9c0d1` | cổng nhạc lý cho tài liệu Admin |
| `20261118_ai_summary_job_avatar.py` | `c7a8b9c0d1e2` | tóm tắt chạy nền, ảnh đại diện (ADR-029) |
| `20261124_lesson_admin_order_delete.py` | `d8e9f0a1b2c3` | sắp xếp và xóa mềm bài học |
| `20261124_app_settings_ai_switch.py` | `e9f0a1b2c3d4` | bảng app_settings (ADR-036) |
| `20261125_lesson_admin_meta.py` | `f0a1b2c3d4e5` | cột lessons.admin_meta |
| `20261125_review_item_deleted_at.py` | `a1b2c3d4e5f7` | xóa mềm thẻ ôn |
| `20261125_media_files.py` | `b2c3d4e5f6a8` | bảng media_files |
| `20261125_auth_password_email.py` | `c3d4e5f6a7b9` | quên/đổi mật khẩu, xác minh email (ADR-040) |

Không migration nào của `main` bị sửa. Máy Phúc đang chạy DB của `phuc-music` nên đã ở đúng head: chuyển sang `main` (cùng nội dung) **không** có migration mới phải chạy. Máy nào còn DB tạo từ `main` cũ sẽ chạy 17 migration trên khi `docker compose up --build`.

### Sao lưu DB trước khi đổi nhánh (khuyên làm dù không có migration mới)

```bat
cd "D:\aptech\Music Tutor v1\hm-phuc-music"
docker compose exec -T db pg_dump -U harmony -d harmony -Fc > sao-luu-truoc-main-08-12.dump
```

Khôi phục khi cần:

```bat
docker compose exec -T db pg_restore -U harmony -d harmony --clean --if-exists < sao-luu-truoc-main-08-12.dump
```

## 5. Sau khi gộp

- `main` là nhánh chính. Nhánh mới tạo từ `main`, PR vào `main` (ruleset `bao-ve-main`: bắt buộc PR, 3 check CI).
- Nhánh `phuc-music` giữ lại làm lịch sử, không làm việc mới trên đó.
- Tag `v1.0-nop-cuoi` đánh dấu bản nộp cuối trên `main`.
- Máy Phúc: `git fetch && git checkout main && git pull`, rồi `docker compose up --build`.
