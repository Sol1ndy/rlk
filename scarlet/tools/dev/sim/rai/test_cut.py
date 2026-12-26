"""test_cut.py <팩> [skill down groggy floor death leave abort reload uninstall next kill all]: 패턴이 끊기는 모든 길. 패턴마다 세 틱(첫 타 앞의 별 뒤 · 첫 타 바로 앞 · 마지막 타 앞의 쉬는 때)에 끊는다.
끊은 다음 틱에 판정이 없고, 40틱 뒤에 리그 말고는 rlk_rd_* 가 없고, 예약이 없고, 박자의 스위치(#btOn tmp)가 1 이고, 그 뒤로 60틱 동안 맞지 않고, 다음 싸움이 깨끗이 시작한다.
부분들은 서로 기대지 않는다. `skill:step,back` 처럼 패턴을 고를 수 있다."""
import json, lib
_a = [a.split(':') for a in lib.ARGS]; ONLY = {k for a in _a if len(a) > 1 for k in a[1].split(',')}; lib.ARGS = [a[0] for a in _a]
from lib import *  # noqa: F401,F403
PARTS = lib.parts(('skill', 'down', 'groggy', 'floor', 'death', 'leave', 'abort', 'reload', 'uninstall', 'kill', 'next'))
K = [k for k in KEYS if not ONLY or k in ONLY]
def when(k): h = D[k]['hits']; return (h[0] - 9, h[0] - 1, h[-1] - 5 if len(h) > 1 else h[0] - 4)


def strike(w, dmg=40, skill=0, down=0):
    """플레이어의 타격 하나가 라이덴에게 닿는다(진짜 combat/apply → on_hit)"""
    b = w.body; c = Ctx(b, tuple(b.pos), tuple(b.rot)); w.fn('combat/clear_atkflags', c)
    for k, v in (('#dmg', dmg), ('#crit', 0), ('#basic', int(not skill)), ('#skillDmg', skill), ('#skDown', down), ('#trueDmg', 0)): w.sc(k, 'tmp', v)
    w.fn('combat/apply', c)
    for k in ('#skillDmg', '#skDown', '#basic'): w.sc(k, 'tmp', 0)


def to(w, key, pt, dist=None):
    """key 를 걸고 패턴의 틱 pt 가 막 지난 때까지"""
    w.ready(D[key]['d'] if dist is None else dist, wait=8); w.begin(key)
    for _ in range(200):
        if w.sc('#pat') == D[key]['tid'] and w.sc('#pt') >= pt: return True
        w.face(); w.tick()
    return False


def clean(w, n0, bad, tag, wait=40, extra=60, gone=False):
    """끊은 다음 틱 · wait 틱 뒤 · extra 틱 동안. gone = 싸움이 끝나 리그까지 없어야 한다"""
    e = {}; w.face(); w.tick()
    if any('rlk_mb_hz' in x.tags for x in w.s.ents if x.alive): e['판정'] = 1
    if w.s.sc('#btOn', 'tmp') != 1: e['btOn'] = w.s.sc('#btOn', 'tmp')
    if not gone and w.sc('#pat') != 0: e['pat'] = w.sc('#pat')
    w.lock(True) if not gone else None
    for _ in range(wait): w.tick()
    if w.left(): e['남은 것'] = w.left()
    if w.scheds(): e['예약'] = w.scheds()
    if gone and [x for x in w.s.ents if x.alive and any(t.startswith('rlk_rd_') or t in ('rlk_mb_body', 'rlk_mb_part') for t in x.tags)]: e['몸 · 리그'] = len([x for x in w.s.ents if x.alive and any(t.startswith('rlk_rd_') for t in x.tags)])
    for _ in range(max(0, extra - wait)): w.tick()
    j = [(q['pat'], q['pt'], q['t'] - w.ev[n0 - 1]['t'] if n0 else 0) for q in w.ev[n0:] if q['k'] == 'judge']
    if j: e['끊긴 뒤의 타격'] = j[:3]
    if w.s.sc('#btOn', 'tmp') != 1: e['btOn 끝'] = w.s.sc('#btOn', 'tmp')
    if e: bad[tag] = e


