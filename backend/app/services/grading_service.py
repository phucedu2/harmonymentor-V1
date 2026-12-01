"""Assessment adapter between persisted exercise contracts and deterministic graders."""

from __future__ import annotations

import re
import unicodedata
from dataclasses import dataclass, field
from typing import Any

from ..music_engine.grading import (grade_build_chord, grade_build_scale, grade_identify_chord, grade_identify_interval,
                                    grade_roman_numeral)
from . import answer_match


@dataclass
class GradeOutcome:
    correct: bool
    score: float
    primary_error: str | None
    feedback: str | None
    errors: list[dict[str, Any]] = field(default_factory=list)


def _strip_accents(text: str) -> str:
    return "".join(ch for ch in unicodedata.normalize("NFD", text) if unicodedata.category(ch) != "Mn")


# Người mới thường gõ "1 b3 5", "Gm7 C7 Fmaj7" hay "T → PD → D → T": cùng một chuỗi nhưng khác
# dấu nối. Câu có `sequence` so từng phần tử, `unordered` bỏ qua thứ tự (ví dụ cặp guide tone B, F).
_SEQUENCE_SPLIT = re.compile(r"\s+(?:và|va|and)\s+|\s*(?:->|=>|→|⇒|>|[,;/\s–—−-])\s*")

# Câu tự luận chấm theo từ khóa (contains_any) dễ chấm nhầm "không biết" là đúng vì có chữ "không".
_UNSURE_PHRASES = ("khong biet", "chua biet", "khong hieu", "khong nho", "ko biet", "k biet", "khong ro",
                   "dont know", "don't know", "idk", "not sure")


def _normalize_sequence(text: str, config: dict[str, Any]) -> str:
    parts = [part for part in _SEQUENCE_SPLIT.split(text) if part]
    if config.get("unordered"):
        parts = sorted(parts)
    return "-".join(parts)


def _normalize_text(value: Any, config: dict[str, Any]) -> str:
    text = str(value).strip()
    if config.get("normalize_dashes"):
        text = text.replace("–", "-").replace("—", "-").replace("−", "-")
    if config.get("normalize_accidentals"):
        text = text.replace("♭", "b").replace("♯", "#")
    if config.get("strip_accents"):
        text = _strip_accents(text)
    text = re.sub(r"\s+", " ", text)
    if not config.get("case_sensitive", False):
        text = text.casefold()
    if config.get("sequence") or config.get("unordered"):
        text = _normalize_sequence(text, config)
    return text


# Học sinh Việt Nam quen tên Đô–Rê–Mi; đổi sang tên chữ cái trước khi đưa cho Music Engine.
# Chỉ đổi tên gọi, không tính nhạc lý: dấu hóa vẫn do Engine kiểm.
_SOLFEGE = {"do": "C", "re": "D", "mi": "E", "fa": "F", "son": "G", "sol": "G", "la": "A", "si": "B"}
_SOLFEGE_RE = re.compile(r"^(do|re|mi|fa|son|sol|la|si)\s*(thang|giang|#|b|♯|♭)?$")


def _solfege_to_letter(token: str) -> str:
    # RS-19: dấu câu cuối ("Rê.", "La,") không thuộc tên nốt; bỏ đi để không báo lỗi khó hiểu.
    token = token.strip().rstrip(".,;:!?")
    match = _SOLFEGE_RE.match(_strip_accents(token).casefold().replace("đ", "d"))
    if not match:
        return token
    accidental = {"thang": "#", "giang": "b", "♯": "#", "♭": "b"}.get(match.group(2) or "", match.group(2) or "")
    return _SOLFEGE[match.group(1)] + accidental


def _split_notes(answer: Any) -> list[str]:
    if isinstance(answer, list):
        return [n for n in (_solfege_to_letter(str(x)) for x in answer) if n]
    if isinstance(answer, str):
        # "Rê thăng" là một nốt: nối tên Đô–Rê–Mi với dấu hóa viết bằng chữ trước khi tách.
        text = re.sub(r"\s+(thăng|giáng|thang|giang)\b", r"\1", answer.strip(), flags=re.IGNORECASE)
        # Viết liền "GBD" chỉ tách khi toàn chữ hoa (chữ b thường là dấu giáng, như "Bb").
        if re.fullmatch(r"(?:[A-G][#♯♭b]?)+", text) and len(text) > 2 and not re.fullmatch(r"[A-G][#♯♭b]?", text):
            return re.findall(r"[A-G][#♯♭b]?(?=[A-G]|$)", text)
        return [_solfege_to_letter(x) for x in re.split(r"[\s,;./+–—−-]+", text) if x]
    return []


