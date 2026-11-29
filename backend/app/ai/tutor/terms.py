"""Thuật ngữ không có trong giáo trình (28/11).

Model M6 viết "Am7 ... là hợp âm thứ cấp của A minor": "hợp âm thứ cấp" không phải thuật ngữ của giáo trình và dễ bị
hiểu nhầm với "át phụ" (secondary dominant, bài L05). Bộ kiểm nốt không bắt được vì câu không chứa nốt hay số bậc.
Gặp thuật ngữ trong danh sách thì yêu cầu model viết lại; lần 2 vẫn dùng thì rơi về câu trả lời từ Music Engine."""

from __future__ import annotations

import re

_W = r"[\wÀ-ỹ]"

NONSTANDARD_TERMS: list[tuple[re.Pattern[str], str]] = [
    (re.compile(rf"(?<!{_W})thứ\s+cấp(?!{_W})", re.IGNORECASE),
     "Không dùng cụm “thứ cấp” (giáo trình không có thuật ngữ “hợp âm thứ cấp”). Hợp âm thuộc giọng gọi là "
     "“hợp âm thuận giọng”; hợp âm át dẫn về một bậc khác bậc 1 gọi là “át phụ (secondary dominant)”, học ở bài L05."),
    # "hợp âm át" nói chung là đúng (hợp âm át V7), nên chỉ chặn dạng gọi nhầm át phụ.
    (re.compile(rf"(?<!{_W})hợp\s+âm\s+át\s*(?:phụ(?!{_W})|\(\s*secondary|secondary)", re.IGNORECASE),
     "Không gọi át phụ là “hợp âm át” (dễ lẫn với hợp âm át V7 thuận giọng). Viết “át phụ (secondary dominant)” "
     "và giải thích đó là hợp âm át dẫn về một bậc khác bậc 1 trong giọng, học ở bài L05."),
]


def term_issue(reply: str) -> str | None:
    for pattern, message in NONSTANDARD_TERMS:
        if pattern.search(reply or ""):
            return message
    return None
