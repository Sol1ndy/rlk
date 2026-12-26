"""test_dodge.py [<pack>] [way keys walls loose walk table numbers parry]: 퍼펙트 닷지가 가는 쪽 · 거리 · 동작(player/dodge/way · away · speed4 · speed5 · drift, char/motion/beat/dodge). 팩은 읽기만 한다.
numbers = 대미지 숫자가 어디에도 없다 / parry = 퍼펙트 패링 소리의 크기(12-24f 의 0.7배), 이어 치는 공격 안에서의 작은 빛.
아바타가 있는 세계다: 카메라(플레이어)와 몸(rlk_av)이 따로 있고, 아바타의 Motion 과 땅의 마찰(0.6 x 0.91)은 여기서 센다."""
import sys, math, itertools
from full import *
OK = []
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i if not ok else '')
s, pl = begin(); me = ('e', pl.id); PARTS = sys.argv[2:] or ['way', 'keys', 'walls', 'loose', 'walk', 'table', 'numbers', 'parry']
for l in (DP / 'data/rlk/function/load.mcfunction').read_text(encoding='utf-8').split('\n'):
    if l.startswith('scoreboard players set ') and l.split()[4] in ('tmp', 'view', 'cb'): s.cmd(split(l), C0)
if (DP / 'data/rlk/function/diff/apply.mcfunction').exists(): s.call('rlk:diff/apply', C0); s.setsc('#qk', 'opt', 0)          # 12-24g: the windows come from the difficulty; the patterns at the ticks of their tables
H.hold(s, True); s.cache.pop('rlk:view/stop_h', None)          # the suites' world empties it
def P(o, v=None): return (s.sc(me, o) or 0) if v is None else s.setsc(me, o, v)
def ctx(): return Ctx(pl, tuple(pl.pos), tuple(pl.rot))
AT = (880.5, 201.0, 12.5)
av = Ent('mannequin', AT); av.tags |= {'rlk_av', 'rlk_body', 'rlk_view'}; av.data['ground'] = True; av.data['Motion'] = [0.0] * 3; s.ents.append(av); pl.tags.discard('rlk_body')
CALLS = []; _call = s.call; WATCH = ('rlk:char/motion/go/', 'rlk:player/dodge/way', 'rlk:player/dodge/away', 'rlk:player/def/pd_go')
def call(fid, c, macro=None):
    if fid.startswith(WATCH): CALLS.append((s.t, fid.split('/')[-1]))
    return _call(fid, c, macro)
s.call = call
def norm(a): return (a + 180) % 360 - 180
TAB = []
FN = DP / 'data/rlk/function'; code = lambda n: [l for l in (FN / (n + '.mcfunction')).read_text(encoding='utf-8').split('\n') if l.strip() and not l.startswith('#')]
def table(mv):
    """the way of a dodge that evaded a blow, tick by tick (b x 1000), as the pack has it: 4 = a wide dodge, 5 = a perfect dodge in the slow world (the leap, then the drift in the air)"""
    s.setsc('#dgMv', 'cb', mv); _call('rlk:player/dodge/len', ctx()); n = P('dashMoveT'); out = []
    for k in range(n, 0, -1): P('dashMoveT', k); _call('rlk:player/dodge/speed', ctx()); out.append(s.sc('#dgSp', 'tmp') or 0)
    P('dashMoveT', 0); s.setsc('#dgDr', 'cb', 10 if mv == 5 else 0); P('pmClip', 12); s.cache['rlk:player/dodge/step'] = []
    while (s.sc('#dgDr', 'cb') or 0) >= 1: _call('rlk:player/dodge/drift', ctx()); out.append(s.sc('#dgSp', 'tmp') or 0)
    s.cache.pop('rlk:player/dodge/step', None); P('pmClip', 0); return out
