"""Góp ý thầy 02/12/2026: thẻ ghi nhớ tổng hợp ở Luyện tập (Phúc chọn A).

Khẳng định: chỉ trả thẻ của bài người học đã mở/hoàn thành; mỗi người chỉ thấy bài của mình; xem thẻ không tạo lịch ôn.
"""

from __future__ import annotations

from uuid import uuid4

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import func, select

from app.db.models import ReviewState, User
from app.db.session import SessionLocal
from app.main import app
from tests.auth_helpers import auth

client = TestClient(app)


@pytest.fixture(autouse=True, scope="module")
def _schema():
    with TestClient(app):
        yield


def make_user() -> str:
    user_id = "fc-" + uuid4().hex[:12]
    with SessionLocal() as db:
        db.add(User(id=user_id, display_name="Thẻ thử", role="learner"))
        db.commit()
    return user_id


def flashcards(uid: str) -> dict:
    res = client.get("/api/v1/practice/flashcards", headers=auth(uid, "learner"))
    assert res.status_code == 200
    return res.json()


def test_chua_hoc_bai_nao_thi_khong_co_the():
    assert flashcards(make_user()) == {"lessons": []}


def test_mo_bai_thi_co_the_cua_dung_bai_do():
    uid = make_user()
    assert client.post("/api/v1/lessons/L01/start", headers=auth(uid, "learner")).status_code in (200, 201)
    data = flashcards(uid)
    assert [x["lesson_id"] for x in data["lessons"]] == ["L01"]
    l01 = data["lessons"][0]
    assert l01["status"] == "started" and l01["order"] >= 1 and l01["cards"]
    assert all(c["front"] and c["back"] for c in l01["cards"])
    # Người khác chưa mở bài nào thì vẫn rỗng (lọc theo user_id từ token).
    assert flashcards(make_user()) == {"lessons": []}


def test_xem_the_khong_tao_lich_on():
    uid = make_user()
    client.post("/api/v1/lessons/L01/start", headers=auth(uid, "learner"))
    flashcards(uid)
    with SessionLocal() as db:
        assert db.scalar(select(func.count()).select_from(ReviewState).where(ReviewState.user_id == uid)) == 0


def test_can_dang_nhap():
    assert client.get("/api/v1/practice/flashcards").status_code == 401
