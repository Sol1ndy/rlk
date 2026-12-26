"""test_skill.py [<pack> [static use chain hurt mobs hud]]: 베타 스킬 · 에너지 · 넉다운 · HUD 줄 (README 7절 게이트 8). 부분들은 서로 기대지 않는다: 이름을 붙이면 그것만 돌고, 한꺼번에
돌리면 30초. 팩은 읽기만 한다. 실제 rlk:tick 의 순서로 입력 · player/tick · 홍련전을
함께 돌린다(full.py). 플레이어 자신이 몸인 세계(아바타 없음)라 클립은 보지 않는다: 클립은 tools/dev/avatar/clip_*, 진짜 화면은 tools/dev/client."""
import re, time
from full import *
T0 = time.process_time(); OK = []; FN = DP / 'data/rlk/function'; PARTS = sys.argv[2:] or ['static', 'use', 'chain', 'hurt', 'mobs', 'hud']
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i)
def src(f): return (FN / (f + '.mcfunction')).read_text(encoding='utf-8')
def code(f): return [l for l in src(f).split('\n') if l.strip() and l[0] != '#']

# ---------------------------------------------------------------- 정적
if 'static' in PARTS:
    used = set(); files = [p for d in ('player/sk', 'player/en', 'player/kd', 'mob/kd', 'player/hud') for p in (FN / d).rglob('*.mcfunction')]
    for p in files:
        for l in p.read_text(encoding='utf-8').split('\n'):
            if l[:1] == '#': continue
            used |= set(re.findall(r'score[s]? (?:players \w+ )?(?:@\S+|#\w+) (\w+)', l)) | set(re.findall(r'scoreboard players \w+ (?:@\S+|#\w+) (\w+)', l))
    adds = set(re.findall(r'scoreboard objectives add (\w+)', '\n'.join(p.read_text(encoding='utf-8') for p in FN.rglob('*.mcfunction') if 'dbg' not in p.parts)))
    ck('static: every objective of the skill functions is made somewhere', not {o for o in used if o not in adds and o not in ('matches',)}, sorted(o for o in used if o not in adds))
    un = src('uninstall') + src('player/sk/fx/uninstall')
    ck('static: uninstall removes sk, skL, kdT', all(f'scoreboard objectives remove {o}' in un for o in ('sk', 'skL', 'kdT')))
    bad = [str(p.relative_to(FN)) for p in files for l in p.read_text(encoding='utf-8').split('\n') if re.match(r'.*scoreboard players (add|remove) \S+ \S+ -\d', l)]
    ck('static: no negative literal in players add / remove', not bad, bad)
    v = {re.search(r'v:(\d+)', src(f)).group(1) for f in ('player/hotbar/place', 'char/weapon_item')}
    ck('static: the weapon version is the same in place and weapon_item', len(v) == 1, v)
    bad = [str(p.relative_to(FN)) for p in (FN / 'player/sk').rglob('*.mcfunction') for l in p.read_text(encoding='utf-8').split('\n') if l[:1] != '#' and re.search(r'#(imp|inWt|inSw|slP) sk', l)]
    ck('static: nothing of the old rule (a skill from the right button alone) is left', not bad, bad)
    ck('static: a right click never dodges', 'player/dash' not in '\n'.join(code('combat/rclick_do')))
    ck('static: the attack never looks at the item in the hand (any hotbar slot, any game mode)', 'mainhand' not in '\n'.join(code('combat/on_attack') + code('combat/buffer')))
    ck('static: the nine hotbar slots are filled in every game mode', 'function rlk:player/hotbar/fill' in code('player/hotbar/place'))
    clip = {n: int(re.search(r'pmClip (\d+)', src(f'char/motion/go/{n}')).group(1)) if re.search(r'pmClip (\d+)', src(f'char/motion/go/{n}')) else None for n in ('sk1', 'sk1b', 'sk2', 'sk2b', 'sk3', 'sk3c', 'sk4', 'sk4b')}
    go = {'sk1': 's1/go', 'sk1b': 's1/go2', 'sk2': 's2/go', 'sk2b': 's2/go2', 'sk3': 's3/go', 'sk3c': 's3/go2', 'sk4': 's4/go', 'sk4b': 's4/go2'}
    bad = {}
    for n, f in go.items():
        t = src('player/sk/' + f); c = int(re.search(r'#clip sk (\d+)', t).group(1)); o = int(re.search(r'#out sk (\d+)', t).group(1)); g = src(f'char/motion/go/{n}'); po = re.search(r'pmOut (\d+)', g)
        if f'go/{n}\n' not in t or (clip[n] is not None and clip[n] != c) or (po and int(po.group(1)) != o): bad[n] = (c, clip[n], o, po and po.group(1))
    ck('static: clip numbers and exit ticks of the skill code = char/motion/go', not bad, bad)