def each(w, name, do, after=None, **kw):
    bad = {}; n = 0
    for k in K:
        for pt in when(k):
            if not to(w, k, pt): bad[k, pt] = '시작하지 않는다'; continue
            e0 = len(w.ev); do(w); n += 1; clean(w, e0, bad, (k, pt), **kw)
            if after: x = after(w); bad.update({(k, pt, 'after'): x} if x else {})
    ck(f'{name}: 패턴 {len(K)} × 세 틱 ({n}번), 다음 틱에 판정이 없고 40틱 뒤에 아무것도 남지 않는다', n == 3 * len(K) and not bad, f'{len(bad)}곳: {dict(list(bad.items())[:5])}'); return bad


def step_works(w, name):
    r = w.play('step', perfect('step'), after=5); ck(f'{name}: 그 뒤의 큰 걸음 베기가 제대로 돈다', tuple(r.hits) == D['step']['hits'] and r.tiers == [3, 3, 3] and r.opening() is not None, (r.hits, r.tiers, r.opening()))


# ---------------------------------------------------------------- 싸움이 이어지는 길
if 'skill' in PARTS:
    w = World(); each(w, '베타 스킬', lambda w: strike(w, 40, 1, 0), wait=40)
    if API.rig_real(): to(w, 'step', 30); n = len(w.ev); strike(w, 40, 1, 0); w.run(4); ck('스킬에 끊기면 stagger', 'stagger' in [e['n'] for e in w.ev[n:] if e['k'] == 'play'], [e['n'] for e in w.ev[n:] if e['k'] == 'play'])
    to(w, 'step', 30); n = len(w.ev); strike(w, 40, 0, 0); w.run(10); ck('평타에는 끊기지 않는다', w.sc('#pat') == 1 and any(e['k'] == 'judge' for e in w.ev[n:]), w.sc('#pat')); step_works(w, '스킬'); w.errors()
if 'down' in PARTS:
    w = World(); far, up = [], []
    def fly(w):
        p0 = tuple(w.body.pos); strike(w, 40, 1, 1); w._p0 = p0
    def rose(w):
        b = w.body; far.append(math.hypot(b.pos[0] - w._p0[0], b.pos[2] - w._p0[2])); m = off(b.pos[0], b.pos[2]); n = 60
        while not w.idle() and n < 260: w.tick(); n += 1
        up.append(n)
        w.again = w.sc('#kdRe'); w.sc('#kdRe', 'rdm', 0)          # 다시 넘어지기까지의 틱은 기다리지 않고 지운다(그 규칙은 아래에서 본다)
        return {'경기장 밖': m} if m > RING else None if n < 200 else {'일어나지 않는다': n}
    each(w, '넉다운', fly, after=rose); note(f'넉다운으로 날아간 거리 {min(far):.1f} ~ {max(far):.1f}칸, 다시 움직이기까지 {min(up)} ~ {max(up)}틱'); ck('넉다운: 60틱 안에 끝나지 않고 120틱 안에 일어난다', 55 <= max(up) <= 130, sorted(set(up))); ck('넉다운: 뒤로 날아간다(3 ~ 7칸)', far and all(3 <= x <= 7.5 for x in far), fmt(far))
    if API.rig_real(): to(w, 'step', 30); n = len(w.ev); strike(w, 40, 1, 1); w.run(110); pl_ = [e['n'] for e in w.ev[n:] if e['k'] == 'play']; ck('넉다운의 클립 kd_fly → down → rise', [p for p in pl_ if p in ('kd_fly', 'down', 'rise')] == ['kd_fly', 'down', 'rise'], pl_)
    n = w.sc('#kdRe'); p0 = tuple(w.body.pos); w.run(20); strike(w, 40, 1, 1); w.run(12); ck('넉다운: 일어난 지 얼마 안 되면 다시 넘어지지 않고 비틀거린다', n > 100 and w.sc('#kd') == 0 and math.dist(p0, w.body.pos) < 1.5, (n, w.sc('#kd'), math.dist(p0, w.body.pos))); w.sc('#kdRe', 'rdm', 0)
    w.ready(z=MID[1] - RING + 5); strike(w, 40, 1, 1); w.run(100); b = w.body; ck('넉다운: 경기장 끝에서는 밖으로 나가지 않는다', off(b.pos[0], b.pos[2]) <= RING, tuple(b.pos)); step_works(w, '넉다운'); w.errors()
if 'groggy' in PARTS:
    w = World(); each(w, '그로기', lambda w: (w.B('bal', 1), w.fn('bal/hit', Ctx(w.body, tuple(w.body.pos), tuple(w.body.rot)), {'n': 1})), wait=40); step_works(w, '그로기'); w.errors()


