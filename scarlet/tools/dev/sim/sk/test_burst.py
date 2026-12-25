"""test_burst.py [<pack>] [static] [skills] [hurt] [drive] [leap]: 버스트 스킬 넷의 타격 · 소모 · 넉다운 · 균형치 · 회복 · 무적, 오버 드라이브의 버프, 라이징 브레이크의 도약(README 7절).
입력은 test_input.py. 팩은 읽기만 한다. 이름을 붙이면 그 부분만 돈다(서로 기대지 않으므로 한꺼번에 돌리면 빠르다). 플레이어 자신이 몸인 세계(아바타 없음)라 클립은 보지 않고, 도약만
아바타 하나와 작은 물리(Motion · 바닥 · 벽)로 본다: 진짜 물리는 tools/dev/client 로 찍은 화면."""
import math, re, time
from full import *
T0 = time.process_time(); OK = []; FN = DP / 'data/rlk/function'; PARTS = sys.argv[2:] or ['static', 'skills', 'hurt', 'drive', 'leap']
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i if not ok else '')
def src(f): return (FN / (f + '.mcfunction')).read_text(encoding='utf-8')
def code(f): return [l for l in src(f).split('\n') if l.strip() and l[0] != '#']
COST = {1: 12, 2: 12, 3: 12, 4: 16}; OUT = {1: 36, 2: 48, 3: 21, 4: 84}; HIT = {1: [13], 2: [34], 3: [4], 4: list(range(28, 56, 3)) + [64]}

if 'static' in PARTS:
    bad = {}
    for n in COST:
        t, g = src(f'player/sk/b{n}/go'), src(f'char/motion/go/bu{n}'); v = [int(re.search(p_, x).group(1)) for p_, x in ((r'#clip sk (\d+)', t), (r'#out sk (\d+)', t), (r'pmClip (\d+)', g), (r'pmOut (\d+)', g))]
        if f'go/bu{n}\n' not in t or v[0] != v[2] or v[1] != v[3] or v[1] != OUT[n]: bad[n] = v
    ck('clip numbers and exit ticks of the bursts = char/motion/go', not bad, bad)
    un = src('uninstall'); ck('uninstall removes the storage of the leap', all(f'data remove storage rlk:skill {k}' in un for k in ('b2', 'p', 'q')))
    bad = [p.relative_to(FN).as_posix() for p in FN.rglob('*.mcfunction') if re.search(r'players (operation #bu sk -?=|remove #bu sk|reset #bu sk)', p.read_text(encoding='utf-8'))]; ck('the energy is taken in one place (and set by the test command player/en/full)', sorted(bad) == ['player/en/full.mcfunction', 'player/sk/in/try_b.mcfunction'], bad)
    ck('death and respawn end the overdrive, a cut does not', all('function rlk:player/sk/od/clear' in code(f) for f in ('player/death/start', 'player/sk/respawn')) and 'od/' not in '\n'.join(code('player/sk/cut') + code('player/sk/stop') + code('player/sk/zero')))
    fx = [p for p in (FN / 'player/sk/fx').rglob('*.mcfunction')]; card = {x for p in fx for g in re.findall(r'Tags:\[([^\]]*)\]', p.read_text(encoding='utf-8')) for x in re.findall(r'"([^"]+)"', g)}
    hand = {x for p in set(FN.rglob('*.mcfunction')) - set(fx) for x in re.findall(r'\btag \S+ (?:add|remove) (\S+)', p.read_text(encoding='utf-8'))}          # a tag of a card that another function takes away leaves the card without its frames: it stays for ever
    bad = sorted({(x, y) for x in card for y in hand if re.fullmatch(re.sub(r'\\\$\\\(\w+\\\)', '.*', re.escape(y)), x)}); ck('no other function gives or takes the tags of the effect cards', not bad and len(card) > 300, (len(card), bad[:6]))
    ck('no function says a skill name', not [l for p in (FN / 'player/sk').rglob('*.mcfunction') for l in p.read_text(encoding='utf-8').split('\n') if re.match(r'(execute .* run )?(title|tellraw|say) ', l)])

