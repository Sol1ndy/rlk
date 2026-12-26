"""test_skroom.py [<pack> [<부분> ...]] [-v]: 스킬 설명의 흰 방(rlk:skills · settings/room/sk/**; README 11.10). 부분: in(들어가기 · 거절) pages(여덟 쪽의 스킬 · 한 틱의
명령) turn(포인터 · 쪽 넘기기) out(끊기는 모든 길) state(세 바퀴 뒤의 플레이어) keys(방에서 누른 손의 키 · 동작 도중에 열기). 부분들은 서로 기대지 않는다: 이름을 붙이면 그것만 돈다. rlk:tick 을 줄 순서 그대로 통째로 돌린다(full.py): 진짜 스킬의 시계 · 클립 · 이펙트가 무대에서 돈다.
클라이언트가 보내는 것(시선 · 누르기)은 tick() 의 인자다. 그림은 보지 않는다: 무대의 렌즈 · 글 · 먹빛은 진짜 클라이언트로."""
import sys, re, math, json, copy, collections, functools, itertools, random
V = '-v' in sys.argv; sys.argv = [a for a in sys.argv if a != '-v']
from full import *
import mcsim; from mcsim import Return; split = mcsim.split = functools.lru_cache(None)(mcsim.split)      # (the same lines again and again: nobody writes into the words)
sys.path.insert(0, str(DP / 'tools'))
import build_fade as fade, build_skill_room as gen
PARTS = sys.argv[2:] or ['in', 'pages', 'turn', 'out', 'state', 'keys']; OK = []; UNITS = fade.PTR_PER_DEG / fade.UNIT      # one degree of gaze: how far the pointer goes (units)
AT = (880.5, 201.0, 12.5)
def ck(n, ok, *i): OK.append(bool(ok)); print(('ok   ' if ok else 'FAIL ') + n, *(i if V or not ok else ()), flush=True)
def snbt(t):
    t = re.sub(r'(?<=[{,])\s*([A-Za-z_][A-Za-z0-9_]*)\s*:', r'"\1":', t.replace('[I;', '[')); t = re.sub(r'(-?\d+(?:\.\d+)?(?:[eE]-?\d+)?)[bBsSlLfFdD](?=[,\]}]|$)', r'\1', t)
    return json.loads(re.sub(r'(?<=[{,])("minecraft:[a-z_]+"|[a-z_]+:[a-z_]+)(?=:)', r'\1', t))
FREE = ('minecraft:air', 'minecraft:light')
class Show(Full):
    """the whole rlk:tick, and what the white room needs besides: the data of the entities, game modes, titles, the blocks of the box and the ground it is dug into, the avatar's own flight"""
    def __init__(s, root):
        super().__init__(root); s.heard = []; s.titles = []; s.blocks = {}; s.loadedret = True; s.odd = collections.Counter(); s.told = []; s.stopped = []; s.ncmd = 0
    def at(s, x, y, z):
        """the block there: what the commands have set, or the flat ground of the map (data/minecraft/dimension/overworld.json: the box and the stage lie in it). The valley: every test passes, as in the other suites"""
        return s.blocks.get((x, y, z)) or 'minecraft:' + ('air' if x >= 300 or y > 200 else 'grass_block' if y == 200 else 'dirt' if y > 196 else 'stone')
    def block_test(s, pos, pred): return True if pos[0] >= 300 else pred != '#rlk:low_top' and s.at(*map(math.floor, pos)) in FREE
    def fly(s, e, m):
        """a body's own flight in one tick, stopped by what is solid: up or down, then along x, then along z"""
        lo, hi = (-.3, 0., -.3), (.3, 1.8, .3); p = list(e.pos); cells = lambda r: {*itertools.product(*(range(math.floor(r[j] + lo[j] + 1e-6), math.ceil(r[j] + hi[j] - 1e-6)) for j in range(3)))}
        for i in (1, 0, 2):
            q = list(p); q[i] += m[i]; hit = [c[i] for c in cells(q) - cells(p) if s.at(*c) not in FREE]
            if hit: q[i] = min(hit) - hi[i] if m[i] > 0 else max(hit) + 1 - lo[i]; s.stopped += [(s.t, 'xyz'[i])] * (i != 1 or m[i] > 0)
            p = q
        return p
    def nbt(s, e, d):
        d.pop('Tags', None); r = d.pop('Rotation', None)
        if r: e.rot = [float(x) for x in r]
        def mg(a, b):
            for k, v in b.items():
                if isinstance(v, dict) and isinstance(a.get(k), dict) and k not in ('left_rotation', 'right_rotation'): mg(a[k], v)
                else: a[k] = copy.deepcopy(v)
        mg(e.data.setdefault('nbt', {}), d)
    def cmd(s, t, ctx):
        c = t[0]; s.ncmd += 1
        if c == 'summon':
            n = len(s.ents); v = super().cmd(t, ctx)
            if len(s.ents) > n and len(t) > 5:
                try: s.nbt(s.ents[-1], snbt(t[5]))
                except ValueError: s.odd['nbt ' + t[5][:60]] += 1
            return v
        if t[:3] == ['data', 'merge', 'entity']:
            es = s.select(t[3], ctx) if t[3] != '@s' else [ctx.ex]
            for e in es: s.nbt(e, snbt(t[4]))
            return len(es)
        if t[:3] == ['data', 'modify', 'entity'] and t[4] in ('Glowing', 'view_range'):
            es = s.select(t[3], ctx) if t[3] != '@s' else [ctx.ex]
            for e in es: e.data.setdefault('nbt', {})[t[4]] = float(t[7].rstrip('bf'))
            return len(es)
        if c == 'gamemode':
            es = s.select(t[2], ctx) if len(t) > 2 else [ctx.ex]
            for e in es: e.data['gm'] = t[1]
            return len(es)
        if c == 'playsound':
            for e in s.select(t[3], ctx): s.heard.append((s.t, t[1].split(':')[1], float(t[7]) if len(t) > 7 else 1.0, t[2]))
            return 1
        if c == 'title': s.titles += [(s.t, tuple(t[2:]))] * len(s.select(t[1], ctx)); return 1
        if c == 'tellraw': s.told.append((s.t, t[2])); return 1
        if c == 'fill':
            a, b = s.coords(t[1:4], ctx), s.coords(t[4:7], ctx); n = 0
            for x in range(int(min(a[0], b[0])), int(max(a[0], b[0])) + 1):
                for y in range(int(min(a[1], b[1])), int(max(a[1], b[1])) + 1):
                    for z in range(int(min(a[2], b[2])), int(max(a[2], b[2])) + 1):
                        if len(t) > 9 and t[8] == 'replace' and s.at(x, y, z) != t[9]: continue
                        s.blocks[x, y, z] = 'minecraft:air' if t[-1] == 'hollow' and all(min(a[i], b[i]) < v < max(a[i], b[i]) for i, v in enumerate((x, y, z))) else t[7]; n += 1
            return n
        if c == 'item' and t[1] == 'modify': return 1 if 'rlk:hold' in t[-1] else super().cmd(t, ctx)
        if c in ('effect', 'posteffect'): s.odd[' '.join(t[:3])] += 1; return 1
        return super().cmd(t, ctx)
    def data_entity_test(s, kind, sel, path, ctx):
        es = s.select(sel, ctx) if sel != '@s' else [ctx.ex]
        if es and es[0] is not None and path[0] == '{': return s.match(es[0].data.get('nbt', {}), snbt(path))
        if es and es[0] is not None and path == 'attack': return 'attack' in es[0].data
        return super().data_entity_test(kind, sel, path, ctx)
    def data_get(s, toks, ctx):
        if toks[0] == 'entity' and len(toks) > 2 and toks[2].startswith('transformation.'): return math.floor(float(s.path_get((s.select(toks[1], ctx) if toks[1] != '@s' else [ctx.ex])[0].data['nbt'], toks[2])) * float(toks[3]))
        return super().data_get(toks, ctx)
    def execute(s, t, ctx):
        t = list(t)
        if t[0] == 'store' and 'as' in t[5:t.index('run') if 'run' in t else len(t)]:      # (the base class forgets what stands before an `as`)
            n = 5 if t[2] == 'score' else 7; v = s.execute(t[n:], ctx) or 0; s.store(t[1:n + (n > 5)], v, ctx); return v
        for j in range(len(t)):
            if t[j] == 'run': break
            if t[j] in ('if', 'unless') and t[j + 1] in ('loaded', 'dimension'):
                if j: return s.execute(t[:j] + ['run', 'execute'] + t[j:], ctx)
                ok, n = (s.loadedret or t[2:5] == ['120', '195', '3'], 5) if t[1] == 'loaded' else (s.dim == t[2], 3)
                return 0 if ok == (t[0] == 'unless') else s.execute(t[n:], ctx) if len(t) > n else 1
        return super().execute(t, ctx)
    dim = 'minecraft:overworld'