# ---------------------------------------------------------------- 싸움이 끝나는 길: 끝난 뒤 새 싸움을 시작해 본다
def ending(name, do, wait=40, extra=60, chk=None):
    w = World(); w.s.cache['rlk:flow/on_death'] = []          # 흐름(스토리의 칸)은 이 세계에 없다
    bad = {}; n = 0
    for i, k in enumerate(K):
        for pt in when(k):
            if not to(w, k, pt): bad[k, pt] = '시작하지 않는다'; continue
            e0 = len(w.ev); do(w); n += 1; clean(w, e0, bad, (k, pt), wait=wait, extra=extra, gone=True)
            if chk: x = chk(w); bad.update({(k, pt, 'x'): x} if x else {})
            if w.sc('#mbOn', 'mb') != 0 or w.sc('#mbLive', 'mb') != 0: bad[k, pt, '끝'] = ('싸움이 끝나지 않았다', w.sc('#mbOn', 'mb'), w.sc('#mbLive', 'mb')); w = World(); continue
            w.P('dead', 0); w.P('curHealth', HPMAX); w.pl.tags.add('player'); w.start(); w.to_fight(); w.lock(True); st = {x: w.sc(x) for x in ('#pat', '#opn', '#kd', '#gr', '#n', '#pf', '#sq', '#rh', '#wh', '#an') if w.sc(x)}
            if st: bad[k, pt, '새 싸움'] = st
            if w.s.sc('#btOn', 'tmp') != 1: bad[k, pt, '새 싸움 btOn'] = w.s.sc('#btOn', 'tmp')
    ck(f'{name}: 패턴 {len(K)} × 세 틱 ({n}번), 아무것도 남지 않고 새 싸움이 처음 값으로 시작한다', n == 3 * len(K) and not bad, f'{len(bad)}곳: {dict(list(bad.items())[:5])}'); step_works(w, name); w.errors(); return w


if 'abort' in PARTS: ending('abort', lambda w: w.fn('boss/test/abort'))
if 'death' in PARTS:
    def die(w):          # 진짜 죽음(player/die)과 되살아남(player/on_respawn). 사망 화면의 걸음(마우스 · 돌아가기)은 sk/test_room 의 것이다
        me = lambda: Ctx(w.pl, tuple(w.pl.pos), tuple(w.pl.rot)); w.fn('player/die', me()); w.run(3); w.on_pause = w.s.sc('#btOn', 'tmp'); w.run(20); w.dead = w.P('dead'); w.P('dead', 0); w.P('curHealth', HPMAX); w.fn('player/death/cleanup', me()); w.fn('player/on_respawn', me())
    ending('플레이어의 사망', die, chk=lambda w: {'쓰러져 있는 동안 (btOn, dead)': (w.on_pause, w.dead)} if (w.on_pause, w.dead) != (1, 1) else None)
if 'kill' in PARTS:
    def kill(w): w.fn('boss/test/kill'); w.run(100)
    w = World(); to(w, 'step', 30); e0 = len(w.ev); kill(w); bad = {}; clean(w, e0, bad, 'kill', gone=True); ck('boss/test/kill: 사망 연출 80틱 뒤 아무것도 남지 않는다', not bad and w.sc('#mbOn', 'mb') == 0, bad); w.errors()
