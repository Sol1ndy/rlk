"""test_beat.py [<pack> [clock judge keys move exits mobs many]]: 퍼펙트 닷지의 박자(player/def/beat/**) — 느린 세계의 시간표, 맞지 않는 틱, 그 사이에 누른 키, 물러서는 거리,
도중에 끊기는 모든 경우, 스스로 걷는 몹, 200번 되풀이. 뒤에 붙인 이름의 부분만 돈다(서로 기대지 않는다). 팩은 읽기만 한다.
아바타가 없는 세계라(full.py) 동작은 클립의 번호와 길이만 흉내 낸다. 느린 화면의 이어짐(beat/st/*)은 디스플레이의 보간이라 여기서 보지 않는다: 부른 때만 본다."""
import re, time
from full import *
T0 = time.process_time(); OK = []; FN = DP / 'data/rlk/function'; PARTS = sys.argv[2:] or ['clock', 'judge', 'keys', 'move', 'exits', 'mobs', 'many']
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i if not ok else '', flush=True)
def code(f): return [l for l in (FN / (f + '.mcfunction')).read_text(encoding='utf-8').split('\n') if l.strip() and l[0] != '#']
HELD, INV, END = [1, 2, 3, 5, 6, 7, 9, 11], list(range(1, 20)), 24          # 실제 틱(0 = 맞았을 틱): 세계가 멈춘 틱 · 맞지 않는 틱 · 박자의 끝
PATH = [.24, .42, .3] + [.044] * 7 + [.152, .112, .088]                       # 가는 거리(칸), 합 1.62
s, pl = begin(); me = ('e', pl.id)
def ctx(e=None): e = e or pl; return Ctx(e, tuple(e.pos), tuple(e.rot))
def P(o, v=None): return (s.sc(me, o) or 0) if v is None else s.setsc(me, o, v)
def cb(h, v=None): return (s.sc(h, 'cb') or 0) if v is None else s.setsc(h, 'cb', v)
def sk(h): return s.sc(h, 'sk') or 0
for l in ('player/sk/load', 'player/hud/setup'): s.call('rlk:' + l, C0)
for k, v in (('#4', 4), ('#10', 10), ('#neg1', -1), ('#100', 100), ('#1000', 1000)): s.setsc(k, 'tmp', v)
H.hold(s, True)
# 클립은 번호와 길이만: 시작하면 pmClip · pmLen · pmOut, 틱마다 pmTick
for f in (FN / 'char/motion/go').glob('*.mcfunction'):
    s.cache[f'rlk:char/motion/go/{f.stem}'] = [l for l in f.read_text(encoding='utf-8').split('\n') if re.match(r'scoreboard players set @s pm(Clip|Len|Out) \d+$', l)] + ['scoreboard players set @s pmTick 0', 'return 1']
s.cache['rlk:char/motion/tick'] = ['execute if score @s pmClip matches 1.. run scoreboard players add @s pmTick 1', 'execute if score @s pmClip matches 1.. if score @s pmTick >= @s pmLen run scoreboard players set @s pmClip 0']
AT, FOV = {}, []; _call, _cmd = s.call, s.cmd          # AT[함수] = 그 함수가 끝난 뒤(이름 앞에 < 를 붙이면 그 앞에) 한 번 할 일: 적의 타격이 오는 자리
def call(fid, c, macro=None):
    if '<' + fid in AT: AT.pop('<' + fid)()
    r = _call(fid, c, macro)
    if fid in AT: AT.pop(fid)()
    return r
def cmd(t, c):
    if t[0] == 'attribute' and 'rlk:beat_fov' in t: FOV.append((s.t, t[t.index('modifier') + 1], t[t.index('rlk:beat_fov') + 1] if 'add' in t else None))
    if t[:4] == ['data', 'merge', 'entity', '@s'] and t[4].startswith('{NoAI:'): c.ex.data['NoAI'] = int(t[4][6])
    return _cmd(t, c)
