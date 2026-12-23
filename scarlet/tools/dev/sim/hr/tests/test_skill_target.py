#!/usr/bin/env python3
"""test_skill_target.py: 플레이어의 베타 스킬을 맞는 쪽으로서의 홍련(tools/dev/plan/split/skills.md 6절; tools/mboss_scarlet/core.py
skill_files · on_hit · 균형 어댑터, shield.py shield/break)과, 플레이어를 넘어뜨리는 그녀의 타격(api.HIT_STR -> #hzStr mb -> mbHzStr
-> #hitStr sk). 스킬의 코어가 하는 일(점수 #skillDmg #skDown #skShield tmp 를 세우고 combat/apply, 바로 0)은 여기의 skill() 이 대신한다.

  cut1 / cut2  1 / 2페이즈의 모든 패턴의 모든 틱에서 스킬을 맞힌다(진짜 이펙트 키트로). 다음 틱: #pat 0, 비틀거리는 클립과 평소의 모습, 그녀의 판정 · 표식 ·
               칼빛 · 예고 카드 · 화면 덮개가 없고 배경의 꽃잎은 그대로, player/sk/fx/cancel 한 번, 쓴 필살기의 게이지 0. 그 뒤 타격이 없고 5틱 안에
               바닥에 선다(공중의 틱은 플레이어가 바로 아래에 있을 때, 3틱 뒤에 또 맞을 때, 넉다운일 때도). 무적인 틱(a6 0-4, q 의 유령)에서는 아무 일도 없다
  flow         쉬는 중의 비틀거림과 클립의 차례, 끊긴 뒤 24틱의 쉼, 빠른 스킬 세 번이 반격을 부르지 않음(같은 평타는 부른다), 남의 엔티티는 그대로
  kd           넉다운: 클립의 차례와 틱(60틱에 일어나기 시작, 80틱에 섬), 평소와 같은 피해, 240틱의 거절, 바닥 예약 · 그로기 중의 거절
  kdx          넉다운 도중의 체력 바닥 · 균형이 깨짐 · /reload · 죽음 · 정리 · 장면 시작
  misc         실드 게이지 깎기, 이 점수들이 아직 없는 옛 저장, 시험 39 · 40, 연참 실패의 넘어뜨리기
  strong       강한 타격 · 강력한 타격의 목록(판정마다, 그리고 player/hit_in 이 불릴 때의 #hitStr sk)
    python3 test_skill_target.py <roguelike> <scarlet> [<section> ...]      (꾸러미 밖에 둔 tools/dev/sim 의 사본에서)
<roguelike> = 이 꾸러미의 boss/scarlet 과 tools 를 넣은 roguelike/ 의 사본, <scarlet> = 이 꾸러미(strong 이 그 mboss/hurt 쪽을 쓴다).
"""
import copy
import random
import re
import sys
from collections import defaultdict
from pathlib import Path

import pat_lib as P
from pat_lib import ck, H

DP, PACK = sys.argv[1], Path(sys.argv[2])
ONLY = set(sys.argv[3:])
api, S = P.load_api(DP)
A, SK, PH = H.A, api.SKILL, api.PH
KEY = {v: k for k, v in S.TID.items()}
CANCEL, DOWN, FORCE = 'rlk:player/sk/fx/cancel', 'rlk:player/sk/fx/down', 'rlk:player/kd/force'
HIT_FX = 'rlk:boss/scarlet/core/hit_fx'                     # 그녀의 타격이 들어간 자리의 칼자국(예고가 아니다)
DIST = {'a4': 9.0, 'a9': 4.0, 'a10': 6.0, 'd4': 2.6, 'tri': 8.0, 'rings': 2.4, 'ult': 2.4, 'hcut': 14.0, 'blue': 5.0, 'kcut': 5.0,
        'mx': 8.0, 'nb': 9.0, 'q': 10.0}
KIP, GIN, LOOP = api.BAL['kip'], api.BAL['grog_in'], api.CLIPS['down'][0]


def fresh(ph=1, seed=6, kit=False, lock=True, dist=3.0):
    s, pl = H.setup_h1(DP, seed=seed)
    for f in (CANCEL, DOWN, FORCE):
        s.cache[f], s.watch[f] = [], []
    s.scars, inner = set(), s.call

    def call(fid, ctx, macro=None):
        if fid != HIT_FX:
            return inner(fid, ctx, macro)
        had = {e.id for e in s.ents}
        r = inner(fid, ctx, macro)
        s.scars |= {e.id for e in s.ents} - had
        return r
    s.call = call
    assert H.fight_sc(s)
    if kit:
        H.kit_on(s)
    if ph == 2:
        H.test_id(s, 33)
    H.hold(s)                                                # 그 사이에 패턴이 시작되지 않게
    H.run_h1(s, 2)
    H.facing_setup(s, dist)
    H.hold(s, lock)
    return s


def skill(s, dmg=5, down=0, shield=0, cut=1):
    """스킬의 코어가 타격 하나에 하는 일. (들어갔는가, 깎인 체력)"""
    b = H.body_of(s)
    s.call('rlk:combat/clear_atkflags', H.ctx(s.player()))
    flags = {'#skillDmg': cut, '#skDown': down, '#skShield': shield}
    for k, v in {'#dmg': dmg, '#elem': 0, '#elU': 0, '#icd': 0, '#crit': 0, '#stunHit': 0, '#hitLanded': 0, '#bowHit': 0, '#lunar': 0,
                 '#tfm': 0, '#trueDmg': 0, **flags}.items():
        s.setsc(k, 'tmp', v)
    hp = s.sc(('e', b.id), 'mhpC')
    s.stack.append('rlk:azsim/strike')
    try:
        s.call('rlk:combat/apply', H.ctx(b))
    finally:
        s.stack.pop()
    for k in flags:
        s.setsc(k, 'tmp', 0)
    return s.sc('#hitLanded', 'tmp') == 1, hp - (s.sc(('e', b.id), 'mhpC') or 0)


