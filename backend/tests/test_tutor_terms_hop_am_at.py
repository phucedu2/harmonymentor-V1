"""Chặn cụm "hợp âm át" khi gọi nhầm át phụ, nhưng không chặn cách gọi đúng (28/11)."""
import pytest

from app.ai.tutor.terms import term_issue


@pytest.mark.parametrize("reply", [
    "Hợp âm át (secondary dominant) là một loại hợp âm át dẫn về một bậc khác trong giọng.",
    "Đây là hợp âm át phụ của giọng C.",
    "Đó là hợp âm át secondary dominant.",
])
def test_misnamed_secondary_dominant_rejected(reply):
    assert term_issue(reply)


@pytest.mark.parametrize("reply", [
    "G7 là hợp âm át (V7) của giọng C, dẫn về C.",
    "Hợp âm át V7 dẫn về I trong giọng C trưởng.",
    "Hợp âm át thường có nốt ba và nốt bảy giảm.",
    "Át phụ (secondary dominant) là hợp âm át dẫn về một bậc khác bậc 1.",
])
def test_correct_dominant_wording_allowed(reply):
    # Câu cuối có "át phụ" đúng cách; bị chặn riêng bởi quy tắc "thứ cấp" nếu có, không bởi cụm "hợp âm át".
    assert term_issue(reply) is None
