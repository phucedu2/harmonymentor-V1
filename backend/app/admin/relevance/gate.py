# [BV] File này: quyết định cuối của cổng nhạc lý: điểm < 0,38 từ chối, 0,38–0,62 chờ Admin duyệt, ≥ 0,62 nhận (ADR-045).
# [BV] Tài liệu dài hơn 3 trang nội dung: xem nhanh 3 trang đầu (kể cả mục lục) trước; lạc đề thì từ chối luôn cả tệp.
# [BV] Ai gọi: ai_service._gate (tải file hoặc dán chữ).
# [BV] Vào → ra: chữ đã trích → GateResult (trạng thái, điểm, lý do tiếng Việt).
# [BV] Thầy hỏi "tải tài liệu đại số lên thì sao?" → điểm nhạc lý thấp → từ chối hoặc vào hàng chờ duyệt, không tới Gemini.
"""Cổng nhạc lý: tệp/chữ -> quyết định nhận / chờ duyệt / từ chối, kèm lý do tiếng Việt."""

from __future__ import annotations

from dataclasses import dataclass, field
from typing import Any

from ...core.ai_config import RelevanceConfig, relevance_config
from .clean import clean_text, strip_injection
from .errors import RelevanceError
from .extract import Extracted, extract, split_text
from .scorer import RelevanceScorer, default_scorer

ACCEPTED, PENDING, REJECTED = "accepted", "pending", "rejected"


@dataclass
class GateResult:
    status: str
    score: float
    reason_vi: str
    kind: str
    pages: list[str]                      # đã làm sạch; trang lạc đề đã bị bỏ trống
    detail: dict[str, Any] = field(default_factory=dict)


# [BV] Hai ngưỡng RELEVANCE_LOW = 0,38 và RELEVANCE_HIGH = 0,62 đo bằng app/eval/hieu_chinh_cong.py (lý do: ADR-045).
def decide(score: float, cfg: RelevanceConfig) -> str:
    if score < cfg.low:
        return REJECTED
    return PENDING if score < cfg.high else ACCEPTED


MAX_SCORED_CHUNKS = 150     # quá số đoạn này thì chấm theo trang để giữ thời gian xử lý
QUICK_PAGES = 3             # bước xem nhanh: số trang nội dung đầu (kể cả mục lục, lời nói đầu) đọc trước (góp ý thầy 04/12)
# Trang không mang nội dung chuyên môn: không tính vào điểm (kéo điểm sách nhạc lý xuống vô cớ). Mục lục và lời nói đầu
# VẪN tính vì chúng cho biết cả cuốn nói về gì.
NOT_CONTENT = {"trang bìa", "lời cảm ơn", "giới thiệu tác giả", "tài liệu tham khảo", "chỉ mục", "trang trống hoặc không có chữ"}


def content_pages(pages: list[str]) -> list[int]:
    """Chỉ số các trang có nội dung (bỏ bìa, lời cảm ơn, giới thiệu tác giả, tham khảo, chỉ mục, trang trống)."""
    from ..ai_job import skip_reason      # nhập muộn: ai_job nhập ai_service, ai_service nhập file này

    return [i for i, p in enumerate(pages) if p.strip() and skip_reason(i, p, set(), len(pages)) not in NOT_CONTENT]


def chunk_page(page: str, target: int = 200) -> list[str]:
    """Gộp các đoạn văn liền nhau thành khối cỡ ~target ký tự để chấm điểm từng khối (bắt được tài liệu lẫn lộn)."""
    chunks, cur = [], ""
    for para in (p.strip() for p in page.split("\n\n")):
        if not para:
            continue
        cur = f"{cur}\n\n{para}" if cur else para
        if len(cur) >= target:
            chunks.append(cur)
            cur = ""
    if cur:
        if chunks and len(cur) < target // 2:
            chunks[-1] = f"{chunks[-1]}\n\n{cur}"    # khối đuôi quá ngắn thì nối vào khối trước, tránh điểm nhiễu
        else:
            chunks.append(cur)
    return chunks