def _structured_rubric(answer: Any, accepted: list[Any]) -> bool | None:
    """Rubric mà đáp án chấp nhận là danh sách nốt hoặc chuỗi chức năng: so theo nội dung, không theo chuỗi gõ."""
    if not accepted:
        return None
    note_sets = [answer_match.note_list(a) for a in accepted]
    if all(n is not None for n in note_sets):
        have = answer_match.note_list(answer)
        return have is not None and sorted(have) in [sorted(n) for n in note_sets if n]
    functions = [answer_match.function_tokens(a) for a in accepted]
    if all(f is not None for f in functions):
        have_f = answer_match.function_tokens(answer)
        return have_f is not None and have_f in functions
    return None


OPEN_RUBRIC = "open_rubric"


def is_open_question(strategy: str | None) -> bool:
    """Câu tự luận mở do AI soạn (ADR-028): chấm theo rubric, không có đúng/sai tất định, không tính mastery."""
    return strategy == OPEN_RUBRIC


def is_self_check(strategy: str | None, grader_config: dict[str, Any]) -> bool:
    """Thẻ ôn có ý mở (chấm theo từ khóa) để người học tự đánh giá sau khi lật thẻ; câu mở rubric cũng vậy."""
    return (strategy == "rubric" and grader_config.get("mode") == "contains_any") or is_open_question(strategy)


# HM-011 (RS-20): cách nhập hợp lệ do PHIÊN BẢN câu hỏi quyết định, không do trình duyệt tự khai.
PIANO_NAMES = ("C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B")   # đúng 12 tên VirtualPiano gửi


class InputRejected(ValueError):
    """Bài nộp bị từ chối trước khi chấm (422, không ghi lượt làm). `code` là mã lỗi API."""

    def __init__(self, code: str):
        super().__init__(code)
        self.code = code


def allowed_input_methods(options: list[str] | None, grader_config: dict[str, Any] | None) -> list[str]:
    """Có khai báo thì theo khai báo; không thì câu có lựa chọn là `choice`, còn lại là `text`."""
    declared = (grader_config or {}).get("allowed_input_methods")
    if declared:
        return [str(m) for m in declared]
    return ["choice"] if options else ["text"]


def validate_input(options: list[str] | None, grader_config: dict[str, Any] | None, answer: Any,
                   input_method: str | None) -> str:
    """Trả cách nhập hiệu lực (mặc định là cách đầu tiên được phép) hoặc ném InputRejected."""
    allowed = allowed_input_methods(options, grader_config)
    method = input_method or allowed[0]
    if method not in allowed:
        raise InputRejected("INPUT_METHOD_NOT_ALLOWED")
    if method == "choice" and not (isinstance(answer, str) and answer in (options or [])):
        raise InputRejected("ANSWER_NOT_IN_OPTIONS")
    if method == "multi_choice" and not (isinstance(answer, list) and answer and len(set(answer)) == len(answer)
                                         and all(isinstance(a, str) and a in (options or []) for a in answer)):
        raise InputRejected("ANSWER_NOT_IN_OPTIONS")
    if method == "piano":
        names = answer.split() if isinstance(answer, str) else None
        if not names or len(set(names)) != len(names) or any(n not in PIANO_NAMES for n in names):
            raise InputRejected("INVALID_PIANO_PAYLOAD")
    return method


def _grading_mode(grader_config: dict[str, Any], input_method: str | None) -> str:
    # Phím đàn không mang thông tin chính tả: phím giữa D và E vừa là D# vừa là Eb. Bài nộp bằng
    # piano chỉ chấm cao độ; chính tả tên nốt được chấm ở bài gõ chữ.
    if input_method == "piano":
        return "pitch_class_only"
    return grader_config.get("grading_mode", "strict_spelling")


def _option_feedback(grader_config: dict[str, Any], answer: Any) -> str:
    """Câu AI soạn có lời giải thích cho từng phương án sai (8A); câu chọn nhiều thì gộp lời của các phương án đã chọn."""
    notes = grader_config.get("option_feedback") or {}
    chosen = answer if isinstance(answer, list) else [answer]
    said = [notes[a] for a in chosen if isinstance(a, str) and notes.get(a)]
    return " ".join(said) if said else "Hãy nhớ lại khái niệm rồi thử lại."


