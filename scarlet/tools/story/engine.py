"""The scene engine: a scene file adds shots, lines, actors, effects, sounds to a Scene; Scene.write(w) gives its functions (rlk:story/<scene>/**).

One clock (`#stT st`) runs a scene from 0 to its length. In every tick: the way out at the end, the skip, the lines of the tick (k/<t>), the actors, the
lock with the camera. The camera is the one of the fight's cutscenes (tools/mboss_scarlet/cam.py: Track.take on a smoothed way, two cameras in turn) and the
lens too (post.py: LENS). A scene ends in play (the picture glides into the player's own view and control is theirs, no fade) or goes on to the next scene.

For a scene file (def build(sc)):
    sc.shot(t, keys, name='', soft=0, jolt=(), home=None)      a cut at tick t to a camera on a way. keys: [(tick, eye, look), ...] or t -> (eye, look).
                                                               Points: W(x, y, z) in the world, ST(r, u, f) at the player's figure (right, up, ahead of its place),
                                                               HR(r, u, f) at 홍련's body, RD(r, u, f) at 라이덴's. A shot lasts 3 ticks or more. home='back' | 'hand':
                                                               the last shot, the sword on the figure's back / in its hand: it must end in sc.homeward(t) (return that for t >= sc.len - 9 - soft).
    sc.lens((t, 'near' | 'half' | 'full' | 'wide' | 'far' | 'out' | None), ...)      how far from the lens things are sharp: one row per change
    sc.post(t0, t1, name, layer='light')                       a post effect rlk:<name> over the picture (layers: 'air' colours, 'roll', 'light'); t1 None: to the end
    sc.cover(t, 'black' | 'white', in_, hold, out)             a covering picture (it covers the subtitles too)
    sc.line(t, id)                                             a spoken line (tools/talk/story.py: LINES); how long it stands is in that table
    sc.snd(t, 'minecraft:...', vol, pitch, at=None)            a sound: at the listener, or at a point of the world (x, y, z)
    sc.fx(t, name, pos, yaw=0, pitch=0, **macro)               an effect rlk:story/fx/<name> (tools/build_story_fx.py) at a point of the world
    sc.at(t, *commands)                                        anything else, run once in tick t by the server at the world's origin
    sc.av / sc.hr / sc.rd                                      the player's figure, 홍련, 라이덴:
        .show(t, (pos, yaw), clip)       comes into the picture in tick t with that clip (made some ticks before, unseen)
        .play(t, clip)                   that clip from its tick 0. All of a clip's motion is in tools/story/clips/<file>.json (length) and the clip files
        .put(t, (pos, yaw))              stands elsewhere from tick t on (under a cut)
        .move(t0, t1, path, yaw=None)    홍련 only: her body goes along path = [(tick, x, y, z), ...] (straight from key to key) or t -> (x, y, z); yaw: a number,
                                         [(tick, yaw), ...], t -> yaw, or None = where she goes. The clips of the other two carry their own ways
        .gone(t)                         out of the picture
        .blink(t, (pos, yaw), out, into, back=t+5)     라이덴 in the fight only (scenes c, f, h): in tick t she stands at her old place for the last time and her outline drifts apart there, from t + 1 on nobody sees her, she is at the
                                         new place from back - 2 on and is seen again in tick back. out, into: the pose of the outline of the first rig (guard low dash air; the other two take the one nearest to her clip themselves). The clip runs on meanwhile and may jump (a new key `cuts`, or `parts`).
                                         The outline is the fight's own (boss/raiden/ghost): pv.py does not draw it (all the rest of her it draws). The streak between the two places and the bolt where she comes out are the scene's own (sc.fx)
        .volt(t, 'off' | 'low' | 'high', part=None)     라이덴: the lightning on her weapon from tick t on (the rig's own part). part: another one of the rig (rig 2 v_g the glaive, v_l v_r the great hands; rig 3 v_b the great sword, v_h the hand that strikes)
        .arm(t, kind, at, to, stay=18)   라이덴 with the five hands only (p3_*): the black arm of the fight's vortices: in tick t a vortex opens round the point `at` (radius .8, open after 4 ticks), looking at the point `to`, and an arm
                                         comes out of it: h1 cuts from right to left, h2 low from left to right, h3 from above, h4r h4l strike with the palm. It is out from t + 3 on, strikes in t + 12 (a point 2.4 .. 3 b before the
                                         vortex), is back in t + 16 and gone in t + 22; the vortex closes from t + stay on. One arm of a kind at a time. They are more arms than she has: her own ones have to be in vortices of their
                                         own meanwhile (the clip p3_rift does that) or out of the picture
        라이덴 has three looks, each a rig of its own, and the name of the clip says which one it moves: op_* the first (tools/raiden/clips, rlk:boss/raiden/rig), p2_* the armour (clips2, rig2; its calls: mboss_raiden/api2.py,
                                         RIG2_CALLS), p3_* the great sword and five hands (clips3, rig3; api3.py, RIG3_CALLS). api.FORM: which one stands there when the scene begins. The parts of her body go over from rig to rig
                                         (only their models change), the rest is made and taken away: 1 to 2 in the first tick of a p2_* clip (rig2/armor); 2 to 3 inside the clip p2_out (rig3/strip in its tick STRIP), and the first
                                         tick of a p3_* clip behind it lets the pieces of the armour sink (rig2/shed), and the water, the splinters and the sounds of p2_out come by themselves (boss/raiden/out/ev, api.OUT_EV); 3 to 1 under a cut, with the first op_* clip (rig3/bare): she stands there without a weapon. No other way round
        .where(t) -> (pos, yaw) of the body; .state(t) -> (seen, pos, yaw, clip, tick of the clip)
        .joint(t, name) -> (x, y, z)     where a joint is in the world in tick t (a part of a tick is fine): head eye neck chest pelvis hand_l hand_r foot_l foot_r; 홍련 also guard and tip
                                         of her sword, 라이덴 tip and butt of the spear (in the armour of the glaive, and fist, elbow, palm_l … : poses.mjs), the player pin (the hairpin). For a shot: W(*sc.hr.joint(t, 'eye')), for an effect or a sound as it is
        .dir(t, name='look') -> (x, y, z)     the way the face looks, a unit vector; with (name, other): from that joint to the other one
    The joints are in tools/story/poses.json: `node tools/story/poses.mjs hr op_x` after a clip has changed (what it knows and its units: at its head). A clip it does not
    have yet stands still. Ask for them in a shot given as t -> (eye, look), never for the tick of a cut before the figure is put there.
    sc.landing += [commands]                                   what of the scene's own (sc.at, sc.fx) stands already in the tick a skip lands in

Under a cut: whoever is put elsewhere in that tick or begins a clip in it stands there at once in that pose; without the cut a clip begins out of the pose before it, over 3 ticks (라이덴 4;
the player's figure: at once).
Two things are left to the scene:
    a clip of 홍련 or 라이덴 that begins under a cut says `blend: 1` in its clip file. The first thing a clip sends is where every part is at the end of its blending in: with 3 she
        stands still in the pose of her tick 3 for three ticks, with 0 every part shows another tick of the clip. (tools/build_story.py names the clips that do not)
    a `data merge` on a part of a figure makes the game repeat that part's last movement: only in a tick in which a clip begins or is cut.
Scenes d and g are cut out of play: the companion walks on into them as 홍련, and the scene begins 3 ticks after it is asked for (its figure is made ready, unseen).

To run one: `function rlk:story/go {s:"b"}`, from its tick 0. `scoreboard players set #stLand st 1` before it: where a skip lands. `function rlk:story/stop`: over at once, from anywhere.
At its end the engine calls `rlk:flow/op/done_<scene>`; b, d and j leave 홍련's body (rlk_st_hr) and her rig standing for it. A scene waits in the black while the ground it needs is not read,
and begins again when the player is back (joined again, /reload, dead, a second player). In developer mode it runs on without the camera.
"""
import json
import math

