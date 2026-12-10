# HarmonyMentor AI: nền tảng học nhạc lý thích ứng

> Nhánh chính là `main` (bản nộp cuối, tag `v1.0-nop-cuoi`, gộp từ `phuc-music` ngày 08/12/2026). Chạy: `cp .env.example .env`, điền `DB_PASSWORD` và `JWT_SECRET`, rồi `docker compose up --build` và mở http://localhost:5173. Báo cáo gộp: [`docs/giai-doan/gop-main/BAO_CAO.md`](docs/giai-doan/gop-main/BAO_CAO.md).

HarmonyMentor is evolving from a deterministic music-theory prototype into a source-grounded learning platform. Phase 2 adds the first interactive music layer and also fixes a pedagogical problem found during Phase 1 testing: Lessons 1-4 were structurally complete but too compressed for a true beginner.

## What changed in Phase 2

### 1. Beginner content hardening

Lessons 1-4 teach prerequisite vocabulary before assessing it. Phase 2.3 hardens Lesson 1 after browser testing showed that the previous version still over-relied on C-only examples and did not make interval-quality relationships explicit enough.

- Lesson 1 now begins with the physical piano layout, explicitly teaches that **E-F and B-C have no black key between them**, and defines semitone / whole tone before interval arithmetic.
- The spelling section first explains the everyday idea (one piano key can have two names) and only then introduces the terms `enharmonic` and `spelling`.
- Interval quality is taught as two families: `P` for 1/4/5/8 and the `m↔M` pair for 2/3/6/7, with an explicit `d ← standard → A` visual spectrum. Lesson 1 still practices only `M3`, `m3`, `P5`, `d5`, while `A5` appears only to explain augmented triads.
- Triads are built in two steps: choose the correct letter frame (C-E-G, D-F-A...) and then apply interval formulas. A shared 12-root selector updates interval examples, triad spelling, piano highlighting, notation, and audio; the lesson adds a tiered overview of 12 major + 12 minor tonic triads.
- The parallel comparison now keeps root C throughout: C major, C minor, C diminished.
- Free-response placeholders show format only and never reveal the current answer. Checkpoints use non-C examples and provide optional randomized practice across 12 roots / 24 major-minor tonic triads.
- Lesson 2 defines whole step vs half step, major-scale pattern, seventh-chord symbols, Roman numerals, and key/tonic context.
- Lesson 3 separates chord structure from harmonic function and defines tonic, predominant/subdominant, dominant, and progression.
- Lesson 4 defines ii-V-I, guide tones, voice leading, common tone, and voicing before keyboard work.

Nền tảng có từ trước (v0.4.0, CP1, Giai đoạn A–B):

- Music Theory Engine Python thuần (`backend/app/music_engine/`);
- regression fixes của Phase 0.2;
- FastAPI modular routers;
- SQLAlchemy 2 + Alembic;
- PostgreSQL target qua `DATABASE_URL`, SQLite fallback cho local/test;
- canonical source registry cho Open Music Theory, Working in Harmony, Terefenko Workbook và Trần Khải Hoàn;
- **26 skills + 36 prerequisite edges** trong Skill Graph;
- **8 lesson specifications** đã source-audit;
- **48 quiz + 64 flashcard/review item** đã viết lại, mỗi item có skill + grader contract + provenance;
- **Lessons 1–4** chạy thành learning vertical slice: theory blocks → 2 inline checkpoints → final quiz → progress → completion → review queue;
- Lessons 5–8 giữ ở mức `source_audited` specification, chưa đưa vào runtime exercise bank;
- versioned `ExerciseVersion` và persisted `Attempt`;
- item-level source provenance trong audited `ExerciseVersion` và `ReviewItem`;
- flashcard/review state theo mốc 1–3–7–14–30 ngày;
- backend contract cho `ChordInspector`;
- frontend `Dashboard / Learn / Practice / Composition Lab / Progress` (Giai đoạn B: thêm trang chủ, đăng nhập/đăng ký, route `/app/*`);
- `LearningOverview` tổng hợp LessonProgress + Attempt + ReviewState;
- ChordInspector UI tái sử dụng trong progression blocks;
- Dashboard/Learn/Progress đọc state thật từ backend;
- Learn runtime đọc lesson content từ Content Service thay vì TypeScript draft.