NOAI = ['data', 'entity', '@s', '{NoAI:1b}']
def execute(t, c):          # (시뮬레이터는 엔티티의 NoAI 를 묻지 못한다)
    t = list(t); n = t.index('run') if 'run' in t else len(t); j = next((j for j in range(n) if t[j] in ('if', 'unless') and t[j + 1:j + 5] == NOAI), None)
    if j: return _execute(t[:j] + ['run', 'execute'] + t[j:], c)
    if j == 0: return (_execute(t[5:], c) or 0) if bool(c.ex.data.get('NoAI')) == (t[0] == 'if') else 0
    return _execute(t, c)
_execute = s.execute; s.call, s.cmd, s.execute = call, cmd, execute
def sched():          # 1t 뒤로 예약한 함수는 그 서버 틱의 끝에(게임 시간은 이미 하나 뒤) 돈다
    s.gt_off = 1
    try: s.run_sched_at(s.t + 1)
    finally: s.gt_off = 0
s.run_sched = sched
def judged(dmg=60, st=1, kind=2):
    """한 번의 타격(#hcC kind: 2 = 보스)이 닷지 · 패링의 판정을 지난다: 잃은 체력"""
    h0 = P('curHealth'); s.setsc('#hitStr', 'sk', st); e = Ent('minecraft:marker', tuple(H.body_of(s).pos), (0.0, 0.0), ['rlk_plkb_source']); s.ents.append(e)
    for k, v in (('#hcK', 1), ('#hcC', kind), ('#hcNP', 0), ('#hcND', 0), ('#cmDmg', dmg), ('#cmKB', 5)): s.setsc(k, 'tmp', v)
    s.call('rlk:player/hit_in', ctx()); e.alive = False; s.ents = [e for e in s.ents if e.alive]; return h0 - P('curHealth')
def ready(dist=2.6, wait=36):
    s.call('rlk:player/sk/cut', ctx()); H.place_player(s, 880.5, 8.5 + dist); H.place_body(s, 880.5, 8.5); pl.rot = [180.0, 0.0]; P('curHealth', 268); P('dashInvT', 0)          # 홍련을 본다
    for _ in range(wait): tick(s)
    P('dashCool', 0); P('pmClip', 0); s.log.clear(); FOV.clear()
def row(): b = H.body_of(s); return dict(a=cb('#btA'), k=cb('#btK'), h=cb('#btHold'), i=cb('#btInv'), lag=cb('#btLag'), adj=cb('#btAdj'), now=cb('#now'), g=s.t, pt=H.hr(s, '#pt') or 0, rt=s.sc(('e', b.id), 'hrRigT') or 0, z=pl.pos[2], x=pl.pos[0], clip=P('pmClip'), hp=P('curHealth'), log=[x[1] for x in s.log if x[0] == s.t])
def dodge(n=30, f=lambda r: {}, hit={}, lead=1, where='rlk:mboss/main', **kw):
    """닷지 → lead 틱 뒤 타격(0틱) → n 틱 더. f(r) = 실제 틱 r 의 키, hit = {r: 타격}. -> (0틱의 피해, [0틱 · 1틱 ...의 상태], {r: 피해})"""
    ready(**kw); tick(s, q=True); got = {}; out = []
    for _ in range(lead - 1): tick(s)
    for r in range(n + 1):
        if r == 0: AT[where] = lambda: got.__setitem__(0, judged())
        elif r in hit: AT['rlk:mboss/main'] = lambda r=r: got.__setitem__(r, hit[r]() if callable(hit[r]) else judged(hit[r]))
        tick(s, **f(r)); out.append(row())
    return got.pop(0, None), out, got
def clean():
    """박자가 끝난 뒤 남은 것"""
    left = {k: cb(k) for k in ('#btK', '#btA', '#btHold', '#btHeld', '#btInv', '#btSt', '#btLd', '#dgDr') if cb(k)}
    if cb('#btAdj') != cb('#btLag'): left['clock'] = (cb('#btAdj'), cb('#btLag'))
    t = sorted({x for e in s.ents if e.alive for x in e.tags if x.startswith('rlk_bt_')})
    if t: left['tags'] = t
    if FOV and FOV[-1][1] != 'remove': left['fov'] = FOV[-1]
    return left

