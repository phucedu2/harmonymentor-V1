"""Góp ý thầy 04/12/2026 (Phúc 10B): hai công tắc Gemini / mô hình cục bộ (của Thắng) cho AI Tutor trên trang Admin."""

from __future__ import annotations

from dataclasses import replace as dc_replace

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import delete

from app.api import ai_tutor
from app.admin import router as admin_router
from app.core import ai_switch, tutor_engine
from app.db.models import AppSetting
from app.db.session import SessionLocal
from app.main import app
from tests.auth_helpers import auth
from tests.test_admin_quan_tri import make_user

A = "/api/v1/admin"


@pytest.fixture()
def client(monkeypatch):
    fake = dc_replace(ai_tutor.settings, ai_enabled=True, gemini_api_key="x")
    monkeypatch.setattr(ai_tutor, "settings", fake)
    monkeypatch.setattr(admin_router, "settings", fake)
    monkeypatch.delenv("TUTOR_LLM_PROVIDER", raising=False)
    tutor_engine.reset_cache()
    with TestClient(app) as c:
        yield c
    with SessionLocal() as db:
        db.execute(delete(AppSetting))
        db.commit()
    ai_switch.reset_cache()
    tutor_engine.reset_cache()


def _gemini_sentinel(monkeypatch):
    s = ai_tutor.settings
    sentinel = object()
    monkeypatch.setitem(ai_tutor._provider_cache, (True, True, s.gemini_model, s.gemini_fallback_model), sentinel)
    return sentinel


def test_mac_dinh_gemini_va_khoa_cong_tac_cuc_bo_khi_chua_co_code(client):
    h = auth(make_user("admin"), "admin")
    st = client.get(f"{A}/ai/status", headers=h).json()
    assert st["tutor_engine"] == "gemini" and st["gemini_ready"] is True
    assert st["local_ready"] is False and "chưa cài" in st["local_reason"]
    r = client.put(f"{A}/ai/tutor-engine", headers=h, json={"engine": "local"})
    assert r.status_code == 409 and r.json()["error"]["code"] == "LOCAL_MODEL_UNAVAILABLE"
    assert client.get(f"{A}/ai/status", headers=h).json()["tutor_engine"] == "gemini"


def test_tat_ca_hai_thi_tutor_chi_dung_luat_du_phong(client, monkeypatch):
    h = auth(make_user("admin"), "admin")
    sentinel = _gemini_sentinel(monkeypatch)
    assert ai_tutor.provider_dep() is sentinel
    assert client.put(f"{A}/ai/tutor-engine", headers=h, json={"engine": "off"}).status_code == 200
    assert ai_tutor.provider_dep() is None
    assert client.put(f"{A}/ai/tutor-engine", headers=h, json={"engine": "gemini"}).status_code == 200
    assert ai_tutor.provider_dep() is sentinel
    actions = [a["action"] for a in client.get(f"{A}/audit", headers=h).json()]
    assert "ai.tutor_engine.off" in actions and "ai.tutor_engine.gemini" in actions


def test_chon_mo_hinh_cuc_bo_khi_may_chu_da_san_sang(client, monkeypatch):
    h = auth(make_user("admin"), "admin")
    gemini, local = _gemini_sentinel(monkeypatch), object()
    monkeypatch.setattr(tutor_engine, "local_status", lambda: (True, "Mô hình cục bộ sẵn sàng."))
    monkeypatch.setattr(tutor_engine, "local_provider", lambda timeout_s: local)
    monkeypatch.setattr(ai_tutor, "_provider_cache", {k: v for k, v in ai_tutor._provider_cache.items()})
    assert client.put(f"{A}/ai/tutor-engine", headers=h, json={"engine": "local"}).status_code == 200
    assert ai_tutor.provider_dep() is local
    with SessionLocal() as db:
        assert db.get(AppSetting, "tutor_engine").value == {"engine": "local"}
    client.put(f"{A}/ai/tutor-engine", headers=h, json={"engine": "gemini"})
    assert ai_tutor.provider_dep() is gemini


def test_cong_tac_ai_toan_he_thong_van_dung_tren(client, monkeypatch):
    h = auth(make_user("admin"), "admin")
    _gemini_sentinel(monkeypatch)
    client.put(f"{A}/ai/switch", headers=h, json={"on": False})
    assert ai_tutor.provider_dep() is None


def test_gia_tri_la_va_nguoi_hoc_bi_chan(client):
    h = auth(make_user("admin"), "admin")
    assert client.put(f"{A}/ai/tutor-engine", headers=h, json={"engine": "gpt"}).status_code == 400
    assert client.put(f"{A}/ai/tutor-engine", headers=auth(make_user()), json={"engine": "off"}).status_code == 403


def test_env_cua_thang_lam_mac_dinh(monkeypatch):
    monkeypatch.setenv("TUTOR_LLM_PROVIDER", "local_qlora")
    assert tutor_engine.env_default() == "local"
    monkeypatch.setenv("TUTOR_LLM_PROVIDER", "gemini")
    assert tutor_engine.env_default() == "gemini"