### 2. Virtual Piano V2

`frontend/src/components/music/VirtualPiano.tsx`

- click/tap playback;
- octave-aware scientific pitch names;
- optional note selection;
- target/error highlighting;
- black-key enharmonic labels such as `C#/Db`;
- explicit separation between sounding pitch and spelling-sensitive grading.

The legacy Practice page now reuses the same piano component. `frontend/src/Piano.tsx` stays as the small display-only SVG keyboard for the public home page.

### 3. Tone.js AudioEngine

`frontend/src/audio/AudioEngine.ts`

Current MVP capabilities:

- play a single note;
- play a chord;
- schedule chord progressions;
- BPM control;
- metronome;
- shared transport cleanup.

The current sound source is a Tone.js `PolySynth` fallback so the interaction works without shipping unverified audio assets. A self-hosted licensed piano sample set can replace this through a later sampler increment without changing lesson contracts.

### 4. VexFlow notation blocks

`frontend/src/components/music/NotationStaff.tsx`

Phase 2 supports simple SVG notation examples for:

- intervals;
- triads/seventh-chord examples;
- guide-tone examples.

The renderer is intentionally narrow. It is not a score editor.

### 5. Reusable music lesson blocks

`LessonRunner` now understands:

```text
THEORY
CALLOUT
GLOSSARY
NOTATION
PROGRESSION
PIANO
AUDIO
CHECKPOINT
SUMMARY
```

This keeps interactive music features data-driven instead of hard-coding a unique React page for every lesson.

### 6. ChordInspector audio

ChordInspector still obtains deterministic chord facts from the backend Music Theory Engine. Phase 2 adds audio preview while retaining:

- chord tones;
- formula;
- slash-bass information;
- Roman numeral/function when a key is provided.

## Runtime curriculum status

```text
L01 Foundation                    reviewed / runtime / Phase 2 enriched
L02 Major Scale & Seventh Chords reviewed / runtime / Phase 2 enriched
L03 Harmonic Function            reviewed / runtime / Phase 2 enriched
L04 ii-V-I & Voice Leading       reviewed / runtime / Phase 2 enriched
L05 Secondary Dominants          source_audited spec only
L06 Modal Interchange            source_audited spec only
L07 Tensions / Chord-Scale       source_audited spec only
L08 Jazz Piano Voicing           source_audited spec only
```

Current block counts for the runtime lessons:

```text
L01 12 blocks
L02 10 blocks
L03  9 blocks
L04 11 blocks
```

The assessment bank remains 48 quiz items and 64 review items across the eight audited specifications. Only L01-L04 are runtime-migrated.

## Curriculum sources

Canonical source policy remains in `backend/app/content/source_registry.py`.

- Open Music Theory v2: foundation, functional basics, jazz basics, and Pop concepts.
- Working in Harmony: academic cross-check for fundamentals, diatonic/chromatic harmony, and voice leading.
- Terefenko Jazz Theory Workbook: keyboard, ear-training, ii-V-I, chord-scale, voicing, and practice design.
- Tran Khai Hoan: Vietnamese jazz-harmony reference for function, tensions, secondary dominants, modal interchange, and voicing.

The canonical lesson data is `backend/app/content/curriculum_specs.py`. `content/curriculum/lesson_specs.json` is a generated review snapshot.

## Dependencies added in Phase 2

Frontend `package.json` now includes:

```text
tone 15.1.22
vexflow 5.0.0
```

`package-lock.json` was regenerated with these dependencies when v0.5.3 was merged into `main` (20/10/2026); use `npm ci`.

## Run locally

Backend:

```bash
cd backend
pip install -r requirements.txt
pytest -q
uvicorn app.main:app --reload
```

Nếu chưa có DB, app local tạo schema và seed `demo-user` + curriculum runtime L01–L04.