# ---------------------------------------------------------------- 시간표
if 'clock' in PARTS:
    s.look = ('rlk:player/def/fx/pd_tick', 'rlk:player/def/fx/pd_off', 'rlk:player/def/beat/st/late', 'rlk:player/def/beat/st/pass', 'rlk:player/def/beat/st/off')
    l0 = cb('#btLag'); d, o, _ = dodge(30); on = [x for x in o if x['k'] == 2]
    ck('세계가 멈춘 틱 1 2 3 5 6 7 9 11', [x['a'] for x in on if x['h']] == HELD, [x['a'] for x in on if x['h']])
    ck('맞지 않는 틱 1~19', [x['a'] for x in on if x['i']] == INV, [x['a'] for x in on if x['i']])
    ck('24틱에 끝나고 아무것도 남지 않는다', d == 0 and len(on) == END and [x['a'] for x in on] == list(range(END)) and not clean(), (d, len(on), clean()))
    ck('홍련의 클립은 세계 틱에만 간다: 0 · 4 · 8 · 10 · 12 · 그 뒤 매 틱', [r for r in range(1, 24) if o[r]['rt'] != o[r - 1]['rt']] == [r for r in range(1, 24) if r not in HELD], [x['rt'] for x in o])
    now = [x['now'] for x in o]; w = [r for r in range(24) if r not in HELD]
    ck('전투 시계는 세계 틱마다 하나씩 가고, 멈춘 틱에는 다음 세계 틱의 번호다', all(now[r] == now[0] + next(i for i, q in enumerate(w) if q >= r) for r in range(24)), now)
    ck('멈춘 틱 여덟만큼 늦어진 시계', cb('#btLag') - l0 == 8 and now[-1] == o[-1]['g'] - cb('#btLag'), (l0, cb('#btLag')))
    L_ = lambda f: [r for r, x in enumerate(o) for q in x['log'] if q == f]
    ck('효과의 틱 함수(fx/pd_tick)는 0~23틱에 한 번씩, 끝(fx/pd_off)은 한 번', L_('player/def/fx/pd_tick') == list(range(24)) and L_('player/def/fx/pd_off') == [24], (L_('player/def/fx/pd_tick'), L_('player/def/fx/pd_off')))
    ck('느린 세계를 잇는 함수는 세계 틱의 끝에: 0 · 4 · 8 · 10틱에 늘이고 12틱에 되돌린다', L_('player/def/beat/st/late') == [0, 4, 8, 10, 12] and L_('player/def/beat/st/pass') == [0, 4, 8, 10] and L_('player/def/beat/st/off') == [12], (L_('player/def/beat/st/late'), L_('player/def/beat/st/pass'), L_('player/def/beat/st/off')))
    g0 = o[0]['g']; ck('시야: 1 · 3 · 5틱에 당겨지고 10 · 12틱에 돌아온다', [(t - g0, k) for t, k, _ in FOV if t > g0 and not (k == 'remove' and any(q[0] == t and q[1] == 'add' for q in FOV))][:5] == [(1, 'add'), (3, 'add'), (5, 'add'), (10, 'add'), (12, 'remove')], [(t - g0, k, v) for t, k, v in FOV])
    s.setsc('#btOn', 'tmp', 0); l0 = cb('#btLag'); d, o, _ = dodge(26); s.setsc('#btOn', 'tmp', 1)
    ck('#btOn 0: 세계는 멈추지 않고 효과만 24틱', not any(x['h'] or x['i'] for x in o) and cb('#btLag') == l0 and len([x for x in o if x['k'] == 2]) == END, [x['h'] for x in o])
    p0 = {}
    for q in (0, 1):          # 홍련의 패턴(a1)을 끝까지: 퍼펙트 닷지가 있어도 없어도 같은 틱 수를 간다
        ready(); H.start_pattern(s, 1); p0[q] = []
        for _ in range(110):
            n = (H.hr(s, '#pt') or 0) + 1; tick(s, q=bool(q and n == 13)); p0[q].append((H.hr(s, '#pat') or 0, H.hr(s, '#pt') or 0))
        p0[q] = [x[1] for x in p0[q] if x[0] == 1]
    ck('패턴 a1 의 틱: 박자가 있으면 같은 틱들을 여덟 틱 늦게', sorted(set(p0[1])) == sorted(set(p0[0])) and len(p0[1]) == len(p0[0]) + 8 and [p0[1].count(k) for k in (14, 15, 16, 17, 18, 19)] == [4, 4, 2, 2, 1, 1], (len(p0[0]), len(p0[1]), [p0[1].count(k) for k in range(13, 21)]))