# ---------------------------------------------------------------- 세계
s, pl = begin(); me = ('e', pl.id)
def ctx(e=None): e = e or pl; return Ctx(e, tuple(e.pos), tuple(e.rot))
def sk(h, v=None): return (s.sc(h, 'sk') or 0) if v is None else s.setsc(h, 'sk', v)
def P(o, v=None): return (s.sc(me, o) or 0) if v is None else s.setsc(me, o, v)
for l in ('player/sk/load', 'player/hud/setup'): s.call('rlk:' + l, C0)
for k, v in (('#4', 4), ('#10', 10), ('#neg1', -1), ('#100', 100), ('#1000', 1000)): s.setsc(k, 'tmp', v)
H.hold(s, True); HITS = []; _call = s.call
def call(fid, c, macro=None):
    if fid == 'rlk:combat/apply': HITS.append(dict(t=s.t, id=sk('#id'), st=sk('#st'), k=sk('#t'), dmg=s.sc('#dmg', 'tmp'), dn=s.sc('#skDown', 'tmp') or 0, sh=s.sc('#skShield', 'tmp') or 0, sk=s.sc('#skillDmg', 'tmp') or 0, on=c.ex))
    return _call(fid, c, macro)
s.call = call
def ready(dist=2.6, be=32, wait=45, bu=0):
    s.call('rlk:player/sk/cut', ctx()); H.place_player(s, 880.5, 8.5 + dist); H.place_body(s, 880.5, 8.5); pl.rot = [180.0, 0.0]; P('curHealth', 268); P('dashInvT', 0)      # the look = at her
    for _ in range(wait): tick(s)
    sk('#lay', 0); s.judged.clear(); HITS.clear(); sk('#be', be); sk('#bu', bu); s.log.clear()
def run(n, f=lambda k: {}):
    out = []
    for k in range(n): tick(s, **f(k)); out.append(dict(id=sk('#id'), st=sk('#st'), t=sk('#t'), sa=sk('#sa'), gr=sk('#gr'), be=sk('#be'), kd=sk('#kd'), rdy=sk('#rdy'), lock=P('pmMoveLock')))
    return out
def first(o, **kw): return next((k for k, x in enumerate(o) if all(x[a] == b for a, b in kw.items())), None)
def starts(o): return [k for k in range(len(o)) if o[k]['id'] and (k == 0 or not o[k - 1]['id'] or (o[k]['t'] == 1 and o[k - 1]['t'] != 1))]
def press(n): tick(s, slot=n % 4); tick(s, slot=n - 1); HITS.clear(); s.log.clear()      # the key n, pressed now (from another slot)
def pulses(a, n): return lambda k: dict(rc=a <= k < a + n and (k - a) % 4 == 0)          # the button held for n ticks: a click at once, then every 4 ticks
NUM, RM = {1: 0, 2: 1, 3: 2, 4: 3}, 8          # the right button on hotbar slot 9 (README 11.8; both settings: test_input.py)
def second(n, a):
    """after press(n): the click at tick 0 starts skill n (the number was pressed just before), the whole command again at tick a"""
    return lambda k: dict(rc=True) if k == 0 else dict(rc=True, slot=RM) if k == a else dict(slot=NUM[n]) if k == a + 2 else {}
def rel(t0): return [(h['t'] - t0, h['dmg'], h['dn'], h['sh']) for h in HITS]

# ---------------------------------------------------------------- 에너지
def pattern(n, act, T=70, be=0):
    ready(be=be); H.start_pattern(s, n); out = []
    for _ in range(T): a = act((H.hr(s, '#pt') or 0) + 1); tick(s, **a); out.append((H.hr(s, '#pat'), H.hr(s, '#pt'), s.sc('#btHold', 'cb') or 0))
    return out
