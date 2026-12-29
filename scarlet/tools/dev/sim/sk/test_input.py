"""test_input.py [<pack>]: 스킬의 입력 「우클릭 + 숫자」 · 「왼쪽 Alt + 숫자」와 닷지 키(왼쪽 Shift)(tools/dev/plan/split/skills.md 3절, README 11.8 의 두 키 설정). 팩은 읽기만 한다. 가벼운 틱: 입력(player/def/input)과
스킬의 시계(player/sk/tick)만 돌고 적은 멀리 있다. 나머지는 test_skill.py · test_burst.py.
뒤에 붙인 이름(beta9 beta1 beta burst9 burst1 burst dodge)의 부분만 돈다: 한꺼번에 돌리면 빠르다."""
import json, random, time
from full import *
T0 = time.process_time(); OK = []
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i if not ok else '')
s, pl = begin(); me = ('e', pl.id)
def ctx(): return Ctx(pl, tuple(pl.pos), tuple(pl.rot))
def sk(h, v=None): return (s.sc(h, 'sk') or 0) if v is None else s.setsc(h, 'sk', v)
def P(o, v=None): return (s.sc(me, o) or 0) if v is None else s.setsc(me, o, v)
for l in ('player/sk/load', 'player/hud/setup', 'player/hotbar/place'): s.call('rlk:' + l, C0 if 'hotbar' not in l else ctx())
for k, v in (('#4', 4), ('#10', 10), ('#neg1', -1), ('#100', 100), ('#1000', 1000)): s.setsc(k, 'tmp', v)
H.place_player(s, 880.5, 40.5); s.ents = [e for e in s.ents if e is pl or 'atkBlock' in e.tags]
CM = [split(l) for l in PRE + ['execute as @a[tag=player] at @s run function rlk:player/sk/tick']]; SH = [e for e in s.ents if 'atkBlock' in e.tags]
if not SH: SH = [Ent('interaction', tuple(pl.pos), (0.0, 0.0), ['atkBlock'])]; s.ents += SH
def tk(rc=False, slot=None, keys='', lc=False, q=False):
    s.t += 1; s.keys = {INPUT.get(k, k) for k in keys}          # (the key settings of full.py: RLK_KEYS)
    if slot is not None: s.slot = SLOT[0] = slot
    if q: drop(s)          # the dodge key
    if rc: SH[0].data['interaction'] = {'timestamp': s.t}
    if lc: P('lcSeen', s.t)          # a left click is known before the functions of its tick (combat/input/attack_event)
    for l in CM: s.cmd(l, C0)
    for o in ('dashMoveT', 'dashCool', 'dashInvT', 'atkCD'):          # the clocks of player/tick that a dodge or an attack starts
        if P(o) >= 1: P(o, P(o) - 1)
def run(n, f=lambda k: {}):
    out = []
    for k in range(n): tk(**f(k)); out.append(dict(id=sk('#id'), st=sk('#st'), t=sk('#t'), be=sk('#be'), rdy=sk('#rdy')))
    return out
def ready(slot=5, be=32, lay=0):          # nothing runs, no key was pressed lately; lay = what is known of the key setting
    s.call('rlk:player/sk/cut', ctx()); tk(slot=slot); run(12); sk('#be', be); sk('#lay', lay); s.log.clear()
def first(o, **kw): return next((k for k, x in enumerate(o) if all(x[a] == b for a, b in kw.items())), None)
def starts(o): return [k for k in range(len(o)) if o[k]['id'] and (k == 0 or not o[k - 1]['id'] or (o[k]['t'] == 1 and o[k - 1]['t'] != 1))]
# the two key settings of README 11.8: the hotbar slot (0 = first) of the right button and of each number. Two keys of one client tick: the higher slot wins
SET = {'9': (8, {1: 0, 2: 1, 3: 2, 4: 3}), '1': (0, {1: 8, 2: 7, 3: 2, 4: 3})}; LAY = {'9': -3, '1': 5}
def play(w, R=(), N=(), hold=3, more=lambda k: {}):
    """R = the ticks the right button goes down (each held for `hold` ticks), N = [(tick, number)]"""
    rm, num = SET[w]
    def f(k):
        d = dict(more(k)); sl = [rm] if k in R else []; sl += [num[n] for t_, n in N if t_ == k]
        if any(r <= k < r + hold and (k - r) % 4 == 0 for r in R): d['rc'] = True
        if sl: d['slot'] = max(sl)
        return d
    return f