# ---------------------------------------------------------------- 판정과 보상
if 'judge' in PARTS:
    s.look = ('rlk:player/en/pd', 'rlk:player/def/dg_refund', 'rlk:player/def/pd_go', 'rlk:player/def/beat/start_d'); lost = {}
    for r in range(1, 25): d, o, h = dodge(r, hit={r: 60}, wait=24); lost[r] = h[r]
    ck('뒤이은 타격: 1~19틱에는 피해가 없고 20틱부터는 맞는다', [r for r in lost if not lost[r]] == INV, lost)
    b0, e0 = H.bal(s), sk('#bu'); d, o, h = dodge(24, hit={4: 60, 8: 60, 12: 60, 15: 60}); L_ = lambda f: sum(q == f for x in o for q in x['log'])
    ck('한 번의 닷지로 다섯 타격을 피한다: 피해 없음, 보상 · 효과 · 재사용 대기의 되돌림은 한 번', d == 0 and not any(h.values()) and [L_(f) for f in ('player/en/pd', 'player/def/dg_refund', 'player/def/pd_go', 'player/def/beat/start_d')] == [1, 1, 1, 1], (d, h, [L_(f) for f in ('player/en/pd', 'player/def/dg_refund', 'player/def/pd_go', 'player/def/beat/start_d')]))
    ck('버스트 에너지 3칸, 홍련의 체력 · 그로기는 그대로', sk('#bu') == min(e0 + 3, 32) and H.bal(s) == b0, (e0, sk('#bu'), b0, H.bal(s)))
    r = [dodge(26, lead=k)[0] for k in (1, 2, 3, 4)]; ck('창(난이도 보통): 닷지 뒤 1 ~ 3틱의 타격은 퍼펙트, 4틱은 아니다', [x == 0 for x in r] == [True, True, True, False], r)
    d, o, _ = dodge(26, where='<rlk:player/tick'); ck('바닐라 몹의 타격(player/tick 보다 먼저 온다): 같은 시간표', d == 0 and [x['a'] for x in o if x['h']] == HELD and [x['a'] for x in o if x['i']] == INV, (d, [x['a'] for x in o if x['h']]))

