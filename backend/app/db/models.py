"""SQLAlchemy persistence model for the learning contract.

The schema is deliberately small for the 2-3 week MVP.  Assessment results are versioned so a
future grader/content change never silently changes the meaning of an old attempt.
"""

from __future__ import annotations

from datetime import datetime, timezone
from typing import Any, Optional

from sqlalchemy import Boolean, CheckConstraint, DateTime, Float, ForeignKey, Integer, JSON, LargeBinary, String, Text, UniqueConstraint
from sqlalchemy import false as sa_false, true as sa_true
from sqlalchemy.orm import Mapped, mapped_column, relationship

from .base import Base


def utcnow() -> datetime:
    return datetime.now(timezone.utc)


# [BV] Bảng users: email (duy nhất), hashed_password (bcrypt), role learner/admin, is_active, is_synthetic (người học mô phỏng, không đăng nhập được).
class User(Base):
    __tablename__ = "users"

    id: Mapped[str] = mapped_column(String(64), primary_key=True)
    display_name: Mapped[str] = mapped_column(String(160))
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    # Cột xác thực (ADR-001, ADR-004). email/hashed_password rỗng với demo-user cũ và người học mô phỏng.
    email: Mapped[Optional[str]] = mapped_column(String(320), unique=True, index=True, nullable=True)
    hashed_password: Mapped[Optional[str]] = mapped_column(String(128), nullable=True)
    role: Mapped[str] = mapped_column(String(16), default="learner", server_default="learner")
    preferred_instrument: Mapped[Optional[str]] = mapped_column(String(16), nullable=True)
    goal_text: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    is_active: Mapped[bool] = mapped_column(Boolean, default=True, server_default=sa_true())
    is_synthetic: Mapped[bool] = mapped_column(Boolean, default=False, server_default=sa_false())
    # Vector mục tiêu (04 ERD ghi vector(384) cho MiniLM; Gemini 768 chiều nên lưu JSON + tên mô hình, GĐ2).
    # Chỉ so với vector mô tả kỹ năng cùng mô hình; khác mô hình thì tầng nội dung dùng dự phòng.
    goal_embedding: Mapped[Optional[list[float]]] = mapped_column(JSON, nullable=True)
    goal_embedding_model: Mapped[Optional[str]] = mapped_column(String(80), nullable=True)
    # Ảnh đại diện là một con vật vẽ sẵn (ADR-029, 10A). Rỗng = con vật cố định suy từ id (app/auth/avatars.py).
    avatar_key: Mapped[Optional[str]] = mapped_column(String(24), nullable=True)
    # ADR-040: access token cấp trước mốc này bị từ chối, để đổi/đặt lại mật khẩu là mọi phiên cũ chết ngay.
    password_changed_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    # ADR-040: xác minh email mức "mềm" (vẫn học được, chỉ nhắc). Tài khoản có trước migration coi như đã xác minh.
    email_verified_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)


# [BV] Bảng refresh_tokens: mỗi lần đăng nhập/refresh là 1 dòng; revoked_at có giá trị = đã thu hồi (đăng xuất/xoay vòng).
class RefreshToken(Base):
    """Refresh token đã cấp; chỉ lưu SHA-256 để lộ CSDL cũng không dùng lại được (NFR-18)."""

    __tablename__ = "refresh_tokens"

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id"), index=True)
    token_hash: Mapped[str] = mapped_column(String(64), unique=True, index=True)
    expires_at: Mapped[datetime] = mapped_column(DateTime(timezone=True))
    revoked_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    # ADR-040 (3A): "Ghi nhớ đăng nhập". Xoay vòng giữ nguyên kiểu phiên và mốc bắt đầu để áp trần tuyệt đối 90 ngày.
    remember: Mapped[bool] = mapped_column(Boolean, default=True, server_default=sa_true())
    session_started_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)


