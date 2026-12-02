# ADR-044: Quản trị viên thêm, sửa, ẩn câu hỏi của bài gốc L01–L12

- Ngày: 02/12/2026
- Trạng thái: Phúc chọn phương án A (02/12/2026); chờ Thắng duyệt kỹ thuật.
- Bối cảnh: góp ý thầy khi xem demo ("toàn bộ câu này cố định hết… admin có đổi được không? muốn cập nhật câu hỏi khác thì
  em làm sao?", ghi âm phan1 05:06–07:04). Trước đây câu bài gốc chỉ đổi được bằng cách sửa `curriculum_specs.py` rồi
  tăng `version` (ADR-006); Admin chỉ xem.

## Quyết định

1. Trang Quản trị cho thêm, sửa, ẩn câu luyện tập ở **mọi** bài, kể cả bài gốc. Thêm/sửa khối lý thuyết, mẫu câu và ví dụ
   của bài gốc vẫn giữ như cũ (khối lý thuyết đã sửa được qua ADR-023).
2. Sửa = thêm phiên bản mới (`{id}-v{n+1}`), bản cũ giữ nguyên để chấm lại lượt cũ. ADR-006 vẫn đúng: không phiên bản nào bị sửa tại chỗ.
3. Seed chạy mỗi lần khởi động **bỏ qua** câu có trong nhật ký Quản trị viên (`exercise.create|update|retire`):
   không ghi đè đề, không bỏ ẩn, không coi câu Admin thêm là "mồ côi" (`SEED_EXERCISE_MISSING`). Đọc từ nhật ký nên không cần migration.
4. Câu bài gốc chỉ mở form khi dựng lại form rồi lưu ra **đúng luật chấm cũ** (chiến lược chấm, đáp án, phương án, cấu hình chấm).
   Khi sửa mà không đổi dạng câu thì giữ nhãn dạng và cấu hình chấm của bài gốc (ví dụ phân biệt hoa thường `M3`/`m3`).
   Đo ngày 02/12/2026 trên 73 câu L01–L11: 58 câu mở được form; 15 câu chấm theo cách riêng chỉ cho "Bỏ câu" rồi thêm câu mới.
5. Nguồn của câu bài gốc giữ nguyên, thêm dòng "Quản trị viên sửa bằng form" (nguyên tắc 11).
6. Lưu không đổi gì thì không tạo phiên bản.

## Hệ quả và rủi ro

- Câu Admin đã đụng tới không còn nhận cập nhật từ `curriculum_specs.py`. Muốn trả về bản trong code thì phải xóa dòng nhật ký
  của câu đó (việc của người quản trị CSDL, không có nút trên web).
- Bỏ câu đang gắn với khối "Kiểm tra nhanh" thì khối đó ẩn khỏi bài (giao diện đã ghi chú cho Admin).
- Thêm câu vào bài làm điều kiện hoàn thành bài (đúng hết các câu) có thêm câu; người đã hoàn thành không bị ảnh hưởng.
- Kiểm thử: `backend/tests/test_gop_y_0212_cau_bai_goc.py` (7 test, CSDL riêng).