if 'use' in PARTS:
    b0 = H.bal(s); pattern(1, lambda pt: dict(f=pt == 13)); ck('perfect parry: 2 beta squares, no burst', (sk('#be'), sk('#bu')) == (2, 0), (sk('#be'), sk('#bu')))
    pattern(1, lambda pt: dict(q=pt == 13)); ck('perfect dodge: 3 burst squares, no beta', (sk('#be'), sk('#bu')) == (0, 3), (sk('#be'), sk('#bu')))
    ready(1.8, be=0); P('comboStep', 0); o = run(34, lambda k: dict(lc=k % 3 == 0)); g = [x['be'] for x in o]; ck('basic combo: one square at hit 2 and one at hit 4', g[-1] == 2 and len(HITS) == 4 and all(h['sk'] == 0 for h in HITS), (g[-1], len(HITS)))
    ready(6, be=0); pl.rot = [0.0, 0.0]; P('comboStep', 0); run(34, lambda k: dict(lc=k % 3 == 0)); ck('a combo into the air gives nothing', sk('#be') == 0 and not HITS, (sk('#be'), len(HITS)))
    ready(be=31); s.call('rlk:player/en/pp', ctx()); s.call('rlk:player/en/pp', ctx()); sk('#bu', 30); s.call('rlk:player/en/pd', ctx()); ck('both gauges stop at 32', (sk('#be'), sk('#bu')) == (32, 32))

# ---------------------------------------------------------------- 네 스킬: 시작 · 타격 틱 · 풀림
if 'use' in PARTS:
    WANT = {1: ([6, 9, 18], 26), 2: ([13], 25), 3: ([13], 27), 4: ([7, 15], 24)}
    for n in (1, 2, 3, 4):
        ready(4 if n == 4 else 2.6); press(n); t0 = s.t + 2; o = run(80, lambda k: dict(rc=k == 2)); st = first(o, id=n); h = [x[0] for x in rel(t0)]; out = next((k for k in range(st or 0, 80) if o[k]['id'] == 0), None)
        ck(f'skill {n}: the number, then the click: starts in the tick of the click for 8 squares', st == 2 and o[2]['be'] == 24 and o[2]['sa'] == 1 and o[2]['lock'] == 1, (st, o[2]))
        ck(f'skill {n}: hits on its ticks, free on its exit tick', h == WANT[n][0] and out == st + WANT[n][1] - 1 and o[out]['lock'] == 0 and o[-1]['sa'] == 0, (h, out))
        ck(f'skill {n}: every hit carries the skill flag', HITS and all(x['sk'] == 1 for x in HITS), HITS[:1])
    ck('no flag is left behind', all((s.sc(k, 'tmp') or 0) == 0 for k in ('#skillDmg', '#skDown', '#skShield')))

# ---------------------------------------------------------------- 입력
if 'use' in PARTS:
    ready(be=7); press(2); s.look = ('rlk:player/hud/no',); o = run(30, lambda k: dict(rc=k == 0)); ck('7 squares: refused, the gauge blinks once', not any(x['id'] for x in o) and [x[1] for x in s.log].count('player/hud/no') == 1 and o[-1]['be'] == 7)
    ready(); press(2); tick(s, rc=True, f=True); o = run(10); ck('F and the right click in one tick: the skill all the same', first(o, id=2) == 0, first(o, id=2))
    ready(); press(1); s.look = ('rlk:player/dash_go',); o = run(60, lambda k: dict(rc=k == 0, q=k == 21)); ck('dodge key 5 ticks before the exit: the dodge goes on the exit', len(s.log) == 1 and s.log[0][0] - s.t + 60 in (26, 27), [x[0] - s.t + 60 for x in s.log])
    ready(); press(1); s.look = ('rlk:combat/request',); o = run(60, lambda k: dict(rc=k == 0, lc=k == 21)); ck('left click 5 ticks before the exit: the attack goes on the exit', len(s.log) == 1, [x[0] - s.t + 60 for x in s.log])
    ready(); press(1); s.look = ('rlk:player/dash_go', 'rlk:combat/request', 'rlk:char/motion/go/guard'); o = run(24, lambda k: dict(rc=k == 0, lc=k == 4, f=k == 5, q=k == 6)); ck('early in a skill: no dodge, attack or guard cuts it', not s.log and o[-1]['id'] == 1, s.log)
    ready(); press(1); o = run(90, lambda k: dict(rc=k in (0, 20), slot={19: 1}.get(k))); ck('another number + click near the end: that skill right after', first(o, id=2) in (25, 26) and o[-1]['be'] == 16, (first(o, id=2), o[-1]['be']))
    tick(s, slot=0); ready(); P('comboStep', 0); o = run(40, lambda k: dict(lc=k == 0, rc=k == 5, slot=1 if k >= 4 else None)); ck('a skill cuts a basic attack', first(o, id=2) == 5 and [h['sk'] for h in HITS][-1] == 1, (first(o, id=2), [(h['sk'], h['k']) for h in HITS])); tick(s, slot=0)
    ready(); s.look = ('rlk:player/dash_go',); o = run(30, lambda k: dict(q=k == 0, rc=k == 2, slot=3 if k >= 1 else None)); ck('asked for during a dodge: after the dodge', first(o, id=4) is not None and first(o, id=4) >= 3 and len(s.log) == 1, first(o, id=4)); tick(s, slot=0)