# [BV] Token đặt lại mật khẩu: used_at để "dùng 1 lần", expires_at để hết hạn sau 30 phút.
class PasswordResetToken(Base):
    """Liên kết đặt lại mật khẩu dùng một lần (ADR-040). Chỉ lưu SHA-256; token gốc chỉ nằm trong email."""

    __tablename__ = "password_reset_tokens"

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"), index=True)
    token_hash: Mapped[str] = mapped_column(String(64), unique=True, index=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    expires_at: Mapped[datetime] = mapped_column(DateTime(timezone=True))
    used_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    requested_ip: Mapped[Optional[str]] = mapped_column(String(64), nullable=True)


class EmailVerificationToken(Base):
    """Liên kết xác minh email (ADR-040), cùng kiểu với PasswordResetToken, hạn 24 giờ."""

    __tablename__ = "email_verification_tokens"

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"), index=True)
    token_hash: Mapped[str] = mapped_column(String(64), unique=True, index=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    expires_at: Mapped[datetime] = mapped_column(DateTime(timezone=True))
    used_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    requested_ip: Mapped[Optional[str]] = mapped_column(String(64), nullable=True)


class Skill(Base):
    __tablename__ = "skills"

    id: Mapped[str] = mapped_column(String(120), primary_key=True)
    name: Mapped[str] = mapped_column(String(200))
    domain: Mapped[str] = mapped_column(String(80), default="theory")
    # ADR-008 / CP2_ANH_XA_KY_NANG.md: srs_code = phạm vi MVP, group_code = một chiều của vector KNN.
    srs_code: Mapped[Optional[str]] = mapped_column(String(40), nullable=True)
    group_code: Mapped[Optional[str]] = mapped_column(String(40), nullable=True, index=True)
    # 04 Bảng 19. Đọc từ cột thay vì hằng số để đổi ngưỡng từng kỹ năng không cần sửa code.
    ready_threshold: Mapped[float] = mapped_column(Float, default=0.6, server_default="0.6")
    mastery_threshold: Mapped[float] = mapped_column(Float, default=0.8, server_default="0.8")


class SkillPrerequisite(Base):
    __tablename__ = "skill_prerequisites"
    __table_args__ = (UniqueConstraint("skill_id", "prerequisite_skill_id", name="uq_skill_prerequisite"),)

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    skill_id: Mapped[str] = mapped_column(ForeignKey("skills.id", ondelete="CASCADE"), index=True)
    prerequisite_skill_id: Mapped[str] = mapped_column(ForeignKey("skills.id", ondelete="CASCADE"), index=True)


class Lesson(Base):
    __tablename__ = "lessons"

    id: Mapped[str] = mapped_column(String(32), primary_key=True)
    order_index: Mapped[int] = mapped_column(Integer, unique=True, index=True)
    track: Mapped[str] = mapped_column(String(80))
    title: Mapped[str] = mapped_column(String(240))
    status: Mapped[str] = mapped_column(String(32), default="draft")
    objectives: Mapped[list[str]] = mapped_column(JSON, default=list)
    # FR-ADM-16: thứ tự Quản trị viên đặt. Seed ghi lại order_index mỗi lần khởi động nên thứ tự riêng nằm ở cột khác.
    sort_key: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    # FR-ADM-15: xóa mềm (nguyên tắc 7); lượt làm và phiên bản câu hỏi cũ vẫn giữ.
    deleted_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    # FR-ADM-14: {"title", "objectives"} do Quản trị viên sửa; seed áp lại mỗi lần khởi động thay vì ghi đè.
    admin_meta: Mapped[Optional[dict[str, Any]]] = mapped_column(JSON, nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    updated_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, onupdate=utcnow)

    blocks: Mapped[list["LessonBlock"]] = relationship(back_populates="lesson", cascade="all, delete-orphan")
    exercises: Mapped[list["Exercise"]] = relationship(back_populates="lesson", cascade="all, delete-orphan")
    review_items: Mapped[list["ReviewItem"]] = relationship(back_populates="lesson", cascade="all, delete-orphan")


class LessonBlock(Base):
    __tablename__ = "lesson_blocks"
    __table_args__ = (UniqueConstraint("lesson_id", "position", name="uq_lesson_block_position"),)

    id: Mapped[str] = mapped_column(String(64), primary_key=True)
    lesson_id: Mapped[str] = mapped_column(ForeignKey("lessons.id", ondelete="CASCADE"), index=True)
    position: Mapped[int] = mapped_column(Integer)
    block_type: Mapped[str] = mapped_column(String(40))
    payload: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)

    lesson: Mapped[Lesson] = relationship(back_populates="blocks")


class SourceWork(Base):
    __tablename__ = "source_works"

    id: Mapped[str] = mapped_column(String(80), primary_key=True)
    title: Mapped[str] = mapped_column(String(300))
    author: Mapped[Optional[str]] = mapped_column(String(200), nullable=True)
    url: Mapped[Optional[str]] = mapped_column(String(800), nullable=True)


class LessonSource(Base):
    __tablename__ = "lesson_sources"
    __table_args__ = (UniqueConstraint("lesson_id", "source_work_id", "locator", name="uq_lesson_source"),)

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    lesson_id: Mapped[str] = mapped_column(ForeignKey("lessons.id", ondelete="CASCADE"), index=True)
    source_work_id: Mapped[str] = mapped_column(ForeignKey("source_works.id", ondelete="CASCADE"), index=True)
    locator: Mapped[str] = mapped_column(String(300))
    note: Mapped[Optional[str]] = mapped_column(Text, nullable=True)


class Exercise(Base):
    __tablename__ = "exercises"

    id: Mapped[str] = mapped_column(String(64), primary_key=True)
    lesson_id: Mapped[str] = mapped_column(ForeignKey("lessons.id", ondelete="CASCADE"), index=True)
    skill_id: Mapped[str] = mapped_column(ForeignKey("skills.id"), index=True)
    kind: Mapped[str] = mapped_column(String(40))
    prompt: Mapped[str] = mapped_column(Text)
    options: Mapped[Optional[list[str]]] = mapped_column(JSON, nullable=True)
    grading_strategy: Mapped[str] = mapped_column(String(40))
    position: Mapped[int] = mapped_column(Integer, default=0)
    active: Mapped[bool] = mapped_column(Boolean, default=True)
    # Xóa mềm (nguyên tắc 7): câu retired vẫn giữ phiên bản và lượt làm, chỉ không hiện cho người học.
    deleted_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    # kind/prompt/options/grading_strategy ở đây chỉ là bản sao của phiên bản mới nhất trong nguồn (ERD 04 Bảng 5).
    # Chấm bài và hiển thị luôn đọc từ ExerciseVersion (ADR-006).

    lesson: Mapped[Lesson] = relationship(back_populates="exercises")
    versions: Mapped[list["ExerciseVersion"]] = relationship(back_populates="exercise", cascade="all, delete-orphan")


class ExerciseVersion(Base):
    __tablename__ = "exercise_versions"
    __table_args__ = (
        UniqueConstraint("exercise_id", "version", name="uq_exercise_version"),
        CheckConstraint("status IN ('draft', 'published')", name="ck_exercise_versions_status"),
        CheckConstraint("snapshot_origin IN ('seed', 'git_history', 'missing')", name="ck_exercise_versions_origin"),
        # Chỉ bản cũ không khôi phục được (missing) mới được thiếu ảnh chụp; mọi bản khác phải đủ để chấm lại.
        CheckConstraint(
            "snapshot_origin = 'missing' OR (kind IS NOT NULL AND prompt IS NOT NULL "
            "AND grading_strategy IS NOT NULL AND content_hash IS NOT NULL)",
            name="ck_exercise_versions_snapshot",
        ),
    )

    id: Mapped[str] = mapped_column(String(80), primary_key=True)
    exercise_id: Mapped[str] = mapped_column(ForeignKey("exercises.id", ondelete="CASCADE"), index=True)
    version: Mapped[int] = mapped_column(Integer, default=1)
    # Ảnh chụp bất biến (HM-003): lượt làm cũ luôn hiển thị và chấm lại được theo đúng bản đã làm.
    kind: Mapped[Optional[str]] = mapped_column(String(40), nullable=True)
    prompt: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    options: Mapped[Optional[list[str]]] = mapped_column(JSON, nullable=True)
    grading_strategy: Mapped[Optional[str]] = mapped_column(String(40), nullable=True)
    answer_key: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    grader_config: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    explanation: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    provenance: Mapped[Optional[list[dict[str, Any]]]] = mapped_column(JSON, nullable=True)
    # Mặc định phía CSDL là giá trị an toàn: dòng chèn tay thiếu thông tin thì bị ẩn (draft) và không được chấm (missing).
    status: Mapped[str] = mapped_column(String(16), server_default="draft")
    published_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    content_hash: Mapped[Optional[str]] = mapped_column(String(64), nullable=True)
    snapshot_origin: Mapped[str] = mapped_column(String(16), server_default="missing")
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)

    exercise: Mapped[Exercise] = relationship(back_populates="versions")


