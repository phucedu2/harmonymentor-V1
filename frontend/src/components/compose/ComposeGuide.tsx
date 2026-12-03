// [BV] File này: hộp hướng dẫn 3 bước ở đầu trang Sáng tác + ví dụ Vòng lặp/Bài hát (thêm theo góp ý thầy 02/12).
// [BV] Ai gọi: CompositionLabPage.
// [BV] Vào → ra: không nhận gì → khối chữ hướng dẫn.
import { useState } from "react";
import { Button } from "../ui/Button";
import { Card } from "../ui/Page";

const KEY = "hm.compose.guide.hidden";

const readHidden = () => { try { return window.localStorage.getItem(KEY) === "1"; } catch { return false; } };

/** Lời dẫn cho người mới (góp ý thầy 02/12/2026: đọc chưa hiểu Vòng lặp khác Bài hát ở đâu; Phúc chọn A).
 *  Đóng lại thì nhớ trên máy này; bấm "Cách dùng" để mở lại. Không lưu máy chủ vì chỉ là tiện ích hiển thị. */
export default function ComposeGuide() {
  const [hidden, setHidden] = useState(readHidden);
  const save = (value: boolean) => {
    setHidden(value);
    try { window.localStorage.setItem(KEY, value ? "1" : "0"); } catch { /* không lưu được thì lần sau hiện lại */ }
  };
  if (hidden) return <Button variant="ghost" className="mb-3 -ml-3" onClick={() => save(false)}>Cách dùng trang Sáng tác</Button>;
  return <Card className="mb-4 grid gap-3" aria-labelledby="huong-dan-sang-tac">
    <div className="flex flex-wrap items-start justify-between gap-2">
      <h2 id="huong-dan-sang-tac" className="text-lg font-bold">Mới vào Sáng tác? Làm theo 3 bước</h2>
      <Button variant="ghost" onClick={() => save(true)}>Ẩn hướng dẫn</Button>
    </div>
    <ol className="grid gap-2 sm:grid-cols-3">
      <li className="rounded-lg bg-bg p-3"><b>1. Ghép vòng hợp âm</b><br />
        <span className="text-sm text-muted">Chọn 4 hợp âm vào 4 ô, ví dụ C – Am – F – G. Đây là các hợp âm bạn đã học ở trang Học.</span></li>
      <li className="rounded-lg bg-bg p-3"><b>2. Nghe ở chế độ Vòng lặp</b><br />
        <span className="text-sm text-muted">Bấm Phát: 4 hợp âm lặp lại liên tục kèm trống, bass. Hợp để thử đổi từng hợp âm và nghe khác nhau thế nào.</span></li>
      <li className="rounded-lg bg-bg p-3"><b>3. Dựng thành Bài hát (tùy chọn)</b><br />
        <span className="text-sm text-muted">Khi thích vòng của mình, chuyển sang Bài hát: máy xếp vòng đó thành Intro, Verse, Chorus, cao trào, kết.</span></li>
    </ol>
    <p className="text-sm text-muted"><b>Vòng lặp</b> là một đoạn 4 ô nhịp phát đi phát lại. <b>Bài hát</b> là nhiều đoạn nối nhau có mở bài, điệp khúc và kết.
      Không bắt buộc sáng tác: trang này để bạn nghe các hợp âm vừa học vang lên trong nhạc thật.</p>
  </Card>;
}