# ---------------------------------------------------------------- 그 사이에 누른 키
if 'keys' in PARTS:
    s.look = ('rlk:player/dash_go', 'rlk:player/def/press', 'rlk:combat/request', 'rlk:player/sk/begin', 'rlk:player/def/par3', 'rlk:player/def/par2', 'rlk:player/def/par1')
    def stage(o): return next((int(q[-1]) for x in o for q in x['log'] if q.startswith('player/def/par')), 0)
    plain = {}          # 박자 없이: F 를 누르고 d 틱 뒤에 맞으면 몇 단계인가
    for d in range(12):
        ready(wait=24); got = []
        for k in range(d + 1):
            if k == d: AT['rlk:mboss/main'] = lambda: got.append(judged())
            tick(s, f=k == 0); got += [x[1] for x in s.log if x[0] == s.t and x[1].startswith('player/def/par')]
        plain[d] = next((int(x[-1]) for x in got if isinstance(x, str)), 0)
    w = [r for r in range(60) if r not in HELD]; W = lambda r: next(i for i, q in enumerate(w) if q >= r); bad = {}
    for p in (5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 17, 19):          # 1 ~ 19틱의 타격은 닿지 않는다(player/def/beat/d/clock)
        for r in (20, 21, 22):
            _, o, _ = dodge(r, lambda q: dict(f=q == p), {r: 60}, wait=24); a = stage(o[1:]); b = plain.get(W(r) - W(p), 0)
            if a != b: bad[p, r] = (a, b)
    ck('F: 멈춘 틱에 누른 것은 다음 세계 틱에 누른 것과 같다(박자 뒤의 타격을 받아내는 단계)', plain[0] == 3 and not bad, (plain, bad))
    again = {}
    for lead in (1, 2, 3):          # 닿기 몇 틱 전에 눌렀는가(셋 다 퍼펙트 닷지): 재사용 대기가 몸을 넘기는 동안에 끝나는 것도 있다
        for p in range(1, 26): _, o, _ = dodge(34, lambda q: dict(q=q == p), lead=lead, wait=24); again[lead, p] = next((r for r, x in enumerate(o) if r and 'player/dash_go' in x['log']), None)
    a = [W(r) for r in again.values() if r]; ck('다시 닷지: 재사용 대기는 세계 틱으로 센다(피한 닷지 6틱). 몸을 넘기는 동안(12틱까지) 누른 것은 닷지가 되지도, 기억되지도 않고, 13틱부터는 누른 틱에 나간다', all([p for (q_, p), r in again.items() if q_ == k and r is None] == list(range(1, 13)) for k in (1, 2, 3)) and all(r == p for (_, p), r in again.items() if r) and min(a) == 5, again);
    r = {}
    for lead in (1, 2, 3):
        for p in range(1, 13): b_ = 26 if p == 12 else 23; _, o, h = dodge(40, lambda q: dict(q=q in (p, b_)), {b_ + 1: 60}, lead=lead, wait=24); r[lead, p] = ([k - b_ for k, x in enumerate(o) if k and 'player/dash_go' in x['log']], h.get(b_ + 1))          # (12틱의 것은 23틱까지 꼭 열한 틱이라 키의 되풀이로도 보인다: player/def/key_ev)
    ck('느린 화면 속에서 한 번 더 두드려도 다음 공격에 맞춰 누른 닷지는 그 틱에 나가고 피한다', all(x == ([0], 0) for x in r.values()), r); print('     ', {p: (r, r and W(r)) for p, r in again.items()})
    r = {}
    for p in range(1, 16): _, o, _ = dodge(24, lambda q: dict(lc=q == p), wait=24); r[p] = (next((q for q, x in enumerate(o) if 'combat/request' in x['log']), None), [x['a'] for x in o if x['h']] == HELD, len([x for x in o if x['k'] == 2]))
    ck('평타: 도약(0~2틱)이 끝나면 곧바로 나간다; 느린 세계와 박자는 끝까지 간다', all(x[1:] == (True, END) for x in r.values()) and all(r[p][0] in (p, p + 1) for p in range(3, 16)), r)
    for n in (1, 11):          # 요청된 베타 스킬 1 · 버스트 스킬 1(#rq: player/sk/in/ask · ask_b)
        r = {}
        for p in range(1, 16):
            def ask(q): [s.setsc(k, 'sk', v) for k, v in (('#rq', n), ('#rqT', 12), ('#be', 32), ('#bu', 32)) if q == p]; return {}
            _, o, _ = dodge(24, ask, wait=24); r[p] = (next((q for q, x in enumerate(o) if 'player/sk/begin' in x['log']), None), [x['a'] for x in o if x['h']] == HELD, len([x for x in o if x['k'] == 2]), cb('#dgDr'))
        ck(('베타 스킬: 도약이 끝나면 곧바로' if n == 1 else '버스트 스킬: 누른 그 틱에(도약도 끊는다)') + ' 나가고 밀림은 거기서 끝난다; 느린 세계와 박자는 끝까지 간다',
           all(x[1:] == (True, END, 0) for x in r.values()) and all(r[p][0] == (max(p, 3) if n == 1 else p) for p in r), r)