# ---------------------------------------------------------------- 추가타
if 'chain' in PARTS:
    for n, m in ((1, [6, 9, 18]), (2, [13]), (4, [7, 15])):
        d = 4 if n == 4 else 2.6
        ready(d); press(n); t0 = s.t; o = run(110, second(n, 12)); a = first(o, st=1); ck(f'skill {n}, the command again during it: the follow-up when the window opens, free', a is not None and o[-1]['be'] == 24 and len(HITS) > len(m), (a, rel(t0)))
        ready(d); press(n); o = run(110, second(n, 32)); ck(f'skill {n}, the command again after it, inside the grace: the follow-up', first(o, st=1) == 34 and o[-1]['be'] == 24, first(o, st=1))
        ready(d); press(n); o = run(110, second(n, 44)); ck(f'skill {n}, the command again after the grace: a new skill', first(o, st=1) is None and o[-1]['be'] == 16, o[-1]['be'])
        ready(d); press(n); o = run(110, lambda k: dict(rc=k in (0, 34), slot={33: 2}.get(k))); ck(f'skill {n}, another number inside the grace: that skill', first(o, id=3) == 34 and first(o, st=1) is None and o[-1]['be'] == 16, (first(o, id=3), o[-1]['be'])); tick(s, slot=0)
    ready(); press(1); b0 = H.bal(s); run(110, second(1, 12)); ck('쿼드러플렛 takes one notch of the balance', H.bal(s) == b0 - 1, (b0, H.bal(s)))
    ready(); press(1); z0 = pl.pos[2]; o = run(110, second(1, 12)); ck('트리플렛 and 쿼드러플렛 stop before her body', 1.2 < abs(pl.pos[2] - 8.5) <= z0 - 8.5 + .01, pl.pos[2])
    def leap(d):
        """쿼드러플렛 after a 트리플렛 begun d blocks from her: the body's way to her on each tick of the skill's own clock, and how far from her it ends"""
        ready(d); press(1); f = second(1, 12); way = {}
        for k in range(70):
            z = pl.pos[2]; tick(s, **f(k))
            if sk('#id') == 1 and sk('#st') == 1: way[sk('#t')] = round(z - pl.pos[2], 3)
        return {t: v for t, v in way.items() if v}, pl.pos[2] - 8.5
    w = leap(6.0); ck('쿼드러플렛: .12 a tick from the push-off to the hit and one more, then .08 and .04', w[0] == {**{t: .12 for t in range(5, 15)}, 15: .08, 16: .04}, w)
    ck('쿼드러플렛 hits once, on 13', [h['k'] for h in HITS if h['st'] == 1] == [13], [(h['st'], h['k']) for h in HITS])
    w = leap(2.6); ck('쿼드러플렛 right in front of her: back while she crouches, forward with the thrust, 1.8 blocks or more from her middle', w[0] == {2: -.2, 3: -.2, 10: .12, 11: .12, 12: .12, 13: .12} and w[1] >= 1.8, w)

# ---------------------------------------------------------------- 실드 브레이커 · 듀얼 브레이커
if 'chain' in PARTS:
    ready(); press(3); o = run(110, pulses(0, 4)); ck('실드 브레이커: one kick, 2 shield segments', first(o, st=1) is None and [(h['sh'], h['dn']) for h in HITS] == [(2, 0)], rel(0) and [(h['sh'], h['dn']) for h in HITS])
    ready(); press(3); t0 = s.t; o = run(110, pulses(0, 12)); ck('held: 듀얼 브레이커, two kicks, the second one knocks down', first(o, st=1) == 8 and [(h['sh'], h['dn']) for h in HITS] == [(2, 0), (2, 1)] and o[-1]['be'] == 24, (first(o, st=1), rel(t0)))
    ready(); press(3); o = run(32, pulses(0, 12)); H.place_player(s, 880.5, 30.5); o = run(4); H.place_player(s, 880.5, 11.1); o = run(70); ck('the first kick alone missed: the second one does not knock down', len(HITS) == 2 or not any(h['dn'] for h in HITS), [(h['k'], h['dn']) for h in HITS])
    ready(6.5); press(3); run(31, pulses(0, 12)); H.place_player(s, 880.5, 11.1); o = run(60); ck('only the second kick lands: no knockdown', [(h['dn']) for h in HITS] == [0], [(h['k'], h['dn']) for h in HITS])

    for h, want in ((1, (12, None)), (3, (12, None)), (5, (15, None)), (8, (15, None)), (9, (None, 8))):          # held for h ticks from the command on: (the tick of the kick, the tick of the split)
        ready(); press(3); t0 = s.t + 1; o = run(110, pulses(0, h)); k_ = [x[0] for x in rel(t0)]; ck(f'the button down for {h} ticks: ' + ('실드 브레이커' if want[0] else '듀얼 브레이커'), (k_[0] if want[0] else None, first(o, st=1)) == want, (k_, first(o, st=1)))
    ready(); o = run(110, lambda k: dict(rc=k in (0, 4), **({0: {'slot': RM}, 6: {'slot': NUM[3]}}.get(k, {})))); ck('the button down for 6 ticks before the number and let go with it: 실드 브레이커', first(o, st=1) is None and len(HITS) == 1, (first(o, st=1), rel(0))); tick(s, slot=0)

