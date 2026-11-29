"""Bài học gợi ý cho câu trả lời có dữ kiện Music Engine (28/11).

Trước đây "Bài gần nhất" lấy từ điểm khớp chữ (BM25), nên "Slash chord C/E là gì?" bị gợi ý L07 Jazz Tensions chỉ vì
trùng chữ. Khi câu hỏi có dữ kiện Engine, bài gợi ý lấy theo loại dữ kiện: dữ kiện -> kỹ năng -> bài có kỹ năng đó
trong curriculum_specs. Dữ kiện nào không ứng được với bài nào thì không gợi ý bài (không gợi ý còn hơn gợi ý sai)."""

from __future__ import annotations

from typing import Any, Sequence

_TRIADS = {"maj", "min", "dim", "aug"}
_SEVENTHS = {"7", "maj7", "m7", "m7b5", "dim7"}


def _skill(fact: dict[str, Any]) -> str | None:
    tool, args = fact.get("tool"), fact.get("args") or {}
    if tool == "get_chord_tones":
        from ...music_engine.chord import parse_chord_symbol
        try:
            kind = parse_chord_symbol(args.get("symbol", "")).type.id
        except Exception:  # noqa: BLE001 - ký hiệu Engine không đọc được thì không gợi ý
            return None
        if kind in _TRIADS:
            return "chord.triad_build"
        return "chord.seventh_build" if kind in _SEVENTHS else None
    if tool == "get_roman_numeral":
        return "roman.major_seventh" if args.get("mode", "major") == "major" else None
    if tool == "get_scale":
        return "scale.major" if args.get("scale_type") == "major" else None
    if tool == "identify_interval":
        return "interval.naming"
    return None


def lesson_for_skill(skill: str) -> str | None:
    """Bài đầu tiên (theo thứ tự) có kỹ năng này và đã nằm trong kho bài của chatbot."""
    from ...content.curriculum_specs import LESSON_SPECS
    from .router import knowledge_base

    in_kb = {c.lesson_id for c in knowledge_base()}
    for spec in sorted(LESSON_SPECS, key=lambda s: s.get("order", 0)):
        if spec["id"] in in_kb and skill in spec.get("skills", ()):
            return spec["id"]
    return None


def engine_lesson(facts: Sequence[dict[str, Any]]) -> str | None:
    """Bài cần học để hiểu mọi dữ kiện (bài muộn nhất). Một dữ kiện không ứng được bài nào -> None."""
    from ...content.curriculum_specs import LESSON_SPECS

    order = {s["id"]: s.get("order", 0) for s in LESSON_SPECS}
    lessons = []
    for fact in facts:
        skill = _skill(fact)
        lesson = lesson_for_skill(skill) if skill else None
        if lesson is None:
            return None
        lessons.append(lesson)
    return max(lessons, key=lambda lid: order.get(lid, 0)) if lessons else None
