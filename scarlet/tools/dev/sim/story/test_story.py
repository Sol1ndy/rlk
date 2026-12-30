"""test_story.py [<pack>] [static | scenes | skip | breaks | slow ...] [--only a,b,d,g,e,c,f,j,h,i]: the scenes of the story (tools/build_story.py -> rlk:story/**) in the whole rlk:tick.
The pack is only read. What is to be is taken from the scene files (tools/story/**); what is, from the simulated commands and from what a client is sent of the
displays: a new place and a new pose are glided to over the lengths (teleport_duration, interpolation_duration) that it knows by then.

    static   every function they call is there; the pack holds what the generator writes
    scenes   every scene from story/go to its end: clock, lock, camera, one of everybody, nothing glides or morphs over a cut, commands per tick, the way back into play
    skip     the key held in some ticks of every scene: where it lands, and that it ends as the scene does
    slow     the ground is read late: the player waits in the black, then the scene begins
    breaks   /reload, gone and back, the world opened again, death, a second player, reset, uninstall, developer mode: nothing is left, and it begins again
Not seen here: the picture (tools/dev/client), whether a chunk's entities are read, what a real server takes for a tick."""
import collections, copy, functools, math, re, sys
from pathlib import Path
sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ARGS = [a for a in sys.argv[1:] if not (Path(a) / 'pack.mcmeta').exists()]
sys.argv = [a for a in sys.argv if a not in ARGS]
sys.path.insert(0, str(HERE.parent / 'sk'))
import full
from full import C0, DP, Ctx, Ent, Return, TICK
import mcsim
sys.path.insert(0, str(DP / 'tools'))
import build_story
from story import api, engine

_split = functools.lru_cache(maxsize=None)(lambda s, f=mcsim.split: tuple(f(s)))
split = mcsim.split = lambda s: list(_split(s))              # (a line is read once)
ONLY = ARGS[ARGS.index('--only') + 1].split(',') if '--only' in ARGS else [n for n in 'abdgecfjhi' if n in api.SCENES]
PARTS = [a for a in ARGS if a in ('static', 'scenes', 'skip', 'slow', 'breaks')] or ['static', 'scenes', 'skip', 'slow', 'breaks']
OK = []
RIGS = {'av': ('rlk_cine_part', 11), 'hr': ('rlk_hr_part', 30), 1: ('rlk_rd_part', 17), 2: ('rlk_rd_part', 35), 3: ('rlk_rd_part', 35)}      # a figure's displays: their tag, how many (라이덴's three looks, each with its lightnings and the shadow)
MINE = ('rlk_st_', 'rlk_cine_', 'rlk_mb_cam')                # the tags of what a scene brings
RIGGED = {'rlk_hr_part', 'rlk_rd_part', 'rlk_hr_anchor'}      # ... and of the two rigs, which the fights use as well
PIECES = {'rlk_rd_arm', 'rlk_rd_shed'}                        # what comes off her in scene f and the arms out of the vortices of scene h: they come and go by themselves (what has fallen is no `rlk_mb_part` any more)


def ck(name, ok, info=''):
    OK.append(bool(ok))
    print(('ok   ' if ok else 'FAIL ') + name + (f'  | {info}' if info != '' and not ok else ''), flush=True)
    return bool(ok)


def note(*a):
    print('      ', *a, flush=True)


@functools.lru_cache(maxsize=None)
def scene(n):
    sc = build_story.scene(n)
    sc.track.lay()
    return sc


