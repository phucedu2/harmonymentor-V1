"""Sinh bộ tài liệu hiệu chỉnh cổng nhạc lý (ADR-047, góp ý thầy 04/12/2026).

Mọi đoạn chữ do nhóm tự viết cho mục đích đo (không chép sách có bản quyền). Nhãn đặt TRƯỚC khi chạy bộ chấm:
  music     tài liệu nhạc lý / hòa âm: cổng không được TỪ CHỐI.
  offtopic  không liên quan nhạc lý (toán, lý, hóa, văn, nấu ăn, lập trình...): cổng không được NHẬN.
  boundary  có dính âm nhạc nhưng không phải nhạc lý (lời bài hát, tin ca sĩ, lịch sử, vật lý âm thanh):
            cổng không được tự NHẬN; chờ duyệt hoặc từ chối đều chấp nhận.
Mỗi tài liệu là danh sách trang; sách nhiều trang có bìa, mục lục, lời nói đầu như sách thật để thử bước xem nhanh 3 trang.
Chạy: python eval/cong_nhac_ly/tao_bo_du_lieu.py  → ghi eval/cong_nhac_ly/corpus.jsonl"""

import json
from pathlib import Path

D = []


def doc(i, label, group, lang, *pages, note=""):
    D.append({"id": i, "label": label, "group": group, "lang": lang, "pages": list(pages), "note": note})


# ───────────── NHẠC LÝ (music) ─────────────
doc("M01", "music", "quang", "vi",
    "Quãng là khoảng cách cao độ giữa hai nốt. Tên quãng gồm hai phần: con số và tính chất. Con số đếm theo tên chữ cái, "
    "tính cả nốt đầu và nốt cuối: từ C lên E đi qua C, D, E nên là quãng ba. Tính chất đếm theo nửa cung: C lên E có bốn nửa "
    "cung nên là quãng ba trưởng; C lên Eb có ba nửa cung nên là quãng ba thứ. Quãng năm đúng có bảy nửa cung, quãng bốn đúng "
    "có năm nửa cung. Khi nâng nốt trên của quãng đúng thêm nửa cung ta được quãng tăng, hạ đi nửa cung ta được quãng giảm.")
doc("M02", "music", "hop-am", "vi",
    "Hợp âm ba được dựng bằng cách chồng hai quãng ba lên nốt gốc. Hợp âm trưởng có quãng ba trưởng ở dưới và quãng ba thứ ở "
    "trên, ví dụ C – E – G. Hợp âm thứ thì ngược lại: quãng ba thứ ở dưới, quãng ba trưởng ở trên, ví dụ A – C – E viết là Am. "
    "Hợp âm giảm gồm hai quãng ba thứ chồng nhau như B – D – F, còn hợp âm tăng gồm hai quãng ba trưởng như C – E – G#. "
    "Khi đọc ký hiệu hợp âm, chữ cái in hoa là nốt gốc, chữ m nhỏ là thứ, dim là giảm và aug là tăng.")
doc("M03", "music", "hop-am-bay", "vi",
    "Hợp âm bảy thêm một quãng bảy vào hợp âm ba. Trong giọng Đô trưởng, hợp âm bậc I là Cmaj7 gồm C, E, G, B; bậc ii là Dm7 "
    "gồm D, F, A, C; bậc V là G7 gồm G, B, D, F; bậc vii là Bm7b5 gồm B, D, F, A. G7 là hợp âm át bảy, có quãng ba cung "
    "giữa B và F nên nghe căng và muốn giải về Cmaj7. Hai nốt B và F được gọi là nốt dẫn hướng: B đi lên C, F đi xuống E.")
doc("M04", "music", "am-giai", "vi",
    "Âm giai trưởng gồm bảy bậc theo mẫu cung nguyên, cung nguyên, nửa cung, cung nguyên, cung nguyên, cung nguyên, nửa cung. "
    "Áp mẫu này từ nốt G ta được G, A, B, C, D, E, F#, G; vì thế giọng Son trưởng có một dấu thăng trên khóa nhạc. Âm giai thứ tự "
    "nhiên bắt đầu từ bậc sáu của giọng trưởng song song: La thứ dùng chung các nốt với Đô trưởng. Âm giai thứ hòa âm nâng bậc "
    "bảy lên nửa cung để có nốt cảm âm, tạo hợp âm át E7 trong giọng La thứ.")
doc("M05", "music", "nhip", "vi",
    "Số chỉ nhịp ghi ở đầu khuông nhạc cho biết mỗi ô nhịp có bao nhiêu phách và hình nốt nào là một phách. Nhịp 4/4 có bốn "
    "phách, nốt đen là một phách; phách một là phách mạnh, phách ba mạnh vừa. Nhịp 3/4 có ba phách, thường gặp trong điệu valse. "
    "Nhịp 6/8 là nhịp kép: sáu nốt móc đơn chia thành hai nhóm ba, nên cảm giác hai phách lớn. Tiết tấu là cách sắp xếp các "
    "trường độ dài ngắn trên nền phách đều đặn đó.")
doc("M06", "music", "chuc-nang", "vi",
    "Chức năng hòa âm chia hợp âm thành ba nhóm: chủ (tonic), hạ át (predominant) và át (dominant). Nhóm chủ gồm bậc I và vi, "
    "cho cảm giác ổn định. Nhóm hạ át gồm ii và IV, chuẩn bị cho át. Nhóm át gồm V và vii, tạo căng thẳng cần giải quyết. Tiến "
    "trình hợp âm phổ biến nhất trong jazz là ii – V – I, ví dụ Dm7 – G7 – Cmaj7 trong giọng Đô trưởng. Kết câu V – I gọi là kết "
    "trọn, IV – I là kết plagal, còn dừng ở V là kết nửa.")