WIDE, TAB = table(4), table(5); STEP = sum(TAB) / 1000; N = len(TAB)
MOVE = [split(l) for l in code('player/tick') if 'player/dash_move_tick' in l or 'player/dodge/drift' in l]          # the lines of the pack's own tick that move the body
POST = [split(l) for l in code('player/def/beat/post') if 'player/dash_move_tick' in l]                            # ... and the first step of a perfect dodge, in the tick of the blow
def one(cam=0.0, start='', later=None, jd=1, dist=6.0, bear=0.0, loose=False, ticks=None, walk=False, act=None):
    """camera yaw, the keys at the press and from the next tick on, ticks from the press to the blow, her distance and bearing (0 = the picture's middle) -> a row per tick"""
    b = H.body_of(s); later = start if later is None else later; _call('rlk:player/def/beat/end', C0)
    for o in ('dashMoveT', 'dashCool', 'dashInvT', 'atkCD', 'dgBuf', 'pmClip', 'pmTick', 'dashUpN', 'pmMoveLock'): P(o, 0)
    s.setsc('#vDg', 'view', 0); s.setsc('#dgDr', 'cb', 0); av.pos = AT; pl.pos = AT; pl.rot = [cam, 0.0]; av.rot = [cam, 0.0]; s.motion[av.id] = [0.0] * 3
    a = math.radians(cam + bear); b.pos = (AT[0] - math.sin(a) * dist, 201.0, AT[2] + math.cos(a) * dist); CALLS.clear(); rows = []
    for k in range(ticks or jd + N + 4):
        s.t += 1; s.keys = set(start if k < 1 else later)
        s.cmd(split('execute store result score #now cb run time query gametime'), C0); s.cmd(split('scoreboard players operation #now cb -= #btAdj cb'), C0)
        if k == 0: _call('rlk:player/def/key_dodge', ctx())
        _call('rlk:player/swing/tick', ctx()); _call('rlk:view/move', ctx())
        for l in MOVE: s.cmd(l, ctx())
        if act and k == act[0]: s.setsc(me, 'pmMoveLock', 0); _call('rlk:char/motion/go/' + act[1], ctx()); P('dashDX', 111); P('dashDZ', 222); CALLS.clear()          # an attack or a skill that the player gave after the dodge
        if walk: _call('rlk:char/motion/tick', ctx())
        if k == jd:
            for e in s.ents: e.tags.discard('rlk_hc_atk')
            b.tags.add('rlk_hc_atk'); s.pm = (av.pos, s.sc('#inAct', 'view'), s.t)
            for h, v in (('#hcK', 1), ('#hcC', 0 if loose else 2), ('#hcNP', 0), ('#hcND', 0), ('#dmgIn', 50)): s.setsc(h, 'tmp', v)
            _call('rlk:player/def/judge', Ctx(pl, tuple(av.pos), tuple(pl.rot))); s.pm += (s.sc('#inAct', 'view'), s.sc('#dodged', 'tmp'))
            for l in POST: s.cmd(l, C0)
        m = s.motion.setdefault(av.id, [0.0] * 3)
        if walk: av.pos = (av.pos[0] + m[0], av.pos[1], av.pos[2] + m[2]); m[0] *= .546; m[2] *= .546
        rows.append(dict(k=k, pos=tuple(av.pos), left=P('dashMoveT'), clip=P('pmClip'), out=P('pmOut'), t=P('pmTick'), hold=P('swHold'), go=s.sc('#vWk', 'view') or 0))
    p, q = s.pm[0], rows[-1]['pos']; dx, dz = q[0] - p[0], q[2] - p[2]; s.d = math.hypot(dx, dz); s.yaw = math.degrees(math.atan2(-dx, dz)); s.rel = norm(s.yaw - cam); s.lk = norm(av.rot[0] - s.yaw)
    s.away = norm(math.degrees(math.atan2(b.pos[0] - p[0], p[2] - b.pos[2])) - cam)          # straight away from her, from where the body was at that moment
    s.vr = s.sc('#dgVr', 'cb'); s.her = min(math.hypot(r['pos'][0] - b.pos[0], r['pos'][2] - b.pos[2]) for r in rows); return rows