def brk(s):
    """균형을 한 번에 깬다(스킬 뒤의 bal/hit)."""
    s.setsc('#n', 'bal', 12)
    s.call('rlk:bal/hit', H.bctx(s), {'n': 12})


def esc(s, o):
    return s.sc(('e', H.body_of(s).id), o)


def clip(s):
    return api.CLIP_ORDER[esc(s, 'hrRigC') or 0]


def looks(s):
    """보이는 모습(rig/look · rig/state): 칼날의 빛 · 유령 모습 · 숨음"""
    return tuple(esc(s, o) or 0 for o in ('hrRigBl', 'hrRigForm', 'hrRigS'))


def tick(s, n=1):
    H.run_h1(s, n, each=H.heal)


def plays(s, n0):
    """그 뒤에 튼 클립: [(틱, 이름)]"""
    return [(t, c[5:]) for t, c in s.rigl[n0:] if c.startswith('play/')]


# ---------------------------------------------------------------------------------------------- 상태를 담고 되돌리기
def save(s):
    """세계의 상태. 엔티티는 같은 객체로 되돌린다(문맥과 기록이 그 객체를 가리킨다)."""
    memo = {id(e): e for e in s.ents}
    st = {}
    for k, v in vars(s).items():
        if k in ('root', 'cache', 'blocks', 'ents') or callable(v):
            continue
        st[k] = (list(v) if isinstance(v, list) else dict(v) if k in ('scores', 'sched') else
                 v if isinstance(v, (int, float, str, type(None))) else copy.deepcopy(v, memo))
    ents = [(e, list(e.pos), list(e.rot), set(e.tags), e.alive, copy.deepcopy(e.data, memo) if e.data else {}) for e in s.ents]
    return st, ents, random.getstate()


def load(s, saved):
    st, ents, rnd = saved
    for k, v in st.items():
        setattr(s, k, v)
    s.ents = []
    for e, pos, rot, tags, alive, data in ents:
        e.pos, e.rot, e.tags, e.alive, e.data = pos, rot, tags, alive, data
        s.ents.append(e)
    random.setstate(rnd)


# ---------------------------------------------------------------------------------------------- 끊기: 모든 패턴의 모든 틱
def left_of(s, base):
    """전에 없던 엔티티: 배경의 꽃잎, 직전 틱에 들어간 타격의 칼자국, 계속 쓰는 앵커 표식(rig/anchor/*)은 뺀다."""
    return [sorted(t for t in e.tags if t.startswith('rlk_'))[:5] for e in s.ents
            if e.alive and e.id not in base and e.id not in s.scars and not e.tags & {'rlk_hr_fx_a', 'rlk_hr_anchor'}]


def cut_run(s, base, look, n, amb=(), down=0, again=0, below=False):
    """지금 스킬을 맞히고 n 틱을 돌린다. 어긋난 것의 이름들."""
    bad = []
    b = H.body_of(s)
    if below:
        H.place_player(s, b.pos[0], b.pos[2])
    spent = H.hr(s, '#pat') == S.TID['ult'] or (H.hr(s, '#pat') == S.TID['rings'] and H.hr(s, '#ultq') == 1)
    s.setsc('#gau', 'hr', 50 if spent else 20)
    over = (s.sc('#ovE', 'hrFx') or 0) > s.t + 1
    j0, z0, c0, d0, r0 = len(s.judged), len(s.hzr), len(s.watch[CANCEL]), len(s.watch[DOWN]), len(s.rigl)
    if not skill(s, down=down)[0]:
        bad.append('refused')
    for i in range(1, n + 1):
        H.heal(s)
        if i == again:
            skill(s)
        H.world_h1(s)
        if i == 1:
            if H.hr(s, '#pat') or H.hr(s, '#skc') or H.hr(s, '#skd'):
                bad.append('pat')
            if left_of(s, base):
                bad.append(('left', left_of(s, base)[:3]))
            if (s.sc('#ovE', 'hrFx') or 0) or (over and not s.titles[-1][1].endswith(' clear')):
                bad.append('overlay')
            if not amb <= {e.id for e in s.ents if e.alive}:
                bad.append('petals')
            if any(e.tags & {'rlk_hr_skp', 'rlk_hr_fx_keep'} for e in s.ents if e.alive):
                bad.append('petal tags')
            if b.tags & {'rlk_hr_ghost', 'rlk_mb_inv'}:
                bad.append('ghost')
            fx = [w for w in s.watch[CANCEL][c0:]]
            if len(fx) != 1 or 'rlk_mb_body' not in fx[0][2] or len(s.watch[DOWN]) - d0 != down:
                bad.append(('fx', len(fx), len(s.watch[DOWN]) - d0))
            if any(abs(w[3][1] - api.CY) > 0.01 for w in s.watch[DOWN][d0:]):          # 바닥의 고리와 먼지: 공중에서 넘어져도 바닥에
                bad.append('fx/down in the air')
            if (clip(s), esc(s, 'hrRigT')) != (('grog_in', 0) if down else ('flinch', 0)) or (H.hr(s, '#kd') or 0) != SK['down'] * down:
                bad.append(('clip', clip(s), esc(s, 'hrRigT'), H.hr(s, '#kd')))
            if looks(s) != look:
                bad.append(('look', looks(s), look))
            # 직전 틱에 들어간 타격은 끊겨도 게이지를 채운다
            if H.hr(s, '#gau') != (0 if spent else 20) + api.GAUGE['hit'] * (H.hr(s, '#hpp') or 0):
                bad.append(('gauge', spent, H.hr(s, '#gau')))
        if i == 5 and (abs(b.pos[1] - api.CY) > 0.05 or 'rlk_mb_mv' in b.tags or H.hr(s, '#skf')):
            bad.append(('floor', round(b.pos[1] - api.CY, 2)))
    if n >= 5 and abs(b.pos[1] - api.CY) > 0.05:
        bad.append('air at the end')
    if len(s.judged) != j0 or len(s.hzr) != z0:
        bad.append(('later hit', len(s.judged) - j0, len(s.hzr) - z0))
    if H.hr(s, '#pat') or left_of(s, base):
        bad.append(('end', H.hr(s, '#pat'), left_of(s, base)[:2]))
    return bad


