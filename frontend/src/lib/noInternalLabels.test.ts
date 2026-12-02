// Góp ý thầy 02/12/2026: giao diện không được lộ nhãn nội bộ (ADR-xxx, curriculum_specs...). Comment trong code thì được.
// Test quét mã .tsx sau khi bỏ comment: còn chữ nào như vậy nghĩa là nó nằm trong chuỗi/JSX người dùng sẽ thấy.
import { readdirSync, readFileSync, statSync } from "node:fs";
import { join } from "node:path";
import { describe, expect, it } from "vitest";

const ROOT = join(__dirname, "..");
const BANNED = /ADR-\d|curriculum_specs|\bFR-[A-Z]{2,}-\d/;

function files(dir: string): string[] {
  return readdirSync(dir).flatMap((name) => {
    const path = join(dir, name);
    if (statSync(path).isDirectory()) return files(path);
    return path.endsWith(".tsx") && !path.includes(".test.") ? [path] : [];
  });
}

// Bỏ comment khối, comment JSX {/* */} và comment dòng (// không nằm sau ":" để khỏi cắt nhầm "https://").
const stripComments = (code: string) => code.replace(/\/\*[\s\S]*?\*\//g, "").replace(/(^|[^:])\/\/.*$/gm, "$1");

describe("giao diện không lộ nhãn nội bộ", () => {
  it("không còn ADR-xxx, curriculum_specs, mã FR trong chữ hiển thị", () => {
    const hits = files(ROOT).flatMap((f) => stripComments(readFileSync(f, "utf8")).split("\n")
      .filter((line) => BANNED.test(line)).map((line) => `${f.slice(ROOT.length)}: ${line.trim().slice(0, 120)}`));
    expect(hits).toEqual([]);
  });
});
