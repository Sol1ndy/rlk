"""test_diff.py [<pack>] [static] [hover] [derive] [taken] [fail] [windows] [dealt] [energy] [heal] [kd] [quick] [near]: 난이도 다섯(diff/apply · diff/set)과 거기서 나오는 모든 수(README 3.4절 · 7절 게이트 8).
설정의 설명 글 · 받는 피해 · 주는 피해 · 연격 실패 · 패링과 닷지의 창 · 패링 도우미 소리 · 평타의 에너지 · 템페스트의 회복 · 넉다운 뒤의 스페이스바 · 보스 패턴의 빠르기.
quick 말고는 모두 패턴을 표의 틱으로 돌린다(level 이 #qk opt 를 0으로 둔다). 팩은 읽기만 한다. 이름을 붙이면 그 부분만 돈다(서로 기대지 않는다).
near = 홍련의 진짜 공격(a1)에 맞춘 닷지와 F 를 누른 틱마다: 몇 분 걸린다."""
import re, time
from full import *
T0 = time.process_time(); OK = []; FN = DP / 'data/rlk/function'; PARTS = sys.argv[2:] or ['static', 'hover', 'derive', 'taken', 'fail', 'windows', 'dealt', 'energy', 'heal', 'kd', 'quick']
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i if not ok else '', flush=True)
def src(f): return (FN / (f + '.mcfunction')).read_text(encoding='utf-8')
def code(f): return [l for l in src(f).split('\n') if l.strip() and l[0] != '#']
NAME = {0: 'easy', 1: 'normal', 2: 'hard', 3: 'extreme', 4: 'mackerel'}
IN, OUT, FAIL, WIN = {0: 160, 1: 228, 2: 274, 3: 296, 4: 114}, {0: 130, 1: 100, 2: 100, 3: 100, 4: 150}, {0: 630, 1: 900, 2: 1080, 3: 1170, 4: 450}, {0: 4, 1: 4, 2: 3, 3: 3, 4: 5}; QK = {0: 10, 1: 10, 2: 10, 3: 21, 4: 10}          # QK: her patterns so many % faster than their tables; taken % · dealt % · the failed gauntlet (per mille of the health) · the perfect window (ticks); tier 2 ends 3 later, tier 1 and the loose dodge 4 after that

if 'static' in PARTS:
    own = {'#stIn tmp', '#stOut tmp', '#parW3 tmp', '#parW2 tmp', '#parW1 tmp', '#parGap tmp', '#dgPW tmp', '#dgLW tmp', '#lvIn opt', '#lvOut opt', '#cue opt', '#qk opt'}; bad = {}
    for p in FN.rglob('*.mcfunction'):
        f = p.relative_to(FN).as_posix()[:-11]
        for m in re.finditer(r'^[^#\n]*scoreboard players (?:set|add|remove|reset|operation) (#\w+ \w+)', p.read_text(encoding='utf-8'), re.M):
            if (m[1] in own and f != 'diff/apply') or (m[1] == '#lv opt' and f not in ('diff/apply', 'diff/set')): bad.setdefault(f, []).append(m[1])
    ck('the numbers of the difficulty are written in diff/apply only, the level in diff/set and diff/apply', not bad, bad)
    l = code('load'); i = {k: next((j for j, x in enumerate(l) if x == k), None) for k in ('scoreboard objectives add opt dummy', 'scoreboard players set #100 tmp 100', 'function rlk:diff/apply', 'function rlk:player/sk/load')}
    ck('load: the objective, the constant 100, diff/apply, then the skills', None not in i.values() and list(i.values()) == sorted(i.values()), i)
    bad = sorted(p.relative_to(FN).as_posix() for p in FN.rglob('*.mcfunction') if re.search(r'objectives remove opt$|players reset \*( opt)?$', p.read_text(encoding='utf-8'), re.M)); ck('only uninstall takes the objective away', bad == ['uninstall.mcfunction'], bad)
    cue = code('boss/scarlet/fx/snd/parry_cue'); ck('the helper sound: one line, on the two easy levels only', len(cue) == 1 and cue[0].startswith('execute if score #cue opt matches 1 run playsound '), cue)