import mboss_lib as L
from mboss_scarlet import cam as C
from mboss_scarlet import post as PF

from . import api
from .api import CLK, HELP, HR as HR_SEL, NS, OBJ, PL, RD as RD_SEL, STAGE, num, xyz

W, ST = C.W, C.ST
FLOW_DUR = C.FLOW_DUR
_MARK = 'summon minecraft:marker ~ ~ ~ {Tags:[' + api.TAGS + ',"%s"]}'
HELP_SUMMON = f'execute at {STAGE} run ' + _MARK % 'rlk_st_help'
# a figure that stands, [right, up, ahead] of its place: for a clip that tools/story/poses.json does not have
STANDS = {'head': (0, 1.75, .04), 'eye': (0, 1.63, .28), 'look': (0, 0, 1), 'neck': (0, 1.5, .02), 'chest': (0, 1.22, .01), 'pelvis': (0, .75, 0),
          'hand_l': (-.42, .8, .08), 'hand_r': (.45, .81, .05), 'foot_l': (-.13, .04, .05), 'foot_r': (.14, .06, -.05), 'pin': (0, 1.84, -.3), 'guard': (.25, .93, .18), 'tip': (.69, .32, -1.05), 'butt': (-.27, .11, .5)}
HELD = '@a[tag=player,tag=rlk_mb_camh]'                       # the player, while a scene has the camera
CP = '@e[type=minecraft:marker,tag=rlk_cp,limit=1]'           # 홍련's body when she walks along (flow/cp/**)
SHADE = '@e[type=minecraft:item_display,tag=rlk_hr_shadow,limit=1]'      # what casts her shadow
CUT_IN = api.CUT_IN                                           # the scenes cut out of play, not out of the black
HR_PELVIS, RD_PELVIS = '524c4b4d-4852-4400-8000-000000000000', '524c4b4d-5242-4100-8000-000000000000'
AHEAD = 3                                                     # an actor is made this many ticks before it is seen
SUNK = .4                                                     # so much lower hangs the armour behind the fourth drum (mboss_raiden/api2.py: SINK)
STRIP = 90                                                    # p2_out: in this tick of it the third rig takes over her body (mboss_raiden/api3.py: OUT3, looked at in tools/build_story.py)


def HR(r, u, f):
    return ('HR', float(r), float(u), float(f))


def RD(r, u, f):
    return ('RD', float(r), float(u), float(f))


def mix(a, b, u):
    return tuple(x + (y - x) * u for x, y in zip(a, b))


def turn(a, b, u):
    """from yaw a to yaw b the short way"""
    return a + ((b - a + 180.0) % 360.0 - 180.0) * u


def keyed(keys, t, lerp=mix):
    """the value at tick t of [(tick, *value), ...]: straight between the keys, still before the first and after the last"""
    if t <= keys[0][0]:
        return tuple(keys[0][1:])
    for a, b in zip(keys, keys[1:]):
        if t <= b[0]:
            return lerp(a[1:], b[1:], (t - a[0]) / (b[0] - a[0]))
    return tuple(keys[-1][1:])


def poses():
    """{figure: {clip: {joint: [[r, u, f] of every tick]}}} (tools/story/poses.mjs), read once"""
    p = api.HERE / 'poses.json'
    if not hasattr(poses, 'all'):
        poses.all = json.loads(p.read_text(encoding='utf-8')) if p.exists() else {}
    return poses.all


class Actor:
    """One figure of a scene: where its body is and which clip runs, tick by tick, and the lines that make it so."""
    who = part = None                                         # part: the tag of its displays

    def __init__(self, sc):
        self.sc, self.ways, self.clips, self.seen = sc, [], [], []       # ways: (t0, t -> (pos, yaw)); clips: (t0, name); seen: (t, bool)
        self.walks, self.steps = [], {}                       # (t0, t1): there its body goes from tick to tick; {tick: the line that sends it}

    # ---- the table
    def _way(self, t, fn):
        assert not self.ways or t >= self.ways[-1][0], (self.who, t)
        self.ways.append((t, fn))

    def _now(self, rows, t):
        """which of rows [(tick it begins, ...), ...] counts in tick t (`Track.lay`: within the shot that is being worked out)"""
        a, b = self.sc.track.shot_now or (t, t)
        return ([r for r in rows if r[0] <= min(max(t, a), b)] or [None])[-1]

    def where(self, t):
        w = self._now(self.ways, t) or (self.ways or [(0, lambda _t: ((0.0, 201.0, 0.0), 0.0))])[0]
        return w[1](t)

    def state(self, t):
        on, c, (pos, yaw) = self._now(self.seen, t), self._now(self.clips, t), self.where(t)
        if not c:
            return bool(on and on[1]), pos, yaw, None, 0
        ln, loop, _ev = api.CLIPS[self.who].get(c[1], (10 ** 6, None, {}))
        k = max(0, t - c[0])
        if loop and k >= loop[1]:
            k = loop[0] + (k - loop[0]) % (loop[1] - loop[0])
        return bool(on and on[1]), pos, yaw, c[1], min(k, ln)

    def _pose(self, t, name):
        """[right, up, ahead] of its place: a joint in tick t, straight from one tick of the clip to the next"""
        _seen, pos, yaw, clip, k = self.state(t)
        rows = poses().get(self.who, {}).get(clip or (self.clips[0][1] if self.clips else ''), {}).get(name) or [STANDS[name]]
        i = min(int(k), len(rows) - 1)
        return mix(rows[i], rows[min(i + 1, len(rows) - 1)], k - int(k)), (pos, yaw)

    def joint(self, t, name):
        v, place = self._pose(t, name)
        return C.to_world(('ST', *v), {'ST': place})

    def dir(self, t, name='look', other=None):
        if other:
            v = tuple(b - a for a, b in zip(self.joint(t, name), self.joint(t, other)))
        else:
            v, (_pos, yaw) = self._pose(t, name)
            v = C.to_world(('ST', *v), {'ST': ((0.0, 0.0, 0.0), yaw)})
        n = math.hypot(*v)
        return tuple(x / n for x in v)

    def parts(self, nbt):
        return f'execute as @e[type=minecraft:item_display,tag={self.part}] run data merge entity @s {{{nbt}}}'

    # ---- what a scene says
    def show(self, t, place, clip):
        pos, yaw = place
        self.seen.append((t, True))
        self._way(t, lambda _t, p=tuple(pos), y=float(yaw): (p, y))
        self._make(t, pos, yaw)
        self.play(t, clip, self._ready(t))

    def _ready(self, t):
        """the tick in which the first clip of a figure that is seen from tick t on is started"""
        return t

    def play(self, t, clip, started=None):
        self.clips.append((t, clip))
        self.sc.at(t if started is None else started, *self._play(t, clip))

    def put(self, t, place):
        pos, yaw = place
        self._way(t, lambda _t, p=tuple(pos), y=float(yaw): (p, y))
        self.sc.at(t, *self._put(pos, yaw))

    def gone(self, t):
        self.seen.append((t, False))
        self.sc.at(t, *self._gone())


