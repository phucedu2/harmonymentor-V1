import { describe, expect, it } from "vitest";
import { soundingNotes, uniquePitchClasses } from "./musicUtils";

describe("soundingNotes", () => {
  it("xếp phím đã bấm từ thấp lên cao để rải đúng chiều", () => {
    expect(soundingNotes(["F4", "B3", "A4", "D4"])).toEqual(["B3", "D4", "F4", "A4"]);
  });
  it("bỏ phím trùng và đổi tên kép qua MIDI", () => {
    expect(soundingNotes(["C4", "C4", "Bbb4"])).toEqual(["C4", "A4"]);
  });
  it("tên nốt không có quãng tám (Engine trả) được xếp đi lên", () => {
    expect(soundingNotes(["B", "D", "F", "A"], 3)).toEqual(["B3", "D4", "F4", "A4"]);
  });
  it("danh sách rỗng trả rỗng", () => {
    expect(soundingNotes([])).toEqual([]);
  });
});

describe("uniquePitchClasses", () => {
  it("gộp cùng cao độ ở các quãng tám khác nhau, giữ thứ tự bấm", () => {
    expect(uniquePitchClasses(["A3", "B3", "D4", "F4", "A4"])).toEqual(["A", "B", "D", "F"]);
  });
});