def clone(s):
    """the same world once more, at this very tick (the functions' text is shared)"""
    n = copy.copy(s); keep = ('cache', 'load', 'missing', 'root'); n.__dict__.update(copy.deepcopy({k: v for k, v in s.__dict__.items() if k not in keep})); return n
WORLD = {}
def world(gm='adventure'):
    """a player with an avatar in the valley, nothing going on; two seconds of play"""
    if gm not in WORLD: WORLD[gm] = born(gm)
    return clone(WORLD[gm])
def born(gm):
    s, pl = setup(cls=Show); s.pl_ = pl; s.me = ('e', pl.id)
    for q, v in (('#10', 10), ('#2', 2), ('#4', 4), ('#100', 100), ('#1000', 1000), ('#neg1', -1), ('#st3', 3), ('#st4', 4)): s.setsc(q, 'tmp', v)
    s.storage.setdefault('rlk:config', {})['installed'] = 1; pl.data['gm'] = gm
    s.setsc(s.me, 'pid', 1); s.setsc(s.me, 'init', 1); s.setsc(s.me, 'vhp', 1024); s.setsc(s.me, 'hpOk', 1); s.setsc(s.me, 'devMode', 0); s.setsc(s.me, 'rlkSet', 0); s.setsc(s.me, 'rlkLeave', 0)
    s.call('rlk:player/sk/load', C0); s.call('rlk:player/hud/setup', C0); s.call('rlk:char/setup', C0); s.call('rlk:player/reset_one', ctx(s)); s.setsc('#flPl', 'fl', 1); s.setsc('#fieldBuilt', 'field', 1); s.setsc('#skin', 'opt', 1)
    for _ in range(40): tick(s)
    return s
