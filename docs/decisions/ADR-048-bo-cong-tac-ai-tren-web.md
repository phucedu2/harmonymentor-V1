# ADR-048: Bỏ công tắc AI trên trang Admin, bật/tắt AI chỉ bằng `.env`

- Ngày: 04/12/2026
- Trạng thái: Phúc chọn 1A, 2A, 5A (04/12/2026). Thay mục 2 của ADR-036.
- Liên quan: ADR-036 (công tắc AI lưu CSDL), nguyên tắc 3 trong CLAUDE.md (`AI_ENABLED=false` vẫn demo trọn vòng).

## Bối cảnh

ADR-036 thêm khung "Công tắc AI: Đang bật / Tắt AI" ở tab AI soạn bài. AI chỉ chạy khi cả `.env` lẫn công tắc cùng bật.
Phúc yêu cầu bỏ khung này trước buổi bảo vệ 05/12: hai nơi cùng quyết định bật/tắt khiến khó giải thích
("vì sao AI không chạy?" phải xem cả `.env` lẫn CSDL), và công tắc trùng việc với `AI_ENABLED`.

## Quyết định

1. Bỏ khung công tắc trên giao diện (`AiDraftTab.tsx`) và hàm `adminSetAiSwitch` trong `api.ts`.
2. Bỏ luôn phía máy chủ: xóa `app/core/ai_switch.py` và API `PUT /admin/ai/switch`. AI Tutor, bộ nhúng gợi ý,
   provider soạn bài chỉ còn đọc `.env` (`AI_ENABLED` + khóa Gemini) qua `get_provider` / `get_embedder`.
3. `GET /admin/ai/status` trả `{enabled, env_ready}` (bỏ `switch_on`). Khi AI tắt, tab vẫn hiện dòng báo
   "Tính năng AI đang tắt (máy chủ chưa có AI_ENABLED=true hoặc khóa Gemini trong .env)".
4. Giữ bảng `app_settings` (không viết migration xóa bảng, tránh rủi ro ngay trước buổi bảo vệ). Dòng `ai_enabled`
   cũ trong CSDL, nếu có, **bị bỏ qua**: máy nào từng bấm "Tắt AI" vẫn có AI khi `.env` bật. Có test khóa điều này.

## Vì sao không chỉ ẩn khung

Nếu chỉ ẩn giao diện mà máy chủ còn đọc công tắc, CSDL đang lưu "tắt" sẽ làm AI tắt mà không còn nút bật lại.

## Hệ quả

- Muốn tắt AI nhanh lúc demo: đặt `AI_ENABLED=false` trong `.env` rồi `docker compose up -d api` (khởi động lại container api).
- Nhật ký cũ `ai.switch.on/off` vẫn giữ trong `admin_audit_log`, không có bản ghi mới.
- Kiểm thử: `backend/tests/test_admin_quyen_ai.py` (không còn API công tắc, dòng CSDL cũ bị bỏ qua, `.env` tắt thì không có provider).