if 'hover' in PARTS:
    l = code('settings/lv_say'); tip = {m[1]: (m[2], m[3].split('\\n')) for m in re.finditer(r'\{text:"([^"]+)",color:"\$\((n\d)\)",click_event:\{action:"run_command",command:"/trigger rlkSet set \d"\},hover_event:\{action:"show_text",value:\{text:"([^"]+)"', l[0])}
    pct = lambda v: f'{v - 100:+d}%'; back = {n: round(IN[n] * 100 / IN[1]) for n in NAME}
    want = {'간고등어': ('n4', [f'받는 피해 {pct(back[4])}', f'주는 피해 {pct(OUT[4])}', '패링 · 닷지 판정 1틱 더 여유로움', '패링 도우미 소리']), '쉬움': ('n0', [f'받는 피해 {pct(back[0])}', f'주는 피해 {pct(OUT[0])}', '패링 도우미 소리']), '보통': ('n1', ['기본 난이도']), '어려움': ('n2', [f'받는 피해 {pct(back[2])}', '패링 · 닷지 판정 1틱 더 빡빡함']),
            '극한': ('n3', [f'받는 피해 {pct(back[3])}', '패링 · 닷지 판정 1틱 더 빡빡함', f'보스 패턴 속도 {pct(round((100 + QK[3]) * 100 / (100 + QK[1])))}'])}
    ck('the settings line: one line, a description over each of the five names, with the numbers of diff/apply', len(l) == 1 and tip == want, tip)
    red = [re.search(r'lv opt matches (\d) run data modify storage rlk:skin lv\.n(\d) set from storage rlk:skin lv\.r$', x) for x in code('settings/lv')]; ck('the present one is red', [m.groups() for m in red if m] == [(str(k), str(k)) for k in range(5)], code('settings/lv'))

s, pl = begin(); me = ('e', pl.id)
def ctx(e=None): e = e or pl; return Ctx(e, tuple(e.pos), tuple(e.rot))
def sk(h, v=None): return (s.sc(h, 'sk') or 0) if v is None else s.setsc(h, 'sk', v)
def T(h, v=None): return s.sc(h, 'tmp') if v is None else s.setsc(h, 'tmp', v)
def P(o, v=None): return (s.sc(me, o) or 0) if v is None else s.setsc(me, o, v)
def B(o, v=None): b = H.body_of(s); return s.sc(('e', b.id), o) if v is None else s.setsc(('e', b.id), o, v)
for l in ('player/sk/load', 'player/hud/setup'): s.call('rlk:' + l, C0)
for k, v in (('#4', 4), ('#10', 10), ('#neg1', -1), ('#100', 100), ('#1000', 1000)): T(k, v)
s.setsc('#c10000', 'view', 10000); H.hold(s, True); HITS = []; _call = s.call
def call(fid, c, macro=None):          # every hit of hers that lands: (damage before the difficulty, health lost)
    if fid != 'rlk:combat/apply' or c.ex is not H.body_of(s): return _call(fid, c, macro)
    h, d = B('mhpC'), T('#dmg'); r = _call(fid, c, macro); HITS.append((d, h - B('mhpC'))); return r
s.call = call
def level(n, quick=False):
    s.call('rlk:diff/set', C0, {'n': n})
    if not quick: s.setsc('#qk', 'opt', 0)          # the ticks of the tables
CR = [0]
def ready(dist=2.6, be=32, bu=0, wait=45):
    s.call('rlk:player/sk/cut', ctx()); H.place_player(s, 880.5, 8.5 + dist); H.place_body(s, 880.5, 8.5); pl.rot = [180.0, 0.0]; P('curHealth', 268); P('dashInvT', 0); B('mhpC', B('mhpM'))
    for _ in range(wait): tick(s)
    sk('#lay', 0); sk('#od', 0); HITS.clear(); sk('#be', be); sk('#bu', bu); s.log.clear(); P('comboStep', 0); P('atkCD', 0); P('critChance', CR[0])
def run(n, f=lambda k: {}):
    out = []
    for k in range(n): tick(s, **f(k)); out.append(dict(id=sk('#id'), be=sk('#be'), kd=sk('#kd'), hp=P('curHealth'), inv=P('dashInvT')))
    return out