class Attempt(Base):
    __tablename__ = "attempts"

    id: Mapped[str] = mapped_column(String(64), primary_key=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id"), index=True)
    exercise_version_id: Mapped[str] = mapped_column(ForeignKey("exercise_versions.id"), index=True)
    answer: Mapped[Any] = mapped_column(JSON)
    correct: Mapped[bool] = mapped_column(Boolean)
    score: Mapped[float] = mapped_column(Float, default=0.0)
    primary_error: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    feedback: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    # Lượt của Admin (nguyên tắc 8): vẫn ghi để xem trước bài, không tính mastery/thống kê.
    is_test: Mapped[bool] = mapped_column(Boolean, default=False, server_default=sa_false())
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)


class AttemptError(Base):
    __tablename__ = "attempt_errors"

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    attempt_id: Mapped[str] = mapped_column(ForeignKey("attempts.id", ondelete="CASCADE"), index=True)
    code: Mapped[str] = mapped_column(String(100))
    detail: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)


class LessonProgress(Base):
    __tablename__ = "lesson_progress"
    __table_args__ = (UniqueConstraint("user_id", "lesson_id", name="uq_user_lesson_progress"),)

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id"), index=True)
    lesson_id: Mapped[str] = mapped_column(ForeignKey("lessons.id"), index=True)
    status: Mapped[str] = mapped_column(String(32), default="started")
    started_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    completed_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)