doc("M07", "music", "so-la-ma", "vi",
    "Số La Mã giúp ghi bậc của hợp âm độc lập với giọng. Chữ hoa chỉ hợp âm trưởng, chữ thường chỉ hợp âm thứ, dấu tròn nhỏ chỉ "
    "hợp âm giảm. Vòng I – V – vi – IV trong giọng Đô trưởng là C – G – Am – F, còn trong giọng Rê trưởng là D – A – Bm – G. "
    "Nhờ cách ghi này người chơi có thể chuyển giọng một bài hát mà không phải học lại từng hợp âm: chỉ cần biết âm giai của "
    "giọng mới rồi dựng hợp âm trên các bậc tương ứng.")
doc("M08", "music", "dau-hoa", "vi",
    "Dấu hóa gồm dấu thăng, dấu giáng và dấu bình. Dấu thăng nâng nốt lên nửa cung, dấu giáng hạ nốt xuống nửa cung, dấu bình "
    "hủy dấu hóa trước đó. Cùng một phím đen trên đàn piano có thể có hai tên, ví dụ C# và Db; hai tên này gọi là đồng âm khác "
    "tên. Chọn tên nào phụ thuộc vào giọng: trong giọng La trưởng ta viết C#, còn trong giọng Lab trưởng ta viết Db để mỗi chữ "
    "cái chỉ xuất hiện một lần trong âm giai.")
doc("M09", "music", "dao-hop-am", "vi",
    "Thế đảo của hợp âm phụ thuộc vào nốt ở dưới cùng. Hợp âm C ở thế gốc có C ở bè trầm; thế đảo một có E ở bè trầm, viết C/E; "
    "thế đảo hai có G ở bè trầm, viết C/G. Đảo hợp âm giúp bè trầm đi liền bậc, ví dụ vòng C – G/B – Am – F nghe mượt hơn C – G – "
    "Am – F vì bè trầm đi xuống C, B, A. Khi sắp xếp hợp âm trên đàn, người chơi chọn voicing sao cho các bè chuyển động ít nhất.")
doc("M10", "music", "muon-hop-am", "vi",
    "Hợp âm mượn là hợp âm lấy từ giọng thứ cùng tên. Trong giọng Đô trưởng, ta có thể mượn Fm (bậc iv thứ), Ab (bậc bVI) và Bb "
    "(bậc bVII) từ giọng Đô thứ. Vòng C – Ab – Bb – C rất hay gặp trong nhạc phim và rock. Át âm phụ là hợp âm át của một bậc "
    "khác bậc chủ, ví dụ A7 là át của Dm, viết V7/ii. Cả hai cách đều thêm màu sắc cho tiến trình hợp âm mà vẫn giữ cảm giác giọng.")
doc("M11", "music", "khuong-nhac", "vi",
    "Khuông nhạc có năm dòng kẻ và bốn khe. Khóa Son đặt ở đầu khuông cho biết dòng thứ hai từ dưới lên là nốt G4. Từ đó các "
    "dòng kẻ của khóa Son lần lượt là E, G, B, D, F và các khe là F, A, C, E. Khóa Fa dùng cho bè trầm, dòng thứ tư là nốt F3. "
    "Nốt Đô giữa C4 nằm trên dòng kẻ phụ ngay dưới khuông khóa Son. Đọc thạo hai khóa nhạc là bước đầu để chơi piano bằng hai tay.")
doc("M12", "music", "giai-dieu", "vi",
    "Giai điệu đẹp thường kết hợp đi liền bậc và nhảy quãng. Sau một bước nhảy lớn, giai điệu hay quay ngược lại bằng bước liền "
    "bậc để cân bằng. Các nốt trùng với hợp âm đệm ở phách mạnh tạo cảm giác vững; nốt ngoài hợp âm như nốt thêu, nốt lướt đặt "
    "ở phách yếu tạo chuyển động. Ví dụ trên hợp âm C, giai điệu E – D – C có D là nốt lướt giữa hai nốt của hợp âm.")
doc("M13", "music", "jazz", "vi",
    "Trong hòa âm jazz, hợp âm thường được mở rộng tới bậc chín, mười một và mười ba. Cmaj9 thêm nốt D vào Cmaj7; G13 thêm E vào "
    "G7. Người chơi piano jazz hay bỏ nốt gốc và quãng năm, chỉ giữ quãng ba, quãng bảy và một nốt căng. Cách ghi rootless voicing "
    "này giúp tay trái gọn và để chỗ cho bass. Tiến trình iii – vi – ii – V – I trong giọng C là Em7 – Am7 – Dm7 – G7 – Cmaj7.")
doc("M14", "music", "guitar", "vi",
    "Trên guitar, thế bấm hợp âm Am dùng ngón hai và ba ở phím hai dây bốn, ba và ngón một ở phím một dây hai; dây sáu không "
    "đánh. Hợp âm chặn cho phép di chuyển một thế bấm lên xuống cần đàn: thế chặn kiểu E ở phím ba cho G, ở phím năm cho A. "
    "Mỗi phím là một nửa cung, nên dời thế bấm lên hai phím là chuyển hợp âm lên một cung nguyên. Vòng Am – F – C – G là vòng "
    "vi – IV – I – V của giọng Đô trưởng.")
doc("M15", "music", "chuyen-giong", "vi",
    "Chuyển giọng là thay đổi chủ âm trong bài. Cách êm nhất là dùng hợp âm chung của hai giọng làm cầu nối: Am vừa là vi của Đô "
    "trưởng vừa là ii của Son trưởng. Sau hợp âm chung, ta đưa D7 (át của Son) rồi giải về G để khẳng định giọng mới. Chuyển "
    "giọng lên nửa cung ở điệp khúc cuối là thủ pháp quen thuộc của nhạc pop để tạo cao trào.")