def ctx(s, e=None): e = e or s.pl_; return Ctx(e, tuple(e.pos), tuple(e.rot))
def P(s, o): return s.sc(s.me, o) or 0
def real(s): return {k: v for k, v in s.errors.items() if k[0] not in ('rlk:flow/tick', 'rlk:view/ride_apply')}      # (these two read storages that only the built map has)
def T(s, k, o='tmp'): return s.sc(k, o) or 0
def ents(s, tag, kind=None): return [e for e in s.ents if e.alive and tag in e.tags and (kind is None or e.etype == kind)]
def av(s): a = ents(s, 'rlk_av'); assert len(a) == 1, len(a); return a[0]
def tick(s, dx=0., dy=0., start=False):
    """one tick of the game: the client's packets, every line of rlk:tick, then the bodies move"""
    pl = s.pl_; s.t += 1; pl.rot = [(pl.rot[0] + dx + 180) % 360 - 180, max(-90., min(90., pl.rot[1] + dy))]
    if start: i = ents(s, 'rlk_wd_int'); i[0].data.update(attack=1) if i else s.call('rlk:settings/room/hit', ctx(s))      # (the skills' screen: the box round the eye; the skins' room: the barriers)
    try:
        for l in TICK: s.cmd(split(l), C0)
    except Return: pass                            # (a second player: the rest of rlk:tick waits)
    s.run_sched()
    for e in ents(s, 'rlk_av'):                    # its own flight, the floor under it
        m = s.motion.get(e.id, [0., 0., 0.]); e.pos = s.fly(e, m); s.motion[e.id] = [0., 0., 0.]
        if e.pos[0] >= 300: e.pos[1] = max(AT[1], e.pos[1])
        e.data['ground'] = e.pos[1] <= AT[1] if e.pos[0] >= 300 else e.pos[1] % 1 < 1e-6 and s.at(math.floor(e.pos[0]), round(e.pos[1]) - 1, math.floor(e.pos[2])) not in FREE
        for r in s.ents:
            if r.data.get('veh') is e: r.pos = [e.pos[0], e.pos[1] + (r.pos[1] - e.pos[1] if r is pl else 1.8), e.pos[2]]
    v = pl.data.get('veh')
    if v is not None and v.alive: pl.pos = list(v.pos)
def press(s, keys='', f=False, q=False, rc=False, lc=False, slot=None):
    """a tick in which the hands press something as well (as in full.tick): the keys that are down, F, the drop key, the right and the left button on the box before the eyes, a digit"""
    inv = s.pl_.data.setdefault('inv', {}); s.keys = set(keys)
    if slot is not None: s.slot = SLOT[0] = slot
    if f:
        h, o = f'hotbar.{SLOT[0]}', 'weapon.offhand'; a, b = inv.pop(h, None), inv.pop(o, None)
        if a: inv[o] = a
        if b: inv[h] = b
    if q: drop(s)
    for e in ents(s, 'atkBlock'): e.data.update({k: {'timestamp': s.t} for k, on in (('interaction', rc), ('attack', lc)) if on})
    tick(s)
def to(s, X, Y): tick(s, X / UNITS - T(s, '#ptX') / 100, Y / UNITS - T(s, '#ptY') / 100)      # the pointer to X Y (units from the middle of the picture: right, down) in one tick
def click(s, X, Y): to(s, X, Y); tick(s); tick(s, 0, 0, True)
def say(s): v = T(s, '#wdSay'); r, g, b = v >> 16, v >> 8 & 255, v & 255; return dict(page=(r & 7) + 1, was=(r >> 3 & 7) + 1, key=r >> 6, turn=g & 7, mark=g >> 3 & 7, lit=g >> 6, x=b & 3, left=b >> 2 & 3, right=b >> 4 & 3)
def inside(**k):
    s = world(**k); s.call('rlk:skills', C0); n = 0
    while P(s, 'dthP') != 6: tick(s); n += 1; assert n < 40, 'the room does not open'
    s.n_in = n; return s
def until(s, f, most=400, each=None):
    for n in range(most):
        if f(): return n
        tick(s)
        if each: each()
    return None
def out(s, most=200): return until(s, lambda: P(s, 'dthP') == 0, most)
ARROW, MARK, CROSS = 640, (lambda i: ((i - 4.5) * 26 + (13 if i > 4 else -13), -432)), (816, -464)
SCRATCH = {'tmp', 'skF', 'snd', 'mbW'}
def snap(s):
    """everything of the player and of the world that a visit must leave as it was"""
    who = {('e', e.id): e.etype + ':' + ','.join(sorted(e.tags)) for e in s.ents}; sc_ = {}
    for (h, o), v in s.scores.items():
        if o in SCRATCH or not v: continue         # (0 and never set are the same)
        if isinstance(h, tuple):
            if h == s.me: sc_['player', o] = v
            elif h == ('e', av(s).id): sc_['avatar', o] = v
        else: sc_[h, o] = v
    a = av(s)
    return dict(scores=sc_, ents=collections.Counter(e.etype + ':' + ','.join(sorted(e.tags)) for e in s.ents if e.alive), tags=sorted(s.pl_.tags), av=sorted(a.tags), pos=[round(x, 3) for x in a.pos], look=[round(x, 2) for x in s.pl_.rot],
                gm=s.pl_.data.get('gm'), blocks={k: v for k, v in s.blocks.items() if v != 'minecraft:air' and k[0] < 140 and 11 <= k[2] < 20}, inv=sorted(k for k in s.pl_.data.get('inv', {})), mods=copy.deepcopy(getattr(s, 'attrs', {}).get(s.pl_.id, {})))
def diff(a, b, skip=()):
    d = {k: (a[k], b[k]) for k in a if k != 'scores' and a[k] != b[k]}
    d.update({k: (a['scores'].get(k), b['scores'].get(k)) for k in {*a['scores'], *b['scores']} if a['scores'].get(k) != b['scores'].get(k) and k not in skip}); return d
# what goes on by itself in play too: clocks, counters, the marks of the last look (the same are seen after as many ticks of standing still: idle())
CLOCK = set()
# the clip that was last (its length, how far it had come), how long she has stood since, the white title and the held chunk that run out by themselves
LAST = {('player', k) for k in ('pmLen', 'pmOut', 'pmYaw', 'pmShT', 'pmIdle', 'pmAirT', 'pmAirN', 'pmLayer', 'pmBlend', 'cboIdle', 'vBig')} | {('#flFc', 'fl'), ('#flFcT', 'fl')}
def idle(n=60):
    s = world(); a = snap(s); [tick(s) for _ in range(n)]; b = snap(s)
    return {k for k in {*a['scores'], *b['scores']} if a['scores'].get(k) != b['scores'].get(k)}