# ---------------------------------------------------------------- 검기
if 'chain' in PARTS:
    ready(15); press(4); t0 = s.t; o = run(110, second(4, 12)); h = rel(t0); ck('쇼크 웨이브 and 크로스 웨이브 reach her at 15 blocks, the third one knocks down', [x[2] for x in h] == [0, 0, 1] and h[0][0] > 10, h)
    ready(15); press(4); o = run(8, lambda k: dict(rc=k == 0)); H.body_of(s).tags.add('rlk_sk_tg'); held = 'rlk_sk_tg' in H.body_of(s).tags; o = run(30); ck('the far target is let go when the skill ends', held and o[-1]['id'] == 0 and 'rlk_sk_tg' not in H.body_of(s).tags, (held, sorted(H.body_of(s).tags)))
    ready(24); press(4); o = run(60, lambda k: dict(rc=k == 0)); ck('out of reach at 24 blocks', not HITS, HITS); ck('no wave marker is left', not [e for e in s.ents if e.alive and 'rlk_sk_wv' in e.tags])

# ---------------------------------------------------------------- 슈퍼아머 · 넉다운
def hit(dmg=60, st=0, kb=5):
    b = H.body_of(s); sk('#hitStr', st); h0 = P('curHealth'); src_ = Ent('minecraft:marker', tuple(pl.pos), (0.0, 0.0), ['rlk_plkb_source']); s.ents.append(src_)
    for k, v in (('#hcK', 1), ('#hcC', 0), ('#hcNP', 0), ('#hcND', 0), ('#cmDmg', dmg), ('#cmKB', kb)): s.setsc(k, 'tmp', v)
    b.tags.add('rlk_hc_atk'); s.call('rlk:player/hit_in', ctx()); src_.alive = False; s.ents = [e for e in s.ents if e.alive]; r = [x[1] for x in s.log]; s.log.clear(); return h0 - P('curHealth'), r
def kd(o): return [(k, o[k]['kd']) for k in range(len(o)) if o[k]['kd'] != (o[k - 1]['kd'] if k else 1)]
def dies(lying):
    """the health runs out: (the frame the death motion starts from, the frame in the room, knockdown state after it)"""
    ready()
    if lying: hit(st=1); run(30)
    P('curHealth', 0); s.call('rlk:player/die', ctx()); r = [P('dmOn'), P('dmT'), sk('#kd')]; s.call('rlk:char/motion/death/kneel', ctx()); r.append(P('dmT'))
    s.call('rlk:char/motion/death/off', ctx())
    for k in ('dthP', 'dthT', 'dead', 'vBig'): P(k, 0)
    s.setsc('#dthOn', 'tmp', 0); P('curHealth', 268); return r
def judged(dmg=60, st=1):          # a hit through the judge of dodge and parry
    s.log.clear(); h0 = P('curHealth'); sk('#hitStr', st); src_ = Ent('minecraft:marker', tuple(pl.pos), (0.0, 0.0), ['rlk_plkb_source']); s.ents.append(src_)
    for k, v in (('#hcK', 1), ('#hcC', 2), ('#hcNP', 0), ('#hcND', 0), ('#cmDmg', dmg), ('#cmKB', 5)): s.setsc(k, 'tmp', v)
    s.call('rlk:player/hit_in', ctx()); src_.alive = False; s.ents = [e for e in s.ents if e.alive]; return h0 - P('curHealth'), [x[1] for x in s.log]