def grade_payload(strategy: str, answer_key: dict[str, Any], grader_config: dict[str, Any], answer: Any,
                  input_method: str | None = None) -> GradeOutcome:
    if strategy == "music_engine":
        kind = grader_config.get("kind")
        mode = _grading_mode(grader_config, input_method)
        if kind == "build_chord":
            result = grade_build_chord(
                grader_config.get("symbol"),
                _split_notes(answer),
                grading_mode=mode,
                root_position_only=bool(grader_config.get("root_position_only", False)),
            )
        elif kind == "build_scale":
            result = grade_build_scale(
                grader_config.get("tonic"),
                grader_config.get("scale_type", "major"),
                _split_notes(answer),
                grading_mode=mode,
            )
        elif kind == "identify_interval":
            result = grade_identify_interval(grader_config.get("lower"), grader_config.get("upper"), str(answer).strip())
        elif kind == "identify_chord":
            result = grade_identify_chord(_split_notes(grader_config.get("notes", "")), str(answer).strip())
        elif kind == "roman_numeral":
            # "iim7" là cách jazz viết ii7 (chữ thường đã là thứ). "V 7" vẫn sai: nhóm chốt ở demo 10/11 là
            # ký hiệu phải viết liền, nên ở đây không bỏ khoảng trắng giữa số La Mã và chỉ số.
            typed = str(answer).strip()
            typed = re.sub(r"^([b#♭♯]?(?:vii|vi|iv|v|iii|ii|i))m7", r"\g<1>7", typed)
            # RS-21: IMaj7, IMAJ7, I△7 cùng nghĩa với Imaj7 (chữ hoa/thường của "maj" không mang nghĩa).
            typed = re.sub(r"^([b#♭♯]?(?:VII|VI|IV|V|III|II|I|vii|vi|iv|v|iii|ii|i))(?:[Mm][Aa][Jj]|△|Δ)7", r"\g<1>maj7", typed)
            result = grade_roman_numeral(
                grader_config.get("key"),
                grader_config.get("chord"),
                typed,
                mode=grader_config.get("mode", "major"),
            )
        else:
            return GradeOutcome(False, 0.0, "UNSUPPORTED_GRADER", "Dạng chấm bằng Music Engine này chưa được hỗ trợ.", [
                {"code": "UNSUPPORTED_GRADER", "kind": kind}
            ])
        errors = [{"code": e.get("code", "UNKNOWN"), **{k: v for k, v in e.items() if k != "code"}} for e in result.get("errors", [])]
        return GradeOutcome(
            correct=bool(result["correct"]),
            score=1.0 if result["correct"] else 0.0,
            primary_error=result.get("primary_error"),
            feedback=result.get("message_vi"),
            errors=errors,
        )

    if strategy == "exact":
        expected = answer_key.get("expected")
        if isinstance(expected, list) and grader_config.get("unordered"):
            # Câu chọn nhiều (ADR-028): đúng khi chọn ĐỦ và CHỈ các phương án đúng, thứ tự không quan trọng.
            got = answer if isinstance(answer, list) else [answer]
            correct = sorted(_normalize_text(x, {**grader_config, "unordered": False}) for x in got) == \
                sorted(_normalize_text(x, {**grader_config, "unordered": False}) for x in expected)
        elif isinstance(expected, list):
            got = answer if isinstance(answer, list) else _split_notes(answer)
            correct = [_normalize_text(x, grader_config) for x in got] == [_normalize_text(x, grader_config) for x in expected]
        elif not grader_config.get("case_sensitive") and (symbolic := answer_match.symbolic_equal(answer, expected)) is not None:
            # Ký hiệu hợp âm/số La Mã: giữ M/m và hoa/thường của số La Mã (RS-01), nhận cách viết khác (RS-02).
            correct = symbolic
        elif answer_match.is_formula(expected) and grader_config.get("sequence"):
            correct = answer_match.formula_tokens(answer) == answer_match.formula_tokens(expected)
        else:
            correct = _normalize_text(answer, grader_config) == _normalize_text(expected, grader_config)
            if not correct and not grader_config.get("case_sensitive", False):
                # "khong" cho đáp án "Không": gõ không dấu không làm đổi nghĩa câu trả lời chữ.
                correct = _strip_accents(_normalize_text(answer, grader_config)) == _strip_accents(_normalize_text(expected, grader_config))
        return GradeOutcome(
            correct=correct,
            score=1.0 if correct else 0.0,
            primary_error=None if correct else "INCORRECT_ANSWER",
            feedback="Chính xác." if correct else _option_feedback(grader_config, answer),
            errors=[] if correct else [{"code": "INCORRECT_ANSWER"}],
        )

    if strategy == "rubric":
        accepted = answer_key.get("accepted", [])
        got = _normalize_text(answer, grader_config)
        normalized = [_normalize_text(x, grader_config) for x in accepted]
        mode = grader_config.get("mode", "equals_any")
        structured = None if mode == "contains_any" else _structured_rubric(answer, accepted)
        if structured is not None:
            correct = structured
        elif mode == "contains_any":
            unsure = any(phrase in _strip_accents(got) for phrase in _UNSURE_PHRASES)
            correct = not unsure and any(candidate and candidate in got for candidate in normalized)
        else:
            correct = got in normalized
        return GradeOutcome(
            correct=correct,
            score=1.0 if correct else 0.0,
            primary_error=None if correct else "RUBRIC_MISS",
            feedback="Ý chính phù hợp." if correct else "Câu trả lời chưa nêu đúng ý chính của câu hỏi.",
            errors=[] if correct else [{"code": "RUBRIC_MISS"}],
        )

    return GradeOutcome(False, 0.0, "UNSUPPORTED_GRADING_STRATEGY", "Chiến lược chấm chưa được hỗ trợ.", [
        {"code": "UNSUPPORTED_GRADING_STRATEGY", "strategy": strategy}
    ])