class Avatar(Actor):
    """The player's figure (char/cine/**). The marker STAGE stands at its place: the way back into play ends there. Its body never goes from tick to tick (that is in the clips), so its
    parts are where they are put at once (teleport_duration 0). A clip it plays is there at once anyway."""
    who, part = 'av', 'rlk_cine_part'

    def _make(self, t, pos, yaw):
        early = max(0, t - 2)
        self.sc.at(early, *self._new(pos, yaw))
        self.sc.own(early, self.parts('teleport_duration:0' + (',view_range:0f' if early < t else '')))
        if early < t:
            self.sc.k.setdefault(t, []).insert(0, self.parts('view_range:2f'))

    def _ready(self, t):
        """a tick ahead: view_range counts at once, a pose from the client's next tick on (else it stands on the stage in its first pose for that long). Until t the clip rests at its tick 0"""
        return t - 1 if t > 1 else t

    def _new(self, pos, yaw):
        return [*self._stage(pos, yaw), f'execute as {PL} at {STAGE} rotated as {STAGE} run function rlk:char/cine/spawn']

    @staticmethod
    def _stage(pos, yaw):
        return [f'execute unless entity {STAGE} run summon minecraft:marker {xyz(pos)} {{Tags:[{api.TAGS},"rlk_st_stage"]}}', f'tp {STAGE} {xyz(pos)} {num(yaw)} 0']

    def _play(self, t, clip):
        return [f'function rlk:char/cine/play {{clip:"{clip}"}}', f'scoreboard players set #stAv {OBJ} {t}']

    def _put(self, pos, yaw):
        return [*self._stage(pos, yaw), f'execute if entity @e[type=minecraft:marker,tag=rlk_cine_root,limit=1] at {STAGE} rotated as {STAGE} run function rlk:char/cine/place']

    def _gone(self):
        return ['function rlk:char/cine/stop']


class Body(Actor):
    """A figure whose rig follows a body (a marker): 홍련, 라이덴 in scene a."""
    sel, tag, rig, pelvis, clock = None, None, None, None, None

    def _on(self, *cmds):
        return [f'execute as {self.sel} at @s run {c}' for c in cmds]

    def _make(self, t, pos, yaw):
        self.sc.at(max(0, t - AHEAD), *self._body(pos, yaw))

    def _body(self, pos, yaw):
        return [f'kill {self.sel}', f'summon minecraft:marker {xyz(pos)} {{Tags:[{api.TAGS},"{self.tag}"],Rotation:[{num(yaw)}f,0f]}}', *self._on(*self._new())]

    def _put(self, pos, yaw):
        return [f'tp {self.sel} {xyz(pos)} {num(yaw)} 0', *self._on(f'function {self.rig}/follow_now')]

    def move(self, t0, t1, path, yaw=None):
        """the body goes: one placement a tick, the rig glides from tick to tick (early() sends every step of it in time)"""
        at = path if callable(path) else lambda t: keyed(path, t)
        if yaw is None:
            def face(t):
                a, b = at(max(t0, t - 1)), at(min(t1, t + 1))
                return math.degrees(math.atan2(-(b[0] - a[0]), b[2] - a[2])) if math.hypot(b[0] - a[0], b[2] - a[2]) > 1e-4 else self.where(t0 - 1)[1]
        elif callable(yaw):
            face = yaw
        elif isinstance(yaw, (int, float)):
            def face(_t):
                return float(yaw)
        else:
            def face(t):
                return keyed(yaw, t, lambda a, b, u: (turn(a[0], b[0], u),))[0]
        end = (tuple(at(t1)), face(t1))
        self.walks.append((t0, t1))
        self._way(t0, lambda t: (tuple(at(t)), face(t)) if t <= t1 else end)
        for t in range(t0, t1 + 1):
            self.steps[t] = self._go(at(t), face(t))
            self.sc.at(t, self.steps[t])

    def _go(self, pos, yaw):
        return f'tp {self.sel} {xyz(pos)} {num(yaw, 2)} 0'

    def sent(self, t):
        """where the body is sent in tick t. Its parts are teleported after it and take a tick for that, while a pose is sent ahead and is there in time: on a walk the body goes a step
        ahead too, or it would stand behind its own pose, the lens and the other figures by one step (a block and more in a run)"""
        return self.where(t + 1 if t + 1 < self.sc.len and self.state(t + 1)[0] and self.glides(t + 1) else t)

    def early(self):
        """once every shot is known: the lines of the walks say sent()"""
        steps, self.steps = self.steps, {}
        for t, line in steps.items():
            rows = self.sc.k[t]
            rows[len(rows) - 1 - rows[::-1].index(line)] = self._go(*self.sent(t))      # (the last one: what puts her there in the first place may read the same)
        for t0, _t1 in self.walks:                            # the first step of a walk that goes on from where she stood
            if t0 and t0 - 1 not in steps and self.state(t0 - 1)[0] and self.sent(t0 - 1) != self.where(t0 - 1):
                self.sc.at(t0 - 1, self._go(*self.sent(t0 - 1)))

    def step(self, t):
        """(blocks, degrees) it goes from tick t - 1 to t"""
        (p, y), (q, z) = self.where(t - 1), self.where(t)
        return math.dist(p, q), abs(turn(y, z, 1) - y)

    def glides(self, t):
        """does it go on into tick t, or does it stand elsewhere at once? A walk goes on, also through a cut; but it may be cut to another place as well: then the steps round that one tell"""
        d, r = self.step(t)
        if not any(t0 < t <= t1 or t == t0 and d < .4 for t0, t1 in self.walks):
            return False
        if t not in {s.t for s in self.sc.track.shots}:
            return True
        near = [self.step(k) for k in (t - 1, t + 1) if 0 < k < self.sc.len]
        return d <= .05 + 1.5 * max(x[0] for x in near) and r <= 3 + 1.5 * max(x[1] for x in near)

    def ticks(self):
        return self._on(f'function {self.rig}/tick')


class Her(Body):
    who, sel, tag, rig, pelvis, part = 'hr', HR_SEL, 'rlk_st_hr', 'rlk:boss/scarlet/rig', HR_PELVIS, 'rlk_hr_part'

    def _make(self, t, pos, yaw):
        if t == 0 and self.sc.name in CUT_IN:                 # the one who walks along stays who she is (story/take, three ticks before); without her: a new one
            self.sc.new_hr = self._body(pos, yaw)
            self.sc.at(0, f'execute unless entity {HR_SEL} run function {NS}/{self.sc.name}/new_hr', *self._put(pos, yaw))
        else:
            super()._make(t, pos, yaw)
            if t > 0:                                         # (spawn_hidden leaves her shadow)
                self.sc.at(max(0, t - AHEAD), f'data merge entity {SHADE} {{view_range:0f}}')
                self.sc.at(t, f'data merge entity {SHADE} {{view_range:2f}}')

    def _new(self):
        return [f'function {self.rig}/spawn_hidden', 'tag @e[type=minecraft:item_display,tag=rlk_hr_part] remove rlk_mb_aux',
                'tag @e[type=minecraft:item_display,tag=rlk_hr_part] remove rlk_mb_part', f'function {self.rig}/look/form/normal']

    def _play(self, t, clip):
        return self._on(f'function {self.rig}/play/{clip}')

    def _gone(self):
        return self._on(f'function {self.rig}/kill') + [f'kill {self.sel}']