def settled(s, n=60): [tick(s) for _ in range(n)]; return snap(s)

if __name__ == '__main__':
    T0 = time.time(); bare = lambda n: re.sub(r'^#.*\n', '', (DP / f'data/rlk/function/{n}.mcfunction').read_text(encoding='utf-8'), flags=re.M)
    # the generator: its table against the hand-written commands, its files as it would write them now
    _, _, wide = gen.picture(); gen.check_pack(DP, wide); ck('the generator agrees with the hand-written commands (check_pack)', True)
    keep, back, n = gen.keep_back(DP); g = DP / 'data/rlk/function/settings/room/sk/g'
    ck(f'settings/room/sk/g is what the generator writes now ({n} scores)', [(g / f'{x}.mcfunction').read_text(encoding='utf-8') for x in ('act', 'keep', 'back')] == [gen.act(), keep, back])
    if 'in' in PARTS:
        s = world(); a = snap(s); s.heard.clear(); s.call('rlk:skills', C0); ck('rlk:skills: the screen turns white', P(s, 'dthP') == 5 and any(x[1][0] == 'title' and 'rlk:fade' in x[1][1] for x in s.titles), P(s, 'dthP'))
        n = until(s, lambda: P(s, 'dthP') == 6, 40); ck('after 12 ticks of white the room', n in (12, 13) and T(s, '#wdM') == 2 and 'rlk_shw' in s.pl_.tags, n)
        ck('the wall, the signs, the shadow, the pointer', [len(ents(s, x)) for x in ('rlk_wd_ln', 'rlk_wd_bg', 'rlk_wd_sh', 'rlk_ptr')] == [1, 1, 1, 1]); ck('the avatar stands on the stage', av(s).pos == [121.5, 196.0, 14.6] and av(s).rot == [128.0, 0.0] and 'rlk_body' in av(s).tags, av(s).pos, av(s).rot)
        tick(s); ck('its rig stands there too', len(ents(s, 'rlk_pm', 'item_display')) >= 11, len(ents(s, 'rlk_pm'))); ck('the first page', say(s)['page'] == 1 and say(s)['turn'] == 7, say(s))
        for nm, sheath, left in (('on her back', 1, 0), ('on its way there', 0, 5), ('on its way there from this tick on', 0, 13)):
            s = world(); s.setsc(s.me, 'pmSheath', sheath); s.setsc(s.me, 'pmShT', left); s.call('rlk:skills', C0); until(s, lambda: P(s, 'dthP') == 6, 40); bad = []
            for i in range(60): bad += [i] if P(s, 'pmSheath') or P(s, 'pmClip') == 13 else []; tick(s)
            ck(f'the sword was {nm}: in the room it is in her hand from the first tick', not bad, bad)
        s = world(); s.setsc(s.me, 'rlkSet', 20); tick(s); ck('the click in the chat (rlkSet 20): the same', P(s, 'dthP') == 5 and T(s, '#wdM') == 2 and P(s, 'rlkSet') == 0)
        s = world(); s.setsc(s.me, 'rlkSet', 10); tick(s); until(s, lambda: P(s, 'dthP') == 6, 40); ck("the skins' room is the other one", T(s, '#wdM') == 1 and 'rlk_shw' not in s.pl_.tags and len(ents(s, 'rlk_wd_c')) == 1 and not ents(s, 'rlk_wd_sh'))
        for nm, f in dict(a_boss_fight=lambda s: s.setsc('#mbLive', 'mb', 1), a_scene=lambda s: s.setsc('#spOn', 'mb', 1), waiting_for_a_scene=lambda s: s.setsc('#spWait', 'mb', 1), a_fight_on_the_way=lambda s: s.setsc('#flZs', 'fl', 1), cleared=lambda s: s.setsc('#flCl', 'fl', 1),
                          the_map_is_being_built=lambda s: s.setsc('#fieldBuilt', 'field', 0), dead=lambda s: s.setsc(s.me, 'dead', 1), developer_mode=lambda s: s.setsc(s.me, 'devMode', 1), held_by_a_camera=lambda s: s.pl_.tags.add('rlk_mb_camh'), knocked_down=lambda s: s.setsc('#kd', 'sk', 1),
                          a_skill=lambda s: s.setsc('#id', 'sk', 2), slow_motion=lambda s: s.setsc('#btK', 'cb', 1), no_avatar=lambda s: setattr(av(s), 'alive', False), spectator=lambda s: s.pl_.data.update(gm='spectator'), another_dimension=lambda s: setattr(s, 'dim', 'minecraft:the_nether'),
                          the_opening=lambda s: s.setsc('#opP', 'fl', 1), the_story_holds=lambda s: s.setsc('#flHold', 'fl', 1), on_the_way_out=lambda s: s.setsc('#flGo', 'fl', 1), dying=lambda s: s.setsc(s.me, 'dthP', 2)).items():
            for way in ('skills', 'click'):
                s = world(); f(s); p = P(s, 'dthP'); s.heard.clear(); s.titles.clear(); s.told.clear(); s.setsc(s.me, 'rlkSet', 20) if way == 'click' else None; s.call('rlk:skills' if way == 'skills' else 'rlk:settings/click', C0 if way == 'skills' else ctx(s))
                ck(f'refused: {nm.replace("_", " ")} ({way}): nothing opens, one quiet dull sound', P(s, 'dthP') == p and not s.titles and not s.told and T(s, '#wdOn') == 0 and [x[1:3] for x in s.heard] == [('block.note_block.basedrum', 0.3)], P(s, 'dthP'), s.heard, s.titles)
        s = inside(); [tick(s) for _ in range(20)]; s.call('rlk:skills', C0); ck('rlk:skills in the room: leaves', P(s, 'dthP') == 7); out(s); ck('... and is back', av(s).pos[0] > 800 and P(s, 'dead') == 0)
    if 'pages' in PARTS:
        ACTS = {1: [('sk1', 'sk1b')], 2: [('sk2', 'sk2b')], 3: [('sk3',), ('sk3', 'sk3c')], 4: [('sk4', 'sk4b')], 5: [('bu1',)], 6: [('bu2',)], 7: [('bu3',)], 8: [('bu4',)]}
        CLIP = {int(re.search(r'@s pmClip (\d+)', bare(f'char/motion/go/{n}'))[1]): n for p in ACTS.values() for a in p for n in a}
        s = world(); n = []; [(setattr(s, 'ncmd', 0), tick(s), n.append(s.ncmd)) for _ in range(40)]; play = sum(n) / len(n); cost = []
        s = inside(); s.setsc('#be', 'sk', 3); s.setsc('#bu', 'sk', 5); s.setsc(s.me, 'curHealth', 150); s.heard.clear(); s.titles.clear(); s.told.clear(); s.stopped.clear()
        runs = lambda l: [(v, n[0], len(n)) for v, n in ((v, list(g)) for v, g in ((k, (i for i, _ in g)) for k, g in itertools.groupby(enumerate(l), lambda x: x[1])))]
        for p in range(1, 9):
            # the page from the tick in which its first skill begins to the tick in which it begins again
            until(s, lambda: T(s, '#wkS') == 1 and T(s, '#wkT') == 0, 40); r = []; first = True
            while (first or not (T(s, '#wkS') == 1 and T(s, '#wkT') == 0 and T(s, '#wkA') == 0)) and len(r) < 420:
                first = False; k = s.storage['rlk:skin']['k']; r.append(dict(clip=CLIP.get(P(s, 'pmClip'), ''), key=say(s)['key'], S=T(s, '#wkS'), T=T(s, '#wkT'), t=T(s, '#t', 'sk'), id=T(s, '#id', 'sk'), split=T(s, '#wkA') == 1 and T(s, '#st', 'sk') > 0, veil=T(s, '#wkV'), pos=tuple(av(s).pos), seat=(k['x'], k['y'], k['z']), rise=T(s, '#wkUp') / 25000, way=T(s, '#wkWy') / 1000,
                    dark=ents(s, 'rlk_wd_sh')[0].data['nbt']['view_range'] == 0, loose=sum(e.data.get('nbt', {}).get('billboard', 'fixed') != 'fixed' for e in ents(s, 'rlk_sk_fx', 'text_display')), live=(T(s, '#be', 'sk'), T(s, '#bu', 'sk'), P(s, 'curHealth'), P(s, 'dashInvT'), P(s, 'dead'))))
                s.ncmd = 0; tick(s); r[-1]['n'] = s.ncmd
            col = lambda k: [x[k] for x in r]; clips = [(v, a) for v, a, _ in runs(col('clip')) if v]; flat = [c for a in ACTS[p] for c in a]; press = [(a, n) for v, a, n in runs([k == 3 for k in col('key')]) if v]; cost.append((p, round(sum(col('n')) / len(r)), max(col('n'))))
            if V: print('    page', p, 'ticks', len(r), 'clips', clips, 'keys down', press, 'lens up', round(max(col('rise')), 2), 'on', max(col('way')), 'commands', cost[-1][1:])
            ck(f'page {p}: {" - ".join(" + ".join(a) for a in ACTS[p])}, then from the beginning', [c for c, _ in clips] == flat and len(r) < 420, clips, len(r))
            at = dict(clips); want = [(0, 4)] + ([(at.get(flat[1], 0), 4)] if len(ACTS[p][0]) > 1 else []) + ([(at.get('sk3', 0), at.get('sk3c', 0) - at.get('sk3', 0) + 4)] if p == 3 else [])
            ck(f'page {p}: the keys go down when it begins' + (', and again for the follow-up' if len(ACTS[p][0]) > 1 else ', and for the held one until it parts' if p == 3 else ''), len(press) == len(want) and all(abs(a - b) <= 1 and abs(n - m) <= 1 for (a, n), (b, m) in zip(press, want)), press, want)
            jump = [i for i in range(1, len(r)) if math.dist(r[i]['pos'], r[i - 1]['pos']) > .9 and r[i]['S'] == 3]; ck(f'page {p}: she is back in the middle, and nobody has seen her go there', math.dist(r[-1]['pos'], (121.5, 196., 14.6)) < .06 and all(all(r[j]['veil'] for j in range(i - 4, i + 6)) for i in jump), r[-1]['pos'], jump)
            ck(f'page {p}: a second and a bit of rest before it begins again', runs(col('S'))[-1][0] == 3 and 22 <= runs(col('S'))[-1][2] <= 30, runs(col('S')))
            ck(f'page {p}: the camera stays in its cell', all(120.4 < x < 120.9 and 195.05 < y < 196.6 and 3.5 < z < 3.96 for x, y, z in col('seat')), min(col('seat')), max(col('seat'))); ck(f'page {p}: no card turns with the real camera', not any(col('loose')), max(col('loose')))
            ck(f'page {p}: no energy, no healing, no wound, no shield', set(col('live')) == {(3, 5, 150, 0, 1)}, set(col('live')))
            up = max(col('rise')); ck(f'page {p}: the lens rises with her leaps only', {6: up == 5.2, 8: 1.5 < up < 2.2, 2: up < .1, 4: up < .1, 7: up < .1}.get(p, .3 < up < 1.3), up)
            if p == 8: gone = [x['t'] for x in r if x['dark']]; ck('page 8: no shadow while she is gone, and the lens is up where she comes back', gone and (gone[0], gone[-1]) == (28, 59) and max(x['rise'] for x in r if x['t'] == 57) > 1.5, gone[:1], gone[-1:])
            click(s, ARROW, -108); ck(f'page {p}: the right arrow goes to {p % 8 + 1}', T(s, '#wkP') == p % 8 + 1 and say(s)['page'] == p % 8 + 1 and say(s)['was'] == p, say(s)); n = until(s, lambda: say(s)['turn'] == 7, 9); ck(f'page {p % 8 + 1}: the signs have changed after four ticks', n is not None and n <= 4, n)
        ck('no wall and no ceiling of the stage stops her', not s.stopped, s.stopped[:6])
        ck('nothing is heard but the pointer and the page: whispers', {x[1] for x in s.heard} <= {'item.armor.equip_leather', 'block.note_block.hat', 'ui.button.click', 'block.wooden_button.click_on'} and max(x[2] for x in s.heard) <= .5, collections.Counter(x[1:3] for x in s.heard))
        ck('nothing is written on the screen', not s.told and {x[1][0] for x in s.titles} <= {'times', 'actionbar', 'subtitle', 'title'} and not [x for x in s.titles if x[1][0] == 'actionbar' and x[1][1] not in ('""',)], collections.Counter(x[1][:2] for x in s.titles))
        print('    commands a tick: standing in play', round(play), '| page, average, worst:', cost); ck('a tick of the show costs what a tick of play costs (on the average less than 1.8 times standing still, never three times)', max(c[1] for c in cost) < 1.8 * play and max(c[2] for c in cost) < 3 * play, cost)
        ck('no command failed for want of a target or a value', not real(s), real(s))
    if 'turn' in PARTS:
        s = inside(); [tick(s) for _ in range(14)]; q = []
        for i in range(8): click(s, -ARROW, -108); q.append(T(s, '#wkP')); [tick(s) for _ in range(2)]
        ck('the left arrow goes round the other way', q == [8, 7, 6, 5, 4, 3, 2, 1], q)
        for i in (6, 3, 8, 1, 5): click(s, *MARK(i)); [tick(s) for _ in range(5)]; ck(f'diamond {i}', T(s, '#wkP') == i and say(s)['mark'] == i - 1 and say(s)['lit'] == 3, say(s))
        x = T(s, '#wkT'); click(s, *MARK(5)); ck('the diamond of the page that is open: nothing starts anew', T(s, '#wkP') == 5 and T(s, '#wkT') >= x)
        # a page turned in the middle of a skill, in the air, while she is not there; and turned again before anything has begun
        for p, at in ((1, 3), (1, 30), (2, 24), (3, 20), (4, 16), (5, 13), (6, 9), (6, 20), (6, 30), (7, 6), (7, 50), (8, 40), (8, 70)):
            if T(s, '#wkP') != p: click(s, *MARK(p))
            until(s, lambda: T(s, '#wkS') == 1 and T(s, '#wkT') == 0, 400); [tick(s) for _ in range(at)]; was = (T(s, '#wkS'), round(av(s).pos[1] - 196, 2)); click(s, ARROW, -108); q = T(s, '#wkP')
            n = until(s, lambda: T(s, '#wkS') == 1 and T(s, '#wkT') == 0, 60); a = av(s)
            ck(f'page {p}, tick {at}: turned there, page {q} begins {n} ticks later from the middle of the stage', q == p % 8 + 1 and n is not None and n <= 18 and math.dist(a.pos, (121.5, 196., 14.6)) < .06 and P(s, 'pmClip') > 0 and not ents(s, 'rlk_sk_wv') and ents(s, 'rlk_wd_sh')[0].data['nbt']['view_range'] == 4, was, n, a.pos)
        for i in range(11): click(s, ARROW, -108)
        q = T(s, '#wkP'); n = until(s, lambda: T(s, '#wkS') == 1 and T(s, '#wkT') == 0, 60); ck('eleven clicks one after the other: the last page, its skill once', n is not None and n <= 18 and T(s, '#wkP') == q, q, n)
        s = inside(); [tick(s) for _ in range(20)]; click(s, 0, 0); ck('a click on nothing does nothing', P(s, 'dthP') == 6 and T(s, '#wkP') == 1); [tick(s) for _ in range(6)]
        click(s, *CROSS); ck('the cross: leaves', P(s, 'dthP') == 7); n = out(s); ck('... and is back after 12 ticks of white', n in (12, 13) and av(s).pos == list(AT) and s.pl_.data['gm'] == 'adventure', n, av(s).pos); ck('no command failed for want of a target or a value (turning)', not real(s), real(s))
    ends = lambda s: not (ents(s, 'rlk_wd') + ents(s, 'rlk_dth') + ents(s, 'rlk_ptr') + ents(s, 'rlk_sk_fx') + ents(s, 'rlk_sk_wv')) and 'rlk_shw' not in s.pl_.tags and P(s, 'dthP') == 0 and T(s, '#wdOn') == 0 and not [k for k in s.scores if k[1] == 'rlkKeep'] and not [b for b, v in s.blocks.items() if v != 'minecraft:air' and b[2] >= 11 and b[0] < 300]
    if {'out', 'state', 'keys'} & {*PARTS}: CLOCK = idle() | idle(7) | idle(11)
    if 'out' in PARTS:
        MOMENTS = [('white on the way in', None, 6), ('the first tick', 1, 0), ('standing', 1, 18), ('page 1, tick 5', 1, 30), ('the follow-up', 1, 60), ('page 2, the sword in the other hand', 2, 50), ('page 3, held', 3, 100), ('page 4, the waves fly', 4, 45), ('page 5', 5, 38), ('page 6, in the air', 6, 40),
                   ('page 7, the buff', 7, 66), ('page 8, gone', 8, 65), ('a page just turned', 0, 3), ('white on the way out', -1, 5)]
        def fighter(): s = world(); s.setsc('#be', 'sk', 17); s.setsc('#bu', 'sk', 23); s.setsc(s.me, 'curHealth', 150); return s
        def go(where, n):
            s = fighter(); a = snap(s); s.call('rlk:skills', C0)
            if where is None: [tick(s) for _ in range(n)]; return s, a
            until(s, lambda: P(s, 'dthP') == 6, 40)
            if where == 0: [tick(s) for _ in range(40)]; click(s, ARROW, -108)
            elif where == -1: [tick(s) for _ in range(30)]; click(s, *CROSS)
            elif where > 1:
                [tick(s) for _ in range(7)]; click(s, *MARK(where))
            [tick(s) for _ in range(n)]; return s, a
        def second(s): e = Ent('player', AT, (0, 0), ('rlk_seen',)); e.data['gm'] = 'adventure'; e.tags.add('player'); s.ents.append(e); s.two = e
        WAYS = {'/reload': (lambda s: s.call('rlk:load', C0), 1), 'joining again': (lambda s: s.setsc(s.me, 'rlkLeave', 1), 1), 'rlk:fix': (lambda s: s.call('rlk:fix', ctx(s)), 0), 'rlk:reset': (lambda s: s.call('rlk:reset', C0), 0), 'moved from outside': (lambda s: (s.pl_.data.pop('veh', None), setattr(s.pl_, 'pos', [AT[0], AT[1], AT[2] + 6])), 0),
                'a second player': (second, 0), '/kill': (lambda s: (s.setsc(s.me, 'hpDth', 1),), 0), 'rlk:uninstall': (lambda s: s.call('rlk:uninstall', C0), 0)}
        MOM = [(nm, *go(where, n)) for nm, where, n in MOMENTS]
        for way, (f, same) in WAYS.items():
            bad = []
            own = set()
            if same: s = fighter(); x = snap(s); f(s); [tick(s) for _ in range(63)]; own = set(diff(x, snap(s)))      # what the same thing does to a player who has not been in the room
            for nm, s, a in MOM:
                s = clone(s); f(s); s.errors.clear()
                if way in ('rlk:fix', 'moved from outside') and nm == 'white on the way in':          # the visit has not begun: it goes on
                    n = until(s, lambda: P(s, 'dthP') == 6, 20); [tick(s) for _ in range(20)]; click(s, *CROSS); n = out(s)
                    if n is None or not ends(s): bad.append((nm, 'does not go on', n))
                    continue
                n = 0 if way == 'rlk:uninstall' else until(s, lambda: ends(s), 14 if nm == 'white on the way out' else 3)
                if way == 'a second player': s.two.alive = False
                if n is None or not ends(s): bad.append((nm, 'left over', P(s, 'dthP'), [sorted(e.tags) for e in s.ents if e.tags & {'rlk_wd', 'rlk_dth', 'rlk_ptr', 'rlk_sk_fx', 'rlk_sk_wv'}][:3], [k for k in s.scores if k[1] == 'rlkKeep'][:2])); continue
                if way == 'rlk:uninstall': continue
                [tick(s) for _ in range(3 - n)]
                if way == '/kill':
                    if P(s, 'dead') != 1 and P(s, 'curHealth') != P(s, 'maxHealth'): bad.append((nm, 'not the vanilla death', P(s, 'dead'), P(s, 'curHealth')))
                    continue
                [tick(s) for _ in range(60 if same else 0)]; b = snap(s); d = {k: v for k, v in diff(a, b, CLOCK | LAST).items() if (k not in own if same else k in [(q, 'sk') for q in ('#id', '#od', '#hd', '#sa', '#gr')])}
                if P(s, 'dead') or not ents(s, 'rlk_av') or d: bad.append((nm, 'changed', d, P(s, 'dead')))
            ck(f'{way}: at {len(MOMENTS)} moments, nothing is left' + (', the player as before' if same else ''), not bad, *(str(x)[:700] for x in bad))
    if 'state' in PARTS:
        for gm in ('adventure', 'creative'):
            s = world(gm=gm)
            s.setsc('#be', 'sk', 17); s.setsc('#bu', 'sk', 23); s.setsc(s.me, 'curHealth', 97); [tick(s) for _ in range(60)]
            s.setsc('#od', 'sk', 333); s.setsc(s.me, 'comboStep', 2); s.setsc(s.me, 'dashCool', 9); a = snap(s); home = clone(s); n = 10
            for r in range(3 if gm == 'adventure' else 1):
                s.call('rlk:skills', C0); n += until(s, lambda: P(s, 'dthP') == 6, 40); [tick(s) for _ in range(12)]
                for i in range(8): [tick(s) for _ in range(110 if r == 0 and gm == 'adventure' else 27 + 9 * i if r == 1 else 20)]; click(s, ARROW if r % 2 == 0 else -ARROW, -108)
                click(s, *CROSS); out(s)
            # play goes on while the screen turns white, and stands still in the room: the same player who has only stood there for those ticks
            [tick(s) for _ in range(10)]; [tick(home) for _ in range(n)]; d = {k: v for k, v in diff(snap(home), snap(s), LAST | CLOCK - {(k, 'sk') for k in ('#be', '#bu', '#od')} - {('player', k) for k in ('curHealth', 'comboStep', 'dashCool')}).items() if isinstance(k, tuple)}
            ck(f'{"three visits" if gm == "adventure" else "a visit"} through all pages ({gm}): ten ticks after, every score of the player and of the fight is what it is without them', not d and T(s, '#od', 'sk') == 333 - n, d, n)
            s.setsc('#od', 'sk', 0); [tick(s) for _ in range(60)]; d = {k: v for k, v in diff(a, snap(s)).items() if not isinstance(k, tuple)}; ck('... and no entity, tag, block or place is other than before', ends(s) and not d, d)          # (the buff has light of its own)
            ck('no command failed for want of a target or a value (visits)', not real(s), real(s))
    if 'keys' in PARTS:
        for k in ('rlk:combat/input/poll_attack', 'rlk:combat/input/poll_right'): world().cache.pop(k, None)      # (setup() leaves them out)
        def see(s):
            a = av(s); k = s.storage['rlk:skin']['k']
            return {**{x: T(s, x) for x in ('#wkP', '#wkS', '#wkT', '#wdSay')}, **{x: T(s, x, 'sk') for x in ('#id', '#t')}, **{x: P(s, x) for x in ('pmClip', 'curHealth', 'dthP')}, 'at': [round(x, 4) for x in a.pos], 'look': list(a.rot), 'lens': (k['x'], k['y'], k['z']), 'fx': len(ents(s, 'rlk_sk_fx'))}
        def same(s, ref, hands=lambda i: {}):
            """the show for as long as ref goes on, with what the hands press: where it is another one (the first tick), or None"""
            for i, r in enumerate(ref):
                press(s, **hands(i)); q = see(s)
                if q != r: return i, {k: (r[k], q[k]) for k in r if q[k] != r[k]}
        SLOT[0] = 0; home = inside(); home.setsc('#be', 'sk', 17); home.setsc('#bu', 'sk', 23); s = clone(home); ref = [(press(s), see(s))[1] for _ in range(330)]; rnd = random.Random(1)
        HANDS = {'every key held': lambda i: dict(keys='flrbjsp'), 'mashing': lambda i: dict(keys=''.join(k for k in 'fblrjsp' if rnd.random() < .5), f=rnd.random() < .3, q=rnd.random() < .3, rc=rnd.random() < .3, slot=rnd.choice([None, 0, 1, 2, 3, 7])), 'left Alt and the digits': lambda i: dict(keys='p' if i % 20 < 12 else '', slot=i // 5 % 4 if i % 5 == 0 else None),
                 'the right button and the digits': lambda i: dict(rc=i % 4 == 0, slot=i // 7 % 4 if i % 7 == 0 else None), 'F and the drop key': lambda i: dict(f=True, q=i % 3 == 0)}
        for nm, h in HANDS.items():
            s = clone(home); SLOT[0] = s.slot = 0; s.heard.clear(); s.told.clear(); s.errors.clear(); d = same(s, ref, h); s.keys = set(); own = {x[1] for x in s.heard} - {'item.armor.equip_leather'}; things = [e for e in s.ents if e.alive and e.etype == 'item']; click(s, *CROSS); n = out(s)
            ck(f'{nm} in the room, {len(ref)} ticks: the show goes on as without, no sound, no chat line, nothing dropped, the cross leaves', d is None and not own and not s.told and not things and n in (12, 13) and not real(s), d, own, s.told[:2], len(things), n, real(s))
        ACTS = {'two blows': lambda i: dict(lc=i in (0, 9)), 'a jump': lambda i: dict(keys='j' if i < 2 else ''), 'a dodge': lambda i: dict(keys='f', q=i == 1), 'the guard': lambda i: dict(f=i == 0), 'the right button': lambda i: dict(rc=i % 4 == 0)}
        MARK = {('player', k) for k in ('pmRunT', 'pmRunC', 'lcSeen', 'dashPZ')} | {(k, 'cb') for k in ('#t', '#dkG', '#dkAt')} | {(k, 'view') for k in ('#lz', '#lt')}      # the foot of the last step, when the last click and the last drop key came, the last move
        SLOT[0] = 0; s = world(); s.call('rlk:skills', C0); until(s, lambda: P(s, 'dthP') == 6, 40); ref = [(press(s), see(s))[1] for _ in range(170)]
        for nm, h in ACTS.items():
            bad = []; met = set()
            for k in (1, 5, 12):
                s = world(); twin = world(); SLOT[0] = s.slot = 0; [press(s, **h(i)) for i in range(k)]; met.add((P(s, 'pmClip'), round(av(s).pos[1], 1))); s.call('rlk:skills', C0); n = 0
                while P(s, 'dthP') == 5 and n < 40: press(s, **h(k + n)); n += 1          # (what they press while the screen turns white does not count any more)
                w = same(s, ref); click(s, *CROSS); m = out(s); [press(s) for _ in range(40)]; SLOT[0] = twin.slot = 0; [press(twin, **(h(i) if i < k else {})) for i in range(k + n + 12 + 40)]
                d = diff(snap(twin), snap(s), CLOCK | LAST | MARK); e = {x: v for x, v in real(s).items() if x[0] != 'rlk:player/shift/up'}      # (the simulator knows no align)
                if 'pos' in d and math.dist(*d['pos']) < .25: del d['pos']              # (the last slide of a dodge ends with the white)
                if w or m not in (12, 13) or d or e: bad.append((k, w, m, d, e))
            ck(f'opened 1, 5 and 12 ticks into {nm}: the same show, and afterwards the player who had stayed in play', not bad, *(str(x)[:700] for x in bad), sorted(met))
    print(f'{sum(OK)}/{len(OK)}', f'{time.time() - T0:.0f} s'); sys.exit(not all(OK))
