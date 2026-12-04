# Tài liệu ôn bảo vệ của Phúc

Người ôn: Trần Thiên Phúc (frontend, âm thanh, UX, Admin, AI soạn bài, trang chủ).
Viết theo nhánh `phuc-music` ngày 03/12/2026. Số dòng ghi trong tài liệu là số dòng trên nhánh ghi chú bảo vệ (đã có comment `[BV]`).
Đọc hết khoảng 30 phút. Trong code, tìm chữ `[BV]` để thấy ghi chú ngay chỗ thầy hay hỏi.

Mục lục
- [0. Giới thiệu 1 phút](#0-giới-thiệu-1-phút)
- [1. Bản đồ một trang](#1-bản-đồ-một-trang)
- [2. Sáu luồng chính](#2-sáu-luồng-chính)
- [3. Thầy hỏi – Em trả lời (40 câu)](#3-thầy-hỏi--em-trả-lời-40-câu)
- [4. Từ khóa phải giải thích được](#4-từ-khóa-phải-giải-thích-được)
- [5. Điểm yếu biết trước](#5-điểm-yếu-biết-trước)
- [6. Sửa nhanh tại chỗ](#6-sửa-nhanh-tại-chỗ)
- [7. "Em tự làm hay AI làm?"](#7-em-tự-làm-hay-ai-làm)

---

## 0. Giới thiệu 1 phút

> Em là Phúc. Trong HarmonyMentor em phụ trách phần người dùng nhìn thấy và phần quản trị nội dung. Có 5 mảng:
>
> 1. **Tài khoản**: đăng ký, xác minh email, đăng nhập, tự gia hạn phiên, quên và đặt lại mật khẩu. Mật khẩu băm bằng bcrypt, phiên dùng JWT 30 phút và refresh token trong cookie httpOnly.
> 2. **Giao diện và bảo vệ trang**: React + TypeScript, trang nào cần đăng nhập thì có "người gác cổng" (route guard), trang Admin chỉ quản trị viên vào được, máy chủ cũng chặn 403.
> 3. **Admin quản lý nội dung**: sửa bài, câu hỏi, thẻ ghi nhớ dưới dạng bản nháp; Music Engine quét lỗi nhạc lý trước khi xuất bản; ẩn, hiện, xóa mềm.
> 4. **AI soạn bài**: tải tài liệu lên, máy chủ kiểm tài liệu có đúng chủ đề nhạc lý không, AI soạn bản nháp, Music Engine tự chọn đáp án và viết lời giải, Admin duyệt rồi mới xuất bản.
> 5. **Harmony Lab và trang chủ**: người học chọn hợp âm và phong cách, máy chủ phối thành các nốt theo phách, trình duyệt phát bằng Tone.js. Phần phối nhạc ở máy chủ do bạn Thắng làm chính, em làm phần phát nhạc và giao diện.
>
> Mã nguồn chủ yếu do trợ lý AI lập trình viết; em là người ra yêu cầu, rà soát, chạy thử, sửa chỗ sai và chốt quyết định.

---

## 1. Bản đồ một trang

Quy ước: API đều có tiền tố `/api/v1`. "BE" là backend (Python, thư mục `backend/app`), "FE" là frontend (thư mục `frontend/src`).

| Chức năng | Trang (FE) | API | File : hàm (BE) |
|---|---|---|---|
| Đăng ký | `/dang-ky` RegisterPage.tsx | POST `/auth/register` | auth/router.py:111 `register` → auth/service.py:48 `register_user` |
| Xác minh email | `/xac-minh-email#token=…` VerifyEmailPage.tsx | POST `/auth/verify-email` | auth/router.py:240 → auth/account.py:195 `verify_email` |
| Đăng nhập | `/dang-nhap` LoginPage.tsx | POST `/auth/login` | auth/router.py:130 `login` → service.py:82 `authenticate` |
| Tự gia hạn phiên | (ngầm) lib/http.ts:120 `http`, :105 `refreshSession` | POST `/auth/refresh` | router.py:137 → service.py:127 `rotate_refresh_token` |
| Đăng xuất | AccountMenu.tsx → AuthProvider.tsx:61 `logout` | POST `/auth/logout` | router.py:150 |
| Quên mật khẩu | `/quen-mat-khau` ForgotPasswordPage.tsx | POST `/auth/forgot-password` | router.py:184 → account.py:67 `process_forgot_password` |
| Đặt lại mật khẩu | `/dat-lai-mat-khau#token=…` ResetPasswordPage.tsx | POST `/auth/reset-password` | router.py:204 → account.py:108 `reset_password` |
| Đổi mật khẩu | `/app/ho-so` SecurityCard.tsx | POST `/auth/change-password` | router.py:215 |
| Chặn trang | guards.tsx:12 `RequireAuth`, :26 `RequireAdmin` | (mọi API cần token) | auth/deps.py:22 `get_current_user`, :43 `require_admin` |
| Admin sửa khối bài | `/admin` LessonsTab.tsx | PUT `/admin/lessons/{id}/blocks/{block}` | admin/content_service.py (bản nháp ContentRevision) |
| Admin xuất bản | LessonsTab.tsx | POST `/admin/revisions/{id}/publish` | content_service.py:175 `publish` |
| Admin ẩn/hiện bài | LessonsTab.tsx | POST `/admin/lessons/{id}/visibility` | content_service.py:226 `set_hidden` |
| Admin sửa câu hỏi | ExercisesPanel.tsx | PUT `/admin/exercises/{id}` | lesson_admin.py:366 `update_exercise` → :321 `_revise_exercise` |
| Admin tiên quyết | SkillsSection.tsx | POST `/admin/skills/{id}/prerequisites` | skill_admin.py:171 `add_prerequisite` |
| Admin nhập YAML/JSON | LessonsTab.tsx | POST `/admin/import` | content_import.py:198 `import_content` |
| Admin người dùng | UsersTab.tsx | GET/PATCH `/admin/users` | admin/router.py:420 `patch_user` |
| AI soạn bài: tải tài liệu | AiDraftTab.tsx | POST `/admin/ai/documents` | ai_service.py:78 `_gate` → relevance/gate.py:32 `decide` |
| AI soạn bài: tạo bản nháp | AiDraftTab.tsx | POST `/admin/ai/documents/{id}/draft` | ai_job.py:477 `run_job` → :334 `run_part` |
| AI soạn bài: xuất bản | AiDraftTab.tsx | POST `/admin/ai/drafts/{id}/publish` | ai_service.py:717 `publish_draft` |
| Công tắc AI | AdminHomePage | PUT `/admin/ai/switch` | core/ai_switch.py:23 `switch_on` |
| Harmony Lab: phối vòng lặp | `/app/composition` CompositionLabPage.tsx | POST `/composition/arrangement` | composition/arranger.py:297 `arrange` (Thắng) |
| Harmony Lab: phối bài hát | SongTimeline.tsx, songForm.ts | POST `/composition/song` | composition/router.py:172 → song.py:628 `arrange_song` (Thắng) |
| Phát nhạc | CompositionLabPage.tsx:209 `play` | (không gọi API) | FE audio/band/player.ts:183 `play`, mixer.ts, humanize.ts:116 |
| Trang chủ | `/` HomePage.tsx | GET `/lessons` (lấy số bài thật) | FE pages/public/home/*, wow/* |

---

## 2. Sáu luồng chính

### 2.1 Đăng ký → xác minh email

```mermaid
sequenceDiagram
  participant U as Người dùng
  participant FE as RegisterPage
  participant BE as /auth/register
  participant M as Hộp thư
  U->>FE: nhập email, mật khẩu
  FE->>BE: POST /auth/register
  BE-->>FE: 201 + access token (hoặc 202 nếu email đã có)
  BE--)M: thư xác minh (chạy nền)
  U->>FE: bấm liên kết /xac-minh-email#token=...
  FE->>BE: POST /auth/verify-email
  BE-->>FE: 200, email_verified = true
```

1. FE kiểm sơ bộ (đủ 8 ký tự, có chữ, có số) để báo lỗi sớm; **máy chủ mới là nơi quyết định** (`security.py:59 password_problem`).
2. Máy chủ từ chối mật khẩu nằm trong danh sách 1.000 mật khẩu phổ biến, hoặc chứa "harmonymentor", hoặc chứa phần trước @ của email.
3. Mật khẩu băm bằng bcrypt (`security.py:82 hash_password`), không lưu mật khẩu gốc.
4. Email đã tồn tại thì vẫn trả 202 "hãy kiểm tra hộp thư" để kẻ xấu không dò được email nào đã đăng ký.
5. Thư gửi nền (BackgroundTasks), mã xác minh là chuỗi ngẫu nhiên 32 byte, trong DB chỉ lưu SHA-256 của nó, hạn 24 giờ, dùng 1 lần.
6. Mã nằm sau dấu `#` trên liên kết nên không bị gửi lên máy chủ trong log truy cập hay header Referer.
7. Chưa xác minh vẫn học được (mức mềm), chỉ hiện băng nhắc.

### 2.2 Đăng nhập → gọi API → token hết hạn → tự gia hạn → đăng xuất

```mermaid
sequenceDiagram
  participant FE as Trình duyệt
  participant BE as Máy chủ
  FE->>BE: POST /auth/login
  BE-->>FE: access token (30 phút) + cookie hm_refresh (httpOnly)
  FE->>BE: GET /api/... (Authorization: Bearer)
  BE-->>FE: 401 (token hết hạn)
  FE->>BE: POST /auth/refresh (cookie tự đi kèm)
  BE-->>FE: access token mới + refresh token mới
  FE->>BE: gọi lại yêu cầu cũ
  FE->>BE: POST /auth/logout → xóa cookie, thu hồi refresh
```

1. Sai mật khẩu 5 lần trong 15 phút (theo cặp IP + email) thì khóa (`login_limiter.py:22–23`), trả `LOGIN_LOCKED` kèm số giây phải chờ.
2. Email không tồn tại vẫn chạy bcrypt với một hash giả (DUMMY_HASH) để thời gian trả lời như nhau, không lộ email nào có thật.
3. Access token JWT ký HS256, sống 30 phút, chỉ giữ trong bộ nhớ JS (không để localStorage). localStorage chỉ có cờ `hm.has-session`.
4. Refresh token là chuỗi ngẫu nhiên 48 byte trong cookie `hm_refresh` (httpOnly, SameSite=lax, chỉ gửi tới `/api/v1/auth`); DB lưu SHA-256.
5. Gặp 401, `http()` gọi refresh **đúng một lần** dù có nhiều yêu cầu cùng lỗi (dùng chung `refreshInFlight`), rồi gọi lại.
6. Mỗi lần refresh là "xoay vòng": token cũ bị thu hồi bằng một câu UPDATE có điều kiện, token mới thay thế.
7. "Ghi nhớ đăng nhập": 30 ngày trượt; không ghi nhớ: 1 ngày và cookie phiên; trần tuyệt đối 90 ngày.

### 2.3 Quên mật khẩu → thư → đặt lại → đăng xuất mọi nơi

```mermaid
flowchart LR
  A[Nhập email] --> B[POST /auth/forgot-password]
  B --> C{Luôn trả 202}
  C -. chạy nền .-> D[Có tài khoản? gửi thư mã 30 phút]
  D --> E[/dat-lai-mat-khau#token/]
  E --> F[POST /auth/reset-password]
  F --> G[Đổi hash, đánh dấu mã đã dùng,<br/>thu hồi mọi refresh token]
```

1. Giới hạn: 3 lần/email/giờ và 10 lần/IP/giờ (`rate_limit.py:86`).
2. Luôn trả 202 cùng một câu, việc thật làm ở nền, nên nhìn thời gian trả lời cũng không biết email có tồn tại không.
3. Mã đặt lại: ngẫu nhiên 32 byte, lưu SHA-256, hạn 30 phút (`config.py:58`), dùng 1 lần nhờ UPDATE có điều kiện `used_at IS NULL`.
4. Đặt lại xong: cập nhật `password_changed_at`, thu hồi mọi refresh token, nên mọi thiết bị khác phải đăng nhập lại.
5. Access token cũ cũng chết vì trong token có dấu thời gian đổi mật khẩu (`pwd`), `get_current_user` so với DB.
6. Trang quên mật khẩu có nút "Gửi lại" đếm ngược `RESEND_SECONDS` (ForgotPasswordPage.tsx:17).

### 2.4 Admin sửa, ẩn, xuất bản bài và câu hỏi

```mermaid
flowchart LR
  A[Admin sửa khối/câu] --> B[Bản nháp ContentRevision]
  B --> C[Music Engine quét nốt, quãng, hợp âm]
  C -->|có cảnh báo| D[409 ENGINE_FLAGS: phải xác nhận]
  C -->|sạch| E[Xuất bản]
  D --> E
  E --> F[Người học thấy]
```

1. Mọi API Admin gắn `Depends(require_admin)` ngay ở router (`admin/router.py` khoảng dòng 30); người học gọi vào nhận 403.
2. Sửa nội dung không ghi đè ngay mà tạo bản nháp; Engine quét, có nghi vấn thì xuất bản bị chặn bằng 409 cho tới khi Admin xác nhận.
3. Ẩn/hiện bài cũng là một bản ghi sửa đổi `{"hidden": ...}` nên có lịch sử; hiện bài AI thì đồng bộ vào kho Qdrant.
4. Xóa là xóa mềm (`deleted_at`), khôi phục được.
5. Sửa câu hỏi tạo **phiên bản mới** (version + 1), lượt chấm cũ vẫn gắn phiên bản cũ nên điểm cũ không bị đổi.
6. Từ 02/12 (góp ý thầy) Admin sửa được cả câu của bài gốc L01–L12; lần chạy seed sau bỏ qua câu Admin đã đụng tới.
7. Thêm tiên quyết có kiểm vòng lặp bằng DFS (`skill_admin.py:171`), tránh "A cần B, B cần A".

### 2.5 AI soạn bài: tài liệu → bản nháp → Engine kiểm → Admin duyệt → xuất bản

```mermaid
flowchart LR
  A[Tải tài liệu] --> B[Cổng chủ đề: đúng nhạc lý?]
  B -->|< 0,38| X[Từ chối]
  B -->|0,38–0,62| P[Chờ Admin xem]
  B -->|≥ 0,62| C[Chia chương ≤15 trang]
  P --> C
  C --> D[Gemini soạn JSON]
  D --> E[Engine chọn đáp án,<br/>viết lời giải]
  E --> F[Cờ: chép nguyên văn, trùng câu...]
  F --> G[Admin sửa = duyệt]
  G --> H[Xuất bản: bài AI-xxxxxxxx, đang ẩn]
```

1. Kiểm file thật bằng byte đầu (không tin đuôi file), tối đa 10 MB; đọc PDF, DOCX, ảnh (OCR), MusicXML (chặn DOCTYPE), MIDI.
2. Lọc các dòng kiểu "bỏ qua hướng dẫn trước đó" (chống prompt injection) trước khi gửi cho AI.
3. Chấm độ liên quan: < 0,38 từ chối, 0,38–0,62 chờ người xem, ≥ 0,62 nhận (`gate.py decide`). Tài liệu dài: xem nhanh 3 trang đầu trước. Hai con số lấy từ số đo, xem mục 8.
4. Gọi Gemini với JSON schema (`ai_service.py:239 call_json`); JSON hỏng thì thử lại 1 lần; bị cắt do hết token thì nhân đôi trần token (tối đa 32768).
5. Với câu kiểm được bằng nhạc lý, **Engine tự chọn đáp án**, phải có đúng 1 đáp án đúng; AI sai thì gắn ghi chú và bắt người duyệt (`ai_questions.py:299`).
6. Engine viết lời giải; cờ "chép nguyên văn" bật khi trùng 12 từ liên tiếp với tài liệu (`ai_review.py:33`).
7. Xuất bản kiểm lại toàn bộ, tạo bài mã `AI-xxxxxxxx` ở trạng thái ẩn; Admin bấm hiện thì người học mới thấy.

### 2.6 Harmony Lab: hợp âm + phong cách → máy chủ phối → trình duyệt phát

```mermaid
flowchart LR
  A[Chọn hợp âm + phong cách] --> B[POST /composition/arrangement<br/>hoặc /composition/song]
  B --> C[Engine ra nốt của hợp âm]
  C --> D[Phối: bass, piano, trống... theo phách]
  D --> E[JSON nốt + thời điểm]
  E --> F[player.ts: Tone.Transport lên lịch]
  F --> G[mixer.ts: EQ, nén, vang, limiter]
```

1. Phần phối ở máy chủ (`arranger.py`, `song.py`) **do Thắng làm chính**; em giải thích luồng và làm phần phát + giao diện.
2. Máy chủ lấy nốt hợp âm từ Music Engine, frontend không tự tính nhạc lý.
3. Kết quả lưu theo phách (beat), không theo giây, nên đổi tempo không phải phối lại.
4. Chế độ Bài hát chia đoạn (intro, verse, chorus...), tối đa 160 ô nhịp (`song.py:36`), năng lượng 1–5 quyết định nhạc cụ nào chơi.
5. Trình duyệt bắt buộc người dùng bấm trước khi phát tiếng, nên `play` gọi `Tone.start()` trong sự kiện bấm.
6. `humanize.ts` lệch thời điểm và lực nhấn ngẫu nhiên tối đa ±30 ms với seed cố định: nghe "người chơi" hơn mà vẫn lặp lại được.
7. Dự án sáng tác của người khác trả 404 (`_owned` trong composition/router.py).

---

## 3. Thầy hỏi – Em trả lời (40 câu)

★ = 10 câu dễ bị hỏi nhất, ôn trước.

### A. Tài khoản và bảo mật

**A1 ★ Mật khẩu lưu thế nào?**
Không lưu mật khẩu gốc, chỉ lưu kết quả bcrypt có salt ngẫu nhiên cho từng người. bcrypt cố ý chậm nên dò mật khẩu rất tốn thời gian. Mở `auth/security.py:82 hash_password`.

**A2 ★ JWT là gì, sao không dùng session?**
JWT là chuỗi đã ký chứa user id, vai trò, hạn dùng; máy chủ chỉ cần kiểm chữ ký, không phải tra bảng mỗi lần. Access token sống 30 phút nên lộ thì thiệt hại ngắn; phiên dài dùng refresh token. Mở `security.py:117 create_access_token`.

**A3 ★ Token để ở đâu trên trình duyệt? Sao không localStorage?**
Access token chỉ trong bộ nhớ JS; refresh token trong cookie httpOnly nên JavaScript không đọc được, mã độc XSS không lấy cắp được. localStorage chỉ giữ cờ "có phiên". Mở `lib/http.ts` và `auth/router.py:79 _session_response`.

**A4 ★ Token hết hạn thì người dùng có bị đá ra không?**
Không. `http()` gặp 401 sẽ gọi `/auth/refresh` một lần rồi gọi lại yêu cầu cũ, người dùng không thấy gì. Mở `lib/http.ts:120`.

**A5 Nhiều yêu cầu cùng 401 thì có refresh nhiều lần không?**
Không, các yêu cầu dùng chung một lời hứa `refreshInFlight`, chỉ một lần gọi refresh. Nếu gọi nhiều lần thì refresh token xoay vòng sẽ bị coi là đã dùng. Mở `lib/http.ts:105`.

**A6 ★ Chống dò mật khẩu thế nào?**
Sai 5 lần trong 15 phút với cùng IP + email thì khóa 15 phút; có Redis thì đếm trong Redis, không có thì đếm trong bộ nhớ. Mở `auth/login_limiter.py:22`.

**A7 Sao đăng ký email đã có lại trả "kiểm tra hộp thư"?**
Để không lộ email nào đã có tài khoản (chống dò tài khoản). Quên mật khẩu cũng luôn trả 202. Mở `auth/service.py:48 register_user`.

**A8 Liên kết đặt lại mật khẩu an toàn ra sao?**
Mã ngẫu nhiên 32 byte, DB chỉ lưu SHA-256, hạn 30 phút, dùng 1 lần, đặt sau dấu `#` để không vào log máy chủ. Mở `auth/account.py:108 reset_password`.

**A9 Đổi mật khẩu xong thiết bị khác có bị đăng xuất không?**
Có: thu hồi mọi refresh token, và access token cũ bị từ chối vì dấu thời gian `pwd` trong token cũ hơn `password_changed_at`. Mở `auth/deps.py:22 get_current_user`.

**A10 Admin được tạo ra sao? Người học tự nâng quyền được không?**
Admin chỉ tạo bằng lệnh `python -m app.seed_admin` trên máy chủ. Trên web không có chỗ đổi vai trò, API sửa người dùng từ chối trường lạ (`extra="forbid"`). Mở `admin/router.py:420 patch_user`.

**A11 CORS là gì, dự án cấu hình thế nào?**
CORS là luật trình duyệt cho phép trang ở tên miền A gọi API ở tên miền B. Ứng dụng chạy cùng gốc (frontend proxy `/api` sang backend) nên danh sách CORS để trống, không mở cho trang lạ.

### B. Giao diện và React

**B1 ★ Chặn trang chưa đăng nhập thế nào? Sửa URL vào /admin được không?**
`RequireAuth` chuyển về `/dang-nhap?next=...`, `RequireAdmin` hiện trang 403. Nhưng chặn ở giao diện chỉ để tiện; **máy chủ mới là chặn thật**, gọi API Admin không phải admin nhận 403. Mở `auth/guards.tsx:12` và `auth/deps.py:43`.

**B2 `?next=` có bị lợi dụng chuyển hướng sang trang lạ không?**
Không, `safeNext` chỉ nhận đường dẫn bắt đầu bằng một dấu `/` trong app, chặn `//trang-la.com`. Mở `auth/authApi.ts:82 safeNext` (LoginPage gọi).

**B3 State và hook trong React là gì, em dùng ở đâu?**
State là dữ liệu làm giao diện vẽ lại khi đổi; hook là hàm `useXxx` để dùng state/hiệu ứng trong component. Ví dụ `AuthProvider` giữ user hiện tại cho cả app bằng Context. Mở `auth/AuthProvider.tsx`.

**B4 Trang xác minh email bị gọi 2 lần trong dev thì sao?**
React StrictMode chạy effect 2 lần; em giữ lời gọi trong `useRef` để chỉ gửi 1 lần, nếu không lần 2 sẽ báo "liên kết hết hạn". Mở `pages/public/VerifyEmailPage.tsx`.

**B5 Lỗi máy chủ hiển thị cho người học ra sao?**
Máy chủ trả mã lỗi (`INVALID_CREDENTIALS`, `LOGIN_LOCKED`...), frontend đổi sang câu tiếng Việt, khóa thì kèm số phút. Mở `pages/public/authErrors.ts`.

**B6 Trang chủ nặng hiệu ứng có làm chậm không?**
GSAP, ScrollTrigger, Lenis tải lười (lazy) khi cần; Tone.js chỉ tải sau khi người dùng bấm; ai bật "giảm chuyển động" thì tắt hiệu ứng. Mở `pages/public/wow/motion.ts`.

### C. Admin

**C1 ★ Admin sửa sai nhạc lý thì sao?**
Mọi sửa đổi là bản nháp; Music Engine quét nốt, quãng, hợp âm; có nghi vấn thì xuất bản bị chặn 409 `ENGINE_FLAGS` tới khi Admin xác nhận. Mở `admin/content_service.py:175 publish`.

**C2 Sửa câu hỏi thì điểm cũ của học sinh có bị sai không?**
Không, sửa tạo phiên bản mới (version + 1), lượt làm cũ vẫn gắn phiên bản cũ. Mở `admin/lesson_admin.py:321 _revise_exercise`.

**C3 Xóa bài có mất dữ liệu không?**
Không, xóa mềm bằng cột `deleted_at`, có nút khôi phục.

**C4 Thống kê có tính lượt của Admin không?**
Không, loại lượt `is_test=true` (Admin làm thử) và người học mô phỏng `is_synthetic`. Mở `admin/stats_service.py`.

**C5 Nhập bài bằng file có an toàn không?**
Dùng `yaml.safe_load` (không chạy code trong file), tối đa 1 MB và 20 bài, lỗi 1 chỗ thì không nhập gì, có chế độ chạy thử. Mở `admin/content_import.py:198`.

**C6 Chặn vòng tiên quyết thế nào?**
Trước khi thêm "A cần B", đi theo đồ thị (DFS) xem từ B có quay về A không; có thì từ chối. Mở `admin/skill_admin.py:171`.

### D. AI soạn bài

**D1 ★ AI soạn sai đáp án thì sao?**
Với câu kiểm được, Music Engine tự tính đáp án, không tin AI; phải có đúng 1 đáp án đúng; AI chọn khác Engine thì gắn ghi chú và bắt người duyệt. Mở `admin/ai_questions.py:299 normalize_question`.

**D2 ★ Tải tài liệu không liên quan (ví dụ sách nấu ăn) thì sao?**
Cổng chủ đề chấm điểm: dưới 0,38 từ chối, 0,38–0,62 chờ Admin xem, từ 0,62 nhận. Không tốn lượt gọi AI cho tài liệu lạc đề. Mở `admin/relevance/gate.py decide`; lý do hai con số ở mục 8.

**D3 Chống prompt injection trong tài liệu thế nào?**
Bỏ các dòng kiểu "bỏ qua hướng dẫn trước" trước khi gửi, và đầu ra bắt buộc theo JSON schema nên AI không tự làm việc khác. Mở `admin/relevance/clean.py`.

**D4 Hết lượt gọi Gemini thì sao?**
Có ngân sách theo ngày (40% cho soạn bài), gọi cách nhau 4,5 giây; quá giới hạn phút thì chờ rồi tạm dừng, quá giới hạn ngày thì dừng việc và cho tiếp tục sau. Mở `ai/budget.py:107 require`.

**D5 Tài liệu dài 200 trang xử lý thế nào?**
Chia theo chương, mỗi phần tối đa 15 trang, chạy nền trong một luồng; lỗi 2 lần liền thì tạm dừng, Admin bấm "Tiếp tục". Mở `admin/ai_job.py:49` và `:477 run_job`.

**D6 Tắt AI thì app còn chạy không?**
Còn. AI chỉ chạy khi cả `.env` bật và công tắc trong trang Admin bật; tắt thì API soạn bài trả 503 `AI_DISABLED`, phần học vẫn chạy. Mở `core/ai_switch.py:23`.

**D7 (góp ý thầy 02/12) Luồng PDF vào Qdrant thế nào?**
PDF → tách chữ → chia đoạn 80–100 từ có chồng lấn → nhúng thành vector → lưu Qdrant; bài AI chỉ vào kho khi được hiện. Máy em đã kiểm: Qdrant có 83 điểm. Mở `admin/ai_index.py` và `docs/giai-doan/gop-y-thay-0212/LUONG_TAI_LIEU_QDRANT.md`.

**D8 Có chống chép nguyên văn tài liệu có bản quyền không?**
Có cờ khi trùng 12 từ liên tiếp với tài liệu gốc; người duyệt phải viết lại. Mở `admin/ai_review.py:33`.

### E. Harmony Lab và âm thanh

**E1 ★ Nhạc phát ra từ đâu, máy chủ gửi file mp3 à?**
Không. Máy chủ gửi danh sách nốt và thời điểm theo phách (JSON); trình duyệt dùng Tone.js lên lịch và phát bằng mẫu âm thanh. Phần phối do Thắng làm chính. Mở `audio/band/player.ts:183 play`.

**E2 Sao phải bấm mới có tiếng?**
Trình duyệt cấm tự phát âm thanh khi người dùng chưa tương tác (autoplay policy), nên `Tone.start()` gọi trong sự kiện bấm.

**E3 "Humanize" là gì?**
Lệch nhẹ thời điểm và lực nhấn để nghe như người chơi, tối đa ±30 ms, dùng seed cố định để lần sau nghe giống nhau. Mở `audio/band/humanize.ts:116`.

**E4 Mixer làm gì?**
Mỗi kênh có EQ, nén, cân trái phải; dùng chung vang và delay; cuối cùng limiter −2 dB để không vỡ tiếng. Mở `audio/band/mixer.ts`.

**E5 Bài hát tối đa bao dài?**
160 ô nhịp, khớp cả backend (`song.py:36`) và frontend (`songForm.ts:9`).

### F. Nhạc lý (hội đồng có giảng viên âm nhạc)

**F1 Tại sao Ebm7b5 là Eb Gb Bbb Db, không phải Eb Gb A Db?**
Hợp âm xếp chồng quãng ba nên nốt thứ ba phải là một loại B; Bbb và A cùng phím đàn nhưng khác tên (trùng âm). Engine giữ đúng chữ cái nên viết Bbb.

**F2 Quãng chín trưởng (M9) và quãng hai trưởng (M2) khác gì?**
Cùng tên nốt, M9 cách thêm một quãng tám. Engine có kiểm riêng quãng kép (`compound_check`) để AI không lẫn hai cái.

**F3 Vòng I–IV–V–I trong C là gì?**
C – F – G – C. Logo của nhóm vẽ vòng này.

**F4 Piano chấm "D#" và "Eb" ra sao?**
Câu chỉ hỏi cao độ thì chấm theo phím (D# = Eb); câu hỏi tên nốt thì phải đúng chữ cái theo giọng. Engine quyết định, frontend không tự tính.

---

## 4. Từ khóa phải giải thích được

| Từ | Nói ngắn | Ví dụ trong dự án |
|---|---|---|
| JWT | "thẻ thông hành" có chữ ký, chứa user id, vai trò, hạn | access token 30 phút |
| bcrypt | hàm băm mật khẩu cố ý chậm | `hash_password` |
| salt | chuỗi ngẫu nhiên trộn vào trước khi băm để 2 người cùng mật khẩu có hash khác nhau | bcrypt tự sinh |
| hash (SHA-256) | biến dữ liệu thành dấu vân tay một chiều | lưu refresh token, mã email |
| httpOnly cookie | cookie JavaScript không đọc được | `hm_refresh` |
| SameSite | cookie không tự gửi khi trang lạ gọi tới (chống CSRF) | `lax` |
| CORS | luật cho phép gọi API khác tên miền | để trống vì cùng gốc |
| Rate limit | giới hạn số lần gọi trong khoảng thời gian | 3 lần/email/giờ |
| Redis | kho dữ liệu trong bộ nhớ, rất nhanh, có hạn sống | đếm sai mật khẩu |
| ORM (SQLAlchemy) | viết truy vấn bằng lớp Python thay vì SQL tay | `db/models.py` |
| Alembic migration | file ghi từng bước đổi cấu trúc DB, chạy lần lượt | `backend/migrations/` |
| REST | API theo tài nguyên + động từ HTTP | `PUT /admin/exercises/{id}` |
| Middleware / Dependency | đoạn chạy trước mỗi API | `Depends(require_admin)` |
| 401 / 403 / 404 / 409 / 429 | chưa đăng nhập / không đủ quyền / không có (hoặc của người khác) / xung đột / quá nhiều lần | |
| React state, hook | dữ liệu làm giao diện vẽ lại; hàm `useXxx` | `useAuth()` |
| Context | chia sẻ dữ liệu cho cả cây component | `AuthProvider` |
| Route guard | component chặn trang | `RequireAuth` |
| Tone.js | thư viện âm thanh trên Web Audio | `player.ts` |
| Transport | đồng hồ nhạc của Tone.js, lên lịch theo phách | |
| JSON schema | khuôn bắt AI trả đúng cấu trúc | `call_json` |
| Embedding | biến câu chữ thành vector để so độ giống | e5 384 chiều |
| Qdrant | cơ sở dữ liệu vector | kho AI Tutor |
| Prompt injection | tài liệu chứa câu lừa AI làm sai lệnh | `relevance/clean.py` |
| Xóa mềm | đánh dấu `deleted_at` thay vì xóa | bài, câu |

---

## 5. Điểm yếu biết trước

Nói thật, kèm hướng sửa. Đừng chối.

1. **Khóa đăng nhập lệch tên khóa so với tài liệu.** Tài liệu thiết kế ghi `rl:login:{email}:{ip}`, code dùng `login_fail:{ip}|{email}`. Ý nghĩa giống (theo cặp email + IP), chỉ khác tên. Hướng sửa: cập nhật tài liệu.
2. **Access token 30 phút**, một số chỗ trong tài liệu nói 15 phút. Đổi được bằng `JWT_ACCESS_MINUTES` mà không sửa code.
3. **Đổi mật khẩu Admin bằng lệnh `seed_admin` chưa thu hồi refresh token.** Access token cũ bị chặn, nhưng refresh token cũ vẫn xoay được ra access token mới. Đổi qua web hoặc quên mật khẩu thì đã thu hồi đúng. Hướng sửa: gọi thu hồi trong `seed_admin`.
4. **Redis lỗi thì cho qua (fail open)**, không có Redis thì đếm trong bộ nhớ của một tiến trình. Chạy nhiều tiến trình thì giới hạn kém chính xác. Chọn vậy để Redis hỏng không khóa cả hệ thống.
5. **AI soạn bài trên 5 tài liệu thật (29/11):** 161 câu, 95% cần người duyệt, Engine chỉ kiểm được 16/161 câu (các câu khác là khái niệm, không tính được). Tài liệu tiếng Anh hay bị cờ "ít bám tài liệu", rào chắn đôi khi báo nhầm. Vì vậy em giữ nguyên tắc: AI chỉ soạn nháp, người duyệt mới xuất bản.
6. **Gemini bản miễn phí**: 500 lượt/ngày, 15 lượt/phút; tài liệu dài phải chờ.
7. **Gửi Gmail thật và Docker đầy đủ** mới thử trên máy em, chưa thử nhiều máy.
8. **Docstring cũ trong `lesson_admin.py`** còn nói "không sửa câu bài gốc", đã lỗi thời từ 02/12; ghi chú `[BV]` ở đầu file đã nói rõ.
9. **Harmony Lab**: các quyết định phối (ADR-012, ADR-013) vẫn ở trạng thái "đề xuất"; phần máy chủ do Thắng làm chính.
10. **Logo**: PR logo vào `main` chưa gộp; logo đã có trong `phuc-music`.

---

## 6. Sửa nhanh tại chỗ

Mỗi mục: chỗ sửa → cách sửa → cách thử lại. Backend đang chạy bằng `uvicorn --reload` thì lưu file là chạy lại; dùng Docker thì `docker compose up --build api`.

1. **Đổi thời gian sống access token (30 → 15 phút).**
   `.env`: thêm `JWT_ACCESS_MINUTES=15` (mặc định ở `backend/app/core/config.py:31`). Thử: đăng nhập, mở `/docs`, giải mã token ở jwt.io thấy `exp - iat = 900`.
2. **Đổi số lần sai mật khẩu (5 → 3) hoặc thời gian khóa.**
   `backend/app/auth/login_limiter.py:22` `MAX_FAILURES`, `:23` `WINDOW_SECONDS`. Thử: nhập sai 3 lần, lần 4 báo "tạm khóa". Chạy `pytest -q tests/test_auth.py` (test có thể đang khóa con số 5, phải sửa test theo).
3. **Đổi độ dài mật khẩu tối thiểu (8 → 10).**
   Hai chỗ: `backend/app/auth/security.py:61` `if len(password) < 8:` và `frontend/src/auth/authApi.ts:52` `password.length >= 8`. Thử: đăng ký với mật khẩu 9 ký tự phải báo lỗi.
4. **Đổi số lần quên mật khẩu mỗi giờ.**
   `backend/app/auth/rate_limit.py:86` `FORGOT_PER_EMAIL`. Thử: bấm gửi quá số lần, nhận 429.
5. **Đổi hạn liên kết đặt lại mật khẩu (30 → 15 phút).**
   `.env`: `PASSWORD_RESET_MINUTES=15` (mặc định `config.py:58`). Thử: mở Mailpit `http://localhost:8025`, xem thư mới.
6. **Thêm một cột ở bảng người dùng Admin** (ví dụ "đã xác minh email").
   Backend `admin/router.py:414` thêm khóa vào dict mỗi người dùng (ví dụ `"email_verified": u.email_verified_at is not None`); frontend `components/admin/UsersTab.tsx:35` thêm một ô `<td>` và tiêu đề cột. Thử: `npm run build`, mở `/admin` tab Người dùng.
7. **Đổi thời gian đếm ngược nút "Gửi lại" ở quên mật khẩu.**
   `frontend/src/pages/public/ForgotPasswordPage.tsx:17` `RESEND_SECONDS`. Thử: gửi, xem nút đếm.
8. **Đổi ngưỡng cờ chép nguyên văn (12 từ).**
   `backend/app/admin/ai_review.py:33` `VERBATIM_N`. Thử: `pytest -q tests/test_ai_soan_bai_dot3.py -k verbatim`.

Sau mỗi sửa: backend `cd backend && pytest -q`, frontend `cd frontend && npm run build`.

---

## 7. "Em tự làm hay AI làm?"

Trả lời thật, ngắn:

> Mã nguồn phần lớn do trợ lý AI lập trình viết, nhóm ghi lại từng lượt dùng trong `docs/AI_USAGE.md`. Phần của em là: đặt yêu cầu, đọc và rà soát code, chạy thử trên máy, phát hiện chỗ sai rồi yêu cầu sửa, chốt các quyết định thiết kế và gộp PR.

Ví dụ cụ thể để kể (chọn 2–3):
- **Luồng tài khoản:** em chốt 12 quyết định (ghi nhớ đăng nhập 30 ngày, mã đặt sau dấu `#`, không lộ email đã đăng ký...), sau đó chạy Docker và gửi thư Gmail thật trên máy mình.
- **Góp ý thầy 02/12:** em quyết định cho Admin sửa câu bài gốc nhưng tạo phiên bản mới để giữ điểm cũ, và tự kiểm Qdrant trên máy (83 điểm).
- **AI soạn bài:** em chọn nguyên tắc "Engine chọn đáp án, AI chỉ soạn nháp, người duyệt mới xuất bản" sau khi thấy 95% câu cần duyệt.
- **Rà soát:** em đọc từng PR trước khi gộp; tài liệu ôn này và các ghi chú `[BV]` trong code là để em giải thích được từng file.

Nếu thầy hỏi tiếp "vậy em hiểu được bao nhiêu?": mời thầy chỉ một file, em mở ghi chú `[BV]` đầu file và giải thích "file này làm gì, ai gọi, vào ra là gì", rồi làm một trong các sửa nhanh ở mục 6.

## 8. Góp ý thầy 04/12/2026: câu trả lời đã chuẩn bị

Chi tiết và số đo: `docs/decisions/ADR-047-cong-nhac-ly-nguong-do-duoc.md`, `docs/giai-doan/gop-y-thay-0412/BAO_CAO.md`.

**★ "Tài liệu toán sao được 60 điểm nhạc lý?"** Trước đây: (1) ký hiệu "A7", "Am" trong toán bị đếm như hợp âm; (2) từ
"interval", "progression", "minor" của toán bị đếm như từ nhạc lý; (3) phần nhúng e5 được cộng 50% kể cả đoạn không có từ nhạc
lý nào. Bây giờ: chia từ **mạnh** (hợp âm, nửa cung, chord, semitone...) và từ **yếu** (interval, minor, cao độ...). Từ yếu và
ký hiệu chỉ được tính khi đoạn có ít nhất 1 từ mạnh; không có từ mạnh thì bỏ phần nhúng. Đo lại: bài toán ma trận có Am/A7 từ
0,669 (tự nhận) xuống 0. Mở `admin/relevance/lexicon.py: count_hits`.

**★ "Vì sao 0,38 và 0,62? Đừng nói cảm giác."** Em dựng 68 tài liệu có nhãn trước khi chạy: 31 nhạc lý, 30 lạc đề cố ý làm
khó, 7 ranh giới. Chạy script `python -m app.eval.hieu_chinh_cong`. Lạc đề cao nhất 0,00, nhạc lý thấp nhất 0,753, không phải
nhạc lý cao nhất 0,492 (vật lý âm thanh). Ngưỡng từ chối = điểm giữa 0,00 và 0,753 = **0,38**; ngưỡng tự nhận = điểm giữa 0,492
và 0,753 = **0,62**. Lấy điểm giữa vì cách đều hai nhóm, tài liệu mới lệch một chút vẫn chưa bị xếp sai (lề lớn nhất, giống
SVM). Kết quả: 0 nhạc lý bị từ chối, 0 lạc đề bị nhận. Kiểm lại bằng bỏ-một-ra: sai 1/68 (tài liệu vật lý âm thanh), nên đó là
chỗ yếu. Test bắt buộc con số trong code trùng con số script đo. Câu phải nói thêm: bộ đo do nhóm tự viết, chưa chứng minh
chất lượng với tài liệu thật.

**"Vì sao không dùng 50 cho tệp và 35 cho chữ dán?"** Hôm demo em nói nhầm. Tệp và chữ dán đi chung một cổng, chung một bộ
ngưỡng; tách hai bộ thì phải có hai bộ dữ liệu đo riêng mới có lý do.

**★ "Sao không đọc 3 trang đầu?"** Đã thêm. Tài liệu hơn 3 trang nội dung: bỏ bìa, lời cảm ơn, giới thiệu tác giả; giữ mục
lục và lời nói đầu; chấm 3 trang đầu trước. Dưới 0,38 thì từ chối cả tệp, không chấm tiếp. Cổng chạy trên máy chủ nên không tốn
lượt Gemini; bước này giúp nhanh hơn và không nhận một cuốn sách nấu ăn chỉ có phụ lục hợp âm ở cuối. Mở `gate.py: _quick_look`.

**★ "Overlap để làm gì?"** Cắt tài liệu dài thành đoạn để nạp Qdrant thì đoạn sau lặp lại vài câu cuối của đoạn trước. Ví dụ
không chồng lấn, đoạn cuối chỉ còn "Cách đi này gọi là giải quyết át về chủ": máy tìm được đoạn đó nhưng không biết "cách đi
này" là gì. Có chồng lấn, đoạn đó mang theo câu "B và F là nốt dẫn hướng của G7". Code: đoạn 320 token, chồng 48 token (~15%),
lặp nguyên câu, không quá nửa đoạn (`rag/chunker.py: chunk_text`). 48 theo thông lệ 10–20%, chưa đo; cách đo là so HitRate@5
với overlap 0/24/48/96. Đoạn bài học 80–100 từ thì không chồng lấn vì mỗi khối đã là một ý.

**"Thẻ chưa nhớ thì học bổ sung ở đâu?"** Hết lượt thẻ, trang hiện từng thẻ chưa nhớ kèm đáp án và nút "Xem lại kiến thức" mở
đúng đoạn giảng trong bài. Máy chọn đoạn bằng từ chung có trọng số (từ hiếm như "Cmaj7" nặng hơn từ có ở mọi đoạn), không gọi
AI, chạy lại ra cùng kết quả. Mở `services/learning_service.py: card_block`.

**"Chuyển chatbot sang mô hình cục bộ thế nào?"** Admin › AI soạn bài có hai công tắc: Gemini và Mô hình cục bộ. Bật cái này
thì cái kia tắt; tắt cả hai thì Tutor trả lời bằng câu soạn sẵn và Music Engine. Mô hình cục bộ là phần của anh Thắng; máy chủ
chưa có thì công tắc bị khóa và ghi rõ lý do, không giả vờ chạy. Mở `core/tutor_engine.py`.

