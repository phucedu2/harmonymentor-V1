const pptxgen = require("pptxgenjs");
const { applyTheme } = require("/root/.claude/skills/synced/99a3513b-3717-4d70-8754-e0d87c478a4c_373a58c2-a3d0-4dad-90f7-b07ec3fe4f45/pptx/scripts/apply_theme.js");
const THEME = { name: "HarmonyStage", headFontFace: "Cambria", bodyFontFace: "Calibri",
  colors: { dk1: "1B1740", lt1: "FFFFFF", dk2: "2E2A6B", lt2: "F3F1FF", accent1: "5B4BDB", accent2: "F5B841", accent3: "2BB38A", accent4: "E4572E", accent5: "7C8DB5", accent6: "9B8CFF", hlink: "5B4BDB", folHlink: "7C8DB5" } };
const pres = new pptxgen(); pres.layout = "LAYOUT_WIDE"; pres.theme = { headFontFace: "Cambria", bodyFontFace: "Calibri" };
pres.title = "HarmonyMentor AI – Bảo vệ eProject Học kỳ II"; pres.author = "Nhóm 2";
const C = pres.SchemeColor;
pres.defineSlideMaster({ title: "Dark", background: { color: THEME.colors.dk1 }, objects: [], slideNumber: { x: 12.4, y: 7.0, color: "CFCBFF", fontSize: 11 } });
pres.defineSlideMaster({ title: "Light", background: { color: "FFFFFF" }, objects: [], slideNumber: { x: 12.4, y: 7.0, color: "5A5780", fontSize: 11 } });
const DK = "1B1740", IND = "5B4BDB", AMB = "F5B841", GRN = "2BB38A", LIL = "F3F1FF", MUT = "5A5780";
const T = (s, t, o = {}) => s.addText(t, Object.assign({ isTextBox: true, fontFace: "Cambria", fontSize: 34, bold: true, color: DK, x: 0.6, y: 0.4, w: 12.1, h: 0.9, margin: 0 }, o));
const B = (s, t, o) => s.addText(t, Object.assign({ isTextBox: true, fontFace: "Calibri", fontSize: 16, color: DK, margin: 0, valign: "top" }, o));
function card(s, x, y, w, h, head, body, col = IND) {
  s.addShape(pres.ShapeType.roundRect, { x, y, w, h, fill: { color: LIL }, line: { color: "E1DDFB", width: 1 }, rectRadius: 0.12, objectName: "card" });
  s.addShape(pres.ShapeType.ellipse, { x: x + 0.25, y: y + 0.25, w: 0.5, h: 0.5, fill: { color: col }, line: { color: col } });
  B(s, head, { x: x + 0.95, y: y + 0.22, w: w - 1.15, h: 0.6, fontSize: 18, bold: true, fontFace: "Cambria", valign: "middle" });
  B(s, body, { x: x + 0.3, y: y + 0.95, w: w - 0.6, h: h - 1.1, fontSize: 17, paraSpaceAfter: 4 });
}
// 1
let s = pres.addSlide({ masterName: "Dark" });
s.addText("HarmonyMentor AI", { isTextBox: true, x: 0.8, y: 1.5, w: 11.7, h: 1.2, fontFace: "Cambria", fontSize: 54, bold: true, color: "FFFFFF", margin: 0 });
s.addText("Nền tảng học nhạc lý và hòa âm thích ứng, có AI Tutor", { isTextBox: true, x: 0.8, y: 2.75, w: 11.7, h: 0.6, fontSize: 24, color: "CFCBFF", margin: 0 });
["Học", "Luyện tập", "Chẩn đoán", "Ôn tập", "Vận dụng"].forEach((t, i) => {
  s.addShape(pres.ShapeType.roundRect, { x: 0.8 + i * 2.3, y: 3.8, w: 2.1, h: 0.6, fill: { color: i % 2 ? "2E2A6B" : IND }, line: { color: AMB, width: 1 }, rectRadius: 0.3 });
  s.addText(t, { isTextBox: true, x: 0.8 + i * 2.3, y: 3.8, w: 2.1, h: 0.6, align: "center", valign: "middle", fontSize: 16, bold: true, color: "FFFFFF", margin: 0 });
});
s.addText("Nhóm 2 · Lớp T3.2511.M0 · eProject Học kỳ II\nTrần Thiên Phúc · Huỳnh Toàn Thắng · Nguyễn Tiến Đạt\nGiảng viên hướng dẫn: Mr. TRƯƠNG THÀNH TRUNG", { isTextBox: true, x: 0.8, y: 5.2, w: 11.7, h: 1.3, fontSize: 16, color: "FFFFFF", margin: 0, paraSpaceAfter: 4 });
s.addNotes("Phúc mở đầu (30 giây). Giới thiệu nhóm và vòng học: Học, Luyện tập, Chẩn đoán, Ôn tập, Vận dụng. Phân vai: Phúc giao diện và trải nghiệm, Thắng backend, Music Engine và AI, Đạt nội dung bài học và kiểm thử.");
// 2
s = pres.addSlide({ masterName: "Light" }); T(s, "Vấn đề: biết đáp án sai nhưng không biết sai ở đâu");
card(s, 0.6, 1.6, 3.9, 2.5, "Không chỉ ra lỗi", "Dựng G7 thành G B D F# chỉ biết là sai, không biết quãng 7 bị dựng sai.", "E4572E");
card(s, 4.7, 1.6, 3.9, 2.5, "Lý thuyết tách thực hành", "Làm đúng trắc nghiệm chưa chắc biết đệm một vòng hợp âm.", "F5B841");
card(s, 8.8, 1.6, 3.9, 2.5, "Chatbot nói sai nhạc lý", "Liệt kê sai nốt của hợp âm, người mới học khó nhận ra.", "7C8DB5");
s.addShape(pres.ShapeType.roundRect, { x: 0.6, y: 4.5, w: 12.1, h: 1.9, fill: { color: DK }, line: { color: DK }, rectRadius: 0.12 });
s.addText("Nguyên tắc của HarmonyMentor", { isTextBox: true, x: 0.95, y: 4.65, w: 11.4, h: 0.45, fontSize: 16, bold: true, color: AMB, margin: 0 });
s.addText("AI giải thích và gợi ý; Music Engine quyết định đúng sai. Mọi nốt, quãng, hợp âm đều được code tất định kiểm, và khi tắt AI cả vòng học vẫn chạy.", { isTextBox: true, x: 0.95, y: 5.15, w: 11.4, h: 1.0, fontSize: 20, color: "FFFFFF", margin: 0 });
s.addNotes("Phúc (1 phút). Ba vấn đề của cách tự học hiện nay. Giải pháp: Music Engine viết bằng Python thuần là nguồn sự thật; AI chỉ giải thích. Chạy được khi AI_ENABLED=false nên demo không phụ thuộc mạng.");
// 3
s = pres.addSlide({ masterName: "Light" }); T(s, "Kiến trúc: 6 container, một lệnh khởi động");
const boxes = [["Trình duyệt", "React 18, TypeScript, Tone.js, VexFlow", IND, 0.6, 1.8], ["web (nginx)", "Bản build Vite, cổng 5173, chuyển /api", IND, 4.6, 1.8], ["api (FastAPI)", "Music Engine, mastery, gợi ý, AI Tutor, Admin", DK, 8.6, 1.8], ["PostgreSQL 16 + pgvector", "36 bảng, migration Alembic", GRN, 0.6, 4.1], ["Redis · Qdrant · Mailpit", "Giới hạn đăng nhập · vector bài học · thư thử", GRN, 4.6, 4.1], ["Google Gemini (tùy chọn)", "Chỉ nhận prompt không có dữ liệu cá nhân", "E4572E", 8.6, 4.1]];
boxes.forEach(([h, b, col, x, y]) => { s.addShape(pres.ShapeType.roundRect, { x, y, w: 3.9, h: 1.7, fill: { color: LIL }, line: { color: col, width: 2 }, rectRadius: 0.1 }); B(s, h, { x: x + 0.25, y: y + 0.2, w: 3.4, h: 0.5, fontSize: 18, bold: true, fontFace: "Cambria" }); B(s, b, { x: x + 0.25, y: y + 0.8, w: 3.4, h: 0.8, fontSize: 14, color: MUT }); });
B(s, "docker compose up -d  ·  144 API route  ·  ảnh công khai trên ghcr.io", { x: 0.6, y: 6.2, w: 12, h: 0.5, fontSize: 16, bold: true, color: IND });
s.addNotes("Thắng (1 phút 30). Sáu dịch vụ: db, redis, qdrant, mailpit, api, web. Cài bằng ba cách: kéo ảnh từ ghcr.io, build từ nguồn, hoặc nạp ảnh offline. Đã kiểm trên runner GitHub sạch ngày 30/11/2026: kéo ảnh, nạp CSDL demo, đăng nhập ba tài khoản.");
// 4
s = pres.addSlide({ masterName: "Light" }); T(s, "Lõi học tập: chấm bằng luật, nhớ bằng dữ liệu");
[["Music Engine", "Chấm đúng tên nốt, gọi tên lỗi (ví dụ THIRD_QUALITY).", IND], ["Mastery EMA", "α = 0,3; sẵn sàng ≥ 0,60; thành thạo ≥ 0,80.", GRN], ["Ôn Leitner", "5 hộp: 1, 2, 4, 8, 16 ngày; thẻ mới đến hạn ngay.", AMB], ["Gợi ý 3 tầng", "Lọc luật, so khớp mục tiêu, KNN; mỗi bài kèm lý do.", "E4572E"]].forEach(([h, b, col], i) => card(s, 0.6 + (i % 2) * 6.15, 1.5 + Math.floor(i / 2) * 2.55, 5.95, 2.3, h, b, col));
B(s, "Ví dụ: mastery 0,30 → 0,51 → 0,66 → 0,76 → 0,83 sau năm lượt đúng liên tiếp.", { x: 0.6, y: 6.7, w: 12, h: 0.4, fontSize: 14, color: MUT });
s.addNotes("Thắng (1 phút 30). Ví dụ D F# A cho D minor: Engine chỉ ra quãng 3 trưởng dùng thay quãng 3 thứ. Mastery cập nhật theo m + 0,3 × (kết quả − m). Gợi ý 3 tầng trả ba danh sách: học tiếp, nên học, nên ôn. Kết quả gợi ý đo trên dữ liệu mô phỏng, chưa chứng minh chất lượng với người học thật.");
// 5
s = pres.addSlide({ masterName: "Dark" }); T(s, "AI Tutor: trả lời có trích dẫn, máy chủ không tin AI", { color: "FFFFFF" });
const steps = ["Chặn lạc đề\nvà tiêm lệnh", "Định tuyến\ný định", "Truy xuất\nQdrant / e5", "Gemini trả JSON\n(hoặc dự phòng)", "Kiểm trích dẫn\nvà Music Engine"];
steps.forEach((t, i) => { s.addShape(pres.ShapeType.roundRect, { x: 0.6 + i * 2.45, y: 1.8, w: 2.2, h: 1.4, fill: { color: i == 4 ? AMB : "2E2A6B" }, line: { color: AMB, width: 1 }, rectRadius: 0.1 }); s.addText(t, { isTextBox: true, x: 0.6 + i * 2.45, y: 1.8, w: 2.2, h: 1.4, align: "center", valign: "middle", fontSize: 15, bold: true, color: i == 4 ? DK : "FFFFFF", margin: 4 }); });
[["93,0%", "HitRate@5 truy xuất RAG, 115 ca (e5 / Qdrant); BM25 86,0%"], ["30/30", "câu chuẩn có trích dẫn đúng khi giãn cách; câu tấn công bị chặn 100%"], ["6 tin", "bộ nhớ hội thoại; không gửi email, tên, mật khẩu cho Gemini"]].forEach(([n, l], i) => { s.addText(n, { isTextBox: true, x: 0.6 + i * 4.1, y: 3.8, w: 3.8, h: 1.0, fontSize: 48, bold: true, fontFace: "Cambria", color: AMB, margin: 0 }); s.addText(l, { isTextBox: true, x: 0.6 + i * 4.1, y: 4.85, w: 3.8, h: 1.2, fontSize: 15, color: "FFFFFF", margin: 0, valign: "top" }); });
B(s, "Số đo lấy từ báo cáo nhóm ngày 04–15/11/2026, không chạy lại ở bản này.", { x: 0.6, y: 6.5, w: 12, h: 0.4, fontSize: 13, color: "CFCBFF" });
s.addNotes("Thắng (1 phút 30). Trường verified do máy chủ điền sau khi gọi lại Music Engine; sai thì thử lại một lần rồi dùng câu dự phòng. Khi hết hạn mức Gemini, hệ thống rơi về trả lời theo luật.");
// 6
s = pres.addSlide({ masterName: "Light" }); T(s, "Nội dung, Admin và kiểm thử");
[["12", "bài học (9 đã duyệt)"], ["85", "câu hỏi, 26 kỹ năng"], ["36", "bảng CSDL"], ["1.700", "test backend đạt"]].forEach(([n, l], i) => { s.addShape(pres.ShapeType.roundRect, { x: 0.6 + i * 3.1, y: 1.5, w: 2.9, h: 1.7, fill: { color: LIL }, line: { color: "E1DDFB" }, rectRadius: 0.1 }); s.addText(n, { isTextBox: true, x: 0.6 + i * 3.1, y: 1.6, w: 2.9, h: 0.9, align: "center", fontSize: 44, bold: true, fontFace: "Cambria", color: IND, margin: 0 }); s.addText(l, { isTextBox: true, x: 0.6 + i * 3.1, y: 2.5, w: 2.9, h: 0.5, align: "center", fontSize: 15, color: MUT, margin: 0 }); });
card(s, 0.6, 3.5, 5.95, 3.0, "Đạt: nội dung và chất lượng", "Bài học, nguồn tham khảo, câu hỏi nhạc lý. Bản nháp AI luôn chờ người duyệt; Admin có xóa mềm, phiên bản câu hỏi bất biến.", GRN);
card(s, 6.75, 3.5, 5.95, 3.0, "Kiểm thử thật, 30/11/2026", "pytest 1.700 đạt · PostgreSQL 27/27 · Vitest 327/327 · Playwright đầu cuối 12/12 · CI trên GitHub Actions.", IND);
s.addNotes("Đạt (1 phút 30). Nêu các con số và nói rõ 3 bài còn là bản nháp. Nói thật về giới hạn: 27 ca thủ công chạy ngày 17/11/2026, chưa chạy lại tay cho bản cuối; test tự động đã chạy lại ngày 30/11/2026.");
// 7
s = pres.addSlide({ masterName: "Light" }); T(s, "Demo trực tiếp: 5 bước trong 3 phút");
[["Đăng nhập learner.demo", "Tổng quan có gợi ý kèm lý do, bài đang học."], ["Mở bài, nhập D F# A", "Music Engine chỉ ra quãng sai; piano và khuông có âm thanh."], ["Nhập D F A", "Chấm đúng, lời giải hiện, thẻ ôn đến hạn ngay."], ["Hỏi AI Tutor", "“Hợp âm Cmaj7 gồm những nốt nào?” có trích dẫn và nhãn đã kiểm."], ["Đăng nhập Admin", "Công tắc AI, AI soạn bài nháp, bản nháp chỉ phát hành khi Admin bấm."]].forEach(([h, b], i) => { const y = 1.45 + i * 1.05; s.addShape(pres.ShapeType.ellipse, { x: 0.6, y: y + 0.08, w: 0.7, h: 0.7, fill: { color: i % 2 ? AMB : IND }, line: { color: i % 2 ? AMB : IND } }); s.addText(String(i + 1), { isTextBox: true, x: 0.6, y: y + 0.08, w: 0.7, h: 0.7, align: "center", valign: "middle", fontSize: 22, bold: true, color: i % 2 ? DK : "FFFFFF", margin: 0 }); B(s, h, { x: 1.6, y, w: 4.3, h: 0.9, fontSize: 20, bold: true, fontFace: "Cambria", valign: "middle" }); B(s, b, { x: 6.0, y, w: 6.7, h: 0.9, fontSize: 16, color: MUT, valign: "middle" }); });
B(s, "Tài khoản demo: admin.demo / learner.new / learner.demo @harmonymentor.dev (mật khẩu trong hướng dẫn cài đặt).", { x: 0.6, y: 6.75, w: 12, h: 0.4, fontSize: 13, color: MUT });
s.addNotes("Phúc điều khiển demo (3 phút), Thắng giải thích phần AI và Admin. Không dùng video. Nếu mạng hỏng, AI Tutor vẫn trả lời bằng chế độ dự phòng và vẫn hiện trích dẫn. Chạy sẵn docker compose trước giờ bảo vệ.");
// 8
s = pres.addSlide({ masterName: "Light" }); T(s, "Điều nhóm làm được và chưa làm được");
card(s, 0.6, 1.5, 5.95, 4.9, "Đã làm", "• Vòng học đủ 5 bước, chạy được khi tắt AI\n• Hệ gợi ý 3 tầng, AI Tutor có trích dẫn\n• Đăng ký, xác minh email, quên mật khẩu\n• Admin quản lý bài, câu hỏi, kỹ năng, AI soạn bài\n• Nhận nốt qua micro; Harmony Lab 9 phong cách\n• Cài bằng 3 cách, ảnh Docker công khai", GRN);
card(s, 6.75, 1.5, 5.95, 4.9, "Chưa làm hoặc chưa chứng minh", "• Gợi ý chưa kiểm với người học thật (chỉ dữ liệu mô phỏng)\n• 3 bài học còn là bản nháp\n• Chưa gộp phuc-music vào main\n• Chưa có chế độ trợ lý hòa âm, luyện tai, ứng dụng di động\n• Ảnh AI với khóa Gemini thật chụp trên máy nhóm", "E4572E");
s.addNotes("Đạt (1 phút). Nói thẳng các giới hạn; đây là phần giảng viên hay hỏi.");
// 9
s = pres.addSlide({ masterName: "Dark" }); T(s, "Cảm ơn thầy và các bạn đã lắng nghe", { color: "FFFFFF", y: 1.6, fontSize: 40 });
B(s, "Hỏi đáp: Thắng (backend, Music Engine, AI) · Phúc (giao diện, âm thanh, Harmony Lab) · Đạt (nội dung, kiểm thử, tài liệu)", { x: 0.6, y: 3.0, w: 12, h: 1.0, fontSize: 20, color: "FFFFFF" });
B(s, "Mã nguồn: github.com/phucedu2/harmonymentor-V1 · Ảnh Docker: ghcr.io/phucedu2/harmonymentor-api, harmonymentor-web", { x: 0.6, y: 4.6, w: 12, h: 0.8, fontSize: 16, color: AMB });
s.addNotes("Cả nhóm. Mời thầy đặt câu hỏi. Ai trả lời gì: Engine và AI là Thắng; giao diện, piano, micro, Harmony Lab là Phúc; nội dung bài, bộ câu hỏi và kiểm thử là Đạt.");
pres.writeFile({ fileName: "HarmonyMentor_Slides.pptx" }).then(() => applyTheme("HarmonyMentor_Slides.pptx", THEME)).then(() => console.log("ok"));