doc("M16", "music", "dem-nua-cung", "vi",
    "Bài tập: đếm số nửa cung của các quãng sau. a) D lên F#: D – D# – E – F – F# là bốn nửa cung, quãng ba trưởng. b) E lên G: "
    "ba nửa cung, quãng ba thứ. c) F lên B: sáu nửa cung, quãng bốn tăng, còn gọi là quãng ba cung. d) A lên E: bảy nửa cung, "
    "quãng năm đúng. Lưu ý quãng bốn tăng và quãng năm giảm có cùng số nửa cung nhưng khác tên vì khác số chữ cái.")
doc("M17", "music", "nhip-kep", "vi",
    "Nhịp đơn chia mỗi phách thành hai, nhịp kép chia mỗi phách thành ba. Nhịp 6/8 có hai phách, mỗi phách là nốt đen chấm dôi; "
    "nhịp 9/8 có ba phách; nhịp 12/8 có bốn phách và hay gặp trong blues chậm. Khi đếm nhịp 6/8 ta nói “một và a hai và a”. "
    "Đừng nhầm 6/8 với 3/4: cả hai có sáu nốt móc đơn mỗi ô nhịp nhưng 3/4 nhóm thành ba cặp, nhấn ở phách một.")
doc("M18", "music", "pentatonic", "vi",
    "Âm giai ngũ cung trưởng bỏ bậc bốn và bậc bảy của âm giai trưởng: C, D, E, G, A. Vì không có nửa cung nào, mọi nốt nghe "
    "hợp trên hầu hết hợp âm của giọng, nên người mới tập ứng tấu thường bắt đầu từ đây. Ngũ cung thứ của La gồm A, C, D, E, G, "
    "chung nốt với ngũ cung Đô trưởng. Thêm nốt Eb vào ngũ cung thứ ta có âm giai blues.")
doc("M19", "music", "en-intervals", "en",
    "An interval is the distance between two pitches. Its number counts letter names, so C up to G is a fifth because it spans "
    "C, D, E, F, G. Its quality counts semitones: a perfect fifth has seven semitones, a major third has four and a minor third "
    "has three. Inverting an interval subtracts its number from nine, so a major third inverts to a minor sixth. Ear training "
    "often links each interval to the opening of a familiar melody.")
doc("M20", "music", "en-cadence", "en",
    "A cadence is a chord progression that ends a phrase. The authentic cadence moves from the dominant to the tonic, V to I; with "
    "both chords in root position and the tonic in the melody it is a perfect authentic cadence. The plagal cadence goes IV to I. "
    "A half cadence stops on V and sounds open. A deceptive cadence goes from V to vi, replacing the expected tonic with its "
    "relative minor, for example G7 to Am in C major.")
doc("M21", "music", "en-seventh", "en",
    "Seventh chords stack three thirds above the root. In C major the diatonic seventh chords are Cmaj7, Dm7, Em7, Fmaj7, G7, Am7 "
    "and Bm7b5. The dominant seventh G7 contains the tritone B–F, which resolves inward to C–E. A half-diminished chord such as "
    "Bm7b5 has a diminished triad and a minor seventh, while a fully diminished seventh like Bdim7 stacks only minor thirds.")
doc("M22", "music", "en-modes", "en",
    "Modes are scales built by starting the major scale on a different degree. Dorian starts on the second degree and has a "
    "minor third with a raised sixth; Mixolydian starts on the fifth and has a flat seventh, which fits dominant seventh chords. "
    "Jazz players use chord-scale theory: over Dm7 they play D Dorian, over G7 G Mixolydian and over Cmaj7 C Ionian, all sharing "
    "the notes of C major in a ii–V–I.")
doc("M23", "music", "en-key-sig", "en",
    "Key signatures follow the circle of fifths. Each step clockwise adds one sharp: G major has F sharp, D major adds C sharp, "
    "A major adds G sharp. Each step counterclockwise adds one flat: F major has B flat, B flat major adds E flat. The relative "
    "minor of any major key starts on its sixth degree and shares the same key signature, so E minor also has one sharp.")
doc("M24", "music", "en-voice-leading", "en",
    "Good voice leading keeps common tones and moves the other voices by the smallest step. From C to F, the note C is common to "
    "both chords and stays in the same voice, E moves up a semitone to F and G moves up a whole step to A. Avoid parallel fifths "
    "and octaves between outer voices, and resolve the leading tone up to the tonic in a dominant to tonic progression.")
