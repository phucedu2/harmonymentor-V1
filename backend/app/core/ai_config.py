# [BV] File này: đọc cấu hình AI từ biến môi trường (.env): Qdrant, mô hình nhúng, kích thước đoạn, ngưỡng, bật/tắt RAG.
# [BV] Ai gọi: rag/store.py, rag/ingest.py, services/ai_pipeline.py, admin/ai_index.py (sync_lesson), relevance/* (cổng tải lên).
# [BV] Vào → ra: biến môi trường → đối tượng cấu hình; không đặt gì thì dùng giá trị mặc định ghi ngay trong file.
# [BV] Thầy hỏi "tắt Qdrant được không?" → để trống QDRANT_URL hoặc RAG_ENABLED=0; AI Tutor tự dùng đường dự phòng e5 + BM25.
"""Cấu hình AI của đợt góp ý thầy T1–T6: mọi ngưỡng, tên mô hình, kích thước nằm MỘT chỗ, ghi đè bằng biến môi trường.

Vì sao tách khỏi core/config.py: nhóm cần hiệu chỉnh các con số này theo dữ liệu thật (LOW/HIGH, ...) mà không động tới
phần cấu hình chung; test cần dựng cấu hình riêng. Cổng G3–G6 sẽ thêm mục của mình vào cùng file này."""

from __future__ import annotations

import os
from pathlib import Path
from dataclasses import dataclass, field


def _f(name: str, default: float) -> float:
    return float(os.getenv(name, str(default)))


def _i(name: str, default: int) -> int:
    return int(os.getenv(name, str(default)))


@dataclass(frozen=True)
class RelevanceConfig:
    """Cổng nhạc lý cho tài liệu Admin tải lên (T1)."""

    # Dưới LOW: từ chối. Từ LOW tới dưới HIGH: chờ Admin duyệt. Từ HIGH trở lên: nhận.
    # 0,38 và 0,62 là kết quả ĐO, không phải cảm giác (ADR-047): `python -m app.eval.hieu_chinh_cong` trên 68 tài liệu có nhãn,
    # LOW = điểm giữa (lạc đề cao nhất 0,00, nhạc lý thấp nhất 0,753); HIGH = điểm giữa (không-nhạc-lý cao nhất 0,492,
    # nhạc lý kế tiếp 0,753). Đổi bộ chấm hoặc bộ tài liệu thì chạy lại script; test_adr047 bắt lệch.
    low: float = field(default_factory=lambda: _f("RELEVANCE_LOW", 0.38))
    high: float = field(default_factory=lambda: _f("RELEVANCE_HIGH", 0.62))
    # "hybrid" = từ vựng nhạc lý + nhúng so với câu neo; "lexicon" = chỉ từ vựng (không cần mô hình); G6 thêm "classifier".
    scorer: str = field(default_factory=lambda: os.getenv("RELEVANCE_SCORER", "hybrid"))
    # Khi scorer = "classifier" (G6, bộ phân loại tự huấn luyện): auto = mô hình tốt nhất ghi trong manifest mà máy đang dùng được;
    # tfidf = chỉ chữ (không cần e5); e5 = đầu logistic trên vector e5. Thư mục chứa manifest.json và tệp mô hình.
    classifier_model: str = field(default_factory=lambda: os.getenv("RELEVANCE_MODEL", "auto"))
    model_dir: str = field(default_factory=lambda: os.getenv(
        "RELEVANCE_MODEL_DIR", str(Path(__file__).resolve().parents[2] / "models" / "relevance")))
    lexicon_weight: float = field(default_factory=lambda: _f("RELEVANCE_LEXICON_WEIGHT", 0.5))
    # Sàn từ vựng để được NHẬN: embedding e5 nén (đại số Wikipedia vẫn ra 0,598 vì nhúng ~1,0 còn từ vựng = 0), nên tài liệu
    # gần như không có từ nhạc lý (điểm từ vựng < sàn) chỉ được tối đa "chờ duyệt", dù điểm gộp cao. ADR-043.
    lexicon_floor: float = field(default_factory=lambda: _f("RELEVANCE_LEXICON_FLOOR", 0.10))
    # Cosine e5 bị nén (0,73–0,92 theo GĐ0), nên quy về 0..1 bằng đoạn [emb_floor, emb_ceil] đo trên bộ ca thật.
    emb_floor: float = field(default_factory=lambda: _f("RELEVANCE_EMB_FLOOR", 0.82))
    emb_ceil: float = field(default_factory=lambda: _f("RELEVANCE_EMB_CEIL", 0.92))
    # Mật độ từ khóa trên 100 từ để điểm từ vựng đạt ~0,63; xem scorer.lexicon_score.
    lexicon_density_scale: float = field(default_factory=lambda: _f("RELEVANCE_LEXICON_DENSITY", 3.0))
    min_chars: int = field(default_factory=lambda: _i("RELEVANCE_MIN_CHARS", 120))
    max_bytes: int = field(default_factory=lambda: _i("RELEVANCE_MAX_BYTES", 10 * 1024 * 1024))
    max_text_chars: int = field(default_factory=lambda: _i("RELEVANCE_MAX_TEXT_CHARS", 400_000))
    max_pages: int = field(default_factory=lambda: _i("RELEVANCE_MAX_PAGES", 600))
    # Giới hạn giải nén DOCX/MXL để chặn zip bomb.
    max_unzipped_bytes: int = field(default_factory=lambda: _i("RELEVANCE_MAX_UNZIPPED", 50 * 1024 * 1024))
    # Quá tỉ lệ dòng giống chỉ dẫn tấn công thì từ chối cả tệp.
    max_injection_line_ratio: float = field(default_factory=lambda: _f("RELEVANCE_MAX_INJECTION_RATIO", 0.5))
    ocr_lang: str = field(default_factory=lambda: os.getenv("OCR_LANG", "vie+eng"))
    ocr_max_pages: int = field(default_factory=lambda: _i("OCR_MAX_PAGES", 30))
    # Trang PDF có ít hơn số ký tự này coi là "ảnh quét", thử OCR.
    ocr_min_chars_per_page: int = field(default_factory=lambda: _i("OCR_MIN_CHARS_PER_PAGE", 25))