s, pl = begin(); me = ('e', pl.id)
def ctx(e=None): e = e or pl; return Ctx(e, tuple(e.pos), tuple(e.rot))
def sk(h, v=None): return (s.sc(h, 'sk') or 0) if v is None else s.setsc(h, 'sk', v)
def P(o, v=None): return (s.sc(me, o) or 0) if v is None else s.setsc(me, o, v)
for l in ('player/sk/load', 'player/hud/setup'): s.call('rlk:' + l, C0)
for k, v in (('#4', 4), ('#10', 10), ('#neg1', -1), ('#100', 100), ('#1000', 1000)): s.setsc(k, 'tmp', v)
H.hold(s, True); HITS = []; _call = s.call
def call(fid, c, macro=None):
    if fid == 'rlk:combat/apply': HITS.append(dict(t=s.t, id=sk('#id'), k=sk('#t'), dmg=s.sc('#dmg', 'tmp'), crit=s.sc('#crit', 'tmp') or 0, dn=s.sc('#skDown', 'tmp') or 0, sk=s.sc('#skillDmg', 'tmp') or 0, on=c.ex.id))
    return _call(fid, c, macro)
s.call = call
def ready(dist=2.6, bu=32, be=32, wait=45):
    s.call('rlk:player/sk/cut', ctx()); H.place_player(s, 880.5, 8.5 + dist); H.place_body(s, 880.5, 8.5); pl.rot = [180.0, 0.0]; P('curHealth', 268); P('dashInvT', 0); P('critChance', 0); sk('#od', 0)      # the look = at her
    tick(s, slot=5)
    for _ in range(wait): tick(s)
    sk('#lay', -3); sk('#layS', -3); s.judged.clear(); HITS.clear(); sk('#be', be); sk('#bu', bu); s.log.clear()
def run(n, f=lambda k: {}):
    out = []
    for k in range(n): tick(s, **f(k)); out.append({x: sk('#' + x) for x in ('id', 't', 'sa', 'inv', 'bu', 'be', 'kd', 'od')} | dict(lock=P('pmMoveLock'), hp=P('curHealth')))
    return out
def fire(n): tick(s, slot=n - 1); HITS.clear(); s.log.clear(); tick(s, keys='p'); assert sk('#id') == n + 4, (n, sk('#id'))          # the number, then the burst key. This tick is tick 1 of the skill
def rel(t0): return [x['t'] - t0 for x in HITS]
def hit(dmg=60, st=0, kb=5, cm=0):          # one enemy hit through the judge of dodge and parry; returns (health lost, functions called)
    b = H.body_of(s); s.log.clear(); sk('#hitStr', st); h0 = P('curHealth'); e = Ent('minecraft:marker', tuple(pl.pos), (0.0, 0.0), ['rlk_plkb_source']); s.ents.append(e)
    for k, v in (('#hcK', 1), ('#hcC', cm), ('#hcNP', 0), ('#hcND', 0), ('#cmDmg', dmg), ('#cmKB', kb)): s.setsc(k, 'tmp', v)
    b.tags.add('rlk_hc_atk'); s.call('rlk:player/hit_in', ctx()); e.alive = False; s.ents = [x for x in s.ents if x.alive]; r = [x[1].split('/', 1)[1] for x in s.log]; s.log.clear(); return h0 - P('curHealth'), r
def zombie(x=0.0, z=2.4, y=0.0, **sc):
    e = Ent('minecraft:zombie', (pl.pos[0] + x, 201.0 + y, pl.pos[2] - z), (0.0, 0.0), ['rlk_mob', 'rlk_fl_placeholder', 'rlk_fl_tr']); s.ents.append(e); e.data.setdefault('NoAI', 0)
    for k, v in {**dict(mhpM=9000, mhpC=9000, flTk=0, stunT=-1), **sc}.items(): s.setsc(('e', e.id), k, v)
    return e
