"""Hiệu chỉnh ngưỡng cổng nhạc lý bằng số liệu (ADR-047, góp ý thầy 04/12/2026: "con số nào cũng được, phải có lý do").

Chạy (trong backend/, cần mô hình e5 như máy thật: python -m app.ai.local_embedder download):
    python -m app.eval.hieu_chinh_cong                      # in bảng, ghi eval/cong_nhac_ly/ket_qua.json
    python -m app.eval.hieu_chinh_cong --nhan truoc         # ghi ket_qua_truoc.json (dùng khi chạy trên code cũ để so)

Cách chọn ngưỡng (giải thích đầy đủ ở docs/decisions/ADR-047):
  - Hai loại sai có giá khác nhau. NHẬN NHẦM tài liệu lạc đề: Gemini soạn bài sai chủ đề, tốn lượt, người học thấy bài lạ.
    TỪ CHỐI NHẦM tài liệu nhạc lý: Admin mất tài liệu tốt, không có nút duyệt lại. Vùng giữa ("chờ duyệt") là nơi người quyết.
  - LOW (dưới thì từ chối) phải nằm giữa điểm cao nhất của tài liệu LẠC ĐỀ và điểm thấp nhất của tài liệu NHẠC LÝ.
  - HIGH (từ đó trở lên thì tự nhận) phải cao hơn mọi tài liệu KHÔNG phải nhạc lý (lạc đề + ranh giới) và thấp hơn
    tài liệu nhạc lý gần nhất phía trên.
  - Trong mỗi khoảng trống, chọn ĐIỂM GIỮA (nguyên tắc lề lớn nhất, giống SVM): cách đều hai phía nên chịu được sai số đo
    nhiều nhất. Không chọn sát một phía vì một tài liệu mới hơi khác là sai ngay.
  - Kiểm lại: bỏ-một-ra (leave-one-out: tính ngưỡng không có tài liệu i rồi xem i có bị xếp sai không) và lấy mẫu lại
    1000 lần (bootstrap, seed 2026) để xem ngưỡng dao động bao nhiêu.
  - Thử xấu nhất: ép phần nhúng = 1,0 cho mọi đoạn (giống ca đại số 0,598 ngày 29/11) xem tài liệu lạc đề có vượt LOW không.
Kết quả chỉ trên bộ tài liệu nhóm tự viết (68 tài liệu): chưa chứng minh chất lượng với tài liệu thật của Admin."""

from __future__ import annotations

import argparse
import dataclasses
import json
import random
import sys
from datetime import date
from pathlib import Path

from ..admin.relevance.extract import Extracted
from ..admin.relevance.gate import evaluate
from ..admin.relevance.scorer import HybridScorer, default_scorer
from ..core.ai_config import relevance_config

ROOT = Path(__file__).resolve().parents[3]
CORPUS = ROOT / "eval" / "cong_nhac_ly" / "corpus.jsonl"
OUT_DIR = ROOT / "eval" / "cong_nhac_ly"
SEED = 2026
BOOT = 1000


def load(path: Path = CORPUS) -> list[dict]:
    return [json.loads(line) for line in path.read_text(encoding="utf-8").splitlines() if line.strip()]


def score_all(docs: list[dict], scorer) -> list[dict]:
    """Điểm cả tài liệu và điểm xem nhanh 3 trang. low=0 để bước xem nhanh không cắt ngang (chỉ đo, chưa quyết)."""
    cfg = dataclasses.replace(relevance_config(), low=0.0, high=1.0)
    rows = []
    for d in docs:
        r = evaluate(Extracted("text", d["pages"]), scorer, cfg)
        rows.append({"id": d["id"], "label": d["label"], "group": d["group"], "score": r.score,
                     "lexicon": r.detail.get("lexicon"), "quick": r.detail.get("quick_score")})
    return rows


def _mid(a: float, b: float) -> float:
    return round((a + b) / 2, 2)


def pick(rows: list[dict]) -> dict:
    """Chọn LOW và HIGH theo nguyên tắc lề lớn nhất. Trả kèm khoảng an toàn để báo cáo."""
    music = sorted(r["score"] for r in rows if r["label"] == "music")
    off = [r["score"] for r in rows if r["label"] == "offtopic"]
    nonmusic = off + [r["score"] for r in rows if r["label"] == "boundary"]
    max_off, max_non, min_music = max(off), max(nonmusic), music[0]
    if max_off < min_music:
        low = _mid(max_off, min_music)
    else:   # hai nhóm chồng nhau: không có ngưỡng nào sạch, ưu tiên không từ chối nhầm nhạc lý (người duyệt gỡ phần chồng)
        low = round(min_music - 0.01, 2)
    above = [m for m in music if m > max_non]
    high = _mid(max_non, above[0]) if above else round(max_non + 0.01, 2)
    high = max(high, low)
    return {"low": low, "high": high, "max_offtopic": max_off, "max_non_music": max_non, "min_music": min_music,
            "next_music_above_non_music": above[0] if above else None}


def classify(score: float, low: float, high: float) -> str:
    return "rejected" if score < low else ("pending" if score < high else "accepted")