if 'floor' in PARTS:
    def low(w): w.fl = None; strike(w, 9999); w.hp = w.B('mhpC'); w.tick(); w.pat_ = w.sc('#pat'); w.ph_ = w.sc('#ph'); w.b1 = w.s.sc('#btOn', 'tmp'); strike(w, 500); w.hp2 = w.B('mhpC'); w.fl = next((i for i in range(200) if w.body is None or not (w.tick() and w.body)), None)
    def chk(w):
        e = {}
        if (w.hp, w.hp2) != (FLOOR, FLOOR): e['체력'] = (w.hp, w.hp2)
        if w.pat_ != 0 or w.ph_ != API.PH['yield'] or w.b1 != 1: e['상태'] = (w.pat_, w.ph_, w.b1)
        if w.fl is None or not 80 <= w.fl <= 110: e['끝나기까지'] = w.fl
        return e
    w = ending('바닥(60 %)', low, chk=chk)
    w.ready(); w.B('bal', 1); w.fn('bal/hit', Ctx(w.body, tuple(w.body.pos), tuple(w.body.rot)), {'n': 1}); w.run(30); strike(w, 9999); hp = w.B('mhpC'); n = next((i for i in range(260) if w.body is None or not (w.tick() and w.body)), None); ck('바닥: 그로기 동안 닿아도 넘친 피해는 버려지고 싸움이 끝난다', hp == FLOOR and n is not None, (hp, n))
    w = World(); w.ready(); strike(w, 40, 1, 1); w.run(15); strike(w, 9999); hp = w.B('mhpC'); n = next((i for i in range(260) if w.body is None or not (w.tick() and w.body)), None); ck('바닥: 넘어져 있는 동안 닿아도 같다', hp == FLOOR and n is not None, (hp, n))
    w = World(); w.ready(); strike(w, 9999); n = len(w.ev); w.run(95); pl_ = [e['n'] for e in w.ev[n:] if e['k'] == 'play']; ck('바닥: 클립 yield 하나, 이긴 것으로 치지 않는다(단계 그대로)', (pl_ == ['yield'] or not API.rig_real()) and w.sc('#flSt', 'fl') != 7, (pl_, w.sc('#flSt', 'fl')))
    # 스토리의 싸움(#flBs fl 1, 시험의 시작이 아니다): 무릎 꿇은 채 70틱에 화면이 어두워지고, 90틱에 예약한 끝은 거두는 일까지 flow/door/won 의 것이다. 흐름은 이 세계에 없으므로 불린 것만 본다
    w = World(); [w.s.cache.__setitem__(f'rlk:flow/door/{x}', []) for x in ('fade', 'won')]; w.ready(); w.sc('#flBs', 'fl', 1); w.sc('#mbTest', 'mb', 0); seen = []; c0 = w.s.call
    def spy(fid, c, macro=None): seen.append((w.sc('#yt'), fid[4:])) if fid in ('rlk:flow/door/fade', 'rlk:flow/door/won', 'rlk:mboss/cleanup') else None; return c0(fid, c, macro)
    w.s.call = spy; strike(w, 9999); w.run(100); ck('바닥: 스토리에서는 flow/door 의 fade(70틱)와 won(91틱)을 한 번씩 부르고 스스로 거두지 않는다', seen == [(70, 'flow/door/fade'), (91, 'flow/door/won')] and w.body is not None, seen)
    w.fn('mboss/cleanup'); w.sc('#flBs', 'fl', 0); ck('바닥: 그 뒤에 거두면 남는 것이 없다', w.body is None and not w.left(), w.left())
if 'leave' in PARTS:          # 나갔다가 돌아온다: 멈춘 동안 아무것도 오지 않고, 돌아오면 싸움이 이어진다
    w = World(); bad = {}
    for k in K:
        for pt in when(k):
            if not to(w, k, pt): bad[k, pt] = '시작하지 않는다'; continue
            e0 = len(w.ev); w.pl.tags.discard('player'); t = w.s.t; [w.s.cmd(split('function rlk:mboss/main'), C0) for _ in range(3)]; on = w.s.sc('#btOn', 'tmp'); left = [x for x in w.left() if 'rlk_mb_hz' in x]; w.pl.tags.add('player'); w.run(150); e = {}
            if on != 1: e['btOn'] = on
            if w.sc('#pat') and w.sc('#pat') == D[k]['tid'] and w.sc('#pt') == pt: e['멈춘 채'] = w.sc('#pt')
            w.lock(True); n = next((i for i in range(200) if w.idle() or not w.tick()), None)
            if n is None or w.left() or w.s.sc('#btOn', 'tmp') != 1: e['뒤'] = (n, w.left(), w.s.sc('#btOn', 'tmp'))
            if e: bad[k, pt] = e
    ck('나갔다 돌아옴: 멈춘 동안 스위치는 1, 돌아온 뒤 싸움이 이어지고 남는 것이 없다', not bad, dict(list(bad.items())[:5])); step_works(w, '돌아온 뒤'); w.errors()
if 'reload' in PARTS:
    def rel_(w):
        s = w.s
        for e in s.ents:
            if e.alive and 'rlk_mb_aux' in e.tags: e.alive = False          # load 가 부르는 mboss/init 은 보조 엔티티를 지운다
        s.ents = [e for e in s.ents if e.alive]; s.sched.clear(); b = w.body; w.fn('mboss/reload', Ctx(b, tuple(b.pos), tuple(b.rot)))
    w = World(); each(w, '/reload', rel_, wait=40)
    n = sum(e.alive and 'rlk_rd_part' in e.tags for e in w.s.ents); ck('/reload 뒤에 부품이 한 벌만 다시 선다', not API.rig_real() or n in (15, 16), n); step_works(w, '/reload'); w.errors()
