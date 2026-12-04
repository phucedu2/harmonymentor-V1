"""ADR-047 (góp ý thầy 04/12/2026): tài liệu toán không được điểm nhạc lý nhờ ký hiệu giống hợp âm hay nhờ phần nhúng,
xem nhanh 3 trang đầu, và ngưỡng trong code phải trùng ngưỡng đo được trên bộ hiệu chỉnh."""

import json
from pathlib import Path

from app.admin.relevance.extract import Extracted
from app.admin.relevance.gate import ACCEPTED, REJECTED, content_pages, evaluate
from app.admin.relevance.lexicon import count_hits, hit_detail
from app.admin.relevance.scorer import HybridScorer, LexiconScorer
from app.core.ai_config import RelevanceConfig
from app.eval.hieu_chinh_cong import CORPUS, classify, errors, pick

KET_QUA = CORPUS.with_name("ket_qua.json")

MATRAN = ("Bài toán: cho ma trận A cấp 3. Ký hiệu Am là A lũy thừa m, A7 là A mũ 7. Biết A² = I, tính A7 và Am với m chẵn. "
          "Nếu B³ = 0 thì B6 = 0 và mọi Bm với m ≥ 3 đều bằng ma trận không. Ô C9 và D13 của bảng là dữ liệu bài tập.")
HOP_AM = "Hợp âm Am gồm A, C, E. Vòng Am – F – C – G là vi – IV – I – V trong giọng Đô trưởng; G7 giải về C."


class _OneEmbedder:
    """Bộ nhúng giả trả vector giống hệt câu neo: phần nhúng luôn = 1,0 (kịch bản đại số 0,598 ngày 29/11)."""

    model, dim = "fake", 2

    def embed(self, texts, task):
        return [[1.0, 0.0] for _ in texts]


def _ex(*pages):
    return Extracted("text", list(pages))


def test_ky_hieu_giong_hop_am_khong_tinh_khi_khong_co_tu_nhac_ly():
    d = hit_detail(MATRAN)
    assert d["symbols"] >= 5 and d["strong"] == 0
    assert count_hits(MATRAN)[0] == 0


def test_ky_hieu_hop_am_van_tinh_khi_co_tu_nhac_ly():
    hits, _ = count_hits(HOP_AM)
    assert hits > hit_detail(HOP_AM)["strong"]       # có từ mạnh nên Am, F, G7 và vòng số La Mã được cộng


def test_tu_yeu_cua_toan_khong_tu_tao_diem():
    text = "An arithmetic progression on the interval [0, 1]; the minor of a matrix and its dominant eigenvalue; the mode."
    assert count_hits(text)[0] == 0


def test_nhung_cao_khong_cuu_duoc_tai_lieu_toan():
    scorer = HybridScorer(_OneEmbedder(), RelevanceConfig())
    assert scorer.score(MATRAN).value == 0.0
    assert scorer.score(HOP_AM).value > 0.5
    assert evaluate(_ex(MATRAN * 3), scorer, RelevanceConfig()).status == REJECTED


def test_bo_bia_va_loi_cam_on_khi_cham_diem():
    pages = ["GIÁO TRÌNH HÒA ÂM\nTập 1", "LỜI CẢM ƠN\nCảm ơn gia đình và thầy cô.", "VỀ TÁC GIẢ\nBa giáo viên dạy nhạc.",
             "MỤC LỤC\nBài 1. Quãng ...... 7\nBài 2. Hợp âm ba ...... 15", HOP_AM * 3]
    assert content_pages(pages) == [3, 4]                 # giữ mục lục và nội dung
    res = evaluate(_ex(*pages), LexiconScorer(RelevanceConfig()), RelevanceConfig())
    assert res.status == ACCEPTED


def test_xem_nhanh_ba_trang_dau_lac_de_thi_tu_choi_ca_tep():
    pages = ["SỔ TAY NẤU ĂN", "MỤC LỤC\n1. Món canh ...... 2\n2. Món kho ...... 10\n3. Phụ lục ...... 30",
             "Canh chua: nấu nước sôi với me, cho cà chua, dứa và giá. Nêm nước mắm, đường cho vừa ăn rồi cho cá vào.",
             "Thịt kho: ướp thịt với nước mắm, đường, tỏi. Kho lửa nhỏ với nước dừa một tiếng rồi cho trứng vào nồi.",
             "Phụ lục: " + HOP_AM * 4]
    res = evaluate(_ex(*pages), LexiconScorer(RelevanceConfig()), RelevanceConfig())
    assert res.status == REJECTED
    assert res.detail["quick_pages"] == [2, 3, 4]
    assert "trang đầu" in res.reason_vi


def test_tai_lieu_ngan_khong_xem_nhanh():
    res = evaluate(_ex(HOP_AM * 3), LexiconScorer(RelevanceConfig()), RelevanceConfig())
    assert "quick_score" not in res.detail


def test_chon_nguong_diem_giua_khoang_trong():
    rows = [{"id": "m1", "label": "music", "score": 0.8}, {"id": "m2", "label": "music", "score": 0.7},
            {"id": "o1", "label": "offtopic", "score": 0.1}, {"id": "b1", "label": "boundary", "score": 0.5}]
    t = pick(rows)
    assert t["low"] == 0.4 and t["high"] == 0.6
    assert classify(0.5, t["low"], t["high"]) == "pending"
    assert not any(errors(rows, t["low"], t["high"]).values())


def test_nguong_trong_code_trung_nguong_do_duoc():
    """Con số trong ai_config phải là con số script đo ra, không phải số gõ tay (thầy: "phải có lý do")."""
    ket_qua = json.loads(KET_QUA.read_text(encoding="utf-8"))
    cfg = RelevanceConfig()
    assert (cfg.low, cfg.high) == (ket_qua["nguong_chon"]["low"], ket_qua["nguong_chon"]["high"])
    assert not any(ket_qua["sai_voi_nguong_chon"][k] for k in ("music_rejected", "offtopic_accepted", "boundary_accepted"))


def test_bo_hieu_chinh_co_nhan_va_du_nhom():
    docs = [json.loads(line) for line in Path(CORPUS).read_text(encoding="utf-8").splitlines() if line.strip()]
    assert len(docs) >= 60 and len({d["id"] for d in docs}) == len(docs)
    assert {d["label"] for d in docs} == {"music", "offtopic", "boundary"}