def errors(rows: list[dict], low: float, high: float) -> dict:
    out = {"music_rejected": [], "offtopic_accepted": [], "boundary_accepted": [], "music_pending": [], "offtopic_pending": []}
    for r in rows:
        s = classify(r["score"], low, high)
        if r["label"] == "music" and s == "rejected":
            out["music_rejected"].append(r["id"])
        if r["label"] == "music" and s == "pending":
            out["music_pending"].append(r["id"])
        if r["label"] == "offtopic" and s == "accepted":
            out["offtopic_accepted"].append(r["id"])
        if r["label"] == "offtopic" and s == "pending":
            out["offtopic_pending"].append(r["id"])
        if r["label"] == "boundary" and s == "accepted":
            out["boundary_accepted"].append(r["id"])
    return out


def leave_one_out(rows: list[dict]) -> list[str]:
    wrong = []
    for i, r in enumerate(rows):
        t = pick(rows[:i] + rows[i + 1:])
        s = classify(r["score"], t["low"], t["high"])
        if (r["label"] == "music" and s == "rejected") or (r["label"] != "music" and s == "accepted"):
            wrong.append(r["id"])
    return wrong


def bootstrap(rows: list[dict]) -> dict:
    rng = random.Random(SEED)
    by = {k: [r for r in rows if r["label"] == k] for k in ("music", "offtopic", "boundary")}
    lows, highs = [], []
    for _ in range(BOOT):
        sample = [rng.choice(g) for g in by.values() for _ in g]
        t = pick(sample)
        lows.append(t["low"])
        highs.append(t["high"])
    lows.sort()
    highs.sort()
    p = lambda xs, q: xs[int(q * (len(xs) - 1))]  # noqa: E731
    return {"low_p5": p(lows, 0.05), "low_p95": p(lows, 0.95), "high_p5": p(highs, 0.05), "high_p95": p(highs, 0.95)}


class _WorstEmbedding(HybridScorer):
    """Kịch bản xấu nhất: mọi đoạn có phần nhúng = 1,0 (như ca đại số 0,598). Chỉ dùng để đo."""

    def embedding_score(self, text: str) -> float:
        return 1.0


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--nhan", default="", help="hậu tố tên file kết quả, ví dụ 'truoc'")
    args = ap.parse_args(argv)
    docs = load()
    scorer = default_scorer()
    if not isinstance(scorer, HybridScorer) or scorer.embedder is None:
        print("Cần bộ chấm hybrid có mô hình e5 (python -m app.ai.local_embedder download) để đo giống máy thật.", file=sys.stderr)
        return 2
    rows = score_all(docs, scorer)
    t = pick(rows)
    cfg = relevance_config()
    worst = score_all([d for d in docs if d["label"] == "offtopic"], _WorstEmbedding(scorer.embedder, cfg))
    quick_music = [r["quick"] for r in rows if r["label"] == "music" and r["quick"] is not None]
    quick_non = [r["quick"] for r in rows if r["label"] != "music" and r["quick"] is not None]
    result = {
        "ngay": date.today().isoformat(), "so_tai_lieu": len(rows),
        "nhom": {k: sum(r["label"] == k for r in rows) for k in ("music", "offtopic", "boundary")},
        "nguong_chon": t,
        "sai_voi_nguong_chon": errors(rows, t["low"], t["high"]),
        "sai_voi_nguong_cu_035_060": errors(rows, 0.35, 0.60),
        "leave_one_out_sai": leave_one_out(rows),
        "bootstrap": bootstrap(rows),
        "xau_nhat_nhung_1": {"max_offtopic": max(r["score"] for r in worst),
                              "vuot_low": [r["id"] for r in worst if r["score"] >= t["low"]]},
        "xem_nhanh": {"min_music": min(quick_music) if quick_music else None,
                      "max_khong_nhac_ly": max(quick_non) if quick_non else None,
                      "so_tai_lieu_dai": len(quick_music) + len(quick_non)},
        "diem": rows,
    }
    name = f"ket_qua{'_' + args.nhan if args.nhan else ''}.json"
    (OUT_DIR / name).write_text(json.dumps(result, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    print(f"{len(rows)} tài liệu: {result['nhom']}")
    print(f"Lạc đề cao nhất {t['max_offtopic']:.3f} | không-nhạc-lý cao nhất {t['max_non_music']:.3f} | nhạc lý thấp nhất {t['min_music']:.3f}")
    print(f"→ LOW = {t['low']:.2f}, HIGH = {t['high']:.2f}")
    print("Sai với ngưỡng chọn:", result["sai_voi_nguong_chon"])
    print("Sai với 0,35/0,60:", result["sai_voi_nguong_cu_035_060"])
    print("Bỏ-một-ra sai:", result["leave_one_out_sai"] or "không có")
    print("Bootstrap 5–95%:", result["bootstrap"])
    print("Xấu nhất (nhúng = 1,0):", result["xau_nhat_nhung_1"])
    print("Xem nhanh 3 trang:", result["xem_nhanh"])
    print(f"Đã ghi {OUT_DIR / name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