def sweep(ph, key):
    """패턴 하나를 한 틱씩 나아가며, 틱마다 스킬을 맞힌 갈래를 돌려 보고 되돌아온다."""
    s = fresh(ph, kit=True, dist=DIST.get(key, 3.0))
    tick(s, 20)
    base, look = {e.id for e in s.ents if e.alive}, looks(s)
    tids = {S.TID[key]} | ({S.TID['rings']} if key == 'ult' else set())      # 시험 12 = 회전 월륜 -> 공간 참
    H.start_pattern(s, S.TID[key])
    bad, inv, air, n, resumed = defaultdict(list), [], 0, 0, []
    while (H.hr(s, '#pat') or 0) in tids and n < 300:
        at = (KEY[H.hr(s, '#pat')], H.hr(s, '#pt') or 0)
        b = H.body_of(s)
        here = save(s)
        amb = {e.id for e in s.ents if e.alive and 'rlk_hr_fx_a' in e.tags}
        tick(s)
        amb &= {e.id for e in s.ents if e.alive}                              # 그 틱에 제 수명을 다한 꽃잎은 뺀다
        want, after = (H.hr(s, '#pat'), H.hr(s, '#pt')), save(s)
        load(s, here)
        if 'rlk_mb_inv' in b.tags:
            inv.append(at)
            c0 = len(s.watch[CANCEL])
            hit = skill(s, down=1, shield=1)
            tick(s)
            if hit != (False, 0) or (H.hr(s, '#pat'), H.hr(s, '#pt')) != want or len(s.watch[CANCEL]) != c0 or H.hr(s, '#kd') or H.hr(s, '#sks'):
                bad[at].append(('invulnerable', hit, want))
            load(s, after)
            n += 1
            continue
        up = b.pos[1] > api.CY + 0.05
        air += up
        runs = [dict(n=45 if n % 8 == 0 else 6)]
        if up:
            runs += [dict(n=9, below=True, again=4), dict(n=6, down=1)]
        elif n % 4 == 0:
            runs += [dict(n=6, down=1)]
        here = save(s)
        go = n >= 4 and (not resumed or n == 18)
        for i, r in enumerate(runs):
            bad[at] += cut_run(s, base, look, amb=amb, **r)
            load(s, here)
            if i < len(runs) - 1 or go:
                here = save(s)
        if go:                                                                # 시험의 멈춤 없이: 쉼이 끝나야 다음 패턴이 나온다
            H.hold(s, False)
            skill(s)
            t0 = s.t
            tick(s, SK['rec'] - 1)
            early = H.hr(s, '#pat') or 0
            H.until_h1(s, lambda s: (H.hr(s, '#pat') or 0) > 0, 200, each=H.heal)
            resumed.append((early, s.t - t0))
        load(s, after)
        n += 1
    bad = {k: v for k, v in bad.items() if v}
    ck(f'{key} P{ph}: a skill hit on each of its {n} ticks ({air} in the air, {len(inv)} invulnerable): cut, all of hers gone, no later hit, on the floor',
       n > 5 and not bad, dict(list(bad.items())[:4]))
    ck(f'{key} P{ph}: nothing for {SK["rec"]} t after the cut, then she goes on', resumed and all(e == 0 and SK['rec'] <= t < 200 for e, t in resumed), resumed)
    return {(k, t) for k, t in inv}


def sec_cut(ph):
    keys = api.P1 if ph == 1 else api.P1 + tuple(k for k in api.P2 if k not in ('a8', 'a13'))
    inv = set()
    for key in keys:
        inv |= sweep(ph, key)
    rows = {k: sorted(t for x, t in inv if x == k) for k in {k for k, _t in inv}}
    want = {'a6': list(range(0, 5))} | ({'q': list(range(api.ev('q_grab', 'ghost'), api.ev('q_grab', 'grab')))} if ph == 2 else {})
    ck(f'P{ph}: only the blink of A6 and the ghost of Q refuse a skill hit', rows == want, (rows, want))