class ReviewItem(Base):
    __tablename__ = "review_items"

    id: Mapped[str] = mapped_column(String(64), primary_key=True)
    lesson_id: Mapped[str] = mapped_column(ForeignKey("lessons.id", ondelete="CASCADE"), index=True)
    skill_id: Mapped[str] = mapped_column(ForeignKey("skills.id"), index=True)
    mode: Mapped[str] = mapped_column(String(32), default="recall")
    front: Mapped[str] = mapped_column(Text)
    back: Mapped[str] = mapped_column(Text)
    grading_strategy: Mapped[str] = mapped_column(String(40), default="exact")
    answer_key: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    grader_config: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    provenance: Mapped[Optional[list[dict[str, Any]]]] = mapped_column(JSON, nullable=True)
    # FR-ADM-33: xóa mềm thẻ do Quản trị viên soạn; thẻ seed không xóa được nên cột luôn rỗng ở thẻ seed.
    deleted_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)

    lesson: Mapped[Lesson] = relationship(back_populates="review_items")


class ReviewState(Base):
    __tablename__ = "review_states"
    __table_args__ = (UniqueConstraint("user_id", "review_item_id", name="uq_user_review_item"),)

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id"), index=True)
    review_item_id: Mapped[str] = mapped_column(ForeignKey("review_items.id", ondelete="CASCADE"), index=True)
    status: Mapped[str] = mapped_column(String(32), default="active")
    stage: Mapped[int] = mapped_column(Integer, default=0)
    interval_days: Mapped[int] = mapped_column(Integer, default=1)
    due_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), index=True)
    success_streak: Mapped[int] = mapped_column(Integer, default=0)
    failure_count: Mapped[int] = mapped_column(Integer, default=0)
    last_reviewed_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)


class ReviewAttempt(Base):
    __tablename__ = "review_attempts"

    id: Mapped[str] = mapped_column(String(64), primary_key=True)
    review_state_id: Mapped[int] = mapped_column(ForeignKey("review_states.id", ondelete="CASCADE"), index=True)
    answer: Mapped[Any] = mapped_column(JSON)
    correct: Mapped[bool] = mapped_column(Boolean)
    rating: Mapped[str] = mapped_column(String(16), default="auto")
    response_time_ms: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    # Ngày hẹn của thẻ TRƯỚC lượt này: luật ôn 2A cần biết lượt có đến hạn không, và rebuild_mastery
    # cần tính lại đúng như lúc đó. NULL ở lượt ôn cũ (trước GĐ1).
    due_before: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)


# --- Bảo vệ phiên bản đã khóa ở tầng ORM (HM-003, ADR-006) ---------------------------------------
# Lưới này chặn mọi đường ghi qua SQLAlchemy (seed, Admin sau này). Câu SQL viết tay thì không đi qua đây:
# trên PostgreSQL có thêm trigger do migration PR-3 tạo; trên SQLite chỉ có lưới này.


class PracticeAttempt(Base):
    """Lượt làm ở trang Luyện tập (đề sinh ngẫu nhiên, không thuộc bài học) — FR-LRN-08 "lịch sử học tập".

    Tách khỏi `attempts` vì `attempts.exercise_version_id` bắt buộc trỏ tới câu đã phát hành (ADR-006),
    còn đề luyện tập do Music Engine sinh mỗi lần. Chỉ ghi lịch sử, KHÔNG cập nhật mastery: luyện tập
    có tính vào mastery hay không là quyết định còn mở của PR-5 (D-3). Bảng chưa có trong ERD tài liệu 04,
    xem ADR-009-de-xuat (chờ Thắng duyệt schema).
    """

    __tablename__ = "practice_attempts"
    __table_args__ = (CheckConstraint("kind IN ('chord', 'interval', 'scale', 'roman')", name="ck_practice_kind"),)

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id"), index=True)
    kind: Mapped[str] = mapped_column(String(16))
    level: Mapped[Optional[str]] = mapped_column(String(8), nullable=True)
    question: Mapped[dict[str, Any]] = mapped_column(JSON)
    answer: Mapped[Any] = mapped_column(JSON)
    correct: Mapped[bool] = mapped_column(Boolean)
    primary_error: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    # Lượt của Admin không tính vào thống kê (nguyên tắc bất biến số 8).
    is_test: Mapped[bool] = mapped_column(Boolean, default=False, server_default=sa_false())
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)

class MasteryState(Base):
    """Mức thành thạo hiện tại của một người học ở một kỹ năng MVP (04 mục 2, 6.3).

    Không có dòng = "chưa đánh giá", khác với "yếu" (có dòng, điểm thấp, đủ 5 lượt).
    """

    __tablename__ = "mastery_states"
    __table_args__ = (UniqueConstraint("user_id", "skill_id", name="uq_mastery_user_skill"),)

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"), index=True)
    skill_id: Mapped[str] = mapped_column(ForeignKey("skills.id"), index=True)
    score: Mapped[float] = mapped_column(Float, default=0.0)
    attempts_count: Mapped[int] = mapped_column(Integer, default=0)
    last_error_code: Mapped[Optional[str]] = mapped_column(String(100), nullable=True)
    updated_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)


