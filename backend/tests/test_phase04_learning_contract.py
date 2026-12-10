"""Phase 0.3/0.4 contract tests: Content -> Attempt -> ReviewState."""

from __future__ import annotations

from uuid import uuid4

from fastapi.testclient import TestClient

from app.db.models import User
from app.db.session import SessionLocal
from app.main import app
from tests.auth_helpers import answer_lesson_correctly, auth


def make_user() -> str:
    user_id = "test-" + uuid4().hex[:12]
    with SessionLocal() as db:
        db.add(User(id=user_id, display_name="Phase04 test user"))
        db.commit()
    return user_id


def test_lesson_index_and_lesson1_content_are_served_from_backend():
    with TestClient(app) as client:
        index = client.get("/api/v1/lessons")
        assert index.status_code == 200
        lessons = index.json()
        assert len(lessons) == 9
        l01 = next(x for x in lessons if x["id"] == "L01")
        assert l01["exercise_count"] == 12
        assert l01["review_item_count"] == 9  # + L01-F09 Đạt duyệt 05/12/2026
        assert l01["block_count"] == 15

        detail = client.get("/api/v1/lessons/L01")
        assert detail.status_code == 200
        body = detail.json()
        assert len(body["exercises"]) == 12
        assert len(body["review_items"]) == 9
        assert len(body["sources"]) == 4
        # Quiz answer keys are server-side only.
        assert "answer_key" not in detail.text
        assert "grader_config" not in detail.text


def test_attempt_contract_handles_exact_and_music_engine_grading():
    with TestClient(app) as client:
        user_id = make_user()

        good_interval = client.post("/api/v1/attempts", json={
            "exercise_version_id": "L01-Q01-v4", "answer": "M3"
        }, headers=auth(user_id))
        assert good_interval.status_code == 200
        assert good_interval.json()["correct"] is True

        wrong_case_is_wrong_quality = client.post("/api/v1/attempts", json={
            "exercise_version_id": "L01-Q01-v4", "answer": "m3"
        }, headers=auth(user_id))
        assert wrong_case_is_wrong_quality.status_code == 200
        assert wrong_case_is_wrong_quality.json()["correct"] is False

        good_chord = client.post("/api/v1/attempts", json={
            "exercise_version_id": "L01-Q02-v4", "answer": "G B D"
        }, headers=auth(user_id))
        assert good_chord.status_code == 200
        assert good_chord.json()["correct"] is True

        extra_note = client.post("/api/v1/attempts", json={
            "exercise_version_id": "L01-Q02-v4", "answer": "G B D D#"
        }, headers=auth(user_id))
        assert extra_note.status_code == 200
        assert extra_note.json()["correct"] is False
        assert extra_note.json()["primary_error"] == "EXTRA_TONE"


def test_complete_lesson_activates_review_states_idempotently():
    with TestClient(app) as client:
        user_id = make_user()
        answer_lesson_correctly(client, "L01", auth(user_id))
        first = client.post("/api/v1/lessons/L01/complete", json={}, headers=auth(user_id))
        assert first.status_code == 200
        body = first.json()
        assert body["status"] == "completed"
        assert body["activated_review_items"] == 9
        assert body["first_review_due_at"] is not None

        second = client.post("/api/v1/lessons/L01/complete", json={}, headers=auth(user_id))
        assert second.status_code == 200
        assert second.json()["activated_review_items"] == 9

        reviews = client.get("/api/v1/review/due", params={"include_future": "true"}, headers=auth(user_id))
        assert reviews.status_code == 200
        assert len(reviews.json()) == 9
        assert {x["review_item_id"] for x in reviews.json()} == {f"L01-F{i:02d}" for i in range(1, 10)}


def test_review_answer_follows_leitner_1_2_4_8_16_schedule():
    with TestClient(app) as client:
        user_id = make_user()
        answer_lesson_correctly(client, "L01", auth(user_id))
        client.post("/api/v1/lessons/L01/complete", json={}, headers=auth(user_id))

        result = client.post("/api/v1/review/L01-F01/answer", json={
            "answer": "M3", "rating": "auto", "response_time_ms": 1800
        }, headers=auth(user_id))
        assert result.status_code == 200
        body = result.json()
        assert body["correct"] is True
        assert body["rating_applied"] == "good"
        assert body["next_stage"] == 1
        assert body["leitner_box"] == 2
        assert body["interval_days"] == 2

        wrong = client.post("/api/v1/review/L01-F01/answer", json={
            "answer": "m3", "rating": "auto"
        }, headers=auth(user_id))
        assert wrong.status_code == 200
        body = wrong.json()
        assert body["correct"] is False
        assert body["rating_applied"] == "again"
        assert body["next_stage"] == 0
        assert body["interval_days"] == 1


def test_chord_inspector_contract_is_deterministic():
    with TestClient(app) as client:
        result = client.get("/api/v1/music/chords/inspect", params={"symbol": "G7", "key": "C"})
        assert result.status_code == 200
        body = result.json()
        assert body["notes"] == ["G", "B", "D", "F"]
        assert body["formula"] == ["1", "3", "5", "b7"]
        assert body["context"] == {"key": "C", "roman": "V7", "function": "dominant"}

        slash = client.get("/api/v1/music/chords/inspect", params={"symbol": "C/E", "key": "C"})
        assert slash.status_code == 200
        assert slash.json()["bass"] == "E"
        assert slash.json()["inversion"] == 1