# ---------------------------------------------------------------------------------------------- 비틀거림과 쉼
def sec_flow():
    for ph, stance in ((1, 'idle'), (2, 'idle2')):
        s = fresh(ph, lock=False)
        H.until_h1(s, lambda s: (H.hr(s, '#pat') or 0) == 0, 200, each=H.heal)
        c0, log = len(s.watch[CANCEL]), []
        skill(s)
        for _ in range(SK['stagger'] + 1):
            tick(s)
            log.append(clip(s))
        n = api.CLIPS['flinch'][0]
        ck(f'P{ph}, no pattern: the flinch clip {n} t, the stance to {SK["stagger"] - 1}, then the walk goes on; nothing was cut (no fx/cancel)',
           log[:n] == ['flinch'] * n and set(log[n:SK['stagger'] - 1]) == {stance} and log[-1] not in ('flinch', stance)
           and len(s.watch[CANCEL]) == c0, (log, len(s.watch[CANCEL]) - c0))
    # 다가오는 중(ai/approach: #ai_nx, 40틱의 쉼)에 맞으면 그 계획은 버린다
    s = fresh(1, lock=False, dist=14.0)
    s.setsc('#pat', 'hr', 0)
    s.setsc('#ai_nx', 'hr', S.TID['a3s'])
    skill(s)
    tick(s)
    ck('a hit on the way to a planned lunge drops the plan', (H.hr(s, '#ai_nx'), H.hr(s, '#ai_fl')) == (0, SK['stagger'] - 1), H.hr(s, '#ai_nx'))
    # 3틱마다 들어가는 스킬 타 넷(트리플렛 + 쿼드러플렛)과, 같은 박자의 평타 넷
    got = {}
    for how in ('skill', 'plain'):
        s = fresh(1)
        for i in range(4):
            skill(s, cut=1 if how == 'skill' else 0)
            queued = tuple(H.hr(s, x) or 0 for x in ('#hits', '#ctr', '#flq'))
            H.run_h1(s, 3)
        got[how] = (*queued, H.hr(s, '#pat') or 0)
    ck('four quick skill hits feed neither the counter nor the flinch count (four plain hits do)', got['skill'] == (0, 0, 0, 0) and got['plain'][:3] == (4, 1, 1), got)
    s = fresh(1, lock=False)
    seen = set()
    for i in range(6 + SK['rec'] - 1):
        if i in (0, 3, 6):
            skill(s)
        tick(s)
        seen.add(H.hr(s, '#pat') or 0)
    ck('three quick skill hits: she staggers for all of them, no counter move', seen == {0}, seen)
    # 남의 것은 건드리지 않는다
    s = fresh(1, kit=True, dist=4.0)
    H.start_pattern(s, S.TID['a9'])
    tick(s, 20)
    own = [H.Ent(t, s.player().pos, (0, 0), [g]) for t, g in
           (('text_display', 'rlk_sk_fx'), ('item_display', 'rlk_av'), ('marker', 'rlk_mb_pullpt'), ('marker', 'rlk_sk_wv'), ('item_display', 'rlk_pslash'))]
    s.ents += own
    deco = [e for e in s.ents if e.alive and any(t.startswith('rlk_hr_deco') for t in e.tags)]
    skill(s)
    tick(s)
    ck("a cut touches only her pattern's things (the player's effects and markers, the arena's props stay)",
       all(e.alive for e in own + deco) and len(deco) > 5, [sorted(e.tags) for e in own + deco if not e.alive])


# ---------------------------------------------------------------------------------------------- 넉다운
def fall(ph=1, seed=6, **kw):
    s = fresh(ph, seed, **kw)
    n0 = len(s.rigl)
    skill(s, down=1)
    return s, n0