class MasteryEvent(Base):
    """Nhật ký từng lần mastery được xét, để giải thích điểm và để kiểm `rebuild_mastery`.

    counted=false: lượt có ghi nhận (attempts_count tăng) nhưng không đổi điểm, ví dụ đúng lặp lại.
    """

    __tablename__ = "mastery_events"
    __table_args__ = (CheckConstraint("source IN ('attempt', 'review', 'placement')", name="ck_mastery_event_source"),)

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"), index=True)
    skill_id: Mapped[str] = mapped_column(ForeignKey("skills.id"), index=True)
    source: Mapped[str] = mapped_column(String(16))
    source_id: Mapped[str] = mapped_column(String(64))
    result: Mapped[Optional[float]] = mapped_column(Float, nullable=True)
    counted: Mapped[bool] = mapped_column(Boolean, default=True)
    score_before: Mapped[Optional[float]] = mapped_column(Float, nullable=True)
    score_after: Mapped[float] = mapped_column(Float)
    vn_day: Mapped[str] = mapped_column(String(10), index=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)


class RecommendationLog(Base):
    """Một lần gợi ý (04 ERD): danh sách bài, điểm từng tầng và lý do, để đo tỷ lệ bấm ở GĐ5.

    `context` (ngoài ERD) giữ cấu hình đã dùng: chế độ trọng số, nguồn cf, lý do dự phòng, ngưỡng chiều chung.
    """

    __tablename__ = "recommendation_logs"

    id: Mapped[str] = mapped_column(String(64), primary_key=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"), index=True)
    lesson_ids: Mapped[list[str]] = mapped_column(JSON, default=list)
    scores: Mapped[list[dict[str, Any]]] = mapped_column(JSON, default=list)
    explanation: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    context: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    clicked_lesson_id: Mapped[Optional[str]] = mapped_column(String(32), nullable=True)
    clicked_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)


class ChatSession(Base):
    """Phiên chat AI Tutor (04 Bảng 7). id là UUID dạng chuỗi để chạy được cả SQLite và PostgreSQL."""

    __tablename__ = "chat_sessions"
    __table_args__ = (CheckConstraint("mode IN ('companion', 'harmony_assistant')", name="ck_chat_sessions_mode"),)

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"), index=True)
    mode: Mapped[str] = mapped_column(String(24), default="companion")
    summary: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    updated_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)


class ChatMessage(Base):
    """Một tin nhắn (04 Bảng 7). tool_calls giữ lời gọi Music Engine, cách truy xuất và việc có gọi LLM hay không
    (để tính hạn mức). Tin nhắn của người dùng chỉ lưu ở đây, không gửi cho Gemini ngoài 6 tin gần nhất."""

    __tablename__ = "chat_messages"
    __table_args__ = (
        CheckConstraint("role IN ('user', 'assistant', 'tool')", name="ck_chat_messages_role"),
        CheckConstraint("status IN ('ok', 'failed', 'fallback')", name="ck_chat_messages_status"),
    )

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    session_id: Mapped[str] = mapped_column(ForeignKey("chat_sessions.id", ondelete="CASCADE"), index=True)
    role: Mapped[str] = mapped_column(String(16))
    content: Mapped[str] = mapped_column(Text)
    intent: Mapped[Optional[str]] = mapped_column(String(32), nullable=True)
    citations: Mapped[list[dict[str, Any]]] = mapped_column(JSON, default=list)
    engine_claims: Mapped[list[dict[str, Any]]] = mapped_column(JSON, default=list)
    tool_calls: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    hint_level: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    status: Mapped[str] = mapped_column(String(16), default="ok")
    latency_ms: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    tokens_in: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    tokens_out: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)


class ChatFeedback(Base):
    __tablename__ = "chat_feedback"
    __table_args__ = (CheckConstraint("stars BETWEEN 1 AND 5", name="ck_chat_feedback_stars"),)

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    message_id: Mapped[int] = mapped_column(ForeignKey("chat_messages.id", ondelete="CASCADE"), unique=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"), index=True)
    stars: Mapped[int] = mapped_column(Integer)
    comment: Mapped[Optional[str]] = mapped_column(Text, nullable=True)


class PlacementResult(Base):
    """Bài kiểm tra đầu vào (UC-06): một dòng mỗi người học, làm lại phải xác nhận."""

    __tablename__ = "placement_results"
    __table_args__ = (CheckConstraint("status IN ('completed', 'skipped')", name="ck_placement_status"),)

    user_id: Mapped[str] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"), primary_key=True)
    status: Mapped[str] = mapped_column(String(16))
    # [{exercise_version_id, skill_id, answer, correct}]: không ghi vào attempts để lượt làm trong bài
    # sau này vẫn là "đúng lần đầu" (placement chỉ là ước lượng ban đầu).
    answers: Mapped[list[dict[str, Any]]] = mapped_column(JSON, default=list)
    taken_count: Mapped[int] = mapped_column(Integer, default=1)
    completed_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)