# Sách nhạc lý nhiều trang: bìa + mục lục + lời nói đầu + nội dung (thử bước xem nhanh 3 trang).
doc("M25", "music", "sach", "vi",
    "NHẠC LÝ CƠ BẢN CHO NGƯỜI MỚI HỌC\nNhóm biên soạn HarmonyMentor\nTài liệu nội bộ, lưu hành để học tập",
    "MỤC LỤC\nChương 1. Nốt nhạc và khuông nhạc ........ 5\nChương 2. Quãng và cách đếm nửa cung ........ 14\nChương 3. Âm giai trưởng "
    "và âm giai thứ ........ 26\nChương 4. Hợp âm ba và hợp âm bảy ........ 38\nChương 5. Chức năng hòa âm và vòng hợp âm ........ 52\n"
    "Chương 6. Nhịp, phách và tiết tấu ........ 66",
    "LỜI NÓI ĐẦU\nCuốn sách này viết cho người chưa từng học nhạc. Chúng tôi đi từ tên nốt trên phím đàn tới quãng, âm giai, "
    "hợp âm và vòng hợp âm, mỗi chương có bài tập đếm nửa cung và dựng hợp âm để bạn tự kiểm tra.",
    "CHƯƠNG 1. NỐT NHẠC VÀ KHUÔNG NHẠC\nBảy tên nốt cơ bản là C, D, E, F, G, A, B, tương ứng Đô, Rê, Mi, Fa, Son, La, Si. Giữa "
    "E và F, giữa B và C chỉ cách nửa cung; các cặp còn lại cách một cung nguyên. Trên khuông nhạc khóa Son, nốt nằm trên dòng "
    "thứ hai là G4. Dấu thăng nâng nốt lên nửa cung, dấu giáng hạ xuống nửa cung.",
    "CHƯƠNG 2. QUÃNG\nQuãng ba trưởng có bốn nửa cung, quãng ba thứ ba nửa cung, quãng năm đúng bảy nửa cung. Hợp âm trưởng "
    "gồm quãng ba trưởng và quãng năm đúng tính từ nốt gốc, ví dụ C – E – G.")
doc("M26", "music", "sach", "en",
    "HARMONY WORKBOOK\nA practical course in chords and progressions\nSecond draft",
    "CONTENTS\n1. Triads and their qualities ..... 3\n2. Seventh chords ..... 11\n3. Roman numeral analysis ..... 19\n4. Cadences "
    "..... 27\n5. Secondary dominants ..... 35\n6. Modal interchange ..... 43",
    "PREFACE\nThis workbook gives short explanations followed by exercises. Every chord you spell can be checked against the key "
    "signature, and every progression is written both with chord symbols and with Roman numerals.",
    "1. TRIADS\nA triad stacks two thirds. Major triads have a major third and a perfect fifth above the root; minor triads have "
    "a minor third and a perfect fifth. Spell the triads on every degree of C major: C, Dm, Em, F, G, Am and Bdim.")
doc("M27", "music", "ngan-dan", "vi",
    "Vòng hợp âm C – Am – F – G là I – vi – IV – V trong giọng Đô trưởng. Hợp âm Am chung hai nốt C và E với hợp âm C nên chuyển "
    "rất êm.", note="đoạn dán ngắn")
doc("M28", "music", "bai-tap", "vi",
    "Câu 1. Hợp âm G7 gồm những nốt nào? Đáp án: G, B, D, F.\nCâu 2. Quãng từ E lên C là quãng gì? Đáp án: quãng sáu thứ, tám "
    "nửa cung.\nCâu 3. Trong giọng Fa trưởng, hợp âm bậc IV là gì? Đáp án: Bb.\nCâu 4. Âm giai Rê thứ tự nhiên có mấy dấu giáng? "
    "Đáp án: một dấu giáng, Bb.\nCâu 5. Viết vòng ii – V – I trong giọng Sib trưởng. Đáp án: Cm7 – F7 – Bbmaj7.")
doc("M29", "music", "lan-lon", "vi",
    "Giáo án tuần 3 – Lớp đàn piano buổi tối.\nChuẩn bị: phòng học, đàn đã chỉnh, giấy in bài tập.\nNội dung: ôn hợp âm ba trưởng "
    "và thứ trên các bậc của giọng Đô trưởng; học sinh tự đàn vòng C – F – G – C với thế đảo sao cho bè trầm đi liền bậc. Sau đó "
    "giới thiệu hợp âm bảy át G7 và nốt dẫn hướng B – F. Bài tập về nhà: viết vòng hợp âm trong giọng Son trưởng.",
    note="giáo án lẫn chữ hành chính")
doc("M30", "music", "sach-thieu-muc-luc", "vi",
    "BÀI GIẢNG HÒA ÂM ỨNG DỤNG\nKhoa Âm nhạc\nNăm học 2026",
    "Bài 1. Hợp âm và chức năng. Mỗi hợp âm trong giọng có chức năng chủ, hạ át hoặc át. Trong giọng Son trưởng, G là chủ, C và Am "
    "là hạ át, D7 là át. Tiến trình hạ át – át – chủ tạo thành câu nhạc trọn vẹn.",
    "Bài 2. Át âm phụ. Hợp âm E7 trong giọng Son trưởng là át của Am, viết V7/ii. Nó chứa nốt G# không thuộc giọng nên nghe sáng "
    "và kéo về Am.", note="không có mục lục, trang 1 là bìa")

doc("M31", "music", "sach-loi-cam-on", "vi",
    "GIÁO TRÌNH HÒA ÂM PHỔ THÔNG\nTập 1",
    "LỜI CẢM ƠN\nNhóm tác giả xin cảm ơn gia đình, thầy cô và các bạn học viên đã góp ý trong suốt hai năm biên soạn. Cảm ơn nhà "
    "trường đã tạo điều kiện về thời gian và phòng học.",
    "VỀ TÁC GIẢ\nNhóm tác giả gồm ba giáo viên đã dạy ở trung tâm văn hóa thiếu nhi hơn mười năm, từng tổ chức nhiều lớp học "
    "buổi tối cho người đi làm.",
    "MỤC LỤC\nBài 1. Quãng và nửa cung ...... 7\nBài 2. Hợp âm ba ...... 15\nBài 3. Hợp âm bảy ...... 23\nBài 4. Vòng hợp âm "
    "I – IV – V ...... 31\nBài 5. Chuyển giọng ...... 40",
    "BÀI 1. QUÃNG VÀ NỬA CUNG\nQuãng ba trưởng có bốn nửa cung, quãng ba thứ có ba nửa cung. Hai nốt E – F và B – C cách nhau "
    "nửa cung; các cặp nốt kề nhau khác cách một cung nguyên. Hợp âm trưởng C gồm C, E, G.",
    note="bìa + lời cảm ơn + giới thiệu tác giả trước mục lục")

