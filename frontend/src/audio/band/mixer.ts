// [BV] File này: bàn trộn (mixer) kiểu phòng thu: mỗi kênh có EQ, compressor, pan, fader; reverb/delay dùng chung; limiter tổng.
// [BV] Ai gọi: player.ts; nút fader/tắt kênh trên trang Sáng tác gọi setMix.
// [BV] Vào → ra: âm lượng/tắt tiếng từng kênh (hợp âm, bass, guitar, trống, hook, dây) → chuỗi node Web Audio.
// [BV] Thầy hỏi "chống vỡ tiếng thế nào?" → limiter -2 dB + bộ cắt mềm (softClip) ở bus tổng.
// Bàn trộn kiểu phòng thu: mỗi kênh = Gain vào → (hiệu ứng riêng) → EQ3 → Compressor → Panner → Fader;
// hai bus "send" dùng chung (reverb phòng + delay); bus chính có compressor nhẹ + limiter -2 dB + bộ cắt mềm để không vỡ tiếng.
//
// Vì sao dùng bus send: nếu mỗi nhạc cụ có reverb riêng, CPU tốn gấp 4 và các nhạc cụ nghe như ở 4 phòng khác nhau.
// Một reverb chung, mỗi kênh gửi vào một lượng khác nhau (trống nhiều hơn bass) → cả ban nhạc "đứng trong một phòng".
import * as Tone from "tone";

import type { AutomationPoint, BandChannel, BandMix, GuitarTone, StyleFx } from "./types";

type Strip = { input: Tone.Gain; fader: Tone.Volume; send: Tone.Gain; delaySend: Tone.Gain; nodes: Tone.ToneAudioNode[] };

// Lượng gửi reverb theo kênh (nhân với mức reverb của phong cách): bass gần như khô để tiếng trầm không đục.
const SEND: Record<BandChannel, number> = { chords: 1, bass: 0.12, guitar: 0.9, drums: 0.75, hook: 1.15, strings: 1.1 };
// Âm lượng nền mỗi kênh (dB) để cân ban nhạc trước khi người dùng kéo fader.
// Hook (chế độ Bài hát): câu ngắn tầm cao, đặt thấp hơn phím ~3 dB để là "lời đáp" chứ không lấn ban nhạc.
const BASE_DB: Record<BandChannel, number> = { chords: -7, bass: -5, guitar: 0, drums: 4, hook: -10, strings: -9 };
// Bù riêng theo phong cách (dB), từ số đo LUFS từng kênh thu solo ngày 02/11/2026 (scripts/backing-track): mật độ
// nốt mỗi phong cách khác nhau (ballad thưa, bossa dày) nên cùng một fader nghe to nhỏ khác nhau. Đích: phím ≈ trống,
// bass thấp hơn ~2 dB, guitar đệm thấp hơn ~2 dB (rock: guitar dẫn, phím lùi lại). Jazz/ballad để trống nhẹ hơn.
const STYLE_TRIM: Record<string, Partial<Record<BandChannel, number>>> = {
  pop: { chords: -1.5, bass: 1, drums: 1 },
  ballad: { chords: 4.5, bass: 3.5, drums: 1 },
  bossa: { chords: -6.5, bass: 1.5, guitar: -2, drums: -3 },
  lofi: { chords: -6.5, bass: -0.5, drums: 0.5 },
  jazz: { chords: -0.5, bass: 0.5, drums: 2 },
  rock: { chords: -0.5, bass: -1.5, guitar: -10, drums: -0.5 },
  indie: { chords: 4, bass: 5, guitar: 6, drums: 1 },
  funk: { chords: 0, bass: -1.5, guitar: 1.5 },
  rnb: { chords: -6.5, drums: -1 },
};
// Bù âm lượng tổng: đo bản thu pop -23,5 LUFS khi chưa bù; sau khi cân kênh, +6 dB đưa về -16..-18 LUFS (mức nghe thoải mái trên web);
// limiter -2 dB phía sau chặn đỉnh (chừa chỗ cho đỉnh xuyên mẫu) nên không vỡ tiếng.
const MAKEUP_DB = 6;
const PAN: Record<BandChannel, number> = { chords: 0.05, bass: 0, guitar: -0.3, drums: 0, hook: 0.25, strings: -0.2 };