def _reason(status: str, score: float, cfg: RelevanceConfig, dropped: int, notes: list[str]) -> str:
    pct = round(score * 100)
    if status == REJECTED:
        text = (f"Nội dung không liên quan nhạc lý hoặc hòa âm (điểm {pct}/100, ngưỡng tối thiểu {round(cfg.low * 100)}). "
                "Hãy tải tài liệu về hợp âm, quãng, âm giai, nhịp, chức năng hòa âm...")
    elif status == PENDING:
        text = (f"Chưa chắc tài liệu này về nhạc lý (điểm {pct}/100, giữa {round(cfg.low * 100)} và {round(cfg.high * 100)}). "
                "Đã đưa vào hàng chờ duyệt: Quản trị viên xem lại rồi duyệt hoặc từ chối.")
    else:
        text = f"Tài liệu liên quan nhạc lý (điểm {pct}/100)."
    if dropped and status != REJECTED:
        text += f" Đã bỏ {dropped} đoạn không liên quan nhạc lý."
    return " ".join([text, *notes])


def _quick_look(non_empty: list[tuple[int, str]], scorer: RelevanceScorer, cfg: RelevanceConfig) -> tuple[float, list[int]] | None:
    """Điểm của QUICK_PAGES trang nội dung đầu (trung bình theo độ dài). Tài liệu không dài hơn thế thì không cần xem nhanh."""
    if len(non_empty) <= QUICK_PAGES:
        return None
    head = non_empty[:QUICK_PAGES]
    parts = [(c, scorer.score(c).value) for _, p in head for c in chunk_page(p)]
    weight = sum(len(c) for c, _ in parts)
    if not weight:
        return None
    return sum(len(c) * v for c, v in parts) / weight, [i for i, _ in head]


