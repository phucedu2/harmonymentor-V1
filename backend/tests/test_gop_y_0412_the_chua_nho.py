"""Góp ý thầy 04/12/2026: thẻ chưa nhớ ở Luyện tập phải dẫn về đúng chỗ giảng trong bài (Phúc chọn 3A).

Khẳng định: mỗi thẻ có block_id thuộc chính bài đó, là khối giảng (không phải checkpoint/tóm tắt/khối nháp),
và vài thẻ tiêu biểu trỏ đúng đoạn dạy khái niệm."""

from __future__ import annotations

from uuid import uuid4

import pytest
from fastapi.testclient import TestClient

from app.db.models import Lesson, User
from app.db.session import SessionLocal
from app.main import app
from app.services.learning_service import _study_block, card_block
from tests.auth_helpers import auth

client = TestClient(app)


@pytest.fixture(autouse=True, scope="module")
def _schema():
    with TestClient(app):
        yield


def _user() -> str:
    uid = "fc4-" + uuid4().hex[:12]
    with SessionLocal() as db:
        db.add(User(id=uid, display_name="Thẻ chưa nhớ", role="learner"))
        db.commit()
    return uid


def test_moi_the_tro_ve_khoi_giang_cua_chinh_bai_do():
    uid = _user()
    for lesson in ("L01", "L02"):
        client.post(f"/api/v1/lessons/{lesson}/start", headers=auth(uid, "learner"))
    data = client.get("/api/v1/practice/flashcards", headers=auth(uid, "learner")).json()
    with SessionLocal() as db:
        for item in data["lessons"]:
            blocks = {b.id: b for b in db.get(Lesson, item["lesson_id"]).blocks}
            for card in item["cards"]:
                assert card["block_id"] in blocks, card
                assert _study_block(blocks[card["block_id"]])


@pytest.mark.parametrize(("lesson", "front", "expected"), [
    ("L01", "Dựng hợp âm F major (F trưởng): gồm những nốt nào?", "L01-B08"),   # 5. Hợp âm ba nốt
    ("L02", "Dựng hợp âm Cmaj7: gồm những nốt nào?", "L02-B05"),               # 4. Giải mã maj7, m7, 7, ø7
    ("L02", "Viết âm giai G major (G trưởng), đi lên, không lặp nốt", "L02-B02"),  # 1. Âm giai trưởng
])
def test_the_tieu_bieu_tro_dung_doan_day(lesson, front, expected):
    with SessionLocal() as db:
        card = next(r for r in db.get(Lesson, lesson).review_items if r.front.startswith(front[:25]))
        assert card_block(card.front + " " + card.back, db.get(Lesson, lesson).blocks) == expected


def test_khong_co_tu_chung_thi_khong_doan():
    with SessionLocal() as db:
        assert card_block("xyzzy qwerty", db.get(Lesson, "L01").blocks) is None
