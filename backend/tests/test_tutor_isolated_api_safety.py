"""Hồi quy HTTP tổng hợp cho luồng B (ADR-044): câu hỏi về bài học mà kho không có đoạn nào thì không gọi AI."""
import json
from types import SimpleNamespace
from uuid import uuid4

import pytest
from fastapi.testclient import TestClient


@pytest.fixture
def isolated_client(monkeypatch):
    from app.api import ai_tutor
    from app.db.models import User
    from app.db.session import SessionLocal
    from app.main import app
    from app.services import ai_tutor_service as ts
    from tests.auth_helpers import auth

    facts = SimpleNamespace(facts=[], context_note=None)
    lesson = SimpleNamespace(method="synthetic", best_score=0, fallback_reason=None)
    decision = SimpleNamespace(engine=facts, lesson=lesson, hits=[], flow="B", kind="unknown",
                               later_lesson=None, nearest_lesson=None, log=lambda: {})
    monkeypatch.setattr(ts, "decide", lambda *args, **kwargs: decision)
    monkeypatch.setattr(ts, "lesson_titles", lambda: {})
    monkeypatch.setattr(ts.supplemental, "answer", lambda question: None)
    monkeypatch.setattr(ts, "classify", lambda question: SimpleNamespace(intent="concept", confidence=1.0))
    app.dependency_overrides[ai_tutor.embedder_dep] = lambda: None
    with TestClient(app) as client:
        uid = "synthetic-" + uuid4().hex
        with SessionLocal() as db:
            # The application blocks login for is_synthetic=True; this account is still
            # entirely fabricated and exists only in the isolated test database.
            db.add(User(id=uid, display_name="Người thử tổng hợp", email=uid + "@example.test", is_synthetic=False))
            db.commit()
        yield client, auth(uid), app, ai_tutor
    app.dependency_overrides.clear()


def test_cau_hoi_bai_hoc_khong_co_doan_nao_khong_goi_ai_va_noi_ro_chua_duyet(isolated_client):
    """ADR-044: kho không có đoạn bài cho câu hỏi này, nên AI không được dựng câu trả lời "về bài học"."""
    from app.ai.tutor.llm import FakeProvider
    client, headers, app, ai_tutor = isolated_client
    response = json.dumps({"reply": "Bài học chưa có nội dung về fugue.", "citations": [],
                           "engine_claims": [], "hint_level": 0, "suggested_actions": [], "intent": "concept"},
                          ensure_ascii=False)
    provider = FakeProvider([response, response])
    app.dependency_overrides[ai_tutor.provider_dep] = lambda: provider
    result = client.post("/api/v1/chat/message", headers=headers,
                         json={"message": "Bài học của mình nói gì về fugue?"})
    assert result.status_code == 200, result.text
    data = result.json()
    assert provider.calls == []
    assert "chưa có nội dung đã duyệt" in data["reply"]
    assert data["citations"] == []
    assert data["fallback_reason"] == "not_approved"