class CompositionProject(Base):
    """Dự án Harmony Lab (FR-17, tài liệu 04 Bảng 8 và mục 6.8): lưu ký hiệu, thời gian theo phách, không lưu âm thanh.

    Thêm `style` (mẫu nền pop/ballad/bossa/lofi) và `created_at`/`updated_at` so với ERD; xem ADR-010 (chờ Thắng duyệt).
    """

    __tablename__ = "composition_projects"
    __table_args__ = (
        CheckConstraint("tempo_bpm BETWEEN 60 AND 160", name="ck_composition_tempo"),
        CheckConstraint("bars BETWEEN 4 AND 8", name="ck_composition_bars"),
    )

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    user_id: Mapped[str] = mapped_column(ForeignKey("users.id"), index=True)
    name: Mapped[str] = mapped_column(String(120))
    key: Mapped[str] = mapped_column(String(8))
    tempo_bpm: Mapped[int] = mapped_column(Integer)
    time_signature: Mapped[str] = mapped_column(String(8), default="4/4", server_default="4/4")
    bars: Mapped[int] = mapped_column(Integer)
    style: Mapped[str] = mapped_column(String(16))
    is_test: Mapped[bool] = mapped_column(Boolean, default=False, server_default=sa_false())
    # Bộ phối khí (ADR-012 đề xuất, migration a7c4d5e6f8b9): cùng seed + năng lượng + phiên bản luật → cùng bản phối.
    seed: Mapped[int] = mapped_column(Integer, default=1, server_default="1")
    energy: Mapped[int] = mapped_column(Integer, default=2, server_default="2")
    mix: Mapped[Optional[dict]] = mapped_column(JSON, nullable=True)
    arrangement_version: Mapped[int] = mapped_column(Integer, default=0, server_default="0")
    # Chế độ Bài hát (ADR-013 đề xuất, migration b8d5e6f7a9c1): các đoạn + vòng A/B/C + cờ hook/lên giọng.
    # NULL = dự án vòng lặp (mọi dự án trước 02/11 chiều), mở ở chế độ Vòng lặp như cũ.
    form: Mapped[Optional[dict]] = mapped_column(JSON, nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    updated_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    deleted_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)

    chord_events: Mapped[list["ChordEvent"]] = relationship(
        back_populates="project", cascade="all, delete-orphan", order_by="ChordEvent.start_beat")
    drum_events: Mapped[list["DrumEvent"]] = relationship(
        back_populates="project", cascade="all, delete-orphan", order_by="DrumEvent.start_beat")


class ChordEvent(Base):
    __tablename__ = "chord_events"

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    project_id: Mapped[str] = mapped_column(ForeignKey("composition_projects.id"), index=True)
    start_beat: Mapped[float] = mapped_column(Float)
    duration_beats: Mapped[float] = mapped_column(Float)
    symbol: Mapped[str] = mapped_column(String(32))

    project: Mapped[CompositionProject] = relationship(back_populates="chord_events")


class DrumEvent(Base):
    __tablename__ = "drum_events"
    # 22 mã trống/bộ gõ ≤ 8 ký tự của bộ phối khí + "hat" cũ (migration a7c4d5e6f8b9, ADR-012 đề xuất).
    __table_args__ = (CheckConstraint(
        "drum IN ('kick', 'snare', 'hat', 'rim', 'xstick', 'br_snare', 'hh_c', 'hh_o', 'hh_p', 'br_hh', 'ride', "
        "'ride_b', 'br_ride', 'crash', 'tom_h', 'tom_m', 'tom_f', 'conga_h', 'conga_l', 'shaker', 'tamb', 'tri', "
        "'clap')", name="ck_drum_kind"),)

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    project_id: Mapped[str] = mapped_column(ForeignKey("composition_projects.id"), index=True)
    drum: Mapped[str] = mapped_column(String(8))
    start_beat: Mapped[float] = mapped_column(Float)
    velocity: Mapped[int] = mapped_column(Integer)

    project: Mapped[CompositionProject] = relationship(back_populates="drum_events")