# ======================================================================================================================= the world
class Stage(full.Full):
    """The simulator, with ground that is read some ticks late, and what the game sends of the displays at the end of every tick."""
    KEY = re.compile(r'(?<!\w)(teleport_duration|interpolation_duration|view_range|shadow_strength|PortalCooldown):(-?[\d.]+)')

    def __init__(self, root):
        super().__init__(root)
        self.kit_real, self.missing, self.told = True, {}, collections.defaultdict(list)      # told: {function that other people own: [(tick, macro)]}
        self.slow, self.here = 0, (None, 0)                   # ticks until a chunk is read; (the player's chunk, since when)
        self.forced, self.freed = {}, {}                      # {chunk: tick it was held from}; let go in this tick
        self.bare, self.post, self.shown, self.lost = [], set(), set(), {}

    def load(self, fid):
        if fid not in self.cache and not (self.root / (fid.split(':', 1)[1] + '.mcfunction')).exists():
            self.missing[fid] = self.missing.get(fid, 0) + 1
            self.cache[fid] = []
        return super().load(fid)

    def loaded(self, x, z):
        c, (at, since) = (math.floor(x) >> 4, math.floor(z) >> 4), self.here
        near = at and max(abs(c[0] - at[0]), abs(c[1] - at[1])) <= 8 and self.t - since >= self.slow
        return bool(near or c in self.forced and self.t - self.forced[c] >= self.slow)

    def execute(self, t, ctx):
        if t[0] in ('if', 'unless') and t[1] == 'loaded':
            x, _y, z = self.coords(t[2:5], ctx)
            if self.loaded(x, z) == (t[0] == 'unless'):
                return 0
            return self.execute(t[5:], ctx) if len(t) > 5 else 1
        if t[:3] == ['if', 'data', 'entity'] and t[4].startswith('{shadow_strength'):
            return self.execute(t[5:], ctx) if ctx.ex.data.get('shadow_strength') == float(t[4][17:-2]) else 0
        return super().execute(t, ctx)

    def call(self, fid, ctx, macro=None):
        if fid.startswith(('rlk:flow/op/', 'rlk:boss/scarlet/fx/hud/ovl')):
            self.told[fid[4:]].append((self.t, dict(macro or {})))
        return super().call(fid, ctx, macro)

    def cmd(self, t, ctx):
        c = t[0]
        if c == 'summon' and t[1].endswith('_display'):
            n = len(self.ents)
            v = super().cmd(t, ctx)
            if len(self.ents) > n and len(t) > 5:
                self.write(self.ents[-1], t[5])
            return v
        if c == 'data' and t[1:3] == ['merge', 'entity']:
            es = [ctx.ex] if t[3] == '@s' else self.select(t[3], ctx)
            for e in es:
                self.write(e, t[4])
        elif c == 'data' and t[1:3] == ['modify', 'entity'] and t[4] == 'transformation.scale':
            for e in [ctx.ex] if t[3] == '@s' else self.select(t[3], ctx):
                e.data['pose'], e.data['at'] = re.sub(r'scale:\[[^]]*\]', 'scale:' + t[7], e.data.get('pose', 'scale:[]')), self.t
        elif t[:4] == ['data', 'modify', 'entity', '@s'] and t[-1] == 'data.n':
            ctx.ex.data['w'] = ctx.ex.data['waits'].pop(0)
            return 1
        elif t[:3] == ['data', 'modify', 'storage'] and t[6:8] == ['from', 'entity'] and t[-1].startswith('transformation.'):
            e = (self.select(t[8], ctx) or [None])[0]
            m = e and re.search(t[-1].split('.')[1] + r':\[([^]]*)\]', e.data.get('pose', ''))
            if not m:
                return 0
            self.path_set(self.storage.setdefault(t[3], {}), t[4], [float(v.rstrip('f')) for v in m[1].split(',')])
            return 1
        elif c == 'gamemode':
            for e in self.select(t[2], ctx):
                e.data['gm'] = t[1]
        elif c == 'spectate':
            ctx.ex.data['cam'] = (self.select(t[1], ctx) or [None])[0] if len(t) > 1 else None
        elif c == 'posteffect':
            self.post = set() if t[1] == 'clear' else self.post | {t[3]} if t[1] == 'add' else self.post - {t[3]}
        elif c == 'bossbar' and t[1] == 'set' and t[3] == 'visible':
            (self.shown.add if t[4] == 'true' else self.shown.discard)(t[2])
        elif c == 'forceload':
            (x0, _, z0), (x1, _, z1) = (self.coords([a, '~', b], ctx) for a, b in (t[2:4], t[-2:]))
            for at in ((x, z) for x in range(math.floor(x0) >> 4, (math.floor(x1) >> 4) + 1) for z in range(math.floor(z0) >> 4, (math.floor(z1) >> 4) + 1)):
                if t[1] == 'add':                             # (let go and held again in one tick: it was never let go)
                    self.forced[at] = self.forced.get(at, self.freed.pop(at, self.t))
                elif at in self.forced:
                    self.freed[at] = self.forced.pop(at)
        return super().cmd(t, ctx)

    def data_get(self, t, ctx):
        if t[0] == 'entity' and t[2].startswith('transformation.'):          # (the second rig asks how its disc stands)
            k, i = re.match(r'transformation\.(\w+)\[(\d)\]', t[2]).groups()
            m = re.search(k + r':\[([^]]*)\]', (self.select(t[1], ctx) or [ctx.ex])[0].data.get('pose', ''))
            return math.floor(float(m[1].split(',')[int(i)].rstrip('f')) * float(t[3])) if m else 0
        if t[0] == 'entity' and t[2] == 'PortalCooldown':                    # (a rig asks one of its parts how far its move is)
            return (self.select(t[1], ctx) or [ctx.ex])[0].data.get('PortalCooldown', 0)
        if t[0] == 'storage' and t[1] == 'rlk:rdrig' and t[2].startswith('q[') and 'q' not in self.storage.get('rlk:rdrig', {}):
            return 0                                                         # (how the spear stood: behind scene f she has none any more, the command fails)
        return super().data_get(t, ctx)

    def store(self, spec, v, ctx):
        if spec[1] == 'entity' and spec[3] == 'interpolation_duration':
            ctx.ex.data[spec[3]] = float(v)
            return None
        return super().store(spec, v, ctx)

    def write(self, e, nbt):
        self.wrote += 1
        for k, v in self.KEY.findall(nbt):
            e.data[k] = float(v)
        i = nbt.find('transformation:')
        if i >= 0:
            e.data['pose'], e.data['at'] = nbt[i:nbt.index('}', i)], self.t
        if 'data:{w:' in nbt:                                 # a card of an effect: its waits, one inside the other
            e.data['waits'] = [int(v) for v in re.findall(r'(?<=\{)w:(\d+)', nbt)]
            e.data['w'] = e.data['waits'].pop(0)

    def send(self):
        """What the client is told: a display's step (blocks, degrees, over how many ticks: the length it knew before). What stands in ground that nobody holds is put away with it
        and comes back when somebody walks there again (lost)."""
        for e in self.ents:
            if (e.tags & RIGGED or any(x.startswith(MINE) for x in e.tags)) and 'rlk_pm' not in e.tags:       # (rlk_pm: the avatar's parts, its passengers)
                c, at = (math.floor(e.pos[0]) >> 4, math.floor(e.pos[2]) >> 4), self.here[0]
                if c not in self.forced and (at is None or max(abs(c[0] - at[0]), abs(c[1] - at[1])) > 10):
                    self.lost.setdefault(self.t, set()).update(e.tags)
            if e.etype.endswith('_display'):
                was, d = getattr(e, 'sent', None), e.data
                if was is None and 'item' in e.etype and 'pose' not in d and 'shadow' not in ''.join(e.tags):
                    self.bare.append((self.t, sorted(e.tags)))
                e.step = (math.dist(e.pos, was[0]), abs((e.rot[0] - was[1] + 180) % 360 - 180), was[2]) if was else None
                e.sent = (tuple(e.pos), e.rot[0], d.get('teleport_duration', 0.0))

    def tick(self, keys='', thin=False):
        """one rlk:tick. thin: without the input, the player's own ticks and the mobs"""
        pl, self.t, self.keys, self.cost, self.wrote, self.freed = self.pl_, self.t + 1, set(keys), 0, 0, {}
        pl.data['jump'] = 'j' in keys
        at = (math.floor(pl.pos[0]) >> 4, math.floor(pl.pos[2]) >> 4) if pl in self.ents else None
        if at != self.here[0]:
            self.here = (at, self.t)
        for line in THIN if thin else TICK:
            n = self.ncmd
            try:
                self.cmd(split(line), C0)
            except Return:
                break
            finally:
                if line is STORY:
                    self.cost = self.ncmd - n
        n = self.ncmd
        self.run_sched()
        self.cost += self.ncmd - n
        self.send()

    # ---- what stands
    def tagged(self, tag, kind=''):
        return [e for e in self.ents if tag in e.tags and e.etype.endswith(kind)]

    def left(self):
        """what of a scene is there (홍련, whom b, d, g leave standing, is asked for by name)"""
        return sorted({x for e in self.ents for x in e.tags if x.startswith(MINE) or x in RIGGED})

    def st(self, k):
        return self.sc(k, 'st') or 0

    def mb(self, k):
        return self.sc(k, 'mb') or 0