if 'hurt' in PARTS:
    s.look = ('rlk:player/knockback/start', 'rlk:player/kd/start', 'rlk:player/sk/fx/sa_break', 'rlk:player/hit_fx')
    ready(); a, r = hit(); ck('a plain hit: damage and push', a == 60 * 160 // 198 * 228 // 100 and 'player/knockback/start' in r and sk('#kd') == 0, (a, r))
    ready(); press(1); run(6, lambda k: dict(rc=k == 0)); b, r = hit(st=1); ck('super armour against a strong hit: half the damage, no push, no fall, the skill goes on', b == a // 2 and r == ['player/hit_fx'] and sk('#id') == 1 and sk('#kd') == 0 and sk('#hitStr') == 0, (a, b, r))
    b, r = hit(st=2); ck('a hit of strength 2 breaks it: full damage, she falls', b == a and 'player/sk/fx/sa_break' in r and 'player/kd/start' in r and (sk('#kd'), sk('#id'), sk('#sa'), P('pmMoveLock')) == (1, 0, 0, 1), (b, r))
    o = run(170); ck('knockdown: 14 falling, 100 lying, 34 getting up slowly', kd(o) == [(13, 2), (113, 3), (147, 0)], kd(o)); ck('locked until she stands', all(x['lock'] == 1 for x in o[:147]) and o[147]['lock'] == 0)
    for st, n in ((0, 0), (1, 1), (2, 1)): ready(); hit(st=st); ck(f'strength {st} without armour: ' + ('falls' if n else 'stays up'), sk('#kd') == n); run(3)
    ready(); z0 = tuple(pl.pos); hit(st=1); run(12); d = sum((a - b) ** 2 for a, b in zip(z0, pl.pos)) ** .5; ck('slides back about 2.2 blocks', 1.6 < d < 2.5, d)
    ready(); hit(st=1); o = run(80, lambda k: dict(keys='j' if 40 <= k < 60 else '')); ck('Space while lying: up in 13 ticks', kd(o) == [(13, 2), (40, 4), (53, 0)], kd(o)); ck('the same Space does not jump', (s.sc('#jBuf', 'view') or 0) == 0)
    ready(); hit(st=1); o = run(80, lambda k: dict(keys='j' if k == 9 else '')); ck('Space during the fall: up 2 ticks after she is down', kd(o) == [(13, 2), (15, 4), (28, 0)], kd(o))
    ready(); hit(st=1); run(30); b, r = hit(st=1); ck('hit while lying: damage only', b == a and r == ['player/hit_fx'] and sk('#kd') == 2, (b, r)); P('curHealth', 268); b, r = hit(st=2); ck('also by the strongest hit', b == a and sk('#kd') == 2)
    s.look = ('rlk:player/dash_go', 'rlk:combat/request', 'rlk:player/sk/begin', 'rlk:char/motion/go/guard'); ready(); hit(st=1); run(60, lambda k: dict(lc=k == 20, f=k == 25, rc=k == 30, q=k == 35)); ck('lying: no attack, parry, skill or dodge', not s.log and sk('#kd') == 2, s.log)
    ready(); P('curHealth', 5); s.log.clear(); hit(st=1); ck('a strong hit that kills: no knockdown, death takes over', sk('#kd') == 0 and P('curHealth') == 0); P('curHealth', 268)
    ready(); s.look = ('rlk:player/kd/start',); s.call('rlk:player/kd/force', ctx()); ck('player/kd/force: falls without a hit', sk('#kd') == 1); s.look = ()
    L = s.sc('#dmLen', 'tmp') or int(re.search(r'#dmLen tmp (\d+)', src('load')).group(1)); r = dies(True), dies(False)
    ck('who dies lying on the floor stays lying until the black room; standing: kneels as before', r == ([1, L + 1, 0, L], [1, -1, 0, -1]), r)

    s.look = ('rlk:player/def/pd', 'rlk:player/kd/start', 'rlk:player/sk/armour')
    ready(); press(1); tick(s, q=True); d0 = judged(); ck('a hit in the first ticks of a dodge: perfect dodge', d0[0] == 0 and 'player/def/pd' in d0[1], d0)
    ready(); s.call('rlk:player/def/dodge_stamp', ctx()); s.call('rlk:player/sk/load', C0); sk('#id', 1); sk('#st', 0); s.call('rlk:player/sk/begin', ctx()); d0 = judged(); ck('a skill right after a dodge closes the window of the dodge: armour, not a perfect dodge', d0 == (a // 2, ['player/sk/armour']) and s.sc('#dgEnd', 'cb') < 0, d0)
    ready(); hit(kb=5); n0 = len([e for e in s.ents if e.alive and 'rlk_plkb' in e.tags]); sk('#id', 1); sk('#st', 0); s.call('rlk:player/sk/begin', ctx()); ck('a skill ends the push of an earlier hit', n0 == 1 and not [e for e in s.ents if e.alive and 'rlk_plkb' in e.tags], n0); s.look = ()

# ---------------------------------------------------------------- 치우기
def busy():
    ready(); press(1); run(20, lambda k: dict(rc=k == 0)); return sk('#id') == 1 and sk('#be') == 24
def clean(): return (sk('#id'), sk('#sa'), sk('#gr'), sk('#kd'), sk('#rdy'), sk('#rq'), P('pmMoveLock')) == (0,) * 7
if 'mobs' in PARTS:
    ck('player/dodge/cut ends a skill silently', busy() and (s.call('rlk:player/dodge/cut', ctx()) or clean()) and sk('#be') == 24)
    ck('player/sk/respawn: state and energy empty', busy() and (s.call('rlk:player/sk/respawn', ctx()) or clean()) and (sk('#be'), sk('#bu')) == (0, 0))
    ck('static: respawn and init call it', all('function rlk:player/sk/respawn' in code(f) for f in ('player/hook_respawn', 'player/init')) and 'function rlk:player/hook_respawn' in src('player/on_respawn'))
    ready(); hit(st=1); run(30); s.call('rlk:player/dodge/cut', ctx()); ck('player/dodge/cut ends a knockdown', clean())
    ready(); sk('#be', 9); sk('#bu', 5); s.call('rlk:player/sk/load', C0); ck('/reload keeps the energy', (sk('#be'), sk('#bu')) == (9, 5))
    ready(15); H.body_of(s).tags.add('rlk_sk_tg'); s.call('rlk:player/sk/load', C0); ck('/reload lets the far target go', 'rlk_sk_tg' not in H.body_of(s).tags)
    ready(15); press(4); run(12, lambda k: dict(rc=k == 0)); n0 = len([e for e in s.ents if e.alive and 'rlk_sk_wv' in e.tags]); s.call('rlk:player/sk/cut', ctx()); ck('player/sk/cut removes flying waves', n0 >= 1 and not [e for e in s.ents if e.alive and 'rlk_sk_wv' in e.tags], n0)

# ---------------------------------------------------------------- 작은 적
def zombie(x=0.0, z=2.4, **sc):
    e = Ent('minecraft:zombie', (pl.pos[0] + x, 201.0, pl.pos[2] - z), (0.0, 0.0), ['rlk_mob', 'rlk_fl_placeholder', 'rlk_fl_ch']); s.ents.append(e); e.data.setdefault('NoAI', 0)
    for k, v in {**dict(mhpM=900, mhpC=900, flTk=0, stunT=-1), **sc}.items(): s.setsc(('e', e.id), k, v)
    return e
def E(e, o): return s.sc(('e', e.id), o) or 0
if 'mobs' in PARTS:
    ready(20); b = H.body_of(s); z = zombie(flTk=12); press(2); run(20, lambda k: dict(rc=k == 0)); ck('a small mob: its strike is cut off', E(z, 'flTk') <= 0 and E(z, 'mhpC') < 900 and E(z, 'kdT') == 0, (E(z, 'flTk'), E(z, 'mhpC')))
    z.alive = False; s.ents = [e for e in s.ents if e.alive]; ready(20); z = zombie(z=5); press(4); run(45, second(4, 12)); ck('크로스 웨이브 knocks a small mob down', E(z, 'kdT') > 0 and any('rlk_kd_seat' in e.tags for e in s.ents if e.alive), (E(z, 'kdT'), E(z, 'mhpC')))
    for _ in range(70):
        if E(z, 'kdT') >= 1: s.call('rlk:mob/kd/tick', ctx(z))
    ck('it stands up after 60 ticks, the seat is gone', E(z, 'kdT') == 0 and not any('rlk_kd_seat' in e.tags for e in s.ents if e.alive), E(z, 'kdT')); z.alive = False; s.ents = [e for e in s.ents if e.alive]

    ready(20); far = []      # x = right of the player, z = ahead; a target per place, one call of the hit function
    for f, x, z, want in (('thrust', 0, 4.6, 1), ('thrust', 0, 5.2, 0), ('lance', 0, 5.9, 1), ('lance', 0, 6.5, 0), ('lance', 2.2, 3.6, 1), ('lance', 2.2, 5.0, 0),
                          ('slash', -3, 0.1, 1), ('slash', 2.5, -2.5, 1), ('slash', -2.5, -2.5, 0), ('slash', 0, -3, 0), ('slash', 0, 5.0, 1),
                          ('round', 0, -3.5, 1), ('round', -2.5, -2.5, 1), ('round', 0, -4.4, 0), ('round', 0, 5.0, 1), ('round', 0, 5.5, 0)):
        e = zombie(x, z); HITS.clear(); sk('#co', 100); s.call('rlk:player/sk/hit/' + f, ctx()); n = len(HITS); e.alive = False; s.ents = [q for q in s.ents if q.alive]
        if n != want: far.append((f, x, z, n))
    ck('the hits reach as far as their pictures, each target once', not far, far)

# ---------------------------------------------------------------- HUD 줄
def part(i, k='text'): return s.storage['rlk:hud']['v']['extra'][i][k]
def dfn(k): return s.storage['rlk:hud']['def'][k]
if 'hud' in PARTS:
    ready(be=13); tick(s); ck('the HUD line shows 13 beta squares', part(6) == dfn('be_f')[13] and part(5) == dfn('be_e')[13])
    ready(); hit(dmg=60); trail = []
    for _ in range(60): tick(s); trail.append((sk('#n'), sk('#tr'), part(9) == dfn('hp_f')[sk('#n')], part(7) == dfn('hp_e')[sk('#tr')], part(8) == (dfn('hp_f')[sk('#tr')] if sk('#tr') > sk('#n') else '')))
    ck('the lost health: red squares from the tick of the hit, held 12 ticks, then shrinking to the health', all(all(x[2:]) for x in trail) and trail[0][1] == 120 > trail[0][0] and [x[1] for x in trail[:12]].count(120) >= 11 and trail[-1][0] == trail[-1][1], trail[:3] + trail[-1:])
    tick(s, keys='p'); c1 = part(12, 'color'); tick(s); c2 = part(12, 'color'); ck('burst key held: the burst panel; released: the beta panel', c1 != c2, (c1, c2))

    import random
    R = random.Random(5); ready(be=20, bu=8); bad = {}; seen = set()
    for k in range(420):          # whatever happens, every part of the line is the drawing of the state of that tick
        if R.random() < .05: sk('#be', max(0, min(32, sk('#be') + R.choice((1, 2, 8)))))
        if R.random() < .04: sk('#bu', max(0, min(32, sk('#bu') + R.choice((3, -12)))))
        if R.random() < .05: hit(dmg=R.choice((20, 60, 120)), st=R.choice((0, 0, 1)))
        if R.random() < .02: P('curHealth', 268)
        if P('curHealth') < 1: P('curHealth', 30)
        tick(s, **({'slot': R.randrange(4), 'rc': R.random() < .5} if R.random() < .1 else {}), keys=R.choice(('', '', '', 'p', 'j')), q=R.random() < .05)
        n, t, be, bu = -(-P('curHealth') * 120 // P('maxHealth')), sk('#tr'), sk('#be'), sk('#bu')
        for name, ok in (('hp', part(9) == dfn('hp_f')[n] and part(9, 'color') == ('#FEFF00' if n > 30 else '#FEFF01')), ('lost', part(7) == dfn('hp_e')[t] and part(8) == (dfn('hp_f')[t] if t > n else '')),
                         ('be', part(5) == dfn('be_e')[be] and part(6) == dfn('be_f')[be]), ('bu', part(3) == dfn('bu_e')[bu] and part(4) == dfn('bu_f')[bu]),
                         ('glow', part(10) in ('', dfn('glow_be')[be], dfn('glow_bu')[bu])), ('slot', part(18) == dfn('sel')[sk('#slot')])):
            seen.add((name, part({'hp': 9, 'lost': 8, 'be': 6, 'bu': 4, 'glow': 10, 'slot': 18}[name])))
            if not ok: bad.setdefault(name, (k, n, t, be, bu))
    ck('the HUD line is the drawing of the state on every tick of a random run', not bad and len(seen) > 60, (bad, len(seen)))

ck('no swallowed command error', not s.errors, list(s.errors.items())[:6]); print('missing', {k: v for k, v in s.missing.items() if k != 'rlk:player/elem_tick'})
print(f'{sum(OK)}/{len(OK)} {time.process_time() - T0:.1f}s'); sys.exit(0 if all(OK) else 1)