class ContentRevision(Base):
    """Bản sửa nội dung bài học do Quản trị viên tạo (ADR-023). Nội dung gốc vẫn ở curriculum_specs.py và được seed
    mỗi lần khởi động; bản sửa nằm riêng nên seed không ghi đè và có thể khôi phục về bản cũ bất kỳ.

    kind = "block": payload thay payload của khối `target`; kind = "visibility": payload {"hidden": bool} cho cả bài.
    Bản hiệu lực của một khối là bản `published` mới nhất; bản `draft` chỉ Quản trị viên xem trước.
    """

    __tablename__ = "content_revisions"
    __table_args__ = (
        CheckConstraint("kind IN ('block', 'visibility')", name="ck_content_revisions_kind"),
        CheckConstraint("status IN ('draft', 'published')", name="ck_content_revisions_status"),
    )

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    lesson_id: Mapped[str] = mapped_column(ForeignKey("lessons.id", ondelete="CASCADE"), index=True)
    kind: Mapped[str] = mapped_column(String(16))
    target: Mapped[str] = mapped_column(String(64))
    payload: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    status: Mapped[str] = mapped_column(String(16), default="draft")
    note: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    created_by: Mapped[Optional[str]] = mapped_column(ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    published_by: Mapped[Optional[str]] = mapped_column(ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    published_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)


class AdminAuditLog(Base):
    """Nhật ký thao tác của Quản trị viên (ai làm gì lên đối tượng nào). Không ghi nội dung tài liệu hay mật khẩu."""

    __tablename__ = "admin_audit_log"

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True)
    actor_id: Mapped[Optional[str]] = mapped_column(ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    action: Mapped[str] = mapped_column(String(48), index=True)
    target_type: Mapped[str] = mapped_column(String(32))
    target_id: Mapped[str] = mapped_column(String(96))
    detail: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)


class SourceDocument(Base):
    """Tài liệu nhạc lý Quản trị viên tải lên để AI tóm tắt thành bài nháp (ADR-025). Chỉ giữ chữ đã trích theo trang,
    không giữ file gốc. consent = đã tick "tôi có quyền dùng tài liệu này"; nội dung trang chọn có thể gửi tới Gemini."""

    __tablename__ = "source_documents"

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    uploaded_by: Mapped[Optional[str]] = mapped_column(ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    filename: Mapped[str] = mapped_column(String(240))
    kind: Mapped[str] = mapped_column(String(8))
    size_bytes: Mapped[int] = mapped_column(Integer)
    sha256: Mapped[str] = mapped_column(String(64))
    source_title: Mapped[str] = mapped_column(String(300))
    source_note: Mapped[Optional[str]] = mapped_column(String(300), nullable=True)
    consent: Mapped[bool] = mapped_column(Boolean, default=False)
    pages: Mapped[list[str]] = mapped_column(JSON, default=list)
    # Cổng nhạc lý (T1): chỉ tài liệu "accepted" mới được dùng để sinh bài; "pending" chờ Quản trị viên duyệt.
    relevance_status: Mapped[str] = mapped_column(String(10), default="accepted", server_default="accepted")
    relevance_score: Mapped[Optional[float]] = mapped_column(Float, nullable=True)
    relevance_reason: Mapped[Optional[str]] = mapped_column(Text, nullable=True)
    relevance_detail: Mapped[Optional[dict]] = mapped_column(JSON, nullable=True)
    reviewed_by: Mapped[Optional[str]] = mapped_column(String(64), nullable=True)
    reviewed_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    deleted_at: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True), nullable=True)

    __table_args__ = (CheckConstraint("relevance_status IN ('accepted', 'pending', 'rejected')", name="ck_source_documents_relevance_status"),)