# ───────────── LẠC ĐỀ (offtopic) ─────────────
doc("O01", "offtopic", "toan-dai-so", "vi",
    "Phương trình bậc hai ax² + bx + c = 0 với a ≠ 0 có biệt thức Δ = b² − 4ac. Nếu Δ > 0 phương trình có hai nghiệm phân biệt "
    "x = (−b ± √Δ) / 2a; nếu Δ = 0 có nghiệm kép; nếu Δ < 0 vô nghiệm trên tập số thực. Ví dụ x² − 5x + 6 = 0 có Δ = 1 nên hai "
    "nghiệm là 2 và 3. Định lý Vi-ét cho biết tổng hai nghiệm bằng −b/a và tích bằng c/a.")
doc("O02", "offtopic", "toan-ky-hieu", "vi",
    "Cho tam giác ABC vuông tại A, đường cao AH. Gọi M là trung điểm BC, D là điểm đối xứng của A qua M. Chứng minh tứ giác ABDC "
    "là hình chữ nhật. Trên hệ trục, điểm A7 có tọa độ (7; 2), B6 có tọa độ (6; −1), điểm C9 nằm trên đường thẳng y = 2x − 3. "
    "Tính độ dài đoạn A7B6 và viết phương trình đường tròn tâm C9 đi qua gốc tọa độ. Ký hiệu Am là tia phân giác góc A.",
    note="ký hiệu A7, B6, C9, Am giống tên hợp âm")
doc("O03", "offtopic", "toan-ma-tran", "en",
    "The minor of entry a_ij of a square matrix is the determinant of the submatrix formed by deleting row i and column j. "
    "Cofactors attach a sign to each minor, and the determinant equals the sum of entries times cofactors along any row. A matrix "
    "with a dominant eigenvalue can be analysed by the power method, which converges at a rate set by the ratio of the two largest "
    "eigenvalues. Major and minor axes of an ellipse come from the eigenvectors of its quadratic form.",
    note="minor, dominant, major")
doc("O04", "offtopic", "toan-cap-so", "en",
    "An arithmetic progression adds a fixed difference to each term, while a geometric progression multiplies by a fixed ratio. "
    "The sum of the first n terms of an arithmetic progression is n times the average of the first and last term. On the interval "
    "[0, 1] the function x squared is increasing. Change of scale maps one interval onto another, and the mode of a data set is "
    "its most frequent value.", note="progression, interval, scale, mode")
doc("O05", "offtopic", "toan-thong-ke", "vi",
    "Bảng số liệu điểm kiểm tra của 40 học sinh: 5 điểm có 6 em, 6 điểm có 10 em, 7 điểm có 12 em, 8 điểm có 8 em, 9 điểm có 4 em. "
    "Số trung bình là 6,9; mốt là 7 vì xuất hiện nhiều nhất; trung vị là 7. Khoảng biến thiên bằng 4, độ lệch chuẩn xấp xỉ 1,14. "
    "Vẽ biểu đồ tần số dạng cột và nhận xét về độ phân tán của dãy số liệu.")
doc("O06", "offtopic", "toan-giai-tich", "vi",
    "Tính đạo hàm của hàm số y = x³ − 3x² + 2. Ta có y' = 3x² − 6x, y' = 0 khi x = 0 hoặc x = 2. Lập bảng biến thiên: hàm số đồng "
    "biến trên các khoảng (−∞; 0) và (2; +∞), nghịch biến trên (0; 2). Hàm số đạt cực đại tại x = 0 với y = 2 và cực tiểu tại "
    "x = 2 với y = −2. Tích phân của y từ 0 đến 2 bằng 0.")
doc("O07", "offtopic", "toan-sach", "vi",
    "ĐẠI SỐ VÀ GIẢI TÍCH 11\nSách bài tập nâng cao",
    "MỤC LỤC\nChương 1. Hàm số lượng giác ...... 4\nChương 2. Tổ hợp và xác suất ...... 30\nChương 3. Dãy số, cấp số cộng, cấp số "
    "nhân ...... 58\nChương 4. Giới hạn ...... 80\nChương 5. Đạo hàm ...... 102",
    "LỜI NÓI ĐẦU\nCuốn sách gồm các bài tập được chọn lọc, sắp xếp từ dễ đến khó, giúp học sinh ôn luyện cho kỳ thi tốt nghiệp.",
    "Bài 1. Giải phương trình sin x = 1/2. Nghiệm: x = π/6 + k2π hoặc x = 5π/6 + k2π với k nguyên. Bài 2. Tìm chu kỳ của hàm số "
    "y = cos 2x. Đáp số: π.")
doc("O08", "offtopic", "toan-hinh", "en",
    "In triangle ABC, the angle bisector from A meets BC at D. By the angle bisector theorem BD/DC = AB/AC. If AB = 6, AC = 9 and "
    "BC = 10, then BD = 4 and DC = 6. The circumcircle of the triangle passes through all three vertices; its radius R satisfies "
    "a = 2R sin A. Points A7 and B6 in the grid are lattice points used for the next exercise.")
doc("O09", "offtopic", "vat-ly-co", "vi",
    "Một vật khối lượng 2 kg trượt không ma sát trên mặt phẳng nghiêng góc 30°. Gia tốc của vật là a = g sin 30° = 4,9 m/s². "
    "Sau 2 giây kể từ lúc thả, vận tốc của vật là 9,8 m/s và quãng đường đi được là 9,8 m. Nếu có ma sát với hệ số 0,1 thì gia "
    "tốc giảm còn khoảng 4,05 m/s². Định luật II Newton: hợp lực bằng khối lượng nhân gia tốc.", note="có chữ 'quãng đường'")