ALL = (1, 2, 3, 4)
PARTS = sys.argv[2:] or ['beta9', 'beta1', 'beta', 'burst9', 'burst1', 'burst', 'dodge']          # they do not depend on each other: run them at the same time
for w, name in [(w, n) for w, n in (('9', 'right button = slot 9'), ('1', 'right button = slot 1')) if 'beta' + w in PARTS]:
    L, (rm, num) = LAY[w], SET[w]
    r = [(ready(slot=0), run(30, play(w, (0,), [(2, n)])))[1] for n in ALL]
    ck(f'{name}: the button, then the number: that skill in the tick of the number, from the very first command', [first(o, id=n) for n, o in zip(ALL, r)] == [2] * 4 and all(o[-1]['be'] == 24 for o in r), [(starts(o), o[-1]['be']) for o in r])
    r = []
    for g in range(0 if w == '1' else 1, 9): ready(lay=L); o = run(40, play(w, (0,), [(g, 2)], hold=8)); r.append(first(o, id=2))
    ck(f'{name}: any gap between the two', r == list(range(0 if w == '1' else 1, 9)), r)
    r = []
    for n in ALL:
        ready(lay=L); run(60, play(w, (0,), [(2, n)])); sk('#be', 32); r.append(starts(run(140, play(w, (5, 60, 70, 74, 79, 100), hold=1))) + starts(run(100, play(w, (0,), hold=90))))
    ck(f'{name}: the button alone, tapped or held, never fires', not any(r) and sk('#be') == 32, (r, sk('#be')))
    ready(lay=L); o = run(150, play(w, (0,), [(2, 1)], hold=140)); ck(f'{name}: a command with the button kept down: the skill once, no follow-up, no repeat', starts(o) == [2] and first(o, st=1) is None and o[-1]['be'] == 24, (starts(o), o[-1]['be']))
    bad = {}
    for n in (1, 2, 4):
        for b, g in ((7, 1), (7, 4), (12, 2), (18, 1), (24, 2), (30, 4), (33, 1)) + (((8, 0), (20, 0), (34, 0)) if w == '1' else ()):
            ready(lay=L); o = run(75, play(w, (0, b), [(2, n), (b + g, n)])); a = first(o, st=1)
            if a is None or a > max(b + g, 24) or o[-1]['be'] != 24: bad[n, b, g] = (a, o[-1]['be'])
    ck(f'{name}: the same command again, during the skill or inside its grace: the follow-up, free', not bad, bad)
    ready(lay=L); o = run(110, play(w, (0, 50), [(2, 1), (52, 1)])); ck(f'{name}: the same command after the grace: a new skill', starts(o) == [2, 52] and first(o, st=1) is None and o[-1]['be'] == 16, (starts(o), o[-1]['be']))
    r = []
    for g in (1, 4, 9, 12): ready(lay=L); o = run(40, play(w, (g,), [(0, 2)])); r.append(first(o, id=2))
    ck(f'{name}: the number first, the button within half a second: that skill; later: nothing', r == [1, 4, 9, None], r)
    ready(slot=2); o = run(90, play(w, (2, 52), [(0, 1), (50, 1)])); ck(f'{name}: the number first from the very first command', starts(o) == [2, 52], starts(o))
    ready(lay=L); o = run(120, play(w, (0,), [(2, 1), (12, 2)], hold=110)); ck(f'{name}: another number while the button stays down: that skill after the first', first(o, id=2) in (27, 28) and first(o, st=1) is None and o[-1]['be'] == 16, (starts(o), o[-1]['be']))
    ready(lay=L); o = run(120, play(w, (2,), [(0, 1), (12, 1)], hold=110)); ck(f'{name}: both keys kept down (the keyboard repeats the number): no follow-up', starts(o) == [2] and first(o, st=1) is None, starts(o))
    ready(lay=L); o = run(120, lambda k: {**play(w, (0,), [(2, 1)], hold=1)(k), **(dict(rc=True) if k in (4, 8, 14, 17, 23, 29, 33) else {})}); ck(f'{name}: the signals of a held button come late or early (lag): no follow-up', first(o, st=1) is None and o[-1]['be'] == 24, (starts(o), o[-1]['be']))
    ready(lay=L); o = run(60, lambda k: {0: dict(slot=rm), 1: dict(rc=True), 20: dict(slot=rm), 21: dict(rc=True)}.get(k, {})); a = starts(o); ready(lay=L); o = run(60, lambda k: {0: dict(slot=rm), 1: dict(rc=True), 2: dict(slot=num[2])}.get(k, {}))
    ck(f'{name}: the slot of the button seen a tick before its click: nothing alone, the skill with a number', not a and first(o, id=2) == 2, (a, first(o, id=2)))
    r = []
    for n in ALL: ready(lay=L); o = run(60, lambda k: {0: dict(rc=True, slot=num[n]), 24: dict(rc=True)}.get(k, {})); r.append((first(o, id=n), first(o, st=1)))
    ck(f'{name}: the click and the number read in one server tick: that skill, and again', [x[0] for x in r] == [0] * 4 and [x[1] is not None for x in r] == [True, True, False, True], r)
    r = []
    for x in ('p', ''): ready(lay=L); o = run(80, lambda k: {**play(w, (10,), [(12, 2)])(k), 'keys': 'p' if k < 9 and x else '', **({'slot': {'9': 7, '1': 1}[w]} if k == 1 and x else {})}); r.append(starts(o))
    ck(f'{name}: right after the burst key was held (its slot: {8 if w == "9" else 2})', r == [[12], [12]], r)
    r = []
    for g in (0, 1, 3, 9, 10, 11, 12): ready(lay=L); o = run(80, lambda k: {**play(w, (10,), [(12, 2)], hold=20)(k), 'q': k == g}); r.append(starts(o))
    ck(f'{name}: a dodge before the command or in the middle of it: that skill, after the dodge', all(len(x) == 1 and 12 <= x[0] <= 18 for x in r), r)