# ---------------------------------------------------------------- 물러서는 거리
if 'move' in PARTS:
    s.look = ('rlk:combat/request',)
    def back(n=26, f=lambda r: {}, dist=2.6):
        """맞을 자리에서부터 틱마다 물러선 거리와 상태"""
        ready(dist); tick(s, q=True); z = []; o = []
        for r in range(n):
            if r == 0: AT['rlk:mboss/main'] = lambda: (z.append(pl.pos[2]), judged())
            tick(s, **f(r)); z.append(pl.pos[2]); o.append(row())
        return [round(q - p, 3) for p, q in zip(z, z[1:])], o
    z, o = back(); print('     ', z[:14], round(sum(z), 3))
    ck('0~2틱 0.96칸, 3~9틱 0.31칸(한 틱 0.044), 10~12틱 0.35칸, 그 뒤 0', all(abs(a - b) < .003 for a, b in zip(z, PATH)) and not any(z[13:]) and all(abs(x['x'] - 880.5) < .01 for x in o), z)
    for p in (3, 6, 9): z, o = back(f=lambda r: dict(lc=r == p)); go = next((r for r, x in enumerate(o) if x['clip'] not in (0, 12)), None); ck(f'{p}틱의 평타: 밀림이 거기서 끝난다', go in (p, p + 1) and not any(z[go + 1:13]), (go, z))
    r = {d: round(sum(back(dist=d)[0]), 2) for d in (1.5, 2.6, 5, 9)}; ck('어느 거리에서나 적의 반대쪽으로 1.62칸(누른 키가 없을 때)', all(abs(v - 1.62) < .01 for v in r.values()), r)
    s.block_test = lambda pos, pred: pos[2] < 12.4; z, o = back(); del s.block_test          # 뒤가 벽
    ck('뒤가 벽: 벽 앞에서 멈추고 밀림도 끝난다', 12 < o[-1]['z'] <= 12.4 - .29 and not clean(), ([round(x['z'], 2) for x in o][:14], clean()))

# ---------------------------------------------------------------- 도중에 끊기는 경우
if 'exits' in PARTS:
    s.look = (); bad, more = {}, {}
    def tag(t): pl.tags.add(t)
    WAY = {'사망': (lambda: P('dead', 1), lambda: P('dead', 0)), '카메라': (lambda: s.setsc('#mbCam', 'mb', 1), lambda: s.setsc('#mbCam', 'mb', 0)), '연출': (lambda: s.setsc('#mbCine', 'mb', 1), lambda: s.setsc('#mbCine', 'mb', 0)),
           '카메라의 자리': (lambda: tag('rlk_mb_camh'), lambda: pl.tags.discard('rlk_mb_camh')), '플레이어 없음': (lambda: pl.tags.discard('player'), lambda: tag('player')),
           'reset': (lambda: s.call('rlk:player/def/beat/reset', C0), None), '박자의 끝을 두 번': (lambda: [s.call('rlk:player/def/beat/end', C0) for _ in range(2)], None)}
    for n, (go, back) in WAY.items():
        for r in (0, 1, 2, 3, 4, 6, 8, 9, 11, 12, 14, 20):
            l0 = cb('#btLag'); dodge(r, wait=24); c0 = cb('#now'); go(); s.cmd(split('scoreboard players set #x tmp 0'), C0)
            for l in PRE[:3]: s.cmd(split(l), C0)          # 다음 틱의 첫 줄들: 시계가 스스로 끝낸다
            left = clean(); lag = cb('#btLag') - l0
            if n == '플레이어 없음': left.pop('fov', 0); FOV.clear()          # 나간 사람의 시야는 돌아올 때(player/join/rejoin)
            if left or lag != sum(h <= r for h in HELD): bad[n, r] = (left, lag)
            if back: back()
            for _ in range(3): tick(s)
            if clean(): more[n, r] = clean()
    ck('사망 · 연출 · 카메라 · 나감 · /reload: 어느 틱에 끊어도 그 자리에서 다 풀리고, 시계는 멈춘 만큼만 늦다', not bad and not more, (bad, more))
    ck('나갔다 돌아온 플레이어의 시야도 풀린다(player/join/rejoin)', 'attribute @s minecraft:movement_speed modifier remove rlk:beat_fov' in code('player/join/rejoin'))
    s.look = ('rlk:player/def/beat/start_d', 'rlk:player/def/beat/start_p', 'rlk:player/def/beat/end'); r = {}
    for p in (20, 21, 23):          # 다음 퍼펙트 닷지(재사용 대기는 13틱에 끝난다)가 박자 안에서: 처음부터 다시
        l0 = cb('#btLag'); d, o, h = dodge(p + 28, lambda q: dict(q=q == p - 1), {p: 60}); r[p] = [x['a'] for x in o[p:p + 28] if x['h']], [x['a'] for x in o[p:p + 28] if x['i']], h.get(p), 'player/def/beat/start_d' in o[p]['log']
    ck('박자 안에서 또 퍼펙트 닷지: 처음부터 다시', all(x == (HELD, INV, 0, True) for x in r.values()), r)
    d, o, h = dodge(40, lambda q: dict(f=q == 17), {18: 60}); ck('박자 안에서 퍼펙트 패링: 패링의 박자가 이어받고(멈춤 1~5), 끝나면 아무것도 남지 않는다', h[18] == 0 and 'player/def/beat/start_p' in o[18]['log'] and [x['a'] for x in o[18:] if x['h']] == [1, 2, 3, 4, 5] and not clean(), (h, [x['a'] for x in o[18:] if x['h']], clean()))

