# Tài liệu theo giai đoạn

Thư mục này gom báo cáo triển khai (`PHASE_*`), nhật ký kiểm chứng (`VERIFICATION_*`) và các bản kiểm định gắn với từng giai đoạn. Mỗi giai đoạn một thư mục con, nên báo cáo và bằng chứng của cùng một đợt việc nằm cạnh nhau.

Tên file giữ nguyên như lúc viết, chỉ đổi chỗ (30/10/2026, theo góp ý của thầy), nên `git log --follow <file>` vẫn xem được toàn bộ lịch sử.

Các giai đoạn 0.2 → 2.3 là lộ trình của bản code gốc (zip v0.1.0 → v0.5.3), viết theo SRS v1.3. Từ 23/10/2026 nguồn sự thật là bộ tài liệu bản 2.1 trong [`docs/SRS/`](../SRS/), nên số liệu và mã FR trong các file dưới đây là lịch sử, không phải trạng thái hiện tại.

| Giai đoạn | Phiên bản | Nội dung | File |
|---|---|---|---|
| [phase-0.2](phase-0.2/) | v0.1.0 | Ổn định chấm điểm và khung học tập | [PHASE_0_2_IMPLEMENTATION.md](phase-0.2/PHASE_0_2_IMPLEMENTATION.md) |
| [phase-0.3-0.4](phase-0.3-0.4/) | v0.3.0-dev | Khung ứng dụng, cơ sở dữ liệu, hợp đồng học tập | [PHASE_0_3_0_4_IMPLEMENTATION.md](phase-0.3-0.4/PHASE_0_3_0_4_IMPLEMENTATION.md), [VERIFICATION_PHASE_0_3_0_4.txt](phase-0.3-0.4/VERIFICATION_PHASE_0_3_0_4.txt) |
| [phase-0.4B](phase-0.4B/) | v0.3.1-dev | Kiểm toán nguồn giáo trình, đặc tả nội dung | [PHASE_0_4B_IMPLEMENTATION.md](phase-0.4B/PHASE_0_4B_IMPLEMENTATION.md), [VERIFICATION_PHASE_0_4B.txt](phase-0.4B/VERIFICATION_PHASE_0_4B.txt) |
| [phase-1](phase-1/) | v0.4.0-dev | Lát cắt dọc nền tảng học tập | [PHASE_1_IMPLEMENTATION.md](phase-1/PHASE_1_IMPLEMENTATION.md), [VERIFICATION_PHASE_1.txt](phase-1/VERIFICATION_PHASE_1.txt) |
| [phase-A](phase-A/) | v0.4.0 | Giai đoạn A: ổn định nền, kế hoạch B–F, truy vết FR theo SRS v1.3 | [PHASE_A_PLAN.md](phase-A/PHASE_A_PLAN.md), [PHASE_A_TRUY_VET_FR.md](phase-A/PHASE_A_TRUY_VET_FR.md) |
| [phase-2](phase-2/) | v0.5.0-dev | Lớp âm nhạc tương tác (piano, ký âm, âm thanh) | [PHASE_2_IMPLEMENTATION.md](phase-2/PHASE_2_IMPLEMENTATION.md), [VERIFICATION_PHASE_2.txt](phase-2/VERIFICATION_PHASE_2.txt), [BEGINNER_CONTENT_AUDIT_PHASE_2.md](phase-2/BEGINNER_CONTENT_AUDIT_PHASE_2.md) |
| [phase-2.1](phase-2.1/) | v0.5.1-dev | Sửa lỗi ký âm làm trắng trang | [PHASE_2_1_NOTATION_HOTFIX.md](phase-2.1/PHASE_2_1_NOTATION_HOTFIX.md), [VERIFICATION_PHASE_2_1_HOTFIX.txt](phase-2.1/VERIFICATION_PHASE_2_1_HOTFIX.txt) |
| [phase-2.2](phase-2.2/) | v0.5.2-dev | Viết lại Bài 1 cho người mới bắt đầu | [PHASE_2_2_LESSON1_PEDAGOGY_REWRITE.md](phase-2.2/PHASE_2_2_LESSON1_PEDAGOGY_REWRITE.md), [VERIFICATION_PHASE_2_2.txt](phase-2.2/VERIFICATION_PHASE_2_2.txt) |
| [phase-2.3](phase-2.3/) | v0.5.3-dev | Bài 1 nhiều giọng; kiểm định dưới góc nhìn người mới học (20/10, sau khi gộp Giai đoạn B) | [PHASE_2_3_MULTIKEY_LESSON1.md](phase-2.3/PHASE_2_3_MULTIKEY_LESSON1.md), [VERIFICATION_PHASE_2_3.txt](phase-2.3/VERIFICATION_PHASE_2_3.txt), [AUDIT_NGUOI_MOI_HOC.md](phase-2.3/AUDIT_NGUOI_MOI_HOC.md) |
| [phuc-music](../phuc-music/) | v0.5.4-dev | Gộp khu học v0.5.3 vào nền main, xưởng sáng tác (Bước 0–4), backing track ban nhạc thật (02/11) | [00_KHAO_SAT.md](../phuc-music/00_KHAO_SAT.md), [01_NHAT_KY_GOP.md](../phuc-music/01_NHAT_KY_GOP.md), [BAO_CAO_BUOC_1.md](../phuc-music/BAO_CAO_BUOC_1.md), [BAO_CAO_BUOC_2.md](../phuc-music/BAO_CAO_BUOC_2.md), [BAO_CAO_BUOC_3.md](../phuc-music/BAO_CAO_BUOC_3.md), [BAO_CAO_BUOC_4.md](../phuc-music/BAO_CAO_BUOC_4.md), [BAO_CAO_BACKING_TRACK.md](../phuc-music/BAO_CAO_BACKING_TRACK.md) |
| [ai-gd0](ai-gd0/) | v0.5.4-dev | Pipeline AI của giảng viên, GĐ0: kiểm hiện trạng, mô phỏng mở khóa L01–L04, kiểm Gemini, kế hoạch GĐ1–GĐ4 (04/11) | [KE_HOACH_AI.md](ai-gd0/KE_HOACH_AI.md), [mo_phong_mo_khoa_2026-11-04.md](ai-gd0/mo_phong_mo_khoa_2026-11-04.md) |
| [ai-gd1](ai-gd1/) | v0.5.4-dev | Pipeline AI GĐ1: ánh xạ kỹ năng ADR-008, mastery EMA, luật ôn 2A, bài kiểm tra đầu vào (04/11) | [BAO_CAO.md](ai-gd1/BAO_CAO.md), [nguoi_mau_2026-11-04.md](ai-gd1/nguoi_mau_2026-11-04.md) |
| [ai-gd2](ai-gd2/) | v0.5.4-dev | Pipeline AI GĐ2: hệ gợi ý 3 tầng (luật, nội dung Gemini/TF-IDF, KNN chiều chung), G-3 ba danh sách, mục tiêu học, thẻ Dashboard (04/11) | [BAO_CAO.md](ai-gd2/BAO_CAO.md) |
| [ai-gd3](ai-gd3/) | v0.5.4-dev | Pipeline AI GĐ3: AI Tutor có trích dẫn (RAG Gemini + BM25), kiểm Music Engine, chống prompt injection, giải thích lỗi 3 mức, khung chat nổi (04/11) | [BAO_CAO.md](ai-gd3/BAO_CAO.md) |
| [ai-gd4](ai-gd4/) | v0.5.4-dev | Pipeline AI GĐ4: thực nghiệm hệ gợi ý (2.000 người mô phỏng, P0–P3) và AI Tutor (bộ chuẩn 30 câu, Gemini so với BM25, chặn, guardrail, độ trễ) (04/11) | [BAO_CAO_THUC_NGHIEM.md](ai-gd4/BAO_CAO_THUC_NGHIEM.md) |
| [demo-1011](demo-1011/) | v0.5.4-dev | Demo AI 10/11: 6 câu nháp gỡ lộ trình L02–L04, 5 câu vàng AI Tutor, kiểm quãng trong lời AI, 2 kịch bản E2E trên giao diện thật. |
| [wow-ui-thu-nghiem](wow-ui-thu-nghiem/) | 0.5.4-dev | Thử nghiệm trang chủ "wow": cuộn GSAP + âm thanh, Đồng & Gỉ (gộp vào phuc-music 04/11) | [BAO_CAO_WOW_UI.md](wow-ui-thu-nghiem/BAO_CAO_WOW_UI.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy G1–G7, GĐ0: kiểm kê kho RAG, đo lại BM25 / MiniLM / e5-small, 10 lỗ hổng định tuyến (06/11) | [00_KIEM_KE_RAG.md](ai-gop-y/00_KIEM_KE_RAG.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy G1/G3, GĐ1: AI Tutor định tuyến 4 luồng (trong bài / ngoài bài theo Music Engine hoặc "không biết" / từ chối / hướng dẫn sử dụng), e5-small cục bộ, ngưỡng do script chọn, ADR-017 (06/11) | [01_DINH_TUYEN.md](ai-gop-y/01_DINH_TUYEN.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy GĐ2: dữ liệu AI Tutor 1.011 câu (train/dev/test tạm, Claude viết đóng vai người học, tách theo nhóm), train lại tầng 1, sửa luật định tuyến, nguồn theo khối (07/11) | [02_DU_LIEU.md](ai-gop-y/02_DU_LIEU.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy G6, GĐ2b: fine-tune e5-small trên CPU (AUC tách A khỏi B/C 0,79 → 0,88), ngưỡng riêng, ADR-018; chưa bật mặc định (07/11) | [03_FINETUNE.md](ai-gop-y/03_FINETUNE.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy G2, GĐ3: nháp lý thuyết L05 Secondary Dominants (11 khối, đối chiếu Music Engine bằng test, ẩn tới khi Astra/Đạt duyệt) (07/11) | [04_L05_NHAP.md](ai-gop-y/04_L05_NHAP.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy GĐ2c: train lại tầng 1 và e5 với kho L01–L05 + 14 nhóm câu mới; e5 gốc 72% → 86% đúng luồng trên 50 câu tham khảo; chưa đạt mục tiêu (08/11) | [05_TRAIN_LAI_KHO_L05.md](ai-gop-y/05_TRAIN_LAI_KHO_L05.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy GĐ3: nháp lý thuyết L06 (hợp âm mượn), L07 (tension, chord-scale), L08 (shell voicing); đối chiếu Music Engine bằng 22 test, ẩn tới khi Đạt duyệt (08/11) | [06_L06_L08_NHAP.md](ai-gop-y/06_L06_L08_NHAP.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy GĐ4: kênh Dây (cello CC0) và 3 âm sắc guitar cho backing track Harmony Lab (08/11) | [07_NHAC_CU_GD4.md](ai-gop-y/07_NHAC_CU_GD4.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy GĐ5: trả lời Luyện tập bằng piano ảo (Engine chấm), liên kết học thêm bên ngoài cho L01–L05 (nháp chờ Đạt duyệt) (09/11) | [08_THUC_HANH_GD5.md](ai-gop-y/08_THUC_HANH_GD5.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Góp ý thầy GĐ6: khung đánh giá tổng kết, số đã đo kèm mức tin, kế hoạch thử với người học thật và phiếu đồng ý mẫu (09/11) | [09_DANH_GIA_CUOI_GD6.md](ai-gop-y/09_DANH_GIA_CUOI_GD6.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Định tuyến an toàn: luật khái niệm chưa dạy (thế đảo, quãng kép, vòng quãng 5) + khớp không dấu; B/C trả lời như bài 12% → 0% trên phiếu 50 câu (không độc lập), test_tam chưa đổi (09/11) | [10_AN_TOAN_DINH_TUYEN.md](ai-gop-y/10_AN_TOAN_DINH_TUYEN.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Phiếu dev 30 câu của Phúc: sửa "B diminished" ra B trưởng (engine_query, chờ Thắng), e5 gốc 90% đúng luồng, R@1 truy xuất 4/12 (không độc lập) (09/11) | [13_PHIEU_PHUC_DEV.md](ai-gop-y/13_PHIEU_PHUC_DEV.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Phát hành L06–L08 cho người học và 15 liên kết sách mở sau khi Đạt duyệt; chưa nạp kho AI Tutor (09/11) | [14_PHAT_HANH_L06_L08.md](ai-gop-y/14_PHAT_HANH_L06_L08.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Mở bài L05, L06, L08 cho người học (L07 chờ Engine); L06, L08 vào kho AI Tutor, chọn lại ngưỡng; đính chính báo cáo 14 (10/11) | [15_MO_KHOA_L05_L06_L08.md](ai-gop-y/15_MO_KHOA_L05_L06_L08.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Mở rộng Music Engine (hợp âm 9/13, mixolydian, ADR-019), mở bài L07, L07 vào kho AI Tutor (11/11) | [16_MO_KHOA_L07_ENGINE_MO_RONG.md](ai-gop-y/16_MO_KHOA_L07_ENGINE_MO_RONG.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | AI Tutor trả lời mọi câu âm nhạc: luồng B gọi Gemini kèm nhãn "kiến thức chung", Engine quét nốt; ngoài âm nhạc thì từ chối (ADR-020, 12/11) | [ADR-020](../decisions/ADR-020-ai-tutor-tra-loi-moi-cau-am-nhac.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Quản trị: sửa chữ khối bài (nháp, Engine soát, lịch sử), người dùng, thống kê có biểu đồ (ADR-023, 12/11) | [ADR-023](../decisions/ADR-023-quan-tri-noi-dung-nguoi-dung-thong-ke.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | Quiz 10 câu theo kỹ năng, bản rút gọn từ ngân hàng câu (ADR-024, 12/11) | [ADR-024](../decisions/ADR-024-quiz-theo-ky-nang-rut-gon.md) |
| [ai-gop-y](ai-gop-y/) | v0.5.4-dev | AI tóm tắt tài liệu nhạc lý thành bản nháp bài học, Admin duyệt rồi mới xuất bản (ADR-025, 12/11) | [ADR-025](../decisions/ADR-025-ai-tom-tat-tai-lieu-thanh-ban-nhap.md) |
| [ra-soat-14-11](ra-soat-14-11/) | v0.5.4-dev | Sửa lỗi rà soát còn lại: RS-07, 17, 19, 20 (HM-011), 27, 28, 29; nháp RS-04, RS-11; đề xuất RS-08 | [BAO_CAO.md](ra-soat-14-11/BAO_CAO.md) |
| [gop-y-thay](gop-y-thay/) | v0.5.4-dev | Góp ý thầy T1–T6, cổng G1 (T4): ví dụ hợp âm đổi giọng bằng Engine, 14/11 | [G1_BAO_CAO.md](gop-y-thay/G1_BAO_CAO.md) |
| [gop-y-thay](gop-y-thay/) | v0.5.4-dev | Góp ý thầy T1–T6, cổng G2 (T1): cổng nhạc lý cho tài liệu Admin tải lên, 15/11 | [G2_BAO_CAO.md](gop-y-thay/G2_BAO_CAO.md) |
| [gop-y-thay](gop-y-thay/) | v0.5.4-dev | Góp ý thầy T1–T6, cổng G3 (T3): Qdrant, nạp dữ liệu và truy vấn, 15/11 | [G3_BAO_CAO.md](gop-y-thay/G3_BAO_CAO.md) |
| [gop-y-thay](gop-y-thay/) | v0.5.4-dev | Góp ý thầy T1–T6, cổng G4 (T3): pipeline chatbot kiểu n8n, lạc đề trả lời ngắn, 15/11 | [G4_BAO_CAO.md](gop-y-thay/G4_BAO_CAO.md) |
| [gop-y-thay](gop-y-thay/) | v0.5.4-dev | Góp ý thầy T1–T6, cổng G5 (T2): bộ đánh giá 115 ca, hồi quy, hiệu chỉnh ngưỡng Qdrant, 15/11 | [G5_BAO_CAO.md](gop-y-thay/G5_BAO_CAO.md) |
| [gop-y-thay](gop-y-thay/) | v0.5.4-dev | Góp ý thầy T1–T6, cổng G6 (T6): bộ phân loại liên quan nhạc lý tự train, công tắc RELEVANCE_SCORER, MODEL_CARD, 15/11 | [G6_BAO_CAO.md](gop-y-thay/G6_BAO_CAO.md) |
| [gop-y-thay](gop-y-thay/) | v0.5.4-dev | Góp ý thầy T1–T6, cổng G7: bản đồ góp ý, demo 5 phút, tổng kết, 15/11 | [G7_BAO_CAO.md](gop-y-thay/G7_BAO_CAO.md) |
| [../review123](../review123/) | v0.5.4-dev | Tài liệu eProject Review 01–03 song ngữ (.docx dựng bằng script), test thật và 27 ca thủ công, 17/11 | [BAO_CAO_BAN_GIAO.md](../review123/BAO_CAO_BAN_GIAO.md) |
| [gop-y-thay](gop-y-thay/) | v0.5.4-dev | Góp ý thầy T1–T6, G8: chấm nhạc lý 300 câu AI Tutor với Gemini thật (92,3% đúng), 19/11 | [G8_BAO_CAO.md](gop-y-thay/G8_BAO_CAO.md) |
| [admin-quyen-ai](admin-quyen-ai/) | v0.5.4-dev | Hoàn thiện Admin PR 4: nâng/hạ quyền Admin qua web, công tắc AI lưu CSDL, ADR-036 (không course/module), 24/11 | [BAO_CAO.md](admin-quyen-ai/BAO_CAO.md) |

## Quy ước cho giai đoạn sau

- [`ai-luyen-tap/`](ai-luyen-tap/BAO_CAO.md): AI sinh bài luyện tập trắc nghiệm + tự luận từ tài liệu, trắc nghiệm Engine ở Luyện tập (18/11/2026, ADR-028).
- [`ai-soan-bai-dot2/`](ai-soan-bai-dot2/BAO_CAO.md): AI tóm tắt cả tài liệu chạy nền, chống trùng kiến thức, mục "Kiến thức mới", ảnh đại diện con vật, cửa sổ AI Tutor (18/11/2026, ADR-029).
- [`ml-dinh-tuyen/`](ml-dinh-tuyen/BAO_CAO.md): train lại bộ phân loại câu hỏi AI Tutor theo quy trình handson-ml3 (chia 3 tập, loại câu rò, GridSearchCV, F1, khoảng tin cậy); bật công thức cũ trên dữ liệu đã bỏ câu rò theo quyết định nhóm (19/11/2026, ADR-030).
- [`ml-du-doan/`](ml-du-doan/BAO_CAO.md): model tự train dự đoán học sinh làm đúng câu tiếp theo, sau cờ PREDICT_ENABLED, theo quy trình handson-ml3 (19/11/2026, ADR-031).
- [`nhan-dien-not-micro/`](nhan-dien-not-micro/BAO_CAO.md): trả lời Luyện tập bằng micro, YIN + model MLP tự train chạy trên trình duyệt, Engine đặt tên nốt (19/11/2026, ADR-032).
- [`nhan-dien-not-micro/BAO_CAO_TAP_AM.md`](nhan-dien-not-micro/BAO_CAO_TAP_AM.md): nghe nốt khi có tạp âm: lọc trầm, ngưỡng theo nền ồn, nút Đo nền, model train có tạp âm, số đo trước/sau (25/11/2026, ADR-039).
- [`ai-soan-bai-dot3/`](ai-soan-bai-dot3/BAO_CAO.md): rà soát và sửa logic Admin AI soạn bài (đề khớp phần kiểm, cờ duyệt, xuất bản ẩn + xem trước, bài AI vào kho AI Tutor, hạn mức Gemini chung), bộ đánh giá 41 ca (23/11/2026, ADR-033).
- [`ai-soan-bai-dot4/`](ai-soan-bai-dot4/BAO_CAO.md): AI soạn bài áp góp ý zip "ai-ra-soat" của thầy: bắt duyệt câu thiếu lời giải, gọi bù khi thiếu câu, cờ lệnh chèn, finish_reason, mã lời nhắc (23/11/2026, ADR-034).
- [`admin-kiem-soat/`](admin-kiem-soat/BAO_CAO.md): kiểm soát khu Admin bằng trình duyệt với AI giả, cả vòng AI soạn bài → học sinh → AI Tutor; sửa AUD-01..07 (24/11/2026).
- [`admin-bai-hoc/`](admin-bai-hoc/BAO_CAO.md): Admin tạo/xóa/sắp xếp bài, soạn câu luyện tập bằng form, Engine tính đáp án, sửa tăng phiên bản (24/11/2026, ADR-035).
- [`admin-ky-nang/`](admin-ky-nang/BAO_CAO.md): Admin quản lý kỹ năng, tiên quyết (chặn vòng lặp), nguồn tài liệu (24/11/2026).
- [`admin-sua-bai-nhap-file/`](admin-sua-bai-nhap-file/BAO_CAO.md): Admin sửa tên/mục tiêu mọi bài, xóa và đổi thứ tự khối bài tự tạo, nhập nội dung từ file YAML/JSON (FR-ADM-14, FR-ADM-39), 25/11/2026.
- [`admin-ky-nang-goi-y/`](admin-ky-nang-goi-y/BAO_CAO.md): kỹ năng tự tạo vào mastery và hệ gợi ý, bài tự tạo vào kho AI Tutor, ngưỡng thành thạo theo kỹ năng (FR-ADM-23, ADR-037), 25/11/2026.
- [`admin-the-on/`](admin-the-on/BAO_CAO.md): Admin soạn thẻ ôn Leitner, sáu loại thẻ, xóa mềm, nhập thẻ từ file (FR-ADM-31..34), 25/11/2026.
- [`admin-mau-vi-du/`](admin-mau-vi-du/BAO_CAO.md): mẫu câu hỏi có tham số, khối ví dụ hợp âm/âm giai/âm thanh (FR-ADM-30, 35..37, ADR-038), 25/11/2026.
- [`trang-chu/`](trang-chu/BAO_CAO.md): làm lại trang chủ công khai (lộ trình, đầu ra, bento tính năng, chương trình học chi tiết, footer), 25/11/2026.
- [`tai-khoan/`](tai-khoan/BAO_CAO.md): luồng tài khoản chuẩn (đăng ký, đăng nhập, quên/đổi mật khẩu qua liên kết một lần, xác minh email, Mailpit, ADR-040), 25/11/2026.
- [`admin-tinh-gon/`](admin-tinh-gon/BAO_CAO.md): tinh gọn Admin (bỏ nâng quyền, kỹ năng thành mục Nâng cao), Music Engine tự viết lời giải và chỉ chỗ sai, sửa câu quãng kép (ADR-041), 27/11/2026.
- [`on-bao-ve-ai/`](on-bao-ve-ai/BAO_CAO.md): ôn bảo vệ AI soạn bài, đếm đúng lượt Gemini, xử lý 429 theo phút, bảng chất lượng AI theo phiên bản prompt (ADR-042), 28/11/2026.
- Mỗi giai đoạn mới (ví dụ `gd2-goi-y`) tạo thư mục `docs/giai-doan/<tên giai đoạn>/`, đặt báo cáo triển khai và file kiểm chứng của giai đoạn đó vào đây, rồi thêm một dòng vào bảng trên.
- Báo cáo PR vẫn ở [`docs/bao-cao/`](../bao-cao/), ảnh và minh chứng chấm điểm ở [`docs/minh-chung/`](../minh-chung/), quyết định ở [`docs/decisions/`](../decisions/).
- Đặc tả dùng chung cho nhiều giai đoạn (`SKILL_GRAPH.md`, `LESSON_SPECIFICATIONS.md`, `CURRICULUM_SOURCE_MATRIX.md`) và minh chứng mốc chấm (`CP1_*.md`) giữ ở `docs/`.
- 29/11/2026 — [ADR-043](../decisions/ADR-043-sua-loi-thu-nhieu-tai-lieu.md): ba sửa sau khi thử AI soạn bài với 5 tài liệu thật (sàn từ vựng cổng nhạc lý, trần token khi JSON bị cắt, bỏ phần kiểm quãng khỏi câu nhịp).
- 02/12/2026 — [Góp ý thầy buổi xem demo](gop-y-thay-0212/PHAN_TICH_GOP_Y.md): bỏ nhãn nội bộ khỏi giao diện, thẻ ghi nhớ tổng hợp ở Luyện tập, câu khó hơn ở Bài 1, lời dẫn Sáng tác.
- 02/12/2026 — [ADR-044](../decisions/ADR-044-admin-sua-cau-bai-goc.md): Quản trị viên thêm/sửa/ẩn câu của bài gốc L01–L12, seed không ghi đè.
- 02/12/2026 — [Luồng tài liệu từ PDF tới Qdrant](gop-y-thay-0212/LUONG_TAI_LIEU_QDRANT.md): cắt phần/cắt đoạn, chồng lấn, nơi lưu, thêm/sửa tài liệu, cách kiểm Qdrant trên máy.
- 04/12/2026 — [Góp ý thầy 04/12](gop-y-thay-0412/BAO_CAO.md) và [ADR-047](../decisions/ADR-047-cong-nhac-ly-nguong-do-duoc.md): cổng nhạc lý không chấm điểm tài liệu toán, xem nhanh 3 trang đầu, ngưỡng 0,38/0,62 đo trên 68 tài liệu; thẻ chưa nhớ dẫn về đoạn giảng. Hai công tắc chatbot (Gemini/mô hình cục bộ) đã bỏ theo quyết định của Phúc ngày 04/12.
- 08/12/2026 — [Gộp `phuc-music` vào `main`](gop-main/BAO_CAO.md): kiểm xung đột, 4 PR cũ, chạy thử Docker, 17 migration mới, cách sao lưu DB.