STORY = next(x for x in TICK if 'rlk:story/tick' in x)
OWN = ('player/def/input', 'player/swing/tick', 'rlk:view/tick', 'rlk:player/tick', 'atkblock_manage', 'player/dash_prev', 'x=-192', 'aggT')
THIN = [x for x in TICK if not any(k in x for k in OWN)]
MEM = ('cache', 'root', 'log')


def save(s):
    return copy.deepcopy({k: v for k, v in vars(s).items() if k not in MEM})


def back(w, n, f):
    """the world again as it was, for scene n (e, c: with their fight)"""
    vars(S).update(copy.deepcopy(f[n] if n in api.IN_FIGHT else w))
    return S


def world():
    """the map as it stands when it is built: the player where the map begins, nobody else"""
    s = Stage(DP / 'data/rlk/function')
    s.t = 1000
    s.pl_ = Ent('player', (901.5, 201.0, 602.5), (177.0, 0.0), ['player', 'rlk_seen'])
    s.ents.append(s.pl_)
    s.cache['rlk:view/talk/name/read'] = ['data modify storage rlk:talk nm.raw set value "Bot"']
    s.cmd(split('scoreboard objectives add field dummy'), C0)
    s.setsc('#fieldBuilt', 'field', 1)
    for f in ('tick', 'on_join', 'intro', 'init', 'clear', *(f'op/done_{n}' for n in 'bdgecfhi')):          # the way through the story is tried by test_way.py
        s.cache[f'rlk:flow/{f}'] = []
    s.cache['rlk:field/sky/tick'] = []
    s.storage['rlk:mboss'] = {'built_rd_plane': 'rd_plane@1:still'}
    s.call('rlk:load', C0)
    for _ in range(5):
        s.tick()
    return s


def fight(s):
    """라이덴's fight as the way in begins it: in the quiet, under the black, until her body stands"""
    s.setsc('#tpQ', 'mb', 1)
    s.call('rlk:boss/scarlet/fx/hud/ovl', C0, {'g': 'black', 'in': 0, 'hold': 200, 'out': 0})
    s.call('rlk:mboss/sp/start', C0, {'id': 'raiden'})
    for _ in range(200):
        if s.mb('#mbOn') == 1:
            return s
        s.tick()
    print({k: v for k, v in s.scores.items() if k[1] == 'mb' and k[0][:3] in ('#sp', '#mb') and v}, s.errors, s.missing)
    raise AssertionError('the fight does not begin')


def floor(s):
    """... and as she fights, before the blow that brings her to the floor of her first phase"""
    b = s.tagged('rlk_mb_body')[0]
    s.call('rlk:boss/raiden/core/intro/done', Ctx(b, tuple(b.pos), tuple(b.rot)))
    b.pos, b.rot = [273.0, 201.0, 451.0], [100.0, 0.0]        # (not where the scene wants her)
    for _ in range(12):
        s.tick()
    return s


def body(s, f):
    b = s.tagged('rlk_mb_body')[0]
    return s.call(f, Ctx(b, tuple(b.pos), tuple(b.rot)))