class Shogun(Body):
    """라이덴. In scenes c and e the fight's module ticks the rig she comes with (the first one); every other rig is ticked by the scene, up to its last tick (`fin` too). Never two of them, nor one by both,
    in the same tick: the three rigs share the scoreboard, and a clip would run twice as fast."""
    who, sel, tag, pelvis, part = 'rd', RD_SEL, 'rlk_st_rd', RD_PELVIS, 'rlk_rd_part'
    RIG = {1: 'rlk:boss/raiden/rig', 2: 'rlk:boss/raiden/rig2', 3: 'rlk:boss/raiden/rig3'}
    MARK = {1: '0e', 2: '10', 3: '26'}                               # a part that only this rig has: the spear, the halo, the yoke
    SETUP = {1: 'rlk:boss/raiden/rig/spawn', 2: 'rlk:boss/raiden/out/rig', 3: 'rlk:boss/raiden/rig3/spawn'}          # the rig as the fight hands it to a scene (2: the five drums torn, sunk by four)
    GHOST = {1: 'ghost', 2: 'ghost2', 3: 'ghost3'}

    def __init__(self, sc):
        super().__init__(sc)
        self.boss, self.away = sc.name in api.IN_FIGHT, []           # the boss stands there already (the fight's own body); away: (first tick, tick after the last one) in which nobody sees her
        self.forms = [(0, api.FORM.get(sc.name, 1))]                 # [(tick, which rig from then on), ...]
        self.guest = self.boss and self.forms[0][1] == 1             # her first rig is ticked by the module
        if self.boss:
            self.sel = api.BOSS

    def parts(self, nbt):
        """not the pieces she has let go: they are in their last move under the water (rig2/shed), and what is written last in a tick counts"""
        return f'execute as @e[type=minecraft:item_display,tag={self.part},tag=!rlk_rd_shed] run data merge entity @s {{{nbt}}}'

    def joint(self, t, name):
        """with the five drums torn (scene f) everything but the two great hands hangs lower than the clips say: the rig does that (rig2/sink). p2_out has it in its clip"""
        x, y, z = super().joint(t, name)
        low = self.boss and self.forms[0][1] == 2 and self.form(t) == 2 and self.state(t)[3] != 'p2_out' and name not in ('palm_l', 'palm_r')
        return (x, y - SUNK, z) if low else (x, y, z)

    def form(self, t):
        return [f for a, f in self.forms if a <= t][-1]

    @property
    def rig(self):
        """the rig that stands there behind the last line written so far"""
        return self.RIG[self.forms[-1][1]]

    def state(self, t):
        on, *rest = super().state(t)
        return (on and not any(a <= t < b for a, b in self.away), *rest)

    def blink(self, t, place, out='low', into='guard', back=None, left=None):
        """she vanishes as in the fight (tools/mboss_raiden/api.py: BLINK, GHOST). left: the ground under her body (x, y, z) when a clip has carried it away from her place: there the outline stays"""
        back, rig, f = t + 5 if back is None else back, self.RIG[self.form(t)], self.form(t)
        assert back >= t + 5 and self.form(back) == f, f'{self.sc.name} {t}: she needs 5 ticks'
        ghost = lambda way, pose: self._on(f'function rlk:boss/raiden/{self.GHOST[f]}/{way}' + (f'/{pose}' if f == 1 else ''))          # noqa: E731
        self.away.append((t + 1, back))
        self.sc.at(t, *(ghost('out', out) if left is None else [x.replace(' run function ', f' positioned {xyz(left)} run function ', 1) for x in ghost('out', out)]))
        self.sc.at(t + 1, *self._on(f'function {rig}/hide'))
        self.put(back - 2, place)
        self.sc.at(back - 2, *ghost('in', into))
        self.sc.at(back, *self._on(f'function {rig}/unhide'))

    def volt(self, t, level, part=None):
        f = self.form(t)
        part = part or {2: 'v_g', 3: 'v_b'}.get(f)
        assert part in {1: (None,), 2: ('v_g', 'v_l', 'v_r'), 3: ('v_b', 'v_h')}[f], f'{self.sc.name} {t}: {part} is no lightning of rig {f}'
        self.sc.at(t, *self._on(f'function {self.RIG[f]}/volt/{f"{part}/" if part else ""}{level}'))

    def arm(self, t, kind, at, to, stay=18):
        assert kind in ('h1', 'h2', 'h3', 'h4r', 'h4l') and stay > 6 and self.form(t) == self.form(t + 22) == 3, (self.sc.name, t, kind, stay)
        x, y, z = (b - a for a, b in zip(at, to))
        turned = f'positioned {xyz(at)} rotated {num(math.degrees(math.atan2(-x, z)))} {num(-math.degrees(math.atan2(y, math.hypot(x, z))))}'
        self.sc.at(t, f'execute {turned} run function rlk:boss/raiden/fx/p3/vortex {{t:{stay}}}', f'execute as {self.sel} {turned} run function {self.RIG[3]}/arm/{kind}')

    def _new(self):
        return [f'function {self.rig}/spawn', f'function {self.rig}/hide']

    def _make(self, t, pos, yaw):
        if self.boss:
            self.sc.at(t, *self._put(pos, yaw))
        else:
            super()._make(t, pos, yaw)

    def _play(self, t, clip):
        old, new = self.forms[-1][1], {'p2_': 2, 'p3_': 3}.get(clip[:3], 1)
        go, first = f'function {self.RIG[new]}/play/{clip}', []
        if new != old:
            assert (old, new) in ((1, 2), (2, 3), (3, 1)), f'{self.sc.name} {t}: she cannot go from rig {old} to rig {new}'
            assert old != 2 or self.clips[-2][1] == 'p2_out', f'{self.sc.name} {t}: {clip} has to come behind p2_out'
            first = {2: ['function rlk:boss/raiden/rig2/armor'], 3: ['function rlk:boss/raiden/rig2/shed'], 1: ['function rlk:boss/raiden/rig3/bare']}[new]
            self.forms.append((t, new))
        if clip == 'p2_out':
            self.sc.at(t + STRIP, *self._on('function rlk:boss/raiden/rig3/strip'))
            for k in api.OUT_EV:
                there = '' if k != 126 else 'if entity @e[type=minecraft:item_display,tag=rlk_rd_shed,limit=1] '          # a skip lands in this tick: nothing of the armour is there to fall then
                self.sc.at(t + k, *[f'execute as {self.sel} at @s {there}run function rlk:boss/raiden/out/ev/{k}'])
        if not self.boss:
            return self._on(go, f'function {self.rig}/unhide')
        if new != 1 or not self.guest:
            return self._on(*first, go)                       # (its tick comes with ticks(), in the same tick)
        # the boss's rig had its tick before the scene: the clip's own first one comes here, or it would begin a tick late. Her clips begin with a cut: rdRigS (nobody sees her) puts every part into the
        # first pose at once; out of a pose of the fight the spear would go over one in between for a tick
        return self._on('scoreboard players set @s rdRigS 1', go, f'function {self.rig}/tick', 'scoreboard players set @s rdRigS 0')

    def landed(self, t, pos, yaw):
        """the boss as she stands when a skip lands in tick t: at once in the look she has there, whichever rig stood there before and however far it was with it"""
        f = self.form(t)
        if f == 1 and self.guest:
            return self._put(pos, yaw)
        there = [f'tp {self.sel} {xyz(pos)} {num(yaw)} 0']
        if f == 1:                                            # (without a weapon)
            return there + self._on(f'function {self.RIG[3]}/kill', f'function {self.RIG[1]}/spawn') + ['kill 524c4b4d-5242-4100-8000-00000000000e', 'kill 524c4b4d-5242-4100-8000-00000000000f']
        return there + self._on(f'function {self.RIG[f]}/spawn')

    def _gone(self):
        assert not self.boss, 'the boss stays'
        return self._on(f'function {self.rig}/kill') + [f'kill {self.sel}']

    def again(self):
        """before the scene: she has the look it begins with. Another one stands there when it was left later than her change and begins again (the player was away)"""
        if not self.boss:
            return []
        f, part = self.forms[0][1], lambda n: f'entity 524c4b4d-5242-4100-8000-0000000000{self.MARK[n]}'          # noqa: E731
        last = {n for _t, n in self.forms[1:]}
        return self._on(f'execute unless {part(f)} run function {self.SETUP[f]}', *[f'execute if {part(n)} run function {self.SETUP[f]}' for n in sorted(last) if n != 1]) if last else []

    def ticks(self, last=False):
        """the lines that tick her rig(s): `last` those of the scene's last tick"""
        if not self.boss:
            return super().ticks()
        ends = [t for t, _f in self.forms[1:]] + [None]
        mine = [(a, b, f) for (a, f), b in zip(self.forms, ends) if not (self.guest and f == 1 and a == 0)]
        if last:
            return [f'execute as {self.sel} at @s run function {self.RIG[mine[-1][2]]}/tick'] if mine else []
        return [f'execute {"" if a == 0 and b is None else f"if score {CLK} matches {a or ''}..{b - 1 if b else ''} "}as {self.sel} at @s run function {self.RIG[f]}/tick' for a, b, f in mine]