/**
 * Âm sắc guitar = thông số của chuỗi: lọc cao trước méo → méo → lọc cao sau méo → loa thùng (lọc thấp).
 * "heavy" giữ đúng giá trị overdrive cũ của rock/indie (nên "auto" không đổi tiếng bản cũ); "clean" trung tính.
 */
export const GUITAR_TONE_PRESETS: Record<Exclude<GuitarTone, "auto">, { pre: number; drive: number; wet: number; hp: number; cab: number }> = {
  clean: { pre: 10, drive: 0, wet: 0, hp: 10, cab: 20000 },
  light: { pre: 130, drive: 0.25, wet: 1, hp: 80, cab: 7000 },
  heavy: { pre: 160, drive: 0.55, wet: 1, hp: 90, cab: 5500 },
};

/** "auto" → theo phong cách (có méo thì heavy, không thì clean). */
export function resolveGuitarTone(tone: GuitarTone, styleDrive: boolean): Exclude<GuitarTone, "auto"> {
  return tone === "auto" ? (styleDrive ? "heavy" : "clean") : tone;
}

const ROOM: Record<StyleFx["room"], { decay: number; preDelay: number }> = {
  room: { decay: 1.1, preDelay: 0.008 }, plate: { decay: 1.9, preDelay: 0.015 }, hall: { decay: 3.0, preDelay: 0.025 },
};

/** Đường cong cắt mềm: |x| ≤ 0,7 giữ nguyên; trên đó nén kiểu tanh về trần 0,97. */
// [BV] Cắt mềm: tín hiệu vượt ngưỡng bị "uốn" tròn thay vì cắt phẳng → không rè.
export function softClip(x: number): number {
  const a = Math.abs(x);
  if (a <= 0.7) return x;
  return Math.sign(x) * (0.7 + 0.27 * Math.tanh((a - 0.7) / 0.27));
}

export class BandMixer {
  readonly strips: Record<BandChannel, Strip>;
  private master: Tone.Gain;
  // Tự động hóa theo đoạn (chế độ Bài hát): âm lượng tổng, bộ lọc thấp tổng, lượng gửi reverb, đường về reverb.
  private songVol: Tone.Volume;
  private songFilter: Tone.Filter;
  private reverbIn: Tone.Gain;
  private reverbOut: Tone.Gain;
  private reverb: Tone.Reverb;
  private delay: Tone.FeedbackDelay;
  private extra: Tone.ToneAudioNode[] = [];
  private vinyl: Tone.Player | null = null;
  readonly ready: Promise<void>;
  private gtr: { pre: Tone.Filter; drive: Tone.Distortion; hp: Tone.Filter; cab: Tone.Filter } | null = null;
  private tone: Exclude<GuitarTone, "auto"> = "clean";