def later(s, n):
    """... and before the blow that begins scene f (in the armour, four drums torn), j or h (the armour off)"""
    if n == 'f':                                              # what test number 80 does (boss/raiden/test/shed), up to the fifth drum
        s.setsc('#tst', 'rdm', 75)
        body(s, 'rlk:boss/raiden/test/enter')
        body(s, 'rlk:boss/raiden/out/rig')
    else:                                                     # ... and number 81
        body(s, 'rlk:boss/raiden/test/third')
    for _ in range(12):
        s.tick()
    while n == 'f' and s.sc('#y', 'rdRigY') != s.sc('#gy', 'rdRigY'):          # (here all drums tear at once: until the armour has sunk as far. In the fight it hangs there since the fourth one)
        s.tick()
    return s


ASKS = {'c': 'core/yield/start', 'f': 'out/start', 'j': 'seal/start', 'h': 'end/start'}          # who asks for the scene in her fight


def go(s, n, land=False):
    if land:
        s.setsc('#stLand', 'st', 1)
    if n in ASKS:
        return body(s, 'rlk:boss/raiden/' + ASKS[n])
    s.call('rlk:story/go', C0, {'s': n})


def black(s):
    """is the picture covered at the end of this tick, by the last covering picture asked for?"""
    t, m = (s.told['boss/scarlet/fx/hud/ovl'] or [(-9999, {'in': 0, 'hold': 0, 'out': 0})])[-1]
    return m.get('g') == 'black' and int(m['in']) <= s.t - t <= int(m['in']) + int(m['hold'])