# ---------------------------------------------------------------- 스스로 걷는 몹
if 'mobs' in PARTS:
    def zombie(x, z, noai=0): e = Ent('minecraft:zombie', (880.5 + x, 201.0, 8.5 + z), (0.0, 0.0), ['rlk_mob', 'rlk_fl_placeholder', 'rlk_fl_ch']); s.ents.append(e); e.data['NoAI'] = noai; [s.setsc(('e', e.id), k, v) for k, v in dict(mhpM=900, mhpC=900, flTk=0, stunT=-1).items()]; return e
    ready(); a, b = zombie(6, 0), zombie(-6, 0, 1); seen = []; tick(s, q=True); AT['rlk:mboss/main'] = judged
    for r in range(27): tick(s); seen.append((a.data['NoAI'], b.data['NoAI']))
    ck('스스로 걷는 몹은 멈춘 틱에만 선다(NoAI)', [r for r, x in enumerate(seen) if x[0]] == HELD, [x[0] for x in seen]); ck('원래 서 있던 몹은 그대로, 끝나면 표식이 없다', all(x[1] for x in seen) and not clean(), clean())
    ready(); tick(s, q=True); AT['rlk:mboss/main'] = judged
    for r in range(7): tick(s)
    n = a.data['NoAI']; P('dead', 1); [s.cmd(split(l), C0) for l in PRE[:3]]; P('dead', 0); ck('멈춘 틱(6)에 죽어도 몹이 선 채로 남지 않는다', n == 1 and a.data['NoAI'] == 0 and b.data['NoAI'] == 1 and not clean(), (n, a.data['NoAI'], clean()))
    a.alive = b.alive = False; s.ents = [e for e in s.ents if e.alive]

# ---------------------------------------------------------------- 되풀이
if 'many' in PARTS:
    s.look = (); ready(); n0 = len(s.ents); k0 = {k for k in s.scores}; l0 = cb('#btLag'); bad = []; tags0 = {t for e in s.ents for t in e.tags}
    for n in range(200):
        d, o, h = dodge(13 + n % 17, wait=14 + n % 5)
        if d: bad.append((n, d))
    for _ in range(40): tick(s)
    ck('200번: 모두 퍼펙트, 끝나면 아무것도 남지 않는다', not bad and not clean(), (bad[:3], clean())); ck('... 엔티티 수와 표식이 처음과 같다', len(s.ents) <= n0 + 2 and not {t for e in s.ents for t in e.tags} - tags0, (n0, len(s.ents), {t for e in s.ents for t in e.tags} - tags0))
    ck('... 시계는 200 × 8틱 늦다', cb('#btLag') - l0 == 1600, cb('#btLag') - l0)
if s.errors: print('      모르는 명령(시뮬레이터):', list(s.errors.items())[:4])
print(f'{sum(OK)}/{len(OK)} ({time.process_time() - T0:.0f}s)'); sys.exit(0 if all(OK) else 1)
