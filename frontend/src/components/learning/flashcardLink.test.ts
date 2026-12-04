import { describe, expect, it } from "vitest";
import { studyLink } from "./FlashcardDeck";

// Góp ý thầy 04/12/2026: thẻ chưa nhớ dẫn về đúng đoạn giảng (cùng dạng link trích dẫn của AI Tutor).
describe("studyLink", () => {
  it("có khối thì mở đúng khối", () => {
    expect(studyLink({ lessonId: "L02", block_id: "L02-B05" })).toBe("/app/hoc?bai=L02&khoi=L02-B05");
  });
  it("không tìm được khối thì mở đầu bài, không đoán", () => {
    expect(studyLink({ lessonId: "AI-ab12", block_id: null })).toBe("/app/hoc?bai=AI-ab12");
  });
});