def evaluate(ex: Extracted, scorer: RelevanceScorer | None = None, cfg: RelevanceConfig | None = None) -> GateResult:
    cfg = cfg or relevance_config()
    scorer = scorer or default_scorer(cfg)
    notes = list(ex.notes)
    pages: list[str] = []
    removed = total_lines = 0
    for page in ex.pages:
        cleaned, dropped, lines = strip_injection(clean_text(page)[: cfg.max_text_chars])
        pages.append(cleaned)
        removed, total_lines = removed + dropped, total_lines + lines
    if total_lines and removed / total_lines > cfg.max_injection_line_ratio:
        raise RelevanceError("INJECTION", "Tài liệu chứa nhiều dòng giống chỉ dẫn điều khiển AI (ví dụ “bỏ qua chỉ dẫn trước”), không nhận.")
    if removed:
        notes.append(f"Đã bỏ {removed} dòng giống chỉ dẫn điều khiển AI.")

    non_empty = [(i, p) for i, p in enumerate(pages) if p.strip()]
    total_chars = sum(len(p) for _, p in non_empty)
    if not ex.music_native:
        keep = set(content_pages(pages))
        non_empty = [(i, p) for i, p in non_empty if i in keep] or non_empty
    if not ex.music_native and total_chars < cfg.min_chars:
        raise RelevanceError("TOO_SHORT", f"Chữ quá ngắn ({total_chars} ký tự) để đánh giá có liên quan nhạc lý hay không; cần ít nhất {cfg.min_chars} ký tự.")

    notes_quick: dict[str, Any] = {}
    if ex.music_native:
        # MusicXML/MIDI tự nó là dữ liệu âm nhạc: không cần đoán từ chữ mô tả.
        score, lex, emb, dropped_chunks, dropped_pages = 1.0, 1.0, None, 0, []
        lex_mean = 1.0
        page_scores = {i: 1.0 for i, _ in non_empty}
    else:
        quick = _quick_look(non_empty, scorer, cfg)
        if quick is not None and quick[0] < cfg.low:
            # Xem nhanh 3 trang nội dung đầu: lạc đề rõ thì từ chối cả tệp, không chấm các trang sau (ADR-045).
            q_score, q_pages = quick
            notes.append(f"Xem nhanh trang {', '.join(str(i + 1) for i in q_pages)}: điểm {round(q_score * 100)}/100, dưới ngưỡng "
                         f"{round(cfg.low * 100)} nên không chấm các trang sau.")
            detail = {"scorer": getattr(scorer, "name", "?"), "low": cfg.low, "high": cfg.high, "quick_score": round(q_score, 3),
                      "quick_pages": [i + 1 for i in q_pages], "dropped_pages": [], "dropped_chunks": 0,
                      "injection_lines_removed": removed, "notes": notes}
            reason = (f"Các trang đầu của tài liệu (gồm mục lục, lời nói đầu nếu có) không nói về nhạc lý (điểm {round(q_score * 100)}/100, "
                      f"ngưỡng tối thiểu {round(cfg.low * 100)}), nên từ chối cả tài liệu. Nếu chỉ một chương là nhạc lý, hãy dán riêng "
                      "chữ của chương đó.")
            return GateResult(REJECTED, round(q_score, 3), " ".join([reason, *notes[:-1]]), ex.kind, pages, detail)
        if quick is not None:
            notes_quick = {"quick_score": round(quick[0], 3), "quick_pages": [i + 1 for i in quick[1]]}
        chunked = {i: chunk_page(p) for i, p in non_empty}
        if sum(len(c) for c in chunked.values()) > MAX_SCORED_CHUNKS:      # tài liệu rất dài: chấm theo trang cho nhẹ
            chunked = {i: [p] for i, p in non_empty}
        raw = {i: [(c, scorer.score(c)) for c in cs] for i, cs in chunked.items()}
        scored: dict[int, list[tuple[str, float]]] = {i: [(c, sc.value) for c, sc in cs] for i, cs in raw.items()}
        lex_weight = sum(len(c) for cs in raw.values() for c, _ in cs)
        lex_mean = sum(len(c) * sc.lexicon for cs in raw.values() for c, sc in cs) / lex_weight
        weight = sum(len(c) for cs in scored.values() for c, _ in cs)
        score = sum(len(c) * v for cs in scored.values() for c, v in cs) / weight
        page_scores = {i: sum(len(c) * v for c, v in cs) / sum(len(c) for c, _ in cs) for i, cs in scored.items()}
        lex = emb = None
        dropped_chunks, dropped_pages = 0, []
    status = decide(score, cfg)
    if status in (ACCEPTED, PENDING) and not ex.music_native and lex_mean < cfg.lexicon_floor:
        status = PENDING      # điểm gộp cao nhờ nhúng nhưng gần như không có từ nhạc lý: để người duyệt quyết (ADR-043)
        notes.append(f"Điểm từ vựng nhạc lý quá thấp ({round(lex_mean * 100)}/100, sàn {round(cfg.lexicon_floor * 100)}) nên cần người duyệt kỹ.")
    if status != REJECTED and not ex.music_native:
        # Chỉ phần liên quan nhạc lý được giữ lại cho bộ sinh bài; đoạn lạc đề (ví dụ công thức nấu ăn) bị bỏ.
        for i, cs in scored.items():
            kept = [c for c, v in cs if v >= cfg.low]
            dropped_chunks += len(cs) - len(kept)
            pages[i] = "\n\n".join(kept)
            if not kept:
                dropped_pages.append(i + 1)
    detail = {"scorer": getattr(scorer, "name", "?") if not ex.music_native else "music-native",
              "low": cfg.low, "high": cfg.high, "lexicon": round(lex_mean, 3), "lexicon_floor": cfg.lexicon_floor, "page_scores": {str(i + 1): round(v, 3) for i, v in page_scores.items()},
              "dropped_pages": dropped_pages, "dropped_chunks": dropped_chunks, "injection_lines_removed": removed, "notes": notes,
              **notes_quick}
    return GateResult(status, round(score, 3), _reason(status, score, cfg, dropped_chunks, notes), ex.kind, pages, detail)


def evaluate_file(filename: str, data: bytes, scorer: RelevanceScorer | None = None, cfg: RelevanceConfig | None = None) -> GateResult:
    return evaluate(extract(filename, data), scorer, cfg)


def evaluate_pasted_text(text: str, scorer: RelevanceScorer | None = None, cfg: RelevanceConfig | None = None) -> GateResult:
    cfg = cfg or relevance_config()
    if not text or not text.strip():
        raise RelevanceError("FILE_EMPTY", "Chưa có chữ nào để đánh giá.")
    if len(text) > cfg.max_text_chars:
        raise RelevanceError("FILE_TOO_BIG", f"Chữ dán vào dài hơn {cfg.max_text_chars} ký tự.", 413)
    return evaluate(Extracted("paste", split_text(text)), scorer, cfg)
