#!/usr/bin/env python3
"""라이덴 보스전의 모듈(data/rlk/function/boss/raiden/**)을 만든다. 표는 tools/mboss_raiden/api.py, 줄은 같은 폴더의 lib · core · react · ai · body · p1.

    python3 tools/build_mboss_raiden.py

rig/(리그의 생성기)와 fx/(tools/build_raiden_fx.py)는 쓰지도 지우지도 않는다. 아직 없으면 그쪽을 부르는 줄이 빠진 채로 만들어진다: 그것들이 생기거나 창의
자리 표(tools/raiden_blade_track.json)가 바뀌면 이것을 다시 돌린다. 차례: build_mboss_core.py -> 리그 · 효과 -> 이것 -> check_mboss_pack.py. 두 번 돌려도 같다.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from mboss_raiden import api, lib, core, react, ai, p1  # noqa: E402

NAME = re.compile(r'(#[A-Za-z0-9_]+) ' + api.OBJ + r'(?=[ \]}]|$)')
CALL = re.compile(r'function (?:rlk:)(boss/raiden/[a-z0-9_/]+)')


def check(W):
    """쓴 파일에서: 모르는 점수의 이름, 없는 함수의 부름, 화면의 글, 빈 명령."""
    bad, used = [], set()
    for p in sorted(W.out.written):
        rel = Path(p).relative_to(W.root.resolve()).as_posix()
        for i, ln in enumerate(Path(p).read_text(encoding='utf-8').splitlines(), 1):
            if ln.startswith('#'):
                continue
            names = set(NAME.findall(ln))
            used |= names
            bad += [f'{rel}:{i} 모르는 점수 {n}' for n in names - set(lib.FP)]
            bad += [f'{rel}:{i} 없는 함수 {c}' for c in CALL.findall(ln)
                    if not W.has(c[len('boss/raiden/'):]) and not (api.L.FN / f'{c}.mcfunction').exists()]
            if rel != 'test/help.mcfunction' and re.search(r'\b(tellraw|title|say)\b', ln):
                bad.append(f'{rel}:{i} 화면의 글')
            if ln.rstrip().endswith(' run') or '$(' in ln and not ln.startswith('$'):
                bad.append(f'{rel}:{i} 깨진 줄: {ln[:80]}')
    assert not bad, '\n  '.join(['라이덴의 모듈:'] + bad)
    return sorted(k for k in lib.FP_EXTRA if k not in used and not k.startswith('#c'))


def main():
    W = lib.Writer()
    for m in (core, react, ai, p1):
        m.build(W)
    for h in api.L.HOOKS + api.L.HELP_HOOKS + ['init', 'bal_ok', 'bal_on', 'bal_tick', 'bal_off']:
        assert W.has(h), f'훅 {h} 이 없다'
    idle = check(W)
    gone = W.clean()
    have = ' · '.join(f'{n} {"있음" if ok else "없음"}' for n, ok in (('리그', api.rig_real()), ('효과', api.fx_real()), ('창의 자리 표', lib.have_track())))
    print(f'mboss raiden: 함수 {len(W.out.written)}, 패턴 {len(api.PATTERNS)}, 지운 것 {gone}; {have}' + (f'; 쓰지 않는 점수 {" ".join(idle)}' if idle else ''))


main()