def order(): return [c for _t, c in CALLS]
KEYS = {'W': ('f', 0), 'WA': ('fl', -45), 'A': ('l', -90), 'SA': ('bl', -135), 'S': ('b', 180), 'SD': ('br', 135), 'D': ('r', 90), 'WD': ('fr', 45), '-': ('', 180)}
LOOK = {0: 180, 1: 0, 2: 90, 3: -90}; WAY = {0: 1, -45: 2, -90: 2, -135: 0, 180: 0, 135: 0, 90: 3, 45: 3}
if 'way' in PARTS:
    bad = []; n = 0
    for cam, (name, (k, a)), jd in itertools.product((0.0, 37.0, -122.5, 180.0), KEYS.items(), range(s.sc('#dgPW', 'tmp'))):
        one(cam, k, jd=jd); n += 1; o = order(); late = [c for t, c in CALLS if t == s.pm[2] and c != 'dash_l']
        if abs(s.d - STEP) > .02 or abs(norm(s.rel - a)) > 1 or s.vr != WAY[a] or abs(norm(s.lk - LOOK[s.vr])) > 1 or late[-4:] != ['way', 'pd_go', 'pdodge', 'away'] or o.count('way') != 1 or s.pm[1] != s.pm[3] or s.pm[4] != 1:
            bad.append((cam, name, jd, round(s.d, 3), round(s.rel, 1), s.vr, round(s.lk, 1), o, s.pm[1:]))
    ck(f'{n} perfect dodges: {STEP} b in {N} ticks to the side of the held key in the picture (none: straight away from her), the way chosen before the motion, the body as the motion wants it, one motion, the walk\'s own direction untouched', not bad, (len(bad), bad[:4]))
    r = {}
    for bear in range(-180, 180, 15): one(20.0, 'b', bear=bear); r[bear] = s.vr          # she stands anywhere: the motion goes by the way seen from her
    ck('... the motion by the angle between the way and her: forward within 22.5 degrees, back beyond 112.5, else to the side', all(v == (1 if abs(norm(b - 180)) < 22 else 0 if abs(norm(b - 180)) > 113 else 3 if norm(180 - b) > 0 else 2) for b, v in r.items()), r)
if 'keys' in PARTS:
    r = []
    for n, a, b, jd, bear, want in (('released', 'l', '', 1, 0, -90), ('released', 'l', '', 2, 0, -90), ('only at the moment', '', 'b', 1, 0, 180), ('only at the moment', '', 'r', 1, 0, 90), ('another one', 'f', 'r', 1, 0, 90), ('none, she stands to the left', '', '', 1, -90, None)):
        one(20.0, a, b, jd, bear=bear); want = s.away if want is None else want; r.append((n, abs(norm(s.rel - want)) <= 1 and abs(s.d - STEP) <= .02, round(s.rel, 1), round(s.d, 3)))
    ck('the key held at the moment, else the one at the press, else straight away from her', all(x[1] for x in r), r)
    s.setsc('#dgPW', 'tmp', s.sc('#dgPW', 'tmp') + 1); jd = s.sc('#dgPW', 'tmp') - 1; r = []
    for k in ('b', 'l', ''): one(20.0, k, jd=jd); r.append(abs(s.d - STEP) <= .02)
    s.setsc('#dgPW', 'tmp', jd); ck(f'a window one tick wider: the same step at tick {jd}', all(r), r)
    pw = s.sc('#dgPW', 'tmp'); s.setsc('#dgPW', 'tmp', max(4, pw)); r = []
    for clip, loose, jd in (('physical_1', False, 3), ('sk1', False, 3), ('physical_1', True, 5)): one(20.0, '', jd=jd, loose=loose, act=(jd - 1, clip)); r.append((clip, loose, round(s.d, 3), P('dashDX'), P('dashDZ'), P('dashMoveT'), order(), s.pm[4]))
    s.setsc('#dgPW', 'tmp', pw); ck('an attack or a skill that has begun after the dodge goes on when the blow is evaded: no step, no other motion, its own step\'s direction untouched', all(x[2] == 0 and x[3:6] == (111, 222, 0) and not [c for c in x[6] if c not in ('way', 'pd_go', 'away')] and x[7] == 1 for x in r), r)
