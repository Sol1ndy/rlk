#!/usr/bin/env python3
"""라이덴 보스전의 모듈(data/rlk/function/boss/raiden/**)을 만든다. 표는 tools/mboss_raiden/{api,api2,api3}.py, 줄은 같은 폴더의 lib · core · react · ai · body · blink · p1 · proj, 2페이즈의 p2 · drum · ai2, 갑주가 벗겨지는 strip, 3페이즈의 p3 · ai3 · rift · thrust(소용돌이의 창) · gate(던진 칼) · seal(35 %의 봉인) · ally(곁의 홍련과 카메라) · clock(마지막 10 %의 시계), 끝의 out.

    python3 tools/build_mboss_raiden.py

rig/ rig2/ rig3/(tools/build_raiden_rig.mjs · rig2 · rig3) · ghost/ ghost2/ ghost3/(tools/build_raiden_ghost.mjs · ghost2 · ghost3) · fx/(tools/build_raiden_fx.py)는 쓰지도 지우지도 않는다. 거기에 아직 없는 함수를 부르는 줄은 빠진 채로
만들어지고 그 이름이 마지막 줄에 나온다: 그것들이 생기거나 홍련의 클립(boss/scarlet/rig/play/al_*)이 새로 구워지거나 자리 표(tools/raiden_blade_track.json · raiden2_track.json · raiden3_track.json)가 바뀌면 이것을 다시 돌린다.
차례: build_mboss_core.py -> 리그 · 허물 · 효과 -> 이것 -> check_mboss_pack.py. 두 번 돌려도 같다.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from mboss_raiden import api, api2, api3, lib, blink, proj, p1, drum, p2, strip, out, p3, ally, clock  # noqa: E402

for m in (blink, proj, p1, drum, p2, p3, ally, clock):                      # 제 점수를 가진 파일들: 이름이 겹치면 안 된다. 약속의 이름(#pj)은 lib 에 이미 있다
    for k, v in getattr(m, 'SCORES', {}).items():
        assert k not in lib.FP or k == '#pj', f'{m.__name__}: 점수 {k} 은 이미 있다 ({lib.FP[k]})'
        lib.FP[k] = v
from mboss_raiden import core, react, ai, ai2, ai3, rift, thrust, gate, seal  # noqa: E402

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
                    if not W.has(c[len('boss/raiden/'):]) and not (c.split('/')[2] in lib.OTHERS and (api.L.FN / f'{c}.mcfunction').exists())]
            if rel != 'test/help.mcfunction' and re.search(r'\b(tellraw|title|say)\b', ln):
                bad.append(f'{rel}:{i} 화면의 글')
            if ln.rstrip().endswith(' run') or '$(' in ln and not ln.startswith('$'):
                bad.append(f'{rel}:{i} 깨진 줄: {ln[:80]}')
    assert not bad, '\n  '.join(['라이덴의 모듈:'] + bad)
    return sorted(k for k in lib.FP if k not in used and k not in {**api.FP, **api2.FP2, **api3.FP3} and not k.startswith('#c'))


def main():
    W = lib.Writer()
    for m in (core, react, ai, blink, proj, p1, p2, drum, ai2, strip, p3, ai3, rift, thrust, gate, seal, ally, clock, out):
        m.build(W)
    core.leave(W)
    for h in api.L.HOOKS + api.L.HELP_HOOKS + ['init', 'bal_ok', 'bal_on', 'bal_tick', 'bal_off']:
        assert W.has(h), f'훅 {h} 이 없다'
    idle = check(W)
    gone = W.clean()
    have = ' · '.join(f'{n} {"있음" if ok else "없음"}' for n, ok in (('리그', api.rig_real()), ('효과', api.fx_real()), ('창의 자리 표', all(map(lib.have_track, api.CLIPS))), ('갑주의 자리 표', all(map(lib.have_track, api2.CLIPS2))), ('큰 칼의 자리 표', all(map(lib.have_track, api3.CLIPS3)))))
    print(f'mboss raiden: 함수 {len(W.out.written)}, 패턴 {len(api.PATTERNS)} + {len(api2.PATTERNS2)} + {len(api3.PATTERNS3)}, 지운 것 {gone}; {have}' + (f'; 쓰지 않는 점수 {" ".join(idle)}' if idle else '')
          + (f'; 아직 없는 함수 {len(W.miss)}: {" ".join(sorted(W.miss))}' if W.miss else ''))


main()
