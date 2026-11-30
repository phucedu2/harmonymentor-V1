---
title: "Installation Guide"
subtitle: "Running HarmonyMentor AI on Windows with Docker (three install paths)"
doc_id: HM-IG-01
version: 1.0
date: 30/11/2026
---

# 1. Introduction

This guide explains how to install and start **HarmonyMentor AI** on a Windows computer. The system runs as six Docker containers started by one command. You can install it in three ways; choose the first one that works for you:

| Path | When to use it | Needs internet during install? |
|:--|:--|:--|
| **A. Registry pull** (recommended) | Normal case. Docker downloads two ready-made images from GitHub Container Registry. | Yes |
| **B. Build from source** | You want to inspect or change the code. Builds the images from the source zip. | Yes |
| **C. Offline images** | The demo computer has no internet. Images are loaded from two `.tar.gz` files. | Only for the base images, see 5.3 |

In every path the application is opened at **http://localhost:5173**. The AI features that call Google Gemini are optional; with `AI_ENABLED=false` the complete learning loop (lessons, exercises, mastery, recommendations, review cards, Harmony Lab, Admin) still works.

# 2. Requirements

| Item | Minimum | Notes |
|:--|:--|:--|
| Operating system | Windows 10 or 11, 64-bit | macOS and Linux also work with the same commands. |
| Docker | Docker Desktop 4.x with the WSL 2 backend | Check with `docker --version` and `docker compose version`. |
| Memory | 8 GB RAM (16 GB recommended) | Give Docker at least 4 GB (Docker Desktop, Settings, Resources). |
| Disk | 10 GB free | The two application images are about 1 GB compressed (about 3 GB unpacked, with the base images); the database is small. |
| Ports | 5173 (web), 8000 (API, local only), 8025 (Mailpit, local only) | Close other programs that use these ports. |
| Browser | Current Chrome, Edge or Firefox | The microphone feature needs permission in the browser. |

You do **not** need to install Python, Node.js or PostgreSQL. They run inside the containers.

# 3. Files in the submission package

| File | Purpose |
|:--|:--|
| `HarmonyMentor_source_b5a31b5.zip` | Clean source code (no secrets, no build folders). |
| `docker-compose.release.yml` | Compose file that runs the prebuilt images (Paths A and C). |
| `docker-compose.yml` (inside the zip) | Compose file that builds from source (Path B). |
| `release.env.example` | Template for the `.env` file. |
| `HarmonyMentor_demo.sql` | Demo database (12 lessons, 85 exercises, three demo accounts). |
| `harmonymentor-api-1.0.0.tar.gz`, `harmonymentor-web-1.0.0.tar.gz`, `SHA256SUMS.txt` | Offline images and their checksums (Path C). |

# 4. Common first steps

## 4.1 Unpack and open a terminal

1. Copy the whole package folder to a short path, for example `D:\HarmonyMentor`.
2. Open **PowerShell** and go to the folder: `cd D:\HarmonyMentor`.
3. Make sure Docker Desktop is running (the whale icon in the taskbar is steady, not animating).

## 4.2 Create the `.env` file

The file holds two required secrets. Create it from the template:

```powershell
Copy-Item release.env.example .env
python -c "import secrets; print(secrets.token_urlsafe(32))"   # run twice, one value per line below
notepad .env
```

If Python is not installed, use any long random text of 24 or more characters. Fill the file like this:

```text
DB_PASSWORD=<first random value>
JWT_SECRET=<second random value>
APP_ENV=development
AI_ENABLED=false
FRONTEND_BASE_URL=http://localhost:5173
```

Never share or commit the `.env` file. The package contains no real secret.

# 5. Installation paths

## 5.1 Path A — Registry pull (recommended)

The images are public, so no login is needed.

```powershell
docker compose -f docker-compose.release.yml pull
docker compose -f docker-compose.release.yml up -d
docker compose -f docker-compose.release.yml ps
```