# ======================================================================================================================= what a tick is to be like
class Seen:
    """Every tick of a scene against its table (the scene files): {what: [(tick, ...), ...]} of what is not as it says"""

    def __init__(self, s, sc):
        self.s, self.sc, self.bad, self.cost, self.heavy = s, sc, collections.defaultdict(list), {}, {}
        self.cuts = {x.t for x in sc.track.shots}
        s.bare, s.errors = [], {}

    def look(self, t, land=None):
        s, sc, pl, bad = self.s, self.sc, self.s.pl_, self.bad
        self.cost[t], self.heavy[t] = s.cost, s.wrote
        if s.st('#stT') != t:
            bad['the clock'].append((t, s.st('#stT')))
        cam, shot = s.mb('#mbCamId'), sc.track.shot_at(t)
        lens = s.tagged(f'rlk_mb_cam{cam}')
        if 'rlk_mb_camh' not in pl.tags or pl.data.get('gm') != 'spectator' or [pl.data.get('cam')] != lens:
            bad['the lock: held, a spectator of the live camera'].append((t, sorted(pl.tags), pl.data.get('gm'), len(lens)))
        if (s.sc(('e', pl.id), 'hudHold') or 0) < 1:
            bad['the subtitles lie in the lower place'].append((t,))
        if cam != shot.cam:
            bad['the live camera'].append((t, cam, shot.cam))
        self.camera(t, shot, land)
        for tag, n in (('rlk_mb_cam1', 1), ('rlk_mb_cam2', 1), ('rlk_st_stage', 1), ('rlk_st_help', 0), ('rlk_st_hr', None), ('rlk_st_rd', None), ('rlk_cine_root', None)):
            k = len(s.tagged(tag))
            if k > 1 if n is None else k != n:
                bad['one of everybody'].append((t, tag, k))
        for a in (sc.av, sc.hr, sc.rd):
            if a.ways:
                self.figure(t, a, land)
        for b in s.shown - {'rlk:skip'}:
            bad['no bar of the boss'].append((t, b))
        for x in s.bare:
            bad['every display has its pose in the tick it is made'].append(x)
        s.bare = []

    def camera(self, t, shot, land):
        s, sc = self.s, self.sc
        lens = s.tagged(f'rlk_mb_cam{shot.cam}')
        if not lens:
            return
        stands = t < (shot.t or 2)                            # (the scene's first camera stands for two ticks: cam.Track.rails)
        if t < sc.len - 3 or not sc._home:                    # (the last three ticks of a way home: mboss/cam/home, tried by the tests of the fight)
            want = [float(v) for v in sc.track.onto(shot, shot.t if stands else t + engine.FLOW_DUR).split()[:3]]
            if math.dist(want, lens[0].pos) > .005:
                self.bad['the lens on its way'].append((t, [round(v, 2) for v in want], [round(v, 2) for v in lens[0].pos]))
        after = sc.track.shot_at(t + 1)                       # the camera of the next picture stands there for two ticks before the cut
        if after is not shot and t + 1 < sc.len:
            e = s.tagged(f'rlk_mb_cam{after.cam}')
            want = [float(v) for v in sc.track.onto(after, after.t).split()[:3]]
            if not e or math.dist(want, e[0].pos) > .02 or e[0].step is None or e[0].step[0] > .001:
                self.bad['the next camera stands still at its place before the cut'].append((t, e and e[0].step))

    def figure(self, t, a, land):
        s, sc, bad, who = self.s, self.sc, self.bad, {'av': 'the player', 'hr': '홍련', 'rd': '라이덴'}[a.who]
        form = a.form(t) if a.who == 'rd' else 0              # (which of her three looks)
        guest = form == 1 and a.guest                         # (the module of her fight ticks this one)
        tag, n = RIGS[form or a.who]
        seen, pos, yaw, clip, k = a.state(t)
        parts = [e for e in s.tagged(tag, 'display') if a.who != 'rd' or not e.tags & PIECES and e.tags & {'rlk_mb_part', 'rlk_rd_shadow'}]
        there = [e for e in parts if e.data.get('view_range', 1) > 0 and 'scale:[0f' not in e.data.get('pose', '')]          # (some are never seen: the other sword, the other hand)
        n -= 2 if form == 1 and any(f == 3 for _t, f in a.forms) else 0          # (behind the third look she has neither the spear nor its lightning: rig3/bare)
        if seen != bool(there) or seen and len(parts) != n and clip != 'p2_out':          # (p2_out: the armour comes off piece by piece)
            bad[f'{who} is seen from show to gone'].append((t, seen, len(there), len(parts)))
        if not seen or t and land is not None and t < land:
            return
        # (a walk is sent a step ahead: its parts take a tick to get there. The boss's first rig has its tick from her fight, before the scene's)
        to, turned = (pos, yaw) if a.who == 'av' or guest else a.sent(t)
        low = {0, engine.SUNK if form == 2 and a.boss and a.forms[0][1] == 2 else 0}          # (her five drums are torn: the armour hangs lower than her body stands, the great hands and the shadow do not: rig2/follow/sunk)
        if any(all(math.dist((e.pos[0], e.pos[1] + y, e.pos[2]), to) > .02 for y in low) or abs((e.rot[0] - turned + 180) % 360 - 180) > .5 for e in parts if a.who != 'rd' or 'rlk_rd_shadow' not in e.tags):          # (her shadow goes with her hips)
            bad[f'{who} stands where the scene says'].append((t, to, turned, parts[0].pos, parts[0].rot[0]))
        clock = s.sc('#cavT', 'cine') if a.who == 'av' else s.sc(('e', (s.tagged('rlk_mb_body') if a.who == 'rd' and a.boss else s.tagged(a.tag))[0].id), a.who + 'RigT')
        ran = min(clock, api.CLIPS[a.who][clip][0]) if clock is not None and not api.CLIPS[a.who][clip][1] else k
        if ran != k:
            bad[f"{who}'s clip runs with the scene"].append((t, clip, k, clock))
        # over a cut
        was = a.state(t - 1) if t else (False, pos, yaw)
        walks = a.who != 'av' and t > 0 and a.glides(t)
        if walks and t in self.cuts and a.step(t)[0] > .8 or a.who != 'av' and not walks and t not in self.cuts and t and was[0] and a.step(t)[0] > .01:
            bad[f'{who} steps as in one walk'].append((t, a.step(t)))
        new, begins = not was[0], any(t0 == t for t0, _c in a.clips)
        far = [e.step for e in parts if t == 0 and e.step and e.step[0] > .02 and e.step[2] > 0] if a.who == 'rd' and a.boss and sc.name in engine.CUT_IN else []
        if far:                                               # (out of the fight: she stood where the last blow met her. e begins in the black: there nobody sees it)
            bad[f'{who} does not glide over the first cut'].append((t, len(far), max(far)))
        jump = a.who == 'av' or t > 0 and not walks and was[0] and (a.step(t)[0] > .001 or a.step(t)[1] > .1)
        for e in parts:
            if e.step and not new and (e.step[0] > .001 or e.step[1] > .1):
                if jump and e.step[2] > 0 and e.step[0] < 64:
                    bad[f'{who} does not glide over a cut'].append((t, e.step))
                elif not jump and e.step[2] < 1 and 'shadow' not in ''.join(e.tags):
                    bad[f'{who} glides as she walks'].append((t, e.step))
        if begins and (new or t in self.cuts):
            there = s.t - (a.who == 'av' and new and t > 1)                       # the player's figure takes its pose a tick before it is seen (engine.Avatar._ready)
            late = [(s.t - e.data.get('at', 0), e.data.get('interpolation_duration')) for e in parts if (e.data.get('at') != there or e.data.get('interpolation_duration', 0) > 0)
                    and not e.tags & {'rlk_hr_shadow', 'rlk_rd_shadow'}]
            if late:
                bad[f'{who} is in the first pose at once under a cut'].append((t, len(late), max(late)))

    def tell(self, name, skip=()):
        for k in ('the clock', 'the lock: held, a spectator of the live camera', 'the live camera', 'the lens on its way', 'the next camera stands still at its place before the cut',
                  'one of everybody', 'every display has its pose in the tick it is made', 'the subtitles lie in the lower place', 'no bar of the boss', *sorted(k for k in self.bad if k[0] in '홍라' or k.startswith('the player'))):
            ck(f'{name}: {k}', not self.bad[k], f'{len(self.bad[k])} times: {self.bad[k][:3]}')
        ck(f'{name}: no command failed', not self.s.errors, list(self.s.errors.items())[:4])
        ck(f'{name}: nobody is left behind in ground that is let go', not self.s.lost, {t: sorted(v)[:4] for t, v in list(self.s.lost.items())[:3]})


def over(s, n):
    """what stands after the end of scene n and should not: b and d leave 홍련 to the way, the scenes of the fight leave 라이덴 to it, j leaves 홍련 there too (she fights on at the player's side); a last spark goes by itself"""
    return [x for x in s.left() if x not in ('rlk_st_fx', 'rlk_st_c', *(('rlk_st_hr', 'rlk_hr_part', 'rlk_hr_anchor') if n in 'bd' else ('rlk_rd_part', 'rlk_hr_part') if n == 'j' else ('rlk_rd_part',) if n in api.IN_FIGHT else ()))]