doc("O10", "offtopic", "vat-ly-dien", "en",
    "Ohm's law states that the current through a conductor is proportional to the voltage across it. Two resistors of 4 ohms "
    "and 12 ohms in parallel have an equivalent resistance of 3 ohms. The power dissipated is P = VI. A flat battery shows a "
    "sharp drop in voltage under load. Increasing the scale of the circuit board reduces the pitch between tracks.",
    note="flat, sharp, scale, pitch")
doc("O11", "offtopic", "hoa-hoc", "vi",
    "Cân bằng phương trình phản ứng đốt cháy metan: CH4 + 2O2 → CO2 + 2H2O. Khối lượng mol của CH4 là 16 g/mol, nên đốt 8 g metan "
    "tạo ra 0,5 mol CO2, tức 22 g. Phản ứng tỏa nhiệt. Dung dịch axit HCl 0,1 M có pH bằng 1. Các nguyên tố nhóm VIIA gọi là "
    "halogen, có 7 electron lớp ngoài cùng.")
doc("O12", "offtopic", "sinh-hoc", "vi",
    "Quá trình quang hợp ở thực vật diễn ra trong lục lạp, gồm pha sáng và pha tối. Pha sáng tạo ATP và NADPH, giải phóng oxy từ "
    "nước. Pha tối dùng ATP và NADPH để cố định CO2 thành đường qua chu trình Calvin. Gen trội A át gen lặn a; phép lai Aa × Aa cho "
    "tỉ lệ kiểu hình 3 trội : 1 lặn.", note="trội/át")
doc("O13", "offtopic", "van-hoc", "vi",
    "Truyện Kiều của Nguyễn Du gồm 3254 câu thơ lục bát, kể cuộc đời mười lăm năm lưu lạc của Thúy Kiều. Đoạn “Chị em Thúy Kiều” "
    "dùng bút pháp ước lệ tượng trưng để tả vẻ đẹp hai chị em. Thúy Vân đoan trang phúc hậu, còn Thúy Kiều sắc sảo mặn mà, "
    "giỏi cầm kỳ thi họa. Tác giả ngợi ca tài sắc và dự báo số phận truân chuyên của nhân vật.", note="có chữ 'cầm'")
doc("O14", "offtopic", "lich-su", "vi",
    "Chiến dịch Điện Biên Phủ năm 1954 kéo dài 56 ngày đêm, chia làm ba đợt tấn công. Ngày 7 tháng 5, quân ta đánh chiếm sở chỉ "
    "huy, bắt sống tướng De Castries. Thắng lợi này buộc Pháp ký Hiệp định Giơ-ne-vơ, chấm dứt chiến tranh ở Đông Dương. Bài học "
    "rút ra là chuẩn bị chu đáo và nắm thời cơ.")
doc("O15", "offtopic", "nau-an", "vi",
    "Cách nấu phở bò: hầm xương ống 6 tiếng với hành nướng, gừng nướng, quế, hồi, thảo quả. Vớt bọt thường xuyên để nước dùng "
    "trong. Nêm nước mắm, muối, đường phèn vừa ăn. Bánh phở trụng qua nước sôi, xếp thịt bò tái, rắc hành lá và rau thơm, chan "
    "nước dùng thật nóng. Món này thơm nốt hương quế, ăn kèm chanh, ớt và giá.", note="có chữ 'nốt hương'")
doc("O16", "offtopic", "lap-trinh", "en",
    "In Python, a list comprehension builds a new list from an iterable: [x * x for x in range(10)]. Dictionaries map keys to "
    "values and offer average constant-time lookup. A major version bump signals breaking changes, a minor version adds features "
    "and a patch fixes bugs. The scale of the service grew, so the team switched the staging mode to async workers.",
    note="major, minor, scale, mode")
doc("O17", "offtopic", "lap-trinh", "vi",
    "Hàm đệ quy tính giai thừa: def fact(n): return 1 if n == 0 else n * fact(n − 1). Độ phức tạp thời gian O(n). Cơ sở dữ liệu "
    "quan hệ lưu dữ liệu thành bảng, khóa chính xác định duy nhất mỗi dòng. Câu lệnh SELECT * FROM users WHERE age > 18 lấy các "
    "dòng thỏa điều kiện. Mỗi cột có kiểu dữ liệu như số nguyên, chuỗi, ngày tháng.")
doc("O18", "offtopic", "kinh-te", "vi",
    "Tổng sản phẩm quốc nội GDP đo giá trị hàng hóa và dịch vụ cuối cùng sản xuất trong một năm. Lạm phát là mức tăng chung của "
    "giá cả; khi lạm phát cao, ngân hàng trung ương thường tăng lãi suất. Cung tăng trong khi cầu không đổi thì giá giảm. Doanh "
    "nghiệp cần cân đối dòng tiền giữa các quý để tránh thiếu vốn lưu động.")
doc("O19", "offtopic", "the-thao", "vi",
    "Trận chung kết giải bóng đá học sinh diễn ra trên sân trường, đội 11A thắng 11B với tỉ số 3–2. Hiệp một, tiền đạo số 9 mở tỉ "
    "số ở phút 12 bằng cú sút chân trái. Hiệp hai đội bạn gỡ hòa hai lần nhưng phút 85 trung vệ đánh đầu ấn định chiến thắng. "
    "Huấn luyện viên khen đội chơi đúng nhịp, pressing tốt.", note="có chữ 'nhịp'")
