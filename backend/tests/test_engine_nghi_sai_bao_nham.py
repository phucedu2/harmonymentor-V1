"""05/12/2026 (Phúc chốt 2A): nhãn "Engine nghi sai" báo nhầm ở khối #9 và #16 Bài 1.

Bộ quét đọc "F# (D–E–F là ba tên chữ cái)" và "F#: D–F#–A" thành "hợp âm F# gồm ...". Dãy nốt không mở đầu bằng
nốt gốc (và không nói shell/guide tone/voicing) thì không phải liệt kê hợp âm, nên không chấm."""

from __future__ import annotations

from app.admin.content_service import engine_report
from app.ai.tutor.guardrail import scan_reply
from app.content.curriculum_specs import LESSON_SPECS
from app.content.draft_specs import blocks_with_drafts


def _chords(text: str) -> list[tuple[str, str]]:
    return [(c.args["symbol"], c.status) for c in scan_reply(text) if c.tool == "get_chord_tones"]


def test_cau_trong_the_l01_f09_khong_bi_hieu_la_hop_am():
    assert _chords("Ví dụ quãng 3 trưởng trên D phải là F# (D–E–F là ba tên chữ cái); viết Gb thì thành quãng 4 giảm.") == []


def test_cau_trong_khoi_9_bai_1_khong_bi_hieu_la_hop_am():
    assert _chords("D major cần M3 nên F phải nâng thành F#: D–F#–A. D minor cần m3 nên giữ F tự nhiên: D–F–A.") == []


def test_loi_that_mo_dau_bang_not_goc_van_bi_bat():
    assert _chords("F#: F# A C#") == [("F#", "contradicted")]
    assert _chords("G7 = G B D F#") == [("G7", "contradicted")]
    assert _chords("Cmaj7 gồm C, E, G, B") == [("Cmaj7", "verified")]


def test_voicing_khong_mo_dau_bang_goc_van_duoc_cham():
    # Ngữ cảnh voicing/lược nốt: dãy được phép không mở đầu bằng gốc, nhưng nốt lạ vẫn sai.
    assert _chords("Voicing của Cmaj7: E G B") == [("Cmaj7", "verified")]
    assert _chords("Voicing của Cmaj7: E G Bb") == [("Cmaj7", "contradicted")]


def test_bai_1_khong_con_khoi_nao_engine_nghi_sai():
    l01 = next(s for s in LESSON_SPECS if s["id"] == "L01")
    flagged = [bid for bid, _, payload in blocks_with_drafts(l01) if engine_report(payload)["contradicted"]]
    assert flagged == []
