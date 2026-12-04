# [BV] File này: danh sách từ đặc trưng nhạc lý (Việt + Anh) và mẫu ký hiệu hợp âm/vòng hợp âm để đếm "độ nhạc lý" của đoạn chữ.
# [BV] Ai gọi: scorer.lexicon_score.
"""Từ vựng nhạc lý và hòa âm (Việt + Anh, không dấu, chữ thường) cho điểm liên quan v1.

Chọn từ ĐẶC TRƯNG của nhạc lý. Cố ý bỏ các từ chung như "nhạc", "bài hát", "nốt" riêng lẻ, "note", "key": chúng xuất hiện cả
trong tin tức, lời bài hát, công thức nấu ăn ("ghi chú", "nốt hương")."""

from __future__ import annotations

import re

from ...ai.tutor.bm25 import strip_accents

VI_TERMS = [
    "nhac ly", "hoa am", "hop am", "am giai", "nua cung", "cung nguyen", "giong truong", "giong thu", "chu am", "bac am",
    "khoa nhac", "khuong nhac", "dau thang", "dau giang", "dau hoa", "tiet tau", "quang ba", "quang nam", "quang bay",
    "quang tam", "chuyen giong", "dao hop am", "hop am bay", "hop am ba", "vong hop am", "tien trinh hop am",
    "ky hieu hop am", "so la ma", "chuc nang hoa am", "bac chu", "bac thuong", "dieu tinh", "voicing", "quang truong",
    "quang thu", "quang giam", "quang tang", "quang dung", "phach manh", "nhip phach",
    # Thêm 04/12/2026 (ADR-045): từ về nhịp và ký âm, để bài nhịp không bị chấm thấp khi bỏ ký hiệu thiếu ngữ cảnh.
    "so chi nhip", "o nhip", "nhip kep", "nhip don", "not den", "not trang", "not tron", "not moc", "cham doi",
    "khoa son", "khoa fa", "dau lang", "truong do", "dong ke phu", "am giai ngu cung", "ngu cung",
]
EN_TERMS = [
    "music theory", "harmony", "chord", "chords", "semitone", "semitones", "whole step", "half step", "tonic", "subdominant",
    "supertonic", "mediant", "submediant", "leading tone", "key signature", "triad", "triads", "seventh chord", "arpeggio",
    "cadence", "voicing", "voice leading", "melody", "octave", "accidental", "secondary dominant", "roman numeral",
    "time signature", "clef", "tonality", "modulation", "transposition", "enharmonic", "counterpoint", "chord progression",
    "guide tone", "ii-v-i", "tritone",
]
# Từ YẾU: có nghĩa nhạc lý nhưng cũng là từ thường của toán, thống kê, vật lý, đời sống (góp ý thầy 04/12/2026, ADR-045).
# Ví dụ: "interval" (khoảng nghiệm), "progression" (cấp số), "minor" (định thức con), "dominant" (trị riêng trội),
# "scale" (tỉ lệ), "mode" (yếu vị), "pitch" (bước ren), "flat"/"sharp", "staff" (nhân viên), "major" (ngành học).
WEAK_EN_TERMS = [
    "interval", "intervals", "scale", "scales", "dominant", "progression", "pitch", "sharp", "flat", "major", "minor",
    "diminished", "augmented", "mode", "modal", "rhythm", "tempo", "staff",
    "cao do",       # "cao độ" cũng là độ cao trong địa lý, vật lý
]
# Ký hiệu hợp âm viết tắt: Cmaj7, Dm7, G7, F#m7b5, Bb, Am...
_CHORD = re.compile(r"\b[A-G][#b]?(?:maj7|maj9|maj|m7b5|m7|m9|m6|m|dim7|dim|aug|sus[24]|add9|13|11|9|7|6)\b")
_ROMAN_PROG = re.compile(r"\b(?:i{1,3}|iv|v|vi{1,2}|vii)(?:7|maj7)?(?:\s*[-–→>]\s*(?:i{1,3}|iv|v|vi{1,2}|vii)(?:7|maj7)?){1,}\b", re.I)

WEAK_TERMS = WEAK_EN_TERMS
_STRONG = sorted(set(VI_TERMS + EN_TERMS), key=len, reverse=True)
_STRONG_RE = re.compile(r"\b(?:" + "|".join(re.escape(t) for t in _STRONG) + r")\b")
_WEAK_RE = re.compile(r"\b(?:" + "|".join(re.escape(t) for t in sorted(WEAK_TERMS, key=len, reverse=True)) + r")\b")
_WORD = re.compile(r"\w+", re.UNICODE)
MIN_STRONG = 1      # số từ mạnh tối thiểu trong đoạn để từ yếu và ký hiệu được tính


def hit_detail(text: str) -> dict[str, int]:
    """Đếm riêng từ mạnh, từ yếu và ký hiệu (hợp âm viết tắt, vòng số La Mã) để giải thích điểm cho Admin."""
    plain = strip_accents(text.lower())
    return {"words": len(_WORD.findall(plain)), "strong": len(_STRONG_RE.findall(plain)),
            "weak": len(_WEAK_RE.findall(plain)),
            "symbols": len(_CHORD.findall(text)) + len(_ROMAN_PROG.findall(text)) * 2}   # giữ hoa/thường: "Am7" khác "am"


def count_hits(text: str) -> tuple[int, int]:
    """Trả (số lần gặp từ khóa nhạc lý, số từ).

    Từ yếu và ký hiệu chỉ được tính khi cùng đoạn có ít nhất MIN_STRONG từ mạnh. Vì sao: "A7", "Am", "B6" cũng là tên ô,
    tên điểm, tên ma trận trong toán; "interval", "progression", "minor" là từ thường của toán. Một đoạn nhạc lý thật
    luôn có từ đặc trưng đi kèm (hợp âm, nốt, quãng, chord, semitone...), còn đoạn toán thì không (ADR-045)."""
    d = hit_detail(text)
    hits = d["strong"]
    if d["strong"] >= MIN_STRONG:
        hits += d["weak"] + d["symbols"]
    return hits, d["words"]
