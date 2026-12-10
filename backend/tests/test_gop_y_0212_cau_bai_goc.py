"""Góp ý thầy 02/12/2026 (ADR-044, Phúc chọn A): Quản trị viên thêm/sửa/ẩn câu của bài gốc L01–L12.

Khẳng định: sửa = phiên bản mới (bản cũ giữ nguyên để chấm lượt cũ), giữ nguồn gốc câu, giữ luật chấm của bài gốc,
và seed chạy lại lúc khởi động KHÔNG ghi đè/bỏ ẩn/báo "mồ côi" các câu Quản trị viên đã đụng tới.
Dùng CSDL SQLite riêng cho mỗi test để không làm bẩn bài L08 của các test khác.
"""

from __future__ import annotations

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, select
from sqlalchemy.orm import Session, sessionmaker

from app.admin import lesson_admin as la
from app.content.seed_data import seed_initial_data
from app.content.versioning import current_version
from app.db.models import Base, Exercise, ExerciseVersion, User
from app.main import app
from tests.auth_helpers import auth


@pytest.fixture()
def db(tmp_path):
    engine = create_engine(f"sqlite:///{tmp_path / 'goc.db'}", future=True, connect_args={"check_same_thread": False})
    Base.metadata.create_all(engine)
    make = sessionmaker(bind=engine, autoflush=False, autocommit=False, expire_on_commit=False, class_=Session)
    with make() as session:
        seed_initial_data(session)
        session.add(User(id="admin-goc", display_name="Quản trị", role="admin"))
        session.commit()
        yield session
    engine.dispose()


def admin(db: Session) -> User:
    return db.get(User, "admin-goc")


def row(db: Session, lesson: str, ex_id: str) -> dict:
    return next(x for x in la.list_exercises(db, lesson)["exercises"] if x["id"] == ex_id)


def test_bai_goc_mo_form_khi_giu_duoc_luat_cham(db):
    data = la.list_exercises(db, "L08")
    assert data["editable"] is True
    assert row(db, "L08", "L08-Q01")["question"]["kind"] == "mcq"
    # Câu chấm kiểu riêng: không mở form (chỉ cho ẩn rồi thêm câu mới), để form không đổi luật chấm.
    assert row(db, "L08", "L08-Q03")["question"] is None


def test_sua_cau_goc_tao_phien_ban_moi_va_seed_khong_ghi_de(db):
    ex = db.get(Exercise, "L08-Q01")
    old = current_version(ex)
    q = dict(row(db, "L08", "L08-Q01")["question"])
    q["prompt"] = q["prompt"] + " (bản Quản trị viên sửa)"
    out = la.update_exercise(db, admin(db), "L08-Q01", q)
    assert out["version"] == old.version + 1
    new = current_version(db.get(Exercise, "L08-Q01"))
    assert new.prompt.endswith("(bản Quản trị viên sửa)")
    # Bản cũ còn nguyên để chấm lượt cũ (ADR-006).
    assert db.get(ExerciseVersion, old.id).prompt == old.prompt
    # Nguồn gốc giữ lại, thêm dòng Quản trị viên sửa (nguyên tắc 11); luật chấm giữ như bài gốc.
    sources = [p["source_id"] for p in new.provenance]
    assert [p["source_id"] for p in old.provenance][0] == sources[0] and len(sources) == len(old.provenance) + 1
    assert new.grading_strategy == old.grading_strategy and new.answer_key == old.answer_key
    assert {k: v for k, v in new.grader_config.items() if k not in la._FORM_ONLY_KEYS} == \
        {k: v for k, v in old.grader_config.items() if k not in la._FORM_ONLY_KEYS}
    assert new.kind == old.kind

    seed_initial_data(db)   # như lúc khởi động lại
    db.expire_all()
    ex = db.get(Exercise, "L08-Q01")
    assert current_version(ex).prompt.endswith("(bản Quản trị viên sửa)") and ex.prompt.endswith("(bản Quản trị viên sửa)")


def test_luu_khong_doi_gi_thi_khong_tao_phien_ban(db):
    before = current_version(db.get(Exercise, "L08-Q02")).version
    out = la.update_exercise(db, admin(db), "L08-Q02", row(db, "L08", "L08-Q02")["question"])
    assert out["version"] == before


def test_an_cau_goc_seed_khong_bo_an(db):
    la.retire_exercise(db, admin(db), "L08-Q03")
    seed_initial_data(db)
    db.expire_all()
    ex = db.get(Exercise, "L08-Q03")
    assert ex.deleted_at is not None and current_version(ex) is None
    assert "L08-Q03" not in {x["id"] for x in la.list_exercises(db, "L08")["exercises"]}


def test_them_cau_vao_bai_goc_seed_khong_bao_mo_coi(db):
    q = {"kind": "mcq", "level": "hieu", "skill_id": row(db, "L08", "L08-Q01")["skill_id"],
         "prompt": "Câu thêm của Quản trị viên: hợp âm G7 có mấy nốt?", "options": ["3", "4", "5", "6"], "answer": "4",
         "explanation": "Hợp âm bảy gồm bốn nốt: gốc, 3, 5 và 7."}
    out = la.add_exercise(db, admin(db), "L08", q)
    assert out["id"].startswith("L08-M")
    seed_initial_data(db)   # không raise SeedConflictError SEED_EXERCISE_MISSING
    db.expire_all()
    assert out["id"] in {x["id"] for x in la.list_exercises(db, "L08")["exercises"]}


def test_nguoi_hoc_khong_sua_duoc_cau():
    from uuid import uuid4
    from app.db.session import SessionLocal
    with TestClient(app) as client:
        uid = "hv-goc-" + uuid4().hex[:8]
        with SessionLocal() as main_db:
            main_db.add(User(id=uid, display_name="Học viên", role="learner"))
            main_db.commit()
        res = client.put("/api/v1/admin/exercises/L08-Q01", headers=auth(uid, "learner"), json={})
    assert res.status_code == 403


def test_cau_cua_nguoi_khac_khong_bi_seed_dung_toi(db):
    """Câu bài gốc chưa ai sửa vẫn được seed đồng bộ như cũ."""
    seed_initial_data(db)
    assert db.scalar(select(ExerciseVersion.id).where(ExerciseVersion.exercise_id == "L08-Q04")) is not None