if 'walls' in PARTS:
    r = []
    for d in (1.5, 2.0, 2.6, 3.0, 4.0, 6.0): one(0.0, 'f', dist=d); r.append((d, round(s.d, 3), round(s.her, 3)))
    ck('toward her: never nearer than 1.41 b (or than she stood), the whole step where there is room', all(h >= min(1.41, d) - .001 for d, _x, h in r) and r[-1][1] >= STEP - .02, r)
    sv = dict(s.blocks)
    def fill(x0, z0, x1, z1):
        for x, y, z in itertools.product(range(x0, x1 + 1), range(201, 205), range(z0, z1 + 1)): s.blocks[(x, y, z)] = 'stone'
    fill(882, 0, 882, 30); one(0.0, 'bl'); a = (round(s.d, 3), av.pos); s.blocks.clear(); s.blocks.update(sv); fill(870, 10, 890, 10); one(0.0, 'b'); b = (round(s.d, 3), av.pos); s.blocks.clear(); s.blocks.update(sv)
    ck('a wall beside the way: slides along it; a wall across it: stops, never inside', a[1][0] < 881.75 and a[1][2] < AT[2] - 1 and b[1][2] > 11.25 and b[0] < STEP, (a, b))
if 'loose' in PARTS:
    r = []
    for k, a, w, clip in (('b', 180, 0, 'dash_b'), ('bl', -135, 0, 'dash_b'), ('l', -90, 2, 'dash_l'), ('f', 0, 1, 'dash_l'), ('', 180, 0, 'dash_b')):
        one(20.0, k, jd=5, loose=True); o = order(); r.append((k, abs(norm(s.rel - a)) <= 1 and abs(s.d - STEP) <= .02 and s.vr == w and o[-1] == clip and o.count('way') == 1 and 'pdodge' not in o, round(s.rel, 1), round(s.d, 3), o))
    ck('a wide dodge of a small enemy\'s blow goes the same way (back: the back-step; else the low lunge)', all(x[1] for x in r), r)
if 'walk' in PARTS:
    r = []
    for k, jd in itertools.product(('b', 'l', 'f', ''), (0, 1, 2)):
        rows = one(0.0, k, jd=jd, dist=9.0, ticks=jd + 24, walk=True); at = [i for i, x in enumerate(rows) if x['clip'] == 12]; end = at[-1] + 1; out = rows[at[0]]['out']; p = s.pm[0]
        way = math.hypot(rows[end - 1]['pos'][0] - p[0], rows[end - 1]['pos'][2] - p[2]); r.append((k, jd, round(way, 3), end - jd, out, rows[end]['go'] if k else 0))
    ck(f'keys held all the time: from the blow until the motion lets go the body goes its {STEP} b and not one step more; it walks in the very tick the motion gives way', all(abs(w - STEP) <= .03 and e == o and (g == 1 or not k) for k, _j, w, e, o, g in r), r)
if 'table' in PARTS:
    ck(f'the way\'s tables: a perfect dodge {TAB}, a wide one {WIDE}: 1620 each (2700 x 0.6), in quarters (four sub-steps a tick)', sum(TAB) == sum(WIDE) == 1620 and all(v % 4 == 0 for v in TAB + WIDE), (TAB, WIDE))
    fr = {n: '\n'.join(code(f'char/motion/c/{n}/f')).replace(n, 'X') for n in ('pdodge', 'pdodge_f', 'pdodge_l', 'pdodge_r')}
    ck('the four motions have the same clock', len(set(fr.values())) == 1, {n: len(v) for n, v in fr.items()})