Đăng nhập (Giai đoạn B): mọi route có dữ liệu cá nhân cần Bearer token (ADR-004); đăng ký tài khoản ở trang `/dang-ky` của frontend. Tạo tài khoản quản trị:

```bash
cd backend
python -m app.seed_admin --email admin@example.com   # hỏi mật khẩu, hoặc đặt biến ADMIN_PASSWORD
```

Biến môi trường xem ở [`.env.example`](.env.example). Không đặt `JWT_SECRET` thì môi trường dev dùng khóa tạm (khởi động lại là access token cũ hết hạn, refresh cookie vẫn lấy lại phiên); `APP_ENV=production` bắt buộc có khóa.

Nếu bạn có file `backend/harmonymentor_dev.db` tạo trước Giai đoạn B, backend sẽ báo thiếu cột `users.email`: xóa file đó để tạo lại.

API docs: `http://127.0.0.1:8000/docs`

Frontend:

```bash
cd frontend
npm install
npm run build
npm run dev
```

The browser must receive a user gesture before Web Audio can start; clicking a piano/audio control provides that gesture.

Route frontend (Giai đoạn B): `/` trang chủ, `/dang-nhap`, `/dang-ky`, `/app` (tổng quan), `/app/hoc`, `/app/luyen-tap`, `/app/tien-do`, `/app/composition`, `/app/ho-so`, `/admin`. Mọi trang `/app/*` cần đăng nhập theo hợp đồng `docs/decisions/ADR-004-hop-dong-xac-thuc.md`; khi backend chưa có `/api/v1/auth/*` thì chỉ trang chủ dùng được.

## Chạy toàn bộ bằng Docker (Giai đoạn B)

Cần Docker Desktop (hoặc Docker Engine + Compose v2). Từ thư mục gốc repo:

```bash
cp .env.example .env          # rồi điền DB_PASSWORD (chuỗi bất kỳ), các biến khác để mặc định được
docker compose up --build
```

- Web: http://localhost:5173 (nginx phục vụ bản build Vite, chuyển `/api` sang dịch vụ `api` cùng origin).
- API docs: http://127.0.0.1:8000/docs (chỉ mở cho máy đang chạy).
- Tạo admin: `docker compose exec -e ADMIN_PASSWORD=<mật-khẩu> api python -m app.seed_admin --email admin@example.com`.
- Bảng độ trễ p95: `docker compose logs api --no-log-prefix | python scripts/p95.py`.
- Xóa sạch dữ liệu: `docker compose down -v`.
- Hộp thư thử (Mailpit): http://localhost:8025, nơi xem thư đặt lại mật khẩu, xác minh email khi chạy ở máy (xem mục dưới).

4 dịch vụ theo SRS 10.2: `db` (PostgreSQL 16 + pgvector, CSDL `harmony`), `redis` (bộ đếm khóa đăng nhập), `api` (chạy `alembic upgrade head` rồi uvicorn), `web` (nginx, cổng `5173:80`). `/health` trả 503 khi CSDL hoặc Redis lỗi; compose dùng nó để chờ `api` sẵn sàng rồi mới mở `web`.

## Cấu hình gửi email (quên mật khẩu, xác minh email, ADR-040)

HarmonyMentor **không bao giờ gửi mật khẩu qua email**. Thư chỉ chứa một liên kết dùng một lần để bạn tự đặt mật khẩu mới.

**Mặc định: Mailpit, không cần tài khoản thật.** `docker compose up` có sẵn dịch vụ `mailpit`. Mọi thư API gửi đi đều bị Mailpit giữ lại, không ra Internet. Mở http://localhost:8025 để đọc thư, bấm liên kết trong thư như thật. Cả nhóm dùng cách này để thử.

**Gửi thư thật qua Gmail** (khi demo cho người ngoài nhận thư). Làm một lần trên máy chạy Docker:

