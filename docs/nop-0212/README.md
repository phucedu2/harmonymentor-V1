# HarmonyMentor AI: eProject Semester II submission (Group 2, class T3.2511.M0)

Supervisor: Mr. TRƯƠNG THÀNH TRUNG. Source snapshot: commit `b5a31b5`, branch `phuc-music`. Package date: 30/11/2026.

HarmonyMentor AI is an adaptive music-theory learning platform: lessons, exercises, mastery tracking, spaced review, a hybrid recommender, an AI Tutor that cites lessons and is checked by a deterministic Music Engine, and a composition lab.

## What is in this package

| Folder | Content |
|:--|:--|
| `01_Design_Review` | Review 01, 02 and 03 design documents (D1), Word and PDF |
| `02_Business_Analysis` | Business analysis (D2) |
| `03_User_Guide` | User guide for learners and administrators, light and dark screenshots (D3) |
| `04_Installation_Guide` | Installation guide with three install paths (D4) |
| `05_Database` | `HarmonyMentor_demo.sql` and `README_DB.md` (D5) |
| `06_Source_and_Docker` | Clean source zip, `docker-compose.release.yml`, `release.env.example`, offline image instructions (D6) |
| `07_AI_Models` | Model cards and datasheets (D7) |
| `08_Presentation` | Defence slides, in Vietnamese, 9 slides with speaker notes (D8) |
| `SUBMISSION_CHECKLIST.md` | Item, file, size, SHA-256, status, signer |

## Quickest way to run it (Windows, Docker Desktop)

1. Copy `06_Source_and_Docker\release.env.example` to `.env` next to `docker-compose.release.yml`, then set `DB_PASSWORD` and `JWT_SECRET` to long random values.
2. `docker compose -f docker-compose.release.yml pull` then `docker compose -f docker-compose.release.yml up -d` (images are public on GitHub Container Registry).
3. Load the demo database (`05_Database\README_DB.md`), restart the `api` container.
4. Open http://localhost:5173 and sign in with a demo account.

If there is no internet on the demo computer, use the offline images (Path C in the Installation Guide). Full details are in `04_Installation_Guide`.

## Honest notes

- All AI features that call Google Gemini are optional; with `AI_ENABLED=false` the whole learning loop works.
- Recommender and predictor measurements use simulated learners and have not proven quality with real learners.
- Items marked "to fill" in the checklist (student roll numbers, signatures, dates, real-Gemini screenshots) must be completed by the group before submission.