  constructor(readonly fx: StyleFx, destination: Tone.InputNode = Tone.getDestination(), readonly style = "") {
    // Limiter của Web Audio (DynamicsCompressor) có attack nên tiếng kick vẫn lọt đỉnh 0 dBFS (đo được 30-120 mẫu chạm
    // trần mỗi bản thu 16 s). Thêm bộ cắt mềm cuối chuỗi: tuyến tính dưới 0,7, cong dần tới trần 0,97, không bao giờ vỡ tiếng.
    // WaveShaper chỉ nhận [-1, 1]: chia đôi trước rồi nhân đôi trong đường cong, để đỉnh tới 2,0 (+6 dB) vẫn cong mềm.
    // Sau bộ cắt mềm hạ 1,1 dB (trần 0,97 → 0,85 ≈ -1,4 dBFS) để đỉnh thật ≤ -1 dBTP: đo 02/11/2026 bản thu chạm
    // trần cắt mềm -0,3 dBTP, vượt mức an toàn khi trình duyệt/hệ điều hành chuyển mẫu hoặc nén lại.
    const ceiling = new Tone.Gain(0.88).connect(destination);
    const clipper = new Tone.WaveShaper((x) => softClip(x * 2), 8192).connect(ceiling);
    const pad = new Tone.Gain(0.5).connect(clipper);
    const limiter = new Tone.Limiter(-2).connect(pad);
    this.extra.push(ceiling, clipper, pad);
    const glue = new Tone.Compressor({ threshold: -14, ratio: 2, attack: 0.02, release: 0.25 }).connect(limiter);
    this.extra.push(limiter, glue);
    let masterOut: Tone.InputNode = glue;
    if (fx.lofi) {
      // Lo-fi: lọc thấp ~4,2 kHz + bão hòa nhẹ + wow/flutter (rung cao độ ±5 cent như băng/đĩa cũ).
      const lp = new Tone.Filter({ type: "lowpass", frequency: 4200, Q: 0.5 }).connect(glue);
      const sat = new Tone.Distortion({ distortion: 0.08, wet: 0.35 }).connect(lp);
      const wow = new Tone.Vibrato({ frequency: 0.55, depth: 0.06, wet: 1 }).connect(sat);
      this.extra.push(lp, sat, wow);
      masterOut = wow;
    }
    // Chuỗi tổng: master → bộ lọc thấp (mặc định 20 kHz = không lọc) → âm lượng đoạn → (lo-fi) → nén → limiter.
    // Limiter vẫn đứng cuối nên automation đẩy âm lượng lên cũng không vượt trần.
    this.songVol = new Tone.Volume(0).connect(masterOut);
    this.songFilter = new Tone.Filter({ type: "lowpass", frequency: 20000, Q: 0.5, rolloff: -12 }).connect(this.songVol);
    this.master = new Tone.Gain(Tone.dbToGain(MAKEUP_DB)).connect(this.songFilter);

    const room = ROOM[fx.room];
    this.reverbOut = new Tone.Gain(1).connect(this.master);
    this.reverb = new Tone.Reverb({ decay: room.decay, preDelay: room.preDelay, wet: 1 }).connect(this.reverbOut);
    this.reverbIn = new Tone.Gain(1).connect(this.reverb);
    this.delay = new Tone.FeedbackDelay({ delayTime: "8n.", feedback: 0.28, wet: 1 }).connect(this.master);
    const delayFilter = new Tone.Filter({ type: "lowpass", frequency: 3000 }).connect(this.delay);
    this.extra.push(delayFilter);
    this.ready = this.reverb.ready;

    const make = (ch: BandChannel): Strip => {
      const fader = new Tone.Volume(BASE_DB[ch]).connect(this.master);
      const panner = new Tone.Panner(PAN[ch]).connect(fader);
      const comp = new Tone.Compressor(ch === "drums" ? { threshold: -16, ratio: 3, attack: 0.008, release: 0.15 }
        : ch === "bass" ? { threshold: -20, ratio: 4, attack: 0.01, release: 0.2 } : { threshold: -18, ratio: 2.5, attack: 0.015, release: 0.25 }).connect(panner);
      // EQ: bass giữ đáy; phím/guitar cắt bớt dải trầm để nhường bass (tránh "đục").
      const eq = new Tone.EQ3(ch === "bass" ? { low: 2, mid: -1, high: -2 } : ch === "drums" ? { low: 1, mid: -1, high: 1 }
        : ch === "strings" ? { low: -1, mid: 0, high: -1, lowFrequency: 220 } : { low: -4, mid: 0, high: 0, lowFrequency: 220 }).connect(comp);
      const nodes: Tone.ToneAudioNode[] = [fader, panner, comp, eq];
      let head: Tone.InputNode = eq;
      if (ch === "guitar") {
        // Chuỗi méo luôn có để đổi âm sắc khi đang nghe: ampli + loa thùng 4x12 (méo → cắt < 90 Hz và > 5,5 kHz).
        // Âm sắc "sạch" đặt méo wet=0 và bộ lọc ở mức trung tính, nghe như không có chuỗi này.
        const cab = new Tone.Filter({ type: "lowpass", frequency: 20000, Q: 0.7 }).connect(eq);
        const hp = new Tone.Filter({ type: "highpass", frequency: 10 }).connect(cab);
        const drive = new Tone.Distortion({ distortion: 0, wet: 0, oversample: "2x" }).connect(hp);
        const pre = new Tone.Filter({ type: "highpass", frequency: 10 }).connect(drive);
        nodes.push(cab, hp, drive, pre);
        this.gtr = { pre, drive, hp, cab };
        head = pre;
      }
      if (ch === "guitar" && fx.chorus) {
        const chorus = new Tone.Chorus({ frequency: 0.8, delayTime: 3.5, depth: 0.5, spread: 140, wet: 0.45 }).connect(head);
        chorus.start();
        nodes.push(chorus);
        head = chorus;
      }
      const input = new Tone.Gain(1).connect(head);
      const send = new Tone.Gain(fx.reverb * SEND[ch] * 2.2).connect(this.reverbIn);
      const delaySend = new Tone.Gain(ch === "guitar" || ch === "chords" || ch === "hook" ? fx.delay : 0).connect(delayFilter);
      fader.connect(send);
      fader.connect(delaySend);
      nodes.push(send, delaySend, input);
      return { input, fader, send, delaySend, nodes };
    };
    this.strips = { chords: make("chords"), bass: make("bass"), guitar: make("guitar"), drums: make("drums"), hook: make("hook"), strings: make("strings") };
    if (fx.lofi) this.vinyl = this.makeVinyl();
    this.setGuitarTone("auto");
  }