doc("O20", "offtopic", "y-te", "en",
    "Normal resting heart rhythm in adults ranges from 60 to 100 beats per minute. An irregular rhythm such as atrial "
    "fibrillation raises stroke risk. Blood pressure is written as systolic over diastolic, for example 120 over 80. Staff should "
    "record the tempo of breathing and any sharp chest pain during triage.", note="rhythm, tempo, sharp, staff, beats")
doc("O21", "offtopic", "dia-ly", "vi",
    "Dãy Hoàng Liên Sơn có đỉnh Phan-xi-păng cao độ 3143 m, là nóc nhà Đông Dương. Khí hậu vùng núi Tây Bắc chia hai mùa rõ rệt, "
    "mùa đông lạnh, có băng giá ở độ cao trên 2000 m. Đồng bằng sông Cửu Long có độ cao trung bình chỉ 1–2 m so với mực nước biển "
    "nên dễ bị xâm nhập mặn.", note="cao độ")
doc("O22", "offtopic", "tieng-anh", "en",
    "To form the present perfect, use have or has plus the past participle: she has finished her homework. Use it for actions "
    "that started in the past and continue now, often with since or for. The passive voice moves the object to the subject "
    "position: the letter was written by Tom. Modal verbs such as can, must and should express ability, obligation and advice.",
    note="voice, modal")
doc("O23", "offtopic", "phap-ly", "vi",
    "Hợp đồng lao động phải lập thành văn bản, ghi rõ công việc, thời giờ làm việc, mức lương và thời hạn. Người lao động làm thêm "
    "giờ được trả ít nhất 150% lương ngày thường. Trường hợp chấm dứt hợp đồng trái luật, người sử dụng lao động phải bồi thường. "
    "Tranh chấp được hòa giải trước khi đưa ra tòa.", note="có chữ 'hòa'")
doc("O24", "offtopic", "toan-sach-en", "en",
    "LINEAR ALGEBRA NOTES\nSemester 1",
    "CONTENTS\n1. Vectors ..... 2\n2. Matrices and determinants ..... 9\n3. Eigenvalues ..... 17\n4. Diagonalisation ..... 25",
    "PREFACE\nThese notes accompany the weekly lectures. Exercises at the end of each section range from routine to challenging.",
    "1. VECTORS\nA vector in R3 has three components. The dot product of u and v equals |u||v| cos θ. Two vectors are orthogonal "
    "when their dot product is zero. The cross product of u and v is perpendicular to both.")
doc("O25", "offtopic", "toan-de-thi", "vi",
    "ĐỀ KIỂM TRA 45 PHÚT – MÔN TOÁN 10\nCâu 1 (3 điểm). Giải bất phương trình x² − 4x + 3 < 0. Đáp số: 1 < x < 3.\nCâu 2 (3 điểm). "
    "Cho A = {1; 2; 3; 4}, B = {3; 4; 5}. Tìm A ∩ B, A ∪ B, A \\ B.\nCâu 3 (4 điểm). Trong mặt phẳng Oxy cho A(1; 2), B(4; 6). "
    "Tính độ dài AB và tìm tọa độ trung điểm I. Đáp số: AB = 5, I(2,5; 4).")
doc("O26", "offtopic", "toan-bang-tinh", "en",
    "In the spreadsheet, cell A7 holds the unit price and B6 the quantity. The formula in C9 multiplies them: =A7*B6. Copy the "
    "formula down to D13 and format the column E7 as currency. Use conditional formatting to colour values above the mode in "
    "green and those in the lowest interval in red.", note="A7, B6, C9, D13, E7 giống hợp âm")
doc("O27", "offtopic", "nau-an", "en",
    "To bake a sponge cake, whisk four eggs with 120 g of sugar until pale, then fold in 120 g of sifted flour. Pour into a lined "
    "tin and bake at 180 °C for 25 minutes. A sharp knife gives clean slices; let the cake cool flat on a rack before adding "
    "cream and fruit.", note="sharp, flat")
doc("O28", "offtopic", "toan-ky-hieu", "vi",
    "Bài toán: cho ma trận A cấp 3 và B cấp 3. Ký hiệu Am là ma trận A lũy thừa m, A7 là A mũ 7. Biết A² = I, tính A7 và Am với m "
    "chẵn. Lời giải: vì A² = I nên A7 = A⁶·A = A, còn Am = I khi m chẵn. Tương tự, nếu B³ = 0 thì B6 = 0 và mọi Bm với m ≥ 3 "
    "đều bằng ma trận không. Định thức của B bằng 0.", note="Am, A7, B6, Bm")

doc("O29", "offtopic", "toan-sach-ky-hieu", "vi",
    "CHUYÊN ĐỀ MA TRẬN VÀ ĐỊNH THỨC\nTài liệu ôn thi học sinh giỏi",
    "MỤC LỤC\nChủ đề 1. Ma trận và phép toán ...... 3\nChủ đề 2. Lũy thừa ma trận Am ...... 12\nChủ đề 3. Định thức ...... 20\n"
    "Chủ đề 4. Hệ phương trình tuyến tính ...... 31",
    "Chủ đề 1. Ma trận A cấp m × n là bảng số có m hàng, n cột. Hai ma trận cùng cấp cộng được với nhau theo từng phần tử. Tích "
    "AB xác định khi số cột của A bằng số hàng của B.",
    "Chủ đề 2. Ký hiệu Am là A nhân với chính nó m lần. Nếu A² = A thì A7 = A, B6 = B nếu B² = B. Ví dụ A = [[1, 0], [0, 0]] thì "
    "Am = A với mọi m ≥ 1. Các ký hiệu C7, D9, E6, F13 trong đề là tên ô của bảng số dùng ở bài tập 2.",
    note="sách toán nhiều trang, trang sau có ký hiệu giống hợp âm")
