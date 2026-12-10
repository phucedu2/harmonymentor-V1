"""ADR-043: sàn từ vựng của cổng nhạc lý, trần token khi JSON bị cắt, bỏ phần kiểm quãng khỏi câu về nhịp."""

import json

import pytest

from fastapi.testclient import TestClient

from app.admin import ai_questions as q
from app.admin import ai_service
from app.admin.relevance.extract import Extracted
from app.admin.relevance.gate import ACCEPTED, PENDING, evaluate
from app.admin.relevance.scorer import Score
from app.core.ai_config import RelevanceConfig

from app.main import app

ALGEBRA = ("Phương trình bậc hai là phương trình đa thức bậc hai. Nghiệm tìm bằng công thức nghiệm. "
           "Giải 2x + 3 = 11. Hàm số bậc nhất có hệ số góc không đổi, đồ thị là một đường thẳng. " * 4)


class _Fixed:
    name = "fixed"

    def __init__(self, value, lex):
        self.value, self.lex = value, lex

    def score(self, text):
        return Score(self.value, self.lex, None)


def _ex(text):
    return Extracted(pages=[text], kind="text", music_native=False, notes=[])


@pytest.fixture()
def db_ready():
    with TestClient(app):
        yield


def test_dai_so_diem_cao_nho_nhung_van_chi_cho_duyet():
    res = evaluate(_ex(ALGEBRA), _Fixed(0.9, 0.0), RelevanceConfig())
    assert res.status == PENDING
    assert "từ vựng" in res.reason_vi


def test_dai_so_diem_vua_phai_van_ghi_ly_do_tu_vung():
    res = evaluate(_ex(ALGEBRA), _Fixed(0.5, 0.0), RelevanceConfig())
    assert res.status == PENDING and "từ vựng" in res.reason_vi


def test_tai_lieu_nhac_ly_that_van_duoc_nhan():
    res = evaluate(_ex(ALGEBRA), _Fixed(0.9, 0.7), RelevanceConfig())
    assert res.status == ACCEPTED


@pytest.mark.parametrize("prompt,dropped", [
    ("Nhịp 6/8 có mấy phách mạnh trong một ô nhịp?", True),
    ("Ô nhịp 3/4 có bao nhiêu phách?", True),
    ("Quãng từ C lên E là quãng gì, trong ô nhịp 4/4?", False),
    ("Quãng C lên G là quãng mấy?", False),
])
def test_check_quang_lac_de_nhip(prompt, dropped):
    assert q.off_topic_check({"type": "interval", "lower": "C4", "upper": "C4"}, prompt) is dropped


def test_khong_dung_check_khac_loai():
    assert q.off_topic_check({"type": "scale", "tonic": "C", "scale_type": "major"}, "Nhịp 6/8 có mấy phách?") is False


class _CutThenOk:
    def __init__(self):
        self.tokens = []

    def generate(self, system, user, schema, max_output_tokens=None):
        from types import SimpleNamespace as NS

        self.tokens.append(max_output_tokens)
        if len(self.tokens) == 1:
            return NS(text='{"a": ', finish_reason="MAX_TOKENS", attempts=1)
        return NS(text=json.dumps({"ok": True}), finish_reason="STOP", attempts=1)


def test_json_bi_cat_thi_lan_hai_nang_tran_token(db_ready, monkeypatch):
    from app.db.session import SessionLocal

    monkeypatch.setattr(ai_service.budget, "require", lambda *a, **k: None)
    monkeypatch.setattr(ai_service.budget, "record_authoring", lambda *a, **k: None)
    provider = _CutThenOk()
    with SessionLocal() as db:
        raw, _, calls = ai_service.call_json(db, provider, None, ("t", "1"), "x", "s", "u", {}, max_tokens=8192)
    assert calls == 2 and raw == {"ok": True}
    assert provider.tokens == [8192, 16384]
