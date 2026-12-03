// [BV] File này: đổi mã lỗi máy chủ (INVALID_CREDENTIALS, LOGIN_LOCKED, RATE_LIMITED...) thành câu tiếng Việt dễ hiểu.
// [BV] Ai gọi: LoginPage, RegisterPage, SecurityCard.
// [BV] Vào → ra: ApiRequestError → câu thông báo (kèm số phút phải chờ nếu bị khóa).
import { ApiRequestError } from "../../lib/http";

/** Đổi mã lỗi của ADR-004 thành câu tiếng Việt cho người học. */
export function authErrorMessage(error: unknown): string {
  if (!(error instanceof ApiRequestError)) return "Có lỗi không mong muốn. Bạn thử lại nhé.";
  switch (error.code) {
    case "INVALID_CREDENTIALS":
      return "Email hoặc mật khẩu chưa đúng.";
    case "LOGIN_LOCKED": {
      const minutes = error.retryAfterSeconds ? Math.ceil(error.retryAfterSeconds / 60) : 15;
      return `Bạn đã nhập sai mật khẩu nhiều lần nên tài khoản tạm khóa để bảo vệ bạn. Hãy thử lại sau khoảng ${minutes} phút.`;
    }
    case "RATE_LIMITED": {
      const minutes = error.retryAfterSeconds ? Math.max(1, Math.ceil(error.retryAfterSeconds / 60)) : 10;
      return `Bạn thao tác hơi nhanh. Hãy thử lại sau khoảng ${minutes} phút.`;
    }
    case "VALIDATION_ERROR":
      return "Thông tin chưa hợp lệ, bạn xem lại các ô được đánh dấu.";
    default:
      if (error.status === 404) return "Máy chủ chưa bật chức năng đăng nhập. Hãy báo nhóm backend.";
      return error.message;
  }
}

export function fieldErrors(error: unknown): Record<string, string> {
  return error instanceof ApiRequestError && error.fields ? error.fields : {};
}
