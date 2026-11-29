"""Bài gợi ý theo dữ kiện Engine và kiểm thuật ngữ "thứ cấp" / khẳng định "át phụ" (28/11, bước 2)."""
import logging

import pytest

from app.ai.tutor.guardrail import check_answer, scan_reply
from app.ai.tutor.lesson_map import engine_lesson
from app.ai.tutor.router import decide
from app.ai.tutor.terms import term_issue

logging.disable(logging.CRITICAL)


def _fact(tool, **args):
    return {"tool": tool, "args": args, "result": "x"}


# --- Bài gợi ý ------------------------------------------------------------------------------------

@pytest.mark.parametrize("facts,lesson", [
    ([_fact("get_chord_tones", symbol="C/E")], "L01"),         # hợp âm ba (có bass) -> L01, không phải L07
    ([_fact("get_chord_tones", symbol="Gm7")], "L02"),
    ([_fact("get_chord_tones", symbol="C"), _fact("get_chord_tones", symbol="G7")], "L02"),  # bài muộn nhất
    ([_fact("get_roman_numeral", key="F", chord="Gm7")], "L02"),
    ([_fact("get_scale", tonic="C", scale_type="major")], "L02"),
    ([_fact("identify_interval", lower="C", upper="E")], "L01"),
])
def test_engine_lesson(facts, lesson):
    assert engine_lesson(facts) == lesson


@pytest.mark.parametrize("facts", [
    [_fact("get_chord_tones", symbol="Csus4")],                       # chưa bài nào dạy sus
    [_fact("get_chord_tones", symbol="C"), _fact("get_chord_tones", symbol="Csus4")],
    [_fact("get_roman_numeral", key="A", chord="Am", mode="natural_minor")],
    [],
])
def test_engine_lesson_none_when_unmapped(facts):
    assert engine_lesson(facts) is None


@pytest.mark.parametrize("q,lesson", [
    ("Slash chord C/E là gì?", "L01"),          # trước đây gợi ý L07 Jazz Tensions
    ("Gm7 gồm những nốt nào?", "L02"),          # trước đây L07
    ("Cmaj7 khác C7 chỗ nào?", "L02"),          # trước đây L07
    ("Vì sao G7 muốn về C?", "L02"),
])
def test_router_points_to_engine_lesson(q, lesson):
    d = decide(q, None)
    assert d.engine.facts and d.nearest_lesson == lesson


@pytest.mark.parametrize("q,lesson", [("Voicing là gì?", "L08"), ("Secondary dominant là gì?", "L05")])
def test_router_without_engine_facts_unchanged(q, lesson):
    d = decide(q, None)
    assert not d.engine.facts and d.nearest_lesson == lesson


# --- Thuật ngữ "thứ cấp" --------------------------------------------------------------------------

def test_real_am7_reply_is_rejected():
    reply = ("Am7 là A–C–E–G. Đây là hợp âm thứ cấp của A minor, gồm nốt thứ 1, thứ 3, thứ 5 và thứ 7 "
             "của giọng A minor.")
    assert term_issue(reply)
    assert check_answer(reply, []).contradicted


@pytest.mark.parametrize("reply", [
    "Am7 là hợp âm thứ.",
    "Nốt thứ ba của Am7 là C.",
    "Hợp âm bậc 2 thường đi trước bậc 5.",
])
def test_normal_words_not_flagged(reply):
    assert term_issue(reply) is None


# --- Khẳng định "át phụ" ---------------------------------------------------------------------------

@pytest.mark.parametrize("reply,status", [
    ("Am7 là át phụ.", "contradicted"),                       # không phải hợp âm át
    ("G7 là át phụ trong giọng C.", "contradicted"),          # G7 thuận giọng C (V7)
    ("D7 là át phụ trong giọng C.", "unsupported"),           # đúng là V7/V, Engine chưa đặt tên -> không "đã kiểm"
    ("E7 là secondary dominant.", "unsupported"),
    ("Gm7 gồm G, Bb, D, F. Nó là át phụ.", "contradicted"),   # "Nó" = Gm7
])
def test_secondary_claims(reply, status):
    sec = [c for c in scan_reply(reply) if c.claimed.startswith("át phụ")]
    assert [c.status for c in sec] == [status]


def test_secondary_never_verified():
    assert not check_answer("D7 là át phụ trong giọng C.", []).all_verified
