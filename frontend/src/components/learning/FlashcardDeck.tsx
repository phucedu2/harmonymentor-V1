import { useEffect, useMemo, useState } from "react";
import { api, type FlashcardDeck as Deck } from "../../api";
import { Button, ButtonLink } from "../ui/Button";
import { Badge, Card, ProgressBar } from "../ui/Page";
import { REVIEW_MODE_LABELS } from "./LessonRunner";

type DeckCard = Deck["lessons"][number]["cards"][number] & { lessonTitle: string; lessonId: string };

/** Đường tới đúng đoạn giảng trong bài (cùng dạng link trích dẫn của AI Tutor). */
export const studyLink = (c: Pick<DeckCard, "lessonId" | "block_id">) =>
  `/app/hoc?bai=${encodeURIComponent(c.lessonId)}${c.block_id ? `&khoi=${encodeURIComponent(c.block_id)}` : ""}`;

const shuffle = <T,>(xs: T[]) => {
  const a = [...xs];
  for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
  return a;
};

/** Thẻ ghi nhớ tổng hợp (góp ý thầy 02/12/2026, Phúc chọn A): gom thẻ của các bài đã học, lọc theo bài, lật từng thẻ.
 *  Tự đánh giá "Nhớ / Chưa nhớ" chỉ để ôn lại thẻ chưa nhớ trong lượt này, không gửi máy chủ, không đổi lịch ôn Leitner. */
export default function FlashcardDeck() {
  const [deck, setDeck] = useState<Deck | null>(null);
  const [failed, setFailed] = useState(false);
  const [lesson, setLesson] = useState("all");
  const [queue, setQueue] = useState<DeckCard[]>([]);
  const [index, setIndex] = useState(0);
  const [revealed, setRevealed] = useState(false);
  const [missed, setMissed] = useState<DeckCard[]>([]);
  const [known, setKnown] = useState(0);

  useEffect(() => { api.practiceFlashcards().then(setDeck).catch(() => setFailed(true)); }, []);

  const pool = useMemo<DeckCard[]>(() => (deck?.lessons ?? [])
    .filter((l) => lesson === "all" || l.lesson_id === lesson)
    .flatMap((l) => l.cards.map((c) => ({ ...c, lessonId: l.lesson_id, lessonTitle: `Bài ${l.order}. ${l.title}` }))), [deck, lesson]);

  const start = (cards: DeckCard[]) => { setQueue(shuffle(cards)); setIndex(0); setRevealed(false); setMissed([]); setKnown(0); };
  useEffect(() => start(pool), [pool]);

  if (failed) return <p role="alert" className="rounded-lg bg-danger-soft p-3 text-danger">Chưa tải được thẻ ghi nhớ. Hãy thử tải lại trang.</p>;
  if (!deck) return <p role="status" className="text-muted">Đang tải thẻ ghi nhớ…</p>;
  if (!deck.lessons.length) return <Card className="grid gap-2 p-4">
    <p className="font-semibold">Bạn chưa có thẻ ghi nhớ nào.</p>
    <p className="text-muted">Thẻ của một bài xuất hiện ở đây sau khi bạn mở bài đó trong trang Học.</p>
    <ButtonLink to="/app/hoc" className="justify-self-start">Đến trang Học</ButtonLink>
  </Card>;

  const done = index >= queue.length;
  const card = queue[index];
  const rate = (good: boolean) => {
    if (good) setKnown((k) => k + 1); else setMissed((m) => [...m, card]);
    setIndex((i) => i + 1); setRevealed(false);
  };

  return <section className="grid gap-3" aria-label="Thẻ ghi nhớ">
    <p className="text-sm text-muted">Thẻ của các bài bạn đã học. Tự nhớ đáp án, lật thẻ, rồi tự đánh giá. Phần này để ôn nhanh, không đổi lịch ôn ở trang Tiến độ.</p>
    <label className="grid gap-1 text-sm font-semibold sm:max-w-md">Chọn bài
      <select value={lesson} onChange={(e) => setLesson(e.target.value)} className="min-h-10 rounded-lg border border-line bg-surface px-2 font-normal">
        <option value="all">Tất cả bài đã học ({deck.lessons.reduce((n, l) => n + l.cards.length, 0)} thẻ)</option>
        {deck.lessons.map((l) => <option key={l.lesson_id} value={l.lesson_id}>Bài {l.order}. {l.title} ({l.cards.length} thẻ{l.status === "completed" ? ", đã xong" : ""})</option>)}
      </select></label>
    <ProgressBar value={queue.length ? Math.round(Math.min(index, queue.length) / queue.length * 100) : 0} label={`Đã xem ${Math.min(index, queue.length)}/${queue.length} thẻ`} />
    {done ? <Card className="grid gap-2 p-4" aria-live="polite">
      <p className="font-semibold">Xong lượt này: nhớ {known}/{queue.length} thẻ.</p>
      {missed.length > 0 && <div className="grid gap-2">
        {/* Góp ý thầy 04/12/2026: thẻ chưa nhớ phải chỉ ra phần kiến thức còn thiếu và dẫn về đúng chỗ giảng trong bài. */}
        <p className="text-sm">Bạn còn {missed.length} thẻ chưa nhớ. Đọc lại phần kiến thức của từng thẻ rồi ôn lại:</p>
        <ul className="grid gap-2" aria-label="Bổ sung kiến thức cho thẻ chưa nhớ">
          {missed.map((c) => <li key={c.id} className="grid gap-1 rounded-lg border border-line bg-bg p-3 sm:grid-cols-[1fr_auto] sm:items-center">
            <span className="text-sm"><b>{c.front}</b><span className="block text-muted">Đáp án: {c.back} · {c.lessonTitle}</span></span>
            <ButtonLink to={studyLink(c)} variant="secondary" className="justify-self-start">Xem lại kiến thức</ButtonLink>
          </li>)}
        </ul>
      </div>}
      <div className="flex flex-wrap gap-2">
        {missed.length > 0 && <Button onClick={() => start(missed)}>Ôn lại {missed.length} thẻ chưa nhớ</Button>}
        <Button variant={missed.length ? "ghost" : "primary"} onClick={() => start(pool)}>Xáo lại cả bộ</Button>
      </div>
    </Card> : <Card className="grid gap-3 p-4">
      <p className="flex flex-wrap items-center gap-2 text-xs text-muted"><Badge tone="muted">{REVIEW_MODE_LABELS[card.mode] ?? "Thẻ ghi nhớ"}</Badge>{card.lessonTitle}</p>
      <button type="button" aria-expanded={revealed} onClick={() => setRevealed((v) => !v)}
        className="grid min-h-32 w-full place-items-center gap-2 rounded-xl border border-line bg-bg p-6 text-center text-ink hover:border-primary">
        <b className="text-lg">{card.front}</b>
        <span className={revealed ? "text-ink" : "text-muted"}>{revealed ? card.back : "Bấm để lật thẻ"}</span>
      </button>
      {revealed ? <div className="flex flex-wrap gap-2">
        <Button onClick={() => rate(true)}>Đã nhớ</Button>
        <Button variant="ghost" onClick={() => rate(false)}>Chưa nhớ</Button>
      </div> : <Button variant="ghost" className="justify-self-start" onClick={() => setRevealed(true)}>Lật thẻ</Button>}
    </Card>}
  </section>;
}
