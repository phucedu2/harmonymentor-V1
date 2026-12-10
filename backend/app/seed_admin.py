# [BV] File này: lệnh tạo tài khoản Quản trị viên: python -m app.seed_admin --email ...
# [BV] Ai gọi: người cài đặt chạy tay (docker compose exec api ...), không có nút hay API nào.
# [BV] Vào → ra: email + mật khẩu (biến ADMIN_PASSWORD hoặc gõ ẩn) → user role="admin", đã xác minh email.
# [BV] Thầy hỏi "sao không cho nâng quyền trên web?" → bớt một chỗ bị tấn công; admin chỉ tạo được khi có quyền vào máy chủ.
"""Tạo hoặc nâng quyền tài khoản Quản trị viên.

    python -m app.seed_admin --email admin@example.com
Mật khẩu lấy từ biến ADMIN_PASSWORD hoặc hỏi trực tiếp, không nhận qua tham số dòng lệnh
(tránh lưu vào lịch sử shell) và không bao giờ in ra.
"""

from __future__ import annotations

import argparse
import getpass
import os
import sys
import uuid
from datetime import datetime, timezone

from sqlalchemy import select

from .auth.security import hash_password, password_problem
from .auth.service import EMAIL_RE, normalize_email
from .db.models import User
from .db.session import SessionLocal


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Tạo hoặc nâng quyền admin.")
    parser.add_argument("--email", required=True)
    parser.add_argument("--name", default="Quản trị viên")
    args = parser.parse_args(argv)

    email = normalize_email(args.email)
    if not EMAIL_RE.match(email):
        print("Email chưa đúng định dạng.", file=sys.stderr)
        return 2
    with SessionLocal() as db:
        user = db.scalar(select(User).where(User.email == email))
        password = os.getenv("ADMIN_PASSWORD")
        if user is None or password:
            if not password:
                try:
                    password = getpass.getpass("Mật khẩu admin: ")
                except EOFError:  # chạy không có terminal (docker compose exec -T, CI)
                    print("Không đọc được mật khẩu: đặt biến ADMIN_PASSWORD.", file=sys.stderr)
                    return 2
            problem = password_problem(password, email)
            if problem:
                print(problem, file=sys.stderr)
                return 2
        if user is None:
            user = User(id=str(uuid.uuid4()), email=email, display_name=args.name)
            db.add(user)
        if password:
            user.hashed_password = hash_password(password)
            # Đặt lại mật khẩu bằng lệnh cũng là đổi mật khẩu: phiên cũ phải chết (ADR-040, A2).
            now = datetime.now(timezone.utc)
            user.password_changed_at = now.replace(microsecond=now.microsecond // 1000 * 1000)
        if user.email_verified_at is None:  # 12A: admin tạo bằng lệnh coi như đã xác minh email
            user.email_verified_at = datetime.now(timezone.utc)
        user.role = "admin"
        user.is_active = True
        db.commit()
        print(f"Đã đặt quyền admin cho {email}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
