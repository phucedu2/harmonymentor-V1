"""Hồi quy: Engine ghi mode='major' cho giọng trưởng, còn claim của model thì không ghi mode.
validate_output phải coi hai cách viết này là cùng một claim (cùng tool, key, chord, result),
nhưng vẫn chặn khi key sai.

Chạy: cd backend && python tests/test_local_qlora_roman_mode.py   (hoặc pytest nếu có)
"""
import json

from app.ai.tutor.local_qlora import validate_output


def _prompt(question, facts):
    return (
        'MODE: general_music\n'
        '<<<HM_DATA kind="ENGINE_FACTS">>>\n' + json.dumps(facts, ensure_ascii=False, separators=(',', ':')) + '\n<<<HM_END>>>\n'
        '<<<HM_DATA kind="QUESTION">>>\n' + question + '\n<<<HM_END>>>'
    )


def _raw(reply, claims):
    return json.dumps({
        'reply': reply, 'citations': [], 'engine_claims': claims, 'hint_level': 0,
        'suggested_actions': [], 'intent': 'concept',
    }, ensure_ascii=False, separators=(',', ':'))


def _issues(question, facts, reply, claims):
    _, issues = validate_output(_raw(reply, claims), _prompt(question, facts))
    return issues


# Engine trả mode='major' khi câu hỏi có "trưởng" rõ ràng.
FACT_MAJOR = {'tool': 'get_roman_numeral', 'args': {'key': 'D', 'mode': 'major', 'chord': 'A7'}, 'result': 'V7'}
# Engine không ghi mode khi câu hỏi không nói "trưởng" (đường đi mặc định).
FACT_PLAIN = {'tool': 'get_roman_numeral', 'args': {'key': 'D', 'chord': 'A7'}, 'result': 'V7'}
# Claim của model: không có mode, vì check_roman chỉ ghi mode khi khác major.
CLAIM_PLAIN = {'tool': 'get_roman_numeral', 'args': {'key': 'D', 'chord': 'A7'}, 'result': 'V7'}


def test_cach_viet_trong_giong_truong_facts_co_mode():
    issues = _issues('Trong giọng D trưởng, hợp âm A7 là bậc nào?', [FACT_MAJOR],
                     'Hợp âm A7 trong giọng D trưởng là bậc V7.', [CLAIM_PLAIN])
    assert issues == [], f'phai qua bo kiem, con loi: {issues}'


def test_cach_viet_trong_D_truong_facts_co_mode():
    issues = _issues('Trong D trưởng, A7 là bậc nào?', [FACT_MAJOR],
                     'A7 trong D trưởng là bậc V7.', [CLAIM_PLAIN])
    assert issues == [], f'phai qua bo kiem, con loi: {issues}'


def test_cach_viet_a7_trong_giong_facts_khong_mode():
    issues = _issues('A7 trong giọng D trưởng là bậc nào?', [FACT_PLAIN],
                     'A7 trong giọng D trưởng là bậc V7.', [CLAIM_PLAIN])
    assert issues == [], f'phai qua bo kiem, con loi: {issues}'


def test_sai_giong_van_bi_chan():
    wrong = {'tool': 'get_roman_numeral', 'args': {'key': 'G', 'chord': 'A7'}, 'result': 'V7'}
    issues = _issues('Trong giọng D trưởng, hợp âm A7 là bậc nào?', [FACT_MAJOR],
                     'Hợp âm A7 trong giọng D trưởng là bậc V7.', [wrong])
    assert issues, 'claim sai key (G thay vi D) phai bi chan'


if __name__ == '__main__':
    import sys
    failed = 0
    for name, fn in sorted(globals().items()):
        if name.startswith('test_') and callable(fn):
            try:
                fn()
                print('PASS', name)
            except AssertionError as e:
                failed += 1
                print('FAIL', name, '-', e)
    sys.exit(1 if failed else 0)