def sec_kd():
    for ph in (1, 2):
        s, n0 = fall(ph)
        t0, log, hits = s.t, {}, 0
        for i in range(1, SK['down'] + 3):
            tick(s)
            log[i - 1] = (H.hr(s, '#kd'), clip(s), esc(s, 'hrRigT'))
            if i % 7 == 0 and i < SK['down']:
                hits += A.strike(s, H.body_of(s), 5)[0]
        seq = [(t - t0 - 1, c) for t, c in plays(s, n0)]
        lie, up = GIN, SK['down'] - KIP
        ck(f'P{ph}: the knockdown: grog_in at the hit, down at {lie} (from its tick {SK["down_in"]}), kipup at {up} (3 s), on her feet at {SK["down"]} (4 s)',
           [x for x in seq if x[1] in ('grog_in', 'down', 'kipup')] == [(0, 'grog_in'), (lie, 'down'), (up, 'kipup')]
           and log[0] == (SK['down'], 'grog_in', 0) and log[lie] == (SK['down'] - GIN, 'down', SK['down_in'])
           and log[up - 1][1:] == ('down', (SK['down_in'] + up - lie - 1) % LOOP) and log[up] == (KIP, 'kipup', 0) and log[SK['down'] - 1][:2] == (1, 'kipup')
           and log[SK['down']][0] == 0 and log[SK['down']][1] not in ('kipup', 'down'), (seq, log[0], log[lie], log[up - 1], log[up], log[SK['down']]))
        ck(f'P{ph}: she can be hit all along; no hit queues a reaction', hits == 11 and not any(H.hr(s, x) for x in ('#hits', '#ctr', '#flq', '#skc')), hits)
        ck(f'P{ph}: fx/down once, as her body', len(s.watch[DOWN]) == 1 and 'rlk_mb_body' in s.watch[DOWN][0][2] and not s.watch[CANCEL], s.watch[DOWN])
    # 피해는 평소와 같고 그로기가 아니다
    s = fresh(1)
    d0 = A.strike(s, H.body_of(s), 100)[1]
    k0 = skill(s, dmg=100)[1]
    s, _ = fall(1)
    bal0 = H.bal(s)
    tick(s, 30)
    d1, k1 = A.strike(s, H.body_of(s), 100)[1], skill(s, dmg=100)[1]
    tick(s)
    ck('damage is as usual while she lies, and it is no groggy', (d1, k1) == (d0, k0) and d0 > 0 and not H.bal(s, 'grgT') and H.bal(s) == bal0,
       (d0, d1, k0, k1, H.bal(s, 'grgT'), H.bal(s)))
    ck('a skill hit while she lies neither cuts nor restarts it', H.hr(s, '#kd') == SK['down'] - 30 and clip(s) == 'down' and len(s.watch[DOWN]) == 1, H.hr(s, '#kd'))
    # 일어선 뒤 240틱
    s, _ = fall(1)
    tick(s, SK['down'] + 1)
    ck(f'on her feet: {api.GROGGY_RECOVER} t of rest, the refusal {SK["refuse"]} t', (H.hr(s, '#rec'), H.hr(s, '#kdRe'), H.hr(s, '#kd')) ==
       (api.GROGGY_RECOVER, SK['refuse'], 0), (H.hr(s, '#rec'), H.hr(s, '#kdRe')))
    got = {}
    for after in (1, SK['refuse'] - 2, SK['refuse'] - 1):      # 선 틱부터 센 틱: 맞은 뒤의 틱은 하나 더
        here = save(s)
        tick(s, after)
        H.call_sc(s, 'core/start/a3')                         # 시험 번호로 시작하면 거절도 0 이 된다
        c0, d0 = len(s.watch[CANCEL]), len(s.watch[DOWN])
        skill(s, down=1)
        tick(s)
        got[after + 1] = (clip(s), len(s.watch[CANCEL]) - c0, len(s.watch[DOWN]) - d0)
        load(s, here)
    ck(f'a knockdown hit in that time only cuts and staggers; {SK["refuse"]} t after she stood up she falls again',
       got == {2: ('flinch', 1, 0), SK['refuse'] - 1: ('flinch', 1, 0), SK['refuse']: ('grog_in', 1, 1)}, got)
    # 바닥이 예약됐을 때 · 그로기 중
    s = fresh(1)
    H.start_pattern(s, S.TID['a3'])
    tick(s, 10)
    s.setsc('#fl', 'hr', 1)
    skill(s, down=1)
    tick(s)
    ck('with a floor step reserved: cut and stagger, no knockdown', ((H.hr(s, '#kd') or 0), H.hr(s, '#pat'), clip(s), len(s.watch[DOWN]), len(s.watch[CANCEL])) ==
       (0, 0, 'flinch', 0, 1), (H.hr(s, '#kd'), clip(s)))
    s = fresh(1)
    H.test_id(s, 19)
    tick(s, 40)
    skill(s, down=1)
    tick(s)
    g = (H.bal(s, 'grgT'), clip(s), H.hr(s, '#kd') or 0, H.hr(s, '#skc') or 0)
    H.until_h1(s, lambda s: not H.bal(s, 'grgT'), 100, each=H.heal)
    tick(s)
    ck('while groggy: nothing, and no late stagger after it', g == (59, 'down', 0, 0) and clip(s) != 'flinch' and not s.watch[DOWN], (g, clip(s)))
    # 등장 · 장면 · 연참에서는 무적이라 들어가지 않는다
    for tid, name in ((20, 'CS1'), (21, 'G1'), (24, 'the repel'), (26, 'the lead-in')):
        s = fresh(2 if tid == 26 else 1)
        H.test_id(s, tid)
        tick(s, 30)
        r = (H.hr(s, '#pat'), H.hr(s, '#sqn'), H.hr(s, '#gau'))
        hit = skill(s, down=1, shield=2)
        tick(s)
        ck(f'{name}: a skill hit does nothing', hit == (False, 0) and (H.hr(s, '#pat'), H.hr(s, '#sqn'), H.hr(s, '#gau')) == r
           and not any(H.hr(s, x) for x in ('#kd', '#skc', '#sks')), (hit, r))