def ended(s, n, name):
    """the first tick after the scene: play goes on"""
    sc, pl = scene(n), s.pl_
    done = [t for t, _ in s.told[f'flow/op/done_{n}']]
    ck(f'{name}: the end is told once', done == [s.t], (done, s.t))
    ck(f'{name}: the picture is given back', s.st('#stOn') == 0 and free(s), state(s))
    ck(f'{name}: nothing of the scene is left', not over(s, n), over(s, n))
    ck(f'{name}: hudHold 0', (s.sc(('e', pl.id), 'hudHold') or 0) == 0)
    ck(f'{name}: {"black, for what comes next" if n in api.TO_BLACK else "no black is left over the picture"}', black(s) == (n in api.TO_BLACK), s.told['boss/scarlet/fx/hud/ovl'][-1:])
    if sc._home:
        (x, _y, z), _yaw = sc.av.where(sc.len - 1)
        av = s.tagged('rlk_av')
        ck(f'{name}: the player stands where the figure stood', av and math.dist((av[0].pos[0], av[0].pos[2]), (x, z)) < .1 and math.dist((pl.pos[0], pl.pos[2]), (x, z)) < 4, (av and av[0].pos, pl.pos, (x, z)))
        ck(f'{name}: only the look of play is left on the picture', not [x for x in s.post if not x.startswith(('rlk:play_', 'rlk:air_red'))], sorted(s.post))
    if n in 'cfj':
        parts = [e for e in s.tagged('rlk_rd_part', 'display') if 'rlk_rd_shed' not in e.tags]
        ck(f'{name}: 라이덴 glides when the fight moves her', parts and all(e.data.get('teleport_duration') == 1 for e in parts), (len(parts), {e.data.get('teleport_duration') for e in parts}))
    if n in 'bdj':
        body, parts = s.tagged('rlk_st_hr') or s.tagged('rlk_rd_al'), s.tagged('rlk_hr_part', 'display')
        ck(f'{name}: 홍련 stands on, whole, and glides when she is moved', len(body) == 1 and len(parts) == 30 and all(e.data.get('teleport_duration') == 1 for e in parts),
           (len(body), len(parts), {e.data.get('teleport_duration') for e in parts}))


def loose(s):
    pl = s.pl_
    return 'rlk_mb_camh' not in pl.tags and pl.data.get('gm', 'adventure') == 'adventure' and pl.data.get('cam') is None


def free(s):
    return loose(s) and s.mb('#mbCam') == 0 and s.mb('#stCam') == 0


def state(s):
    pl = s.pl_
    return dict(on=s.st('#stOn'), clock=s.st('#stT'), cam=s.mb('#mbCam'), gm=pl.data.get('gm'), spectates=pl.data.get('cam') is not None, tags=sorted(x for x in pl.tags if x.startswith('rlk_mb')), left=s.left())


def begin(s, n, land=False):
    """scene n from go to its tick 0 (land: to where a skip lands), the player where the way through the story has him by then -> the ticks it took"""
    put(s, (890.5, 201.0, 117.5) if n in 'dg' else scene(n).av.where(0)[0])
    if n not in engine.CUT_IN:                                # (flow/op/black/on; c cuts out of the fight)
        s.call('rlk:boss/scarlet/fx/hud/ovl', C0, {'g': 'black', 'in': 0, 'hold': 200, 'out': 0})
    s.tick()
    go(s, n, land)
    return until(s, n, scene(n).skip - 1 if land else 0)


def put(s, pos):
    s.pl_.pos, s.pl_.rot = list(pos), [177.0, 0.0]
    s.call('rlk:view/sync', Ctx(s.pl_, tuple(s.pl_.pos), tuple(s.pl_.rot)))
    s.tick()


def until(s, n, t, most=300, each=None):
    for k in range(1, most + 1):
        s.tick()
        if s.st('#stOn') == 1 and s.st('#stT') == t and s.storage['rlk:story']['sc']['s'] == n:
            return k
        if each:
            each()
    raise AssertionError(f'{n}: tick {t} does not come: {state(s)}')


def run(s, n, t0=0, t1=None, land=None, keys=None):
    """the ticks t0 .. t1 - 1 of scene n, each held against its table; tick t0 was just played. Whole ticks round the cuts, else without what play does"""
    sc, look = scene(n), Seen(s, scene(n))
    t1 = sc.len if t1 is None else t1
    near = {t for c in look.cuts | {t0, t1} for t in range(c - 4, c + 4)}
    look.look(t0, land)
    for t in range(t0 + 1, t1):
        s.tick(thin=t not in near and not keys, keys='j' if keys and t in keys else '')
        look.look(t, land)
    return look


