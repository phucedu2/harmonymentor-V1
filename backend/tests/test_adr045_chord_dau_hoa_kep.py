"""ADR-045: ký hiệu hợp âm nhận nốt gốc/bass có dấu thăng kép (##) và giáng kép (bb)."""

from app.music_engine.chord import chord_tones, parse_chord_symbol


def test_goc_thang_kep_va_giang_kep():
    assert parse_chord_symbol("C##m7").root.name == "C##"
    assert parse_chord_symbol("Bbb").root.name == "Bbb"


def test_bass_giang_kep_va_cao_do_goc_khong_doi():
    assert parse_chord_symbol("Dbb7/Ab").symbol == "Dbb7/Ab"
    assert [n.name for n in chord_tones("Ebm7b5")] == ["Eb", "Gb", "Bbb", "Db"]   # ví dụ SRS 4.4.1 vẫn đúng