The first start downloads about 1 GB (compressed; more after unpacking). Wait until `api` shows `healthy` (up to two minutes), then open **http://localhost:5173**. The images are:

- `ghcr.io/phucedu2/harmonymentor-api:1.0.0`
- `ghcr.io/phucedu2/harmonymentor-web:1.0.0`

The API creates the database tables and the lesson content automatically on the first start. To use the prepared demo data with demo accounts, continue with section 6.

## 5.2 Path B — Build from source

1. Unzip `HarmonyMentor_source_b5a31b5.zip` into an empty folder and open PowerShell there.
2. Copy the template and fill it as in 4.2: `Copy-Item .env.example .env`. Set `DB_PASSWORD` and `JWT_SECRET`; keep `AI_ENABLED=false` for a first run.
3. Build and start (about 10 to 20 minutes the first time, because the build downloads the e5 embedding model and the OCR packages):

```powershell
docker compose up --build -d
docker compose ps
```

4. Open **http://localhost:5173**. Stop with `docker compose down` (add `-v` to also delete the data).

If an antivirus tool inspects HTTPS traffic (for example Avast "HTTPS scanning"), turn that feature off while building, otherwise downloads inside the build can fail.

## 5.3 Path C — Offline images

Use this when the demo computer cannot reach GitHub. Prepare the files on a computer with internet, copy them with the package, then on the demo computer:

```powershell
# 1. verify the files were copied correctly (compare with SHA256SUMS.txt)
Get-FileHash .\harmonymentor-api-1.0.0.tar.gz -Algorithm SHA256
Get-FileHash .\harmonymentor-web-1.0.0.tar.gz -Algorithm SHA256

# 2. load the two application images
docker load -i .\harmonymentor-api-1.0.0.tar.gz
docker load -i .\harmonymentor-web-1.0.0.tar.gz

# 3. start without pulling
docker compose -f docker-compose.release.yml up -d --pull never
```

The compose file also uses four public base images (`pgvector/pgvector:pg16`, `redis:7-alpine`, `qdrant/qdrant:v1.12.4`, `axllent/mailpit:v1.33.1`). On a computer with no internet they must already exist in Docker. On the preparation computer run `docker compose -f docker-compose.release.yml pull`, then `docker save` for these four and `docker load` on the demo computer; or simply run Path A once before the demo day.

# 6. Load the demo database (optional but recommended)

The demo database gives you three ready accounts and a learner who already finished two lessons. With the containers running (any path), run from the package folder:

```powershell
docker compose -f docker-compose.release.yml exec -T db psql -U harmony -d harmony -v ON_ERROR_STOP=1 -q < HarmonyMentor_demo.sql
docker compose -f docker-compose.release.yml restart api
```

In Windows PowerShell the `<` redirection is not available. Use Command Prompt (`cmd`) for the first line, or this PowerShell form:

```powershell
Get-Content .\HarmonyMentor_demo.sql -Raw -Encoding UTF8 | docker compose -f docker-compose.release.yml exec -T db psql -U harmony -d harmony -v ON_ERROR_STOP=1 -q
docker compose -f docker-compose.release.yml restart api
```

For Path B replace `-f docker-compose.release.yml` with nothing (the default `docker-compose.yml`). Check the result:

```powershell
docker compose -f docker-compose.release.yml exec -T db psql -U harmony -d harmony -Atc "select count(*) from lessons"
```

The expected answer is `12`. The script replaces existing tables, so run it only on a database you can overwrite.

## 6.1 Demo accounts

| Role | E-mail | Password | State |
|:--|:--|:--|:--|
| Administrator | `admin.demo@harmonymentor.dev` | `Demo-Harmony-2026` | Full Admin area. |
| New learner | `learner.new@harmonymentor.dev` | `Demo-Harmony-2026` | No progress; shows the placement test. |
| Learner with progress | `learner.demo@harmonymentor.dev` | `Demo-Harmony-2026` | Placement test done, Lessons 1 and 2 completed, Lesson 3 started, review cards due. |