def gone(*es):
    for e in es: e.alive = False
    s.ents = [e for e in s.ents if e.alive]
ATK = P('atk')

# ---------------------------------------------------------------- 네 스킬: 소모 · 타격 틱 · 피해 · 풀림
if 'skills' in PARTS:
    CO = {1: [900], 2: [1200], 3: [250 * 135 // 100], 4: [78] * 10 + [910]}; DN = {1: [2], 2: [2], 3: [0], 4: [0] * 10 + [2]}
    for n in COST:
        ready(); b0 = H.bal(s); fire(n); t0 = s.t - 1; x0 = dict(bu=sk('#bu'), sa=sk('#sa'), inv=sk('#inv'), lock=P('pmMoveLock')); b = []; o = run(110, lambda k: b.append(H.bal(s)) or {}); b.append(H.bal(s)); end = next(k for k, x in enumerate(o) if x['id'] == 0) + 2
        ck(f'burst {n}: takes {COST[n]} squares, ' + ('invincible, no armour' if n == 4 else 'armoured') + ', locked', x0 == dict(bu=32 - COST[n], sa=int(n != 4), inv=int(n == 4), lock=1) and o[-1]['be'] == 32, x0)
        ck(f'burst {n}: hits on its ticks, free on its exit tick', rel(t0) == HIT[n] and end == OUT[n] and (o[-1]['sa'], o[-1]['inv'], o[-1]['lock']) == (0, 0, 0), (rel(t0), end))
        ck(f'burst {n}: armour or invincibility to the last tick', all((x['inv'] if n == 4 else x['sa']) == 1 for x in o[:end - 2]))
        ck(f'burst {n}: damage and knockdown of every hit', [x['dmg'] for x in HITS] == [ATK * c // 100 for c in CO[n]] and [x['dn'] for x in HITS] == DN[n] and all(x['sk'] == 1 for x in HITS), [(x['dmg'], x['dn']) for x in HITS])
        ck(f'burst {n}: ' + ('two notches' if n == 2 else 'nothing') + ' of the balance', min(b) - b0 == (-2 if n == 2 else 0), (b0, b))
    ck('no flag is left behind', all((s.sc(k, 'tmp') or 0) == 0 for k in ('#skillDmg', '#skDown', '#skShield')) and all(sk(k) == 0 for k in ('#bl', '#dn', '#kb', '#sh', '#mk', '#far')))
    far = []          # x = right of the player, z = ahead, y = above; a target per place, one call of the hit function
    for f, x, z, y, want in (('ring', 0, 5.3, 0, 1), ('ring', 0, -5.3, 0, 1), ('ring', 3.7, 3.7, 0, 1), ('ring', 0, 5.8, 0, 0), ('spin', 0, 4.0, 0, 1), ('spin', -2.8, -2.8, 0, 1), ('spin', 0, 4.5, 0, 0),
                             ('shock', 0, 6.1, 0, 1), ('shock', 0, 6.6, 0, 0), ('shock', 0, -3.5, 0, 1), ('shock', 0, -4.0, 0, 0), ('shock', 4.6, 1.3, 0, 1),
                             ('storm', 0, 8.8, 0, 1), ('storm', 6.2, -6.2, 0, 1), ('storm', 0, 9.3, 0, 0), ('storm', 0, 5.0, 7.5, 1), ('storm', 0, 2.0, 11.5, 1), ('storm', 0, 0, 13.0, 0)):
        ready(30, wait=2); e = zombie(x, z, y); HITS.clear(); sk('#co', 100); s.call('rlk:player/sk/hit/' + f, ctx()); m = len(HITS); gone(e)
        if m != want: far.append((f, x, z, y, m))
    ck('the hits reach as far as their pictures, each target once', not far, far)
    ready(30); a, b, c = zombie(0, 3), zombie(3, -2), zombie(-4, 1); fire(1); run(40); ck('퍼니싱 엣지: everyone around', sorted(x['on'] for x in HITS) == sorted(e.id for e in (a, b, c)), [x['on'] for x in HITS]); gone(a, b, c)

    ready(); P('curHealth', 100); fire(4); o = run(100); g = [y['hp'] - x['hp'] for x, y in zip(o, o[1:])]; w = [268 * k // 10000 for k in [135 * (j + 1) for j in range(10)] + [1575]]; ck('템페스트: health back at every cut that lands, 15.75 % in all', [x for x in g if x] == [b - a for a, b in zip([0] + w, w)], [x for x in g if x])
    ready(30); P('curHealth', 100); fire(4); o = run(100); ck('템페스트 into the air: no hit, no health', not HITS and o[-1]['hp'] == 100, (len(HITS), o[-1]['hp']))
    ready(30); e = [zombie(1.5 * k, 3) for k in range(4)]; P('curHealth', 100); fire(4); o = run(28); ck('템페스트 on four: the health of one cut, not of four', len(HITS) == 4 and o[-1]['hp'] == 100 + 268 * 135 // 10000, (len(HITS), o[-1]['hp'])); run(80); gone(*e)
    ready(); P('curHealth', 265); fire(4); o = run(100); ck('the health stops at its maximum', o[-1]['hp'] == 268, o[-1]['hp'])

# ---------------------------------------------------------------- 맞을 때
if 'hurt' in PARTS:
    s.look = ('rlk:player/knockback/start', 'rlk:player/kd/start', 'rlk:player/sk/fx/sa_break', 'rlk:player/hit_fx', 'rlk:player/def/pd', 'rlk:player/def/pp', 'rlk:player/sk/armour', 'rlk:player/def/dg_refund')
    ready(); full_, r = hit(); ck('a plain hit', full_ == 60 * 160 // 198 * 228 // 100 and 'knockback/start' in r, (full_, r))
    for n in (1, 2, 3):
        ready(); fire(n); run(6 if n != 3 else 2); a, r = hit(st=1); ck(f'burst {n}: a strong hit: half the damage, no push, no fall, the skill goes on', a == full_ // 2 and 'kd/start' not in r and 'knockback/start' not in r and sk('#id') == n + 4, (a, r))
        a, r = hit(st=2); ck(f'burst {n}: strength 2 breaks the armour', a == full_ and 'kd/start' in r and (sk('#kd'), sk('#id'), sk('#sa')) == (1, 0, 0), (a, r))
    ready(); fire(4); bad = []; k0 = 1
    for k in range(82):
        for st in (0, 1, 2):
            for cm in (0, 2): a, r = hit(st=st, cm=cm); bad += [(k0, st, cm, a, r)] if a or r or sk('#id') != 8 or sk('#kd') else []
        s.call('rlk:player/kd/force', ctx()); bad += [(k0, 'force')] if sk('#kd') or sk('#id') != 8 else []; tick(s); k0 += 1
    ck('템페스트: nothing touches her in its 83 ticks: no damage, push, fall, perfect dodge or energy', not bad and sk('#bu') == 16 and k0 == 83, (len(bad), bad[:4], sk('#bu'), k0))
    ck('nothing of the judged hit is left', all((s.sc(k, 'tmp') or 0) == 0 for k in ('#hcK', '#hcNP', '#hcND')) and not any('rlk_hc_atk' in e.tags for e in s.ents), {k: s.sc(k, 'tmp') for k in ('#hcK', '#hcC', '#hcNP', '#hcND')})
    run(6); a, r = hit(st=1); ck('... and after it a hit is a hit again', a == full_ and 'kd/start' in r and sk('#inv') == 0, (a, r)); s.look = ()

    def clean(): return {k: sk(k) for k in ('#id', '#sa', '#inv', '#gr', '#kd', '#rdy', '#rq', '#qb')} | dict(lock=P('pmMoveLock'))
    for n in COST:
        ready(); fire(n); run(2); s.call('rlk:player/dodge/cut', ctx()); c1 = clean(); od = sk('#od'); ck(f'burst {n}: player/dodge/cut (a cutscene, death) ends it silently', not any(c1.values()) and sk('#bu') == 32 - COST[n] and (od > 0) == (n == 3), (c1, od))
    ready(); fire(4); run(5); s.call('rlk:player/sk/load', C0); ck('/reload during 템페스트: not invincible for ever', sk('#inv') == 0 and sk('#id') == 0 and sk('#bu') == 16, (sk('#inv'), sk('#id')))
    ready(); s.call('rlk:player/kd/force', ctx()); ck('without it player/kd/force still knocks her down', sk('#kd') == 1); s.call('rlk:player/sk/cut', ctx())

# ---------------------------------------------------------------- 오버 드라이브
POSES = {'rlk:char/motion/' + x for x in ('spawn', 'clip/whole', 'clip/upper', 'clip/steps', 'loco/tick', 'loco/enter', 'yaw', 'cleanup', 'turn/cut_on', 'turn/cut')} | {'rlk:view/face_aim', 'rlk:view/face_tg'}
if 'drive' in PARTS:
    def combo(T):          # the left button all the time: (ticks of the hits, their damage)
        P('comboStep', 0); P('atkCD', 0); HITS.clear(); t0 = s.t; H.place_player(s, 880.5, 10.3); run(T, lambda k: dict(lc=True)); return [x['t'] - t0 for x in HITS], [x['dmg'] for x in HITS]
    ready(1.8); h0, d0 = combo(320); sk('#od', 0); ready(1.8); sk('#od', 10000); h1, d1 = combo(320); sk('#od', 0)
    g = lambda h: [b - a for a, b in zip(h, h[1:])]; ck('basic attacks: 35 % faster', 1.31 < len(h1) / len(h0) < 1.39, (len(h0), len(h1), len(h1) / len(h0)))
    ck('basic attacks: 35 % stronger', d1[:4] == [ATK * (c * 135 // 100) // 100 for c in (100, 100, 110, 140)] and d0[:4] == [ATK * c // 100 for c in (100, 100, 110, 140)], (d0[:4], d1[:4]))
    ck('basic attacks: still four cuts in their order, an even beat', [d1[k % 4] for k in range(len(d1))] == d1 and all(b in (3, 4, 5, 6, 7, 8, 9, 10, 11, 12) for b in g(h1)) and all(max(g(h1)[k::4]) - min(g(h1)[k::4]) <= 1 for k in range(4)), (g(h0)[:8], g(h1)[:16]))
    # the same with an avatar: its clips have hit stop, and the held ticks count for the speed too (only the pose functions are left out)
    avd = Ent('mannequin', (880.5, 201.0, 10.3), (180.0, 0.0), ['rlk_av', 'rlk_body']); avd.data['ground'] = True; s.ents.append(avd); pl.tags.discard('rlk_body'); real = s.call; at = []
    def posed(fid, c, macro=None):
        if fid == 'rlk:combat/apply': at.append((s.t, P('atkStep'), P('pmClip'), P('pmTick')))
        if fid.startswith(('rlk:char/motion/c/', 'rlk:char/motion/l/')) or fid in POSES or fid.startswith('rlk:char/motion/arc/') and fid.endswith(('/new', '/step')): return 1
        return real(fid, c, macro)
    s.call = posed; ready(1.8)
    def beat(T, od):
        sk('#od', od); sk('#odA', 0); at.clear()
        for o in ('comboStep', 'atkCD', 'atkHit', 'pmHs', 'pmClip', 'pmTick'): P(o, 0)
        for k in range(T):
            H.place_player(s, 880.5, 10.3); H.place_body(s, 880.5, 8.5); avd.pos = [880.5, 201.0, 10.3]; avd.rot = [180.0, 0.0]; s.setsc(('e', H.body_of(s).id), 'mhpC', 8000); tick(s, lc=True)
        t = [x[0] for x in at]; n = (len(t) - 1) // 4; return (t[4 * n] - t[0]) / n, sorted({x[1:] for x in at})
    p0, k0 = beat(330, 0); p1, k1 = beat(330, 10000); sk('#od', 0); s.call = real; gone(avd); pl.tags.add('rlk_body'); [e.tags.discard('rlk_lock') for e in s.ents]
    ck('basic attacks with hit stop: 35 % faster too, every cut on the same tick of its clip', abs(p0 / p1 - 1.35) < .03 and k0 == k1 and len(k1) == 4, (p0, p1, k0, k1))
    ready(); fire(3); on = sk('#od'); run(60); n = 0; a = sk('#od'); run(100); b = sk('#od'); pl.tags.add('rlk_mb_camh'); run(50); c = sk('#od'); pl.tags.discard('rlk_mb_camh')
    gone(*[e for e in s.ents if 'rlk_av' in e.tags]); pl.tags.add('rlk_body')      # (the lock made the avatar this bare world does not have: mboss/cam/av)
    while sk('#od') and n < 500: tick(s); n += 1
    ck('it lasts 20 seconds from the press, and stands still in a cutscene', on in (399, 400) and a - b == 100 and c == b and b - n == 0, (on, a, b, c, n))
    ready(); sk('#od', 100); fire(3); ck('used again: 20 seconds from the start, not more', sk('#od') in (399, 400), sk('#od'))
    ready(); sk('#od', 0); tick(s, slot=1); HITS.clear(); tick(s, rc=True); run(40); x0 = [x['dmg'] for x in HITS]; ready(); sk('#od', 5000); tick(s, slot=1); HITS.clear(); tick(s, rc=True); run(40); x1 = [x['dmg'] for x in HITS]
    ck('the cuts of the beta skills are stronger too', len(x0) == len(x1) == 1 and x1[0] == ATK * (ATK and s.sc('#c21', 'sk') * 135 // 100) // 100, (x0, x1))
    ready(4); sk('#od', 5000); tick(s, slot=3); HITS.clear(); tick(s, rc=True); run(60); ck('the flying waves are not', [x['dmg'] for x in HITS] == [ATK * s.sc('#c41', 'sk') // 100, ATK * s.sc('#c42', 'sk') // 100], [x['dmg'] for x in HITS])
    s.look = ('rlk:char/motion/tint/off', 'rlk:char/motion/tint/half', 'rlk:char/motion/tint/red'); lit = lambda t0: [(t - t0, n.rsplit('/', 1)[1]) for t, n, *_ in s.log]
    ready(bu=32); s.log.clear(); fire(3); t0 = s.t; run(40); r = lit(t0); ck('the red light of the cast: full, half, gone after 26 ticks', [x[1] for x in r] == ['red', 'half', 'off'] and r[2][0] - r[1][0] == 6, r)
    ready(bu=32); fire(3); run(21); s.log.clear(); s.call('rlk:player/sk/od/clear', ctx()); ck('she dies before that: the light goes at once', [x[1] for x in lit(0)] == ['off'], s.log)
    ready(bu=32); fire(3); run(22); s.log.clear(); s.call('rlk:player/sk/cut', ctx()); r = [x[1] for x in lit(0)]; ck('a cutscene right after the cast: the light goes at once, the buff stays', r == ['off'] and sk('#od') > 300, (r, sk('#od'), P('pmRed')))
    ready(bu=32); fire(3); run(20); s.log.clear(); fire(1); run(30); r = [x[1] for x in lit(0)]; ck('퍼니싱 엣지 right after it keeps its own light', r == ['half', 'off'], r); s.look = ()
    ready(); sk('#od', 300); s.call('rlk:player/sk/respawn', ctx()); a = sk('#od'); sk('#od', 300); s.call('rlk:player/sk/load', C0); ck('respawn ends it, /reload does not', (a, sk('#od')) == (0, 300), (a, sk('#od'))); sk('#od', 0)

# ---------------------------------------------------------------- 라이징 브레이크의 도약: 아바타 하나와 작은 물리
if 'leap' in PARTS:
    ready(30, wait=2); av = Ent('mannequin', (880.5, 201.0, 60.5), (180.0, 0.0), ['rlk_av', 'rlk_body']); s.ents.append(av); pl.tags.discard('rlk_body')
    def leap(floor=lambda x, z: 201.0, wall=lambda x, z: False, target=None, move=None, ceil=999.0):
        """the avatar jumps from (880.5, 60.5) looking to -z; one tick = b2/air, the clip's clock, the skill's clock, then vanilla's move. Returns [(clip tick shown, x, y, z)]"""
        av.pos = [880.5, floor(880.5, 60.5), 60.5]; av.rot = [180.0, 0.0]; av.data['ground'] = True; s.motion.pop(av.id, None)
        for e in s.ents: e.tags.discard('rlk_sk_tg')
        if target: target.tags.add('rlk_sk_tg')
        for k, v in (('#id', 6), ('#t', 0), ('#clip', 28), ('#fall', 0)): sk(k, v)
        P('pmClip', 28); P('pmTick', 0); P('pmHs', 0); out = []
        for k in range(120):
            s.motion[av.id] = [0.0, 0.0, 0.0]; s.call('rlk:player/sk/b2/air', ctx())
            if P('pmHs') >= 1: P('pmHs', P('pmHs') - 1)
            else: P('pmTick', P('pmTick') + 1); sk('#t', sk('#t') + 1)
            out.append((P('pmTick'), *av.pos)); assert P('pmTick') == sk('#t')
            if P('pmTick') >= 34: break
            m = s.motion[av.id]; x, y, z = av.pos; air = y > floor(x, z) + 1e-6; vy = m[1] if m[1] or not air else -0.0
            for i, d in ((0, m[0]), (2, m[2])):          # vanilla: x and z are clipped by blocks on their own
                q = list(av.pos); q[i] += d
                if not wall(q[0], q[2]) and floor(q[0], q[2]) <= y + 1e-6: av.pos = q
            f = floor(av.pos[0], av.pos[2]); y1 = min(y + vy, ceil); av.data['ground'] = vy < 0 and y1 <= f; av.pos[1] = max(y1, f)
            if k < 2: av.data['ground'] = True
            if move and target: target.pos[0] += move[0]; target.pos[2] += move[1]
        return out
    o = leap(); top = max(y for _, _, y, _ in o); up = [c for c, _, y, _ in o if y > 201.0]; ck('on flat ground: five blocks up, in the air from tick 4, the impact at tick 34', abs(top - 206.0) < .02 and up[0] == 4 and [c for c, *_ in o] == list(range(1, 35)) and o[-1][2] == 201.0 and o[-2][2] > 201.0, (top, up[0], o[-3:]))
    ck('no target: 2.5 blocks ahead', abs((60.5 - o[-1][3]) - (.4 * 2.6 + 1.6)) < .1 and abs(o[-1][1] - 880.5) < .01, 60.5 - o[-1][3]); hang = [z for c, _, y, z in o if 13 <= c <= 26]; ck('she hangs still between the two', max(hang) - min(hang) < .01, (min(hang), max(hang)))
    step = [abs(b[2] - a[2]) for a, b in zip(o, o[1:])]; ck('no step of more than a block in a tick', max(step) <= 1.01, max(step))
    # broken off (a strong blow, a forced knockdown, death, a scene): she stops rising and falls; in the fall she keeps her speed
    r = {}
    for k in (3, 5, 8, 11, 15, 26, 30):
        av.pos = [880.5, 201.0, 60.5]; s.motion[av.id] = [0.0, 0.0, 0.0]
        for a, v in (('#id', 6), ('#t', k - 1), ('#clip', 28), ('#fall', 0)): sk(a, v)
        P('pmClip', 28); P('pmTick', k - 1); P('pmHs', 0); s.call('rlk:player/sk/b2/air', ctx()); up = s.motion[av.id][1]; s.call('rlk:player/sk/stop', ctx()); r[k] = (round(up, 2), round(s.motion[av.id][1], 2), sk('#id'))
    ck('broken off while she rises: the body does not fly on; in the air and in the fall nothing changes', all(u > 0 and v == 0 for u, v, i in (r[3], r[5], r[8], r[11])) and all(u == v and u <= 0 for u, v, i in (r[15], r[26], r[30])) and all(i == 0 for *_, i in r.values()), r)
    e = zombie(); r = {}
    for d in (1.0, 2.0, 4.0, 7.0, 10.0): e.pos = [880.5, 201.0, 60.5 - d]; o = leap(target=e); r[d] = round(abs(o[-1][3] - e.pos[2]), 2)
    ck('she comes down 1.8 blocks in front of the target, near or far', all(abs(v - 1.8) < .05 for v in r.values()), r)
    e.pos = [882.5, 201.0, 55.5]; o = leap(target=e, move=(0.05, 0.0)); d = math.dist((o[-1][1], o[-1][3]), (e.pos[0], e.pos[2])); ck('the target walks on: aimed again when she falls', d < 2.6, d)
    e.pos = [880.5, 201.0, 54.5]; o = leap(target=e, wall=lambda x, z: z < 58.0); ck('a wall stops her, she comes down at it', o[-1][3] >= 58.0 and o[-1][0] == 34 and o[-1][2] == 201.0, o[-1])
    o = leap(floor=lambda x, z: 201.0 if z > 59.5 else 199.0); ck('the ground two blocks lower: she falls on in the last pose, then the impact on the ground', o[-1][0] == 34 and o[-1][2] == 199.0 and [c for c, *_ in o].count(33) == 3, [x[0] for x in o[-6:]])
    o = leap(floor=lambda x, z: 201.0 if z > 59.5 else 202.0); ck('the ground a block higher: the impact comes with it', o[-1][0] == 34 and o[-1][2] == 202.0 and len(o) in (32, 33, 34), (o[-1], len(o)))
    o = leap(floor=lambda x, z: 201.0 if z > 59.5 else -900.0); ck('no ground at all: the skill does not hang for ever', o[-1][0] == 34 and len(o) <= 80, len(o))
    o = leap(ceil=203.0); ck('under a ceiling: the same clock', o[-1][0] == 34 and o[-1][2] == 201.0 and len(o) <= 34, (len(o), o[-1]))
    aim = Ent('marker', (880.5, 202.0, 45.5), (0.0, 0.0), ['rlk_aim']); s.ents.append(aim); r = []; s.setsc('#fk', 'view', 0)      # combat/face comes before the aim in the game: no movement key
    for z, az, want in ((55.0, 45.5, True), (52.0, 45.5, True), (49.8, 45.5, False), (52.0, 52.5, True), (48.0, 47.5, False)):
        av.pos = [880.5, 201.0, 60.5]; e.tags.discard('rlk_sk_tg'); e.pos = [880.5, 201.0, z]; aim.pos[2] = az; s.call('rlk:player/sk/b2/aim', ctx()); r.append(('rlk_sk_tg' in e.tags) == want); e.tags.discard('rlk_sk_tg')
    ck('the target: the one aimed at or one ahead, up to ten blocks', all(r), r); gone(e, aim, av); pl.tags.add('rlk_body')

ck('no swallowed command error', not s.errors, list(s.errors.items())[:6]); ck('no missing function', not {k for k in s.missing if k != 'rlk:player/elem_tick'}, s.missing)
print(f'{sum(OK)}/{len(OK)} {time.process_time() - T0:.1f}s'); sys.exit(0 if all(OK) else 1)