if 'beta' in PARTS:
    ready(); o = run(60, play('9', (0, 20), [(0, 2), (20, 2)])); ck('slot 9, both keys in one client tick: the number is lost, nothing fires (README 11.8)', not starts(o) and o[-1]['be'] == 32)
    r = [(ready(lay=5), run(30, play('1', (0,), [(0, n)])))[1] for n in ALL]; ck('slot 1, both keys in one client tick: the skill', [first(o, id=n) for n, o in zip(ALL, r)] == [0] * 4, [starts(o) for o in r])
    for lay in (5, 0):
      for lag in (0, 1, 2): ready(lay=lay); o = run(80, lambda k: dict(rc=k in (0, 4, 8), keys='p' if 5 <= k <= 6 else '', **({0: {'slot': 0}, 5 + lag: {'slot': 1}}.get(k, {})))); ck(f'slot 1: the burst key (slot 2, {lag} ticks after the key) with the button down is no number' + (' (setting not known yet)' if not lay else ''), not starts(o), starts(o))
    ready(lay=5); r = []
    for n in (1, 3, 1, 4, 1, 2, 1, 3, 1, 4, 1, 3): sk('#be', 32); r.append(starts(run(56, play('1', (0,), [(0, n)]))))
    ck('slot 1, always both keys in one client tick, twelve in a row: each one its skill', r == [[0]] * 12, r)
    ready(lay=5); r = []
    for n in (1, 3, 1, 2, 1, 4, 1, 3): sk('#be', 32); r.append(starts(run(56, lambda k: {0: dict(slot=0), 1: dict(rc=True), 3: dict(slot=SET['1'][1][n])}.get(k, {}))))
    ck('slot 1, always seen a tick before its click, eight in a row: each one its skill, the setting stays known', r == [[3]] * 8 and sk('#lay') == 5, (r, sk('#lay')))
    r = []
    for n in ALL: ready(lay=0); o = run(56, play('1', (0,), [(4, n)], hold=8)); r.append((starts(o), sk('#id') or first(o, id=n)))
    for n in ALL: ready(slot=0, lay=0); r.append((starts(run(56, play('1', (0,), [(5, n)], hold=2))), n))
    ck('slot 1, never seen before: the number comes in the tick of the held signal, or after a short tap from the first slot', [x[0] for x in r] == [[4]] * 4 + [[5]] * 4, r)
    r = []
    for n in (1, 2, 3, 4): ready(lay=0); run(56, play('9', (0,), [(2, n)])); r.append(sk('#lay'))
    ck('slot 9 is known after one command', r == [-3] * 4, r)
    r = []
    for n in (1, 2, 3, 4): ready(lay=0); run(56, play('1', (0,), [(2, n)])); run(56, play('1', (0,), [(2, n)])); r.append(sk('#lay'))
    ck('slot 1 is known after two', all(x >= 2 for x in r), r)
    r = []
    for a, b, n in (('9', '1', 1), ('1', '9', 1), ('9', '1', 3), ('1', '9', 3)): ready(lay=LAY[a]); o = run(330, play(b, (0, 60, 120, 180, 240), [(2, n), (62, n), (122, n), (182, n), (242, n)])); sk('#be', 32); r.append([k for k in starts(o) if k >= 60])
    ck('the key setting is changed: known again from the third command on', all(x[-2:] == [122, 182] and len(x) <= 3 for x in r), r)
    ready(); o = run(120, lambda k: dict(lc=k in (0, 40), rc=k in (5, 45, 80, 84, 88, 100), **({0: {'slot': 8}, 40: {'slot': 8}, 7: {'slot': 0}, 47: {'slot': 0}}.get(k, {})))); ck('left button on slot 9, right button on none: the button + 1 works after an attack, the button alone does nothing', starts(o) == [7, 47], starts(o))
    ready(slot=0); o = run(160, lambda k: dict(rc=k in (0, 20, 40, 44, 48, 70, 110, 114), **({'slot': 1} if k == 72 else {}))); ck('no slot on the right button (the default keys): the button alone does nothing here either', starts(o) == [72], starts(o))
    ready(); o = run(40, lambda k: dict(rc=k in (0, 4, 8, 12, 16))); ck('the button held: she stands ready as long as it is down, then not', [x['rdy'] for x in o][1:20] == [1] * 19 and o[22]['rdy'] == 0 and not starts(o) and o[-1]['be'] == 32, [x['rdy'] for x in o])
    s.look = ('rlk:player/hud/no', 'rlk:char/motion/go/sk_ready'); ready(be=7); o = run(30, lambda k: dict(rc=k in (0, 4, 8))); ck('7 squares: the button alone: no stance, no blink', not s.log, s.log); ready(be=7, lay=-3); o = run(30, play('9', (0,), [(2, 1)])); ck('7 squares: the command: one blink, nothing taken', [x[1] for x in s.log] == ['player/hud/no'] and o[-1]['be'] == 7 and not starts(o), s.log); s.look = ()
    P('dthP', 1); ready(); o = run(60, play('9', (0, 20), [(2, 1), (22, 1)])); P('dthP', 0); ck('in the death room: nothing', not starts(o) and sk('#lay') == 0, (starts(o), sk('#lay')))
    R_ = random.Random(3); bad = []; n_ = 0
    for w in ('9', '1'):          # many commands at random: each one gives its skill or follow-up, and nothing comes by itself
        for _ in range(60):
            ready(lay=R_.choice((LAY[w], LAY[w], LAY[w] // 2 + (w == '1'))), slot=R_.randrange(9)); n = R_.choice(ALL); g = R_.choice((1, 1, 2, 3, 5) if w == '9' else (0, 1, 2, 3, 5)); h = R_.choice((1, 2, 3)); again = R_.choice((0, 9, 14, 60) if n != 3 else (0, 60)); n_ += 1
            if R_.random() < .25: o = run(60, play(w, (0,), hold=R_.choice((1, 5, 30)))); bad += [(w, 'alone', starts(o))] * bool(starts(o)); continue
            o = run(125 if again == 60 else 80, play(w, (0, again) if again else (0,), [(g, n)] + [(again + g, n)] * bool(again), hold=h)); a = (first(o, id=n), first(o, st=1) is not None, o[-1]['be'])
            want = (g, False, 24) if not again else (g, False, 16) if again == 60 or n == 3 else (g, True, 24)
            if a != want: bad.append((w, n, g, h, again, a, want))
    ck(f'{n_} random commands with both settings: each one its skill or its follow-up, nothing by itself', not bad, bad[:6])

# ---------------------------------------------------------------- 버스트 스킬: 왼쪽 Alt(버스트 키 = 「달리기」) + 숫자. 이 키만으로는 아무 일도 없다. 칸이 바뀌는 것은 키 입력보다 한 틱(0 ~ 2) 늦게 온다
SHS = {'9': 7, '1': 1}; COST = {1: 12, 2: 12, 3: 12, 4: 16}          # the slot of the burst key in the two settings
def alt(w, S=(), N=(), R=(), d=1, own=True, hr=3, more=lambda k: {}):
    """S = [(tick, how long)] the burst key, N = [(tick, number)], R = [(tick, how long)] the right button; d = the delay of a slot against the key"""
    rm, num = SET[w]
    def f(k):
        x = dict(more(k)); sl = [SHS[w] for t_, n in S if own and t_ + d == k] + [num[n] for t_, n in N if t_ + d == k]
        if any(t_ <= k < t_ + n for t_, n in S): x['keys'] = 'p'
        for t_, n in R:
            if t_ <= k < t_ + n and (k - t_) % 4 == 0: x['rc'] = True
            if k == t_: sl.append(rm)
        if sl: x['slot'] = max(sl)
        return x
    return f
def burst(o): return [(k, o[k]['id'] - 4) for k in starts(o) if o[k]['id'] >= 5]
def go(w, lay=None, slot=5, bu=32, be=32, layS=None, wait=40):          # nothing runs, no cooldown of a dodge
    ready(slot=slot, be=be, lay=LAY[w] if lay is None else lay); run(wait); sk('#bu', bu)
    if layS is not None: sk('#layS', layS)
    s.setsc('#kyP', 'opt', 1 if LAYOUT in 'CD' else 0); s.setsc('#kyQ', 'opt', 4); s.log.clear()          # which input the burst key gives is known
s.look = ('rlk:player/dash_go', 'rlk:player/hud/no'); LG = lambda: [x[1].split('/')[-1] for x in s.log]
for w, name in [(w, n) for w, n in (('9', 'right button = slot 9, Alt = slot 8'), ('1', 'right button = slot 1, Alt = slot 2')) if 'burst' + w in PARTS]:
    bad = {}
    for lay in ((LAY[w], 0) if w == '1' else (LAY[w],)):
        for d in (0, 1, 2):
            for g in (1, 2, 3, 5, 9):
                for n in ALL:
                    if not lay and n == 2 and g <= 2: continue          # the setting not known yet: slot 8 this early may be the burst key of the other setting
                    go(w, lay=lay, layS=0 if not lay else 3 if w == '1' else -3); o = run(24, alt(w, [(2, 14)], [(2 + g, n)], d=d))
                    if burst(o) != [(2 + g + d, n)] or sk('#bu') != 32 - COST[n] or LG() or o[-1]['be'] != 32: bad[lay, d, g, n] = (burst(o), sk('#bu'), LG())
    ck(f'{name}: Alt held, then the number: that burst skill in the tick of the number, no dodge', not bad, (len(bad), list(bad.items())[:5]))
    bad = {}
    for d in (0, 1, 2):
        for g in (1, 2, 3, 4):
            for n in ALL:
                go(w, layS=3 if w == '1' else -3); o = run(24, alt(w, [(6 + g, 6)], [(6, n)], d=d)); b = burst(o)
                if [x[1] for x in b] != [n] or b[0][0] != max(6 + g, 6 + d) or sk('#bu') != 32 - COST[n] or LG(): bad[d, g, n] = (b, sk('#bu'), LG())
    ck(f'{name}: the number first, Alt within four ticks: that burst skill, no dodge', not bad, (len(bad), list(bad.items())[:5]))
    go(w); o = run(40, alt(w, [(16, 6)], [(6, 1)])); ck(f'{name}: the number long before the Alt: nothing', not starts(o) and not LG(), (starts(o), LG()))
    r = []
    for n in ALL: go(w, layS=3 if w == '1' else -3); o = run(24, alt(w, [(4, 2)], [(6, n)])); r.append(burst(o))
    ck(f'{name}: the number right after the Alt was let go', r == [[(7, n)] for n in ALL], r)
    r = []
    for n in ALL: go(w, bu=COST[n] - 1); o = run(30, alt(w, [(2, 14)], [(6, n)])); r.append((burst(o), sk('#bu'), LG())); go(w, bu=COST[n] - 1); o = run(30, alt(w, [(8, 8)], [(6, n)])); r.append((burst(o), sk('#bu'), LG()))
    ck(f'{name}: one square short: one blink, nothing taken', r == [([], COST[n] - 1, ['no']) for n in ALL for _ in (0, 1)], r)
    bad = {}
    for sl in range(9):
        for hold in (1, 3, 30): go(w, slot=sl, layS=3 if w == '1' else -3); o = run(45, alt(w, [(2, hold)])); bad.update({(sl, hold): (starts(o), LG())} if starts(o) or LG() or sk('#bu') != 32 else {})
    ck(f'{name}: the Alt alone, tapped or held, from any slot: nothing', not bad, bad)
    r = []
    for n in ALL: go(w); o = run(40, alt(w, [(2, 30)], [(14, n)], [(12, 6)])); r.append((starts(o), first(o, id=n), sk('#bu')))
    ck(f'{name}: Alt kept down, then the right button and a number: the beta skill', r == [([15], 15, 32)] * 4, r)
    r = []
    for n in ALL: go(w, layS=3 if w == '1' else -3); o = run(60, alt(w, [(8, 20)], [(14, n)], [(2, 30)])); r.append((burst(o), sk('#bu')))
    ck(f'{name}: the right button kept down, then Alt and a number: the burst skill', r == [([(15, n)], 32 - COST[n]) for n in ALL], r)
    r = []
    for n in ALL: go(w, layS=3 if w == '1' else -3); o = run(60, alt(w, [(8, 20)], [(14, n)], [(2, 1)], more=lambda k: dict(rc=True) if k in (7, 8, 14, 15, 20) else {})); r.append((burst(o), sk('#bu')))
    ck(f'{name}: ... with the signals of the held button out of step (lag)', r == [([(15, n)], 32 - COST[n]) for n in ALL], r)
    r = []
    for n in ALL: go(w, layS=3 if w == '1' else -3); o = run(60, alt(w, [(10, 8)], [(13, n)], [(0, 3)])); r.append(burst(o)); go(w, layS=3 if w == '1' else -3); o = run(60, alt(w, [(16, 8)], [(2, 1), (19, n)], [(0, 4)])); r.append((first(o, id=1), burst(o), LG()))
    ck(f'{name}: asked for during a beta skill: when it ends, no dodge', all(r[2 * i] == [(14, i + 1)] and r[2 * i + 1][0] == 3 and r[2 * i + 1][1][0][1] == i + 1 and 24 <= r[2 * i + 1][1][0][0] <= 30 and r[2 * i + 1][2] == [] for i in range(4)), r)
    go(w, be=32, layS=3 if w == '1' else -3); o = run(70, alt(w, [(2, 60)], [(5, 1), (20, 3)])); ck(f'{name}: two numbers with the Alt kept down: one after the other', [x[1] for x in burst(o)] == [1, 3] and burst(o)[1][0] in range(41, 44) and sk('#bu') == 8, (burst(o), sk('#bu')))
    go(w, layS=3 if w == '1' else -3); p_ = [];
    for k in range(20): tk(**alt(w, [(3, 10)], (), [(8, 3)])(k)); p_.append(sk('#pnB'))
    ck(f'{name}: the burst panel while the Alt is the last one pressed', p_ == [0] * 3 + [1] * 5 + [0] * 12, p_)
if 'burst' in PARTS:
    r = []
    for n in ALL: go('1', layS=3); o = run(24, alt('1', [(4, 8)], [(4, n)])); r.append(burst(o))
    ck('Alt = slot 2: the Alt and the number in one client tick: that burst skill', r == [[(5, n)] for n in ALL], r)
    r = []
    for n in ALL: go('1', slot=SET['1'][1][n], layS=3); o = run(24, alt('1', [(4, 8)], [(4, n)])); r.append(burst(o))
    ck('... also when that slot was the one selected before (nothing changes): four ticks later', r == [[(8, n)] for n in ALL], r)
    r = []
    for n in ALL: go('1', slot=SET['1'][1][n], layS=3); run(110, alt('1', [(4, 8)], [(4, n)])); sk('#bu', 32); o = run(24, alt('1', [(4, 8)], [(4, n)])); r.append(burst(o))
    ck('... and the same burst once more in the same way', r == [[(8, n)] for n in ALL], r)
    r = []
    for n in ALL: go('9', layS=-3); o = run(24, alt('9', [(4, 8)], [(4, n)])); r.append((burst(o), LG()))
    ck('Alt = slot 8: both in one client tick: the number is lost, nothing goes (README 11.8)', r == [([], [])] * 4, r)
    r = []
    for n in ALL: go('1', slot=5, layS=3); o = run(24, lambda k: dict(slot=1 if k == 4 else SET['1'][1][n] if k == 6 else None)); r.append((burst(o), LG()))
    ck('the Alt only brushed (its slot comes, the key itself is never seen): nothing by itself, the number two ticks later that burst skill', r == [([(6, n)], []) for n in ALL], r)
    r = []
    for n in ALL: go('1', slot=5, layS=3); o = run(24, lambda k: dict(slot=1 if k == 6 else SET['1'][1][n] if k == 4 else None)); r.append((burst(o), LG()))
    ck('... with the number two ticks before it: that burst skill', r == [([(6, n)], []) for n in ALL], r)
    r = []
    for w, layS in (('1', 0), ('1', -3), ('9', -3), ('9', 3)): go(w, slot=5, layS=layS); o = run(24, lambda k: dict(slot=1 if k == 4 else None)); r.append((starts(o), LG(), sk('#bu')))
    ck('... slot 2 is no Alt as long as that is not known, and never with the right button on slot 9', r == [([], [], 32)] * 4, r)
    for w in ('9', '1'):          # the Alt is given no slot at all
        go(w, layS=0); r = []
        for k in range(6): run(24, alt(w, [(2, 5)], own=False)); run(24); sk('#bu', 32); o = run(60, alt(w, [(2, 8)], [(3, 2)] if w == '9' else [(3, 1)], own=False)); r.append([x[1] for x in burst(o)]); run(10, lambda k: dict(slot=5))
        ck(f'Alt without a slot (numbers of setting {w}): from the second time on, two keys 1 tick apart', all(x == [2 if w == '9' else 1] for x in r[1:]), r)
    go('1', lay=5, layS=0); r = []
    for k in range(3): o = run(60, alt('1', [(2, 5)])); r.append(sk('#layS')); run(10, lambda k: dict(slot=5))
    ck('the slot of the Alt is known after it was pressed twice', r[1] >= 2, r)
    r = []
    for n in ALL:          # nothing known at first; Alt three times; then the number before the Alt
        go('1', lay=0, layS=0)
        for _ in range(3): run(60, alt('1', [(2, 5)])); run(10, lambda k: dict(slot=5))
        sk('#bu', 32); o = run(24, alt('1', [(4, 8)], [(2, n)])); r.append([x[1] for x in burst(o)])
    ck('after the Alt was pressed three times the whole setting is known: the number before the Alt is that burst skill', r == [[n] for n in ALL], r)
    bad = {}
    for n in ALL:          # nothing is known of the keys (a new world): the number a little before the Alt
        for g in (1, 2, 3):
            if (n, g) == (2, 1): continue          # slot 8 in the tick of the Alt may be the Alt of the other setting
            go('1', lay=0, layS=0); o = run(24, alt('1', [(6 + g, 6)], [(6, n)])); b = burst(o)
            if [x[1] for x in b] != [n] or sk('#bu') != 32 - COST[n] or LG() or n < 3 and sk('#lay') < 2: bad[n, g] = (b, sk('#bu'), LG(), sk('#lay'))
    ck('nothing known of the keys: the number, then the Alt: that burst skill at the first try', not bad, bad)
    bad = {}
    for g in (1, 2, 3):          # ... and the right button of the other setting (slot 9, its signal in the same tick or one later) before the Alt is no number
        for late in (0, 1):
            if g > late: go('9', lay=0, layS=0); o = run(30, lambda k: dict(rc=k == 6 + late, slot=8 if k == 6 else 7 if k == 7 + g else None, keys='p' if 6 + g <= k < 12 + g else '')); bad.update({(g, late): (starts(o), LG())} if starts(o) or LG() or sk('#bu') != 32 else {})
    ck('... the right button of slot 9, then the Alt: nothing', not bad, bad)
    bad = {}
    for lay, layS in ((0, 0), (1, 2), (-1, 0)):          # setting (가) not known: the Alt goes to slot 8, the 2 pressed right after it to slot 2: not the Alt of the other setting
        go('9', lay=lay, layS=layS)
        for i, g in enumerate((1, 2, 1, 1)): sk('#bu', 32); o = run(50, alt('9', [(2, 8)], [(2 + g, 2)])); bad.update({(lay, layS, i): burst(o)} if [x[1] for x in burst(o)] != [2] else {}); run(10, lambda k: dict(slot=5))
        for sl in (5, 8, 0, 7, 7): run(30, lambda k: dict(slot=sl)); sk('#bu', 32); s.log.clear(); o = run(50, alt('9', [(2, 8)])); bad.update({(lay, layS, 'alone', sl): (starts(o), LG())} if starts(o) or LG() else {})
        go('9', lay=lay, layS=layS)
        for _ in range(4): run(30, lambda k: dict(slot=7)); sk('#bu', 32); run(50, alt('9', [(2, 8)], [(3, 2)]))          # ... with slot 8 selected before: it cannot be told, nothing is learned from it
        bad.update({(lay, layS, 'from 8'): (sk('#lay'), sk('#layS'))} if sk('#lay') > 1 else {})
    ck('Alt = slot 8 and nothing known: the 2 right after the Alt is a 2, the Alt alone stays nothing', not bad, bad)
    s.look = (); R_ = random.Random(8); bad = []; n_ = 0
    for w in ('9', '1'):
        for _ in range(60):
            go(w, slot=R_.randrange(9), layS=3 if w == '1' else -3, wait=R_.choice((0, 5, 40))); n = R_.choice(ALL); g = R_.choice((1, 2, 3, 5, 8)); d = R_.choice((1, 1, 1, 0, 2)); h = R_.choice((g + 1, g + 6, 2)); n_ += 1; x = R_.random()
            if x < .2: o = run(60, alt(w, [(2, R_.choice((1, 5, 30)))], d=d)); bad += [(w, 'alone', starts(o))] * bool(starts(o)); continue
            if x < .4: o = run(60, alt(w, (), [(2 + g, n)], [(2, 3)], d=0)); a = (starts(o), sk('#bu'), o[-1]['be']); bad += [(w, 'beta', n, g, a)] * (a != ([2 + g], 32, 24)); continue
            if h == 2 and g > 2: h = g + 1
            o = run(30, alt(w, [(2, h)], [(2 + g, n)], d=d)); a = (burst(o), sk('#bu')); want = ([(2 + g + d, n)], 32 - COST[n])
            if a != want: bad.append((w, 'burst', n, g, h, d, a, want))
    ck(f'{n_} random commands, beta, burst and the Alt alone, with both settings: each one what was pressed', not bad, (len(bad), bad[:6]))
    P('dthP', 1); go('1'); o = run(40, alt('1', [(2, 20)], [(5, 1)])); P('dthP', 0); ck('in the death room: no burst skill', not starts(o) and sk('#bu') == 32, starts(o))
    sk('#kd', 2); go('1'); sk('#kd', 2); o = run(40, alt('1', [(2, 20)], [(5, 1)])); sk('#kd', 0); ck('lying on the floor: no burst skill', not starts(o) and sk('#bu') == 32, starts(o))
# ---------------------------------------------------------------- 닷지 키 = 「선택한 아이템 떨어뜨리기」(왼쪽 Shift): 떨어뜨린 횟수 하나 = 누름 하나. 누르고 있는 키의 되풀이는 player/def/key_ev 가 거른다
if 'dodge' in PARTS:
    cb = lambda h, v=None: (s.sc(h, 'cb') or 0) if v is None else s.setsc(h, 'cb', v)
    src_ = [l for l in (DP / 'data/rlk/function/player/def/key_ev.mcfunction').read_text(encoding='utf-8').split('\n') if l and l[0] != '#']
    PLAIN = src_[:next(i for i, l in enumerate(src_) if 'cleanup_grounditems' in l) + 1] + ['function rlk:player/def/key_dodge']          # without the filter: every event is a press
    s.call('rlk:player/def/key_ev', ctx()); REAL = s.cache['rlk:player/def/key_ev']; HAND = lambda: (pl.data['inv'].get(f'hotbar.{s.slot}') or {}).get('c', {}).get('minecraft:custom_data', {}).get('rlk_ui', {})
    s.look = ('rlk:player/dash_go', 'rlk:snd/f228', 'rlk:player/hud/no')
    def keys(ev, n=0, D=None, hit=False, plain=False, new=True, **kw):
        """the dodge key arrives in the ticks ev -> (the ticks in which a dodge starts, those of the dull sound). D = the repeat delay known so far, hit = every dodge avoids an attack (cooldown 6, not 10)"""
        if new: go('1', layS=3, wait=6, **kw); cb('#dkS', 0); cb('#dkW', 0)          # the run before it ended 30 ticks after its last key: no cooldown is left
        if D: cb('#dkD', D)
        s.cache['rlk:player/def/key_ev'] = PLAIN if plain else REAL; a, b = [], []
        for k in range(n or max(ev) + 30):
            s.log.clear(); s.setsc('#k198', 'snd', 0); tk(q=k in ev); x = LG(); a += [k] * x.count('dash_go'); b += [k] * x.count('f228')
            if hit and 'dash_go' in x: P('dashCool', P('dashCool') - 4)
        s.cache['rlk:player/def/key_ev'] = REAL; return a, b
    r = {}
    for sl in range(9): go('1', slot=sl, layS=3); h0 = HAND(); ix = sk('#ix'); tk(q=True); r[sl] = (LG(), HAND() == h0 and h0 != {}, sk('#ix') == ix, any(e.etype == 'item' for e in s.ents if e.alive), P('dgKey')); o = run(30); r[sl] += (starts(o),)
    ck('one press = one dodge in the tick it is seen, from any slot; the weapon is back in that slot, nothing lies on the ground, no skill', set(map(repr, r.values())) == {repr((['dash_go'], True, True, False, 0, []))}, r)
    r = []
    for a, b in ((1, 2), (8, 2), (2, 8)): s.call('rlk:player/hotbar/place', ctx()); go('1', slot=a, layS=3); drop(s); tk(slot=b); r.append((LG(), HAND().get('sk') or HAND().get('n')))          # the slot changes in the same server tick, after the drop
    ck('... another slot chosen in the same tick: a dodge, that slot keeps its own weapon', r == [(['dash_go'], 3), (['dash_go'], 3), (['dash_go'], 9)], r)
    r = []
    for a, b in ((0, 1), (1, 2), (8, 0), (3, 8)):          # two weapons from two slots in one server tick (the server was late): each slot gets its own again
        s.call('rlk:player/hotbar/place', ctx()); h0 = [json.dumps(pl.data['inv'][f'hotbar.{i}'], sort_keys=True, default=str) for i in range(9)]; go('1', slot=a, layS=3); drop(s); s.slot = SLOT[0] = b; drop(s); tk(); x = LG(); s.call('rlk:player/hotbar/place', ctx())
        r.append((x, [i for i in range(9) if json.dumps(pl.data['inv'].get(f'hotbar.{i}'), sort_keys=True, default=str) != h0[i]], sum(e.etype == 'item' for e in s.ents if e.alive)))
    ck('... two slots emptied in one server tick: one dodge, every slot has its own weapon again', r == [(['dash_go'], [], 0)] * 4, r)
    def both(ev, n=45):
        """F and the dodge key in the order their packets come in, ev = {tick: 'f' | 'q' | 'fq' ...} -> (the ticks of the dodges, those of the parries, are the hotbar and the left hand as before, is the ground empty)"""
        go('1', layS=3); s.call('rlk:player/hotbar/tick', ctx()); inv = pl.data['inv']; h0 = json.dumps(inv, sort_keys=True, default=str); a, b = [], []
        for k in range(n):
            for c in ev.get(k, ''):
                h, o = f'hotbar.{SLOT[0]}', 'weapon.offhand'
                if c == 'q': drop(s)
                else: x, y = inv.pop(h, None), inv.pop(o, None); inv.update({**({o: x} if x else {}), **({h: y} if y else {})})          # the server swaps the hands
            p = P('parAt'); s.log.clear(); tk(); s.call('rlk:player/hotbar/tick', ctx()); a += [k] * LG().count('dash_go'); b += [k] * (P('parAt') != p)
        return a, b, json.dumps(inv, sort_keys=True, default=str) == h0, not any(e.etype == 'item' for e in s.ents if e.alive)
    fh, qh = [{4: c, **{k: c for k in range(14, 26)}} for c in 'fq']
    r = [both(x) for x in ({4: 'fq'}, {4: 'qf'}, {4: 'qfq'}, {4: 'fqf'}, {4: 'f', 5: 'q'}, {4: 'q', 5: 'f'}, {**fh, 26: 'fq'}, {**fh, 26: 'ffq'}, {**fh, 26: 'q'}, {**qh, 26: 'fq'}, {**qh, 26: 'qf'}, {**qh, 26: 'qfq'})]
    ck('F and the dodge key in one server tick, in either order, also while the other key is held and repeats: a parry and a dodge (the first repeat of a held F, here without a move input on that key, parries once more); the weapons and the left hand are as before, nothing lies on the ground', [x[:2] for x in r] == [([4], [4])] * 4 + [([5], [4]), ([4], [5])] + [([26], [4, 14])] * 3 + [([4], [26])] * 3 and all(x[2] and x[3] for x in r), r)
    P('devMode', 1); inv = pl.data['inv']; a = 'weapon.offhand' in inv; s.call('rlk:player/hotbar/tick', ctx()); b = 'weapon.offhand' in inv; P('devMode', 0); s.call('rlk:player/hotbar/tick', ctx()); ck('the filler of the left hand: not in developer mode', (a, b, 'weapon.offhand' in inv) == (True, False, True), (a, b))
    go('1', layS=3); bad = {}; PL = {(hit, g): keys([2, 2 + g], hit=hit, plain=True) for hit in (False, True) for g in range(2, 33)}
    ck('a second press within four ticks of a dodge is neither a dodge nor remembered, also when the first one avoided an attack', all(PL[h, g] == ([2], []) for h in (False, True) for g in (2, 3, 4)) and PL[True, 5][0] == [2, 8], {k: v for k, v in PL.items() if k[1] < 7})
    for D in (5, 10, 15, 20):
        for hit in (False, True):
            for g in range(2, 33):
                x, y = keys([2, 2 + g], D=D, hit=hit), PL[hit, g]; near = abs(g - D) <= (1 if D < 12 else 2)
                if not ((x[0] == y[0] or near and len(x[0]) == len(y[0]) and all(0 <= p - q_ <= 2 for p, q_ in zip(x[0], y[0]))) and x[1] == ([] if near else [q_ + 2 * (g > 3) for q_ in y[1]])): bad[D, hit, g] = (x, y)
    ck('two presses 2 .. 32 ticks apart: the dodges start when they do without the filter (one that comes when the first repeat is due, +- 1, with a delay of 12 ticks or more +- 2, up to two ticks later), the sound of a refused one comes two ticks later', not bad, (len(bad), list(bad.items())[:6]))
    bad = {}
    for D in (5, 10, 15, 20, 7, 13):          # one hold after another, first with the delay not known (10), then known
        for st_ in (1, 2):
            for hit in (False, True):
                cb('#dkD', 10); r = []
                for i in range(3): r.append(keys([2] + list(range(2 + D, 75, st_)), n=120, hit=hit))
                if any(x != ([2], []) for x in r[1:]) or r[0][1] or len(r[0][0]) > (3 if hit and D < 7 else 2 if D >= (7 if hit else 12) else 1) or abs(cb('#dkD') - D) > 1: bad[D, st_, hit] = (r, cb('#dkD'))
    ck('a held key: one dodge, no second one, no dull sound; the delay is learned (while it is not known, a first repeat that comes when the cooldown is over gives one more dodge, with 5 ticks two more, once)', not bad, bad)
    R_ = random.Random(5); bad = []; tot = [0, 0, 0, 0]          # presses at the usual repeat rates; presses at a slow one, or while the game stands still now and then; those of them with one more dodge; first holds with one more
    def world(evs, n, hitch=0):
        """key events at the times evs (ms) -> the server ticks that see them: read once a client tick, handled in the next server tick; both clocks shake, and now and then one of them stands still for a while"""
        ph = R_.uniform(0, 50); tc, ts, c, v = [], [], 0, 0
        for i in range(n + 20): c = max(c + 1, i * 50 + ph + R_.uniform(0, 12)) + (R_.uniform(60, 180) if R_.random() < hitch else 0); tc.append(c); v = max(v + 8, i * 50 + R_.uniform(0, 12)) + (R_.uniform(40, 120) if R_.random() < hitch else 0); ts.append(v)
        out = set()
        for x in evs: y = next(t_ for t_ in tc if t_ >= x); out.add(next(j for j, t_ in enumerate(ts) if t_ > y))
        return sorted(out)
    for delay in (250, 500, 750, 1000, 375, 660):
        for rates, hitch in (((33, 40), 0), ((33, 40), .02), ((90,), 0)):
            for _ in range(3):
                cb('#dkD', 10); rate = R_.choice(rates); ev, t_ = [], 100; hard = hitch > 0 or rate > 50
                for i in range(6):          # held, tapped, held ...
                    dur = R_.choice((R_.uniform(delay + 150, 2600), R_.uniform(50, 160))); ev.append([t_] + [t_ + delay + j * rate for j in range(100) if delay + j * rate < dur]); t_ += max(dur, 100) + R_.uniform(900, 1500)
                n = int(t_ / 50) + 20; W_ = world([x for e in ev for x in e], n, hitch); a, b = keys(W_, n=n); bins = [e[0] / 50 - 3 for e in ev] + [n]; long = [i for i, e in enumerate(ev) if len(e) > 1]
                c = [sum(bins[i] <= x < bins[i + 1] for x in a) for i in range(6)]; late = [min(x for x in a if x >= bins[i]) - bins[i] - 3 if c[i] else 99 for i in range(6)]          # a late server tick has a lower number than its time: 3 ticks of room
                more = [i for i in range(6) if c[i] > 1 and not (i in long[:1] and c[i] == 2 and delay > 550)]; tot[hard] += 6; tot[2] += len(more); tot[3] += sum(x > 1 for x in c) - len(more)
                if min(c) == 0 or len(more) > 2 * hard or len(b) > 2 * hard or max(late) > (8 if hitch else 4): bad.append((delay, rate, hitch, c, [round(x, 1) for x in late], b, cb('#dkD')))
    ck(f'{tot[0]} presses, held or tapped, at keyboard delays 250 .. 1000 ms with shaking clocks: one dodge each, in the next tick or two (one more in {tot[3]} first holds of a keyboard whose repeats start later than the usual half second); {tot[1]} at a slow repeat rate or while the game stands still now and then: none is lost, one more in {tot[2]}', not bad and tot[2] <= tot[1] * .08, (tot, len(bad), bad[:4]))
    bad = []; n_ = late_ = more = 0
    for _ in range(24):          # a player who taps in any rhythm, never twice within 0.15 seconds
        D = R_.choice((5, 10, 15, 20)); hit = R_.random() < .5; ev = [2]
        while len(ev) < 12: ev.append(ev[-1] + R_.choice((R_.randint(3, 8), R_.randint(9, 24), R_.randint(12, 60))))
        x, y = keys(ev, D=D, hit=hit)[0], keys(ev, D=D, hit=hit, plain=True)[0]; n_ += len(y); more += abs(len(x) - len(y)); late_ += sum(p != q_ for p, q_ in zip(x, y))
        if abs(len(x) - len(y)) > 1 or any(p - q_ > 2 for p, q_ in zip(x, y) if p != q_ and all(a == b for a, b in zip(x[:x.index(p)], y))): bad.append((D, hit, ev, x, y))
    ck(f'random tapping ({n_} dodges, {late_} at another tick, {more} more or fewer): as without the filter', not bad and more <= n_ * .02, (len(bad), bad[:3]))
    a = b = 0
    for _ in range(12):          # hammering the key, 6 to 7 times a second
        D = R_.choice((5, 10, 15, 20)); hit = R_.random() < .5; ev = [2, 2 + R_.randint(3, 16)]
        while len(ev) < 16: ev.append(ev[-1] + R_.choice((2, 3, 3, 3, 4)))
        a += len(keys(ev, D=D, hit=hit)[0]); b += len(keys(ev, D=D, hit=hit, plain=True)[0])
    ck(f'hammering the key: {a} dodges, without the filter {b}', a >= b * .9, (a, b))
    r = []
    for wait in (0, 2, 5):          # held into a scene: the camera takes the keys; its end shows the repeats again
        go('1', layS=3); cb('#dkD', 10); tk(q=True); run(10); s.log.clear(); pl.tags.add('rlk_mb_camh'); run(60); pl.tags.discard('rlk_mb_camh'); run(1 + wait)
        for k in range(30): tk(q=True)
        a = LG(); go('1', layS=3); pl.tags.add('rlk_mb_camh'); run(60); pl.tags.discard('rlk_mb_camh'); run(1 + wait); s.log.clear(); tk(q=True); run(4); r.append((a, LG()))
    ck('held into the end of a scene: no dodge; a new press right after a scene: one', r == [([], ['dash_go'])] * 3, r)
    r = {}
    for gap in (0, 1, 2, 3, 5, 7):          # the right button is down while the key takes the weapon out of the hand: the game stops "using" it and starts again some ticks later, with the signals of a new press (real client: +0, +2, +7, +11 ...)
        sig = lambda k, g: k < g and k % 4 == 0 or k - g - gap in (0, 2) or k - g - gap >= 7 and (k - g - gap - 7) % 4 == 0
        for sl, cmd in ((0, 0), (8, 1), (7, 2), (2, 3)):          # with a skill before it (its number at tick 2), in its middle and after it
            for g in (14, 44, 70): go('1', slot=0, layS=3); o = run(g + 46, lambda k: dict(rc=sig(k, g), q=k == g, slot=(0 if k == 0 else sl if cmd and k == 2 else None))); r[gap, cmd, g] = [(k, o[k]['id']) for k in starts(o) if k > g]
        for g2 in (1, 3, 6): go('1', slot=0, layS=3); o = run(60, lambda k: dict(rc=sig(k, 13), q=k == 13, slot=0 if k == 0 else 7 if k == 13 + g2 else None)); r[gap, 'number', g2] = [o[k]['id'] for k in starts(o)]
    bad = {k: v for k, v in r.items() if v != ([2] if k[1] == 'number' else [])}; ck('the right button kept down through a dodge: nothing fires by itself, a number after it is that skill', not bad, bad)
    r = []
    for g in (0, 1, 3, 9): go('1', layS=3); o = run(60, lambda k: dict(alt('1', [(2, 40)], [(8 + g, 1)])(k), q=k == 8)); r.append(([x for x in LG()], burst(o)))
    ck('the dodge key while the Alt is held: the dodge; the number after it: the burst skill (it cuts the dodge short)', r == [(['dash_go'], [(9 + g, 1)]) for g in (0, 1, 3, 9)], r)
    go('1', layS=3); o = run(80, lambda k: dict(alt('1', [(10, 40)], [(2, 1), (13, 2)], [(0, 4)])(k), q=k == 24)); a = (first(o, id=1), burst(o), LG(), sk('#bu')); go('1', layS=3); o = run(80, lambda k: dict(alt('1', [(18, 40)], [(2, 1), (21, 2)], [(0, 4)])(k), q=k == 16)); b = (first(o, id=1), burst(o), LG(), sk('#bu'))
    ck('asked for during a skill, a burst skill and then a dodge: the dodge when it ends; the other way round: the burst skill (the later key wins)', a[1:] == ([], ['dash_go'], 32) and [x[1] for x in b[1]] == [2] and b[2] == [] and b[3] == 20, (a, b))
    r = []
    for o_ in ('dead', 'dthP'): go('1', layS=3); P(o_, 1); a = keys([2, 30], n=60, new=False); P(o_, 0); r.append(a)
    go('1', layS=3); sk('#kd', 2); P('pmMoveLock', 1); r.append(keys([2, 30], n=60, new=False)); sk('#kd', 0); P('pmMoveLock', 0)
    ck('dead, in the death room, lying on the floor: no dodge, no sound', r == [([], [])] * 3, r)
    go('1', slot=2, layS=3); P('devMode', 1); h0 = pl.data['inv'].get('hotbar.2'); tk(q=True); a = (LG(), pl.data['inv'].get('hotbar.2') == h0); run(40); pl.data['inv']['hotbar.2'] = {'id': 'minecraft:stone', 'c': {}, 'count': 1}; s.log.clear(); tk(q=True); b = (LG(), pl.data['inv'].get('hotbar.2'), P('dgKey')); P('devMode', 0); pl.data['inv']['hotbar.2'] = h0; s.ents = [e for e in s.ents if e.etype != 'item']
    ck('developer mode: with the weapon a dodge, and it is back in the hand; with a block in the hand no dodge', a == (['dash_go'], True) and b == ([], None, 0), (a, b)); s.look = ()
ck('no swallowed command error', not s.errors, list(s.errors.items())[:6])
print(f'{sum(OK)}/{len(OK)} {time.process_time() - T0:.1f}s'); sys.exit(0 if all(OK) else 1)
