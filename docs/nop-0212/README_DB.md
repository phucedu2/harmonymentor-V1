# HarmonyMentor AI: demo database

| Item | Value |
|:--|:--|
| File | `HarmonyMentor_demo.sql` (plain-text `pg_dump`, UTF-8) |
| Engine | PostgreSQL 16 with the `pgvector` extension (image `pgvector/pgvector:pg16`) |
| Schema version | Alembic revision `c3d4e5f6a7b9` (head of the frozen snapshot, commit b5a31b5) |
| Database / user | `harmony` / `harmony` (password from `DB_PASSWORD` in `.env`) |
| Contains | Schema, lesson content, exercises, review items and three demo accounts with a small learning history |
| Does not contain | Real learners, real e-mail addresses, API keys, or any secret |

## Row counts (checked after a clean restore on 30/11/2026)

| Table | Rows |
|:--|--:|
| `lessons` | 12 |
| `skills` | 26 |
| `exercise_versions` (published exercises) | 85 |
| `lesson_blocks` | 115 |
| `review_items` (flash cards) | 70 |
| `users` | 4 (three demo accounts and one simulated learner) |
| `attempts` | 50 |

## Demo accounts

| Role | E-mail | Password |
|:--|:--|:--|
| Administrator | `admin.demo@harmonymentor.dev` | `Demo-Harmony-2026` |
| New learner (no progress, sees the placement test) | `learner.new@harmonymentor.dev` | `Demo-Harmony-2026` |
| Learner with progress (Lessons 1 and 2 done, Lesson 3 started, cards due) | `learner.demo@harmonymentor.dev` | `Demo-Harmony-2026` |

These accounts are for the demo only. Change the passwords before any real use.

## Restore

The script **replaces** existing tables. Run it only on a database you can overwrite. With the containers running (see the Installation Guide):

```powershell
# Windows PowerShell
Get-Content .\HarmonyMentor_demo.sql -Raw -Encoding UTF8 | docker compose -f docker-compose.release.yml exec -T db psql -U harmony -d harmony -v ON_ERROR_STOP=1 -q
docker compose -f docker-compose.release.yml restart api
```

```bash
# macOS / Linux / Command Prompt
docker compose -f docker-compose.release.yml exec -T db psql -U harmony -d harmony -v ON_ERROR_STOP=1 -q < HarmonyMentor_demo.sql
docker compose -f docker-compose.release.yml restart api
```

Check: `docker compose -f docker-compose.release.yml exec -T db psql -U harmony -d harmony -Atc "select count(*) from lessons"` must print `12`.

## Note on the data

The learning history of the demo accounts and the simulated learner is generated for demonstration. Any statistic computed from it shows how the algorithms behave and has not proven quality with real learners.