def sec_kdx():
    # 누운 사이에 체력이 바닥에 닿는다
    for at in (4, 30, 70):
        s, n0 = fall(1)
        tick(s, at)
        H.hold(s, False)
        s.setsc('#mbFloor', 'mb', (esc(s, 'mhpC') or 0) - 1)
        A.strike(s, H.body_of(s), 5000)
        t1 = s.t
        ok = H.until_h1(s, lambda s: H.hr(s, '#ph') == PH['cs1'], 200, each=H.heal)
        up = [t for t, c in plays(s, n0) if c == 'kipup']
        ck(f'the floor reached {at} t into the knockdown: she gets up at once and CS1 starts', ok and len(up) == 1 and
           (H.hr(s, '#kd') or 0) == 0 and s.t - t1 <= (up[0] - t1 if up else 0) + KIP + api.GROGGY_RECOVER + 1
           and (at == 70 or up[0] - t1 == (1 if at > GIN else GIN - at + 1)), (ok, up, t1, s.t))
    # 균형이 깨진다: 자세가 이어진다
    ref = {}
    s = fresh(1)
    H.test_id(s, 19)
    for _ in range(100):
        tick(s)
        ref[H.bal(s, 'grgT')] = (clip(s), esc(s, 'hrRigT'))
    for at in (3, 20, 35, 55):
        s, n0 = fall(1)
        tick(s, at)
        kd = H.hr(s, '#kd')
        shown = (clip(s), esc(s, 'hrRigT'))
        brk(s)
        g0, log = H.bal(s, 'grgT'), []
        for _ in range(140):
            tick(s)
            g = H.bal(s, 'grgT') or 0
            if not g:
                break
            log.append((g, clip(s), esc(s, 'hrRigT')))
        want = kd + (100 - SK['down'] if kd > SK['down'] - GIN else LOOP if kd > LOOP else 2 * LOOP)
        nxt = (shown[0], (shown[1] + 1) % (LOOP if shown[0] == 'down' else 99))
        same = all((c, t) == ref[g] for g, c, t in log if g <= 100 - GIN)
        ck(f'the balance breaks {at} t into the knockdown: the groggy ({want} t) goes on from the same pose, its end as always',
           g0 == want and log[0][1:] == nxt and same and [c for _t, c in plays(s, n0)].count('grog_in') == 1 and (H.hr(s, '#kd') or 0) == 0,
           (kd, g0, want, log[:2], nxt, [x for x in log if x[0] <= 100 - GIN and x[1:] != ref[x[0]]][:3]))
    s, n0 = fall(1)
    tick(s, 65)
    brk(s)
    g0, pend = H.bal(s, 'grgT') or 0, 'rlk_bal_pend' in H.body_of(s).tags
    H.until_h1(s, lambda s: (H.bal(s, 'grgT') or 0) > 0, 60, each=H.heal)
    ck('... while she kips up: it waits until she stands', g0 == 0 and pend and (H.hr(s, '#kd') or 0) == 0 and H.bal(s, 'grgT') >= 98
       and clip(s) == 'grog_in', (g0, pend, H.hr(s, '#kd'), H.bal(s, 'grgT')))
    # 스킬의 타가 그 틱에 균형을 깬다: 그로기가 이긴다
    s = fresh(1)
    H.start_pattern(s, S.TID['a3'])
    tick(s, 12)
    skill(s, down=1, shield=1)
    brk(s)
    c = (H.bal(s, 'grgT'), H.hr(s, '#pat') or 0, len(s.watch[CANCEL]))
    tick(s)
    ck('a knockdown hit that also breaks her balance: the pattern is cut, the groggy (no knockdown under it)', c == (100, 0, 1) and clip(s) == 'grog_in'
       and not any(H.hr(s, x) for x in ('#kd', '#skc', '#skd', '#sks')) and not s.watch[DOWN], (c, clip(s), H.hr(s, '#kd')))
    # 공중에서 끊기며 깨진 균형: 내려온 뒤에
    s = fresh(1, dist=9.0)
    H.start_pattern(s, S.TID['a4'])
    H.until_h1(s, lambda s: H.body_of(s).pos[1] > api.CY + 1.5, 60, each=H.heal)
    skill(s)
    brk(s)
    g0 = H.bal(s, 'grgT') or 0
    tick(s, SK['fall'] + 1)
    y, g1 = H.body_of(s).pos[1], H.bal(s, 'grgT') or 0
    H.until_h1(s, lambda s: (H.bal(s, 'grgT') or 0) > 0, 10, each=H.heal)
    ck('a break in the air: she glides down first, then the groggy', (g0, g1) == (0, 0) and abs(y - api.CY) < 0.05 and H.bal(s, 'grgT') >= 98
       and abs(H.body_of(s).pos[1] - api.CY) < 0.05, (g0, g1, y, H.bal(s, 'grgT')))
    # /reload
    s, _ = fall(1)
    ref = {}
    for _ in range(SK['down']):
        tick(s)
        ref[H.hr(s, '#kd')] = (clip(s), esc(s, 'hrRigT'))
    for at in (5, 25, 50, 66):
        s, _ = fall(1)
        tick(s, at)
        H.call_sc(s, 'reload')
        bad = []
        while H.hr(s, '#kd') > 1:
            tick(s)
            if H.hr(s, '#kd') and (clip(s), esc(s, 'hrRigT')) != ref[H.hr(s, '#kd')]:
                bad.append((H.hr(s, '#kd'), clip(s), esc(s, 'hrRigT'), ref[H.hr(s, '#kd')]))
        ck(f'/reload {at} t into the knockdown: from the next tick on the same poses as without it', not bad, bad[:3])
    # 공중에서 끊긴 뒤의 /reload: 내려오던 것은 이어진다
    s = fresh(1, dist=9.0)
    H.start_pattern(s, S.TID['a4'])
    H.until_h1(s, lambda s: H.body_of(s).pos[1] > api.CY + 1.5, 60, each=H.heal)
    skill(s)
    tick(s, 2)
    H.call_sc(s, 'reload')
    tick(s, 5)
    ck('/reload while she glides down: on the floor', abs(H.body_of(s).pos[1] - api.CY) < 0.05 and not H.hr(s, '#skf'), H.body_of(s).pos[1])
    # 죽음 · 정리 · 장면 시작 · 시험
    keys = ('#kd', '#skc', '#skd', '#sks', '#skf', '#kdRe')
    s, _ = fall(1)
    tick(s, 30)
    H.kill(s, s.player())
    tick(s, 3)
    ck('killed while she lies: the ending starts, no knockdown under it', H.hr(s, '#ph') == PH['death'] and not any(H.hr(s, x) for x in keys)
       and clip(s) not in ('down', 'kipup'), (H.hr(s, '#ph'), clip(s)))
    s, _ = fall(1)
    tick(s, 30)
    H.call_sc(s, 'cleanup')
    ck('cleanup while she lies: nothing left', not any(H.hr(s, x) for x in keys))
    for tid, name in ((20, 'CS1'), (21, 'G1'), (3, 'a pattern'), (19, 'the groggy'), (33, 'P2')):
        s, _ = fall(1)
        tick(s, 30)
        H.test_id(s, tid)
        tick(s, 2)
        ck(f'{name} forced while she lies: no knockdown under it', not any(H.hr(s, x) for x in keys if tid != 19 or x != '#kdRe') and
           (clip(s) not in ('kipup', 'down') or tid == 19), (H.hr(s, '#kd'), clip(s)))