# ======================================================================================================================= the parts
def static(_w, _f):
    fn, bad = DP / 'data/rlk/function', collections.defaultdict(set)
    for p in (fn / 'story').rglob('*.mcfunction'):
        for f in re.findall(r'(?:^|\s)function (rlk:[a-z0-9_/]+)(?![$a-z0-9_/])', re.sub(r'(?m)^\s*#.*$', '', p.read_text(encoding='utf-8'))):
            if not (fn / f'{f[4:]}.mcfunction').exists():
                bad[f].add(p.relative_to(fn).as_posix()[:-11])
    ck('static: every function they call is there', not bad, {k: sorted(v)[:2] for k, v in bad.items()})
    want = {}
    engine.shared(lambda rel, *ls: want.update({rel: ls}))
    for n in api.SCENES:
        scene.__wrapped__(n).write(lambda rel, *ls: want.update({rel: ls}))
    want = {k: '\n'.join(x for x in v if x) + '\n' for k, v in want.items()}
    have = {p.relative_to(fn / 'story').as_posix()[:-11]: p.read_text(encoding='utf-8').split('\n', 1)[1] for p in (fn / 'story').rglob('*.mcfunction')}
    have = {k: v for k, v in have.items() if not k.startswith(('fx/', 'surf/'))}
    ck('static: story/** is what tools/build_story.py writes', have == want, sorted(k for k in set(have) | set(want) if have.get(k) != want.get(k))[:6])


def scenes(w, f):
    for n in ONLY:
        s = back(w, n, f)
        k = begin(s, n)
        ck(f'{n}: it begins {"3 ticks after it is asked for (its figure is made ready)" if n in engine.CUT_IN else "at once"}', k == (4 if n in engine.CUT_IN else 1), k)
        look = run(s, n)
        look.tell(n)
        s.tick()
        if n == 'a':
            ck('a: goes on to scene b', s.storage['rlk:story']['sc']['s'] == 'b' and s.st('#stOn') == 1 and 'rlk_mb_camh' in s.pl_.tags, state(s))
            ck('a: and stays black until then', black(s))
            k = until(s, 'b', 0, each=lambda: ck('b: black while its ground is waited for', black(s)))
            ck('b: begins a tick after it (only the ground under its stage is held by a: flow/fc_set)', k <= 2, k)
        else:
            ended(s, n, n)
        c, m = sorted(look.cost.values()), sorted(look.heavy.values())
        note(f'{n}: commands a tick: mean {sum(c) / len(c):.0f}, worst {c[-1]} (tick {max(look.cost, key=look.cost.get)}); displays written a tick: mean {sum(m) / len(m):.1f}, worst after tick 0'
             f' {max(v for t, v in look.heavy.items() if t)} (tick {max((t for t in look.heavy if t), key=look.heavy.get)})')


def hop(s, t):
    """to the tick before t, the last ones without the key (the prompt wants to see it up once)"""
    if t > 6:
        s.setsc('#stT', 'st', t - 5)
    while s.st('#stT') < t - 1:
        s.tick(thin=True)


