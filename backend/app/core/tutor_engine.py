# [BV] File này: chọn "bộ não" cho AI Tutor ngay trên trang Admin: Gemini (gọi mạng) hay mô hình cục bộ của Thắng (Qwen3-4B + QLoRA).
# [BV] Ai gọi: api/ai_tutor.provider_dep (mỗi câu hỏi) và admin/router (GET /admin/ai/status, PUT /admin/ai/tutor-engine).
# [BV] Thầy góp ý 04/12/2026: demo bằng Gemini trước rồi chuyển công tắc sang mô hình cục bộ để so câu trả lời.
"""Công tắc chọn mô hình cho AI Tutor (góp ý thầy 04/12/2026, Phúc chọn 10B: hai công tắc Gemini và mô hình cục bộ).

Ba trạng thái lưu ở bảng app_settings (khóa "tutor_engine"): "gemini", "local", "off" (Tutor chỉ trả lời bằng luật dự phòng).
Hai công tắc trên giao diện loại trừ nhau: bật cái này thì cái kia tắt, vì mỗi câu hỏi chỉ do MỘT mô hình trả lời (so sánh
công bằng và đếm lượt Gemini đúng). Chỉ áp dụng cho AI Tutor; AI soạn bài luôn dùng Gemini (mô hình cục bộ chưa được huấn
luyện để soạn bài). Công tắc AI toàn hệ thống (ai_switch) vẫn đứng trên: tắt nó thì Tutor không gọi mô hình nào.

Mô hình cục bộ là phần của Thắng (nhánh gop-thang-vao-phuc, PR #90): file `app/ai/tutor/qlora_provider.py` cùng hai biến
.env LOCAL_QLORA_ADAPTER_DIR và LOCAL_QLORA_SNAPSHOT_ROOT. Chưa có đủ thì công tắc "mô hình cục bộ" bị khóa và giải thích
lý do; KHÔNG giả vờ chạy (nguyên tắc 10)."""

from __future__ import annotations

import importlib.util
import os
import time
from typing import Any

SETTING_KEY = "tutor_engine"
ENGINES = ("gemini", "local", "off")
LOCAL_MODULE = "app.ai.tutor.qlora_provider"
_TTL = 5.0
_cache: dict[str, Any] = {"at": 0.0, "engine": None}


def env_default() -> str:
    """Khi Admin chưa chọn: theo .env TUTOR_LLM_PROVIDER của Thắng (local_qlora → local), mặc định Gemini."""
    raw = os.getenv("TUTOR_LLM_PROVIDER", "gemini").strip().lower()
    return "local" if raw in ("local", "local_qlora", "qlora") else "gemini"


def current() -> str:
    now = time.monotonic()
    if _cache["engine"] is not None and now - _cache["at"] < _TTL:
        return _cache["engine"]
    from ..db.models import AppSetting
    from ..db.session import SessionLocal
    engine = env_default()
    try:
        with SessionLocal() as db:
            row = db.get(AppSetting, SETTING_KEY)
            chosen = (row.value or {}).get("engine") if row is not None else None
            if chosen in ENGINES:
                engine = chosen
    except Exception:  # noqa: BLE001 - CSDL cũ chưa có bảng: giữ hành vi theo .env
        pass
    _cache.update(at=now, engine=engine)
    return engine


def reset_cache() -> None:
    _cache.update(at=0.0, engine=None)


def local_status() -> tuple[bool, str]:
    """(dùng được không, lý do tiếng Việt cho Admin)."""
    try:
        has_code = importlib.util.find_spec(LOCAL_MODULE) is not None
    except (ImportError, ValueError):
        has_code = False
    if not has_code:
        return False, "Máy chủ chưa cài phần chạy mô hình cục bộ."
    missing = [name for name in ("LOCAL_QLORA_ADAPTER_DIR", "LOCAL_QLORA_SNAPSHOT_ROOT") if not os.getenv(name)]
    if missing:
        return False, f"Chưa khai báo {', '.join(missing)} trong .env (đường dẫn adapter QLoRA và mô hình gốc)."
    return True, "Mô hình cục bộ sẵn sàng."


def local_provider(timeout_s: float):
    """Dựng provider của Thắng, cùng tham số như get_provider trên nhánh của Thắng. Thiếu gì thì trả None."""
    ok, _ = local_status()
    if not ok:
        return None
    from importlib import import_module

    cls = import_module(LOCAL_MODULE).LocalQLoRAProvider
    return cls(adapter_dir=os.environ["LOCAL_QLORA_ADAPTER_DIR"], snapshot_root=os.environ["LOCAL_QLORA_SNAPSHOT_ROOT"],
               wsl_python=os.getenv("LOCAL_QLORA_WSL_PYTHON", ""), timeout_s=timeout_s)