class AiLessonDraft(Base):
    """Bản nháp bài học do AI tóm tắt từ SourceDocument. AI không bao giờ tự xuất bản: chỉ Quản trị viên bấm xuất bản,
    lúc đó mới tạo Lesson/LessonBlock/Exercise thật (ADR-025)."""

    __tablename__ = "ai_lesson_drafts"
    __table_args__ = (CheckConstraint("status IN ('draft', 'published', 'rejected')", name="ck_ai_lesson_drafts_status"),)

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    document_id: Mapped[str] = mapped_column(ForeignKey("source_documents.id", ondelete="CASCADE"), index=True)
    created_by: Mapped[Optional[str]] = mapped_column(ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    status: Mapped[str] = mapped_column(String(16), default="draft")
    page_from: Mapped[int] = mapped_column(Integer)
    page_to: Mapped[int] = mapped_column(Integer)
    content: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    engine_report: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    model: Mapped[Optional[str]] = mapped_column(String(80), nullable=True)
    tokens_in: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    tokens_out: Mapped[Optional[int]] = mapped_column(Integer, nullable=True)
    published_lesson_id: Mapped[Optional[str]] = mapped_column(String(32), nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    updated_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, onupdate=utcnow)


from sqlalchemy import event, inspect as sa_inspect, select  # noqa: E402

_LOCKED_VERSION_COLUMNS = (
    "id", "exercise_id", "version", "kind", "prompt", "options", "grading_strategy", "answer_key",
    "grader_config", "explanation", "provenance", "content_hash", "snapshot_origin",
)


def _has_attempts(connection, version_id: str) -> bool:
    return connection.execute(
        select(Attempt.id).where(Attempt.exercise_version_id == version_id).limit(1)
    ).first() is not None


def _really_changed(state, name: str) -> bool:
    # Gán lại đúng giá trị cũ vẫn để lại history; chỉ tính là đổi khi giá trị khác thật.
    history = state.attrs[name].history
    if not history.has_changes():
        return False
    if history.deleted and history.added:
        return history.deleted[0] != history.added[0]
    return True


def _old_value(state, name: str):
    history = state.attrs[name].history
    if history.deleted:
        return history.deleted[0]
    return getattr(state.object, name)


@event.listens_for(ExerciseVersion, "before_update")
def _guard_version_update(_mapper, connection, target: ExerciseVersion) -> None:
    from ..content.versioning import ImmutableVersionError

    state = sa_inspect(target)
    changed = [name for name in _LOCKED_VERSION_COLUMNS if _really_changed(state, name)]
    old_status = _old_value(state, "status")
    if old_status == "published" and target.status != "published":
        raise ImmutableVersionError(f"Phiên bản {target.id} đã phát hành, không được chuyển về {target.status}.")
    if changed and (old_status == "published" or _has_attempts(connection, _old_value(state, "id"))):
        raise ImmutableVersionError(
            f"Phiên bản {target.id} đã khóa (đã phát hành hoặc đã có lượt làm); không sửa {', '.join(changed)}. "
            "Hãy phát hành phiên bản mới."
        )


@event.listens_for(ExerciseVersion, "before_delete")
def _guard_version_delete(_mapper, connection, target: ExerciseVersion) -> None:
    from ..content.versioning import ImmutableVersionError

    if target.status == "published" or _has_attempts(connection, target.id):
        raise ImmutableVersionError(f"Không xóa phiên bản {target.id}: đã phát hành hoặc đã có lượt làm. Dùng xóa mềm câu hỏi.")


@event.listens_for(Exercise, "before_update")
def _guard_exercise_identity(_mapper, connection, target: Exercise) -> None:
    from ..content.versioning import ImmutableVersionError

    state = sa_inspect(target)
    moved = [name for name in ("lesson_id", "skill_id") if _really_changed(state, name)]
    if moved:
        has_versions = connection.execute(
            select(ExerciseVersion.id).where(ExerciseVersion.exercise_id == target.id).limit(1)
        ).first() is not None
        if has_versions:
            raise ImmutableVersionError(f"Câu {target.id} đã có phiên bản; đổi {', '.join(moved)} thì phải tạo câu mới với id mới.")


class AiSummaryJob(Base):
    """Việc AI tóm tắt CẢ tài liệu (ADR-029): chia phần theo chương/mục, mỗi phần thành một bản nháp, chạy nền.
    `parts` giữ trạng thái từng phần để hết hạn mức thì tạm dừng và lần sau chạy tiếp từ phần đang dở."""

    __tablename__ = "ai_summary_jobs"
    __table_args__ = (CheckConstraint("status IN ('running', 'paused', 'done', 'cancelled')", name="ck_ai_summary_jobs_status"),)

    id: Mapped[str] = mapped_column(String(36), primary_key=True)
    document_id: Mapped[str] = mapped_column(ForeignKey("source_documents.id", ondelete="CASCADE"), index=True)
    created_by: Mapped[Optional[str]] = mapped_column(ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    status: Mapped[str] = mapped_column(String(12), default="running")
    pause_reason: Mapped[Optional[str]] = mapped_column(String(24), nullable=True)
    parts: Mapped[list[dict[str, Any]]] = mapped_column(JSON, default=list)
    skipped_pages: Mapped[list[dict[str, Any]]] = mapped_column(JSON, default=list)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    updated_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, onupdate=utcnow)


class AppSetting(Base):
    """Cài đặt hệ thống (ADR-036). Dòng `ai_enabled` của công tắc AI cũ không còn được đọc (ADR-048: bật/tắt AI chỉ
    bằng .env); giữ bảng để không phải viết migration. Khóa API KHÔNG lưu ở đây, chỉ ở .env."""

    __tablename__ = "app_settings"

    key: Mapped[str] = mapped_column(String(64), primary_key=True)
    value: Mapped[dict[str, Any]] = mapped_column(JSON, default=dict)
    updated_by: Mapped[Optional[str]] = mapped_column(ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    updated_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, onupdate=utcnow)


class MediaFile(Base):
    """File âm thanh Quản trị viên tải lên cho khối "ví dụ nghe" (FR-ADM-37). Lưu trong CSDL (tối đa 5 MB) để sao lưu cùng dữ liệu
    và không cần thêm ổ đĩa cho Docker. Nguồn và giấy phép nằm ở payload khối, không ở đây."""

    __tablename__ = "media_files"

    id: Mapped[str] = mapped_column(String(64), primary_key=True)
    filename: Mapped[str] = mapped_column(String(200))
    content_type: Mapped[str] = mapped_column(String(60))
    size: Mapped[int] = mapped_column(Integer)
    data: Mapped[bytes] = mapped_column(LargeBinary)
    created_by: Mapped[Optional[str]] = mapped_column(ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