1. Tạo một tài khoản Gmail riêng cho dự án, ví dụ `harmonymentor.noreply@gmail.com`. Đừng dùng Gmail cá nhân.
2. Bật **Xác minh 2 bước** cho tài khoản đó: https://myaccount.google.com/security → "Xác minh 2 bước". Gmail chỉ cho tạo Mật khẩu ứng dụng khi đã bật bước này.
3. Mở https://myaccount.google.com/apppasswords, đặt tên ứng dụng "HarmonyMentor", bấm **Tạo**. Google hiện 16 ký tự (dạng `abcd efgh ijkl mnop`). Chép lại, bỏ dấu cách. Google chỉ hiện một lần.
4. Mở file `.env` ở thư mục gốc repo (KHÔNG phải `.env.example`) và điền:

   ```env
   EMAIL_BACKEND=smtp
   SMTP_HOST=smtp.gmail.com
   SMTP_PORT=587
   SMTP_USER=harmonymentor.noreply@gmail.com
   SMTP_PASSWORD=abcdefghijklmnop
   EMAIL_FROM=HarmonyMentor <harmonymentor.noreply@gmail.com>
   FRONTEND_BASE_URL=http://localhost:5173
   ```

5. Chạy lại: `docker compose up -d --build api`. Thử "Quên mật khẩu?" với email của bạn.

> **Cảnh báo:** `.env` chứa Mật khẩu ứng dụng, tương đương chìa khóa hộp thư. Không commit `.env` (đã có trong `.gitignore`), không dán vào chat hay ảnh chụp màn hình. Lộ thì vào https://myaccount.google.com/apppasswords xóa mật khẩu đó và tạo cái mới. Gmail giới hạn khoảng 500 thư/ngày.

Lỗi thường gặp: `535 Username and Password not accepted` là sai Mật khẩu ứng dụng hoặc chưa bật Xác minh 2 bước. Thư không tới thì xem `docker compose logs api` (log chỉ ghi người nhận đã che, không ghi liên kết). Liên kết trong thư trỏ về `FRONTEND_BASE_URL`, nên người nhận phải mở được địa chỉ đó (máy cá nhân thì chỉ chính máy đó mở được).

## PostgreSQL target (chạy backend ngoài Docker)

```bash
docker compose up -d db        # cần mở cổng: thêm ports: ["127.0.0.1:5432:5432"] cho dịch vụ db
cd backend
export DATABASE_URL='postgresql+psycopg://harmony:<DB_PASSWORD>@127.0.0.1:5432/harmony'
export AUTO_CREATE_SCHEMA=0
alembic -c alembic.ini upgrade head
uvicorn app.main:app --reload
```

Trong môi trường shared/production-like, dùng Alembic (`AUTO_CREATE_SCHEMA=0`) thay vì `create_all`.

## Kiểm thử (cập nhật Giai đoạn A, 18/10/2026)

Backend trên fresh SQLite, đã cài đủ `requirements.txt` (gồm `music21`):

```text
325 passed, 21 skipped   (27/10/2026, PR-3; 21 test PostgreSQL (HM-010 + migration PR-3) chạy khi có TEST_DATABASE_URL)
220 passed   (cũ: sau khi gộp v0.5.3 với Giai đoạn B, 20/10/2026; 191 passed trên PostgreSQL 16 ở Giai đoạn B)
```

CI GitHub Actions chạy lại toàn bộ trên mỗi PR, kể cả 21 test PostgreSQL; xem `docs/CI.md`.

Nếu không cài được `music21`, bộ đối chiếu music21 bị bỏ qua và số test sẽ ít hơn (ví dụ 113 passed, 1 skipped ở bản v0.4.0 gốc trước khi thêm test CP1).

Frontend: `cd frontend && npm ci && npm run build` **đạt** (Node 22, 20/10/2026, sau khi gộp v0.5.3 với Giai đoạn B; đã có `package-lock.json` mới gồm Tone.js và VexFlow).

## AI theo góp ý thầy T1–T6 (15/11/2026)

