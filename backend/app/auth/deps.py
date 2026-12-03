# [BV] File này: "người gác cổng" cho mọi API cần đăng nhập: đọc JWT, tìm user, chặn người không phải admin.
# [BV] Ai gọi: mọi router dùng Depends(get_current_user) hoặc Depends(require_admin) (vd /me, /admin/*).
# [BV] Vào → ra: header "Authorization: Bearer <JWT>" → đối tượng User; sai thì 401, không phải admin thì 403.
# [BV] Thầy hỏi "học viên gọi thẳng /admin được không?" → không: require_admin kiểm role từ CSDL, trả 403.
"""Phụ thuộc FastAPI: lấy người dùng từ Bearer token, chặn người không phải admin."""

from __future__ import annotations

from fastapi import Depends, Request
from sqlalchemy.orm import Session

from ..core.errors import AppError
from ..db.models import User
from ..db.session import get_db
from .security import decode_access_token, password_stamp


def _unauthorized() -> AppError:
    return AppError(401, "UNAUTHORIZED", "Bạn cần đăng nhập.", headers={"WWW-Authenticate": "Bearer"})


def get_current_user(request: Request, db: Session = Depends(get_db)) -> User:
    header = request.headers.get("Authorization", "")
    scheme, _, token = header.partition(" ")
    if scheme.lower() != "bearer" or not token:
        raise _unauthorized()
    # [BV] Kiểm chữ ký + hạn của JWT. Hết hạn → 401 → frontend tự gọi /auth/refresh rồi gửi lại.
    payload = decode_access_token(token.strip())
    if payload is None:
        raise _unauthorized()
    user = db.get(User, payload["sub"])
    # Người dùng bị khóa hoặc người học mô phỏng (không đăng nhập được, nguyên tắc 9) đều bị chặn.
    if user is None or not user.is_active or user.is_synthetic:
        raise _unauthorized()
    # A2: token cấp trước lần đổi/đặt lại mật khẩu gần nhất bị từ chối ngay, không đợi hết 30 phút.
    # [BV] Đổi/đặt lại mật khẩu thì mọi JWT cũ chết ngay (so mốc pwd trong vé với CSDL), không đợi hết 30 phút.
    if user.password_changed_at is not None and payload.get("pwd") != password_stamp(user.password_changed_at):
        raise _unauthorized()
    return user


# [BV] Phân quyền: role != "admin" → 403 FORBIDDEN.
def require_admin(user: User = Depends(get_current_user)) -> User:
    if user.role != "admin":
        raise AppError(403, "FORBIDDEN", "Chức năng này chỉ dành cho Quản trị viên.")
    return user


# [BV] Lấy IP thật (dùng cho khóa đăng nhập, rate limit). Sau nginx thì đọc X-Forwarded-For khi bật TRUST_PROXY.
def client_ip(request: Request, trust_proxy: bool) -> str:
    if trust_proxy:
        forwarded = request.headers.get("X-Forwarded-For", "")
        if forwarded:
            return forwarded.split(",")[0].strip()
    return request.client.host if request.client else "unknown"