def burst(n): sk('#lay', -3); sk('#layS', -3); tick(s, slot=n % 4); tick(s, slot=n - 1); HITS.clear(); s.log.clear(); tick(s, keys='p'); assert sk('#id') == n + 4, (n, sk('#id'))
def now(): return s.t - (s.sc('#btAdj', 'cb') or 0)
def quiet():
    for o, v in (('parAt', -1000000), ('parHit', -1000000), ('dgAt', -1000000), ('dashInvT', 0), ('curHealth', 268)): P(o, v)
    for k in ('#sa', '#kd', '#hitStr'): sk(k, 0)
    for k in ('#btInv', '#btK'): s.setsc(k, 'cb', 0)

if 'derive' in PARTS:
    def got(): return [T(k) for k in ('#stIn', '#stOut', '#parW3', '#parW2', '#parW1', '#dgPW', '#dgLW', '#parGap')] + [s.sc(k, 'opt') for k in ('#lv', '#cue', '#qk')]
    def want(n): w = WIN[n]; return [IN[n], OUT[n], w, w + 3, w + 7, w, w + 4, 7 if n == 3 else 8, n, int(n in (0, 4)), QK[n]]
    for n in NAME: level(n, True); ck(f'{NAME[n]}: the numbers', got() == want(n), (got(), want(n)))
    for v in (-1, 5, 99): s.setsc('#lv', 'opt', v); s.call('rlk:diff/apply', C0); ck(f'a level that is none ({v}) becomes normal', got() == want(1), got())
    for n in (3, 0, 4, 2, 2, 4, 1, 1): level(n, True)
    ck('back and forth, and the same one twice: the same numbers', got() == want(1), got())
    snd = []
    for n in NAME: level(n); s.sounds.clear(); [s.cmd(split(l), ctx()) for l in code('boss/scarlet/fx/snd/parry_cue')]; snd.append(len(s.sounds))
    ck('the helper sound: easy and mackerel only', snd == [1, 0, 0, 0, 1], snd)