These accounts exist only for the demo. Change the passwords before any real use.

# 7. Optional features

## 7.1 AI Tutor and AI lesson drafting with Google Gemini

1. Create a free key in Google AI Studio (the free key allows about 30 questions per day in this project's setting).
2. Add to `.env`: `GEMINI_API_KEY=<your key>` and change `AI_ENABLED=true`.
3. Restart the API: `docker compose -f docker-compose.release.yml up -d api`.

Without a key everything else works; the AI Tutor answers from the built-in FAQ and local retrieval. The key is read only from `.env` and is never sent to the browser.

## 7.2 Search index for the AI Tutor (Qdrant)

The AI Tutor can retrieve lesson passages from the Qdrant container. Load the index once:

```powershell
docker compose -f docker-compose.release.yml exec api python -m app.rag.ingest --source lessons
```

The command is safe to repeat. If Qdrant is empty or unreachable, the API falls back to its built-in keyword search automatically.

## 7.3 E-mail (verification and password reset)

By default all e-mails go to **Mailpit**, a local mailbox at **http://localhost:8025**. Open it to click the verification or reset link. To use a real SMTP server set `EMAIL_BACKEND=smtp`, `SMTP_HOST`, `SMTP_PORT`, `SMTP_USER`, `SMTP_PASSWORD` and `EMAIL_FROM` in `.env`.

# 8. Daily operations

| Task | Command |
|:--|:--|
| Show status | `docker compose -f docker-compose.release.yml ps` |
| Show API log | `docker compose -f docker-compose.release.yml logs -f api` |
| Stop (keep data) | `docker compose -f docker-compose.release.yml down` |
| Stop and delete data | `docker compose -f docker-compose.release.yml down -v` |
| Back up the database | `docker compose -f docker-compose.release.yml exec -T db pg_dump -U harmony harmony > backup.sql` |

# 9. Troubleshooting

| Symptom | Cause | Fix |
|:--|:--|:--|
| `docker: error during connect` | Docker Desktop is not running. | Start Docker Desktop and wait until it is ready. |
| `Set DB_PASSWORD in the .env file` | `.env` missing or empty. | Do step 4.2. The file must be in the folder where you run the command. |
| `port is already allocated` (5173, 8000, 8025) | Another program uses the port. | Close it, or change the left number in the `ports:` line of the compose file. |
| Pull fails with `toomanyrequests` or `429` | Registry rate limit. | Wait a few minutes and run `pull` again, or use Path C. |
| `denied` when pulling the images | The package is private or you are logged in with another account. | Run `docker logout ghcr.io` and try again; the images are public. |
| Web page shows 502 or blank | The API is still starting. | Wait for `api` to become `healthy`; read `logs api`. |
| Cannot log in with a demo account | Demo SQL was not loaded. | Do section 6, then restart the API. |
| SQL load prints `syntax error` near a strange character | PowerShell converted the file encoding. | Use the `Get-Content ... -Encoding UTF8` form or run it from `cmd`. |
| Build fails while downloading packages | HTTPS scanning by antivirus, or no internet. | Disable HTTPS scanning during the build, or use Path A or C. |
| AI Tutor says the AI is unavailable | `AI_ENABLED=false` or key missing or daily limit reached. | Expected without a key. See 7.1. |
| No e-mail arrives | E-mails go to Mailpit, not to a real inbox. | Open http://localhost:8025. |
| Microphone note recognition does nothing | Browser permission denied. | Click the lock icon in the address bar and allow the microphone. |
| Very slow first lesson | Docker has too little memory. | Give Docker at least 4 GB in its settings. |

# 10. Uninstall

```powershell
docker compose -f docker-compose.release.yml down -v
docker image rm ghcr.io/phucedu2/harmonymentor-api:1.0.0 ghcr.io/phucedu2/harmonymentor-web:1.0.0
```

Then delete the package folder.