class Track(C.Track):
    """The camera of a scene. The way of a shot is worked out some ticks beyond its cut (the lens is led by FLOW_DUR ticks, `soft` rounds it): there everybody goes on as in the
    shot's own last tick, although the next shot may put them elsewhere. Without that the lens flew off in the last ticks before the cut."""
    shot_now = None                                           # (first, last tick) of the shot that is being worked out

    def lay(self):
        taken, self.shots[-1].way = self.taken, None          # (the last one's way home is looked at when it is its turn)
        for one in taken:
            self.taken, self.shot_now = [one], (one[0].t, one[0].end - 1)
            super().lay()
        self.taken, self.shot_now = taken, None
        return self


class Scene:
    def __init__(self, name):
        self.name, (self.len, self.skip) = name, api.SCENES[name]
        self.k, self.lines, self.fxs, self.covers, self.sounds = {}, [], [], [], []
        self._lens, self._post, self._home = [], [], None
        self.av, self.hr, self.rd = Avatar(self), Her(self), Shogun(self)
        self.track = Track(name, {'ST': STAGE}, self.len, clamp=False, frames=self.frames)
        self.landing = []                                     # more lines of the tick a skip lands in (what stands in the picture by then)
        self.late, self.new_hr = {}, []                       # {tick: the engine's lines after the rigs} (-1: before tick 0); how scene d, g make 홍련 when nobody walks along

    def frames(self, t):
        return {'ST': self.av.where(t), 'HR': self.hr.where(t), 'RD': self.rd.where(t)}

    # ---- what a scene file calls -------------------------------------------------------------------------------------
    def at(self, t, *commands):
        assert 0 <= t < self.len, (self.name, t, commands[:1])
        self.k.setdefault(t, []).extend(commands)

    def own(self, t, *commands):
        self.late.setdefault(t, []).extend(commands)

    def shot(self, t, keys, name='', soft=0, jolt=(), home=None):
        cam = 3 - self.track.shots[-1].cam if self.track.shots else 1
        self.track.take(t, cam, keys, name, soft=soft, jolt=jolt, home=('ST', home == 'back') if home else None)
        self._home = home or self._home

    def homeward(self, t):
        return self.track.homeward(t)

    def lens(self, *rows):
        self._lens += rows

    def post(self, t0, t1, name, layer='light'):
        self._post.append((t0, t1, layer, name))

    def cover(self, t, g, in_, hold, out):
        self.covers.append((t, g, in_, hold, out))
        self.at(t, f'function rlk:boss/scarlet/fx/hud/ovl {{g:"{g}",in:{in_},hold:{hold},out:{out}}}')

    def line(self, t, i):
        self.lines.append((t, i))
        self.at(t, f'execute as {PL} at @s run function rlk:view/talk/l/{i}')

    def snd(self, t, event, vol=1.0, pitch=1.0, at=None):
        self.sounds.append((t, event, vol, pitch, at))
        self.at(t, f'playsound {event} hostile {PL} {xyz(at)} {num(vol)} {num(pitch)}' if at else
                f'execute as {PL} at @s run playsound {event} hostile @s ~ ~ ~ {num(vol)} {num(pitch)}')

    def fx(self, t, name, pos, yaw=0.0, pitch=0.0, **macro):
        self.fxs.append((t, name, tuple(pos), yaw, pitch, macro))
        arg = ' {' + ','.join(f'{k}:{v if isinstance(v, (int, float)) else chr(34) + str(v) + chr(34)}' for k, v in macro.items()) + '}' if macro else ''
        self.at(t, f'execute positioned {xyz(pos)} rotated {num(yaw)} {num(pitch)} run function {NS}/fx/{name}{arg}')

    # ---- the files ---------------------------------------------------------------------------------------------------
    def write(self, w):
        """w(path below rlk:story, *lines)"""
        n, N, tr = f'{self.name}', self.len, self.track.lay()
        self.early()
        PF.LENS[f'st_{n}'] = tuple(self._lens) or ((0, None),)
        stack = PF.Stack(f'st_{n}')
        for t0, t1, layer, name in self._post:
            stack.put(t0, t1, layer, name)
        for t, ls in stack.lines(PL).items():
            if t < N:
                self.at(t, *ls)
        if self.covers and self.covers[0][0] == 0:            # under the first black of a connection every effect is tried out once and taken off by its name, the lenses too (view/post/warm_scenes_off)
            self.at(8, *[x for x in stack.standing(8, PL) if ' rlk:lens_' in x])
        if self._home:
            self.at(N - 5, f'execute at {STAGE} run ' + L.cam('still', s=int(self._home == 'back')))
            self.at(N - 1, f'execute at {STAGE} run ' + L.cam('ready'))
        glides = self._at_once()
        first = self.k.pop(0, [])
        self._start(w, n, first)
        fight = [f'execute unless score #mbLive mb matches 1 run return run function {NS}/stop'] if n in api.IN_FIGHT else []           # (the fight was folded up)
        skips = [f'execute if score {CLK} matches 1..{(self.skip or N) - api.SKIP_LAST} if function rlk:view/skip/tick run return run '
                 f'function {NS}/{n}/{"land" if self.skip else "skipgo"}'] if self.skip or n == 'a' else []
        w(f'{n}/tick', *fight, f'execute if score {CLK} matches {N}.. run return run function {NS}/{n}/fin', *skips,
          'scoreboard players set @a[tag=player] hudHold 2', f'function {NS}/{n}/k', *self._ticks(), f'function {NS}/{n}/lock')
        w(f'{n}/k', *self._tree(w, 'k', self.k))
        w(f'{n}/lock', f'execute as {HELD} unless score @s dead matches 1 run function rlk:mboss/cam/av', *self._ask(),
          f'execute if entity @e[type=minecraft:marker,tag=rlk_cine_root,limit=1] run function {NS}/actor',
          f'execute if score #mbCamN mb matches 1 run function {NS}/{n}/recam', f'function {NS}/{n}/cam')
        cam, rows = tr.lines(), []
        for t, ls in self.late.items():
            if t >= 0:
                cam[t] = ls + cam.get(t, [])
        for c, a, b, ls in tr.rails(CLK):                     # the way of a lens: eight ticks a file (every line of it is looked at in every tick), then what goes with every placement
            for i in range(0, b - a + 1, 8):
                j = min(i + 7, b - a)
                w(f'{n}/rail/{a + i}', *ls[i:j + 1], *ls[b - a + 1:])
                rows.append((a + i, a + j, f'as {L.cam_sel(c)} run function {NS}/{n}/rail/{a + i}'))
        w(f'{n}/cam', *self._fork(w, 'rail', rows, ''), *self._tree(w, 'c', cam))
        w(f'{n}/recam', '# a camera was made anew: the lines of the last ticks once more', 'scoreboard players set #mbCamN mb 0', f'scoreboard players remove {CLK} 2',
          *[x for _ in range(2) for x in (f'function {NS}/{n}/cam', f'scoreboard players add {CLK} 1')],
          *[f'execute if score #mbCamId mb matches {i} run {L.cam_dur(i, FLOW_DUR)}' for i in (1, 2)])
        self._end(w, n)
        if self.skip:
            self._land(w, n, stack, self.skip, glides)

    def early(self):
        for a in (self.hr, self.rd):
            a.early()

    def _ticks(self):
        return [x for a in (self.hr, self.rd) if a.ways for x in a.ticks()]

    @staticmethod
    def _ask():
        """the request for the camera: every tick (mboss/main takes it back in every tick of a fight)"""
        return ['scoreboard players set #stCam mb 1', *L.cam_req()]

    def _at_once(self):
        """A part goes to a new place over a tick (teleport_duration) and into the first pose of a clip over some: right while a body walks and a clip follows a clip, wrong under a cut.
        The place: when the next step of a body is a jump, its parts are told before it; best in the tick a clip begins (every part gets a key there), else by story/glide, which leaves
        the movement alone. The pose: at once in the tick itself. -> the tick -> do 홍련's parts glide by then"""
        cuts, told = {s.t for s in self.track.shots}, []
        for a in (self.hr, self.rd):
            if not a.ways:
                continue
            shown, plays, nbt = {t for t, on in a.seen if on}, sorted({t for t, _c in a.clips}), {}
            want = {self.len: 1} if a.state(self.len - 1)[0] and self.name in 'bdecfj' else {}              # tick: the step into it glides (at the end: for whoever moves her next)
            for t in range(self.len):                         # (a step is sent a tick ahead, a jump in its own tick: Body.sent)
                if t and a.state(t)[0] and a.state(t - 1)[0] and not a.glides(t) and (a.step(t)[0] > 1e-3 or a.step(t)[1] > .1):
                    want[t] = 0
                elif a.state(t)[0] and a.sent(t) != a.where(t):
                    want[t] = 1
            if self.name in CUT_IN and 0 in shown:
                want[0] = 0
            glide, last = 1, min(shown)
            for t, g in sorted(want.items()):
                if g != glide:
                    at = max((p for p in plays if last <= p < t), default=None)
                    if at is None and a is self.hr:
                        self.own(t - 1, f'execute as @e[type=minecraft:item_display,tag=rlk_hr_part,tag=!rlk_hr_shadow] run function {NS}/glide {{d:{g}}}',
                                 f'data merge entity {SHADE} {{teleport_duration:{g}}}')
                    else:
                        nbt.setdefault(t - 1 if at is None else at, []).append(f'teleport_duration:{g}')
                    glide = g
                    if a is self.hr:
                        told.append((t - 1 if at is None else at, g))
                last = t
            for t in plays:
                if t in cuts or t in shown or want.get(t) == 0:
                    nbt.setdefault(t, []).insert(0, 'interpolation_duration:0')
            for t, x in nbt.items():
                self.own(t, a.parts(','.join(x)))
        return lambda t: ([1] + [g for at, g in told if at < t])[-1]

    def _ground(self):
        """a point in every chunk in which something of the scene stands (figures, cameras, effects), the player's place first; not a chunk more than 5 from it (a light far away): with the
        game's smallest simulation distance it is never awake, and the scene would wait for it in the black"""
        points = [self.av.where(0)[0], *[p for _t, _n, p, *_ in self.fxs]]
        for t in range(0, self.len, 2):
            points += [a.where(t)[0] for a in (self.av, self.hr, self.rd) if a.state(t)[0]]
        for s in self.track.shots:
            points += [tuple(map(float, self.track.onto(s, t).split()[:3])) for t in range(s.t, s.end, 4) if s.way]
        chunks = {}
        for x, _y, z in points:
            chunks.setdefault((math.floor(x) >> 4, math.floor(z) >> 4), f'{math.floor(x)} 201 {math.floor(z)}')
        u, v = next(iter(chunks))
        return [p for (x, z), p in chunks.items() if max(abs(x - u), abs(z - v)) <= 5]

    def _start(self, w, n, first):
        ((x, y, z), yaw), here, *ground = self.av.where(0), *self._ground()
        far, wait = f'run return run function {NS}/{n}/far', 'scoreboard players set #stT st -1'
        w(f'{n}/start', f'# scene {n}, tick 0 (story/run): the stage, the player there, both cameras, the lines of this tick, the lock',
          *([f'execute unless score #mbLive mb matches 1 run return run function {NS}/stop',
             f'execute if score #mbPause mb matches 1 {far}'] if n in api.IN_FIGHT else []),
          f'execute unless loaded {here} {far}', *[f'execute unless score #stW {OBJ} matches 200.. unless loaded {p} {far}' for p in ground],
          *([f'# (to a landing from far away: a second more, the client gets the ground as well)', f'execute if score #stLand {OBJ} matches 1 if score #stW {OBJ} matches 1..119 {far}'] if self.skip else []),
          *([f'execute unless score #stPre {OBJ} matches 3.. run return run function {NS}/{n}/pre'] if n in CUT_IN else [f'function {NS}/cast_off']),
          f'function {NS}/fx/clear', 'function rlk:view/talk/off', f'execute as {HELD} run function rlk:view/post/clear',
          'kill @e[type=minecraft:marker,tag=rlk_st_stage]', 'kill @e[type=minecraft:marker,tag=rlk_st_help]',
          f'execute if score #stW {OBJ} matches 1.. run function rlk:boss/scarlet/fx/hud/ovl {{g:"black",in:0,hold:8,out:8}}',
          *[f'scoreboard players set {k} {OBJ} 0' for k in ('#stW', '#stPre', '#stH', '#stAv')], *self._there(),
          L.cam('kill'), *self.track.spawn(HELP, HELP_SUMMON), *self.track.exact(self.track.shots[0], 0), L.cam_resend(44), 'scoreboard players set #mbCamN mb 0',
          'scoreboard players set @a[tag=player] hudHold 2', 'title @a[tag=player] actionbar ""',
          *([self.av.parts('view_range:2f')] if n in CUT_IN else []), *first, *self._ticks(), f'function {NS}/{n}/lock',
          *([f'execute if score #stLand {OBJ} matches 1 run function {NS}/{n}/land'] if self.skip else []))
        w(f'{n}/far', '# its ground is not read yet (or the fight rests: joined again): the player waits in the black, at the stage as soon as that is there, so that the rest is read round him',
          'scoreboard players set #stT st -1', 'scoreboard players set @a[tag=player] hudHold 2', f'scoreboard players add #stW {OBJ} 1',
          f'execute if score #stW {OBJ} matches 51 run scoreboard players set #stW {OBJ} 1',
          f'execute if score #stW {OBJ} matches 1 run function rlk:flow/fc_set {{x:{x},y:{y},z:{z}}}',
          f'execute if score #stW {OBJ} matches 1 run function rlk:boss/scarlet/fx/hud/ovl {{g:"black",in:0,hold:200,out:10}}',
          f'execute if score #stW {OBJ} matches ..100 if loaded {here} run function {NS}/{n}/there')
        w(f'{n}/there', '# once, as soon as the ground under the stage is read (from far): the player goes there, and whoever is left of the scene before this one goes with the ground he stood on',
          f'scoreboard players set #stW {OBJ} 100', 'kill @e[type=minecraft:marker,tag=rlk_st_stage]', *([] if n in CUT_IN else [f'function {NS}/cast_off']), f'function {NS}/fx/clear',
          *self._there(), L.cam('kill'))
        if n in CUT_IN:
            clip = self.av.clips[0][1]
            w(f'{n}/pre', '# the three ticks before the picture is cut from play to this scene: its figure stands there unseen in its first pose (a display needs a tick until it is drawn)',
              wait, f'scoreboard players add #stPre {OBJ} 1', f'execute if score #stPre {OBJ} matches 1 run function {NS}/{n}/ready', *[f'execute if score #stPre {OBJ} matches 1 {x[8:]}' for x in self.rd.again()],
              f'execute if score #stPre {OBJ} matches 3 run function {NS}/take', *[f'execute if score #stPre {OBJ} matches 3 run {x}' for x in self.late.get(-1, [])])
            w(f'{n}/ready', '# (char/cine/place hides the avatar: not yet)', 'tag @e[type=minecraft:item_display,tag=rlk_pm] add rlk_cine_hid',
              'kill @e[type=minecraft:marker,tag=rlk_st_stage]', *self.av._new((x, y, z), yaw), 'tag @e[tag=rlk_cine_hid] remove rlk_cine_hid',
              'effect clear @e[tag=rlk_av,limit=1] minecraft:invisibility', self.av.parts('teleport_duration:0,view_range:0f'),
              f'function rlk:char/cine/play {{clip:"{clip}"}}', 'scoreboard players set #cavT cine 0', f'execute as {PL} run function rlk:char/cine/c/{clip}/run')
            if self.new_hr: w(f'{n}/new_hr', '# nobody walks along: 홍련 anew', *self.new_hr)

    def _there(self):
        """the stage, and the player on it: also the place the camera gives him back to if his avatar is lost"""
        (x, y, z), yaw = self.av.where(0)
        return [*Avatar._stage((x, y, z), yaw), f'execute as {PL} at {STAGE} rotated as {STAGE} run tp @s ~ ~ ~ ~ 0', f'execute as {PL} run function rlk:view/sync',
                f'execute if data storage rlk:mboss camret run data modify storage rlk:mboss camret set value {{x:{num(x)}d,y:{num(y)}d,z:{num(z)}d}}']

    def _end(self, w, n):
        if n == 'a':                                          # on to scene b, under the black it ends in
            w('a/fin', f'function {NS}/go {{s:"b"}}')
            w('a/skipgo', '# skipped: the last part of scene b', 'function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:400,out:0}',
              'function rlk:view/skip/off', 'function rlk:view/talk/off', f'function {NS}/quiet', f'scoreboard players set #stLand {OBJ} 1', f'function {NS}/go {{s:"b"}}')
            return
        w(f'{n}/fin', '# the first tick without the lock: the requests end, the lines of rlk:tick after this one give the picture back to the player as it stands',
          *(self.rd.ticks(last=True) if self.rd.boss else []),                                   # (the fight's module has had its turn in this tick already)
          f'scoreboard players set #stOn {OBJ} 0', f'scoreboard players set #stH {OBJ} 0', 'scoreboard players set #stCam mb 0', 'scoreboard players set #mbCam mb 0',
          f'kill {STAGE}', 'scoreboard players set @a[tag=player] hudHold 0', f'function {NS}/fx/clear',
          *([] if self._home else [f'execute as {HELD} run function rlk:mboss/cam/release']),
          f'execute unless entity {HELD} run function {NS}/free',
          *(['scoreboard players set #mbT mb 19'] if n == 'e' else []),                        # she stands in her stance already: her entrance (20 ticks) is over
          *([f'function {NS}/cast_off'] if n in api.TO_BLACK else []),                           # (it ends in the black, and what comes next is far away)
          f'function rlk:flow/op/done_{n}')

    def _land(self, w, n, stack, t, glides):
        """everything as it stands in tick t - 1; the tick after it runs the lines of tick t (every figure begins a clip there)"""
        ls = [f'# where a skip lands: tick {t}', f'scoreboard players set #stLand {OBJ} 0', f'scoreboard players set {CLK} {t - 1}',
              'function rlk:view/skip/off', 'function rlk:view/talk/off', f'function {NS}/quiet', f'function {NS}/fx/clear',
              f'execute as {PL} run function rlk:view/post/clear', 'function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:6,out:8}']
        if self.name in api.IN_FIGHT:
            ls.append('function rlk:boss/raiden/fx/clear')    # the vortices, bolts and blades a scene borrows from the fight
        for a in (self.av, self.hr, self.rd):
            if not a.ways:
                continue
            if not a.state(t)[0]:
                ls += a._gone() if a.seen else []             # gone by now, but it may still stand in the tick the skip began in
                continue
            _seen, pos, yaw, clip, k = a.state(t)
            assert k == 0, f'{n}: {a.who} must begin a clip in tick {t}, where a skip lands ({clip} is at its tick {k})'
            if a is self.av:
                ls += [*a._new(pos, yaw), a.parts('teleport_duration:0')]
            elif a is self.rd and a.boss:
                ls += a.landed(t, pos, yaw)
            else:
                ls += [*a._body(pos, yaw), *([a.parts('teleport_duration:0')] if a is self.hr and not glides(t) else [])]
        w(f'{n}/land', *ls, *stack.standing(t, PL), L.cam('kill'), *self.track.land(t, HELP, HELP_SUMMON), *self._ask(), *self.landing)

    def _fork(self, w, kind, rows, leave='return run '):
        """rows: [(first tick, last tick, what to run)]: at most eight ways at every fork"""
        def when(a, b):
            return f'execute if score {CLK} matches {a if a == b else f"{a}..{b}"} '
        if len(rows) <= 8:
            return [when(a, b) + x for a, b, x in rows]
        n, out = math.ceil(len(rows) / 8), []
        for g in (rows[i:i + n] for i in range(0, len(rows), n)):
            name = f'{self.name}/{kind}b/{g[0][0]}_{g[-1][1]}'
            w(name, *self._fork(w, kind, g))
            out.append(when(g[0][0], g[-1][1]) + f'run {leave}function {NS}/{name}')
        return out

    def _tree(self, w, kind, by_tick):
        """one leaf per tick"""
        for t, ls in by_tick.items():
            w(f'{self.name}/{kind}/{t}', *ls)
        return self._fork(w, kind, [(t, t, f'run return run function {NS}/{self.name}/{kind}/{t}') for t in sorted(by_tick)]) or ['# (nothing)']