doc("O30", "offtopic", "toan-de-dai", "en",
    "ALGEBRA PRACTICE BOOKLET\nGrade 10",
    "CONTENTS\n1. Linear equations ..... 2\n2. Quadratics ..... 6\n3. Sequences and progressions ..... 10\n4. Intervals and "
    "inequalities ..... 14",
    "1. LINEAR EQUATIONS\nSolve 3x + 5 = 20. Subtract 5 from both sides to get 3x = 15, then divide by 3: x = 5. A linear "
    "equation in two variables describes a line; its slope is the rise over the run.",
    "3. SEQUENCES\nAn arithmetic progression with first term 2 and difference 3 is 2, 5, 8, 11. The major idea is that the nth "
    "term equals a + (n − 1)d. A minor variation is the geometric progression, which multiplies instead of adds.",
    note="sách toán tiếng Anh, progression/interval/major/minor")

# ───────────── RANH GIỚI (boundary) ─────────────
doc("B01", "boundary", "loi-bai-hat", "vi",
    "Lời bài hát Mùa thu xa em (sáng tác tự viết cho bộ thử)\nGió heo may về trên phố nhỏ\nLá vàng rơi bên hiên cửa xưa\nEm "
    "đi rồi mùa thu ở lại\nAnh ngồi đây nghe lá thu đưa.\nĐiệp khúc:\nThu ơi thu, sao thu buồn thế\nNắng phai rồi ai nhớ ai quên.")
doc("B02", "boundary", "tin-ca-si", "vi",
    "Ca sĩ trẻ vừa ra mắt album thứ hai gồm 10 ca khúc, đứng đầu bảng xếp hạng trực tuyến sau ba ngày. MV chủ đề đạt 5 triệu lượt "
    "xem. Trong buổi họp báo, nữ ca sĩ chia sẻ cô đã dành hai năm thu âm ở phòng thu tại Hà Nội và sẽ tổ chức đêm nhạc vào cuối năm.")
doc("B03", "boundary", "lich-su-am-nhac", "vi",
    "Beethoven sinh năm 1770 tại Bonn, là nhà soạn nhạc cầu nối giữa thời kỳ cổ điển và lãng mạn. Ông dần mất thính lực từ tuổi "
    "hai mươi tám nhưng vẫn sáng tác chín bản giao hưởng. Bản giao hưởng số 9 có phần hợp xướng Ode to Joy, ngày nay là quốc ca "
    "của Liên minh châu Âu. Cuộc đời ông là biểu tượng của nghị lực vượt khó.")
doc("B04", "boundary", "vat-ly-am", "vi",
    "Âm thanh là sóng cơ học lan truyền trong môi trường đàn hồi. Tần số quyết định độ cao của âm: tai người nghe được từ 16 Hz "
    "đến 20 000 Hz. Biên độ quyết định độ to, đo bằng decibel. Âm sắc phụ thuộc vào các họa âm đi kèm âm cơ bản; vì vậy cùng một "
    "nốt La 440 Hz nhưng đàn piano và violin nghe khác nhau.")
doc("B05", "boundary", "nhac-cu", "en",
    "Caring for an acoustic guitar: keep it in a case with a humidity pack, wipe the strings after playing and change them every "
    "three months. Store the instrument away from heaters and direct sun. A setup by a luthier adjusts the neck relief, action and "
    "intonation so the guitar stays comfortable to play.")
doc("B06", "boundary", "su-kien", "vi",
    "Thông báo: Câu lạc bộ âm nhạc trường tổ chức đêm nhạc gây quỹ vào tối thứ Bảy, 19 giờ, tại hội trường A. Vé 50 000 đồng, "
    "học sinh mua tại phòng Đoàn. Chương trình có ban nhạc acoustic, tốp ca và tiết mục beatbox. Mọi đóng góp dành cho quỹ học "
    "bổng của trường.")

doc("B07", "boundary", "sach-lan-lon", "vi",
    "SỔ TAY NẤU ĂN GIA ĐÌNH",
    "MỤC LỤC\n1. Món canh ...... 2\n2. Món kho ...... 10\n3. Món chay ...... 18\n4. Phụ lục: bài hát vui khi nấu ăn ...... 30",
    "1. CANH CHUA CÁ LÓC\nNấu nước sôi với me chua, cho cà chua, dứa, đậu bắp và giá. Nêm nước mắm, đường, cho cá vào nấu chín, "
    "rắc rau om và ngò gai.",
    "2. THỊT KHO TRỨNG\nThịt ba chỉ cắt miếng vuông, ướp nước mắm, đường, tỏi. Thắng đường làm nước màu, cho thịt vào đảo, đổ "
    "nước dừa ngập mặt, kho lửa nhỏ một tiếng rồi cho trứng vào.",
    "4. PHỤ LỤC. Bài hát vui khi nấu ăn dùng vòng hợp âm C – Am – F – G, tức I – vi – IV – V trong giọng Đô trưởng. Hợp âm Am "
    "gồm A, C, E.",
    note="sách nấu ăn có một phụ lục nhạc lý ở cuối: cả cuốn không phải tài liệu nhạc lý")

out = Path(__file__).with_name("corpus.jsonl")
out.write_text("".join(json.dumps(d, ensure_ascii=False) + "\n" for d in D), encoding="utf-8")
print(f"{len(D)} tài liệu → {out}")
from collections import Counter
print(Counter(d["label"] for d in D))