def skip(w, f):
    for n in ONLY:
        sc = scene(n)
        if sc.skip is None and n != 'a':
            s = back(w, n, f)
            begin(s, n)
            s.shown.discard('rlk:skip')
            run(s, n, t1=40, keys=range(40))
            ck(f'{n}: cannot be skipped, shows no prompt', 'rlk:skip' not in s.shown and s.st('#stT') == 39)
            continue
        m, to = ('b', api.SCENES['b'][1]) if n == 'a' else (n, sc.skip)
        last = (sc.skip or sc.len) - api.SKIP_LAST
        for t in (2, last // 2, last - 19):
            s = back(w, n, f)
            begin(s, n)
            hop(s, t)
            name, k = f'{n} skipped, the key held from tick {t}', 0
            for k in range(1, 60):
                s.tick(keys='j')
                if s.st('#stT') == to - 1 and s.storage['rlk:story']['sc']['s'] == m:
                    break
            ck(f'{name}: lands in {m} at {to}', s.st('#stT') == to - 1 and s.storage['rlk:story']['sc']['s'] == m, (k, state(s)))
            ck(f'{name}: 20 ticks held{", then 22 in the black: the ground of b is new to the client" if n == "a" else ""}', k == (42 if n == 'a' else 20), k)
            ck(f'{name}: black over the change', black(s))
            s.tick()
            look = run(s, m, to, land=to)
            look.tell(name)
            s.tick()
            ended(s, m, name)
        if sc.skip:                                           # (flow/door/e: into the fight again after a death)
            s, name = back(w, n, f), f'{n}, asked for where a skip lands'
            k = begin(s, n, land=True)
            ck(f'{name}: it stands there {"3 ticks later" if n in engine.CUT_IN else "at once"}, black', k == (4 if n in engine.CUT_IN else 1) and black(s), k)
            s.tick()
            look = run(s, n, to, land=to)
            look.tell(name)
            s.tick()
            ended(s, n, name)
        s = back(w, n, f)
        begin(s, n)
        hop(s, last - 18)
        for _ in range(38):
            s.tick(keys='j')
        ck(f'{n}: a key held a tick too late does nothing, and the prompt is gone', s.st('#stT') == last + 19 and 'rlk:skip' not in s.shown, (s.st('#stT'), last, s.shown))


def slow(w, f):
    s = back(w, 'a', f)
    begin(s, 'a')
    s.slow, dark = 100, []
    s.setsc('#stT', 'st', 760)
    for _ in range(72):
        s.tick(thin=True)
    k = until(s, 'b', 0, each=lambda: dark.append((s.st('#stW'), black(s), 'rlk_mb_camh' in s.pl_.tags)))
    ck('a to b, its ground read 100 ticks late: the player waits, held, in the black', k > 20 and all(b and h for _w, b, h in dark), (k, [x for x in dark if not all(x[1:])][:3]))
    run(s, 'b', t1=12).tell('b after the wait')
    for n in ONLY:
        s = back(w, n, f)
        put(s, (600.0, 201.0, 300.0))
        s.slow, s.forced, dark = 60, {}, []
        go(s, n)
        k = until(s, n, 0, each=lambda: dark.append(black(s)))
        ck(f'{n}, asked for from far away: black until the ground is there', k > 60 and all(dark[:-3] if n in engine.CUT_IN else dark), (k, dark.count(False)))
        run(s, n, t1=12).tell(f'{n} from far away')


def gone(s, name, on=None):
    """nothing of the scene is there, and the picture is the player's"""
    left = [x for x in s.left() if x != 'rlk_rd_part' or not s.mb('#mbLive')]                           # (she belongs to the fight)
    ck(f'{name}: nothing of the scene is left', not left and not s.lost and free(s) and not [x for x in s.post if not x.startswith(('rlk:play_', 'rlk:air_red'))] and 'rlk:skip' not in s.shown, (state(s), sorted(s.post), s.shown))
    if on is not None:
        ck(f'{name}: {"it waits" if on else "it is over"}', s.st('#stOn') == on, state(s))


def breaks(w, f):
    for n in ONLY:
        def at(t=12):
            s = back(w, n, f)
            begin(s, n)
            run(s, n, t1=t + 1)
            s.errors = {}
            return s, s.pl_, ('e', s.pl_.id)

        def again(name):
            try:
                k = until(s, n, 0, 80)
            except AssertionError as e:
                return ck(f'{name}: it begins again', False, e)
            run(s, n, t1=8).tell(f'{name}, again')
            return k

        s, pl, me = at()
        s.call('rlk:load', C0)
        ck(f'{n}, /reload: the player is let go', loose(s), state(s))
        again(f'{n}, /reload')

        s, pl, me = at()                                      # the player leaves the server and comes back
        s.ents.remove(pl)
        for _ in range(30):
            s.tick()
        left = [x for x in s.left() if x != 'rlk_rd_part' or n not in api.IN_FIGHT]                     # (the fight rests, she stands)
        ck(f'{n}, gone: nothing of the scene is left', not left, left)
        s.ents.append(pl)
        s.setsc(me, 'rlkLeave', 1)
        again(f'{n}, gone and back')

        s, pl, me = at()                                      # the world is closed and opened again
        s.ents.remove(pl)
        s.call('rlk:load', C0)
        s.ents.append(pl)
        s.setsc(me, 'rlkLeave', 1)
        again(f'{n}, the world opened again')

        s, pl, me = at()                                      # /kill (nothing else reaches a spectator)
        s.vh = 0.0
        s.setsc(me, 'hpDth', 1)
        for _ in range(5):
            s.tick()
        gone(s, f'{n}, dead', 1)
        s.vh = 1024.0
        if n not in api.IN_FIGHT:
            again(f'{n}, alive again')

        s, pl, me = at()
        two = Ent('player', tuple(pl.pos), (0.0, 0.0), ['player', 'rlk_seen'])
        s.ents.append(two)
        for _ in range(5):
            s.tick()
        gone(s, f'{n}, a second player')
        s.ents.remove(two)
        again(f'{n}, alone again')

        s, pl, me = at()
        for x in ('intro', 'init', 'clear'):                  # (the way clears up after itself: flow/op/cut)
            s.cache.pop(f'rlk:flow/{x}')
        s.call('rlk:reset', C0)
        s.tick()
        gone(s, f'{n}, rlk:reset', 0)
        for x in ('intro', 'init', 'clear'):
            s.cache[f'rlk:flow/{x}'] = []

        s, pl, me = at()
        s.call('rlk:uninstall', C0)
        s.tick()
        gone(s, f'{n}, rlk:uninstall', 0)

        s, pl, me = at()
        s.call('rlk:dev/on', Ctx(pl, tuple(pl.pos), tuple(pl.rot)))
        s.tick()
        s.tick()
        ck(f'{n}, developer mode: the player is let go, the scene goes on', loose(s) and s.st('#stT') == 14, state(s))
        rest = 75 if n == 'e' else 45                         # (홍련 leaves scene e in its last part)
        s.setsc('#stT', 'st', scene(n).len - rest)
        s.told.clear()
        for _ in range(rest):
            s.tick(thin=True)
        if n != 'a':
            left = over(s, n)
            ck(f'{n}, developer mode: its end is told, nothing is left', len(s.told[f'flow/op/done_{n}']) == 1 and not left, (dict(s.told), left))


if __name__ == '__main__':
    S = world()
    ck('the world: no command fails, nothing is missing', not S.errors and not S.missing, (S.errors, S.missing))
    W = save(S)
    F = {}
    if set(ONLY) & set(api.IN_FIGHT) and PARTS != ['static']:
        F['e'] = save(fight(S))
        F['c'] = save(floor(S))
        for n in [n for n in 'fjh' if n in ONLY]:
            back(W, 'c', F)
            F[n] = save(later(S, n))
        ck('the fight of the scenes begins', S.mb('#mbLive') == 1 and not S.errors, S.errors)
    for part in PARTS:
        globals()[part](W, F)
    if S.missing:
        note('not there yet:', S.missing)
    print(f'{sum(OK)}/{len(OK)}')
    sys.exit(0 if all(OK) else 1)
