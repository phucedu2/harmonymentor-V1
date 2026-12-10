import { useState } from "react";
import { api, type ApiError, type ChordInspection, type GradeResult } from "../../api";
import { pitchClassOf, uniquePitchClasses } from "../../audio/musicUtils";
import VirtualPiano from "../music/VirtualPiano";
import { ChordPlayButtons } from "../music/AudioControls";
import { Button } from "../ui/Button";
import { ResultBox } from "../ui/Page";
import * as ui from "./lessonStyles";

/**
 * Khối piano "dựng từng hợp âm" (payload chord_targets): người học chọn một hợp âm, bấm các nốt,
 * nghe rải / nghe cùng lúc, rồi bấm Kiểm tra.
 *
 * Vì sao chấm bằng Engine (/grade/build-chord, pitch_class_only): Music Engine là nguồn sự thật về nốt
 * của hợp âm; frontend không tự tính Bm7b5 gồm những nốt nào. pitch_class_only vì phím đàn không phân biệt
 * D# với Eb, và bước này chấp nhận mọi quãng tám, mọi thế đảo (chỉ cần đúng tập nốt).
 * Đây là bước khám phá: KHÔNG ghi lượt làm, không tính mastery (lượt làm có điểm nằm ở câu kiểm tra).
 */
export default function ChordTargetsPiano({ symbols, contextKey }: { symbols: string[]; contextKey?: string }) {
  const [active, setActive] = useState(symbols[0] ?? "");
  const [selections, setSelections] = useState<Record<string, string[]>>({});
  const [results, setResults] = useState<Record<string, GradeResult | undefined>>({});
  const [answers, setAnswers] = useState<Record<string, ChordInspection | undefined>>({});
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const selected = selections[active] ?? [];
  const result = results[active];
  const answer = answers[active];
  const doneCount = symbols.filter((symbol) => results[symbol]?.correct).length;

  const choose = (symbol: string) => {
    setActive(symbol);
    setError(null);
  };

  const changeSelection = (notes: string[]) => {
    setSelections((prev) => ({ ...prev, [active]: notes }));
    // Bấm thêm/bớt phím sau khi đã chấm thì kết quả cũ không còn đúng với các phím đang chọn.
    if (results[active]) setResults((prev) => ({ ...prev, [active]: undefined }));
  };

  const check = async () => {
    if (!selected.length) return;
    setBusy(true);
    setError(null);
    try {
      const graded = await api.gradeBuildChord(active, uniquePitchClasses(selected), "pitch_class_only");
      setResults((prev) => ({ ...prev, [active]: graded }));
    } catch (e) {
      const err = e as ApiError;
      setError(err.message ?? err.code ?? "Chưa kiểm tra được, thử lại nhé.");
    } finally {
      setBusy(false);
    }
  };

  const reveal = async () => {
    setError(null);
    try {
      const chord = await api.inspectChord(active, contextKey);
      setAnswers((prev) => ({ ...prev, [active]: chord }));
    } catch (e) {
      const err = e as ApiError;
      setError(err.message ?? err.code ?? "Chưa lấy được đáp án, thử lại nhé.");
    }
  };

  // Phím sai chỉ đánh dấu sau khi Engine chấm: so cao độ phím đã bấm với tập nốt Engine trả về.
  const expectedPcs = result ? new Set((Array.isArray(result.expected) ? result.expected : [result.expected]).map(pitchClassOf)) : null;
  const wrongPcs = expectedPcs && !result?.correct ? uniquePitchClasses(selected).filter((pc) => !expectedPcs.has(pc)) : [];
  const detail = result && !result.correct ? result.errors.map((item) => item.message_vi) : [];

  return <div className="mt-3 grid gap-3">
    <div className="flex flex-wrap items-center gap-2" role="group" aria-label="Chọn hợp âm cần dựng">
      {symbols.map((symbol) => {
        const ok = results[symbol]?.correct === true;
        return <button type="button" key={symbol} className={ui.choice(active === symbol)} aria-pressed={active === symbol} onClick={() => choose(symbol)}>
          {symbol}{ok && <span aria-label=", đã đúng"> ✓</span>}
        </button>;
      })}
      <span className={ui.hint} aria-live="polite">Đã dựng đúng {doneCount}/{symbols.length}</span>
    </div>
    <p className={ui.hint}>Bấm các nốt của <b>{active}</b> (quãng tám nào, thế đảo nào cũng được), bấm “Nghe rải” để nghe từng nốt, “Nghe hợp âm” để nghe cả khối, rồi “Kiểm tra”.</p>
    <VirtualPiano
      key={active}
      selectionMode
      selectedNotes={selected}
      onSelectionChange={changeSelection}
      highlightedPitchClasses={answer ? answer.notes : []}
      incorrectPitchClasses={wrongPcs}
    />
    <div className="flex flex-wrap gap-2">
      <Button disabled={busy || selected.length === 0} onClick={() => void check()}>{busy ? "Đang kiểm tra…" : `Kiểm tra ${active}`}</Button>
      {!answer && <Button variant="secondary" onClick={() => void reveal()}>Xem đáp án</Button>}
    </div>
    {result && <ResultBox correct={result.correct} celebrate={result.correct ? "small" : "none"} title={result.correct ? `Đúng, đó là ${active}` : "Chưa đúng, thử lại nhé"}>
      {result.correct
        ? <p>{active} = {(Array.isArray(result.expected) ? result.expected : [result.expected]).join(" – ")}. {doneCount < symbols.length ? "Chọn hợp âm tiếp theo ở trên." : "Bạn đã dựng đủ cả bốn hợp âm."}</p>
        : <ul className="list-disc pl-5">{detail.map((line) => <li key={line}>{line}</li>)}</ul>}
    </ResultBox>}
    {answer && <div className={ui.resultGood}>
      <p><b>Đáp án {answer.symbol}:</b> {answer.notes.join(" – ")} (các phím được tô trên bàn phím).</p>
      <div className="mt-2"><ChordPlayButtons notes={answer.notes} name={`${answer.symbol} mẫu`} /></div>
    </div>}
    {error && <div className={ui.resultBad}>{error}</div>}
  </div>;
}