# ---------------------------------------------------------------------------------------------- 실드 · 시험 · 연참 실패
def sec_misc():
    def cut(g, n, ph=1, grog=False):
        s = fresh(ph)
        if grog:
            H.test_id(s, 19)
            tick(s, 20)
        s.setsc('#gau', 'hr', g)
        k0 = len(s.kitl)
        skill(s, shield=n)
        tick(s)
        first = H.hr(s, '#gau')
        A.strike(s, H.body_of(s), 5)
        tick(s, 3)
        return first, H.hr(s, '#gau'), [c for _t, c, _a in s.kitl[k0:]].count('p/pip_break'), H.hr(s, '#sks') or 0
    got = {k: cut(*k) for k in ((35, 1), (50, 2), (12, 2), (0, 1), (35, 1, 2), (35, 1, 1, True), (35, 0))}
    want = {(35, 1): (25, 25, 1, 0), (50, 2): (30, 30, 1, 0), (12, 2): (0, 0, 1, 0), (0, 1): (0, 0, 0, 0), (35, 1, 2): (25, 25, 1, 0),
            (35, 1, 1, True): (25, 25, 1, 0), (35, 0): (35, 35, 0, 0)}
    ck('the shield breaker takes whole segments off the gauge, once per hit, never below 0, in P1, P2 and the groggy', got == want,
       {k: (got[k], want[k]) for k in want if got[k] != want[k]})
    s = fresh(1)
    s.setsc('#gau', 'hr', 20)
    s.setsc('#skShield', 'tmp', 1)
    A.strike(s, H.body_of(s), 5)
    tick(s)
    ck('a flag left behind does not turn a plain hit into a shield break', H.hr(s, '#gau') == 20 and H.hr(s, '#pat') == 0, H.hr(s, '#gau'))
    # 이 점수들이 없던 버전에서 저장한 싸움: 아직 없는 점수는 0 으로 본다
    got = {}
    for how, kw in (('cut', {}), ('knockdown', dict(down=1)), ('shield', dict(shield=1))):
        s = fresh(1)
        H.start_pattern(s, S.TID['a3'])
        tick(s, 10)
        s.setsc('#gau', 'hr', 30)
        for k in ('#skc', '#skd', '#sks', '#skf', '#kd', '#kdRe'):
            s.scores.pop((k, 'hr'), None)
        skill(s, **kw)
        tick(s)
        got[how] = (H.hr(s, '#pat') or 0, clip(s), H.hr(s, '#gau'))
    ck('a fight whose scores do not exist yet: the same reactions', got == {'cut': (0, 'flinch', 30), 'knockdown': (0, 'grog_in', 30), 'shield': (0, 'flinch', 20)}, got)
    # 시험 39 · 40
    s = fresh(1)
    H.start_pattern(s, S.TID['a3'])
    tick(s, 10)
    s.setsc('#kdRe', 'hr', 100)
    H.test_id(s, 39)
    tick(s)
    ck('test 39: she is knocked down (also inside the refusal), the running pattern is cut', (H.hr(s, '#kd'), H.hr(s, '#pat'), len(s.watch[CANCEL]), len(s.watch[DOWN])) ==
       (SK['down'], 0, 1, 1), (H.hr(s, '#kd'), H.hr(s, '#pat')))
    s = fresh(1)
    H.start_pattern(s, S.TID['a3'])
    tick(s, 10)
    H.test_id(s, 40)
    tick(s)
    ck('test 40: the running pattern is cut, she staggers', (H.hr(s, '#kd') or 0, H.hr(s, '#pat'), clip(s), len(s.watch[CANCEL])) == (0, 0, 'flinch', 1), clip(s))
    s = fresh(2)
    H.start_pattern(s, S.TID['q'])
    tick(s, 8)
    H.test_id(s, 40)
    tick(s)
    ck('test 40 on an invulnerable tick: nothing', (H.hr(s, '#pat'), H.hr(s, '#skc') or 0) == (S.TID['q'], 0), H.hr(s, '#pat'))
    help_ = (Path(DP) / 'data/rlk/function/boss/scarlet/test/help.mcfunction').read_text(encoding='utf-8')
    ck('the test help lists both', all(f'{{id:{i}}}' in help_ for i in (39, 40)))
    # 연참 1 의 실패
    for dead in (False, True):
        s = fresh(1)
        seen = []
        inner = s.call

        def call(fid, ctx, macro=None):
            if fid == FORCE:
                m = [e for e in s.ents if e.alive and 'rlk_plkb_source' in e.tags]
                b, p_ = H.body_of(s), s.player()
                seen.append((ctx.ex is p_, len(m), s.sc('#mbDotDmg', 'mb'), m and m[0].rot[0] % 360, tuple(m[0].pos) if m else None, tuple(p_.pos), tuple(b.pos)))
            return inner(fid, ctx, macro)
        s.call = call
        H.test_id(s, 23)
        H.run_h1(s, api.FAIL60_P2_T - 30, each=H.heal)
        for _ in range(60):
            if dead:
                s.setsc(('e', s.player().id), 'dead', 1)
            H.world_h1(s)
        if dead:
            ck('G1 fail, the player already dead: no knockdown', not seen, seen)
            continue
        ok = len(seen) == 1 and seen[0][:2] == (True, 1) and seen[0][2] >= 1
        if ok:
            _x, _n, _d, yaw, m, p_, b = seen[0]
            away = H.math.degrees(H.math.atan2(-(p_[0] - m[0]), p_[2] - m[2])) % 360
            ok = abs((yaw - away + 180) % 360 - 180) < 1 and H.math.dist(m[::2], b[::2]) < 0.6
        ck('G1 fail: player/kd/force once, as the player, after the damage, its source = her landing spot looking at the player', ok, seen)
        ck('... and no source marker is left', not [e for e in s.ents if e.alive and 'rlk_plkb_source' in e.tags])