if 'numbers' in PARTS:
    src = {n: code(n) for n in (str(p.relative_to(FN))[:-11] for p in FN.rglob('*.mcfunction'))}
    use = {w: sorted({n for n, L in src.items() for l in L if w in l}) for w in ('dmgText', 'storage rlk:combat ', 'rlk:player/hurt_do', 'rlk:combat/text_', 'rlk:combat/color')}; life = [(n, l) for n, L in src.items() for l in L if l.startswith('scoreboard ') and l.endswith((' life', ' life dummy'))]
    ck('no function makes, moves or colours a damage number; what an old world left is killed; its objective is removed', use == {'dmgText': ['tick', 'uninstall'], 'storage rlk:combat ': [], 'rlk:player/hurt_do': [], 'rlk:combat/text_': [], 'rlk:combat/color': []}
       and all('kill @e[' in l for n in ('tick', 'uninstall') for l in src[n] if 'dmgText' in l) and all(' remove ' in l for _n, l in life), (use, life))
    b = H.body_of(s); mob = Ent('zombie', (av.pos[0] + 1.5, 201.0, av.pos[2])); mob.tags |= {'rlk_mob', 'rlk_mob_test'}; s.ents.append(mob); s.setsc(('e', mob.id), 'mhpC', 500); s.setsc(('e', mob.id), 'mhpM', 500); r = {}
    s.cache.pop('rlk:combat/apply', None); s.cache['rlk:combat/apply'] = src['combat/apply']; snd = []
    def call2(fid, c, macro=None):
        if fid in ('rlk:snd/f33', 'rlk:snd/f34'): snd.append(fid[-3:])
        return _call(fid, c, macro)
    s.call = call2
    for who, e in (('mob', mob), ('her', b)):
        for crit in (0, 1):
            n0 = {x.id for x in s.ents}; snd.clear(); [s.setsc(k, 'snd', 0) for k in ('#k31', '#k32')]; h0 = s.sc(('e', e.id), 'mhpC')
            for k, v in (('#dmg', 7), ('#crit', crit), ('#stunHit', 0), ('#skillDmg', 0), ('#trueDmg', 0), ('#basic', 0)): s.setsc(k, 'tmp', v)
            _call('rlk:combat/apply', Ctx(e, tuple(e.pos), tuple(e.rot))); r[who, crit] = (sorted(snd), sum(x.etype == 'text_display' for x in s.ents if x.id not in n0), h0 - s.sc(('e', e.id), 'mhpC') > 0)
    ck('a blow on her or on a small enemy takes health and shows no number; the two bells of a critical hit still ring on small enemies, not on her', r == {('mob', 0): ([], 0, True), ('mob', 1): (['f33', 'f34'], 0, True), ('her', 0): ([], 0, True), ('her', 1): ([], 0, True)}, r)
    n0 = {x.id for x in s.ents}; P('curHealth', 500); P('maxHealth', 1000); P('dgAt', -999); P('parAt', -999); P('dashInvT', 0); s.setsc('#btInv', 'cb', 0); s.setsc('#dmgIn', 'tmp', 50); _call('rlk:player/take_damage', Ctx(pl, tuple(av.pos), tuple(pl.rot)))
    ck('a blow on the player: health lost, no number', P('curHealth') < 500 and not [x for x in s.ents if x.id not in n0 and x.etype == 'text_display'], P('curHealth'))
    t = Ent('text_display', AT); t.tags.add('dmgText'); s.ents.append(t); mob.alive = False; s.setsc('#aggT', 'tmp', 0); [s.cmd(split(l), C0) for l in src['tick'] if 'dmgText' in l]; ck('a number that an old world saved goes within half a second', not t.alive)
