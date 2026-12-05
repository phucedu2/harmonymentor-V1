/// <reference types="vite/client" />
// Góp ý thầy 02/12/2026: giao diện không được lộ nhãn nội bộ (ADR-xxx, curriculum_specs...). Comment trong code thì được.
// Test đọc mã .tsx (dạng chữ, qua import.meta.glob của Vite) rồi bỏ comment: còn chữ nào như vậy nghĩa là nó nằm trong
// chuỗi/JSX người dùng sẽ thấy.
import { describe, expect, it } from "vitest";

const SOURCES = import.meta.glob<string>(["../**/*.tsx", "!../**/*.test.tsx"], { query: "?raw", import: "default", eager: true });
const BANNED = /ADR-\d|curriculum_specs|\bFR-[A-Z]{2,}-\d/;

// Bỏ comment khối, comment JSX {/* */} và comment dòng (// không nằm sau ":" để khỏi cắt nhầm "https://").
const stripComments = (code: string) => code.replace(/\/\*[\s\S]*?\*\//g, "").replace(/(^|[^:])\/\/.*$/gm, "$1");

describe("giao diện không lộ nhãn nội bộ", () => {
  it("đọc được mã nguồn các trang", () => {
    expect(Object.keys(SOURCES).length).toBeGreaterThan(50);
  });
  it("không còn ADR-xxx, curriculum_specs, mã FR trong chữ hiển thị", () => {
    const hits = Object.entries(SOURCES).flatMap(([file, code]) => stripComments(code).split("\n")
      .filter((line) => BANNED.test(line)).map((line) => `${file}: ${line.trim().slice(0, 120)}`));
    expect(hits).toEqual([]);
  });
});
