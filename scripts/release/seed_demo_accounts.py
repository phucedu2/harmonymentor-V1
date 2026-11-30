"""Create the three demo accounts used by the submission package (admin, new learner, learner with progress).

    cd backend && python ../scripts/release/seed_demo_accounts.py --base-url http://127.0.0.1:8000
The script talks to a running API using real endpoints, with a fixed random seed so the result is repeatable.
Demo passwords are public by design (they only protect a local demo database).
"""
from __future__ import annotations

import argparse
import random
import sys
import uuid
from datetime import datetime, timezone
from pathlib import Path

import httpx
from sqlalchemy import select

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "backend"))
from app.auth.security import create_access_token, hash_password  # noqa: E402
from app.content.curriculum_specs import lesson_by_id  # noqa: E402
from app.db.models import User  # noqa: E402
from app.db.session import SessionLocal  # noqa: E402

DEMO_PASSWORD = "Demo-Harmony-2026"
ACCOUNTS = [
    ("admin.demo@harmonymentor.dev", "Demo Admin", "admin"),
    ("learner.new@harmonymentor.dev", "Demo Learner (new)", "learner"),
    ("learner.demo@harmonymentor.dev", "Demo Learner (in progress)", "learner"),
]


def correct_answer(item: dict):
    key = item["answer_key"]
    if "expected" in key:
        expected = key["expected"]
        return " ".join(expected) if isinstance(expected, list) else expected
    return key["accepted"][0]


def ensure_users() -> dict[str, str]:
    ids: dict[str, str] = {}
    now = datetime.now(timezone.utc)
    with SessionLocal() as db:
        for email, name, role in ACCOUNTS:
            user = db.scalar(select(User).where(User.email == email))
            if user is None:
                user = User(id=str(uuid.uuid4()), email=email, display_name=name)
                db.add(user)
            user.hashed_password = hash_password(DEMO_PASSWORD)
            user.role, user.is_active, user.email_verified_at = role, True, now
            db.flush()
            ids[email] = user.id
        db.commit()
    return ids


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--base-url", default="http://127.0.0.1:8000")
    args = parser.parse_args()
    rng = random.Random(20261130)
    ids = ensure_users()
    uid = ids["learner.demo@harmonymentor.dev"]
    headers = {"Authorization": f"Bearer {create_access_token(uid, 'learner')}"}
    spec_by_exercise = {x["id"]: x for lid in ("L01", "L02", "L03", "L04", "L05") for x in lesson_by_id(lid)["exercises"]}
    with httpx.Client(base_url=args.base_url + "/api/v1", headers=headers, timeout=60) as c:
        placement = c.get("/placement").json()
        answers = []
        for q in placement.get("questions", []):
            spec = spec_by_exercise.get(q["exercise_id"])
            if spec is None:
                continue
            right = correct_answer(spec)
            wrong_options = [o for o in (q.get("options") or []) if o != right]
            # Free-text questions reject unreadable input (422), so only multiple-choice items can be answered wrongly.
            answer = rng.choice(wrong_options) if wrong_options and rng.random() > 0.65 else right
            answers.append({"exercise_version_id": q["exercise_version_id"], "answer": answer})
        if placement.get("status") == "not_started":
            r = c.post("/placement/submit", json={"answers": answers, "confirm_retake": False})
            print("placement", r.status_code, len(answers), "answers", r.text[:200] if r.status_code != 200 else "")
        for lid in ("L01", "L02"):
            c.post(f"/lessons/{lid}/start")
            lesson = c.get(f"/lessons/{lid}").json()
            by_id = {x["id"]: x for x in lesson_by_id(lid)["exercises"]}
            for ex in lesson["exercises"]:
                wrong = [o for o in (ex.get("options") or []) if o != correct_answer(by_id[ex["id"]])]
                if wrong and rng.random() < 0.3:  # one wrong try first so mastery and review data look realistic
                    c.post("/attempts", json={"exercise_version_id": ex["version_id"], "answer": wrong[0]})
                r = c.post("/attempts", json={"exercise_version_id": ex["version_id"], "answer": correct_answer(by_id[ex["id"]])})
                assert r.status_code == 200, (ex["id"], r.text)
            print(lid, "complete", c.post(f"/lessons/{lid}/complete").status_code)
        c.post("/lessons/L03/start")
        due = c.get("/review/due").json()
        print("review due:", len(due) if isinstance(due, list) else due.keys())
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