Bản đồ góp ý → việc đã làm: [`docs/AI_TEACHER_FEEDBACK_MAP.md`](docs/AI_TEACHER_FEEDBACK_MAP.md). Kịch bản demo 5 phút: [`docs/DEMO_5_PHUT.md`](docs/DEMO_5_PHUT.md). Sơ đồ pipeline chatbot: [`docs/AI_PIPELINE.md`](docs/AI_PIPELINE.md). Mô hình tự train: [`docs/MODEL_CARD.md`](docs/MODEL_CARD.md). Báo cáo từng cổng: `docs/giai-doan/gop-y-thay/`.

```powershell
docker compose up --build                                   # gồm dịch vụ Qdrant (nội bộ, không mở cổng)
docker compose exec api python -m app.rag.ingest --source all   # nạp bài học + tài liệu ở data/corpus/raw/
cd backend
python -m app.eval.run                                      # đo, ghi eval/report.md, lỗi nếu tụt so với baseline
python -m app.ml.relevance_train                            # train lại bộ phân loại liên quan nhạc lý
```

Mọi ngưỡng, tên mô hình, cấu hình Qdrant nằm ở `backend/app/core/ai_config.py`, ghi đè bằng biến môi trường (xem `.env.example`).

## Tài liệu phase

Báo cáo và nhật ký kiểm chứng của từng giai đoạn nằm trong [`docs/giai-doan/`](docs/giai-doan/), mỗi giai đoạn một thư mục con; mục lục ở [`docs/giai-doan/README.md`](docs/giai-doan/README.md). Kế hoạch và truy vết FR của Giai đoạn A: `docs/giai-doan/phase-A/PHASE_A_PLAN.md`, `docs/giai-doan/phase-A/PHASE_A_TRUY_VET_FR.md`.

Đặc tả dùng chung giữ ở `docs/`:

- `docs/CURRICULUM_SOURCE_MATRIX.md`
- `docs/LESSON_SPECIFICATIONS.md`
- `docs/SKILL_GRAPH.md`
- `docs/CP1_*.md` (minh chứng CP1)

## Next implementation gate

Do not move directly to the AI assistant until Phase 2 receives a local browser smoke test. The next gate is:

1. `npm install && npm run build` on the project machine;
2. visually verify VexFlow notation and Virtual Piano layout;
3. verify browser audio + metronome interaction;
4. only then proceed to Harmony Lab and the composition/backing-track layer.


## Phase 2.1 hotfix

Fixed a VexFlow 5 `IncompleteVoice` crash in lesson notation blocks by using `Formatter.FormatAndDraw`, added local notation fallback handling, and wrapped the lesson runtime in a React error boundary so a visualization failure cannot blank the entire app.

## Phase 2.3 Multi-key Lesson 1 hardening

Lesson 1 now uses one shared root selection across its interval, triad, notation, piano, and audio explorers. The selector exposes all 12 pitch positions and an explicit enharmonic spelling choice for black-key roots. The new 24-key overview is deliberately presented as **tonic triads representing 12 major + 12 minor keys**; the full concept of key/scale remains Lesson 2 material. Random practice is formative only and does not update mastery in this MVP.

The interval-quality explanation also avoids treating “bright/dark” as the definition of Major/Minor. `Major` and `Minor` are taught first as interval sizes, with any listening-color description framed only as a tendency.

## Phase 2.2 Lesson 1 pedagogy rewrite

The Lesson 1 content contract was rewritten from a zero-beginner perspective after usability testing. The rewrite keeps the existing 8-lesson MVP architecture but turns L01 into a scaffolded sequence with continuous section numbering, early piano visualization, explicit spelling rules, interval formulas required by triad construction, parallel-root triad comparison, and format-aware answer inputs. L01 exercise versions are published as `v4` so earlier attempts remain traceable.

Kế hoạch hiện hành là **Giai đoạn B–F** trong [`docs/giai-doan/phase-A/PHASE_A_PLAN.md`](docs/giai-doan/phase-A/PHASE_A_PLAN.md) (thay cho mục "Phase 2 — Interactive Music Layer" cũ). Hướng dẫn cho Claude Code nằm ở [`CLAUDE.md`](CLAUDE.md).