# ---------------------------------------------------------------------------------------------- 플레이어를 넘어뜨리는 타격
STRONG = {'a9': {28: 1}, 'a10': {22: 1}, 'hcut': {26: 1}, 'nb': {40: 1}, 'kcut': {22: 2}, 'ult': {46: 2}, 'q': {95: 2}}      # 패턴: {틱: 세기}
OWN = ('mboss/opts_reset', 'mboss/hurt', 'mboss/hurt_bol', 'mboss/hz/init', 'mboss/hz/hurt')                                # 이 꾸러미의 것으로


def watch_hits(s):
    """이 꾸러미의 타격 경로를 얹고, 판정마다의 세기와 player/hit_in 이 받는 세기를 적는다."""
    for f in OWN:
        s.cache['rlk:' + f] = (PACK / f'data/rlk/function/{f}.mcfunction').read_text(encoding='utf-8').split('\n')
    s.cache['rlk:player/hit_in'] = ['scoreboard players set #dodged tmp 0']            # 0 으로 되돌리지 않는다: 남은 값이 새는지도 본다
    s.made, s.took, inner = [], [], s.call

    def call(fid, ctx, macro=None):
        r = inner(fid, ctx, macro)
        if fid == 'rlk:mboss/hz/init':
            s.made.append((KEY.get(H.hr(s, '#pat')), (H.hr(s, '#pt') or 0) + s.sc('#hzW', 'mb'), s.sc(('e', ctx.ex.id), 'mbHzStr')))
        if fid == 'rlk:player/hit_in':
            s.took.append((KEY.get(H.hr(s, '#pat')), H.hr(s, '#pt'), s.sc('#hitStr', 'sk')))
        return r
    s.call = call
    return s


def sec_strong():
    made, took = defaultdict(set), defaultdict(set)
    for ph in (1, 2):
        for key in [k for k in api.P1 if k != 'a6'] + ([k for k in api.P2 if k not in ('a8', 'a13')] if ph == 2 else []):
            for dist in sorted({DIST.get(key, 3.0), 2.5, 4.0}):
                s = watch_hits(fresh(ph, dist=dist))
                H.start_pattern(s, S.TID[key])
                H.until_h1(s, lambda s: not H.hr(s, '#pat'), 260, each=H.heal)
                for k, t, v in s.made:
                    made[k].add((t, v))
                for k, t, v in s.took:
                    took[k].add((t, v))
    for tid in (21, 27):
        s = watch_hits(fresh(1 if tid == 21 else 2))
        H.test_id(s, tid)
        H.until_h1(s, lambda s: not H.hr(s, '#pat'), 300, each=H.heal)
        for k, t, v in s.made:
            made[k].add((t, v))
        for k, t, v in s.took:
            took[k].add((t, v))
    want = {k: v for k, v in STRONG.items()}
    ck('the hazards that knock the player down: exactly a9 28, a10 22, hcut 26, nb 40 (strong), kcut 22, ult 46, q 95 (mighty)',
       {k: {t: v for t, v in r if v} for k, r in made.items() if any(v for _t, v in r)} == want
       and all(len({v for t2, v in r if t2 == t}) == 1 for r in made.values() for t, _v in r), {k: sorted(v) for k, v in made.items()})
    n = sum(len(v) for v in took.values())
    ck(f'player/hit_in gets that strength at every hit that lands ({n} hits of {len(took)} patterns), 0 for all the others',
       all(v == STRONG.get(k, {}).get(t, 0) for k, r in took.items() for t, v in r) and
       all(any(t2 == t for t2, _v in took[k]) for k, r in STRONG.items() for t in r) and {'a8', 'a13'} <= set(made), {k: sorted(v) for k, v in took.items()})
    s = watch_hits(fresh(1))
    s.setsc('#hitStr', 'sk', 2)
    s.setsc('#mbHitPct', 'mb', 10)
    s.setsc('#cmEl', 'tmp', 0)
    s.call('rlk:mboss/hurt', H.bctx(s))
    ck('a direct hit of the framework sends 0 (nothing left over from the last hit)', [v for _k, _t, v in s.took] == [0], s.took)
    # 다른 곳에서 player/hit_in 을 부르는 함수도 세기를 정한다
    bad = []
    for f in (PACK / 'data/rlk/function').rglob('*.mcfunction'):
        t = [x for x in f.read_text(encoding='utf-8').split('\n') if not x.startswith('#')]
        i = next((i for i, x in enumerate(t) if re.search(r'function rlk:player/hit_in$', x)), None)
        if i is not None and not any('#hitStr sk' in x for x in t[:i]):
            bad.append(str(f.name))
    ck('every caller of player/hit_in sets #hitStr sk first', not bad, bad)


if __name__ == '__main__':
    for name, f in (('cut1', lambda: sec_cut(1)), ('cut2', lambda: sec_cut(2)), ('flow', sec_flow), ('kd', sec_kd), ('kdx', sec_kdx), ('misc', sec_misc),
                    ('strong', sec_strong)):
        if not ONLY or name in ONLY:
            f()
    n = sum(ok for _x, ok in P.R)
    print(f'test_skill_target: {n}/{len(P.R)} checks passed' + ('' if n == len(P.R) else f', FAILED: {len(P.R) - n}'))
    sys.exit(0 if n == len(P.R) else 1)