  /** Đổi âm sắc guitar (sạch / rè nhẹ / rè mạnh); gọi được khi đang phát. Trả âm sắc thực dùng. */
  setGuitarTone(tone: GuitarTone): Exclude<GuitarTone, "auto"> {
    const resolved = resolveGuitarTone(tone, this.fx.drive);
    this.tone = resolved;
    const g = this.gtr;
    if (g) {
      const p = GUITAR_TONE_PRESETS[resolved];
      g.pre.frequency.value = p.pre;
      g.drive.distortion = p.drive;
      g.drive.wet.value = p.wet;
      g.hp.frequency.value = p.hp;
      g.cab.frequency.value = p.cab;
    }
    return resolved;
  }

  get guitarTone(): Exclude<GuitarTone, "auto"> { return this.tone; }

  /** Tiếng đĩa than: tiếng xì rất nhỏ + tiếng lách tách ngẫu nhiên (bộ đệm 4 giây lặp lại, sinh bằng hạt giống cố định). */
  private makeVinyl(): Tone.Player {
    const sr = Tone.getContext().sampleRate;
    const len = sr * 4;
    const buf = Tone.getContext().createBuffer(1, len, sr);
    const data = buf.getChannelData(0);
    let s = 12345;
    const rand = () => { s = (s * 1103515245 + 12345) & 0x7fffffff; return s / 0x7fffffff; };
    let lp = 0;
    for (let i = 0; i < len; i += 1) {
      lp = lp * 0.97 + (rand() * 2 - 1) * 0.03;
      data[i] = lp * 0.25;
      if (rand() < 0.00035) data[i] += (rand() * 2 - 1) * 0.6;
    }
    const player = new Tone.Player(new Tone.ToneAudioBuffer(buf)).connect(this.master);
    player.loop = true;
    player.volume.value = -30;
    return player;
  }

  setVinyl(on: boolean, time?: number): void {
    if (!this.vinyl) return;
    if (on && this.vinyl.state !== "started") this.vinyl.start(time);
    if (!on && this.vinyl.state === "started") this.vinyl.stop(time);
  }