def shared(w):
    """the functions every scene uses"""
    w('go', '# macro {s:"<scene>"}: that scene from its first tick, from the next story/tick on',
      '$data modify storage rlk:story sc set value {s:"$(s)"}', f'scoreboard players set {CLK} -1',
      *[f'scoreboard players set {k} {OBJ} 0' for k in ('#stH', '#stW', '#stPre')], f'scoreboard players set #stOn {OBJ} 1',
      '# some lines are the player\'s own: over them stands the name', f'execute as {PL} at @s run function rlk:view/talk/name/get')
    w('tick', '# from rlk:tick, after mboss/main and before mboss/cam/hold, while #stOn st is 1',
      f'execute unless entity @a[tag=player,scores={{dead=0}},limit=1] run return run function {NS}/away',
      f'execute if entity {HELD} run scoreboard players set #stH {OBJ} 1',
      '# back again (away), or held and not any more (joined again, /reload): from the start of the scene. Not in developer mode (the player is the body)',
      f'execute if score #stH {OBJ} matches 2 run scoreboard players set {CLK} -1',
      f'execute if score #stH {OBJ} matches 1 unless entity {HELD} unless entity @a[tag=player,tag=rlk_body] run scoreboard players set {CLK} -1',
      '# the game puts on music of its own at any time: a scene has only its own sounds', 'stopsound @a[tag=player] music',
      f'scoreboard players add {CLK} 1', f'function {NS}/run with storage rlk:story sc', f'function {NS}/fx/tick')
    w('run', f'$execute if score {CLK} matches 0 run return run function {NS}/$(s)/start', f'$function {NS}/$(s)/tick')
    w('away', '# nobody is here, or the player is dead: everything of the scene goes, once; it begins again when he is back',
      f'execute if score #stH {OBJ} matches 2 run return 0', f'function {NS}/stop', f'scoreboard players set #stOn {OBJ} 1', f'scoreboard players set #stH {OBJ} 2')
    w('actor', "# the player's figure: the tick of its clip = the scene's clock from the tick the clip began in",
      f'scoreboard players operation #cavT cine = {CLK}', f'scoreboard players operation #cavT cine -= #stAv {OBJ}', f'execute as {PL} run function rlk:char/cine/tick')
    w('glide', "# macro {d:0|1} (@s = a part of 홍련's rig, in the middle of a clip): from now on it jumps | glides after her body. Whatever is written into a display makes",
      '# the game repeat its last movement from the start. So it gets the ticks that are left of it as its length, and another shadow strength (it casts none):',
      '# with that the game goes on from the pose it draws now.',
      f'execute store result score #stR {OBJ} run data get entity @s PortalCooldown', f'scoreboard players operation #stR {OBJ} -= {HR_SEL} hrRigT',
      f'execute unless score #stR {OBJ} matches 1..59 run scoreboard players set #stR {OBJ} 1',
      f'execute store result entity @s interpolation_duration int 1 run scoreboard players get #stR {OBJ}',
      '$execute if data entity @s {shadow_strength:1.0f} run return run data merge entity @s {teleport_duration:$(d),shadow_strength:0.98f}',
      '$data merge entity @s {teleport_duration:$(d),shadow_strength:1.0f}')
    w('take', '# before a scene cut out of play: the companion goes on as its 홍련, her rig with her. Without her nobody of the kind is left standing (the scene makes her)',
      'kill @e[type=minecraft:marker,tag=rlk_st_hr]', f'execute if entity {CP} run tag {CP} add rlk_st_hr', 'tag @e[type=minecraft:marker,tag=rlk_cp] remove rlk_cp',
      'tag @e[type=minecraft:marker,tag=rlk_st_hr] remove rlk_hr_part',
      '# but the one who fights beside the player goes with the bars, one tick later (boss/raiden/end/scene): nothing leaves the picture before the cut',
      f'execute unless entity {HR_SEL} unless entity @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run kill @e[type=minecraft:item_display,tag=rlk_hr_part]')
    w('cast_off', '# whoever a scene or the way left standing: 홍련 (also the one who walks along), 라이덴 of scene a, the figure of the player',
      'function rlk:boss/scarlet/rig/kill', 'kill @e[type=minecraft:marker,tag=rlk_cp]', 'kill @e[type=minecraft:marker,tag=rlk_st_hr]',
      f'execute if entity {RD_SEL} run function rlk:boss/raiden/rig/kill', 'kill @e[type=minecraft:marker,tag=rlk_st_rd]', 'function rlk:char/cine/stop')
    w('free', '# nobody is held any more (developer mode, a scene without a way home), so nobody takes these away: the cameras, the mark of the way home, the figure of the player',
      L.cam('kill'), 'kill @e[type=minecraft:marker,tag=rlk_mb_camp]', 'function rlk:char/cine/stop')
    w('quiet', '# the sounds and the music of a scene', 'stopsound @a[tag=player] hostile', 'stopsound @a[tag=player] record')
    w('stop', '# the scene is over at once, from anywhere, any number of times (/reload, rlk:reset, uninstall, a second player, developer mode, the start of another scene)',
      *[f'scoreboard players set {k} {OBJ} 0' for k in ('#stOn', '#stLand', '#stW', '#stPre', '#stH')], 'scoreboard players set #stCam mb 0', 'scoreboard players set #mbCam mb 0',
      'execute as @a[tag=rlk_mb_camh] run function rlk:mboss/cam/release', f'function {NS}/free', 'scoreboard players set #mbCamN mb 0', f'function {NS}/cast_off', f'function {NS}/fx/clear',
      f'function {NS}/quiet', 'function rlk:view/skip/off', 'function rlk:boss/scarlet/fx/hud/clear',
      'scoreboard players set @a[tag=player] hudHold 0', 'kill @e[type=minecraft:marker,tag=rlk_st_stage]', 'kill @e[type=minecraft:marker,tag=rlk_st_help]')