def relevance_config() -> RelevanceConfig:
    """Đọc lại môi trường mỗi lần gọi để test và Admin đổi ngưỡng không cần khởi động lại."""
    return RelevanceConfig()


@dataclass(frozen=True)
class RagConfig:
    """Kho vector Qdrant và nạp dữ liệu (T3). Mô hình nhúng mặc định là e5-small vì máy nhóm chỉ có CPU và 8 GB RAM."""

    # Rỗng = không dùng Qdrant (AI Tutor tiếp tục dùng e5 + BM25 như trước, ADR-017). Trong Docker compose: http://qdrant:6333.
    # [BV] Docker compose tự đặt http://qdrant:6333 (container qdrant, không mở cổng ra Windows).
    qdrant_url: str = field(default_factory=lambda: os.getenv("QDRANT_URL", ""))
    collection: str = field(default_factory=lambda: os.getenv("QDRANT_COLLECTION", "harmony_knowledge"))
    # e5 = multilingual-e5-small (384 chiều, 512 token). Mô hình lớn hơn (bge-m3, 1024 chiều, ~2,3 GB RAM) chưa hỗ trợ ở bản này.
    embedder: str = field(default_factory=lambda: os.getenv("RAG_EMBEDDER", "e5"))
    dim: int = field(default_factory=lambda: _i("RAG_EMBED_DIM", 384))
    # Chia đoạn theo token của mô hình nhúng (e5 đọc tối đa 512 gồm tiền tố), chừa chỗ cho tiêu đề.
    chunk_tokens: int = field(default_factory=lambda: _i("RAG_CHUNK_TOKENS", 320))
    chunk_overlap_tokens: int = field(default_factory=lambda: _i("RAG_CHUNK_OVERLAP", 48))
    top_k: int = field(default_factory=lambda: _i("QDRANT_TOP_K", 5))
    # Cosine e5 bị nén (0,73–0,92). G5 chọn 0,84 trên 57 câu đúng chủ đề và 24 câu lạc đề/tấn công (eval/report.md mục 2):
    # nhận 93% câu đúng chủ đề, để lọt 4% câu lạc đề. Chỉ dùng cho lệnh `python -m app.rag.query`; chatbot dùng ngưỡng định tuyến.
    # [BV] 0,84 chỉ dùng cho lệnh hỏi thử app.rag.query. Chatbot lấy 12 ứng viên rồi để bộ định tuyến quyết (ngưỡng 0,825).
    min_score: float = field(default_factory=lambda: _f("QDRANT_MIN_SCORE", 0.84))
    corpus_dir: str = field(default_factory=lambda: os.getenv("RAG_CORPUS_DIR", "data/corpus/raw"))
    upsert_batch: int = field(default_factory=lambda: _i("RAG_UPSERT_BATCH", 64))