  /**
   * Áp một điểm tự động hóa tại thời điểm `time` (giây của AudioContext). `rampSec` = 0 thì đặt ngay.
   * Âm lượng đổi bằng dốc tuyến tính theo dB; bộ lọc đổi theo dốc mũ (tai nghe tần số theo thang log).
   */
  automate(p: Pick<AutomationPoint, "target" | "value">, rampSec: number, time: number): void {
    const ramp = Math.max(0, rampSec);
    const param = p.target === "master" ? this.songVol.volume : p.target === "filter" ? this.songFilter.frequency
      : p.target === "reverb" ? this.reverbIn.gain : this.reverbOut.gain;
    const value = p.target === "filter" ? Math.min(20000, Math.max(80, p.value)) : p.value;
    // Giá trị xuất phát tự tính từ điểm trước, KHÔNG dùng param.getValueAtTime: trong Tone.Offline nó trả 0 sau khi
    // hủy lịch cùng thời điểm, và dốc mũ từ 0 giữ nguyên 0 → bộ lọc 0 Hz, im cả Intro (đo 02/11/2026).
    const from = this.autoValueAt(p.target, time);
    param.cancelScheduledValues(time);
    if (ramp < 0.005) {
      param.setValueAtTime(value, time);
      this.auto[p.target] = { from: value, to: value, t0: time, t1: time, exp: false };
      return;
    }
    const exp = p.target === "filter";
    param.setValueAtTime(from, time);
    if (exp) param.exponentialRampToValueAtTime(value, time + ramp);
    else param.linearRampToValueAtTime(value, time + ramp);
    this.auto[p.target] = { from, to: value, t0: time, t1: time + ramp, exp };
  }

  private auto: Partial<Record<AutomationPoint["target"], { from: number; to: number; t0: number; t1: number; exp: boolean }>> = {};

  /** Giá trị đang có của một thông số tự động hóa tại `time`, nội suy theo dốc đang chạy. */
  private autoValueAt(target: AutomationPoint["target"], time: number): number {
    const a = this.auto[target];
    if (!a) return target === "master" ? 0 : target === "filter" ? 20000 : 1;
    if (time >= a.t1 || a.t1 <= a.t0) return a.to;
    const t = Math.max(0, (time - a.t0) / (a.t1 - a.t0));
    return a.exp ? a.from * (a.to / a.from) ** t : a.from + (a.to - a.from) * t;
  }

  /** Trả mọi thông số tự động hóa về trung tính (chế độ Vòng lặp, hoặc trước khi phát lại bài). */
  resetAutomation(time = Tone.now()): void {
    this.automate({ target: "master", value: 0 }, 0, time);
    this.automate({ target: "filter", value: 20000 }, 0, time);
    this.automate({ target: "reverb", value: 1 }, 0, time);
    this.automate({ target: "reverb_return", value: 1 }, 0, time);
  }

  /** Fader 0..1 → dB (đường cong log như fader thật), cộng mức nền của kênh. */
  applyMix(mix: BandMix): void {
    for (const ch of Object.keys(this.strips) as BandChannel[]) {
      const { volume, muted } = mix[ch] ?? { volume: 0.8, muted: false };
      const fader = this.strips[ch].fader;
      // Đặt âm lượng trước rồi mới tắt tiếng: với Tone.Volume, gán volume sau khi mute sẽ bật tiếng lại.
      fader.volume.value = BASE_DB[ch] + (STYLE_TRIM[this.style]?.[ch] ?? 0) + 20 * Math.log10(Math.max(volume, 0.001) / 0.8);
      fader.mute = muted || volume <= 0.001;
    }
  }

  input(ch: BandChannel): Tone.Gain {
    return this.strips[ch].input;
  }

  dispose(): void {
    this.vinyl?.dispose();
    for (const strip of Object.values(this.strips)) for (const n of strip.nodes) n.dispose();
    for (const n of this.extra) n.dispose();
    this.reverb.dispose();
    this.reverbIn.dispose();
    this.reverbOut.dispose();
    this.delay.dispose();
    this.master.dispose();
    this.songFilter.dispose();
    this.songVol.dispose();
  }
}