if 'taken' in PARTS:
    def boss(pct, par=0, sa=0):          # one hit of hers of pct %, F in the first tick of tier par
        quiet(); b = H.body_of(s); sk('#sa', sa)
        if par: P('parAt', now() - T('#parW3' if par == 2 else '#parW2'))
        for k, v in (('#mbHitPct', pct), ('#mbKB', 0), ('#mbKBDir', 0), ('#mbSrc', 0), ('#mbHitStr', 0), ('#mbNoDodge', 0), ('#mbNoParry', 0), ('#mbCine', 0)): s.setsc(k, 'mb', v)
        s.call('rlk:mboss/hurt', Ctx(b, tuple(b.pos), tuple(b.rot))); r = 268 - P('curHealth'); t = T('#parT'); quiet(); assert t == par, (pct, par, t); return r
    TAB = {31: [9, 13, 16, 17, 6], 37: [9, 13, 16, 17, 6], 42: [11, 15, 19, 20, 7], 54: [16, 22, 27, 29, 11], 61: [17, 25, 30, 32, 12], 100: [33, 47, 57, 62, 23]}          # her tiers T1 TC T2 T3 T4, and 100 % (12-29: atkMul 165)
    MOB = {20: [25, 36, 43, 47, 18], 30: [38, 54, 65, 71, 27], 40: [51, 72, 87, 94, 36], 5: [6, 9, 10, 11, 4]}                                                        # chaser and elite, the two swordsmen, half a heart of the game's own damage
    ready(); a, m, red = {k: [] for k in TAB}, {k: [] for k in MOB}, []
    for n in NAME:
        level(n)
        for p in TAB:
            f = boss(p); a[p].append(f); x = (boss(p, 2), boss(p, 1), boss(p, 0, 1))
            if x != (max(1, f // 5), max(1, f // 2), max(1, f // 2)): red.append((n, p, f, x))
        for r in MOB: quiet(); m[r].append(hurt(s, r)); quiet()
    ck('one hit of hers at the five levels', a == TAB, a); ck('one hit of the field mobs', m == MOB, m); ck('tier 2 / tier 1 / armour: a fifth / half / half of it, at least 1', not red, red)

if 'fail' in PARTS:
    ready(); b = H.body_of(s); r, w = [], []
    for n in NAME:
        level(n)
        for hp in (268, 100, 1):
            quiet(); P('curHealth', hp); s.setsc('#mbCine', 'mb', 0); s.call('rlk:boss/scarlet/ult/fail60', Ctx(b, tuple(pl.pos), tuple(pl.rot))); r.append(hp - P('curHealth')); w.append(min(hp - 1, 268 * FAIL[n] // 1000))
    quiet(); ck('the failed gauntlet at 60 %: its share of the full health, never the last point', r == w, (r, w))

if 'windows' in PARTS:
    def judge(cls, np=0, by=0):          # by 0: no attacker named (tag rlk_hc_atk): a perfect parry would take her balance, and a groggy boss takes more
        if by: H.body_of(s).tags.add('rlk_hc_atk')
        for k, v in (('#hcK', 1), ('#hcC', cls), ('#hcNP', np), ('#hcND', 0), ('#dodged', 0)): T(k, v)
        s.call('rlk:player/def/judge', ctx()); r = (T('#dodged') or 0, T('#parT') or 0, T('#pdg') or 0); s.call('rlk:player/def/beat/reset', ctx()); return r
    ready()
    for n in NAME:
        level(n); par, dg, np = [], {0: [], 1: [], 2: []}, []
        for a in range(-1, 14): quiet(); P('parAt', now() - a); par.append(judge(2)[1])
        for c in dg:
            for a in range(-1, 10): quiet(); P('dgAt', now() - a); r = judge(c, 0, 1); dg[c].append(2 if r[2] else r[0])
        for a in range(5): quiet(); P('parAt', now() - a); np.append(judge(2, 1)[1])
        k = WIN[n]; fill = lambda x, m: (x + [0] * m)[:m]
        ck(f'{NAME[n]}: F pressed -1 .. 13 ticks before the hit: tiers', par == fill([0] + [3] * k + [2] * 3 + [1] * 4, 15), par)
        ck(f'{NAME[n]}: a dodge -1 .. 9 ticks before it: perfect; then the loose one of mobs and elites, never hers', dg == {c: fill([0] + [2] * k + [1] * (4 if c < 2 else 0), 11) for c in dg}, dg)
        ck(f'{NAME[n]}: F against a blow that cannot be parried does nothing', np == [0] * 5, np)
    quiet(); ready()          # a perfect dodge that was only judged still carries the body away in the next ticks

if 'dealt' in PARTS:
    ATK, NUM, RM = P('atk'), {1: 0, 2: 1, 3: 2, 4: 3}, 8; C1 = {'basic': ([100, 100, 110, 140], 1), 1: ([160, 160, 200, 340], 1), 2: ([460, 300], 1), 3: ([240, 240], 1), 4: ([150, 150, 240], 0), 'b1': ([900], 1), 'b2': ([1200], 1), 'b3': ([250], 2), 'b4': ([78] * 10 + [910], 1)}
    def again(n, a): return lambda k: dict(rc=True) if k == 0 else dict(rc=True, slot=RM) if k == a else dict(slot=NUM[n]) if k == a + 2 else {}
    def fight1(w, od):
        if w == 'basic': ready(1.8); sk('#od', od); run(26, lambda k: dict(lc=True))
        elif isinstance(w, int):
            ready(3.0 if w == 4 else 2.6); tick(s, slot=w % 4); tick(s, slot=w - 1); HITS.clear(); sk('#od', od)
            run(110, (lambda k: dict(rc=k < 12 and k % 4 == 0)) if w == 3 else again(w, 12))          # 3: the button held = the two kicks
        else: ready(bu=32); sk('#od', od); burst(int(w[1])); run(112)
        return list(HITS)
    for n, cr, od in ((1, 0, 0), (0, 0, 0), (4, 0, 0), (1, 100, 5000)):
        level(n); CR[0] = cr; bad = {}
        for w, (co, buff) in C1.items():
            d = [ATK * (c * 135 // 100 if buff == 2 or (od and buff) else c) // 100 for c in co]; d = [x * 150 // 100 for x in d] if cr else d; g = fight1(w, od)
            if g != [(x, (x * OUT[n] + 50) // 100) for x in d]: bad[w] = (g, d)
        ck(f'{NAME[n]}' + (', every hit critical, overdrive' if cr else '') + f': every hit of the combo and the eight skills takes {OUT[n]} % of its damage, rounded', not bad, bad)
    CR[0] = 0; level(1); ready(1.8); B('grgT', 200); run(8, lambda k: dict(lc=k == 0)); g = HITS[:1]; B('grgT', 0); ck('a groggy boss: x 130 % first, then the difficulty', g == [(22, (22 * 130 // 100 * OUT[1] + 50) // 100)], g)

if 'energy' in PARTS:
    r = []
    for n in NAME: level(n); ready(1.8, be=0); o = run(27, lambda k: dict(lc=True)); r.append((o[-1]['be'], len(HITS)))
    ck('one combo of four: 2 beta squares everywhere (the 2nd and the 4th hit)', r == [(2, 4)] * 5, r)
    r = []
    for n in NAME: level(n); ready(be=0); s.call('rlk:player/en/pp', ctx()); r.append(sk('#be'))
    ck('a perfect parry: 2 beta squares everywhere', r == [2] * 5, r)

if 'heal' in PARTS:
    r = []; w = [0] + [268 * k // 10000 for k in [135 * (j + 1) for j in range(10)] + [1575]]; w = [b - a for a, b in zip(w, w[1:])]
    for n in (0, 3, 4): level(n); ready(bu=32, wait=60); P('curHealth', 100); burst(4); o = run(112); hp = [100] + [x['hp'] for x in o]; r.append([b - a for a, b in zip(hp, hp[1:]) if b != a])
    ck("템페스트: 15.75 % of the health in all, the same at every level", r == [w, w, w] and sum(w) == 42, (r, w))

if 'kd' in PARTS:
    def fall():
        sk('#hitStr', 1); e = Ent('minecraft:marker', tuple(pl.pos), (0.0, 0.0), ['rlk_plkb_source']); s.ents.append(e)
        for k, v in (('#hcK', 1), ('#hcC', 0), ('#hcNP', 0), ('#hcND', 0), ('#cmDmg', 60), ('#cmKB', 5)): T(k, v)
        H.body_of(s).tags.add('rlk_hc_atk'); s.call('rlk:player/hit_in', ctx()); e.alive = False; s.ents = [x for x in s.ents if x.alive]
    r = {}
    for p in (6, 7, 10, 14, 15, 16, 17, 23, 'hold', None):          # Space pressed p ticks after the hit (one tick), held from the start, never
        ready(wait=12); fall(); o = run(60 if p else 160, lambda k: dict(keys='j' if p == 'hold' or k + 1 == p else '')); up = next((k + 1 for k, x in enumerate(o) if x['kd'] == 4), None)
        r[p] = (up, next((k + 1 for k, x in enumerate(o) if x['kd'] == 0), None), next((k + 1 for k, x in enumerate(o[:up or 200]) if x['inv'] == 0), None))
    ck('Space after a knockdown: from tick 16 on (14 before 12-24g), a press from tick 7 on is kept', {p: r[p][:2] for p in r if isinstance(p, int)} == {6: (None, None), **{p: (max(16, p), max(16, p) + 13) for p in (7, 10, 14, 15, 16, 17, 23)}}, r)
    ck('held: up at 16, not one tick without protection; never pressed: protected to 16, up slowly after 100 ticks', r['hold'] == (16, 29, None) and r[None] == (None, 148, 17), r)

if 'quick' in PARTS:
    PT = lambda: H.hr(s, '#pt') or 0; HZ = []; _c2 = s.call
    def c2(fid, c, macro=None):
        if fid == 'rlk:mboss/hurt' and (H.hr(s, '#pat') or 0): HZ.append((s.t, PT()))
        return _c2(fid, c, macro)
    s.call = c2
    def play(n, q, pid, limit=260):          # one pattern of hers: (ticks to its end, [(tick, pattern tick)], [(tick, pattern tick) of each blow])
        level(n, q); ready(2.6, wait=60); H.start_pattern(s, pid); HZ.clear(); t0 = s.t; rows = []
        for _ in range(limit):
            tick(s); P('curHealth', 268)
            if (H.hr(s, '#pat') or 0) == 0: break
            rows.append((s.t - t0, PT()))
        return s.t - t0, rows, [(t - t0, k) for t, k in HZ]
    for pid, nm in ((1, 'a1'), (3, 'a3'), (9, 'd4'), (10, 'tri'), (11, 'rings'), (18, 'q')):          # q: she is hidden for a while
        slow, r0, h0 = play(1, False, pid); ck(f'{nm}: the ticks of its table: one step each', {b[1] - a[1] for a, b in zip(r0, r0[1:])} == {1} and h0, (slow, h0))
        for n in (1, 3):
            f = 1 + QK[n] / 100; fast, r, h = play(n, True, pid); d = [b[1] - a[1] for a, b in zip(r, r[1:])]
            ck(f'{nm}, {NAME[n]}: {slow} ticks in {fast} (x {f:.2f}), never more than two steps in a tick', set(d) == {1, 2} and abs(fast - slow / f) <= 1.5 and abs(sum(x == 2 for x in d) - fast * QK[n] / 100) <= 1.5, (slow, fast, d))
            ck(f'{nm}, {NAME[n]}: the same blows at the same ticks of the pattern, each earlier in the same ratio', [k for _, k in h] == [k for _, k in h0] and all(abs(b - a / f) <= 1.1 for (a, _), (b, _) in zip(h0, h)), (h0, h))
    ready(wait=2); level(3, True); t = [s.sc('#clk', 'hr')]
    for _ in range(40): tick(s); t.append(s.sc('#clk', 'hr'))
    ck('resting: one step a tick', {b - a for a, b in zip(t, t[1:])} == {1}, t)
    at = play(1, False, 1)[2][0][1]; out = []
    for a in range(0, 4):          # F so many ticks before the blow: a perfect parry on extreme, then the world stands still in the pose of the contact
        level(3, True); ready(2.6, wait=60); H.start_pattern(s, 1); seen = []; held = False
        for _ in range(60):
            f = PT() + 1 >= at - a and not held; held = held or f; tick(s, f=f); seen.append((PT(), s.sc('#btK', 'cb') or 0))
            if seen[-1][1]: break
        hold = []
        for _ in range(4): tick(s); hold.append(PT())
        out.append((seen[-1][0], sorted(set(hold)), seen[-1][1]))
    ck('a perfect parry: no second step in its tick, the clock stands at the blow', sum(x[2] == 1 for x in out) >= 2 and all(x[:2] == (at, [at]) for x in out if x[2] == 1), out)
    s.call = _c2; level(1)

if 'near' in PARTS:
    for n in NAME:
        level(n); s.look = ('rlk:player/def/pd', 'rlk:player/def/par1', 'rlk:player/def/par2', 'rlk:player/def/par3'); r = {}
        for key, ages in (('q', range(-1, 7)), ('f', range(-1, 14))):
            for a in ages:
                ready(wait=60); H.start_pattern(s, 1); s.log.clear()
                for _ in range(40):
                    tick(s, **{key: (H.hr(s, '#pt') or 0) + 1 == 14 - a})
                    if (H.hr(s, '#pt') or 0) >= 20: break
                r[key, a] = next((x[1][-4:].lstrip('f/') for x in s.log if re.fullmatch(r'player/def/(pd|par\d)', x[1])), '')
        k = WIN[n]; w = {('q', a): 'pd' if 0 <= a < k else '' for a in range(-1, 7)} | {('f', a): 'par3' if 0 <= a < k else 'par2' if k <= a < k + 3 else 'par1' if k + 3 <= a < k + 7 else '' for a in range(-1, 14)}
        ck(f'{NAME[n]}: her cut a1 (tick 14), a dodge or F so many ticks before it', r == w, {x: (r[x], w[x]) for x in w if r[x] != w[x]})
print('errors', dict(list(s.errors.items())[:6]) if s.errors else 'none'); print(f'{sum(OK)}/{len(OK)}  {time.process_time() - T0:.0f}s'); sys.exit(not all(OK))