def rag_config() -> RagConfig:
    return RagConfig()


@dataclass(frozen=True)
class PipelineConfig:
    """Pipeline chatbot (T3 phần 2, G4). Mọi cờ đọc lại từ môi trường ở mỗi lần gọi để test và Admin đổi được."""

    # Bật thì bước Retrieve hỏi Qdrant (cần QDRANT_URL và collection đã nạp); tắt hoặc Qdrant lỗi thì dùng đường e5 + BM25 cũ.
    # [BV] docker-compose.yml đặt mặc định 1; .env ghi RAG_ENABLED=0 thì tắt cả chatbot hỏi Qdrant lẫn nạp bài AI khi bấm Hiện.
    rag_enabled: bool = field(default_factory=lambda: os.getenv("RAG_ENABLED", "0").lower() in ("1", "true", "yes"))
    # Nguồn trong Qdrant mà chatbot được trích. Mặc định chỉ bài học; thêm "corpus" để cho phép tài liệu ngoài.
    rag_sources: tuple[str, ...] = field(default_factory=lambda: tuple(
        s.strip() for s in os.getenv("RAG_SOURCES", "lessons").split(",") if s.strip()))
    # G5 đo trên 57 câu: rerank theo từ khóa với trọng số 0,02–0,15 không tăng cả HitRate lẫn MRR so với thứ tự Qdrant
    # (0,15: HitRate 91,2 và MRR 0,788 so với 93,0 và 0,848). Nên mặc định 0 = chỉ bỏ trùng đoạn, giữ thứ tự Qdrant.
    rerank_weight: float = field(default_factory=lambda: _f("RAG_RERANK_WEIGHT", 0.0))
    rerank_pool: int = field(default_factory=lambda: _i("RAG_RERANK_POOL", 12))
    # Số lượt hỏi tối đa mỗi người mỗi phút (0 = tắt). Trong bộ nhớ của tiến trình; nhiều worker thì mỗi worker đếm riêng.
    rate_limit_per_min: int = field(default_factory=lambda: _i("CHAT_RATE_LIMIT_PER_MIN", 20))
    # Câu lạc đề: trả lời tối đa chừng này câu rồi dẫn về nhạc lý (Phúc chốt 14/11/2026). "refuse" = từ chối như ADR-020.
    offtopic_mode: str = field(default_factory=lambda: os.getenv("OFFTOPIC_MODE", "brief"))
    offtopic_max_sentences: int = field(default_factory=lambda: _i("OFFTOPIC_MAX_SENTENCES", 2))
    # Bật thì độ tin cậy truy xuất thấp là "mình không biết + gợi ý bài", không để Gemini trả lời bằng kiến thức chung (ADR-020).
    strict_grounding: bool = field(default_factory=lambda: os.getenv("RAG_STRICT_GROUNDING", "0").lower() in ("1", "true", "yes"))
    # Giá mỗi 1 triệu token (USD) để ước tính chi phí trong nhật ký. 0 = chưa cấu hình, không ghi chi phí.
    price_in_per_m: float = field(default_factory=lambda: _f("AI_PRICE_IN_PER_M", 0.0))
    price_out_per_m: float = field(default_factory=lambda: _f("AI_PRICE_OUT_PER_M", 0.0))


def pipeline_config() -> PipelineConfig:
    return PipelineConfig()
