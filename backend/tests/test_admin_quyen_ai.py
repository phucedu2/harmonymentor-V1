"""PR 4 hoàn thiện Admin (ADR-036) và bỏ công tắc AI trên web (ADR-048, 04/12/2026)."""

from __future__ import annotations

from dataclasses import replace as dc_replace

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import delete

from app.api import ai_tutor
from app.admin import router as admin_router
from app.db.models import AppSetting
from app.db.session import SessionLocal
from app.main import app
from tests.auth_helpers import auth
from tests.test_admin_quan_tri import make_user

A = "/api/v1/admin"


@pytest.fixture()
def client():
    with TestClient(app) as c:
        yield c
    with SessionLocal() as db:
        db.execute(delete(AppSetting))
        db.commit()


def test_doi_vai_tro_qua_web_da_go(client):
    """ADR-036 bổ sung (27/11/2026, Phúc 1A): không còn nâng/hạ Quản trị viên qua web; khóa/mở khóa vẫn dùng được."""
    admin_id = make_user("admin")
    h = auth(admin_id, "admin")
    target = make_user()
    t = auth(target)
    for body in ({"role": "admin"}, {"role": "learner", "is_active": True}):
        assert client.patch(f"{A}/users/{target}", headers=h, json=body).status_code == 400
    assert client.get(f"{A}/stats", headers=t).status_code == 403   # vẫn là người học
    assert not [a for a in client.get(f"{A}/audit", headers=h).json() if a["action"] == "user.role"]
    assert client.patch(f"{A}/users/{admin_id}", headers=h, json={"role": "learner"}).status_code == 400
    assert client.patch(f"{A}/users/{target}", headers=h, json={}).status_code == 400
    r = client.patch(f"{A}/users/{target}", headers=h, json={"is_active": False})
    assert r.status_code == 200 and r.json()["role"] == "learner" and r.json()["is_active"] is False
    learner = auth(make_user())
    assert client.patch(f"{A}/users/{admin_id}", headers=learner, json={"is_active": False}).status_code == 403


def test_khong_con_cong_tac_ai_tren_web(client):
    """ADR-048 (04/12/2026, Phúc 1A): bỏ công tắc AI trên Admin; bật/tắt AI chỉ bằng AI_ENABLED trong .env."""
    h = auth(make_user("admin"), "admin")
    assert client.put(f"{A}/ai/switch", headers=h, json={"on": False}).status_code in (404, 405)
    status = client.get(f"{A}/ai/status", headers=h).json()
    assert "switch_on" not in status
    assert status["env_ready"] is False and status["enabled"] is False   # test chạy với .env không có khóa


def test_dong_cong_tac_cu_trong_csdl_bi_bo_qua(client, monkeypatch):
    """CSDL cũ có thể còn dòng ai_enabled = tắt (đã bấm "Tắt AI" trước ADR-048): AI vẫn theo .env, không bị khóa ngầm."""
    with SessionLocal() as db:
        db.add(AppSetting(key="ai_enabled", value={"on": False}))
        db.commit()
    sentinel = object()
    fake = dc_replace(ai_tutor.settings, ai_enabled=True, gemini_api_key="x")
    monkeypatch.setattr(ai_tutor, "settings", fake)
    monkeypatch.setattr(admin_router, "settings", fake)
    monkeypatch.setitem(ai_tutor._provider_cache, (True, True, fake.gemini_model, fake.gemini_fallback_model), sentinel)
    monkeypatch.setitem(admin_router._draft_provider_cache, (True, True, fake.gemini_model), sentinel)
    assert ai_tutor.provider_dep() is sentinel and admin_router.draft_provider_dep() is sentinel
    h = auth(make_user("admin"), "admin")
    assert client.get(f"{A}/ai/status", headers=h).json() == {"enabled": True, "env_ready": True}


def test_env_tat_ai_thi_khong_co_provider(monkeypatch):
    fake = dc_replace(ai_tutor.settings, ai_enabled=False, gemini_api_key="x")
    monkeypatch.setattr(ai_tutor, "settings", fake)
    monkeypatch.setattr(admin_router, "settings", fake)
    assert ai_tutor.provider_dep() is None and admin_router.draft_provider_dep() is None