if 'parry' in PARTS:
    V = {'p3_at': [('anvil.land', 1.4), ('attack_iron_door', .49), ('trident.hit', .56), ('twinkle', .35)], 'p3_boom': [('ravager.step', .49), ('basedrum', .7)], 'p3_star': [('anvil.land', 1.26), ('anvil.land', .84), ('hit_player', .42), ('hit_player', .35), ('chime', .7), ('chime', .7), ('chime', .7)],
         'p3_shatter': [('anvil.land', .84), ('trident.hit_ground', .7), ('glass.break', .35), ('hit_player', .35)], 'p3_bolt': [('twinkle_far', .42)]}
    lay = lambda n: [(l.split('playsound ')[1].split()[0], float(l.split()[-2])) for l in code(f'player/def/fx/{n}') if 'playsound ' in l]; got = {n: lay(n) for n in V}
    ck('the 18 layers of a perfect parry: each 0.7 of the volume of 12-24f, nothing above it', all(len(got[n]) == len(V[n]) and all(e.endswith(k) and abs(v - w) < 1e-9 for (e, v), (k, w) in zip(got[n], V[n])) for n in V), got)
    FILE = {'block.anvil.land': .5, 'item.trident.hit_ground': .9, 'entity.iron_golem.damage': .8, 'block.chain.break': .5}; g = lambda *ns: sum(min(1, v * FILE.get(e.split(':')[-1], 1)) for n in ns for e, v in lay(n)); a = (g('p1_at'), g('p2_at'), g(*V), g('p3_star'))
    ck('... still the fullest of the three tiers (the sum of the layers\' gains, and the loudest tick against tier 2)', a[0] < a[1] < a[2] and a[3] > a[1], [round(x, 2) for x in a])
    def light(on):
        """one perfect parry from the blow to the end of its beat: the functions of the light and the sound by tick, the cards made at tick 0, the ticks the world stood still"""
        b = H.body_of(s); seen, held = {}, 0; _call('rlk:player/def/beat/end', C0); s.setsc('#btRun', 'tmp', 1 - on)
        for e in s.ents: e.tags.discard('rlk_hc_atk')
        b.tags.add('rlk_hc_atk'); b.pos = (AT[0], AT[1], AT[2] - 2.4); av.pos = pl.pos = AT; n0 = {x.id for x in s.ents}
        def spy(f, c, m=None):
            n = 'picture' if f == 'rlk:view/post/parry' else f.split('/')[-1]
            if n in ('p3_at', 'p3_boom', 'p3_star', 'p3_shatter', 'p3_bolt', 'p_light', 'p_light_s', 'picture', 'light', 'rock_on'): seen.setdefault(n, []).append(s.sc('#btA', 'cb'))
            return _call(f, c, m)
        s.call = spy; _call('rlk:player/def/par3_go', Ctx(pl, (AT[0], AT[1] + 1.6, AT[2]), tuple(pl.rot))); cards = sorted({t for x in s.ents if x.id not in n0 for t in x.tags if t.startswith('rlk_cb_k_')})
        while s.sc('#btK', 'cb'): s.t += 1; _call('rlk:player/def/beat/clock', C0); held += s.sc('#btHold', 'cb') or 0
        s.call = _call; r = seen, cards, held, s.sc('#btK', 'cb'); _call('rlk:player/def/beat/end', C0); s.setsc('#btRun', 'tmp', 0); [setattr(x, 'alive', False) for x in s.ents if x.id not in n0]; s.ents[:] = [x for x in s.ents if x.id in n0]; return r
    cam = s.sc('#mbCam', 'mb'); s.setsc('#mbCam', 'mb', 0); full, small = light(1), light(0); s.setsc('#mbCam', 'mb', cam)          # a beat ends at once under a cutscene's camera
    ck('a perfect parry: bar, star, sparks, picture effect and floor light, bell and rock at 2, burst at 6, lightning at 6..15, the world stands for five ticks', all(k in full[0] for k in ('p3_at', 'p_light', 'picture', 'light')) and full[0].get('p3_star') == [2] and full[0].get('rock_on') == [2]
       and full[0].get('p3_shatter') == [6] and full[0].get('p3_bolt') == [*range(6, 16)] and full[1] == ['rlk_cb_k_bar', 'rlk_cb_k_sparks', 'rlk_cb_k_star'] and full[2:] == (5, 0), full)
    ck('... inside a run of quick blows (#btRun 1) only the small star, the grains and the clash; the world goes on', set(small[0]) == {'p3_at', 'p_light_s'} and small[1] == ['rlk_cb_k_grains', 'rlk_cb_k_starlet'] and small[2:] == (0, 0), small)
bad = {k: v for k, v in s.errors.items() if k[0] not in ('rlk:view/lead', 'rlk:view/halt')}; ck('no command failed', not bad, bad)
print(f'{sum(OK)}/{len(OK)} ok (a perfect dodge up to {s.sc("#dgPW", "tmp")} ticks after the press)'); sys.exit(0 if all(OK) else 1)
