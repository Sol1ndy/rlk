#!/usr/bin/env python3
"""test_skill_target.py: 플레이어의 베타 · 버스트 스킬을 맞는 쪽으로서의 홍련(tools/dev/plan/split/skills.md 6 · 10.5절; tools/mboss_scarlet/core.py
skill_files · on_hit · 균형 어댑터, shield.py shield/break)과, 플레이어를 넘어뜨리는 그녀의 타격(api.HIT_STR -> #hzStr mb -> mbHzStr
-> #hitStr sk). 스킬의 코어가 하는 일(점수 #skillDmg #skDown #skShield tmp 를 세우고 combat/apply, 바로 0)은 여기의 skill() 이, 바로 뒤의 bal/hit
까지는 burst() 가 대신한다.

  cut1 / cut2  1 / 2페이즈의 모든 패턴의 모든 틱에서 스킬을 맞힌다(진짜 이펙트 키트로). 다음 틱: #pat 0, 비틀거리는 클립과 평소의 모습, 그녀의 판정 · 표식 ·
               칼빛 · 예고 카드 · 화면 덮개가 없고 배경의 꽃잎은 그대로, player/sk/fx/cancel 한 번, 쓴 필살기의 게이지 0. 그 뒤 타격이 없고 5틱(넉다운으로 날아가면 10틱) 안에
               바닥에 있다(공중의 틱은 플레이어가 바로 아래에 있을 때, 3틱 뒤에 또 맞을 때, 넉다운일 때도). 무적인 틱(a6 0-4, q 의 유령)에서는 아무 일도 없다
  flow         쉬는 중의 비틀거림과 클립의 차례, 끊긴 뒤 24틱의 쉼, 빠른 스킬 세 번이 반격을 부르지 않음(같은 평타는 부른다), 남의 엔티티는 그대로
  kd           넉다운: 클립의 차례와 틱(74틱에 일어나기 시작, 94틱에 섬), 평소와 같은 피해, 240틱의 거절, 바닥 예약 · 그로기 중의 거절
  fly          넉다운의 날아가는 길: 틱마다의 자리(api.KD_PATH) · 방향(아바타 반대쪽) · 도는 틱, 경기장의 가장자리에서 짧아지는 길, 공중에서 맞았을 때의 높이,
               그로기가 이어받을 때 · /reload · 정리. flyx 는 1 · 2페이즈의 모든 패턴에서 다섯 틱마다
  kdx          넉다운 도중의 체력 바닥 · 균형이 깨짐 · /reload · 죽음 · 정리 · 장면 시작
  misc         실드 게이지 깎기, 이 점수들이 아직 없는 옛 저장, 시험 39 · 40 · 41, 연참 실패의 넘어뜨리기
  strong       강한 타격 · 강력한 타격의 목록(판정마다, 그리고 player/hit_in 이 불릴 때의 #hitStr sk)
  force        강제 넉다운(#skDown tmp 2): 거절하는 틱에도 넘어진다 · 넘어지는 중 · 누운 중(다시 세는 것은 2번까지) · 일어나는 중 · 그 밖의 거절은 그대로
  bal2 / balx  균형 2칸과 강제 넉다운을 한 타에: 남으면 넘어지고 깨지면 그로기가 이긴다(한 틱 안의 두 순서, 공중 · 일어나는 중 · 바닥이 함께일 때).
               balx 는 1 · 2페이즈의 모든 패턴의 모든 틱에서
  inv          플레이어의 무적(#inv sk): 판정을 거치지 않는 피해(mboss/pl_dot2) · 즉사 · 밀기(mboss/pull/start)
  air          몸이 5칸 위에 있을 때(라이징 브레이크): 모든 패턴의 이동과 판정, AI 의 선택이 바닥에 있을 때와 같다. 판정이 닿는 높이는 3.5칸까지
  train        템페스트: 3틱마다 열 번 끊고(비틀거리는 클립은 두 타에 한 번 새로: core/skc/more) 9틱 뒤에 강제 넉다운. 아무 때나 시작해도, 무적인 패턴 ·
               체력 바닥 · 죽음 · 균형이 끼어도
  mob          작은 적(mob/sk_react): 강제 넉다운은 넉다운과 같다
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
KD_FX = ('rlk:boss/scarlet/core/kd/throw', 'rlk:boss/scarlet/core/kd/path')      # 날아가며 이는 먼지(패턴의 것이 아니다. 길을 재는 표식은 남으면 안 된다)
DIST = {'a4': 9.0, 'a9': 4.0, 'a10': 6.0, 'd4': 2.6, 'tri': 8.0, 'rings': 2.4, 'ult': 2.4, 'hcut': 14.0, 'blue': 5.0, 'kcut': 5.0,
        'mx': 8.0, 'nb': 9.0, 'q': 10.0}
KIP, GIN, LOOP = api.BAL['kip'], api.BAL['grog_in'], api.CLIPS['down'][0]
FLY, LIE = SK['fly'], SK['down'] - SK['fly']                                 # 날아가 떨어지는 틱, 다 떨어진 때의 #kd


def fresh(ph=1, seed=6, kit=False, lock=True, dist=3.0):
    s, pl = H.setup_h1(DP, seed=seed)
    for f in (CANCEL, DOWN, FORCE):
        s.cache[f], s.watch[f] = [], []
    s.scars, inner = set(), s.call

    def call(fid, ctx, macro=None):
        if fid != HIT_FX and fid not in KD_FX:
            return inner(fid, ctx, macro)
        had = {e.id for e in s.ents}
        r = inner(fid, ctx, macro)
        s.scars |= {e.id for e in s.ents if fid == HIT_FX or 'rlk_hr_p' not in e.tags} - had
        return r
    s.call = call
    assert H.fight_sc(s)
    if kit:
        H.kit_on(s)
        s.call('rlk:view/talk/load', H.bctx(s))              # 대사(게임에서는 rlk:load 가 부른다)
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


def burst(s, pips=2, first='apply', **kw):
    """버스트 스킬의 타격 하나: combat/apply 와, 들어갔으면 바로 뒤의 bal/hit(같은 틱). first 'bal' = 거꾸로의 순서."""
    def take():
        s.setsc('#n', 'bal', pips)
        s.call('rlk:bal/hit', H.bctx(s), {'n': pips})
    if first == 'bal':
        take()
    r = skill(s, down=2, **kw)
    if first != 'bal' and r[0]:
        take()
    return r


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
    bad, fell = [], int(down > 0)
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
            if len(fx) != 1 or 'rlk_mb_body' not in fx[0][2] or len(s.watch[DOWN]) - d0 != fell:
                bad.append(('fx', len(fx), len(s.watch[DOWN]) - d0))
            if any(abs(w[3][1] - api.CY) > 0.01 for w in s.watch[DOWN][d0:]):          # 바닥의 고리와 먼지: 공중에서 넘어져도 바닥에
                bad.append('fx/down in the air')
            if (clip(s), esc(s, 'hrRigT')) != (('kd_fly', 0) if fell else ('flinch', 0)) or (H.hr(s, '#kd') or 0) != SK['down'] * fell:
                bad.append(('clip', clip(s), esc(s, 'hrRigT'), H.hr(s, '#kd')))
            if looks(s) != look:
                bad.append(('look', looks(s), look))
            # 직전 틱에 들어간 타격은 끊겨도 게이지를 채운다
            if H.hr(s, '#gau') != (0 if spent else 20) + api.GAUGE['hit'] * (H.hr(s, '#hpp') or 0):
                bad.append(('gauge', spent, H.hr(s, '#gau')))
        if i == (api.KD_FALL + 1 if fell else 5) and (abs(b.pos[1] - api.CY) > 0.05 or (not fell and 'rlk_mb_mv' in b.tags) or H.hr(s, '#skf')):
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
            hit = skill(s, down=2, shield=1)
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
            runs += [dict(n=9, below=True, again=4), dict(n=api.KD_FALL + 2, down=1 + n % 2)]
        elif n % 4 == 0:
            runs += [dict(n=api.KD_FALL + 2, down=1 + n // 4 % 2)]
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
    # 트리플렛의 박자(6 · 9 · 18틱): 타마다 처음부터 젖혀진다. 클립을 이어 두는 것(core/skc/more)은 템페스트뿐이다
    s = fresh(1)
    s.setsc('#id', 'sk', 1)
    n0, t0 = len(s.rigl), s.t
    for i in range(20):
        if i in (0, 3, 12):
            skill(s)
        tick(s)
    seq = [t - t0 - 1 for t, c in plays(s, n0) if c == 'flinch']
    ck('three hits in the beat of 트리플렛 (3 and 9 t apart): she is thrown back anew by each of them', seq == [0, 3, 12], seq)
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
        lie, up = FLY, SK['down'] - KIP
        ck(f'P{ph}: the knockdown: kd_fly at the hit, down at {lie} (from its tick {SK["down_in"]}), kipup at {up}, on her feet at {SK["down"]}',
           [x for x in seq if x[1] in ('kd_fly', 'grog_in', 'down', 'kipup')] == [(0, 'kd_fly'), (lie, 'down'), (up, 'kipup')]
           and log[0] == (SK['down'], 'kd_fly', 0) and log[lie] == (LIE, 'down', SK['down_in'])
           and log[up - 1][1:] == ('down', (SK['down_in'] + up - lie - 1) % LOOP) and log[up] == (KIP, 'kipup', 0) and log[SK['down'] - 1][:2] == (1, 'kipup')
           and log[SK['down']][0] == 0 and log[SK['down']][1] not in ('kipup', 'down'), (seq, log[0], log[lie], log[up - 1], log[up], log[SK['down']]))
        ck(f'P{ph}: she can be hit all along; no hit queues a reaction', hits == (SK['down'] - 1) // 7 and not any(H.hr(s, x) for x in ('#hits', '#ctr', '#flq', '#skc')), hits)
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
       got == {2: ('flinch', 1, 0), SK['refuse'] - 1: ('flinch', 1, 0), SK['refuse']: ('kd_fly', 1, 1)}, got)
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


def where(s):
    b = H.body_of(s)
    return b.pos[0], b.pos[1], b.pos[2], (b.rot[0] + 180) % 360 - 180


def throw_log(s, n=None, tail=1):
    """n + 1 ticks from the blow on: (place, clip, its tick) after each; [k] = k ticks after the blow."""
    out = []
    for _ in range((FLY if n is None else n) + 1):
        tick(s)
        out.append((where(s), clip(s), esc(s, 'hrRigT')))
    return out


def off_path(log, p0, way, d, fall=None):
    """The ticks of a flight that are not on api.KD_PATH: p0 = where she was hit, way = (x, z) unit vector, d = blocks."""
    bad = []
    for k, (p, _c, _t) in enumerate(log):
        f = api.KD_PATH[min(k, len(api.KD_PATH) - 1)] / 1000 * d
        y = api.CY + (max(0, (p0[1] - api.CY) * (1 - (k / api.KD_FALL) ** 2)) if k < api.KD_FALL else 0)
        if abs(p[0] - p0[0] - way[0] * f) > .004 or abs(p[2] - p0[2] - way[1] * f) > .004 or abs(p[1] - (p0[1] if k == 0 else y)) > .004:
            bad.append((k, [round(v, 3) for v in p[:3]], round(p0[0] + way[0] * f, 3), round(y, 3), round(p0[2] + way[1] * f, 3)))
    return bad


def sec_fly():
    PRESS, D = 'rlk:field/reeds/press', api.KD_STEPS / 2
    for ph in (1, 2):
        s = fresh(ph)
        s.cache[PRESS], s.watch[PRESS] = [], []
        n0, k0 = len(s.rigl), len(s.kitl)
        p0 = where(s)
        skill(s, down=1)
        t0, log = s.t, throw_log(s)
        ck(f'P{ph}: thrown {D:g} b away from the avatar, tick by tick on api.KD_PATH, on the floor all the way, still from tick {len(api.KD_PATH) - 1} on, always facing him',
           not off_path(log, p0, (0, -1), D) and all(abs(p[3]) < .5 for p, _c, _t in log), (off_path(log, p0, (0, -1), D)[:4], [round(p[3], 1) for p, _c, _t in log][:6]))
        ck(f'P{ph}: the clip runs with it: kd_fly tick k at k, down (its tick {SK["down_in"]}) at {FLY}', [x[1:] for x in log] == [('kd_fly', k) for k in range(FLY)] + [('down', SK['down_in'])],
           [x[1:] for x in log][-3:])
        kit = [(t - t0 - 1, c) for t, c, _a in s.kitl[k0:] if c in ('p/kick_dust', 'p/dust_ring', 'p/skid', 'snd/thrown', 'snd/kd_land', 'snd/kd_slide', 'snd/land_grass')]
        L_, Q_ = api.ev('kd_fly', 'land'), api.ev('kd_fly', 'drop')
        want = sorted([(0, 'p/kick_dust'), (0, 'snd/thrown'), (L_, 'p/dust_ring'), (L_, 'snd/kd_land'), (Q_, 'p/kick_dust'), (Q_, 'snd/land_grass')]
                      + [(L_ + d, 'p/skid') for d in (1, 3, 5, 7, 9)] + [(L_ + d, 'snd/kd_slide') for d in (1, 4, 7)])
        ck(f'P{ph}: dust and sounds: at the blow, when her back touches ({L_}), when her hips touch ({Q_}), along the slide', sorted(kit) == want, sorted(kit))
        ck(f'P{ph}: the reeds under her are pressed from the first touch to the end of the slide', len(s.watch[PRESS]) == 10, len(s.watch[PRESS]))
    # 어느 쪽에서 맞아도 아바타 반대쪽으로, 아바타를 보며
    for ang in (45, 90, 150, 180, 250):
        s = fresh(1)
        b, a = H.body_of(s), H.math.radians(ang)
        way = (H.math.sin(a), -H.math.cos(a))                                  # 아바타 -> 그녀의 반대가 아니라 그녀가 갈 쪽
        H.place_player(s, b.pos[0] - 3 * way[0], b.pos[2] - 3 * way[1])
        p0 = where(s)
        want = H.math.degrees(H.math.atan2(way[0], -way[1]))                      # 아바타를 보는 방향(yaw)
        skill(s, down=2)
        log = throw_log(s)
        dif = lambda x, y: abs((x - y + 180) % 360 - 180)      # noqa: E731
        turn = [dif(log[k][0][3], log[k - 1][0][3] if k else p0[3]) for k in range(len(log))]
        ck(f'the avatar {ang} deg round her: thrown away from him; she has turned to him within 4 t (at most 45 deg a tick), then keeps it',
           not off_path(log, p0, way, D) and dif(log[3][0][3], want) < 1 and max(turn) <= 45.1 and max(turn[4:]) < .5, (off_path(log, p0, way, D)[:3], [round(x, 1) for x in turn[:6]], want, log[3][0][3]))
    # 경기장의 가장자리: 남은 만큼만
    got = {}
    for free in (0, .4, 1.1, 2.6, 4.9, 5.9, 6.2):
        s = fresh(1)
        H.place_body(s, H.CX, H.CZ - (api.MOVE_R - free))
        H.place_player(s, H.CX, H.CZ - (api.MOVE_R - free) + 3)
        k0, p0 = len(s.kitl), where(s)
        skill(s, down=1)
        log = throw_log(s)
        d = min(D, H.math.floor(free * 2 + 1e-6) / 2)
        got[free] = (off_path(log, p0, (0, -1), d)[:2], [x[1] for x in log].count('kd_fly'), [c for _t, c, _a in s.kitl[k0:]].count('p/skid'), 0 if d < 2 else 5)
    ck('near the edge of the arena the way is shorter (half blocks), the ticks are the same, no slide under 2 b', all(not b and n == FLY and k == w for b, n, k, w in got.values()), got)
    # 공중에서 맞았다
    s = fresh(1, dist=9.0)
    H.start_pattern(s, S.TID['a4'])
    H.until_h1(s, lambda s: H.body_of(s).pos[1] > api.CY + 1.5, 60, each=H.heal)
    skill(s, down=1)
    log = throw_log(s)
    p0 = log[0][0]                                                            # 이 틱의 걸음(도약)까지 간 자리에서 떠난다
    dx, dz = p0[0] - s.player().pos[0], p0[2] - s.player().pos[2]
    n = H.math.hypot(dx, dz)
    ck(f'hit in the air ({p0[1] - api.CY:.1f} b up): she falls along the same way, on the floor at tick {api.KD_FALL}', not off_path(log, p0, (dx / n, dz / n), D) and
       not H.hr(s, '#skf'), off_path(log, p0, (dx / n, dz / n), D)[:4])
    # 그로기가 이어받아도, /reload 가 끼어도 같은 길이다
    got = {}
    for how in ('broken by the blow', 'broken 5 t later', '/reload 5 t later'):
        s = fresh(1)
        p0 = where(s)
        if how == 'broken by the blow':
            pips(s, 2)
            burst(s)
            log = throw_log(s)
        else:
            skill(s, down=1)
            log = throw_log(s, 5)
            brk(s) if how[0] == 'b' else H.call_sc(s, 'reload')
            log += throw_log(s, FLY - 6)
        got[how] = (off_path(log, p0, (0, -1), D)[:3], log[FLY][1], H.bal(s, 'grgT') or 0)
    ck('the balance broken by the blow or on the way, a /reload on the way: the same way', all(not v[0] for v in got.values()) and
       {k: v[1] for k, v in got.items()} == {k: 'down' if k[0] == '/' else 'kd_fly' for k in got}, got)
    ck(f'... the groggy then lies as long as always ({100 - GIN} t from the end of the fall)', 100 - GIN - 2 <= got['broken by the blow'][2] <= 100 - GIN and
       100 - GIN - 2 <= got['broken 5 t later'][2] <= 100 - GIN + 1 and got['/reload 5 t later'][2] == 0, got)
    s = fresh(1)
    pips(s, 2)
    burst(s)
    log = [x[1:] for x in throw_log(s, 100 - GIN + FLY)]                      # [k] = (클립, 그 틱), 맞은 지 k틱
    i0, i1 = ([k for k, x in enumerate(log) if x[0] == c] for c in ('down', 'kipup'))
    ck('... she lies as she fell until the loop can go on from that very pose (no jump), and kicks up out of its tick 28',
       bool(i0 and i1) and i0[0] in (FLY + 19, FLY + 20) and all(x[0] == 'kd_fly' for x in log[:i0[0]]) and log[i0[0]] == ('down', SK['down_in']) and
       i1[0] - i0[0] == LIE - KIP and log[i1[0] - 1] == ('down', (SK['down_in'] + LIE - KIP - 1) % LOOP), (i0[:1], i1[:1], log[FLY - 1:FLY + 23]))
    # 그로기로 이어진 채 날아가는 사이에 체력이 바닥에 닿았다: 다 떨어진 뒤에 일어난다
    s = fresh(1)
    pips(s, 2)
    H.hold(s, False)
    s.setsc('#mbFloor', 'mb', (esc(s, 'mhpC') or 0) - 1)
    n0, t0 = len(s.rigl), s.t
    burst(s, dmg=500)
    ok = H.until_h1(s, lambda s: H.hr(s, '#ph') == PH['cs1'], 200, each=H.heal)
    up = [t - t0 - 1 for t, c in plays(s, n0) if c == 'kipup']
    ck('... and an HP floor reached with that blow waits until she lies, then she gets up at once and CS1 starts', ok and up and FLY - 1 <= up[0] <= FLY + 2, (ok, up))
    # 정리
    s, _ = fall(1)
    tick(s, 5)
    H.call_sc(s, 'core/stop_all')
    p = where(s)
    tick(s, 3)
    ck('every state stopped on the way: she stays where she is', where(s)[:3] == p[:3] and not H.hr(s, '#kdm'), (p, where(s)))


def sec_flyx():
    """모든 패턴에서 다섯 틱마다 한 번 강제 넉다운: 그 틱의 걸음이 끝난 자리에서 아바타 반대쪽으로, 설 수 있는 데까지, 같은 틱에 날아가 눕는다."""
    r = lambda x, z: H.math.hypot(x - H.CX, z - H.CZ)      # noqa: E731
    for ph in (1, 2):
        bad, n, shut, short, up = [], 0, 0, 0, 0
        for j, key in enumerate(keys_of(ph)):
            s = fresh(ph, dist=DIST.get(key, 3.0))
            tick(s, 2)
            tids = {S.TID[key]} | ({S.TID['rings']} if key == 'ult' else set())
            H.start_pattern(s, S.TID[key])
            m = j                                                             # 패턴마다 다른 틱에서 시작한다
            while (H.hr(s, '#pat') or 0) in tids and m < 300 + j:
                m += 1
                if m % 5:
                    tick(s)
                    continue
                at = (KEY[H.hr(s, '#pat')], H.hr(s, '#pt') or 0)
                here = save(s)
                tick(s)
                after = save(s)
                load(s, here)
                if 'rlk_mb_inv' in H.body_of(s).tags:
                    shut += 1
                else:
                    n += 1
                    skill(s, down=2)
                    log = throw_log(s, 0)
                    p0, a, kds = log[0][0], s.player().pos, H.hr(s, '#kds') or 0
                    dx, dz = p0[0] - a[0], p0[2] - a[2]
                    l_ = H.math.hypot(dx, dz)
                    way = (dx / l_, dz / l_) if l_ > .05 else (0, 0)
                    free = next((i for i in range(1, api.KD_STEPS + 1) if r(p0[0] + way[0] * i / 2, p0[2] + way[1] * i / 2) > api.MOVE_R), api.KD_STEPS + 1) - 1
                    log += throw_log(s, FLY - 1)
                    want = H.math.degrees(H.math.atan2(way[0], -way[1]))
                    miss = off_path(log, p0, way, kds / 2)
                    if l_ > .05 and (miss or abs(kds - free) > 1 or (kds != free and abs(r(p0[0] + way[0] * max(kds, free) / 2, p0[2] + way[1] * max(kds, free) / 2) - api.MOVE_R) > .02)
                                     or abs((log[4][0][3] - want + 180) % 360 - 180) > 2 or [x[1:] for x in log] != [('kd_fly', k) for k in range(FLY)] + [('down', SK['down_in'])]
                                     or H.hr(s, '#kd') != LIE or any(H.hr(s, x) for x in ('#pat', '#kdm', '#skf', '#skd'))):
                        bad.append((*at, kds, free, [round(v, 2) for v in p0], miss[:2], [x[1:] for x in log][-2:], round(want), round(log[4][0][3])))
                    short += free < api.KD_STEPS
                    up += p0[1] > api.CY + .1
                load(s, after)
        ck(f'P{ph}: thrown out of any pattern ({n} ticks tried, {up} of them in the air, {short} near the edge; {shut} refused, she is invulnerable there): the same way from where that tick left her',
           n > 60 and up > 3 and not bad, bad[:4])


def sec_kdx():
    # 누운 사이에 체력이 바닥에 닿는다
    for at in (4, 40, 84):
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
           and (at == 84 or up[0] - t1 == (1 if at > FLY else FLY - at + 1)), (ok, up, t1, s.t))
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
        want = kd + (100 - GIN - LIE if kd > LIE else LOOP if kd > LOOP else 2 * LOOP)
        nxt = (shown[0], (shown[1] + 1) % (LOOP if shown[0] == 'down' else 99))
        fell = {g: ('kd_fly', min(FLY + 100 - GIN - g, FLY + 1)) for g in range(LIE + 1, 100 - GIN + 1)} if kd > LIE else {}      # 떨어진 자세 그대로
        same = all((c, t) == fell.get(g, ref[g]) for g, c, t in log if g <= 100 - GIN)
        ck(f'the balance breaks {at} t into the knockdown: the groggy ({want} t) goes on from the same pose, its end as always',
           g0 == want and log[0][1:] == nxt and same and [c for _t, c in plays(s, n0) if c in ('kd_fly', 'grog_in')] == ['kd_fly'] and (H.hr(s, '#kd') or 0) == 0,
           (kd, g0, want, log[:2], nxt, [x for x in log if x[0] <= 100 - GIN and x[1:] != ref[x[0]]][:3]))
    s, n0 = fall(1)
    tick(s, 79)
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
    ck('a knockdown hit that also breaks her balance: the pattern is cut, the groggy starts with the throw (no knockdown under it)', c == (100 - GIN + FLY, 0, 1) and clip(s) == 'kd_fly'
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
    for at in (5, 25, 50, 80):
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
    keys = ('#kd', '#kda', '#skc', '#skd', '#sks', '#skf', '#kdRe', '#kdm')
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
    for how, kw in (('cut', {}), ('knockdown', dict(down=1)), ('forced', dict(down=2)), ('shield', dict(shield=1))):
        s = fresh(1)
        H.start_pattern(s, S.TID['a3'])
        tick(s, 10)
        s.setsc('#gau', 'hr', 30)
        for k in ('#skc', '#skd', '#sks', '#skf', '#kd', '#kda', '#kdRe', '#kdm', '#kds'):
            s.scores.pop((k, 'hr'), None)
        skill(s, **kw)
        tick(s)
        got[how] = (H.hr(s, '#pat') or 0, clip(s), H.hr(s, '#gau'))
    ck('a fight whose scores do not exist yet: the same reactions', got == {'cut': (0, 'flinch', 30), 'knockdown': (0, 'kd_fly', 30), 'forced': (0, 'kd_fly', 30),
                                                                            'shield': (0, 'flinch', 20)}, got)
    # 시험 39 · 40 · 41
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
    s = fresh(1)
    H.start_pattern(s, S.TID['a3'])
    tick(s, 10)
    s.setsc('#kdRe', 'hr', 100)
    H.test_id(s, 41)
    kept = H.hr(s, '#kdRe')
    tick(s)
    one = (kept, H.hr(s, '#kd'), H.hr(s, '#pat'), len(s.watch[CANCEL]), len(s.watch[DOWN]))
    tick(s, 30)
    H.test_id(s, 39)                                                          # 39 는 넉다운 중에는 듣지 않는다
    tick(s)
    two = H.hr(s, '#kd')
    H.test_id(s, 41)
    tick(s)
    ck('test 41: the forced knockdown (the refusal is left as it is; 39 does nothing while she lies, 41 starts the lying time again)',
       one == (100, SK['down'], 0, 1, 1) and two == SK['down'] - 31 and H.hr(s, '#kd') == LIE and clip(s) == 'down', (one, two, H.hr(s, '#kd'), clip(s)))
    s = fresh(2)
    H.start_pattern(s, S.TID['q'])
    tick(s, 8)
    H.test_id(s, 41)
    tick(s)
    inv = (H.hr(s, '#pat'), H.hr(s, '#skd') or 0)
    s = fresh(1)
    H.test_id(s, 19)
    tick(s, 40)
    H.test_id(s, 41)
    tick(s, 2)
    ck('test 41 on an invulnerable tick or in the groggy: nothing', inv == (S.TID['q'], 0) and H.bal(s, 'grgT') == 58 and not H.hr(s, '#kd') and not H.hr(s, '#skd'),
       (inv, H.bal(s, 'grgT'), H.hr(s, '#kd')))
    help_ = (Path(DP) / 'data/rlk/function/boss/scarlet/test/help.mcfunction').read_text(encoding='utf-8')
    ck('the test help lists them', all(f'{{id:{i}}}' in help_ for i in (39, 40, 41)))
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
OWN = ['mboss/opts_reset', 'mboss/hurt'] + [f'mboss/hz/{f.stem}' for f in sorted((PACK / 'data/rlk/function/mboss/hz').glob('*.mcfunction'))]   # 이 꾸러미의 것으로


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


# ---------------------------------------------------------------------------------------------- 강제 넉다운(버스트 스킬)
def pose(s):
    """(#kd, 클립, 그 클립의 틱)"""
    return H.hr(s, '#kd') or 0, clip(s), esc(s, 'hrRigT')


def keys_of(ph):
    return api.P1 if ph == 1 else api.P1 + tuple(k for k in api.P2 if k not in ('a8', 'a13'))


def sec_force():
    for ph in (1, 2):
        logs = {}
        for down in (1, 2):
            s = fresh(ph)
            skill(s, down=down)
            logs[down] = []
            for _ in range(SK['down'] + 20):
                tick(s)
                logs[down].append((*pose(s), H.hr(s, '#rec'), H.hr(s, '#kdRe')))
        ck(f'P{ph}: from a stand the forced knockdown is the normal one, tick for tick', logs[1] == logs[2] and logs[2][0][:3] == (SK['down'], 'kd_fly', 0),
           [(i, a, b) for i, (a, b) in enumerate(zip(logs[1], logs[2])) if a != b][:3])
        # 일어선 뒤의 240틱: 보통은 끊기만, 강제는 넘어진다. 그 뒤의 거절은 평소처럼 다시 센다
        s, _ = fall(ph)
        tick(s, SK['down'] + 1)
        got, end = {}, {}
        for after in (1, 60, SK['refuse'] - 2):
            for down in (1, 2):
                here = save(s)
                tick(s, after)
                H.call_sc(s, 'core/start/a3')
                c0, d0 = len(s.watch[CANCEL]), len(s.watch[DOWN])
                hit = skill(s, down=down)
                tick(s)
                got[after + 1, down] = (hit[0], *pose(s)[:2], H.hr(s, '#pat') or 0, len(s.watch[CANCEL]) - c0, len(s.watch[DOWN]) - d0)
                if down == 2:
                    tick(s, SK['down'])
                    end[after + 1] = (H.hr(s, '#kd'), H.hr(s, '#kdRe'), H.hr(s, '#rec'))
                    H.call_sc(s, 'core/start/a3')
                    skill(s, down=1)
                    tick(s)
                    end[after + 1] += (clip(s),)
                load(s, here)
        ck(f'P{ph}: while a normal knockdown is refused ({SK["refuse"]} t after she stood up) it only cuts, the forced one throws her down and cuts',
           all(v == ((True, SK['down'], 'kd_fly', 0, 1, 1) if d == 2 else (True, 0, 'flinch', 0, 1, 0)) for (_a, d), v in got.items()), got)
        ck(f'P{ph}: ... and the refusal starts again when she stands up from it (a normal knockdown hit then only cuts)',
           set(end.values()) == {(0, SK['refuse'], api.GROGGY_RECOVER, 'flinch')}, end)
    # 넉다운 중의 강제 넉다운. ref[i] = 넘어진 뒤 i + 1 틱의 모습
    s, _ = fall(1)
    ref = []
    for _ in range(SK['down']):
        tick(s)
        ref.append(pose(s))

    def second(at, down=2):
        """넘어진 뒤 at 틱에 한 번 더 맞았을 때의 그 뒤 (모습들, fx/down 의 수, 들어갔는가)"""
        s, _ = fall(1)
        tick(s, at)
        hit = skill(s, down=down)
        log = []
        for _ in range(SK['down'] + 5):
            tick(s)
            if not H.hr(s, '#kd'):
                break
            log.append(pose(s))
        return log, len(s.watch[DOWN]), hit
    ats = (1, 5, 12, FLY - 1, FLY)
    got = {at: second(at) for at in ats}
    ck('a second forced hit while she is falling: damage only', all(log == ref[at:] and n == 1 and h[0] and h[1] > 0 for at, (log, n, h) in got.items()),
       {at: (log[:2], n, h) for at, (log, n, h) in got.items() if log != ref[at:]})
    ats = (FLY + 1, 44, 73, 74, 75, 79)                                              # 마지막 둘 = 일어나는 클립의 0 · 4틱: 등이 아직 바닥에 있다
    got = {at: second(at) for at in ats}
    ck(f'... while she lies (to the kip-up\'s tick 4): the lying time starts again ({SK["down"] - FLY - KIP} t more), no second fall',
       all(log == ref[FLY:] and n == 1 and h[0] and h[1] > 0 for log, n, h in got.values()), {at: (log[:2], n, h) for at, (log, n, h) in got.items() if log != ref[FLY:]})
    ats = (80, 86, 94)
    got = {at: second(at) for at in ats}
    ck('... while she kips up: she falls again', all(log == ref and n == 2 and h[0] for log, n, h in got.values()), {at: (log[:2], n) for at, (log, n, h) in got.items() if log != ref})
    got = {(at, cut): second(at, down) for at in (5, 30, 76, 86) for cut, down in (('normal', 1), ('cut', 0))}
    ck('a normal knockdown hit or a cutting hit during the knockdown: damage only, at any tick', all(log == ref[at:] and n == 1 and h[0] and h[1] > 0 for (at, _c), (log, n, h) in got.items()),
       {k: (log[:2], n, h) for k, (log, n, h) in got.items() if log != ref[k[0]:]})
    # 누운 시간은 끝없이 늘지 않는다
    got = {}
    for how, when in (('every tick', range(21, 69)), ('the last tick', (21,))):
        s, _ = fall(1)
        n = land = 0
        while clip(s) != 'kipup' and n < 600:
            if (H.hr(s, '#kd') or 0) in when:
                land += skill(s, down=2)[0]
            tick(s)
            n += 1
        got[how] = (n - 1, land)
    most = FLY + (SK['down'] - FLY - KIP) * (1 + SK['again'])
    ck(f'forced hits on a lying boss lengthen it at most {SK["again"]} times: she kips up after {most} t at the latest, every hit still does its damage',
       got['the last tick'] == (most, 1 + SK['again']) and got['every tick'][0] == SK['down'] - KIP + SK['again'] and got['every tick'][1] == got['every tick'][0] - FLY, (got, most))
    # 한 틱에 둘: 센 쪽이 남는다
    got = {}
    for pair in ((2, 1), (1, 2), (2, 0), (0, 2), (1, 0), (0, 1)):
        s = fresh(1)
        s.setsc('#kdRe', 'hr', 100)
        for d in pair:
            skill(s, down=d)
        tick(s)
        got[pair] = pose(s)[:2]
    ck('two hits in one tick: the stronger request counts', got == {p: ((SK['down'], 'kd_fly') if 2 in p else (0, 'flinch')) for p in got}, got)
    # 그 밖의 거절은 그대로: 바닥 예약 · 누운 사이의 바닥 · 그로기 · 장면
    for ph in (1, 2):
        s = fresh(ph)
        H.start_pattern(s, S.TID['a3'])
        tick(s, 10)
        s.setsc('#fl', 'hr', ph)
        skill(s, down=2)
        tick(s)
        ck(f'P{ph}, a floor step reserved: the forced knockdown only cuts and staggers', (pose(s)[:2], H.hr(s, '#pat'), len(s.watch[DOWN]), len(s.watch[CANCEL])) ==
           ((0, 'flinch'), 0, 0, 1), pose(s))
        s = fresh(ph)
        H.test_id(s, 19)
        tick(s, 40)
        g0 = H.bal(s, 'grgT')
        hit = skill(s, down=2)
        tick(s)
        g = (hit[0], H.bal(s, 'grgT') - g0, clip(s), H.hr(s, '#kd') or 0, H.hr(s, '#skd') or 0)
        H.until_h1(s, lambda s: not H.bal(s, 'grgT'), 100, each=H.heal)
        tick(s)
        ck(f'P{ph}, while groggy: damage only, and no late knockdown after it', g == (True, -1, 'down', 0, 0) and clip(s) not in ('flinch', 'grog_in', 'kd_fly') and not s.watch[DOWN], (g, clip(s)))
    s, _ = fall(1)
    tick(s, 30)
    H.hold(s, False)
    s.setsc('#mbFloor', 'mb', (esc(s, 'mhpC') or 0) - 1)
    A.strike(s, H.body_of(s), 5000)
    t1 = s.t
    for i in range(1, 60):
        if i in (1, 3, 10, 18):                                                 # 일어나는 동안에도 맞는다
            skill(s, down=2)
        tick(s)
        if H.hr(s, '#ph') == PH['cs1']:
            break
    ck('a floor reached while she lies: forced hits do not hold her down, CS1 starts', H.hr(s, '#ph') == PH['cs1'] and s.t - t1 <= KIP + api.GROGGY_RECOVER + 2
       and not H.hr(s, '#kd') and len(s.watch[DOWN]) == 1, (H.hr(s, '#ph'), s.t - t1, pose(s)))
    for tid, name in ((20, 'CS1'), (21, 'G1'), (24, 'the repel'), (26, 'the lead-in')):
        s = fresh(2 if tid == 26 else 1)
        H.test_id(s, tid)
        tick(s, 30)
        r = tuple(H.hr(s, x) for x in ('#pat', '#sqn', '#ph'))
        hit = skill(s, down=2)
        tick(s)
        ck(f'{name}: a forced knockdown does nothing', hit == (False, 0) and tuple(H.hr(s, x) for x in ('#pat', '#sqn', '#ph')) == r
           and not any(H.hr(s, x) for x in ('#kd', '#skc', '#skd')), (hit, r))
    # 강제 넉다운 뒤에도 싸움은 이어진다
    for ph in (1, 2):
        s = fresh(ph, lock=False)
        skill(s, down=2)
        ok = H.until_h1(s, lambda s: (H.hr(s, '#pat') or 0) > 0, SK['down'] + 200, each=H.heal)
        ck(f'P{ph}: after a forced knockdown she fights on', ok and s.watch[DOWN] and not H.hr(s, '#kd'), H.hr(s, '#rec'))


# ---------------------------------------------------------------------------------------------- 균형 두 칸 + 강제 넉다운
def pips(s, n):
    s.setsc(('e', H.body_of(s).id), 'bal', n)


def after_burst(s, n0, d0, c0, g0):
    """버스트 타격 바로 뒤부터 그로기가 끝날 때까지를 본다: 어긋난 것들."""
    bad, t0, lag, last = [], s.t, 0 if g0 else None, None
    for i in range(1, 140):
        tick(s)
        g, kd = H.bal(s, 'grgT') or 0, H.hr(s, '#kd') or 0
        if g and kd:
            bad.append((i, 'both', g, kd))
        if g and lag is None:
            lag = i
        if H.hr(s, '#pat'):
            bad.append((i, 'pattern'))
        if lag is not None and not g:
            break
        if lag is None and i > SK['fall'] + 2:
            bad.append((i, 'no groggy'))
            break
        cur = (clip(s), esc(s, 'hrRigT'))
        if last and cur[0] == last[0] and cur[1] != last[1] + 1 and cur[0] != 'down' and cur != ('kd_fly', FLY + 1):      # (그 틱부터는 마지막 자세로 멈춰 있다)
            bad.append((i, 'jump', last, cur))
        last = cur
    left = [x for x in ('#kd', '#skc', '#skd', '#skf') if H.hr(s, x)]
    if left or 'rlk_bal_pend' in H.body_of(s).tags or abs(H.body_of(s).pos[1] - api.CY) > 0.05:
        bad.append(('left', left, H.body_of(s).pos[1] - api.CY))
    seq = [c for _t, c in plays(s, n0) if c in ('kd_fly', 'grog_in', 'down', 'kipup', 'flinch')]
    return bad, lag, s.t - t0, seq, len(s.watch[DOWN]) - d0, len(s.watch[CANCEL]) - c0


def sec_bal2():
    for ph in (1, 2):
        got = {}
        for have in (3, 2, 1):
            for first in ('apply', 'bal'):
                s = fresh(ph)
                H.start_pattern(s, S.TID['a3'])
                tick(s, 12)
                pips(s, have)
                n0, d0, c0 = len(s.rigl), len(s.watch[DOWN]), len(s.watch[CANCEL])
                hit = burst(s, first=first)
                g0 = H.bal(s, 'grgT') or 0
                if have == 3:
                    tick(s)
                    got[have, first] = (hit[0], H.bal(s), g0, pose(s), H.hr(s, '#pat') or 0, len(s.watch[DOWN]) - d0, len(s.watch[CANCEL]) - c0,
                                        'rlk_bal_pend' in H.body_of(s).tags)
                else:
                    got[have, first] = (hit[0], g0, *after_burst(s, n0, d0, c0, g0)[0:5])
        ck(f'P{ph}: 2 pips and a forced knockdown in one blow, 3 pips before it: 1 left, she is knocked down (either order within the tick)',
           all(got[3, f] == (True, 1, 0, (SK['down'], 'kd_fly', 0), 0, 1, 1, False) for f in ('apply', 'bal')), {k: v for k, v in got.items() if k[0] == 3})
        thrown = (True, 100 - GIN + FLY, [], 0, 100 - GIN + FLY, ['kd_fly', 'down', 'kipup'], 0)       # 무너뜨린 타가 먼저 들어갔을 때: 그 타에 날아간다
        there = (True, 100, [], 0, 100, ['grog_in', 'down', 'kipup'], 0)                               # 균형이 먼저 깨졌으면(게임에는 없는 순서) 그 자리에서
        ck(f'P{ph}: 2 or 1 before it: the balance breaks, the groggy lies as long as always, the knockdown is dropped (the blow first: she is thrown)',
           all(v == (thrown if k[1] == 'apply' else there) for k, v in got.items() if k[0] != 3), {k: v for k, v in got.items() if k[0] != 3})
    # 그 틱에는 그로기를 시작할 수 없을 때: 그 타로 넘어지고, 되는 첫 틱에 같은 자세에서 그로기가 이어받는다
    def air(s):
        H.start_pattern(s, S.TID['a4'])
        H.until_h1(s, lambda s: H.body_of(s).pos[1] > api.CY + 1.5, 60, each=H.heal)

    def gliding(s):
        air(s)
        skill(s)
        tick(s, 2)

    def rising(at):
        def f(s):
            skill(s, down=1)
            tick(s, at)
        return f
    for name, setup, dist, want, kip in (('in the air', air, 9.0, (1, 1), 0), ('while she glides down after a cut', gliding, 9.0, (1, 0), 0),
                                         ('while she kips up', rising(86), 3.0, (1, 0), 0), ('in the first ticks of the kip-up', rising(76), 3.0, (0, 0), 1)):
        got = {}
        for ph in (1, 2):
            for first in ('apply', 'bal'):
                s = fresh(ph, dist=dist)
                setup(s)
                pips(s, 2)
                n0, d0, c0 = len(s.rigl), len(s.watch[DOWN]), len(s.watch[CANCEL])
                burst(s, first=first)
                pend = 'rlk_bal_pend' in H.body_of(s).tags
                bad, lag, n, seq, down, cut = after_burst(s, n0, d0, c0, 0)
                got[ph, first] = (pend, bad, lag is not None and 1 <= lag <= SK['fall'] + 2, 100 <= n <= 117, seq, (down, cut))
        seq = ['down', 'kipup'] if kip else ['kd_fly', 'down', 'kipup']
        seqs = (seq, ['down', *seq]) if kip else (seq,)
        ck(f'... a break {name}: she goes down with the blow, the groggy takes over from that pose within {SK["fall"] + 2} t (one fall, about 100 t in all)',
           all(v[0] and not v[1] and v[2] and v[3] and v[4] in seqs and v[5] == want for v in got.values()), got)
    # 누워 있을 때 깨지면 그 자세에서 바로
    got = {}
    for first in ('apply', 'bal'):
        s, n0 = fall(1)
        tick(s, 40)
        kd = H.hr(s, '#kd')
        pips(s, 2)
        burst(s, first=first)
        g0 = H.bal(s, 'grgT')
        got[first] = (g0 == kd + LOOP * (1 if kd > LOOP else 2), *after_burst(s, n0, 1, 0, g0)[:2], [c for _t, c in plays(s, n0) if c in ('kd_fly', 'grog_in')])
    ck('... while she lies: the groggy at once, from the same pose; the lying time does not start again', set(map(str, got.values())) == {str((True, [], 0, ['kd_fly']))}, got)
    # 이미 기다리는 균형(rlk_bal_pend)이 있을 때의 버스트
    s = fresh(1, dist=9.0)
    air(s)
    skill(s)
    brk(s)
    n0, d0 = len(s.rigl), len(s.watch[DOWN])
    tick(s)
    r = (H.bal(s, 'grgT') or 0, clip(s))
    burst(s)
    bad, lag, n, seq, down, cut = after_burst(s, n0, d0, 0, 0)
    ck('a break already pending, then the forced knockdown a tick later: she falls, then the groggy', r == (0, 'flinch') and not bad and lag <= SK['fall'] + 2 and seq ==
       ['flinch', 'kd_fly', 'down', 'kipup'] and down == 1, (r, bad, lag, seq, down))
    # 그 타가 체력 바닥에도 닿는다
    for ph, nxt in ((1, 'cs1'), (2, 'lead')):
        got = {}
        for have in (3, 2):
            for up in (False, True):
                s = fresh(ph, dist=9.0 if up else 3.0)
                H.start_pattern(s, S.TID['a4' if up else 'a3'])
                tick(s, 12)
                if up:
                    H.until_h1(s, lambda s: H.body_of(s).pos[1] > api.CY + 1.5, 60, each=H.heal)
                H.hold(s, False)
                pips(s, have)
                s.setsc('#mbFloor', 'mb', (esc(s, 'mhpC') or 0) - 1)
                n0, d0, t0 = len(s.rigl), len(s.watch[DOWN]), s.t
                burst(s, dmg=500)
                g0 = H.bal(s, 'grgT') or 0
                kds = set()
                while H.hr(s, '#ph') == (PH['p1'] if ph == 1 else PH['p2']) and s.t - t0 < 200:
                    tick(s)
                    kds.add(H.hr(s, '#kd') or 0)
                tick(s, 3)
                got[have, up] = (H.hr(s, '#ph') == PH[nxt], g0, kds == {0}, [c for t, c in plays(s, n0) if c in ('kd_fly', 'grog_in', 'down', 'kipup', 'flinch')], len(s.watch[DOWN]) - d0,
                                 s.t - t0 - 3, H.bal(s), H.bal(s, 'grgT') or 0, 'rlk_bal_pend' in H.body_of(s).tags,
                                 [x for x in ('#kd', '#skc', '#skd', '#fl') if H.hr(s, x)])
        stag = (True, 0, True, ['flinch'], 0)
        brk_ = (True, 100 - GIN + FLY, True, ['kd_fly', 'kipup'], 0)
        ck(f'P{ph}: the blow also reaches the HP floor: no knockdown; the {nxt} scene follows the stagger (within {SK["rec"] + 1} t), or the fall and the kip-up of the groggy '
           f'(within {FLY + KIP + api.GROGGY_RECOVER + 2} t)',
           all(got[k][:5] == stag and got[k][5] <= SK['rec'] + 1 for k in ((3, False), (3, True), (2, True))) and got[2, False][:5] == brk_
           and got[2, False][5] <= FLY + KIP + api.GROGGY_RECOVER + 2 and all(v[7:] == (0, False, []) for v in got.values()), got)


def sec_balx():
    """모든 패턴의 모든 틱에서: 2칸 남은 균형 + 강제 넉다운. 한 틱 안의 순서는 틱마다 바꿔 가며."""
    for ph in (1, 2):
        bad, n, pend, late = [], 0, 0, set()
        for key in keys_of(ph):
            s = fresh(ph, dist=DIST.get(key, 3.0))
            tick(s, 2)
            tids = {S.TID[key]} | ({S.TID['rings']} if key == 'ult' else set())
            H.start_pattern(s, S.TID[key])
            m = 0
            while (H.hr(s, '#pat') or 0) in tids and m < 300:
                at, b = (KEY[H.hr(s, '#pat')], H.hr(s, '#pt') or 0), H.body_of(s)
                here = save(s)
                tick(s)
                after = save(s)
                load(s, here)
                m += 1
                if 'rlk_mb_inv' not in b.tags:
                    n += 1
                    pips(s, 2)
                    n0, d0 = len(s.rigl), len(s.watch[DOWN])
                    burst(s, first=('apply', 'bal')[m % 2])
                    g0 = H.bal(s, 'grgT') or 0
                    if not g0:
                        pend += 1
                        late.add(at[0])
                        if 'rlk_bal_pend' not in b.tags:
                            bad.append((*at, 'no pend'))
                    for i in range(1, SK['fall'] + 3 if not g0 else 3):
                        tick(s)
                        if H.bal(s, 'grgT'):
                            break
                    seq = [c for _t, c in plays(s, n0) if c in ('kd_fly', 'grog_in', 'down', 'kipup', 'flinch')]
                    thrown = not g0 or m % 2 == 0
                    if not H.bal(s, 'grgT') or H.hr(s, '#kd') or H.hr(s, '#skd') or H.hr(s, '#pat') or seq != ['kd_fly' if thrown else 'grog_in'] or len(s.watch[DOWN]) - d0 != (0 if g0 else 1) \
                            or not (109 if thrown else 95) <= H.bal(s, 'grgT') <= (114 if thrown else 100):
                        bad.append((*at, g0, H.bal(s, 'grgT'), H.hr(s, '#kd'), seq, len(s.watch[DOWN]) - d0))
                load(s, after)
        ck(f'P{ph}: on each of the {n} ticks of her patterns ({pend} of them cannot start a groggy at once: {", ".join(sorted(late))}) the break wins', n > 300 and not bad, bad[:5])


# ---------------------------------------------------------------------------------------------- 플레이어의 무적(#inv sk)
def own(s, *fs):
    """이 꾸러미의 함수를 얹는다(합친 나무의 mboss/** 는 roguelike/ 의 것이다). 끝이 '/' 면 그 폴더 전부."""
    root = PACK / 'data/rlk/function'
    for f in fs:
        for p in sorted((root / f).glob('*.mcfunction')) if f.endswith('/') else [root / f'{f}.mcfunction']:
            s.cache['rlk:' + str(p.relative_to(root))[:-11]] = p.read_text(encoding='utf-8').split('\n')
    return s


PUSH = ('mboss/pl_dot', 'mboss/pl_dot2', 'mboss/pl_dot_end', 'mboss/pull/', 'mboss/push/', 'player/shift/')


def sec_inv():
    def hp(s):
        return s.sc(('e', s.player().id), 'curHealth')
    got = {}
    for inv in (0, 1):
        s = own(fresh(1), *PUSH)
        s.setsc('#inv', 'sk', inv)
        H.heal(s)
        h0 = hp(s)
        for k, v in (('#mbDotPct', 100), ('#mbDotEl', 0), ('#mbDotLethal', 1)):
            s.setsc(k, 'mb', v)
        s.call('rlk:mboss/pl_dot', H.bctx(s))
        b = H.body_of(s)
        H.place_player(s, b.pos[0] + 2.0, b.pos[2])
        s.call('rlk:mboss/push/ring', H.bctx(s), {'r': 40, 'to': 50, 'kb': 3})
        got[inv] = ((h0 - hp(s)) > 0, s.sc('#mbDotDmg', 'mb') > 0, sum('rlk_mb_pullpt' in e.tags for e in s.ents if e.alive))
    ck('#inv sk 1: mboss/pl_dot takes no health and the push ring does not move the player (0: both do)', got == {0: (True, True, 1), 1: (False, False, 0)}, got)
    # 옛 보스들이 쓰던 몸 밀치기(mboss/push/capsule)는 12-24 에서 지웠다. 되살리면 무적(#inv sk 1)인 플레이어를 밀지 않는지 다시 볼 것
    left = [f.name for f in (PACK / 'data/rlk/function/mboss').rglob('*.mcfunction') if 'push/capsule' in f.read_text(encoding='utf-8') or '#mbPushOn' in f.read_text(encoding='utf-8')]
    ck('... and nothing in the pack asks for the old body push of the framework (mboss/push/capsule)', not left, left[:4])
    # 연참 1 의 실패(판정 없는 60 % 피해 · 밀기 · 넘어뜨리기)와 연참 2 의 실패(즉사)
    got = {}
    for inv in (0, 1):
        s = own(fresh(1), *PUSH)
        H.test_id(s, 23)
        lost, pulls = 0, 0
        for _ in range(api.FAIL60_P2_T + 40):
            s.setsc('#inv', 'sk', inv)
            H.heal(s)
            h0 = hp(s)
            H.world_h1(s)
            lost += h0 - hp(s) if not s.judged or s.judged[-1]['t'] != s.t else 0
            pulls += any('rlk_mb_pullpt' in e.tags for e in s.ents if e.alive)
        got[inv] = (lost > 0, pulls > 0, len(s.watch[FORCE]), H.hr(s, '#ph') == PH['p2'])
    ck('G1 fail with #inv sk 1: no damage, no push, no knockdown; the fight goes on in P2 as after any fail', got == {0: (True, True, 1, True), 1: (False, False, 0, True)}, got)
    got = {}
    for inv in (0, 1):
        s = fresh(2)
        s.revive = 0
        H.test_id(s, 29)
        s.setsc('#inv', 'sk', inv)
        again = False
        for _ in range(520):
            s.setsc('#inv', 'sk', inv)
            if s.deaths:
                break
            H.world_h1(s)
            if (H.hr(s, '#rvw') or 0) >= 1:
                again = True
                break
        ok = again and H.until_h1(s, lambda s: H.hr(s, '#pat') == S.TID['a13'], 600)
        got[inv] = (len(s.deaths), again, bool(ok))
    ck('G2 fail with #inv sk 1: no death; the gauntlet is set up again as after a revive', got == {0: (1, False, False), 1: (0, True, True)}, got)


# ---------------------------------------------------------------------------------------------- 몸이 5칸 위에(라이징 브레이크)
VOID = ['scoreboard players set @s mbHzHit 1', 'scoreboard players set #hzHit mb 1']      # mboss/hz/hurt 대신: 닿았으나 아무 일도 없다


def flight(ph, key, y, dist, strafe, seed=7, void=False):
    """패턴 하나 동안의 그녀의 자리와 판정, 플레이어에게 닿은 틱."""
    s = fresh(ph, seed=seed, dist=dist)
    if void:
        s.cache['rlk:mboss/hz/hurt'] = VOID
    p = s.player()
    H.place_player(s, p.pos[0], p.pos[2], api.CY + y)
    H.start_pattern(s, S.TID[key])
    tids = {S.TID[key]} | ({S.TID['rings']} if key == 'ult' else set())
    path, z0, j0 = [], len(s.hzr), len(s.judged)
    while (H.hr(s, '#pat') or 0) in tids and len(path) < 260:
        p = s.player()
        if strafe:
            H.place_player(s, p.pos[0] + strafe, p.pos[2], api.CY + y)
        tick(s)
        b = H.body_of(s)
        path.append((H.hr(s, '#pat'), H.hr(s, '#pt'), *(round(v, 3) for v in b.pos), round(b.rot[0] % 360, 1)))
    hz = [(h['pat'], h['pt'], h['kind'], h['r'], tuple(round(v, 2) for v in h['pos']), round(h['yaw'] % 360, 1)) for h in s.hzr[z0:]]
    return path, hz, [j['pt'] for j in s.judged[j0:]], s.player().pos[1] - api.CY


def sec_air():
    for ph in (1, 2):
        bad, land, far = {}, 0, ('mx', 'q', 'hcut', 'a9', 'tri')
        for key in keys_of(ph):
            for dist, strafe in ((DIST.get(key, 3.0), 0.0), (6.0 if key not in far else 5.0, 0.2)):
                # q 는 첫 타(붙잡기)가 닿아야 뒤가 이어진다: 5칸 위에서는 닿지 않으므로 바닥에서 빗나간 것과 견준다
                lo, hi = flight(ph, key, 0.0, dist, strafe, void=key == 'q'), flight(ph, key, 5.0, dist, strafe)
                land += len(lo[2])
                if lo[:2] != hi[:2]:
                    i = next((i for i, (a, b) in enumerate(zip(lo[0], hi[0])) if a != b), None)
                    bad[key, dist, strafe] = (i, lo[0][i] if i is not None else len(lo[0]), hi[0][i] if i is not None else len(hi[0]))
                if hi[2] or abs(hi[3] - 5.0) > 0.01:
                    bad[key, dist, strafe, 'hit'] = hi[2:]
        ck(f'P{ph}: the player 5 b up: every pattern moves and aims as at a player standing below him, and none of its hits reaches him ({land} do on the floor)',
           not bad and land > 15, dict(list(bad.items())[:4]))
    # 판정이 닿는 높이: 모양마다
    got = {}
    for ph, key, at, dist, name in ((1, 'a1', 14, 3.0, 'sector'), (1, 'a10', 22, 6.0, 'disc'), (2, 'kcut', 22, 5.0, 'line'), (1, 'ult', 46, 2.4, 'full')):
        for y in (0.0, 3.4, 3.6):
            got[name, y] = at in flight(ph, key, y, dist, 0.0)[2]
    ck('her hits reach a body up to 3.5 b above the floor, whatever their shape, the cuts over the whole arena too', got == {(k, y): y < 3.5 for k, y in got}, got)
    # 연참: 베기는 닿지 않고, 끝의 판정(60 % 피해와 넘어뜨리기 · 즉사)만 높이를 가리지 않는다
    got = {}
    for tid, ph, key in ((21, 1, 'a8'), (27, 2, 'a13')):
        for y in (0.0, 5.0):
            s = fresh(ph, dist=5.0)
            s.revive = 0
            H.test_id(s, tid)
            (x, _y, z), j0 = s.player().pos, len(s.judged)
            for i in range(420):
                H.place_player(s, x, z, api.CY + y)
                tick(s)
                if i > 10 and H.hr(s, '#pat') != S.TID[key]:
                    break
            got[key, y] = (len(s.judged) - j0 > 5, len(s.judged) > j0, len(s.watch[FORCE]) + len(s.deaths))
    ck('the gauntlets: none of their cuts reaches a body 5 b up, the judgement at the end does (nothing was parried)',
       got == {(k, y): (not y, not y, 1) for k, y in got}, got)
    # 시험의 멈춤 없이: 그녀의 선택도 같다(타격은 빼고 본다: 들어간 타격은 게이지를 채운다)
    for ph in (1, 2):
        logs = []
        for y in (0.0, 5.0):
            s = fresh(ph, seed=21, lock=False, dist=9.0)
            s.cache['rlk:mboss/hz/hurt'] = VOID
            log = []
            for i in range(420):
                a = H.math.radians(i * 1.5)
                H.place_player(s, H.CX + 0.5 + 7.0 * H.math.sin(a), H.CZ + 0.5 + 7.0 * H.math.cos(a), api.CY + y)
                tick(s)
                b = H.body_of(s)
                log.append((H.hr(s, '#pat'), H.hr(s, '#pt'), H.hr(s, '#ai_mv'), clip(s), *(round(v, 3) for v in b.pos), round(b.rot[0] % 360, 1)))
            logs.append(log)
        i = next((i for i, (a, b) in enumerate(zip(*logs)) if a != b), None)
        n = len({(a[0]) for a in logs[0] if a[0]})
        ck(f'P{ph}: 420 t of the free fight round a circle: the same choices, steps and looks with the player 5 b up ({n} patterns)', i is None and n >= 3,
           i is not None and (i, logs[0][i], logs[1][i]))
    # 그가 떨어질 자리: 미끄러져 와도 1.6칸 앞에서 선다(core/guard)
    got = {}
    for key, ph in (('hcut', 1), ('kcut', 2), ('a9', 1), ('blue', 2)):
        near = {}
        for y in (0.0, 5.0):
            s = fresh(ph, dist=DIST[key])
            p = s.player()
            x, z, best = p.pos[0], p.pos[2], 99.0
            H.start_pattern(s, S.TID[key])
            while H.hr(s, '#pat') == S.TID[key]:
                b0 = H.body_of(s).pos[:]
                H.place_player(s, x, z, api.CY + y)
                tick(s)
                b1 = H.body_of(s).pos
                if (b0[0], b0[2]) != (b1[0], b1[2]):
                    best = min(best, H.math.dist((b1[0], b1[2]), (x, z)))
            near[y] = round(best, 2)
        got[key] = near
    ck('her glides and dashes stop 1.6 b off the spot below him, as off a standing player', all(v[0.0] == v[5.0] >= 1.5 for v in got.values()), got)


# ---------------------------------------------------------------------------------------------- 템페스트의 연타
STORM = tuple(range(0, 28, 3))                             # 첫 타부터 센 틱. 마지막 강제 넉다운은 36
LAST = STORM[-1] + 9


def storm(s, each=None, last=2):
    """템페스트의 타격 열한 번: 틱마다 (들어갔는가 | None, #pat, #pt, 클립, 그 클립의 틱, 만든 판정의 수)"""
    log = []
    s.setsc('#id', 'sk', SK['string_id'])                                     # 클립을 이어 두는 것은 템페스트뿐이다(core/skc/more)
    for i in range(LAST + 1):
        if each:
            each(s, i)
        hit = skill(s, down=last if i == LAST else 0)[0] if i in STORM + (LAST,) else None
        z0 = len(s.hzr)
        tick(s)
        log.append((hit, H.hr(s, '#pat') or 0, H.hr(s, '#pt') or 0, clip(s), esc(s, 'hrRigT'), len(s.hzr) - z0))
    s.setsc('#id', 'sk', 0)
    return log


def storm_bad(s, log, want_hits=11):
    """모두 들어간 연타에서 어긋난 것"""
    n, bad = api.CLIPS['flinch'][0], []
    for i, (hit, pat, _pt, c, ct, hz) in enumerate(log):
        since = i - max(t for t in STORM[::2] if t <= i)                          # 두 타에 한 번 젖혀졌다가 돌아온다(core/skc/more)
        if pat or hz:
            bad.append((i, 'pattern', pat, hz))
        if hit is False:
            bad.append((i, 'refused'))
        if i < LAST and since < n and (c, ct) != ('flinch', since):
            bad.append((i, c, ct))
        if i < LAST and since >= n and c not in ('idle', 'idle2'):
            bad.append((i, c))
    if sum(1 for x in log if x[0]) != want_hits:
        bad.append(('hits', sum(1 for x in log if x[0])))
    if log[-1][3:5] != ('kd_fly', 0) or H.hr(s, '#kd') != SK['down']:
        bad.append(('no knockdown', log[-1], H.hr(s, '#kd')))
    return bad


def sec_train():
    # 아무 때나: 도는 싸움을 임의의 틱에 멈추고 연타를 시작한다
    for ph in (1, 2):
        bad, runs, seen, waits = {}, 0, set(), []
        for seed in range(1, 6):
            s = fresh(ph, seed=seed, lock=False, dist=4.0 + seed)
            rnd = random.Random(100 * ph + seed)
            for part in range(3):
                for i in range(rnd.randint(25, 75)):
                    p = s.player()
                    b = H.body_of(s)
                    a = H.math.atan2(p.pos[0] - b.pos[0], p.pos[2] - b.pos[2]) + 0.03
                    H.place_player(s, H.CX + 0.5 + 6 * H.math.sin(a), H.CZ + 0.5 + 6 * H.math.cos(a))
                    tick(s)
                H.until_h1(s, lambda s: 'rlk_mb_inv' not in H.body_of(s).tags and not H.hr(s, '#kd') and not H.bal(s, 'grgT'), 60, each=H.heal)
                pat = H.hr(s, '#pat') or 0
                seen.add(KEY.get(pat, 'rest'))
                pips(s, 3)
                c0, d0 = len(s.watch[CANCEL]), len(s.watch[DOWN])
                was = 'rlk_mb_inv' in H.body_of(s).tags
                log = storm(s)
                runs += 1
                b = storm_bad(s, log)
                if len(s.watch[CANCEL]) - c0 != (pat > 0) or len(s.watch[DOWN]) - d0 != 1 or was:
                    b.append(('fx', len(s.watch[CANCEL]) - c0, len(s.watch[DOWN]) - d0))
                tick(s, SK['down'])                                               # 누웠다가 일어선다
                if pose(s)[0] or H.hr(s, '#rec') != api.GROGGY_RECOVER or H.hr(s, '#skc') or H.hr(s, '#skd'):
                    b.append(('end', pose(s), H.hr(s, '#rec')))
                t0 = s.t
                if not H.until_h1(s, lambda s: (H.hr(s, '#pat') or 0) > 0, 200, each=H.heal):
                    b.append('no pattern after it')
                waits.append(s.t - t0)
                if b:
                    bad[seed, part, KEY.get(pat, 0)] = b[:4]
        ck(f'P{ph}: the storm at {runs} moments of the free fight ({", ".join(sorted(seen))}): 10 cuts 3 t apart, no pattern and no hit of hers between them, '
           f'the flinch anew at every second one, thrown down by the last; on her feet {SK["down"]} t later, the next pattern after {min(waits)} - {max(waits)} t', not bad and runs == 15, bad)
    # 10번 뒤에 마지막 타가 닿지 않으면: 쉼 뒤에 싸운다
    s = fresh(1, lock=False)
    for i in range(LAST):
        if i in STORM:
            skill(s)
        tick(s)
    quiet = not H.hr(s, '#pat')
    n = 0
    while not H.hr(s, '#pat') and n < 100:
        tick(s)
        n += 1
    ck(f'without the last blow: nothing in the {LAST - STORM[-1]} t gap, the next pattern comes {SK["rec"]} t or more after the tenth cut', quiet and n + LAST - STORM[-1] >= SK['rec'] and n < 100, (quiet, n))
    # 무적인 패턴 위에: 무적인 틱의 타는 없던 것이고, 그 뒤의 첫 타가 끊는다
    for ph, key, dist in ((1, 'a6', 3.0), (2, 'a6', 3.0), (2, 'q', 10.0)):
        s = fresh(ph, dist=dist)
        H.start_pattern(s, S.TID[key])
        H.until_h1(s, lambda s: 'rlk_mb_inv' in H.body_of(s).tags, 30, each=H.heal)
        here = save(s)
        ref = []
        for _ in range(LAST + 1):
            inv = 'rlk_mb_inv' in H.body_of(s).tags
            tick(s)
            ref.append((inv, H.hr(s, '#pat') or 0, H.hr(s, '#pt') or 0))
        load(s, here)
        log = storm(s)
        first = next(i for i in STORM if not ref[i][0])                            # 무적이 끝난 뒤의 첫 타
        ok = all(log[i][0] is False for i in STORM if i < first) and all(log[i][1:3] == ref[i][1:] for i in range(first)) and first > 0
        rest = [x for x in log[first:]]
        ck(f'P{ph}, over {key} from its first invulnerable tick: {STORM.index(first)} hits do nothing and the pattern goes on, the next one cuts it, the last throws her down',
           ok and not any(x[1] or x[5] for x in rest) and all(x[0] is not False for x in rest) and log[-1][3:] == ('kd_fly', 0, 0) and H.hr(s, '#kd') == SK['down'],
           (first, log[:first + 1], ref[:first + 1], log[-1]))
    for tid, name in ((20, 'CS1'), (21, 'G1'), (24, 'the repel'), (27, 'G2')):
        logs = []
        for hits in (False, True):
            s = fresh(2 if tid == 27 else 1, seed=9)
            H.test_id(s, tid)
            tick(s, 20)
            if hits:
                logs.append([x[1:3] for x in storm(s)])
            else:
                logs.append([])
                for _ in range(LAST + 1):
                    tick(s)
                    logs[-1].append((H.hr(s, '#pat') or 0, H.hr(s, '#pt') or 0))
            logs[-1].append(tuple(H.hr(s, x) or 0 for x in ('#ph', '#sqn', '#gau', '#kd', '#skc', '#skd')))
        ck(f'{name}: the whole storm changes nothing', logs[0] == logs[1] and logs[1][-1][3:] == (0, 0, 0), [(a, b) for a, b in zip(*logs) if a != b][:3])
    # 체력 바닥(장면)이 k 번째 타에
    for ph, nxt in ((1, 'cs1'), (2, 'lead')):
        bad, wait = {}, []
        for k in (1, 4, 10, 11):
            s = fresh(ph, lock=False)
            H.until_h1(s, lambda s: 'rlk_mb_inv' not in H.body_of(s).tags, 60, each=H.heal)
            n = [0]
            fl = (PH['p1'], PH['p2'])[ph - 1]

            def each(s, i):
                if i in STORM + (LAST,):
                    n[0] += 1
                    if n[0] == k:
                        s.setsc('#mbFloor', 'mb', (esc(s, 'mhpC') or 0) - 1)
            log = storm(s, each)
            t0, r = s.t, []
            if any(x[1] for x in log) or H.hr(s, '#ph') != fl or H.hr(s, '#kd') or len(s.watch[DOWN]):
                r.append(('storm', H.hr(s, '#ph'), H.hr(s, '#kd'), [x[1] for x in log if x[1]]))
            if not H.until_h1(s, lambda s: H.hr(s, '#ph') == PH[nxt], 60, each=H.heal):
                r.append(('no scene', H.hr(s, '#ph')))
            wait.append(s.t - t0)
            tick(s, 2)
            left = [x for x in ('#kd', '#kda', '#skc', '#skd', '#sks', '#skf', '#pat', '#fl') if H.hr(s, x)]
            if left or clip(s) in ('flinch', 'grog_in', 'kd_fly'):
                r.append(('left', left, clip(s)))
            if r:
                bad[k] = r
        ck(f'P{ph}: the HP floor reached by the 1st, 4th, 10th or last hit: the storm plays out (the last hit staggers, no knockdown), the {nxt} scene starts {min(wait)} - {max(wait)} t after it',
           not bad and max(wait) <= SK['rec'] + 1, (bad, wait))
    # 죽음이 k 번째 타와 함께(합친 나무의 mboss/sp/reward 는 이 꾸러미에 없는 보상을 부른다)
    for ph in (1, 2):
        bad = {}
        for k in (2, 7, 10, 11):
            s = own(fresh(ph, lock=False), 'mboss/sp/reward')
            H.until_h1(s, lambda s: 'rlk_mb_inv' not in H.body_of(s).tags, 60, each=H.heal)
            n, dead = [0], [None]

            def each(s, i):
                if i in STORM + (LAST,):
                    n[0] += 1
                    if n[0] == k:
                        H.kill(s, s.player())
                        dead[0] = i
            log = storm(s, each)
            after = [x[0] for i, x in enumerate(log) if i >= dead[0] and x[0] is not None]
            left = [x for x in ('#kd', '#skc', '#skd', '#sks', '#skf') if H.hr(s, x)]
            r = []
            if any(after) or left or H.hr(s, '#ph') != PH['death'] or len(s.watch[DOWN]) or clip(s) in ('flinch', 'grog_in', 'kd_fly', 'down'):
                r.append((after, left, H.hr(s, '#ph'), clip(s)))
            if k == 7 and not H.until_h1(s, lambda s: H.body_of(s) is None, 1500):
                r.append('the ending does not end')
            if r:
                bad[k] = r
        ck(f'P{ph}: killed at the 2nd, 7th, 10th or last hit: the hits after it do nothing, the ending runs to its end', not bad, bad)
    # 연타 도중 균형이 깨진다(다른 길로): 남은 타는 그로기의 타격일 뿐이다
    for k in (4, 10):
        s = fresh(1, lock=False)
        g = []

        def each(s, i):
            if i == STORM[k - 1]:
                brk(s)
            g.append(H.bal(s, 'grgT') or 0)
        log = storm(s, each)
        i0 = STORM[k - 1]
        ck(f'the balance breaks before the {k}th hit: the groggy runs on to the last hit, no knockdown', g[i0] == 100 and H.bal(s, 'grgT') == 100 - (LAST + 1 - i0) and all(x[0] for x in log if x[0] is not None)
           and not H.hr(s, '#kd') and not s.watch[DOWN] and log[-1][3] == ('grog_in' if LAST + 1 - i0 <= GIN else 'down'), (g[i0:i0 + 3], H.bal(s, 'grgT'), log[-1]))


# ---------------------------------------------------------------------------------------------- 작은 적
def sec_mob():
    got = {}
    for down in (0, 1, 2):
        for lying in (0, 1):
            s = own(fresh(1), 'mob/sk_react')
            for f in ('mob/kd/start', 'mob/sk_cancel', 'mob/knock'):
                s.cache['rlk:' + f], s.watch['rlk:' + f] = [], []
            e = H.Ent('zombie', (H.CX + 3, api.CY, H.CZ + 3), (0, 0), ['rlk_mob'])
            s.ents.append(e)
            s.setsc(('e', e.id), 'kdT', lying * 30)
            s.setsc('#skDown', 'tmp', down)
            s.setsc('#kb', 'sk', 600)
            s.call('rlk:mob/sk_react', H.ctx(e))
            got[down, lying] = (len(s.watch['rlk:mob/kd/start']), len(s.watch['rlk:mob/knock']), s.sc(('e', e.id), 'stunT') or 0)
    want = {(d, y): ((0, 0, 0) if y else (1, 0, 0) if d else (0, 1, 8)) for d, y in got}
    ck('a small enemy: the forced knockdown is the knockdown (once; a lying one stays as it is), a cutting hit only knocks it back', got == want, got)


if __name__ == '__main__':
    for name, f in (('cut1', lambda: sec_cut(1)), ('cut2', lambda: sec_cut(2)), ('flow', sec_flow), ('kd', sec_kd), ('fly', sec_fly), ('flyx', sec_flyx), ('kdx', sec_kdx), ('misc', sec_misc),
                    ('strong', sec_strong), ('force', sec_force), ('bal2', sec_bal2), ('balx', sec_balx), ('inv', sec_inv), ('air', sec_air),
                    ('train', sec_train), ('mob', sec_mob)):
        if not ONLY or name in ONLY:
            f()
    n = sum(ok for _x, ok in P.R)
    print(f'test_skill_target: {n}/{len(P.R)} checks passed' + ('' if n == len(P.R) else f', FAILED: {len(P.R) - n}'))
    sys.exit(0 if n == len(P.R) else 1)
