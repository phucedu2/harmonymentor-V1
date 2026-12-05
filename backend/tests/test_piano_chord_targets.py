"""Bước piano dựng hợp âm (L02-B06) và bước "trước khi xem đáp án" (L03-B06), Thắng báo 04/12/2026.

Khóa các điều kiện để lỗi "không rải được nốt" không quay lại: hợp âm trong chord_targets do Music Engine đọc được,
bước không tô sẵn đáp án, và chấm theo cao độ chấp nhận mọi thế đảo/quãng tám.
"""

from app.content.curriculum_specs import LESSON_SPECS
from app.content.draft_specs import DRAFT_LESSON_SPECS
from app.music_engine import parse_chord_symbol
from app.music_engine.grading import grade_build_chord

ALL_BLOCKS = {b[0]: (b[1], b[2]) for spec in LESSON_SPECS + DRAFT_LESSON_SPECS for b in spec["blocks"]}


def test_l02_b06_dung_bon_hop_am_bay_bang_engine():
    kind, payload = ALL_BLOCKS["L02-B06"]
    assert kind == "piano" and payload["selection_mode"] is True
    assert payload["chord_targets"] == ["Cmaj7", "Dm7", "G7", "Bm7b5"]
    tones = {s: [str(n) for n in parse_chord_symbol(s).notes] for s in payload["chord_targets"]}
    assert tones == {"Cmaj7": ["C", "E", "G", "B"], "Dm7": ["D", "F", "A", "C"],
                     "G7": ["G", "B", "D", "F"], "Bm7b5": ["B", "D", "F", "A"]}
    # Không tô sẵn phím: người học tự tìm, chỉ thấy đáp án khi bấm "Xem đáp án".
    assert payload["highlight"] == []


def test_moi_chord_targets_deu_doc_duoc_bang_engine():
    for block_id, (kind, payload) in ALL_BLOCKS.items():
        for symbol in payload.get("chord_targets", []):
            assert kind == "piano", block_id
            assert parse_chord_symbol(symbol).notes, (block_id, symbol)


def test_cham_theo_cao_do_nhan_the_dao_va_bao_not_thieu():
    # Phím gửi về là tên thăng, bỏ quãng tám; thế đảo A–B–D–F vẫn là Bm7b5 (5A: thế nào cũng được).
    assert grade_build_chord("Bm7b5", ["A", "B", "D", "F"], "pitch_class_only")["correct"] is True
    missing = grade_build_chord("Bm7b5", ["B", "D", "F"], "pitch_class_only")
    assert missing["correct"] is False and "A" in missing["message_vi"]
    wrong = grade_build_chord("G7", ["G", "B", "D", "F#"], "pitch_class_only")
    assert wrong["correct"] is False and wrong["errors"]


def test_buoc_hua_xem_dap_an_phai_co_dap_an():
    for block_id, (kind, payload) in ALL_BLOCKS.items():
        if kind == "interactive" and "đáp án" in payload.get("title", "").lower():
            assert payload.get("answer"), block_id
    kind, payload = ALL_BLOCKS["L03-B06"]
    for symbol in payload["progression"]:
        assert parse_chord_symbol(symbol).notes
