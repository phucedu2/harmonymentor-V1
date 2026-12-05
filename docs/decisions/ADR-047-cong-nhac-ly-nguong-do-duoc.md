# ADR-047: Cổng nhạc lý chấm đúng tài liệu toán, xem nhanh 3 trang đầu, ngưỡng lấy từ số đo

- Trạng thái: Đề xuất (Phúc chọn 4A, 5A, 7A, 8A ngày 04/12/2026; chờ nhóm duyệt PR)
- Liên quan: ADR-043 (sàn từ vựng), T1/G2 (cổng nhạc lý ban đầu), G5 (bộ đánh giá 16 tài liệu)
- Số ADR: 045 và 046 đã được dùng trên nhánh gộp của Thắng (PR #90), nên đặt 047.

## Bối cảnh (góp ý thầy 04/12/2026)

1. Tải một tài liệu toán lên mục AI soạn bài, cổng chấm khoảng 60/100, gần mức tự nhận. Thầy hỏi: "Nó không có nhạc lý, sao nó
   chấm được điểm lên 60?". Ký hiệu như Am, A7 có trong cả nhạc lý lẫn toán.
2. Thầy gợi ý đọc 3 trang đầu (mục lục, lời mở đầu): không liên quan thì loại luôn cả cuốn, "đỡ tốn, chính xác hơn".
3. Về ngưỡng: "Con số nào cũng được, mình phải có lý do để đưa ra con số đó, chứ không phải cảm giác". Phải chạy kiểm tra
   hoặc phân tích để ra con số.

Đo lại trên code cũ (`eval/cong_nhac_ly/ket_qua_truoc.json`, 68 tài liệu, ngày 04/12/2026) cho thấy đúng lỗi thầy chỉ ra:

| Code cũ, ngưỡng 0,35 / 0,60 | Kết quả |
|---|---|
| Bài toán ma trận có ký hiệu Am, A7, B6 (O28) | **0,669, tự NHẬN** |
| Tài liệu lạc đề rơi vào "chờ duyệt" | 11/30 (toán, điện học, lập trình, y tế, bảng tính) |
| Tài liệu lạc đề cao nhất / nhạc lý thấp nhất | 0,669 / 0,423: **hai nhóm chồng nhau**, không ngưỡng nào tách sạch |
| Giả sử phần nhúng = 1,0 (như ca đại số 0,598 ngày 29/11) | **30/30** tài liệu lạc đề vượt ngưỡng từ chối |

Nguyên nhân: (a) mẫu ký hiệu hợp âm đếm cả "A7" là tên điểm, "Am" là lũy thừa ma trận; (b) các từ "interval", "progression",
"minor", "dominant", "scale", "mode" là từ thường của toán; (c) phần nhúng e5 được cộng 50% kể cả khi đoạn không có một từ
nhạc lý nào, mà e5 nén điểm nên văn bản học thuật bất kỳ cũng gần câu neo.

## Quyết định

1. **Từ mạnh và từ yếu** (`relevance/lexicon.py`). Từ mạnh là từ chỉ nhạc lý mới dùng (hợp âm, nửa cung, quãng ba, chord,
   semitone, cadence...). Từ yếu là từ nhạc lý trùng với toán hoặc đời sống (interval, progression, minor, scale, mode, sharp,
   flat, cao độ...). **Từ yếu và ký hiệu (Am, G7, I–V–vi–IV) chỉ được tính khi cùng đoạn có ít nhất 1 từ mạnh.**
   Vì sao là 1: một đoạn nhạc lý thật (khoảng 200 ký tự) luôn có ít nhất một từ mạnh. Trên bộ đo, 31/31 tài liệu nhạc lý
   vẫn được nhận, còn mọi đoạn toán có ký hiệu giống hợp âm đều về 0.
2. **Nhúng chỉ xác nhận, không tự tạo điểm** (`relevance/scorer.py`). Đoạn không có từ mạnh thì bỏ phần nhúng. Thử xấu nhất
   (ép nhúng = 1,0 cho mọi đoạn): 0/30 tài liệu lạc đề vượt ngưỡng từ chối, so với 30/30 ở code cũ.
3. **Bỏ trang không phải nội dung khi chấm** (`relevance/gate.py`): bìa, lời cảm ơn, giới thiệu tác giả, tài liệu tham khảo,
   chỉ mục. Mục lục và lời nói đầu VẪN tính vì chúng cho biết cả cuốn nói về gì. Trước đây bìa và lời cảm ơn kéo điểm một
   sách nhạc lý (M31) xuống 0,53, nay 0,975.
4. **Xem nhanh 3 trang** (`gate._quick_look`). Tài liệu có hơn 3 trang nội dung thì chấm 3 trang đầu (kể cả mục lục) trước.
   Điểm dưới LOW thì từ chối cả tệp, không chấm phần còn lại, và báo Admin "nếu chỉ một chương là nhạc lý, hãy dán riêng
   chương đó". Vì sao 3: đúng con số thầy đề xuất; với sách thật, 3 trang nội dung đầu sau khi bỏ bìa và lời cảm ơn gần như
   luôn có mục lục hoặc chương 1. Ngưỡng của bước này dùng chung LOW vì đo trên bộ: điểm xem nhanh của sách nhạc lý thấp nhất
   0,948, của tài liệu không phải nhạc lý cao nhất 0,000.
   Lưu ý: cổng chạy hoàn toàn trên máy chủ, **không tốn lượt Gemini**. Bước xem nhanh giảm thời gian chấm và tránh nhận một
   cuốn sách lạc đề chỉ có một phụ lục nhạc lý (ca B07).
5. **Ngưỡng LOW = 0,38 và HIGH = 0,62 lấy từ số đo**, cách chọn ở mục dưới. Test `test_adr047_cong_nhac_ly.py` bắt buộc
   con số trong `core/ai_config.py` trùng con số script ghi trong `eval/cong_nhac_ly/ket_qua.json`.

## Vì sao chọn 0,38 và 0,62 (phần quan trọng nhất khi bảo vệ)

**Bộ dữ liệu.** 68 tài liệu do nhóm tự viết (`eval/cong_nhac_ly/tao_bo_du_lieu.py`), nhãn đặt TRƯỚC khi chạy:
31 nhạc lý (Việt + Anh, đoạn ngắn, bài tập, giáo án, sách nhiều trang có bìa, mục lục, lời cảm ơn), 30 lạc đề cố ý làm khó
(toán có ký hiệu Am/A7/B6, ma trận có "minor", cấp số "progression", bảng tính ô A7/B6/C9, vật lý có "pitch", "flat",
y tế có "rhythm", "tempo", văn học có chữ "cầm", nấu ăn có "nốt hương", địa lý có "cao độ"), 7 ranh giới (lời bài hát, tin
ca sĩ, lịch sử Beethoven, vật lý âm thanh, bảo quản đàn, thông báo đêm nhạc, sách nấu ăn có phụ lục hợp âm).

**Hai loại sai không cùng giá.**
- Nhận nhầm tài liệu lạc đề (sai loại 1): Gemini soạn bài sai chủ đề, tốn lượt, người học thấy bài lạ. Đây là lỗi thầy chỉ ra.
- Từ chối nhầm tài liệu nhạc lý (sai loại 2): Admin mất tài liệu tốt và không có nút duyệt lại.
- Vùng giữa "chờ duyệt" để người quyết. Vùng này càng hẹp càng đỡ việc cho Admin, nhưng không được hẹp tới mức sinh hai loại sai trên.

**Quy tắc chọn (viết thành code ở `app/eval/hieu_chinh_cong.py: pick`).**
- LOW phải lớn hơn điểm cao nhất của tài liệu lạc đề, để không lạc đề nào lọt vào "chờ duyệt", và nhỏ hơn điểm thấp nhất của
  tài liệu nhạc lý, để không từ chối nhầm. Ta chọn **điểm giữa** khoảng trống đó.
- HIGH phải lớn hơn điểm cao nhất của mọi tài liệu không phải nhạc lý (lạc đề + ranh giới), để không tự nhận nhầm, và nhỏ hơn
  điểm nhạc lý kế tiếp phía trên. Cũng chọn **điểm giữa**.
- Vì sao lấy điểm giữa: đây là nguyên tắc **lề lớn nhất** (giống SVM). Ngưỡng cách đều hai nhóm nên một tài liệu mới hơi khác
  bộ đo (điểm lệch lên hoặc xuống) vẫn còn nhiều chỗ trước khi bị xếp sai. Chọn sát một phía thì chỉ cần lệch một chút là sai.

**Số đo (chạy `python -m app.eval.hieu_chinh_cong` trong `backend/`, 04/12/2026, mô hình multilingual-e5-small):**

| Đại lượng | Giá trị |
|---|---|
| Tài liệu lạc đề cao nhất | 0,000 |
| Tài liệu không phải nhạc lý cao nhất (B04, vật lý âm thanh) | 0,492 |
| Tài liệu nhạc lý thấp nhất (M22, mode tiếng Anh) | 0,753 |
| LOW = (0,000 + 0,753) / 2 | **0,38** |
| HIGH = (0,492 + 0,753) / 2 | **0,62** |
| Sai với 0,38 / 0,62 | 0 nhạc lý bị từ chối, 0 lạc đề hay ranh giới bị nhận; B04 vào "chờ duyệt" |

**Kiểm lại độ vững.**
- *Bỏ-một-ra* (tính ngưỡng khi không có tài liệu i, rồi xem i có bị xếp sai không): sai 1/68, là B04. Khi bỏ B04 ra, ngưỡng
  HIGH tụt xuống 0,47 nên B04 bị nhận. Nghĩa là: **tài liệu "ranh giới" (vật lý âm thanh) là chỗ yếu nhất**, cần thêm loại
  tài liệu này vào bộ đo khi có tài liệu thật.
- *Lấy mẫu lại 1000 lần* (bootstrap, seed 2026): LOW luôn 0,38 (khoảng 5–95% là 0,38–0,38); HIGH dao động 0,38–0,63, thấp
  khi mẫu không chứa tài liệu ranh giới nào. Kết luận như trên: LOW rất vững, HIGH phụ thuộc vào tài liệu ranh giới.
- So với ngưỡng cũ 0,35 / 0,60: trên code mới, cả hai bộ ngưỡng đều không sai tài liệu nào. Chọn 0,38 / 0,62 vì có lý do đo
  được (điểm giữa), còn 0,35 / 0,60 là giá trị ban đầu ghi tay ở G2.

**Giới hạn (phải nói khi bảo vệ).** Bộ đo do nhóm tự viết, 68 tài liệu ngắn: **chưa chứng minh chất lượng với tài liệu thật
của Admin**. Tài liệu lạc đề đều ra 0 vì quy tắc từ mạnh rất chặt; tài liệu thật có thể có lẫn vài từ nhạc lý. Đổi bộ chấm
(lexicon, mô hình nhúng, bộ phân loại G6) hoặc thêm tài liệu thì chạy lại script, cập nhật `ai_config.py`, test sẽ báo nếu quên.

## Hệ quả

- Tài liệu nhạc lý chỉ có ký hiệu mà không có chữ (bảng hợp âm trần) bị chấm thấp hơn trước; MusicXML/MIDI không đổi (nhận thẳng).
- Sách có một chương nhạc lý nằm sau 3 trang đầu lạc đề bị từ chối cả cuốn; Admin dán riêng chương đó.
- Từ vựng thêm các từ nhịp và ký âm (số chỉ nhịp, ô nhịp, nốt đen, chấm dôi, khóa Son...) để bài về nhịp không bị chấm thấp.
- Danh sách trang bị bỏ khi tóm tắt thêm "giới thiệu tác giả".

## Kiểm chứng

- `backend/tests/test_adr047_cong_nhac_ly.py` (10 test): ký hiệu Am/A7 không tính khi không có từ nhạc lý, từ yếu của toán không
  tạo điểm, nhúng = 1,0 không cứu được tài liệu toán, bỏ bìa và lời cảm ơn, xem nhanh từ chối sách nấu ăn có phụ lục nhạc lý,
  quy tắc điểm giữa, ngưỡng trong code trùng ngưỡng đo.
- Kết quả đo: `eval/cong_nhac_ly/ket_qua.json` (code mới), `eval/cong_nhac_ly/ket_qua_truoc.json` (code cũ, cùng bộ tài liệu).