if 'uninstall' in PARTS:
    bad = {}
    for k in K if ONLY else ('step', 'fall', 'ankle2', 'drag'):
        w = World(); to(w, k, when(k)[1]); w.fn('mboss/uninstall', C0); s = w.s; o = {x for _, x in s.scores if x.startswith('rd')}; tg = [t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_rd_') or t.startswith('rlk_mb_b')]
        if o or tg or s.storage.get('rlk:rdm') or w.scheds() or s.sc('#btOn', 'tmp') != 1: bad[k] = (sorted(o), tg[:4], bool(s.storage.get('rlk:rdm')), w.scheds(), s.sc('#btOn', 'tmp'))
    ck('uninstall: 점수판 · 태그 · 저장소 · 예약이 남지 않는다', not bad, bad)
    w = World(boss='scarlet', ready=False); w.fn('mboss/uninstall', C0); ck('라이덴이 한 번도 나오지 않은 월드의 uninstall 도 탈이 없다', not w.s.errors, w.s.errors)


# ---------------------------------------------------------------- 라이덴 다음의 홍련 · 홍련 다음의 라이덴
if 'next' in PARTS:
    reg = json.loads((DP / 'tools/mboss_registry.json').read_text(encoding='utf-8')); hr = reg['arenas'][next(b['arena'] for b in reg['boss'] if b['id'] == 'scarlet')]          # 홍련은 제 경기장에 선다
    def hers(w, n=30):
        """홍련이 선 뒤 싸움으로 넘기고 n 틱: 그녀의 점수 · 몸 · 태그의 수"""
        s = w.s; w.start('scarlet')
        for _ in range(900):
            if (H.hr(s, '#ph') or 0) == 0 and (s.sc('#sq', 'hr') or 0) >= 1 and w.sc('#mbSt', 'mb') == 0: break
            H.world_sc(s)
        H.call_sc(s, 'core/intro/done'); H.hold(s, True); w.place(2.4, hr['cx'] + .5, hr['cz'] + .5)
        for _ in range(n): full.tick(s)
        b = w.body; skip = {'#clk', '#rec', '#ai_mv', '#ai_t', '#ai_sd'}; sc = {k[0]: v for k, v in s.scores.items() if k[1] == 'hr' and isinstance(k[0], str) and v is not None and k[0] not in skip}
        mb = {k: w.sc(k, 'mb') for k in ('#mbId', '#mbSt', '#mbOn', '#mbLive', '#mbFloor', '#mbNpOwn', '#mbBalOff', '#mbBarOff', '#mbCine', '#mbNoLeash', '#mbPause')}
        return dict(hr=sc, mb=mb, on=s.sc('#btOn', 'tmp'), bal=w.B('bal'), body=sorted(t for t in b.tags), parts=sorted(t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_hr_') and not t.startswith('rlk_hr_fx')), rd=[t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_rd_')])
    def fresh():
        """라이덴이 나온 적 없는 세계의 홍련"""
        w = World(boss='scarlet', ready=False); w.fn('mboss/cleanup', C0); w.run(5); return hers(w)
    base = fresh(); w = World(); w.play('step', perfect('step'), after=5); to(w, 'back', 60); w.fn('boss/test/abort'); w.run(40); got = hers(w)
    diff = {k: ({x: (base[k].get(x), got[k].get(x)) for x in set(base[k]) | set(got[k]) if base[k].get(x) != got[k].get(x)} if isinstance(base[k], dict) else (base[k], got[k])) for k in base if base[k] != got[k]}
    ck('라이덴 다음의 홍련전은 처음부터 홍련만 있던 세계와 같은 값으로 시작한다', not diff, str(diff)[:600]); ck('홍련전에 라이덴의 태그가 없다', not got['rd'], got['rd'][:5])
    s = w.s; H.heal(s); H.start_pattern(s, 1); n0 = len(w.ev); w.run(60); j = [e for e in w.ev[n0:] if e['k'] == 'judge']; ck('홍련의 첫 패턴(a1)이 돈다', len(j) >= 1, j)
    w.fn('boss/test/abort'); w.run(40); w.start(); w.to_fight(); w.lock(True); step_works(w, '홍련 다음의 라이덴'); w.errors()
done()
