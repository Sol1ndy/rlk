"""Sequences of 홍련 (Scarlet) on the new combat: CS0 `intro` (+ the skip), CS1 `cs1` (+ the skip), the lead-ins `lead60` /
`lead5` / `lead_re {g}`, the repel counter `repel {at}` and the `ending` with its tail (tools/dev/plan/combat/hr_design.md
§3, §8; owner lane H2). scarlet/ pack: the reward coda `event` (화무십일홍 / 월하대작) is cut (hr_split.md: the flow's clear
screen takes its place): the ending holds its last frame, goes black and hands the player back (api.END_TAIL). The camera tables live here too (tools/mboss_scarlet/cam.py builds their lines).

CONTRACT = 2 below is the marker tools/build_mboss_scarlet.py looks for (api.SEQ_CONTRACT): this file implements api.SEQS.

Contract (api.Service): SERVICES = one api.Service per api.SEQS name; build(W) writes only under seq/ (W =
api.Writer('S2b', api.OWN['S2b'])): the entry points seq/<name>/{start,tick,cancel} (+ seq/<name>/skip of api.SEQ_EXTRA) and
their internal files: k/<t> | k/<a>_<b> (the lines of a tick or of a run of equal ticks), kb/<a>_<b> (dispatch), m/<key> (body
moves, the stage, turns), and for a locked sequence lock / unlock / fin / cam (+ c/, cb/: the camera lines); seq/lib/ shared. The core sets #sq hr 0 and calls start
(@s = the body, at it), then adds 1 to #sq and calls tick every tick; rig/tick runs after the module logic, so her clip
shows tick e when #sq = e. A sequence sets #sqdone hr 1 at its length (api.SEQ_LEN). cancel has no executor, is idempotent
and removes only what the sequence made.

Division of work (unchanged): the core owns invulnerability, cine, the bars, the gauge, floors, the phase switch, the HP
steps, the kill, the death finish and the skip input; a sequence signals it through #sq_sig hr = api.SIG in the beat's tick
(repel hp1 / hp2 / hp3 at api.COUNTER_EV, lead5 / lead_re refill) and never calls core functions. A sequence owns its
clips, rig looks / anchors / her yaw, the kit's effects, props, sounds, lines, overlays, the look requests, the music line
of its music event, the title, her body moves, and (new) the stage, the camera and the lock request, the actor calls.

The lock (hr_design §3.0, the framework's FN-cam): a locked sequence calls its seq/<name>/lock every tick of its lock span:
the request `#mbCam mb 1` (api.cam_req), the actor's clock and tick (api.actor*, '' until lane H3's manifest exists), the
camera lines of the tick. The framework holds the player in spectator mode on the live camera stand and releases them the
tick the request stops. If the player was released while the sequence held them (#sq_h hr 1 = this run has seen the hold; a
pause: death, a menu; /reload; a relog; a killed stand), or the hold never came by tick 3, `lock` calls
`unlock`: #sq_cx hr 1 = no lock for the rest of this run (the stands and the actor go, the avatar shows, the sequence plays
on unlocked with its timing and its signals, as the 11-06 cutscenes did). The core ends a paused / reloaded sequence itself
(§3.6): `cancel` (the request taken back, the stands, the stage, the actor, the kit's line / overlay and the HUD hold gone
in that tick) + its own end state. The lethal repel hands its actor to the ending (#sq_keep hr; lane H3's clips meet).

The stage (rlk_hr_stage, a marker made at tick 0): origin = the avatar's feet on the floor, forward = the bearing avatar
-> her, unless ST(0, 0, FMAX) fails mboss/mv/ok, then avatar -> the arena centre (nearer than 0.6 b to her: the avatar's
own facing first). CS0's stage is fixed (api.CS0_P0, toward her seat) and the avatar is moved there at its tick 0, the one
avatar teleport. ST(r, u, f): r to the actor's right, u up, f forward. The ending adds ST2 (rlk_hr_stage2) from her
landing mark on. Every staged point of hers is checked with seq/lib/ok (the arena floor inside the barrier ring with free
feet and head; mv/ok's safe disc would refuse a contact point next to a player who stands near the wall) or mv/ok itself
where the design names it (the stage's forward, her CS1 mark, the ending's landing mark).

World entities a sequence makes: the stage markers, a one-tick helper marker, the kit prop cards (petals: rlk_hr_sqp), the
cameras and their texts (the framework's, mboss/cam/spawn_at), all tagged rlk_room
rlk_mb_aux.

Round V (lane VC, tools/dev/plan/combat/v_brief.md §3 "VC"; the facts in review/v/client_facts.md and vc_progress.md):
- the camera: empty item_displays seen from 4 blocks behind (F5), keyframes the client interpolates, every rotation on the
  360 / 256 grid, cuts between settled cameras (cam.py);
- her lines are the kit's fx/hud/line {id} (the block with her name: tools/build_dialogue.py), in a locked sequence as in the
  fight (say()); a line without a text (api.LINES) draws nothing; the camera's own texts carry only the skip prompt, and while
  that has no text the sequences never touch them;
- the skip is the jump key held SKIP_HOLD ticks (seq/<name>/skipin; Shift ends a spectate inside the game and stays
  free), its prompt (api.SKIP_TEXT, none while empty) the camera's hint text; the core's own Shift input (core/skip) rests
  while #skip hr is -1;
- an instant move of her body is followed by RIG_NOW: the rig's follow runs in the tick's stale execution position, so
  without it her model stays where the body was until the body moves again (the 11-11 test: the CS0 skip showed an empty
  mark and she popped in when the fight began).
"""
import json
import math

from . import api
from . import blade as BL
from . import cam as C
from . import intro_set as IS

CONTRACT = 2

L, K = api.L, api.K
OBJ, NS = api.OBJ, api.NS
CY = api.CY
SEQ = f'{NS}seq'
BODY = '@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]'            # the framework body (mboss/body)
PLB = '@e[tag=rlk_body,limit=1]'                                     # the player's body (the avatar; the player in developer mode)
PL = '@a[tag=player,limit=1]'
STAGE_T = api.TAGS['stage']
STAGE2_T = STAGE_T + '2'
STAGE = f'@e[type=minecraft:marker,tag={STAGE_T},limit=1]'
STAGE2 = f'@e[type=minecraft:marker,tag={STAGE2_T},limit=1]'
ANCHOR = f'@e[type=minecraft:marker,tag={api.TAGS["anchor"]},limit=1]'
ARENA = '@e[tag=rlk_mb_arena,limit=1]'
PROP_T = 'rlk_hr_sqp'                                                # the kit prop cards a sequence makes (the petals)
HELP_T = 'rlk_hr_sqh'                                                # a one-tick helper marker (killed in the same function)
HELP = f'@e[type=minecraft:marker,tag={HELP_T},limit=1]'
OK = 'function rlk:mboss/mv/ok'                                      # the safe disc (22.5 b) with free feet and head
OKW = f'function {SEQ}/lib/ok'                                       # the arena floor inside the barrier ring, free feet and head
OKW_R = 26.5
LIFT = f'function {SEQ}/lib/lift'                                    # a low camera eye out of the field's plants (cam.Track lift)
PLANTS = ('minecraft:short_dry_grass', 'minecraft:tall_dry_grass', 'minecraft:crimson_roots')
# (the reeds, minecraft:pink_petals, are not among them: they are no block of a full cell's height and the resource pack's terrain
# shader leaves out those right before the lens)
# the reeds where she and her hat come down in the repel are stubs while it plays (the hat lay inside a plant), and stand again after it
ROOTS_AT = ((-1.25, 3.55), (0.0, 3.0), (0.0, 4.0))      # ST(r, f), 3 x 3 blocks each: the hat's place, her back, her way on
# ... and in the ending: where she crouches and slips in low, the actor's slide under her cut, his low landing
ROOTS_END = ((0.0, 4.6), (0.0, 1.6), (0.0, -1.5))
LIFT_TO, LIFT_AHEAD = 1.15, 0.9
OVER = f'function {SEQ}/lib/over'                                    # a clamped stage eye off the actor (cam.Track over)
OVER_R, OVER_TO = 1.0, 2.5                                           # nearer than OVER_R to the stage origin -> OVER_TO over the floor
CAMIN = f'function {SEQ}/lib/camin'                                  # a camera ENTITY of a clamped track (cam.Track inside)
CAMIN_MIN = 0.3                                                      # ... at least this far over the floor
DIST = 'function rlk:mboss/mv/dist'                                  # -> #mbDist mb (tenths, horizontal, @s -> the player's body)
HOLD_TAG = L.CAM_HOLD_TAG
CAM = {1: L.cam_sel(1), 2: L.cam_sel(2)}
# her model after an instant move of the body (tp): the rig's parts are put at the body NOW (rig/follow_now resets the
# follow's cache; rig/tick's own follow later in the tick runs in the stale execution position of the hook)
RIG_NOW = f'execute at @s rotated as @s rotated ~ 0 run {api.rig("follow_now")}'
SKIP_FP, SKIP_STEP_FP, SKIP_DONE_FP, SKIP_NOW_FP = '#sq_sk', '#sq_sks', '#sq_skd', '#sq_skn'   # the skip input (skipin)
SKIP_COLS = ('#A8A8B0', '#BEBEC5', '#D3D3D9', '#E9E9EC', '#FFFFFF')   # the prompt brightening in api.SKIP_STEPS steps
CX_FP = '#sq_cx'                                                     # 1: this run of a locked sequence lost its lock
HELD_FP = '#sq_h'                                                    # 1: this run of a locked sequence has seen the player held
GRANT_BY = 3                                                         # a run never held by this tick gives the lock up
KEEP_FP = '#sq_keep'                                                 # 1: the repel's actor is handed to the ending (the lethal kick)
ACTOR_ROOT = '@e[type=minecraft:marker,tag=rlk_cine_root,limit=1]'    # lane H3's actor (its manifest's tags.root)
RIG_T = f'{api.RIG_OBJ_PREFIX}T'                                     # the rig's clip tick (S2a's objective, tools/scarlet_rig_api.md)
A, B = 1, 2                                                          # camera A = rlk_mb_cam1, B = rlk_mb_cam2
ST, ST2, HR, WP, ENT = C.ST, C.ST2, C.HR, C.W, C.ENT
MOON = WP(*api.MOON_POS)
# lock spans [t0, t1) on the sequence clock (hr_design §3.0): the request runs on t0 .. t1 - 1; the ending's black
# (api.END_BLACK at H + END_TAIL['black']) is opaque before its hand-back at H + END_TAIL['release'] (HF-B, HB-05)
LOCK = {'intro': (0, api.SEQ_LEN['intro']), 'cs1': (0, api.SEQ_LEN['cs1']), 'repel': (0, api.SEQ_LEN['repel']),
        'ending': (0, api.SEQ_LEN['ending'] + api.END_TAIL['release'])}
TRACKS = {}                                                          # name -> cam.Track (filled by the builders; tests read it)
SETS = {}                                                            # name -> intro_set.Set (the cards and the light of a scene)
STAGED = {}                                                          # name -> [(tick, 'ST' | 'ST2', f, note)]: her marks on the axis


def num(v):
    return L.num(v, 3)


def tags(*extra):
    return '[' + ','.join(f'"{t}"' for t in ('rlk_room', 'rlk_mb_aux') + extra) + ']'


def sq(t):
    return f'execute if score #sq {OBJ} matches {t}'


def ev(clip, e, d=0):
    """The played tick of a clip event (+ an offset for a tick that is not a contract event)."""
    return api.ev(clip, e) + d


def sset(k, v):
    return f'scoreboard players set {k} {OBJ} {v}'


class Seq:
    """One sequence's timeline: tick -> lines (tick 0 = start, after its own head lines)."""

    def __init__(self, name):
        self.name, self.t = name, {}

    def at(self, t, *cmds):
        assert isinstance(t, int) and t >= 0, (self.name, t)
        for c in cmds:
            if isinstance(c, (list, tuple)):
                self.at(t, *c)
            elif c:
                self.t.setdefault(t, []).append(c)
        return self

    def fx(self, t, anchor, cmd):
        """A kit line at a rig anchor of the shown clip tick (rig/anchor/<a> moves the one rlk_hr_anchor marker)."""
        if cmd:
            self.at(t, api.rig(f'anchor/{anchor}'), f'execute at {ANCHOR} run {cmd}')
        return self

    def me(self, t, cmd, y=1.1):
        """A line at her (chest height), rotated as her."""
        if cmd:
            self.at(t, f'execute positioned ~ ~{num(y)} ~ rotated as @s rotated ~ 0 run {cmd}')
        return self

    def st(self, t, pt, cmd, frame=None):
        """A line at a stage point ST(r, u, f) (or ST2), rotated as the stage."""
        if cmd:
            self.at(t, f'execute {at_pt(pt)} run {cmd}')
        return self


def actor_cut(s, uid, clip, t0, t1, eye):
    """The light of a cut of the player's stand-in, on the way t0 .. t1 of its own blade (blade.scene_trail; eye = the shot's lens, ST)."""
    if api.actor_ready():
        BL.scene_trail(s.at, uid, BL.Held(clip), t0, t1, BL.COL['P'], at_pt(ST(0, 0, 0)) + ' rotated ~ 0', (-eye[1], eye[2], eye[3]))


class HerBlade(BL.Held):
    """The sword in her own hand on a scene's clock, in the same frame (tools/dev/sim/hr/cine/her_tracks.json)."""

    def __init__(self, clip):
        tick = json.loads((api._TOOLS / 'dev/sim/hr/cine/her_tracks.json').read_text(encoding='utf-8'))['clips'][clip]
        side = lambda p: p and (-p[0], p[1], p[2])                                                              # noqa: E731
        self.hilt = [side(p) for p in tick['hilt']]
        self.way = [p and BL.unit(BL.sub(side(p), h)) for p, h in zip(tick['tip'], self.hilt)]
        self.lo, self.hi = BL.blade_span()

    def known(self, t):
        return super().known(t) and bool(self.hilt[t])


def her_cut(s, uid, clip, t0, t1, eye):
    """The light of a cut of hers in a scene, on the way t0 .. t1 of her blade by her tracks: magenta, as her cuts in the fight."""
    BL.scene_trail(s.at, uid, HerBlade(clip), t0, t1, BL.COL['purple'], at_pt(ST(0, 0, 0)) + ' rotated ~ 0', (-eye[1], eye[2], eye[3]))


def at_pt(pt):
    """The execute chain of a point: ST / ST2 at the stage marker (its yaw, pitch 0), HR at her body, W absolute."""
    if pt[0] == 'W':
        return f'positioned {C._xyz(pt)}'
    anchor = {'ST': STAGE, 'ST2': STAGE2, 'HR': BODY}[pt[0]]
    return f'at {anchor}' + (' rotated ~ 0' if pt[0] == 'HR' else '') + f' positioned {C._local(pt)}'


def roots(away, places=ROOTS_AT):
    """The lines that mow the reeds at `places` for a scene / let them stand again (while the stage marker stands)."""
    return [f'execute {floor_pt(f, r)} run function rlk:field/reeds/{"mow" if away else "rise"}' for r, f in places]


def floor_pt(f, r=0.0, frame='ST'):
    """A floor point of the stage axis (r to the side) as an execute chain."""
    return at_pt((frame, float(r), 0.0, float(f)))


# The cutscenes the footage plays without the HUD hold the player's actionbar HUD on every tick (hudHold 2; player/hud/tick
# rests while it is >= 1); every locked sequence does (the spectator has no hotbar to go with it, hr_design §3.0), and each
# blanks the last actionbar once at its start (the hold only stops new sends).
HUD_OFF = ('intro', 'cs1', 'repel', 'ending')
HUD_HOLD = 'scoreboard players set @a[tag=player] hudHold 2'
HUD_BLANK = 'title @a[tag=player] actionbar ""'
HUD_FREE = 'scoreboard players set @a[tag=player] hudHold 0'          # a cancel: the HUD is back at once
NO_LEASH = ('cs1', 'repel')        # fight-state sequences with contact marks next to the avatar: the arena leash rests


# ---- her body on the stage as the sequences move it (the same table as tools/scarlet_cine.mjs ROOTS, which her clips are
# choreographed to; test_seq compares it with her_tracks.json): [t0, t1, from, to, apex, yaw0, yaw1, frame], a row holds its
# end until the next one starts; yaw 0 faces +f, 180 faces the actor. cam.Track leads a segment's points in her frame by it.
def _row(t0, t1, a, b=None, h=0.0, y0=180.0, y1=None, fr='ST'):
    return (t0, t1, tuple(map(float, a)), tuple(map(float, b or a)), float(h), float(y0), float(y0 if y1 is None else y1), fr)


# (round W, lane WC: w_brief §4.5 / §4.6) her marks for the locks and the exchange: 1.3 b beyond the contact (her torso >= 1.2 b
# from the actor's; tools/scarlet_cine.mjs ROOTS, tools/player_motion/cine/clips.mjs)
LOCK_F = 2.25                               # CS1: the lunge to the lock at K1 (f 0.95)
REPEL_F = 1.95                              # the repel: she lands 1.3 b beyond KR (f 0.65), pulled in to 1.1 for the grab (30-36)
REPEL_F0 = 1.4                              # round X: her place at tick 0 (1 b up; was 1.0: the torsos 1.4 b apart at 2-3)
EX_F = 4.75                                 # the ending: her mark at the clash KE5 (the actor at 2.5)
AIR_U = 6.5                                 # the fight in the air (206-306): her root's height, seen in close shots against the sky only
FALL_H = 24                                 # the parting 306-334: her fall from u 5.5 as a parabola (tenths): 0.0245 b/t2, real gravity
# (round Y, lane YC: y_brief "YC" 2; the user: "the two approaching each other to cross blades are too slow, no tension - give it
# speed") the ending's approach E4 on its old clock (the event `run` 150 .. `clash` 190): no run of 38 t at 0.16 b/t any more. The
# standoff 150-174, the coil E4_COIL-180, the burst E4_DASH-E4_STOP (her root 11 -> 4.75 = 1.04 b/t, the actor's 0 -> 2.5: the
# gap closes 8.75 b in 6 ticks), the hard stop, the cut meeting the cut at 190, both still for 2 ticks (the freeze). The same
# numbers are in tools/scarlet_cine.mjs (E4) and tools/player_motion/cine/clips.mjs (E4T); APPROACH is what test_contact checks.
E4_COIL, E4_DASH, E4_STOP = 174, 181, 187
_SF = round(math.dist(api.CS0_P0[::2], api.SEAT_POS[::2]), 2)
HER = {
    'intro': [_row(0, 830, (0, 0, _SF), y0=0), _row(830, 870, (0, 0, _SF), y0=0, y1=180), _row(870, 1052, (0, 0, _SF)),
              _row(1052, 1148, (0, 0, _SF), (0, 0, 13.5)), _row(1222, 1262, (0, 0, 13.5), (0, 0, 6.5), 10), _row(1262, 1440, (0, 0, 6.5))],
    # (84, 180, 220, 276: her mark changes under a cut, CS1_MARKS)
    'cs1': [_row(0, 6, (0, 0, 9)), _row(6, 10, (0, 0, 9), (0, 0, LOCK_F)), _row(34, 50, (0, 0, LOCK_F), (0, 0, 9), 1.2), _row(50, 84, (0, 0, 9)),
            _row(84, 180, (0, 0, 2.8)), _row(180, 220, (0, 0, 9)), _row(220, 276, (0, 0, 6.5)), _row(276, 720, (0, 0, 9))],
    'repel': [_row(0, 6, (0, 1, REPEL_F0), (0, 0, REPEL_F)), _row(30, 36, (0, 0, REPEL_F), (0, 0, 1.1)), _row(56, 64, (0, 0, 1.1), (0, 0, 1.2)),
              _row(78, 101, (0, 0, 1.2), (0, 0, 3)), _row(129, 135, (0, 0, 3), (0, 0, 8)), _row(135, 140, (0, 0, 8), (0, 0, 9))],
    # (round W: the bodies a swordfighter's distance apart in the locks; the exchange on the ground instead of the aerial duel)
    'ending': [_row(0, 12, (0, 0, 4.7)), _row(12, 19, (0, 0, 4.7), (0, 0, 2.9)), _row(24, 32, (0, 0, 2.9), (0, 0, 4.1), 0.4),
               _row(50, 54, (0, 0, 4.1), (0, 0, 3.5)), _row(80, 90, (0, 0, 3.5), (0, 0, 7.2), 0.5), _row(110, 118, (-6.5, 0, -1), y0=0),
               _row(118, 166, (-6.5, 0, -1), (-6.5, 0, 12.2), y0=0), _row(166, 174, (0, 0, 13.3), (0, 0, 11)), _row(E4_DASH, E4_STOP, (0, 0, 11), (0, 0, EX_F)),
               _row(206, 306, (0, AIR_U, EX_F)), _row(306, 334, (0, 5.5, EX_F), (0, 0, 10.5), FALL_H / 10),
               _row(378, 650, (0, 0, 9), fr='ST2'), _row(650, 700, (0, 0, 9), y0=180, y1=360, fr='ST2'),
               _row(700, 882, (0, 0, 9), y0=0, fr='ST2'), _row(882, 910, (2.2, 0, 3), (2.2, 0, 4.9), y0=0, fr='ST2'), _row(1072, 1094, (0, 0, 9), y0=0, y1=180, fr='ST2'),
               _row(1094, 1154, (0, 0, 9), (0, 0, 4.5), fr='ST2'), _row(1154, 1500, (0, 0, 4.5), fr='ST2')],
}


def her_of(name):
    """tick -> (frame, r, u, f, yaw): her body on the stage at a tick of sequence `name` (HER)."""
    rows = HER[name]

    def at(t):
        r = rows[0]
        for x in rows:
            if t >= x[0]:
                r = x
        u = max(0.0, min(1.0, (t - r[0]) / max(1, r[1] - r[0])))
        p = [a + (b - a) * u for a, b in zip(r[2], r[3])]
        p[1] += 4 * r[4] * u * (1 - u)
        return (r[7], p[0], p[1], p[2], r[5] + (r[6] - r[5]) * u)
    return at


# ---- her lines: the kit's typed line (api.LINES; the block with her name at the bottom of the picture, an action bar text: a
# full-screen overlay, a title, covers it, so nothing is ever typed over the black of a skip). fx/hud/clear takes it off at once.
HINT_OFF = L.cam_hint(None) if api.CAM_TEXT else []                 # the skip prompt on the camera's text cleared: only while it can be up


def say(s, t, lid, cond=''):
    """Line `lid` from tick t of timeline s (cond: an execute condition)."""
    kit = line(lid)
    if kit:
        s.at(t, f'execute {cond} run {kit}' if cond else kit)
    return s


def _tree(W, name, kind, ticks, lines_of, head):
    """A dispatch tree over `ticks`: consecutive ticks with the same lines share one leaf (<kind>/<t> or <kind>/<a>_<b>),
    branch files <kind>b/<a>_<b>, at most 8 children a level. Returns the root's lines. kind 'k' (the timeline) / 'c' (the
    camera)."""
    base = f'{SEQ}/{name}'
    runs = []                                   # [t0, t1, lines]
    for t in ticks:
        ls = list(lines_of(t))
        if runs and runs[-1][1] == t - 1 and runs[-1][2] == ls:
            runs[-1][1] = t
        else:
            runs.append([t, t, ls])
    leaves = []
    for t0, t1, ls in runs:
        rel = f'{kind}/{t0}' if t0 == t1 else f'{kind}/{t0}_{t1}'
        when = f'#sq {t0}' if t0 == t1 else f'#sq {t0}..{t1}'
        W.w(f'seq/{name}/{rel}', [f'# {name}: {head} at {when} (@s = the body).', *ls])
        leaves.append((t0, t1, f'{sq(t0 if t0 == t1 else f"{t0}..{t1}")} run return run function {base}/{rel}'))

    def node(ls):
        if len(ls) <= 8:
            return [x[2] for x in ls]
        size = math.ceil(len(ls) / 8)
        out = []
        for i in range(0, len(ls), size):
            g = ls[i:i + size]
            if len(g) == 1:
                out.append(g[0][2])
                continue
            a, b = g[0][0], g[-1][1]
            W.w(f'seq/{name}/{kind}b/{a}_{b}', [f'# {name}: {head}, the ticks {a}..{b}.'] + node(g))
            out.append(f'{sq(f"{a}..{b}")} run return run function {base}/{kind}b/{a}_{b}')
        return out
    return node(leaves)


HELP_SUMMON = f'execute at {STAGE} run summon minecraft:marker ~ ~ ~ {{Tags:{tags(HELP_T)}}}'


KILL_FIGHT_FX = 'kill @e[type=minecraft:item_display,tag=rlk_hr_sw]'   # (round W) a fight blade-path / slash card left standing
# (round Y, lane YC: y_brief "YC" 1) nothing of the fight shows in a locked sequence: the blade's trail cards of the pattern
# that was running go (lane WB's rlk_hr_tr displays; their pattern's clock stops with it), and her rig is in its own looks:
# the ghost form (every part its translucent lilac twin) is taken back if the sequence began while it was on (the hit
# flash - every part glowing for a few ticks - is counted down by rig/tick, which runs in a sequence, and ends under the
# opening mask). The framework's hold does the rest (mboss/cam/veil*: both living bodies shrunk, the
# player's effects and shield out of view).
FIGHT_CLEAN = [KILL_FIGHT_FX, 'kill @e[type=minecraft:item_display,tag=rlk_hr_tr]',
               f'execute if score @s {api.RIG_OBJ_PREFIX}Form matches 1.. run {api.rig("look/form/normal")}',
               f'tag @s remove {api.TAGS["ghost"]}']
# (round W, T3-HAND-1: the hand-backs jumped 50 / 165 px over 4-6 frames as the player's own view settled, unmasked) a short
# black over every hand-back to the fight: in 3, held 5 (the release tick inside it), out 5; it starts HB_PRE ticks before
HB_MASK, HB_PRE = ('black', 3, 5, 5), 5


def stands(tr, first=None):
    """A locked sequence's start (and a skip's landing): the old cameras gone, both made where their first shots put them
    (cam.Track.spawn: a one-tick helper at the stage placed and aimed as the shot, mboss/cam/spawn_at: the rotation on the
    grid in the summon NBT, the entity 4 blocks before the viewpoint). The first frame anyone sees is tick 2 or later: every
    locked sequence opens on a full mask (CS0 black, CS1 and the ending white, the repel gold). `first`: {cam: shot}."""
    return [L.cam('kill'), *FIGHT_CLEAN, *tr.spawn(HELP, HELP_SUMMON, first=first)]


def skip_cams(tr, shot):
    """A skip's cameras (under its black): both made anew on `shot` (new entities: nothing still glides), `shot`'s live at
    once; only while the run still has its lock."""
    out = [*stands(tr, first={A: shot, B: shot}), f'scoreboard players set {L.CAM_ID[0]} {L.CAM_ID[1]} {shot.cam}']
    return gate(f'unless score {CX_FP} {OBJ} matches 1', out)


def skip_files(W, name, tr):
    """seq/<name>/skipin (+ skipgo, skipoff): the skip input of a locked sequence, every tick of it (@s = the body): the jump
    key held api.SKIP_HOLD ticks inside api.SKIP[name]['window'] (Shift ends a spectate inside the game: it is no input
    here); while api.SKIP_TEXT is set, the prompt on the camera's hint text, brightening in api.SKIP_STEPS steps (on the
    action bar when no camera holds the player). The core's own Shift input rests (#skip hr -1: core/skip returns at once);
    its test hook #skp hr (the skip at that tick) is honoured here."""
    base = f'{SEQ}/{name}'
    (lo, hi), to = api.SKIP[name]['window'], api.SKIP[name]['to']
    held = f'entity @a[tag=player,tag={HOLD_TAG}]'
    comp = lambda k: (f'{{text:"",extra:[{{text:"{api.SKIP_TEXT}",color:"{SKIP_COLS[k]}"}},'      # noqa: E731
                      f'{api.skip_hint_c(SKIP_COLS[0])}]}}')
    rows = []
    for k in range(api.SKIP_STEPS + 1 if api.SKIP_TEXT else 0):
        a, b = (0, 0) if k == 0 else ((k - 1) * 5 + 1, k * 5 if k < api.SKIP_STEPS else api.SKIP_HOLD - 1)
        rng = f'{a}..{b}' if a != b else str(a)
        rows += [*gate(f'if score {SKIP_FP} {OBJ} matches {rng} unless score {SKIP_STEP_FP} {OBJ} matches {k}', L.cam_hint(comp(k))),
                 f'execute if score {SKIP_FP} {OBJ} matches {rng} unless {held} run title @a[tag=player] actionbar {comp(k)}',
                 f'execute if score {SKIP_FP} {OBJ} matches {rng} run {sset(SKIP_STEP_FP, k)}']
    if rows:
        rows.append(HUD_HOLD)
    W.w(f'seq/{name}/skipin', [
        f'# The {name} skip input (@s = the body, every tick of the sequence; v_brief VC 5): from {lo} to {hi} the jump key',
        f'# (rlk:in_jump) counts while it is held, a release resets the count; {api.SKIP_HOLD} t held -> the skip (skipgo:',
        f'# seq/{name}/skip, then #sq = {to - 1}: the next tick is {to}).'
        + (f' The prompt brightens in {api.SKIP_STEPS} steps of 5 t.' if rows else ' Nothing on the screen says so (api.SKIP_TEXT is empty).'),
        '# The core\'s Shift input (core/skip) rests while #skip is -1.',
        sset('#skip', -1),
        f'execute if score {SKIP_DONE_FP} {OBJ} matches 1 run return 0',
        f'execute if score #skp {OBJ} matches 1.. if score #sq {OBJ} = #skp {OBJ} run return run function {base}/skipgo',
        f'execute if score #sq {OBJ} matches {hi + 1}.. run return run function {base}/skipoff',
        f'execute unless score #sq {OBJ} matches {lo}..{hi} run return 0',
        f'execute as {PL} if predicate rlk:in_jump run scoreboard players add {SKIP_FP} {OBJ} 1',
        f'execute as {PL} unless predicate rlk:in_jump run {sset(SKIP_FP, 0)}',
        f'execute if score {SKIP_FP} {OBJ} matches {api.SKIP_HOLD}.. run return run function {base}/skipgo',
        *rows])
    W.w(f'seq/{name}/skipoff', [f'# The {name} skip input off for good (the window ended, the skip)' + (', its prompt gone.' if rows else '.'),
                                sset(SKIP_DONE_FP, 1),
                                *([*HINT_OFF, f'execute unless {held} run title @a[tag=player] actionbar ""'] if rows else [])])
    W.w(f'seq/{name}/skipgo', [
        f'# The {name} skip (@s = the body): the input off, the sequence\'s skip (the black, its state at tick {to}), then the',
        f'# clock jumps: the next tick is {to}. {SKIP_NOW_FP}: the rest of this tick\'s timeline is not played.',
        f'function {base}/skipoff', sset('#skp', 0), f'function {base}/skip', sset('#sq', to - 1), sset(SKIP_NOW_FP, 1)])
    return [f'function {base}/skipin',
            f'execute if score {SKIP_NOW_FP} {OBJ} matches 1 run return run {sset(SKIP_NOW_FP, 0)}']


def actor_lines(call, **macro):
    """An actor call (api.actor: '' until lane H3's manifest exists) as a list."""
    a = api.actor(call, **macro)
    return [a] if a else []


def actor_man():
    """Lane H3's actor manifest (tools/player_motion/cine/manifest.json: per clip its length, footfall ticks `steps` and per
    tick the root's `shift` and the hands / head / sword points in the stage frame), None until it exists."""
    if not api.actor_ready():
        return None
    m = json.loads(api.ACTOR_MANIFEST.read_text(encoding='utf-8'))
    assert m['tags']['root'] in ACTOR_ROOT and m['calls']['spawn'] == 'rlk:char/cine/spawn', (m['tags'], m['calls'])
    assert all(m['clips'][c]['len'] == n for c, n in (('cs0', api.SEQ_LEN['intro']), ('cs1', api.SEQ_LEN['cs1']), ('repel', api.SEQ_LEN['repel']),
                                                       ('ending', api.SEQ_LEN['ending']), ('coda', api.ACTOR_CLIPS['coda']))), 'actor clip lengths'
    return m


def actor_steps(clip, lo, hi, fallback):
    """[(tick, the root's f)] of the actor's footfalls in lo..hi: the manifest's `steps` of `clip` (H3), else `fallback`."""
    m = actor_man()
    if not m:
        return list(fallback)
    c = m['clips'][clip]
    return [(t, c['tick']['shift'][t][2]) for t in c['steps'] if lo <= t <= hi]


def actor_spawn(clip, carry=False, chained=False):
    """The actor at the stage, rotated as it, playing `clip` (spawn runs as the player; never in developer mode: the player
    is the body there and nothing is hidden). `carry`: the sequence before hands its actor over (the ending after the repel's
    lethal kick: H3's clips meet pose-exact, repel 129 = ending 0; scarlet/ has no coda after the ending): no new
    spawn while it stands. `chained`: the start inherits the lock state (write(chain=True)): no actor for a run whose lock
    was already lost."""
    sp = api.actor('spawn')
    if not sp:
        return []
    cx = f'unless score {CX_FP} {OBJ} matches 1 ' if chained else ''
    root = f'unless entity {ACTOR_ROOT} ' if carry else ''
    return [f'execute {cx}as {PL} unless entity @s[tag=rlk_body] {root}at {STAGE} run {sp}',
            *[(f'execute {cx}run {x}' if cx else x) for x in actor_lines('play', clip=clip)]]


def held_only(line):
    """A line for the held view alone (an effect laid over the picture, the moon of a shot): not for a run that has lost its lock, whose player
    stands in the field again (the framework's release has cleared both for it: mboss/cam/release)."""
    view = 'posteffect add ' in line or 'function rlk:view/moon/set' in line
    return gate(f'unless score {CX_FP} {OBJ} matches 1', line)[0] if view else line


def write(W, name, s, head, length, start_head=(), cancel=(), macro=False, track=None, chain=False, fin=True, keep=False, skip=False, cancel_first=()):
    """seq/<name>/{start,tick,cancel} + k/<t> + kb/<a>_<b>; for a locked sequence (LOCK) also lock / unlock / fin / cam +
    c/<t> + cb/<a>_<b>. start = its head lines, #sqdone 0, the lock of tick 0, then the tick-0 lines. `chain`: the lock is
    inherited from the sequence before (roguelike/'s coda after the ending; unused in scarlet/): the interrupt flag is not reset. `fin`: the stands,
    the actor and the stage go at the first tick without the lock (False: the next sequence takes them over). `keep`: a
    cancel while KEEP_FP is 1 leaves the actor standing for the sequence the core starts in the same tick (the repel's
    lethal kick -> death_start -> core/stop_all -> the ending); the framework's release stops it if none follows."""
    base = f'{SEQ}/{name}'
    hold = [HUD_HOLD] if name in HUD_OFF else []
    blank = [HUD_BLANK] if name in HUD_OFF else []
    lock = LOCK.get(name)
    lock0, lockn = [], []
    leash_off = ['scoreboard players set #mbNoLeash mb 0'] if name in NO_LEASH else []
    if lock:
        t0, t1 = lock
        assert t0 == 0 and track is not None, name
        cl = track.lines()
        assert all(0 <= t < t1 for t in cl), (name, [t for t in cl if not 0 <= t < t1])
        root = _tree(W, name, 'c', sorted(cl), lambda t: cl[t], 'the camera')
        W.w(f'seq/{name}/cam', [f'# {head}', '# The camera lines of this tick (@s = the body; from lock, only while the lock holds).', *root])
        req = api.cam_req()
        W.w(f'seq/{name}/lock', [
            f'# {head}',
            f'# The lock of this tick (@s = the body; #sq {t0}..{t1 - 1} while {CX_FP} is not 1): the request the framework holds the',
            '# player on (#mbCam mb 1, cleared by mboss/main every tick), the actor on the sequence clock, the camera lines.',
            f'# {HELD_FP} = this run has seen the player held. Released after that (a pause, /reload, a relog, a killed stand), or',
            f'# never held by tick {GRANT_BY} (the framework holds in the tick of the first request made inside mboss/main, one tick',
            '# later for a start outside it: a kill by a hit) -> no lock for the rest of the run (unlock). Never in the developer',
            '# mode: its player is the body and is never held.',
            f'execute if entity @a[tag=player,tag={HOLD_TAG}] run scoreboard players set {HELD_FP} {OBJ} 1',
            f'execute if score {HELD_FP} {OBJ} matches 1 unless entity @a[tag=player,tag={HOLD_TAG}] unless entity @a[tag=player,tag=rlk_body] '
            f'run return run function {base}/unlock',
            f'execute if score #sq {OBJ} matches {GRANT_BY}.. unless score {HELD_FP} {OBJ} matches 1 unless entity @a[tag=player,tag=rlk_body] '
            f'run return run function {base}/unlock',
            *([req] if isinstance(req, str) and req else list(req or [])),
            *[x for x in (api.actor_clock(),) if x],
            *[f'execute as {PL} run {x}' for x in actor_lines('tick')],
            f'function {base}/cam'])
        W.w(f'seq/{name}/unlock', [
            f'# {head}',
            '# The lock is lost for this run (@s = the body): the stands and the actor go (the framework already released the',
            '# player and showed the avatar); the sequence plays on unlocked.',
            sset(CX_FP, 1), L.cam('kill'), *actor_lines('stop')])
        W.w(f'seq/{name}/fin', [
            f'# {head}',
            '# The first tick without the lock (the framework releases the player in this tick): the stands, the actor and the',
            '# stage go.', L.cam('kill'), *actor_lines('stop'), f'kill @e[type=minecraft:marker,tag={STAGE_T}]',
            f'kill @e[type=minecraft:marker,tag={STAGE2_T}]', sset(HELD_FP, 0), *leash_off])
        call = f'execute unless score {CX_FP} {OBJ} matches 1 run function {base}/lock'
        lock0 = [call]
        lockn = [f'execute if score #sq {OBJ} matches ..{t1 - 1} unless score {CX_FP} {OBJ} matches 1 run function {base}/lock']
        if fin:
            s.at(t1, f'function {base}/fin')
    # a cancel releases everything at once (the core cancels on a pause / reload and goes to the end state itself): the lock
    # request of this tick taken back (the framework then releases the player in this tick), the kit's line / overlay off,
    # the HUD hold ended
    release = [x for x in (f'scoreboard players set {L.CAM_REQ[0]} {L.CAM_REQ[1]} 0', K.hud('clear'), *HINT_OFF,
                           HUD_FREE) if x]
    skipin = skip_files(W, name, track) if skip else []
    skip0 = [sset(SKIP_FP, 0), *([sset(SKIP_STEP_FP, -1)] if api.SKIP_TEXT else []), sset(SKIP_DONE_FP, 0), sset(SKIP_NOW_FP, 0),
             sset('#skip', -1)] if skip else []
    stop_lines = actor_lines('stop')
    if keep and stop_lines:
        stop_lines = [f'execute unless score {KEEP_FP} {OBJ} matches 1 run {x}' for x in stop_lines] + [sset(KEEP_FP, 0)]
    W.w(f'seq/{name}/start', [f'# {head}', f'# Start (@s = the body, at it; #sq {OBJ} = 0){" — macro" if macro else ""}.',
                              *[c for c in start_head if c], sset('#sqdone', 0),
                              *([sset(CX_FP, 0), sset(HELD_FP, 0)] if lock and not chain else []), *skip0, *hold, *blank, *lock0,
                              *s.t.get(0, [])])
    ticks = sorted(t for t in s.t if t > 0)
    assert all(t <= length for t in ticks), (name, max(ticks), length)
    root = _tree(W, name, 'k', ticks, lambda t: [held_only(c) for c in s.t[t]] if lock else s.t[t], 'the timeline')
    W.w(f'seq/{name}/tick', [f'# {head}',
                             f'# Tick (@s = the body; #sq {OBJ} 1.. = the clip tick shown this game tick); #sqdone at {length}.',
                             f'{sq(f"{length}..")} run scoreboard players set #sqdone {OBJ} 1', *hold, *lockn, *skipin, *root])
    W.w(f'seq/{name}/cancel', [f'# {head}', '# Cancel (no executor; idempotent): what this sequence made.', *cancel_first,
                               f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
                               f'kill @e[type=minecraft:marker,tag={HELP_T}]',
                               *([L.cam('kill'), *stop_lines, sset(CX_FP, 0), sset(HELD_FP, 0), *release] if lock else []), *leash_off,
                               *[c for c in cancel if c]])


# ---- common pieces ----------------------------------------------------------------------------------------------------------
def lib(W):
    """seq/lib/ok: the check of a staged point of hers (see the module doc)."""
    W.w('seq/lib/ok', [
        f'# At a proposed feet position of a staged move: on the arena floor inside the barrier ring ({num(OKW_R)} b from the axis:',
        '# the walk disc and the ring up to the out-of-bounds line) with free feet and head. The stage axis from the avatar to',
        '# its mv/ok-checked forward point lies inside it, also when the avatar stands outside the safe disc.',
        f'execute positioned ~ {CY} ~ unless entity @e[tag=rlk_mb_arena,distance=..{num(OKW_R)},limit=1] run return fail',
        'execute unless block ~ ~ ~ #rlk:dash_pass run return fail',
        'execute unless block ~ ~1 ~ #rlk:dash_pass run return fail',
        'return 1'])
    up = f'execute at @s run tp @s ~ {num(CY + LIFT_TO)} ~'
    W.w('seq/lib/lift', [
        '# @s = a camera stand on a low eye point of a staged shot, placed and aimed: the lens is not left inside a plant of',
        f'# the field (dry grass; crimson roots in the crimson look; 1 b tall): its own cell or the cell {num(LIFT_AHEAD)} b along its',
        f'# view holds one -> the stand goes to {num(LIFT_TO)} b over the floor (the caller aims it again).',
        *[f'execute at @s if block ~ ~ ~ {b} run return run {up}' for b in PLANTS],
        *[f'execute at @s rotated ~ 0 positioned ^ ^ ^{num(LIFT_AHEAD)} if block ~ ~ ~ {b} run return run {up}' for b in PLANTS]])
    W.w('seq/lib/camin', [
        '# @s = a camera entity of a dynamic stage after mboss/cam/fix (4 b before its viewpoint along its view): pulled into',
        f'# the walk disc as the viewpoint was, and not left lower than {num(CAMIN_MIN)} b over the floor (a lens that looks down at',
        '# something near it: the client looks along the 4-block line from the viewpoint to the entity; in the ground the game',
        '# would cut that line short). The rotation stays: the viewpoint moves by as much as the entity.',
        'function rlk:mboss/ar/clampw',
        f'execute store result score #sq_cy {OBJ} run data get entity @s Pos[1] 100',
        f'execute if score #sq_cy {OBJ} matches ..{round((CY + CAMIN_MIN) * 100) - 1} at @s run tp @s ~ {num(CY + CAMIN_MIN)} ~'])
    W.w('seq/lib/over', [
        '# @s = a camera stand placed on a stage eye point and pulled into the walk disc: when the actor stands with its back',
        f'# at the wall, an eye meant to be behind it lands on it. A lens nearer than {num(OVER_R)} b (on the floor plane) to the stage',
        f'# origin = the actor\'s place goes {num(OVER_TO)} b over the floor: over its head (the caller aims it afterwards).',
        *[f'execute at @s positioned ~ {CY} ~ if entity @e[type=minecraft:marker,tag={tg},distance=..{num(OVER_R)}] run return run '
          f'tp @s ~ {num(CY + OVER_TO)} ~' for tg in (STAGE_T, STAGE2_T)]])


class Moves:
    """Helper functions seq/<name>/m/<key> (@s = the body): candidate destinations tried in order (return at the first)."""

    def __init__(self, name):
        self.name, self.files, self.done = name, {}, set()

    def add(self, key, lines, head):
        assert key not in self.files, (self.name, key)
        self.files[key] = [f'# {head} (@s = the body).'] + [x for x in lines if x]
        return f'function {SEQ}/{self.name}/m/{key}'

    def ref(self, key):
        return f'function {SEQ}/{self.name}/m/{key}'

    def write(self, W):
        """Write the helpers added since the last call (a sequence with a skip adds more after its timeline is written)."""
        for k, v in self.files.items():
            if k not in self.done:
                W.w(f'seq/{self.name}/m/{k}', v)
                self.done.add(k)

    def stage(self, fmax):
        """m/stage: the stage marker at the avatar's feet on the floor, forward toward her (the avatar's own facing when she
        is nearer than 0.6 b), toward the arena centre when ST(0, 0, fmax) fails mv/ok; her yaw toward the actor."""
        return self.add('stage', [
            f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
            f'execute at {PLB} positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:{tags(STAGE_T)}}}',
            f'execute as {STAGE} at @s facing entity {BODY} feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0', DIST,
            f'execute if score #mbDist mb matches ..6 as {STAGE} at @s rotated as {PLB} rotated ~ 0 run tp @s ~ ~ ~ ~ 0',
            f'execute as {STAGE} at @s positioned ^ ^ ^{num(fmax)} unless {OK} at @s facing entity {ARENA} feet rotated ~ 0 '
            'run tp @s ~ ~ ~ ~ 0'],
            f'The stage of this sequence (hr_design §3.0; FMAX {fmax})')

    def turn(self, key, target, cap, what, right=False):
        """m/<key>: the body turns at most `cap` degrees toward `target` (an execute `facing` argument) this tick, yaw only.
        The shorter way round; `right`: over her right for every difference in -160 .. 200 degrees (a turn of about 180 is
        always the same way round, the way HER and her clip turn: without it the last degree of a half turn decided). Not
        further: the callers turn for 40-50 ticks and reach 180-200 degrees."""
        c = round(cap * 100)
        up, down = (88000, 16000) if right else (90000, 18000)
        return self.add(key, [
            f'execute store result score #sq_y0 {OBJ} run data get entity @s Rotation[0] 100',
            f'execute at @s run summon minecraft:marker ~ ~ ~ {{Tags:{tags(HELP_T)}}}',
            f'execute at @s facing {target} run tp {HELP} ~ ~ ~ ~ 0',
            f'execute store result score #sq_y1 {OBJ} run data get entity {HELP} Rotation[0] 100',
            f'kill @e[type=minecraft:marker,tag={HELP_T}]',
            f'scoreboard players operation #sq_y1 {OBJ} -= #sq_y0 {OBJ}', f'scoreboard players add #sq_y1 {OBJ} {up}',
            f'scoreboard players operation #sq_y1 {OBJ} %= #c36000 mb', f'scoreboard players remove #sq_y1 {OBJ} {down}',
            f'execute if score #sq_y1 {OBJ} matches {c + 1}.. run scoreboard players set #sq_y1 {OBJ} {c}',
            f'execute if score #sq_y1 {OBJ} matches ..-{c + 1} run scoreboard players set #sq_y1 {OBJ} -{c}',
            f'scoreboard players operation #sq_y0 {OBJ} += #sq_y1 {OBJ}',
            f'execute store result entity @s Rotation[0] float 0.01 run scoreboard players get #sq_y0 {OBJ}'],
            f'The body turns at most {num(cap)} degrees toward {what} this tick, yaw only')


def cand(pos, mv, ok=OKW):
    """One candidate line: at pos (an execute positioning chain) if `ok` then the move."""
    return f'execute {pos} if {ok} run return run {mv}'


def glide(t):
    return f'function rlk:mboss/mv/glide {{t:{t}}}'


def leap(t, h):
    return f'function rlk:mboss/mv/leap {{t:{t},h:{h}}}'


TP = 'tp @s ~ ~ ~'                                   # an instant placement (her yaw kept)
STOP = 'function rlk:mboss/mv/stop'
FACE_ACTOR = f'execute rotated as {STAGE} run rotate @s ~180 0'      # her yaw = the stage yaw + 180 (hr_design §3.0 Facing)
FACE_ACTOR2 = f'execute rotated as {STAGE2} run rotate @s ~180 0'
FACE_PLB = f'execute facing entity {PLB} feet run rotate @s ~ 0'      # toward the avatar (lead-ins, the skip)


def near(d, side=0):
    """d b from the avatar on its line to her (side b to its left), on the floor."""
    return f'at {PLB} facing entity @s feet rotated ~ 0 positioned ^{num(side)} ^ ^{num(d)} positioned ~ {CY} ~'


def gate(cond, cmds):
    """cmds behind an execute condition (an 'execute ...' line gets the condition inserted)."""
    out = []
    for c in cmds if isinstance(cmds, (list, tuple)) else [cmds]:
        if c:
            out.append(f'execute {cond} {c[8:]}' if c.startswith('execute ') else f'execute {cond} run {c}')
    return out


def rock(look):
    """The kit's seat_rock (the core's decor prop at api.deco()['seat_rock']) re-looked."""
    p = api.deco()['seat_rock']
    c = K.prop('seat_rock', look=look)
    return (f'execute positioned {api.xyz(p, 3)} as @e[type=minecraft:item_display,tag={api.TAGS["deco"]},'
            f'distance=..1,limit=1] run {c}') if c else None


def rock_kill():
    p = api.deco()['seat_rock']
    return f'execute positioned {api.xyz(p, 3)} run kill @e[type=minecraft:item_display,tag={api.TAGS["deco"]},distance=..1]'


def halo(bright):
    """The moon card and its halo (tools/field_cards.py) at full brightness, or back."""
    return [f'function rlk:field/cards/moon_{"bright" if bright else "normal"}']


def line(i):
    return K.hud('line', id=i)


def snd(name):
    return K.snd(name)


def raw(event, vol, pitch=1.0):
    """A vanilla sound the kit has no recipe for, at the execution position (mboss_lib.sound: vanilla events only)."""
    return L.sound(event, vol, pitch)


# (round Y) the heavy clash of two blades meeting at full speed: the layers of the round W perfect-parry stack (player/def/fx/p3_at
# + p3_boom: lane WP's analysis of the reference - the clang, the door-iron body, the ring, the low thump), played at the
# contact point for the camera
CLASH_HEAVY = [L.sound('block.anvil.land', 1.6, 1.6), L.sound('entity.zombie.attack_iron_door', 0.6, 0.9), L.sound('item.trident.hit', 0.8, 1.2),
               L.sound('entity.ravager.step', 0.7, 0.7), L.sound('block.note_block.basedrum', 1.0, 0.6)]


def gold(t_in, hold, t_out):
    """The deflect's gold wash: lane H2c's `gold` overlay glyph (live since the HI merge). The `white` fallback only shows
    if the kit is ever built without the H2c block (api.K returns '' for an undeclared overlay)."""
    return K.ovl('gold', t_in, hold, t_out) or K.ovl('white', t_in, hold, t_out)


def sig(name):
    return f'scoreboard players set {api.SEQ_SIGNAL} {OBJ} {api.SIG[name]}'


# ---- the big petal (kit prop petal_big, about 0.4 b of petal on a 0.8-b card): an item_display the sequence carries. It
# faces the lens by itself (billboard "center": the kit dresses it "fixed", so the billboard is set again after each look).
# Round V (T1-STAGE-1): a petal is never nearer than 1.5 b to the lens (petal-sized on the screen) and during a line it
# passes BEHIND her, never across her face.
PETAL_BB = 'data merge entity @s {billboard:"center"}'
PETAL_ROCK = 'rlk_hr_fxa_p'                                          # the kit's tag of a petal it rocks (build_mboss_hr_fx.py ANIM)


def petal_scale(k):
    return f'data merge entity @s {{transformation:{{scale:[{num(k)}f,{num(k)}f,{num(k)}f]}}}}'


def petal_summon(tag, pos, cam=None, look='whole', scale=None):
    """scale: the card's scale instead of the kit's 0.8 (set again after every look: the kit's dress resets it)."""
    c = K.prop('petal_big', look=look)
    if not c:
        return []
    sel = f'@e[type=minecraft:item_display,tag={tag},limit=1]'
    return [f'kill @e[type=minecraft:item_display,tag={tag}]',
            f'execute {pos} run summon minecraft:item_display ~ ~ ~ {{Tags:{tags(PROP_T, tag)},teleport_duration:1,view_range:2f}}',
            f'execute as {sel} run {c}', f'execute as {sel} run {PETAL_BB}', *([f'execute as {sel} run {petal_scale(scale)}'] if scale else [])]


def petal_move(tag, pos, cam=None):
    if not K.prop('petal_big', look='whole'):
        return None
    return f'execute as @e[type=minecraft:item_display,tag={tag},limit=1] {pos} run tp @s ~ ~ ~'


def petal_kill(tag):
    return f'kill @e[type=minecraft:item_display,tag={tag}]'


def before_cam(cam, x, y, d):
    """A point d b before the LENS of camera `cam` (x to its left, y up, in its view frame): the camera entity stands
    mboss_lib.CAM_BACK = 4 b before the lens, so the point is d - 4 along the entity's own view."""
    return f'at {CAM[cam]} positioned ^{num(x)} ^{num(y)} ^{num(d - L.CAM_BACK)}'


PETAL = tuple(f'{PROP_T}_{i}' for i in range(1, 6))
KILL_PROPS = f'kill @e[type=minecraft:item_display,tag={PROP_T}]'


# =============================================================================================================================
# CS0 — intro (hr_design §3.1; clip intro 1290 + intro_end 150 = 1440) and its skip. The stage is fixed: origin api.CS0_P0
# (start + 6 b toward her seat), forward to the seat 20.73 b ahead; her, the seat and the moon are on its axis.
P0 = api.CS0_P0
SEAT_F = round(math.dist(P0[::2], api.SEAT_POS[::2]), 2)             # 20.73
YAW0 = math.degrees(math.atan2(-(api.SEAT_POS[0] - P0[0]), api.SEAT_POS[2] - P0[2]))
assert abs(SEAT_F - 20.73) < 0.01, SEAT_F
WALK_F, END_F = 13.5, api.CS0_END_DIST                               # she walks to f 13.5, leaps to f 6.5 (control)
# CS0's opening mask (ovl g, in, hold, out). Round V (T1-START-1, T1-GHOST-3): the arena is still arriving on the client for
# about 1.4 s after tick 0 (missing chunk columns show the sky; a camera entity in a chunk that is not sent yet is not
# known to the client): the black holds 34 t and is gone by 42; I1 and I2 are timed after it.
CS0_MASK = ('black', 0, 34, 8)
CS0_RESEND = 44                                                      # ticks the hold re-sends the camera for real (the arrival)
I2_T = 76                                                            # the cut to the side track
# I3's rail: tick, the lens (HR: r, u, f; she sits), the view's turn from her facing (+ = right) and its tilt up, both in degrees
I3_RAIL = ((110, 1.90, 1.75, 1.60, 14, 13), (128, 1.90, 1.75, 1.60, 14, 13), (140, 1.78, 1.70, 1.58, 3, 12), (147, 1.71, 1.66, 1.55, -9, 11),
           (153, 1.65, 1.60, 1.50, -21, 9), (158, 1.58, 1.54, 1.45, -33, 7), (163, 1.50, 1.47, 1.40, -45, 5), (168, 1.42, 1.40, 1.35, -57, 3),
           (174, 1.33, 1.32, 1.29, -69, 1), (180, 1.24, 1.24, 1.22, -81, -1), (186, 1.14, 1.15, 1.14, -93, -2), (193, 1.03, 1.05, 1.05, -105, -3),
           (200, 0.94, 0.95, 0.97, -116, -3), (209, 0.86, 0.87, 0.90, -126, -2), (224, 0.80, 0.80, 0.82, -131, 1))
# I16's rail: the lens stands on the ground (ST) where she will come down; tick, the view's turn from the stage's forward (+ = right) and
# its tilt up, both in degrees: after her up into the fog, down with her to the landing (she is a little faster); the ground shakes 1264-1270
I16_EYE = (0.63, 0.55, 4.76)
I16_RAIL = ((1226, 4, 14), (1229, 3, 24), (1232, 1, 33), (1235, -1, 41), (1238, -4, 48), (1241, -7, 53), (1245, -10, 58), (1249, -12, 61),
            (1254, -14, 59), (1256, -16, 52.5), (1258, -19, 42.5), (1260, -22, 31.5), (1262, -24, 20.5), (1264, -26, 10))
I16_LAND = ((1266, 6, 0.05), (1268, 6, -0.035), (1270, 6, 0.0))      # tick, tilt, the lens so much higher


def I3_AT(t):
    """(eye, look) of the one take at a tick of I3_RAIL"""
    _t, r, u, f, yaw, up = next(x for x in I3_RAIL if x[0] == t)
    a, b = math.radians(yaw), math.radians(up)
    return HR(r, u, f), HR(r + 4 * math.sin(a) * math.cos(b), u + 4 * math.sin(b), f + 4 * math.cos(a) * math.cos(b))


def I16_AT(t, tilt=None, du=0.0):
    """(eye, look) of the leap's take at a tick of I16_RAIL (tilt: with this one; du: the lens so much higher)"""
    _t, yaw, up = next(x for x in I16_RAIL if x[0] == t)
    up = up if tilt is None else tilt
    a, b, (r, u, f) = math.radians(yaw), math.radians(up), I16_EYE
    return ST(r, u + du, f), ST(r + 4 * math.sin(a) * math.cos(b), u + du + 4 * math.sin(b), f + 4 * math.cos(a) * math.cos(b))


def arc(tr, t0, t1, via, eye, look, n):
    """The live shot goes to eye / look through `via` (half way, two frames of the same kind) on a curve, slow at both ends: n pieces."""
    e0, l0 = tr.shots[-1].at(t0)
    for a, b in ((t0 + round((t1 - t0) * i / n), t0 + round((t1 - t0) * (i + 1) / n)) for i in range(n)):
        x = C.ease('io', (b - t0) / (t1 - t0))
        mid = [2 * v - .5 * (p + q) for p, v, q in zip(e0[1:], via[1:], eye[1:])]
        tr.move(a, b, (eye[0], *((1 - x) ** 2 * p + 2 * x * (1 - x) * m + x * x * q for p, m, q in zip(e0[1:], mid, eye[1:]))),
                (look[0], *(p + (q - p) * x for p, q in zip(l0[1:], look[1:]))))


def build_intro(W):
    s, mv = Seq('intro'), Moves('intro')
    e = lambda k, d=0: ev('intro', k, d)                              # noqa: E731
    x = lambda k, d=0: api.SKIP_T + ev('intro_end', k, d)             # noqa: E731  intro_end events on the intro clock
    # ---- the camera: 17 shots (the stage is fixed and every eye is checked offline: no clamp). The places are for a field of view of
    # 90 (figures, faces and the moon have the footage's share of the picture there; inside it at 70 and 110)
    tr = C.Track('intro', {'ST': STAGE, 'HR': BODY}, LOCK['intro'][1], clamp=False, her=her_of('intro'), text=api.CAM_TEXT)
    # (the design's start f -9.0 is in the barrier ring, 26.6 b from the axis: f -7.4 is the walk disc's edge)
    # round V: the black of the arrival covers ticks 0-41 (CS0_MASK); the client's 4-b line from the viewpoint must clear the barrier
    # ring by its 0.1-b corner rays: f -7.0. I1 is a crane: it rises behind the walking guest and lifts its head, the moon comes down
    # into the picture; the side track follows the last of the walk (the actor's f = -6 + 0.075 (t - 20), at the origin at 100)
    tr.cut(0, A, ST(0.25, 2.15, -7.0), ST(0.15, 0.75, -4.3), 'I1 arrival', ('actor',))
    tr.move(24, 50, ST(0.25, 2.2, -6.0), ST(0.1, 1.75, -3.0), ease='io')
    tr.move(50, 74, ST(0.25, 2.3, -5.0), ST(0.05, 2.7, -2.0), ease='io')
    # from the guest's right: it walks to the right of the picture between two trunks right before the lens
    tr.cut(I2_T, B, ST(2.75, 1.15, -1.95), ST(0, 1.15, -2.0), 'I2 side track', ('actor',))
    tr.move(I2_T, 107, ST(2.75, 1.0, -0.75), ST(0, 1.08, -0.8))
    # I3 + I4 in one take (110-249): the moon and a branch; a petal; the lens turns left after it, faster and faster, past two trunks
    # and a mossy rock behind her to the cup in her hand, and climbs to her chin
    tr.cut(110, A, *I3_AT(110), 'I3 the petal', ('moon',))
    for (t0, *_a), (t1, *_b) in zip(I3_RAIL, I3_RAIL[1:]):
        if t1 > 128:
            tr.move(t0, t1, *I3_AT(t1))
    tr.move(224, 249, HR(0.44, 1.04, 0.94), HR(0.0, 1.36, 0.08), ease='io')
    # (line 1) her profile a hand's breadth away, under the brim; every held shot drifts
    tr.cut(250, B, HR(0.62, 1.15, 0.44), HR(0.02, 1.28, 0.14), 'I5 profile', ('her',))
    tr.move(252, 318, eye=HR(0.57, 1.14, 0.53))
    # (line 2) low over the stone: the bottle on it, a hand takes it up; the lens goes with it: bottle, stream and cup before the moon
    tr.cut(320, A, HR(-0.82, 0.42, 0.20), HR(-0.42, 0.43, -0.13), 'I6 bottle', ('her',))
    tr.move(326, 343, HR(-0.55, 0.73, 0.90), HR(-0.15, 0.83, 0.47), ease='io')
    tr.move(345, 402, eye=HR(-0.49, 0.74, 0.83))
    # her hands: the bottle comes down on the stone, the lens goes round before her to the cup, turned by its rim. It looks down by 6
    # degrees at most: the entity it is spectated through is 4 b ahead of it and must not go into the ground
    tr.cut(404, B, HR(-0.96, 0.50, 0.44), HR(-0.36, 0.50, 0.06), 'I7 her hands', ('her',))
    tr.move(406, 424, eye=HR(-0.90, 0.50, 0.40))
    arc(tr, 426, 452, HR(-0.25, 0.71, 0.98), HR(0.46, 0.80, 0.78), HR(0.27, 0.76, 0.20), 7)
    # (line 3) with her eyes: the cup up to the lower edge of the moon
    tr.cut(460, A, HR(-0.10, 1.32, 0.46), HR(0.10, 1.70, 1.42), 'I8 the cup to the moon', ('moon',))
    tr.move(468, 504, HR(-0.20, 1.29, 0.14), HR(0.03, 1.68, 1.08), ease='io')
    # (line 4) from behind her right shoulder: the arm with the cup, the drink; the lens draws back
    tr.cut(536, B, HR(0.78, 1.36, -0.46), HR(0.06, 1.38, 0.24), 'I9 she drinks', ('her',))
    tr.move(538, 650, eye=HR(0.90, 1.36, -0.66))
    # the guest (no line until line 5): its outline comes in from the right, past the lens
    tr.cut(652, A, ST(-0.62, 1.50, -1.1), ST(-0.35, 1.62, 6.0), 'I10 the guest', ('actor', 'her', 'moon'))
    tr.move(654, 688, eye=ST(-0.66, 1.50, -1.16))
    tr.cut(690, B, HR(-0.42, 1.24, 1.06), HR(-0.02, 1.36, 0.02), 'I10b her (line 5)', ('her',))
    tr.move(692, 748, eye=HR(-0.38, 1.26, 0.93))
    # the light between her fingers; then the lens stands up with her
    tr.cut(750, A, HR(0.60, 0.75, 0.62), HR(0.17, 0.67, 0.08), 'I11 hand on the sword', ('her',))
    tr.move(752, 790, eye=HR(0.56, 0.75, 0.56))
    tr.move(792, 818, HR(0.62, 1.52, 1.02), HR(0.0, 1.78, 0.04), ease='io')
    # no line: her outline before the moon (she turns to the guest 830-870)
    tr.cut(821, B, ST(-1.25, 0.42, 17.2), ST(-0.3, 1.32, 20.73), 'I12 against the moon', ('her', 'moon'))
    tr.move(823, 869, ST(0.05, 0.42, 17.25), ST(0.02, 1.32, 20.73), ease='io')
    # (lines 6 and 7) her face from a little below, the moon blurred beside it; the smile
    tr.cut(872, A, ST(0.32, 1.74, 20.00), ST(0.0, 1.92, 20.66), 'I13 the turn, smile', ('her',))
    tr.move(874, 981, eye=ST(0.22, 1.76, 20.06))
    # the field and she who looks out over it (line 8): she stands on the left of the picture, the lens draws back and the field opens
    tr.cut(984, B, WP(883.25, 202.77, 6.09), WP(897.75, 202.45, -0.68), 'I14 the field, her (line 8)', ('her',))
    tr.move(986, 1036, WP(882.92, 202.84, 6.69), WP(897.40, 202.50, -0.08), ease='io')
    # (lines 9 and 10) before the moon, the lens low: she comes down from the stone and walks up to it, goes once round, lifts the brim,
    # crouches under it and is gone; the empty moon
    tr.cut(1040, A, HR(-0.20, 1.32, 1.66), HR(0, 1.42, 0), 'I15 before the moon', ('her', 'moon'))
    tr.move(1041, 1052, HR(-0.20, 1.05, 1.60), HR(0, 1.17, 0))
    tr.track(e('walk'), e('stop'), every=24)                         # the lens walks back before her (0.075 b/t, four segments)
    tr.move(e('stop'), 1180, HR(-0.12, 1.16, 1.40), HR(0, 1.30, 0), ease='io')
    tr.move(1180, 1206, HR(-0.07, 1.38, 1.06), HR(0, 1.56, 0), ease='io')
    tr.move(1208, 1219, HR(-0.07, 0.95, 2.20), HR(0, 1.15, 0), ease='io')
    # the leap, the fog, the rays and the landing in one take: the lens stays on the ground where she will come down
    tr.cut(1226, B, *I16_AT(1226), 'I16 leap, landing', ('her',))
    for (t0, *_a), (t1, *_b) in zip(I16_RAIL, I16_RAIL[1:]):
        tr.move(max(t0, 1227), t1, *I16_AT(t1))
    for t, tilt, du in I16_LAND:
        tr.move(t - 2, t, *I16_AT(1264, tilt, du))
    # (HE: her frame at the landing mark, in stage coordinates: the lens goes from her to the player in one piece)
    HE = lambda r, u, f: ST(-r, u, END_F - f)                         # noqa: E731
    # (line 11) from under the brim (her mouth) through the blade before her face, the turn and the stance to the player's back, in one take
    tr.cut(1290, A, HE(0.06, 1.02, 0.80), HE(0, 1.24, 0), 'I18 under the brim', ('her',))
    tr.move(1291, 1303, HE(0.05, 1.16, 0.70), HE(0, 1.42, 0), ease='io')
    tr.move(1303, 1327, eye=HE(0.05, 1.17, 0.67))
    tr.move(1328, 1348, HE(0.12, 1.42, 1.02), HE(0, 1.60, 0), ease='io')
    tr.move(1348, 1370, HE(0.16, 1.47, 1.24), HE(0, 1.55, 0), ease='io')
    tr.move(1370, 1390, HE(0.34, 1.36, 1.86), HE(0, 1.30, 0), ease='io')
    tr.move(1390, 1405, HE(0.50, 1.26, 2.40), HE(0, 1.22, 0))
    tr.move(1406, 1414, ST(-0.95, 1.35, -1.5), ST(0, 1.35, 6.5))     # back over the ears of the reeds, past the player ...
    tr.move(1414, 1436, ST(0, 2.6, -3.4), ST(0, 1.5, 6.5), ease='io')   # ... to the F5 camera's place
    TRACKS['intro'] = tr
    STAGED['intro'] = [(0, 'ST', SEAT_F, 'seated'), (1148, 'ST', WALK_F, 'the walk ends'), (1262, 'ST', END_F, 'the landing'),
                       (1440, 'ST', END_F, 'control')]
    # ---- the set (intro_set.py): the cards round the lens, the moon's place and size, the night over the picture, the light on the
    # figures, shot by shot: one function a tick, struck when the run has lost its lock
    S = IS.dress(IS.Set(tr, IS.frames_of(her_of('intro'), P0, YAW0)))
    SETS['intro'] = S
    struck = [IS.STRIKE, f'execute as {BODY} run {IS.HER_LIGHT}', IS.actor_light(None)]
    strike = mv.add('strike', struck, 'The cards of the scene go, the figures have their own light again')
    lost = f'execute if score {CX_FP} {OBJ} matches 1 run return run {strike}'
    for t, ls in S.lines(BODY).items():
        s.at(t, mv.add(f'set_{t}', [lost, *ls], f'The set at tick {t}'))
    # the moon is at full brightness for the whole scene (back to normal under the last black)
    s.at(0, halo(True)).at(LOCK['intro'][1] - 2, halo(False))
    # ---- I1-I2: the ambient, the wind (2 s), the actor's steps (its clip's footfalls). scarlet/ pack: no rift closing behind
    # the actor any more (the dungeon rift is gone; the player walks in from the valley)
    # (HF-B, HB-03) the opening mask: the arrival blindness is the player's own effect and does not reach a stand's view; a
    # black over ticks 0-1 (fading 2-7) hides the avatar's teleport, the actor's spawn and the game-mode switch, as the
    # other locked sequences' white / gold do, and the first frame shown is the I1 stand's third tick at its eye
    s.at(0, K.ovl(*CS0_MASK))
    s.at(0, K.p('ambient_p1'), (f'execute at {PL} run {snd("cs0_wind")}' if snd('cs0_wind') else None))   # at the listener (HR-46)
    stop_wind = 'stopsound @a[tag=player] * minecraft:item.elytra.flying' if snd('cs0_wind') else None
    s.at(I2_T, stop_wind)
    for t, f in actor_steps('cs0', 0, api.SEQ_LEN['intro'], [(t, -api.CS0_WALK_BACK + 0.075 * (t - 20)) for t in range(20, 100, 12)]):
        s.st(t, ST(0, 0, round(f, 2)), snd('grass_step'))     # the actor's footfalls (lane H3's manifest; the design's 12 t without it)
    # ---- lines 1-10 at api.LINE_AT (their clip events l1..l10)
    for i in range(1, 11):
        assert api.LINE_AT[i][0] == 'intro' and api.LINE_AT[i][1] == e(f'l{i}'), i
        say(s, api.LINE_AT[i][1], i)
    # ---- I3: the petal (a card of the set) brushes her cup 207-212; motes in the air before the lens
    s.at(110, raw('block.amethyst_block.resonate', 0.3, 0.5)).at(118, snd('cs0_petals')).at(205, raw('block.cherry_leaves.step', 0.5, 1.4))
    # ---- I6-I10: the bottle (rock bare 326, pour 359, back 424), the cup to the moon (the chime 490), the drink 612, the cup set
    # down 700 (rock set)
    s.at(e('take_bottle'), rock('bare')).at(e('pour', 7), snd('cs0_pour'))
    # (12-23) the sake itself: a thin pale stream from the bottle's mouth into the cup while both hang still, 360-388
    s.me(e('pour', 8), f'execute positioned ^0.127 ^ ^0.455 run summon minecraft:item_display ~ ~ ~ {{Tags:["{PROP_T}","{PROP_T}_sake"],'
         'item:{id:"minecraft:white_stained_glass",count:1},item_display:"none",brightness:{sky:15,block:13},transformation:{translation:[0f,0.072f,0f],'
         'left_rotation:[0f,0f,0f,1f],scale:[0.012f,0.144f,0.012f],right_rotation:[0f,0f,0f,1f]}}', y=.706)
    s.at(e('pour', 36), f'kill @e[type=minecraft:item_display,tag={PROP_T}_sake]')
    s.at(e('bottle_down', 10), rock('bottle'), snd('cs0_cup'))
    s.at(e('raise', 20), snd('cs0_moon'))
    s.at(e('drink', 12), snd('cs0_sip'))
    s.at(e('cup_down', 12), rock('set'))
    # ---- I11: both hands on the sheathed sword: the chain's sound 758, the light between her fingers from 764 (cards of the set), the
    # white glint at the scabbard's mouth 770 (12-22g: 0.17 b nearer to the lens than the scabbard_mouth anchor, HR(.34, .68, .29): the
    # anchor lies in her fist)
    s.at(e('grip', 2), snd('scab_raise')).at(e('glint'), raw('block.amethyst_block.chime', 0.6, 1.6))
    s.me(e('glint', 6), f'execute positioned ^-0.34 ^ ^0.29 run {K.p("glint", c=api.C_WHITE)}', y=.68)
    # ---- I11-I12: she stands up on the rock (the clip), turns to the actor 830-870 (4.5 deg / t, then exactly)
    turn = mv.turn('turn_pl', f'entity {PLB} feet', 4.5, 'the avatar', right=True)
    for t in range(e('turn'), e('turn', 40)):
        s.at(t, turn)
    s.at(e('turn', 40), FACE_ACTOR)
    # ---- I14: the field (the petals drift, the leaves' sound; a gust over the ears 1000-1020)
    s.st(984, WP(872, 203, 6), K.p('petals_drift')).at(e('l8', 6), snd('cs0_petals'))
    # ---- I15: off the rock 1040-1052 (rock and props gone 1052), the walk f 20.73 -> 13.5 (1052-1148, 0.075 b/t)
    walk = mv.add('walk', [cand(floor_pt(WALK_F), glide(e('stop') - e('walk')))],
                  f'I15 the walk to f {WALK_F} over {e("stop") - e("walk")} t (0.075 b/t)')
    s.at(e('walk'), rock_kill(), api.rig('look/props/none'), FACE_ACTOR, walk)
    for t in range(e('walk'), e('stop'), 12):
        s.at(t, snd('grass_step'))
    # ---- I16: the leap f 13.5 -> 6.5 (1222-1262, apex 10 b): what the push throws up, the wind of it, the fog and the rays (the set), the
    # landing (dust ring, earth, the shake)
    lp = mv.add('leap', [cand(floor_pt(END_F), leap(e('land') - e('leap'), 100))], f'I16 the leap to f {END_F} (apex 10 b)')
    s.at(e('leap'), lp, snd('leap'), raw('entity.breeze.jump', 0.8, 0.7), raw('entity.phantom.swoop', 0.6, 0.8),
         f'execute at {PL} run ' + raw('item.elytra.flying', 0.6, 1.2))
    s.me(e('leap'), K.p('dust_ring', r=8), y=.1)
    s.at(e('land'), stop_wind or 'stopsound @a[tag=player] * minecraft:item.elytra.flying')
    s.me(e('land'), K.p('dust_ring', r=9), y=.1).at(e('land'), snd('land_far'), raw('entity.generic.big_fall', 1.0, 0.7), raw('block.grass.break', 1.0, 0.6),
                                                     raw('block.grass.break', 0.8, 0.8))
    # ---- I18-I20 on the intro_end clip: line 11, the draw (her names on the bar while the registry has them, the glint at the
    # blade tip, the white-lilac crescent), music 1
    assert api.LINE_AT[11] == ('intro_end', ev('intro_end', 'l11'), api.LINE_AT[11][2])
    s.at(api.SKIP_T, api.play('intro_end'), FACE_ACTOR)
    say(s, x('l11'), 11)
    s.at(x('draw', -4), snd('draw_spin'))
    s.at(x('draw'), L.title(*api.TITLE), snd('draw'))
    # the light runs down the blade before her face 1362-1369 (a card of the set); the turn 1380-1390: a white arc from low on her right
    # over to her left, 2 t behind the blade (12-22g: a flat one round her waist ran against the blade, its dust at the lens)
    s.at(x('draw', 6), raw('block.amethyst_block.resonate', 0.5, 1.8))
    s.at(x('stance', 4), raw('entity.player.attack.sweep', 0.8, 0.7))
    # (the four pictures of the kit's white qi_arc, reach 1.6, without its dust and sparks: so near the lens they are grey crumbs)
    for i in range(4):
        o, life = ','.join([f'{num(.012 * i)}f'] * 3), 'life:9,fade:6,hit:6,col2:12632264' if i == 3 else 'life:3,fade:0,hit:-1,col2:-1'
        s.me(x('stance', 7), f'function {api.NS}fx/cardx {{kind:"qi_arcf_{i}",pos:"^ ^ ^",rot:"~180 ~",bb:"fixed",roll:-24,spin:0,s0:"1.44f,1.44f,1.44f",s1:"1.6f,1.6f,1.6f",'
                             f'off:"{o}",move:"{o}",{life},col:16777215,dly:{i},dur:2,pl:0,tg:"rlk_hr_fx_c"}}')
    s.at(1406, raw('entity.phantom.swoop', 0.6, 0.8))
    s.at(x('music'), api.music(1)).at(LOCK['intro'][1] - HB_PRE, K.ovl(*HB_MASK))
    mv.write(W)
    head = ('CS0 intro (hr_design §3.1): 17 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: '
            'line 11, the draw, the stance.')
    stage0 = [f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
              f'summon minecraft:marker {api.xyz(P0, 3)} {{Tags:{tags(STAGE_T)}}}',
              f'execute as {STAGE} at @s facing {api.xyz((api.SEAT_POS[0], P0[1], api.SEAT_POS[2]), 3)} run tp @s ~ ~ ~ ~ 0',
              '# the one avatar teleport: the player (and with them the avatar) to the stage origin, under the',
              '# arrival blindness',
              f'execute as {PL} at {STAGE} run tp @s ~ ~ ~ ~ 0', f'execute as {PL} run function rlk:view/sync']
    write(W, 'intro', s, head, api.SEQ_LEN['intro'], track=tr, skip=True,
          start_head=stage0 + [*stands(tr), L.cam_resend(CS0_RESEND), *actor_spawn('cs0'), api.play('intro')],
          cancel=[stop_wind, KILL_PROPS, *struck, *halo(False)])
    # ---- the skip (the core calls it after api.SKIP_HOLD t of sneak, then sets #sq to SKIP_T - 1: the next tick is I18)
    b18 = tr.shot_at(api.SKIP_T)
    assert b18.t == api.SKIP_T and b18.name.startswith('I18'), b18.name
    W.w('seq/intro/skip', [
        '# The intro skip (@s = the body; hr_design §3.1, v_brief VC 8): the black falls; under it the intro is cleared (a line on',
        '# screen, the wind, the rock and the props, a move in progress, the petal), she stands at f 6.5 facing the actor (the',
        '# landing\'s place) and her model with her (RIG_NOW: the rig\'s own follow runs in the tick\'s stale position, so without',
        '# it she stayed on the rock until the fight began), both cameras are made anew on I18; seq/intro/skipgo then sets #sq to',
        '# 1289 and the next tick plays intro_end from its tick 0. The actor shows its tick 1290 by itself (#cavT cine follows',
        '# #sq). Line 11 (while it has a text) is typed under the black until that has faded.',
        *[c for c in (K.hud('clear'), K.ovl('black', 0, 20, 6), stop_wind) if c], HUD_HOLD, KILL_PROPS,
        *struck, 'execute as @a[tag=player] run function rlk:view/post/clear', mv.add('set_skip', [lost, *S.at_skip(api.SKIP_T)], 'The set as I18 has it'),
        STOP, rock_kill(), api.rig('look/props/none'),
        f'execute {floor_pt(END_F)} run {TP}', FACE_ACTOR, RIG_NOW,
        *skip_cams(tr, b18)])
    mv.write(W)


# =============================================================================================================================
# CS1 — the 60 % cutscene (hr_design §3.2; clip cs1 720) and its skip (-> #sq 566)
HER_F = 9.0                                                          # her mark: 9 b ahead of the actor
# The change to the second phase, 604-720 (cs1_change). A petal comes down before the lens on her, opens and fills the picture (the screen effect
# rlk:cs1_petal, tools/post_fx/cs1_petal.fsh); behind it the field turns red (626) and the camera goes over to the field shot (640). At 650 the picture is
# cut in two (rlk:cs1_cut): the petal inside out, a black bar that burns out, the field with its halves apart, sliding home, still silver - and from her
# row the red runs over it (669-681). From 696 on the effect shows the picture as it is; it goes at 702 (a slow client is some ticks behind).
PETAL_T, FIELD_T, CUT_T, CUT_END = 604, 640, 650, 702
BURST_T = 656                                                        # the first of the 12 pictures of the petals that burst where she stands
CARD_T = f'{PROP_T}_card'                                            # the text displays of the change
KILL_CARDS = f'kill @e[type=minecraft:text_display,tag={PROP_T}]'
# the field shot (ST eye, look), from (tick) to (tick): low behind the player's right shoulder, back and up while the red runs, then still.
# Both figures lie on one line through the middle of the picture at a field of view of 90 and of 70 (at 70 the player's feet are just inside)
FIELD_CAM = [(None, FIELD_T, (0.76, 2.77, -0.81), (2.57, 0.0, 5.29)), (658, 659, (0.74, 2.62, -0.78), (1.40, 0.0, 5.30)), (659, 662, (0.52, 2.38, -0.88), (0.12, 0.0, 4.30)),
             (662, 667, (0.58, 2.37, -1.10), (-0.19, 0.0, 3.95)), (667, 677, (0.72, 2.59, -1.48), (-0.40, 0.0, 4.70)), (677, 686, (0.74, 2.67, -1.64), (-0.27, 0.0, 3.87)),
             (686, 700, (0.68, 2.68, -1.68), (-0.29, 0.0, 3.83))]


# the scene's fixed stage: the player at (875.5, 8), forward = east (yaw -90): the moon stands behind them in the wide shots, the wood before the field shot
CS1_STAGE = [f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
             f'summon minecraft:marker 875.5 {CY} 8.0 {{Tags:{tags(STAGE_T)},Rotation:[-90f,0f]}}',
             f'execute as {PL} at {STAGE} run tp @s ~ ~ ~ ~ 0', f'execute as {PL} run function rlk:view/sync']
K1 = ST(*api.CONTACT['K1'][2])                                       # the blade lock
S2_T = 9                                                             # the cut to the clash (she arrives at 10)
S5_UP = 10.0                                                         # the overhead shot's height over the floor
S5_AIM = [(round(0.05 * math.sin(math.radians(a)), 4), 0.0, round(4.5 + 0.05 * math.cos(math.radians(a)), 4)) for a in (52, 62)]   # its up in the picture: degrees from forward to the right


# CS1 is played on a fixed stage: from the south side the moon of the field stands between the two figures, the slabs left and right of it
CS1_MARKS = ((84, 2.8), (180, 9.0), (220, 6.5), (276, 9.0))          # her mark (f) from this cut on (the shot's own distance between the two)
HER_PARTS = '@e[type=minecraft:item_display,tag=rlk_hr_part]'


def her_jump(s, t, f):
    """Her mark on the stage axis changes to f under the cut at t. The parts of her model take the new place at once: their
    teleport_duration is 0 from the tick before (the client uses the duration it already has) to the tick after."""
    s.at(t - 1, f'execute as {HER_PARTS} run data merge entity @s {{teleport_duration:0}}')
    s.at(t, f'execute {floor_pt(f)} run {TP}', FACE_ACTOR, RIG_NOW)
    s.at(t + 1, f'execute as {HER_PARTS} run data merge entity @s {{teleport_duration:1}}')


def by_her(f):
    """HR(r, u, f) at her mark f, facing the actor, as a stage point: for a shot that opens on the cut her mark changes under."""
    return lambda r, u, fw: ST(-r, u, f - fw)


# the moon of the front shots S7-S9 (view/moon/set: world place, 1.0 = 18 b across) and its own place again; S7_FACE: from a tick on its cards
# stand parallel to the picture (yaw, pitch), so the disc stays round at the edge of it
S7_MOON, MOON_HOME = 'function rlk:view/moon/set {x:916.0d,y:225.7d,z:-21.9d,s:1.4}', 'function rlk:view/moon/home'
S7_FACE = ((276, 99.1, 8.6), (380, 90.5, 8.0), (400, 86.5, 6.0), (406, 82.5, 3.8), (412, 78.5, 2.0), (418, 75.0, 0.2), (424, 71.5, -1.8))

CS1_LENS = ('cs1_clash', 'cs1_close', 'cs1_under')                    # the scene's effects before the petal


def fx_on(name):
    return f'posteffect add {PL} rlk:{name}'


def fx_off(name):
    return f'posteffect remove {PL} rlk:{name}'


def her_mark(mv):
    """m/mark: her at ST(0, 0, 9.0), instantly (mv/ok as the design asks; a stage whose 9-b point is outside the safe disc:
    the nearest mark that passes, last the arena-floor check), facing the actor."""
    return mv.add('mark', [cand(floor_pt(d), TP, ok) for d, ok in ((HER_F, OK), (8.0, OK), (7.0, OK), (HER_F, OKW), (7.0, OKW),
                                                                   (5.0, OKW))],
                  'Her mark 9.0 b before the actor on the stage axis (candidates in order; none passes: she stays)')


def other(tr):
    """The camera the next cut of the track goes to."""
    return B if tr.shots[-1].cam == A else A


def cs1_change_cam(tr):
    """S10 (line 15: under the brim, close; back a little while the petal comes in) and S11, the field (line 16, the cut, the red).
    S10 is seen through the effect rlk:cs1_under, which enlarges the middle of the picture 2.2 times: the brim fills its upper half, below it only
    her mouth, her chin and the sleeve. The brim's edge stands a quarter of a block before the lens: a nearer eye or a bigger nod moves it a lot."""
    tr.cut(500, other(tr), HR(0.07, 1.49, 1.04), HR(0.03, 1.46, 0.3), 'S10 under the brim', ('her',))
    tr.move(607, 619, eye=HR(0.07, 1.50, 1.26), look=HR(0.03, 1.33, 0.3), ease='io')          # (lower: the crown stays above the picture)
    (_, t, eye, look), *way = FIELD_CAM
    tr.cut(t, other(tr), ST(*eye), ST(*look), 'S11 the field', ('her', 'actor?'))
    for t0, t1, eye, look in way:
        tr.move(t0, t1, eye=ST(*eye), look=ST(*look))


def card(tag, pos, text='', scale=1.0, up=0.0, more=''):
    """A text display of the change, turned to the lens, lit by itself; `up` b over its place in the picture."""
    k = num(scale)
    return (f'execute {pos} run summon minecraft:text_display ~ ~ ~ {{Tags:{tags(PROP_T, CARD_T, tag)},billboard:"center",background:0,shadow:0b,line_width:4000,view_range:3f,'
            f'brightness:{{sky:15,block:15}},text:{text or chr(34) * 2},transformation:{{translation:[0f,{num(up)}f,0f],left_rotation:[0f,0f,0f,1f],scale:[{k}f,{k}f,{k}f],'
            f'right_rotation:[0f,0f,0f,1f]}}{more}}}')


def glyphs(*rows):
    """A picture of the font rlk:phase (tools/post_fx/phase.py): rows of two glyphs over each other; E0FE takes back the gap a glyph leaves, E0FF a row."""
    return json.dumps({'text': '\uE0FF'.join(f'{chr(a)}\uE0FE{chr(a + 1)}' for a in rows), 'font': 'rlk:phase', 'color': 'white'})


def cs1_change(s, e):
    """604-720: the screen effects, the red field behind them, the petals round her, the sounds, the music, the short black at the end."""
    fx = lambda how, name: f'posteffect {how} {PL} rlk:{name}'                                       # noqa: E731
    s.at(0, fx('add', 'cs1_petal'), fx('add', 'cs1_cut')).at(2, fx('remove', 'cs1_petal'), fx('remove', 'cs1_cut'))   # their first use makes the client build them: under the white of 0-2
    s.at(PETAL_T, fx('add', 'cs1_petal'))
    s.at(e('recolour'), api.arena_look('crimson'), api.rig('look/phase/p2'))
    s.at(e('slash'), fx('add', 'cs1_cut'), fx('remove', 'cs1_petal')).at(CUT_END, fx('remove', 'cs1_cut'))
    # without the effects (a client that draws its own pipeline) the cut is a white flash before the lens: the effects do not read the picture then
    _, _, eye, look = FIELD_CAM[0]
    n = math.dist(eye, look)
    s.at(CUT_T - 1, card(f'{CARD_T}_w', at_pt(ST(*(a + (b - a) * 0.4 / n for a, b in zip(eye, look)))), '"        "', 12, more=',background:-1')).at(CUT_T + 3, f'kill @e[type=minecraft:text_display,tag={CARD_T}_w]')
    # the petals that burst where she stands, and the ring of violet lightning that closes in on her: a picture a tick
    b, q = f'{CARD_T}_b', f'{CARD_T}_r'
    s.at(BURST_T - 1, card(b, at_pt(ST(0, 0, HER_F - 0.8)), scale=1.5, up=5.2), card(q, at_pt(ST(0, 0, HER_F + 0.6)), scale=1.5))
    for k in range(12):
        s.at(BURST_T + k, f'data modify entity @e[type=minecraft:text_display,tag={b},limit=1] text set value {glyphs(0xE000 + 4 * k, 0xE002 + 4 * k)}')
    for k in range(3):
        s.at(BURST_T + 1 + k, f'data modify entity @e[type=minecraft:text_display,tag={q},limit=1] text set value {glyphs(0xE100 + 2 * k)}')
    s.at(BURST_T + 4, f'kill @e[type=minecraft:text_display,tag={q}]').at(BURST_T + 12, KILL_CARDS)
    # the sounds, near the lens: the light drawn off, a breath, the click of the hilt, the cut and the wind of it, silence, the music
    near_ = ST(0, 1.5, 0)
    for t, name, vol, pitch in ((617, 'block.beacon.deactivate', 0.8, 0.5), (617, 'entity.warden.sonic_charge', 0.2, 0.5), (644, 'entity.breeze.inhale', 0.8, 2.0),
                                (646, 'block.iron_trapdoor.close', 0.25, 2.0), (648, 'entity.player.attack.sweep', 1.0, 0.5), (648, 'item.trident.riptide_3', 0.6, 1.6),
                                (667, 'entity.generic.explode', 0.25, 0.5), (667, 'item.elytra.flying', 0.25, 0.5)):
        s.st(t, near_, raw(name, vol, pitch))
    s.st(648, near_, snd('iai_slash')).at(684, f'stopsound {PL} * minecraft:item.elytra.flying')
    s.at(e('music'), api.music(2)).at(716, K.ovl('black', 2, 4, 3))


def build_cs1(W):
    s, mv = Seq('cs1'), Moves('cs1')
    e = lambda k, d=0: ev('cs1', k, d)                                # noqa: E731
    tr = C.Track('cs1', {'ST': STAGE, 'HR': BODY}, LOCK['cs1'][1], lift=LIFT, over=OVER, her=her_of('cs1'), inside=CAMIN,
                 text=api.CAM_TEXT)
    # S1 holds through her lunge 6-9, both figures whole in the frame over the reeds; S2 opens on the blades meeting (the contact K1 in the
    # middle of the picture), pushes in on the hands and flies back with the shove into the wide shot under the moon: one take 8-83
    tr.cut(0, A, ST(6.6, 1.25, 4.2), ST(0, 1.35, 4.5), 'S1 apart', ('her', 'actor'), full=True)
    tr.cut(S2_T, B, ST(1.32, 1.38, 1.22), ST(0, 1.46, 1.02), 'S2 clash', ('her', 'actor'))
    tr.move(12, 28, eye=ST(0.95, 1.43, 1.1), look=ST(0, 1.46, 1.02), ease='l')
    tr.move(28, 33, eye=ST(7.4, 1.9, 2.2), look=ST(0, 1.6, 3.3), ease='l')
    tr.move(33, 41, eye=ST(10.2, 2.1, 2.3), look=ST(0, 1.75, 4.3), ease='l')
    tr.move(41, 83, eye=ST(10.8, 2.2, 2.35), look=ST(0, 1.85, 4.4), ease='l')
    # S4: the actor's back near on the right, rising out of the crouch; she stands beyond, the hand going to the brim
    tr.cut(84, A, ST(-1.12, 1.5, -0.72), ST(1.85, 1.38, 3.3), 'S4 over the shoulder', ('her', 'actor?'))
    # (HF-B, HB-06) line 13 (110-161) on a close shot of her: the over-the-shoulder shot keeps the beat before it
    tr.cut(110, B, HR(0.32, 1.52, 1.02), HR(0, 1.68, 0), 'S4b her (line 13)', ('her',))
    tr.move(112, 178, eye=HR(0.25, 1.53, 0.9), look=HR(0, 1.7, 0), ease='l')
    # S5: straight down on the field, the stage axis lying across the picture at a slant (she upper left, the actor lower right); the
    # lens turns slowly. She sheathes (200) and takes the bottle (216) here, too small to be seen
    tr.cut(180, A, ST(0, S5_UP, 4.5), ST(*S5_AIM[0]), 'S5 from above', ('her', 'actor'), full=True)
    tr.move(182, 219, look=ST(*S5_AIM[1]), ease='l')
    # S6: behind her right shoulder, the actor small beyond the brim; she turns round to the lens, bowing: the hat sweeps past it
    P = by_her(6.5)
    tr.cut(220, B, P(1.2, 1.62, -0.7), P(-1.5, 1.5, 3.2), 'S6 the brim', ('her', 'actor'))
    # S7: from under the brim the head comes up (284-298), she smiles and holds the bottle out to the lens (300-318)
    P = by_her(HER_F)
    tr.cut(276, A, P(0.24, 1.42, 1.2), P(0, 1.55, 0), 'S7 the bottle', ('her',))
    tr.move(284, 299, eye=P(0.16, 1.44, 1.18), look=P(-0.03, 1.62, 0), ease='l')
    tr.move(299, 322, eye=P(0.02, 1.44, 1.1), look=P(-0.12, 1.6, 0), ease='l')
    tr.move(322, 339, eye=P(0.03, 1.45, 1.15), look=P(-0.12, 1.6, 0), ease='l')
    # S8: the actor alone: the blade flicks up past the face (346-359): the offer refused
    # (an eye nearer than OVER_R to the actor's place would be lifted over the head: 1.05 b at the end)
    tr.cut(340, B, ST(0.32, 1.66, 1.18), ST(-0.1, 1.62, 0), 'S8 the refusal', ('actor',))
    tr.move(342, 378, eye=ST(0.25, 1.65, 1.02), look=ST(-0.1, 1.62, 0), ease='l')
    # S9: one take: the bottle drawn back, she turns away to her right, looks at it, lifts it and drinks, the lens drawing back
    tr.cut(380, A, HR(-0.06, 1.5, 0.98), HR(-0.12, 1.66, 0), 'S9 the drink', ('her',))
    tr.move(392, 424, eye=HR(-0.38, 1.55, 1.08), look=HR(-0.05, 1.54, 0), ease='l')
    tr.move(424, 456, eye=HR(-0.46, 1.6, 1.22), look=HR(-0.02, 1.54, 0), ease='l')
    tr.move(456, 492, eye=HR(-0.6, 1.74, 1.66), look=HR(0, 1.45, 0), ease='l')
    cs1_change_cam(tr)
    TRACKS['cs1'] = tr
    STAGED['cs1'] = [(0, 'ST', HER_F, 'S1 apart'), (10, 'ST', LOCK_F, 'the lock'), (50, 'ST', HER_F, 'landed'),
                     *((t, 'ST', f, 'her mark under the cut') for t, f in CS1_MARKS), (720, 'ST', HER_F, 'the end')]
    mark = her_mark(mv)
    # ---- S1: the white mask (hides the game-mode switch, the move to the stage, the actor's spawn and her placement)
    s.at(0, K.ovl('white', 0, 2, 2), raw('entity.generic.explode', .3, 1.4))
    # ---- S2: the lunge f 9.0 -> 1.5 (6-10), the cut stopped at K1 at 10: the gold flash, arcs 14-22, sparks every 3 t 12-30
    lunge = mv.add('lunge', [cand(floor_pt(d), glide(e('lock') - e('lunge'))) for d in (LOCK_F, LOCK_F + 0.6)], f'S2 the lunge to f {LOCK_F}')
    s.at(e('lunge'), lunge, snd('lunge'))
    for t in range(e('lunge'), e('lock') - 2, 2):                    # (12-22g: not at 8: that one stood in the clash's frame)
        s.me(t, K.p('afterimage', len=20), y=0)
    # the star on the crossed blades, the lens bar, the golden light and the lightning are the post effect cs1_clash (10-33); the particles
    # at K1 are its sparks in the space, few of them. The effects of this scene are made ready once under the white of the first ticks
    s.at(0, *map(fx_on, CS1_LENS)).at(1, *map(fx_off, CS1_LENS))
    s.at(e('lock'), fx_on('cs1_clash'), snd('blade_lock')).at(e('leap'), fx_off('cs1_clash'))
    s.at(e('lock'), api.music(0))                                    # the fight's music ends on the blow
    # the lens of the near shots: on from S4 to the end of S9, but not in the shot from above; S10 has a longer one of its own
    s.at(84, fx_on('cs1_close')).at(180, fx_off('cs1_close')).at(220, fx_on('cs1_close'))
    s.at(500, fx_off('cs1_close'), fx_on('cs1_under')).at(next(t for t, _cam, _name in tr.cuts() if t > 500), fx_off('cs1_under'))
    # (round Y) the impact of a 1.7 b/t lunge: sparks from the contact tick, the heavy clash under the lock's ring
    s.st(e('lock'), K1, K.p('clash_spark'))
    for c in CLASH_HEAVY:
        s.st(e('lock'), K1, c)
    for t in range(e('lock', 4), e('push', 1), 4):
        s.st(t, K1, K.p('clash_spark'))
    s.at(e('lock', 4), snd('arc_crackle')).at(e('lock', 8), snd('arc_crackle'))
    # ---- S3: shoved off 30-34, the leap back f 1.5 -> 9.0 (34-50, apex 1.2 b), lands low
    back = mv.add('back', [cand(floor_pt(d), leap(e('land') - e('leap'), 12), ok) for d, ok in ((HER_F, OK), (8.0, OK), (7.0, OK),
                                                                                             (HER_F, OKW), (7.0, OKW), (5.0, OKW))],
                  'S3 the leap back to her mark (apex 1.2 b)')
    s.at(e('push', -2), raw('entity.breeze.wind_burst', .6, .8))      # the lens flies back with the shove
    s.at(e('push', 2), snd('thrown')).at(e('leap'), back).at(e('land'), snd('land_grass'), raw('block.wool.hit', .5, .5), FACE_ACTOR)
    # ---- S7-S9 look east, S10 on as before: the moon stands upper left behind her from the cut at 276 to the cut at 500
    s.at(276, S7_MOON).at(500, MOON_HOME)
    for t, yaw, pitch in S7_FACE:
        s.at(t, *moon_face((916.0, 225.7, -21.9), yaw, pitch))
    # ---- her mark changes under the cuts of S4, S5, S6 and S7
    for t, f in CS1_MARKS:
        her_jump(s, t, f)
    # ---- S4: line 13; S5: the grass (petals on the wind, a few dark leaves); she sheathes and takes the bottle off screen
    for i in (13, 14, 15, 16):
        assert api.LINE_AT[i][:2] == ('cs1', e(f'l{i}')), i
        say(s, e(f'l{i}'), i)
    s.st(180, ST(0, 0.8, 4.5), K.p('petals_wind')).st(200, ST(0, 0.8, 4.5), K.p('petals_wind'))
    s.st(186, ST(0, 4.0, 4.5), K.p('leaves_dark', n=8))
    # ---- S6: the turn under the hat (238); S8: the blade past the actor's face (353); S9: she drinks from the bottle (464, 478); S10: the
    # props gone 500, the sleeve over her mouth (573, 581)
    s.at(238, raw('entity.breeze.wind_burst', .3, .7)).at(353, raw('entity.player.attack.sweep', .5, .8))
    s.at(573, raw('block.wool.step', .5, .5)).at(581, raw('block.wool.step', .5, .5))
    s.at(e('drink', 6), snd('cs0_sip')).at(e('drink', 20), snd('cs0_sip'))     # (HI) the kit's sip, was a raw stand-in
    s.at(e('props_off'), api.rig('look/props/none'))
    cs1_change(s, e)
    head = ('CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; '
            'locked 0-720, skippable 40-560 -> 566.')
    write(W, 'cs1', s, head, api.SEQ_LEN['cs1'], track=tr, skip=True,
          start_head=[*CS1_STAGE, 'scoreboard players set #mbNoLeash mb 1', STOP, mark, FACE_ACTOR, RIG_NOW, *stands(tr),
                      *actor_spawn('cs1'), api.play('cs1')],
          cancel=[KILL_PROPS, KILL_CARDS])
    # ---- the skip (the core counts the hold, calls this, then sets #sq to 565: the next tick is 566, inside S10)
    to = api.SKIP['cs1']['to']
    s10 = tr.shot_at(to)
    assert s10.name.startswith('S10') and all(m[0] > to + C.PRE for m in s10.moves), s10.name
    # (the pose of `to` is given here and once more at `to`: the next key glides, and a client that reads two ticks at once would glide from the old pose)
    seek = [f'function {api.NS}rig/c/cs1/k/{to}', f'scoreboard players set @s {RIG_T} {to - 1}'] if api.rig_real() else []
    W.w('seq/cs1/skip', [
        '# The CS1 skip (@s = the body; hr_design §3.2): the black falls; under it a line on screen and the petals go, she stands on her',
        f'# mark facing the actor with the sword sheathed, the hat on and the bottle gone (the state of tick {to}), her clip is',
        f'# moved to tick {to - 1} (the rig shows {to} at the next rig/tick: the clip keys every part there), her model put at the',
        f'# mark now (RIG_NOW), both cameras made anew on S10; seq/cs1/skipgo then sets #sq to {to - 1}. Line 15, line 16 and the',
        '# slash follow.',
        *[c for c in (K.hud('clear'), K.ovl('black', 0, 20, 6)) if c], HUD_HOLD, KILL_PROPS, STOP, mark, FACE_ACTOR,
        RIG_NOW, fx_off('cs1_close'), held_only(fx_on('cs1_under')), MOON_HOME,
        api.rig('look/sword/sheathed'), api.rig('look/hat/worn'), api.rig('look/scabbard/hip'), api.rig('look/props/none'),
        api.rig('look/face/smile'), *seek,
        *skip_cams(tr, s10)])
    mv.write(W)


# =============================================================================================================================
# The lead-ins (hr_design §3.3): in the fight, not locked; she faces the player every tick
def build_lead60(W):
    s = Seq('lead60')
    e = lambda k, d=0: ev('lead60', k, d)                             # noqa: E731
    assert (e('rise'), e('stand'), e('brim')) == (0, 20, 40)
    # 0: the gauge back to 5 / 5 (the core arms it at this tick; the refill's effect and sound are the sequence's)
    s.at(0, snd('shield_refill')).me(0, K.p('shield_refill'))
    for t in range(1, api.SEQ_LEN['lead60'] + 1):
        s.at(t, api.rig('face/track'))
    head = 'lead60 (hr_design §3.3; after CS1): the gauge full, she straightens, the hand to the brim; G1 at its end. Not locked.'
    write(W, 'lead60', s, head, api.SEQ_LEN['lead60'], start_head=[api.play('lead60'), K.hud('warn', on=0)])


BACK_STEP, BACK_TO = 0.12, 10.0                                      # lead5: she backs off 0.12 b/t to 10 b


def warn_lines():
    """The warning banner while the gauntlet's fail is lethal (the core's #warn hr)."""
    w = K.hud('warn', on=1)
    return [f'execute if score #warn {OBJ} matches 1 run {w}'] if w else []


def build_lead5(W):
    s, mv = Seq('lead5'), Moves('lead5')
    e = lambda k, d=0: ev('lead5', k, d)                              # noqa: E731
    assert (e('stagger'), e('back'), e('refill'), e('glow'), e('brim')) == (0, 8, 60, 84, 100)
    step = mv.add('back', [DIST, f'execute if score #mbDist mb matches {round(BACK_TO * 10)}.. run return 0',
                           cand(f'at @s facing entity {PLB} feet rotated ~180 0 positioned ^ ^ ^{num(BACK_STEP)} positioned ~ {CY} ~',
                                TP, OK)],
                  f'One step of the retreat: {BACK_STEP} b away from the player while nearer than {BACK_TO} b (mv/ok)')
    for t in range(1, api.SEQ_LEN['lead5'] + 1):
        s.at(t, api.rig('face/track'))
    for t in range(e('back'), e('refill')):
        s.at(t, step)
    s.at(e('refill'), sig('refill'), snd('shield_refill'), *warn_lines()).me(e('refill'), K.p('shield_refill'))
    s.at(e('glow'), api.rig('look/blade/lilac')).at(e('glow', 14), api.rig('look/blade/off'))
    mv.write(W)
    head = ('lead5 (hr_design §3.3; the 5 % floor): the stagger, she backs off to 10 b, the gauge refilled (+ the banner), the '
            'glow, the hand to the brim; G2 at its end. Not locked.')
    write(W, 'lead5', s, head, api.SEQ_LEN['lead5'], start_head=[api.play('lead5'), K.hud('warn', on=0)],
          cancel=[])


def build_lead_re(W):
    s, mv = Seq('lead_re'), Moves('lead_re')
    e = lambda k, d=0: ev('lead_re', k, d)                            # noqa: E731
    assert (e('refill'), e('brim')) == (10, 44)
    place = mv.add('place', [DIST, 'execute if score #mbDist mb matches 70..90 run return 0']
                   + [cand(near(d), glide(8), OK) for d in (8.0, 7.0, 6.0, 9.0, 10.0)],
                   'Her place 8 b from the player on her line to them (already 7-9 b away: she stays; mv/ok)')
    s.at(0, place)
    for t in range(1, api.SEQ_LEN['lead_re'] + 1):
        s.at(t, api.rig('face/track'))
    s.at(e('refill'), sig('refill'), snd('shield_refill'), *warn_lines()).me(e('refill'), K.p('shield_refill'))
    for g in api.SEQ_ARGS['lead_re']['g']:
        W.w(f'seq/lead_re/g/{g}', [f'# lead_re {{g:"{g}"}}: the gauntlet it leads into.', sset('#sq_g', {'a8': 8, 'a13': 13}[g])])
    mv.write(W)
    head = ('lead_re {g:"a8"|"a13"} (hr_design §3.3; a restart after a pause / the revive): she stands 8 b away, the refill '
            '(+ the banner), the hand to the brim; the gauntlet g at its end. Not locked.')
    # the gauntlet arg is dispatched through storage to static references (check_mboss_pack resolves a $(...) function
    # reference only as a numeric family)
    write(W, 'lead_re', s, head, api.SEQ_LEN['lead_re'], macro=True,
          start_head=[sset('#sq_g', 0), f'$data modify storage rlk:{OBJ} seq.g set value "$(g)"']
          + [f'execute if data storage rlk:{OBJ} seq{{g:"{g}"}} run function {SEQ}/lead_re/g/{g}' for g in api.SEQ_ARGS['lead_re']['g']]
          + [api.play('lead_re'), K.hud('warn', on=0)])


# =============================================================================================================================
# The repel counter repel {at:60|5} (hr_design §3.4; clip repel 140): locked, the bars stay on
KR = ST(*api.CONTACT['KR'][2])
CLOD_T, LEG_T = 'rlk_hr_clod', 'rlk_hr_legl'
KILL_LOOSE = f'kill @e[type=minecraft:block_display,tag={CLOD_T}]', f'kill @e[type=minecraft:text_display,tag={LEG_T}]'
AT_STAGE = at_pt(ST(0, 0, 0)) + ' rotated ~ 0'


def quat_of(ex, ey, ez):
    """The quaternion (x y z w) of the turn that takes the axes to ex, ey, ez."""
    m = [[ex[k], ey[k], ez[k]] for k in range(3)]
    w = math.sqrt(max(0.0, 1 + m[0][0] + m[1][1] + m[2][2])) / 2
    if w > 1e-3:
        return (m[2][1] - m[1][2]) / (4 * w), (m[0][2] - m[2][0]) / (4 * w), (m[1][0] - m[0][1]) / (4 * w), w
    k = max(range(3), key=lambda n: m[n][n])
    a, b = (k + 1) % 3, (k + 2) % 3
    q = [0.0] * 4
    q[k] = math.sqrt(max(0.0, 1 + m[k][k] - m[a][a] - m[b][b])) / 2
    q[a], q[b], q[3] = (m[a][k] + m[k][a]) / (4 * q[k]), (m[b][k] + m[k][b]) / (4 * q[k]), (m[b][a] - m[a][b]) / (4 * q[k])
    return tuple(q)


def xf(t, q, sc):
    f = lambda v: '[' + ','.join(f'{x:.4f}f' for x in v) + ']'         # noqa: E731
    return f'transformation:{{translation:{f(t)},left_rotation:{f(q)},scale:{f(sc)},right_rotation:[0f,0f,0f,1f]}}'


# Clods of earth thrown up where she hits the ground (stage frame r, u, f): (where they hang, size, turn about the vertical)
CLODS = (((.55, 1.42, 2.2), .11, 20), ((-.5, 1.7, 2.7), .16, 50), ((.3, 1.86, 3.3), .13, 75), ((.62, .62, 2.62), .09, 10), ((-.9, 1.1, 1.75), .14, 35), ((.2, 1.05, 1.72), .07, 60),
         ((.5, 1.95, 2.75), .08, 15), ((-.4, .85, 3.5), .12, 80))


def clods(s, t, t_go, t_end):
    """They fly up at t, hang (nearly) still until t_go, and are blown on with her."""
    cc = lambda p, z, a, up=0.0: xf((-p[0], p[1] + up, p[2]), quat_of((math.cos(math.radians(a)), 0, -math.sin(math.radians(a))), (0, 1, 0), (math.sin(math.radians(a)), 0, math.cos(math.radians(a)))),
                                    (z, z * .8, z))                   # noqa: E731
    for i, (p, z, a) in enumerate(CLODS):
        me = f'@e[type=minecraft:block_display,tag={CLOD_T}{i},limit=1]'
        s.at(t, f'execute {AT_STAGE} run summon minecraft:block_display ~ ~ ~ {{Tags:{tags(CLOD_T, f"{CLOD_T}{i}")},block_state:{{id:"minecraft:{("coarse_dirt", "mud", "rooted_dirt")[i % 3]}"}},'
                f'brightness:{{sky:9,block:7}},view_range:2f,interpolation_duration:0,{cc((p[0] * .4, .02, 3.0 + (p[2] - 3.0) * .3), z, a)}}}')
        s.at(t + 1, f'data merge entity {me} {{start_interpolation:0,interpolation_duration:11,{cc(p, z, a + 70)}}}')
        s.at(t + 12, f'data merge entity {me} {{start_interpolation:0,interpolation_duration:{t_go - t - 12},{cc(p, z, a + 84, -.1)}}}')
        s.at(t_go, f'data merge entity {me} {{start_interpolation:0,interpolation_duration:6,{cc((p[0] * 1.6, max(.1, p[1] - .5), p[2] + 3.4), z, a + 240)}}}')
    s.at(t, f'execute {AT_STAGE} run tp @e[type=minecraft:block_display,tag={CLOD_T}] ~ ~ ~ ~ 0')
    s.at(t_end, KILL_LOOSE[0])


def poles(s, t, t_end, places, tall=7.0):
    """Black poles of the grove, `tall` b high, before the lens (stage frame: r, f, thickness, lean in degrees)."""
    for i, (r, f, w, a) in enumerate(places):
        q = (math.sin(math.radians(a / 2)), 0.0, 0.0, math.cos(math.radians(a / 2)))
        s.at(t, f'execute {AT_STAGE} run summon minecraft:block_display ~ ~ ~ {{Tags:{tags(CLOD_T, f"{CLOD_T}p{i}")},block_state:{{id:"minecraft:polished_blackstone"}},'
                f'brightness:{{sky:6,block:0}},view_range:2f,{xf((-r - w / 2, -.1, f), q, (w, tall, w))}}}')
    s.at(t, f'execute {AT_STAGE} run tp @e[type=minecraft:block_display,tag={CLOD_T}] ~ ~ ~ ~ 0')
    s.at(t_end, KILL_LOOSE[0])


# E15 (r, f, thickness, lean): seven poles between her and the great moon, 7-12 b from the lens
MOON_POLES = ((-15.95, 5.19, 0.26, 2.0), (-12.66, 7.13, 0.17, -1.5), (-12.87, 11.22, 0.22, 1.0), (-9.6, 11.54, 0.13, -2.5), (-11.41, 17.11, 0.24, 2.5), (-8.27, 17.04, 0.24, -1.0), (-6.79, 16.74, 0.17, 3.0))


# The light in the actor's kicking leg: two soft beams along the thigh and the shin (glyph BEAM of the skill font, 4 x 2 b), before the leg as the
# lens at r > 0 sees it, and the leg itself bright with a pale blue line round it. (hip, knee, foot) on the stage
BEAM = 0xEF73
LEG_UP = ((.18, .74, .92), (.16, .98, 1.24), (.14, .56, 1.17))
LEG_OUT = ((.16, .80, 1.32), (.13, 1.04, 1.60), (-.02, 1.26, 1.85))


LEGS = ['@e[type=minecraft:item_display,tag=rlk_cine_right_%s,limit=1]' % p for p in ('leg', 'shin')]
# (also in the cancel of repel: at 5 % the scene ends in the tick of the kick and the actor stays for the ending)
LEG_OFF = [f'data merge entity {p} {{Glowing:0b,brightness:{{sky:15,block:13}}}}' for p in LEGS]


def leg_light(s, t, t_go, t_end):
    s.at(t, *[f'data merge entity {p} {{Glowing:1b,glow_color_override:10082790,brightness:{{sky:15,block:15}}}}' for p in LEGS])
    s.at(t_end, *LEG_OFF)

    def seg(a, b, wide, near):
        a, b = [(-(p[0] + near), p[1], p[2]) for p in (a, b)]          # (the display's x is the stage's left)
        d = [y - x for x, y in zip(a, b)]
        ln = math.hypot(*d)
        ex, ez = [v / ln for v in d], (-1.0, 0.0, 0.0)                 # its front to the lens
        k = ex[0] * ez[0]
        ez = [z - k * x for z, x in zip(ez, ex)]
        n = math.hypot(*ez)
        ez = [v / n for v in ez]
        ey = [ez[1] * ex[2] - ez[2] * ex[1], ez[2] * ex[0] - ez[0] * ex[2], ez[0] * ex[1] - ez[1] * ex[0]]
        return xf([(x + y) / 2 for x, y in zip(a, b)], quat_of(ex, ey, ez), (ln * 1.5 / 4, wide / 1.0, 1))

    for i, (wide, near, col, op) in enumerate(((.85, .10, '#63CFF2', 96), (.34, .14, '#C9F4FF', 200))):
        for j in (0, 1):
            tag, up, out = f'{LEG_T}{i}{j}', LEG_UP[j:j + 2], LEG_OUT[j:j + 2]
            text = f'{{text:"\\u{BEAM:04X}",font:"rlk:skfx",color:"{col}"}}'
            me = f'@e[type=minecraft:text_display,tag={tag},limit=1]'
            s.at(t, f'execute {AT_STAGE} run summon minecraft:text_display ~ ~ ~ {{Tags:{tags(LEG_T, tag)},billboard:"fixed",background:0,text_opacity:26b,brightness:{{sky:15,block:15}},view_range:2f,'
                    f'line_width:1000,interpolation_duration:0,text:{text},{seg(*up, wide * .5, near)}}}')
            s.at(t + 1, f'data merge entity {me} {{start_interpolation:0,interpolation_duration:6,text_opacity:{op - 256 if op > 127 else op}b,{seg(*up, wide, near)}}}')
            s.at(t_go, f'data merge entity {me} {{start_interpolation:0,interpolation_duration:2,{seg(*out, wide * 1.2, near)}}}')
    s.at(t, f'execute {AT_STAGE} run tp @e[type=minecraft:text_display,tag={LEG_T}] ~ ~ ~ ~ 0')
    s.at(t_end, KILL_LOOSE[1])


def build_repel(W):
    s, mv = Seq('repel'), Moves('repel')
    e = lambda k, d=0: ev('repel', k, d)                              # noqa: E731
    assert [e(k) for k in api.COUNTER_EV] == [49, 101, 129]
    at60 = f'if score #sq_at {OBJ} matches 60'
    at5 = f'if score #sq_at {OBJ} matches 5'
    tr = C.Track('repel', {'ST': STAGE, 'HR': BODY}, LOCK['repel'][1], lift=LIFT, over=OVER, her=her_of('repel'), inside=CAMIN,
                 text=api.CAM_TEXT)
    # R0-R5 one shot from the actor's left, he near at the right, she at the left: as close to the crossed blades as the two heads allow;
    # out and round with the grab (24-36); in on the hat for the hilt (42-48: KH over the middle of the picture, where the light of the hit is:
    # CEN of clash_hilt.fsh)
    tr.cut(0, A, ST(-1.0, 1.5, 0.4), KR, 'R0 deflect / R1 blade lock / R2 the grab / R3 hat strike / R4 two cuts', ('her', 'actor'))
    tr.move(4, 23, eye=ST(-0.88, 1.47, 0.44), look=KR)
    tr.move(24, 36, eye=ST(-1.65, 1.25, 0.62), look=ST(0, 1.5, 0.75), ease='io')
    tr.move(42, 48, eye=ST(-1.5, 1.45, 0.5), look=ST(0, api.CONTACT['KH'][2][1] - 0.4, api.CONTACT['KH'][2][2]), ease='io')
    # R4 (round X: the actor hops back to f -0.7 and cuts from a sword's reach, then passes her right side 1 b off, between her and the
    # lens): the same side, back as the two part
    tr.move(53, 65, eye=ST(-2.3, 1.35, 1.0), look=ST(0, 1.2, 0.8), ease='io')
    # R5: he passes close before the lens, and with him the view changes to their front: back to back, his face to the lens, she behind his
    # shoulder; R6 in the same shot: down and back to his right while she comes over the shoulder into the lens
    tr.cut(66, B, ST(0.05, 1.25, 3.0), ST(-0.12, 1.2, 1.2), 'R5 back to back / R6 the throw', ('actor',))
    tr.move(67, 77, eye=ST(0.12, 1.22, 3.08), look=ST(-0.12, 1.2, 1.2))
    tr.move(78, 88, eye=ST(1.1, 0.7, 4.15), look=ST(-0.05, 1.0, 1.6), ease='io')
    tr.move(89, 100, eye=ST(1.2, 0.65, 4.0), look=ST(0, 0.95, 1.8))
    # R7 / R8: from the actor's right, both side-on, close: he at the left, the crown of her hat in the middle, where the kick lands (KK)
    tr.cut(102, A, ST(1.45, 0.95, 1.95), ST(0, 1.1, 1.95), 'R7 she hangs in the air, R8 the kick', ('actor',))
    tr.move(104, 118, eye=ST(1.28, 0.92, 1.95), look=ST(0, 1.1, 1.97), ease='io')
    tr.move(118, 128, eye=ST(1.2, 0.92, 1.95), look=ST(0, 1.1, 1.98))
    tr.cut(132, B, ST(-2.9, 1.9, -2.4), ST(0, 1.0, 4.0), 'R9 apart (60 % only)', ('her', 'actor'))
    TRACKS['repel'] = tr
    STAGED['repel'] = [(6, 'ST', REPEL_F, 'the lock'), (36, 'ST', 1.1, 'the grab'), (68, 'ST', 1.2, 'back to back'),
                       (101, 'ST', 3.0, 'on her back'), (135, 'ST', 8.0, 'kicked away (60 %)'), (140, 'ST', HER_F, 'the hand-back (60 %)')]
    fx = Post(s)
    # ---- R0: she drops onto the raised blade: 1 b above ST(0, 0, REPEL_F0) at tick 0, down to f REPEL_F by 6; under a white of two ticks, then
    # the light of the clash; the picture is tilted, the other way from the grab on
    drop = mv.add('drop', [cand(floor_pt(REPEL_F0), 'tp @s ~ ~1 ~')], f'R0 her place at tick 0: 1 b above ST(0, 0, {REPEL_F0}), the dive\'s end')
    land = mv.add('land', [cand(floor_pt(d), glide(6)) for d in (REPEL_F, REPEL_F + 0.5)], f'R0 down onto the blade: f {REPEL_F} by tick 6')
    s.at(0, K.ovl('white', 0, 1, 2), snd('deflect'))
    fx.look(1, 'talk_wide', 'tilt_lock')
    fx.clash(1, 'clash_open', 22)
    # ---- R1: the blade lock (sparks every 3 t, the blade ticks 8 / 16); R2: her sword wrist seized 36, f 1.1 (30-36)
    fx.clash(6, 'clash_lock', 20)
    for t in range(4, 26, 3):
        s.st(t, KR, K.p('clash_spark'))
    s.at(8, snd('blade_tick')).at(16, snd('blade_tick'))
    s.at(30, mv.add('in', [cand(floor_pt(1.1), glide(6))], 'R2 she is pulled to f 1.1')).at(e('grab'), snd('grabbed'))
    # ---- R3: the hilt on her hat crown at 49, hp1
    fx.clash(e('strike'), 'clash_hilt', 16)
    s.st(e('strike'), ST(*api.CONTACT['KH'][2]), K.p('clash_spark')).at(e('strike'), sig('hp1'), snd('hat_clash'))
    # ---- R4: the actor's two cuts (56 rising, 62 level), she staggers to f 1.2; the picture comes level.
    # 12-22f: the light lies on the way of the actor's own blade (53-56 up from the lower left, 61-64 past her)
    fx.look(52, 'talk_wide', 'tilt_back')
    fx.look(66, 'talk_wide')
    cut_at = ST(0, 1.2, 1.0)
    s.st(e('cut1'), cut_at, raw('entity.player.attack.sweep', 0.7, 1.2)).st(e('cut2'), cut_at, raw('entity.player.attack.sweep', 0.7, 1.4))
    actor_cut(s, 'rc1', 'repel', e('cut1', -3), e('cut1'), ST(-2.8, 1.38, 0.7))
    actor_cut(s, 'rc2', 'repel', e('cut2', -1), e('cut2', 2), ST(-3.4, 1.4, 1.0))
    s.st(e('cut1'), ST(0, 1.25, 0.95), K.p('clash_spark')).st(e('cut2', 1), ST(-.2, 1.15, 1.1), K.p('clash_spark'))
    s.at(e('cut1'), mv.add('stagger', [cand(floor_pt(1.2), glide(8))], 'R4 she staggers to f 1.2'))
    # ---- R5: back to back (the step 68); R6: thrown over the actor's shoulder 78 -> on her back at f 3.0 at 101, the dust ring, clods of
    # earth, hp2. Her root stays on the ground: her clip carries her pelvis over the actor's right shoulder, the actor's hands on her sword
    # forearm to 96
    s.st(68, ST(0, 0, 1.8), snd('step_light'))
    toss = mv.add('toss', [cand(floor_pt(d), glide(e('land') - e('throw'))) for d in (3.0, 2.4)],
                  'R6 the throw: over the actor\'s shoulder to f 3.0')
    s.at(e('throw'), toss, snd('thrown'))
    s.me(e('land'), K.p('dust_ring', r=15), y=.1).at(e('land'), sig('hp2'), snd('land_back'))
    clods(s, e('land'), e('kick'), e('kick', 8))
    # ---- R7: she bounces and hangs in the air before the actor's raised knee (the petal burst at 5 % only), the light gathers in his leg; R8: the
    # kick at 129 (at 5 % it kills her in this tick, and the ending starts under its white), hp3; she flies back to f 8.0 by 135 (60 %)
    burst = K.p('petal_burst', r=10)
    s.at(110, gate(at5, [(f'execute positioned ~ ~0.3 ~ run {burst}' if burst else None), snd('petal_break')]))
    s.st(112, KR, raw('block.beacon.ambient', 0.6, 1.7)).st(e('float'), KR, raw('block.amethyst_block.resonate', 0.6, 0.7))
    leg_light(s, 112, e('kick', -2), e('kick', 3))
    s.at(e('kick'), gate(at60, f'posteffect add {PL} rlk:clash_kick')).at(e('kick', 14), f'posteffect remove {PL} rlk:clash_kick' if e('kick', 14) <= LOCK['repel'][1] else None)
    slide = mv.add('slide', [cand(floor_pt(d), glide(6)) for d in (8.0, 7.0, 6.0)], 'R8 kicked away: she flies to f 8.0 by 135 (60 %)')
    s.at(e('kick'), snd('kick'), gate(at60, slide), sig('hp3'))
    # the lethal kick (5 %): the core kills her on hp3 in this tick (death_start -> core/stop_all -> this cancel -> the
    # ending's start): the actor is kept for the ending (lane H3: repel 129 = ending 0, no new spawn)
    if api.actor_ready():
        s.at(e('kick'), f'execute {at5} unless score {CX_FP} {OBJ} matches 1 run {sset(KEEP_FP, 1)}')
    # ---- R9 (60 % only): she comes down on her feet and stands at f 9.0 (135-140), the actor lands 139
    up = mv.add('up', [cand(floor_pt(d), glide(5), ok) for d, ok in ((HER_F, OK), (HER_F, OKW), (8.0, OKW))],
                'R9 to her feet at f 9.0 (135-140)')
    s.at(135, up).st(139, ST(0, 0, 0), snd('land_grass')).at(e('end'), FACE_ACTOR)     # (HI) the kit's landing, was raw
    s.at(LOCK['repel'][1] - HB_PRE, K.ovl(*HB_MASK))                    # (round W) the hand-back under a short black
    s.at(LOCK['repel'][1], *roots(False))                               # (under it; before fin, which kills the stage marker)
    mv.stage(api.STAGE_FMAX['repel'])
    mv.write(W)
    head = ('repel {at:60|5} (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, '
            'the throw, the kick; HP steps at 49 / 101 / 129; locked 0-140, the bars on.')
    write(W, 'repel', s, head, api.SEQ_LEN['repel'], macro=True, track=tr, keep=True,
          start_head=[f'$scoreboard players set #sq_at {OBJ} $(at)', sset(KEEP_FP, 0), mv.ref('stage'), *roots(True), 'scoreboard players set #mbNoLeash mb 1', STOP,
                      drop, FACE_ACTOR, RIG_NOW, land, *stands(tr), *actor_spawn('repel'), api.play('repel')],
          cancel=[KILL_PROPS, *KILL_LOOSE, *LEG_OFF], cancel_first=roots(False))


# =============================================================================================================================
# The ending (hr_design §3.5; clip ending 1372 = H) and its tail (scarlet/: no coda): the H pose held, the black at
# H + END_TAIL['black'], the hand-back under it at H + END_TAIL['release'], #sqdone at H + END_TAIL['len']; the framework's
# death finish follows under the black
SEAM_CUT = ('white', 0, 2, 1)      # the opening cut (ovl g, in, hold, out): fully white over ticks 0-1, out at 2
# The stage of the ending: always this spot of the field (x, z, yaw of its forward), whatever the fight left the two at (the cut is under
# the white). Every camera of the fight stands at r > 0 and looks past the two to the moon side; the actor left, she right
END_P0, END_YAW = (875.0, 10.0), -78.0
LAND_F = 9.0                       # her place in the talk: 9 b from the stage origin toward the moon (ST2)
END_NEAR = 4.5                     # E16: she walks in to 4.5 b
KE2, KE5 = ST(*api.CONTACT['KE2'][2]), ST(*api.CONTACT['KE5'][2])
E16_D = 1.75                                       # (HF-B) E16: the lens before her face, b


def end_xyz(r, u, f, frame='ST'):
    """A point of the ending's stage in the world (ST2: the same origin facing the moon)."""
    a = math.radians(END_YAW) if frame == 'ST' else math.atan2(-(api.MOON_POS[0] - END_P0[0]), api.MOON_POS[2] - END_P0[1])
    fx, fz = -math.sin(a), math.cos(a)
    return END_P0[0] + fx * f - fz * r, CY + u, END_P0[1] + fz * f + fx * r


def moon_at(x, y, z, width):
    """The field's moon with its middle at a world point, `width` b across (view/moon/set; mboss/cam/release brings it home)."""
    return f'function rlk:view/moon/set {{x:{x:.2f}d,y:{y:.2f}d,z:{z:.2f}d,s:{width / 18:.3f}}}'


def moon_face(p, yaw, pitch):
    """The moon's cards that stand at the world point p turned to face (yaw, pitch); view/moon/set turns them to the middle of the arena, upright.
    A moon that is not there (at home: nobody is held) stays where it is."""
    at = f'execute positioned {p[0]:.2f} {p[1]:.2f} {p[2]:.2f} rotated {yaw:.2f} {pitch:.2f} as @e[type=minecraft:text_display,tag=rlk_fc_'
    return [at + 'moon,distance=..1] run tp @s ~ ~ ~ ~ ~', at + 'halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~']


def moon_view(tr, t, x, y, width, dist=40.0):
    """The moon where the shot of tick t shows it at (x, y) of the picture (0 0 = its upper left), `width` of the picture wide, at a field of
    view of 90 (the angles stay at another one). Its cards stand parallel to the picture, so the disc is round away from the middle too."""
    eye, look = (end_xyz(*tr.nominal(q, t)[1:], frame=tr.nominal(q, t)[0]) for q in tr.shot_at(t).at(t))
    d = [b - a for a, b in zip(eye, look)]
    n = math.sqrt(sum(v * v for v in d))
    f = [v / n for v in d]
    h = math.hypot(f[0], f[2])
    rt = (-f[2] / h, 0.0, f[0] / h)
    up = (-f[0] * f[1] / h, h, -f[2] * f[1] / h)
    a, b = (x - 0.5) * 32 / 9, (0.5 - y) * 2
    p = [e + dist * (f[i] + a * rt[i] + b * up[i]) for i, e in enumerate(eye)]
    return [moon_at(*p, 32 / 9 * width * dist), *moon_face(p, math.degrees(math.atan2(f[0], -f[2])), math.degrees(math.asin(f[1])))]




def moon_far():
    """The moon out of the picture (the shots with a sky of their own)."""
    return moon_at(*api.MOON_POS, 0.2)


def snap_parts(on):
    """Her parts and the actor's jump at a cut instead of gliding there for a tick (they follow a placement over teleport_duration 1)."""
    return [f'execute as @e[type=minecraft:item_display,tag={g}] run data merge entity @s {{teleport_duration:{0 if on else 1}}}' for g in ('rlk_hr_part', 'rlk_cine_part')]


def actor_stage2():
    """The actor's root and parts on ST2, at once (char/cine/face would turn it over 12 ticks)."""
    if not api.actor_ready():
        return []
    root = '@e[type=minecraft:marker,tag=rlk_cine_root,limit=1]'
    return [f'execute as {root} at {STAGE2} rotated as {STAGE2} run tp @s ~ ~ ~ ~ 0',
            f'execute at {root} rotated as {root} run tp @e[type=minecraft:item_display,tag=rlk_cine_part] ~ ~ ~ ~ 0']


def vanish(lo, hi):
    """The actor's sword goes out between the points lo and hi: it is gone at once, splinters of light rise from where it was."""
    out = ['execute as @e[type=minecraft:item_display,tag=rlk_cine_weapon] run data merge entity @s {view_range:0f}']
    for i in range(14):
        u = i / 13
        p = [a + (b - a) * u for a, b in zip(lo[1:], hi[1:])]
        side = 0.06 * (-1) ** i
        out.append(f'execute {at_pt(("ST2", p[0] + side, p[1], p[2]))} run particle minecraft:end_rod ~ ~ ~ {num(0.35 * side / 0.06)} {num(1.0 + 0.5 * (i % 3))} {num(0.2 * (-1) ** (i // 2))} 0.05 0 force')
    return [*out, f'execute {at_pt(lo)} run {raw("block.amethyst_block.chime", 0.5, 1.4)}', f'execute {at_pt(lo)} run {raw("item.trident.return", 0.3, 1.5)}']


def talk_looks(fx):
    """The world behind her out of focus with its lanterns, per shot of the talk (the shot over her head to the moon stays sharp)."""
    for t, look in ((378, 'talk_soft1'), (420, 'talk_soft2'), (470, 'talk_soft3'), (556, 'talk_soft4'), (616, 'talk_soft1'), (700, 'talk_soft2'), (846, 'talk_soft4'),
                    (882, 'talk_wide'), (910, None), (1072, 'talk_soft3'), (1212, 'talk_soft5')):
        fx.look(t, look)


class Post:
    """The post effects of a scene (tools/post_fx/ending.py), laid on the player. The order they are added in is the order they are
    drawn in: the sky behind the figures (`sky`), the roll of the picture (`tilt`), the light of a clash on top (`clash`); so a new
    sky takes the roll off and lays it on again."""

    def __init__(self, s):
        self.s, self.sky_on, self.tilt_on = s, None, None

    def add(self, t, name, out=None):
        self.s.at(t, f'posteffect add {PL} rlk:{name}')
        if out is not None:
            self.s.at(out, f'posteffect remove {PL} rlk:{name}')

    def off(self, t, name):
        self.s.at(t, f'posteffect remove {PL} rlk:{name}')

    def look(self, t, sky=None, tilt=None):
        """The sky and the roll from the cut at t on (None: none)."""
        if self.tilt_on and (tilt != self.tilt_on or sky != self.sky_on):
            self.off(t, self.tilt_on)
        if self.sky_on and sky != self.sky_on:
            self.off(t, self.sky_on)
        new = sky != self.sky_on
        if sky and new:
            self.add(t, sky)
        if tilt and (new or tilt != self.tilt_on):
            self.add(t, tilt)
        self.sky_on, self.tilt_on = sky, tilt

    def clash(self, t, name='clash', out=20):
        self.add(t, name, t + out)


def build_ending(W):
    s, mv = Seq('ending'), Moves('ending')
    e = lambda k, d=0: ev('ending', k, d)                             # noqa: E731
    # (the stage is always the same spot of the field: the eyes stand where the table says, no clamp)
    tr = C.Track('ending', {'ST': STAGE, 'ST2': STAGE2, 'HR': BODY}, LOCK['ending'][1], her=her_of('ending'), clamp=False, text=api.CAM_TEXT)
    # E1: past the actor's left shoulder: she crouches before him; as he slips under her cut (12-22) the lens goes round behind him to his
    # right side; the slow beat 28-48 past his right shoulder
    tr.cut(0, A, ST(-1.3, 1.2, -0.35), ST(0.8, 1.0, 2.45), 'E1 she crouches, the low cut, the slow beat', ('her', 'actor'))
    tr.move(13, 19, eye=ST(-0.1, 1.15, -1.0), look=ST(0.05, 1.0, 2.6))
    tr.move(19, 27, eye=ST(1.5, 1.25, 1.0), look=ST(-1.0, 1.15, 2.7), ease='io')
    tr.move(28, 50, eye=ST(1.62, 1.28, 0.95), look=ST(-0.9, 1.17, 2.7))
    # E2: the clashes from the side, the blades in the middle of the picture; back with the shove
    tr.cut(54, B, ST(1.75, 1.45, 2.3), ST(0, 1.47, 2.2), 'E2 the clashes', ('her', 'actor'))
    tr.move(56, 78, eye=ST(1.45, 1.42, 2.4), look=ST(0, 1.45, 2.22))
    tr.move(80, 90, eye=ST(3.6, 1.5, 2.9), look=ST(0, 1.35, 3.0), ease='io')
    # E3: one shot from his right side, low: the cartwheel, the slide, the run that carries the lens along (0.28 b/t), past it from 150 on
    # he at the left of the picture, the slabs with the moon and she beyond them at the right
    tr.cut(94, A, ST(2.2, 0.75, 0.1), ST(0, 0.75, -0.45), 'E3 the actor: over, the slide, the run', ('actor',))
    for t0, t1, f0, f1 in ((95, 108, -0.9, -5.2), (108, 121, -5.2, -6.0), (121, 136, -6.0, -2.0), (136, 150, -2.0, 1.9)):
        tr.move(t0, t1, eye=ST(2.1 if t1 < 121 else 1.75, 0.7, f1 + (1.15 if t1 < 121 else 1.8)), look=ST(0, 0.8, f1 + (0.6 if t1 < 121 else 1.15)))
    tr.move(150, 164, eye=ST(3.6, 0.75, 4.6), look=ST(0, 0.85, 5.6))
    # E4: low and wide from the side: both run in (166-174), the coil, the burst E4_DASH-E4_STOP toward the point where the blades will meet
    tr.cut(166, B, ST(5.7, 0.7, 5.5), ST(0, 1.2, 5.5), 'E4 both run in, the coil, the burst', ('her', 'actor'), full=True)
    tr.move(176, 188, eye=ST(3.3, 0.85, 4.0), look=ST(0, 1.25, 3.8), ease='io')
    tr.cut(190, A, ST(1.85, 1.45, 3.5), ST(0, 1.47, 3.45), 'E5 the clash', ('her', 'actor'))
    tr.move(192, 204, eye=ST(1.6, 1.42, 3.5))
    # E6: the fight in the air (206-306): close shots against the sky only (air_sky / air_moon draw it), no ground, no far figure: the two
    # turn and drift by themselves, the lens moves little. From below as he is thrown over; a1 from the side; from above behind her hat;
    # a2 from below; past her; the upright lock before the small moon
    tr.cut(206, B, ST(2.1, 6.7, 2.7), ST(0, 7.75, 3.2), 'E6 the actor is thrown over', ('her', 'actor'))
    tr.move(208, 220, eye=ST(2.0, 6.75, 2.95))
    tr.cut(222, A, ST(2.35, 7.75, 3.3), ST(0, 7.9, 3.5), 'E6 a1, the side', ('her', 'actor'))
    tr.move(224, 238, eye=ST(2.2, 7.9, 3.6), look=ST(0, 7.85, 3.5))
    tr.cut(240, B, ST(1.7, 9.1, 5.3), ST(-0.1, 7.65, 3.3), 'E6 from above', ('her', 'actor'))
    tr.move(242, 254, eye=ST(1.8, 9.05, 5.0))
    tr.cut(256, A, ST(2.25, 6.75, 3.0), ST(0, 8.0, 3.4), 'E6 a2, from below', ('her', 'actor'))
    tr.move(258, 272, eye=ST(2.2, 6.65, 3.3))
    tr.cut(274, B, ST(1.7, 7.95, 5.35), ST(-0.35, 7.75, 3.0), 'E6 past her, a3', ('her', 'actor'))
    tr.move(276, 290, eye=ST(1.75, 7.9, 5.1))
    tr.cut(292, A, ST(1.75, 8.05, 3.45), ST(0, 8.0, 3.45), 'E6 the lock', ('her', 'actor'))
    tr.move(294, 304, eye=ST(1.6, 8.03, 3.45))
    # E7: one shot of the parting before the great moon: from below on the last flash (in the middle of the picture), down with the two: both
    # fall for 28 ticks, land, stay down among the reeds
    tr.cut(306, B, ST(5.4, 4.6, 3.9), ST(0, 7.9, 3.45), 'E7 the parting, the landing', ('her', 'actor'))
    tr.move(308, 334, eye=ST(8.4, 0.95, 4.6), look=ST(0, 1.6, 4.5), ease='io')
    # From here on the moon stands at its own place between the two slabs, straight behind her: the lens goes to her right side (r > 0), so the
    # two slabs and the moon stand at the left of the picture, she at the right.
    # E9: low in the reeds near her: the hat comes up first, the sword stands upright in her hand, the sheathe (click 452); line 17 on
    # the close shot. (The lens of a cut is set 2 ticks before it: where she is put elsewhere in the tick of the cut, 378 and 1072, it is
    # given on the stage, not in her frame)
    tr.cut(378, A, ST2(-1.05, 0.55, LAND_F - 1.65), ST2(-0.42, 1.1, LAND_F), 'E9 she rises from the reeds', ('her',))
    tr.move(382, 414, eye=ST2(-0.9, 0.8, LAND_F - 1.55), look=ST2(-0.36, 1.4, LAND_F), ease='io')
    tr.cut(420, B, HR(0.7, 1.35, 1.15), HR(0.14, 1.48, 0), 'E9b her, sheathing (line 17)', ('her',))
    tr.move(424, 468, eye=HR(0.62, 1.38, 1.02))
    tr.cut(470, A, HR(0.42, 1.5, 1.05), HR(0.08, 1.64, 0), 'E10 her face', ('her',))
    tr.move(474, 552, eye=HR(0.36, 1.5, 0.9))
    tr.cut(556, B, ST2(0.42, 1.45, 1.4), ST2(0, 1.68, 0), 'E11 the actor, the sword goes out', ('actor',))
    tr.move(560, 612, eye=ST2(0.3, 1.45, 1.3))
    tr.cut(616, A, HR(0.8, 1.4, 1.5), HR(0.22, 1.5, 0), 'E12 turning away', ('her',))
    tr.move(620, 696, eye=HR(0.95, 1.4, 1.35))
    # line 20 (716-833): close behind her left shoulder (her back to the lens 700-760), so her look back over that shoulder
    # (760-800) turns her face to the lens
    tr.cut(700, B, HR(-0.95, 1.6, -0.85), HR(0, 1.62, 0.15), 'E12 her back, the look back', ('her',))
    tr.move(706, 836, eye=HR(-1.12, 1.52, -0.58))
    tr.cut(846, A, ST2(-0.4, 1.55, 1.1), ST2(0, 1.55, 0), 'E13 the actor', ('actor',))
    tr.move(850, 880, eye=ST2(-0.32, 1.55, 1.02))
    # E14: the backs of the two before the moon, she walks on toward it. Line 21 (910-1037): the back of her head and the great moon
    # beyond it, which comes free of the hat as she looks up (944 on)
    tr.cut(882, B, ST2(1.15, 1.7, -2.1), ST2(1.45, 1.6, 6.6), 'E14 the two', ('her', 'actor'))
    tr.move(884, 908, eye=ST2(1.15, 1.68, -1.85))
    tr.cut(910, A, HR(0.45, 1.5, -1.1), HR(1.0, 1.96, 0.8), 'E15 her and the moon (line 21)', ('her',))
    tr.move(914, 1068, eye=HR(0.65, 1.45, -1.2), look=HR(0.98, 1.88, 0.75))
    # line 22 (1082-1209): 1.7 b from where her face comes round in the pivot (1072-1094); the lens walks back with her
    # (1094-1154, f 9.0 -> 4.5), the gesture (1160-1196) 1.7 b away; the moon stands right over her hat
    tr.cut(1072, B, ST2(0.75, 1.72, 9.0 - E16_D), ST2(0, 1.6, 9.0), 'E16 the greeting', ('her',))
    tr.move(1094, 1153, eye=ST2(0.75, 1.72, END_NEAR - E16_D), look=ST2(0, 1.6, END_NEAR))
    tr.move(1156, 1208, eye=ST2(0.62, 1.7, END_NEAR - E16_D + 0.1))
    tr.cut(1212, A, HR(0.32, 1.45, 1.1), HR(0.05, 1.63, 0), 'E17 the hat tip', ('her',))
    # (the lens a little above her eyes: the brim comes over them 1310-1345 and gives them free again at the end)
    tr.move(1290, 1348, eye=HR(0.28, 1.525, 1.05), look=HR(0.05, 1.56, 0))
    TRACKS['ending'] = tr
    STAGED['ending'] = [(0, 'ST', 4.7, 'crouched'), (19, 'ST', 2.9, 'the low cut'), (32, 'ST', 4.1, 'back'), (54, 'ST', 3.5, 'the lunge'),
                        (90, 'ST', 7.2, 'shoved back'), (174, 'ST', 11.0, 'out of reach'), (E4_STOP, 'ST', EX_F, 'the burst'),
                        (334, 'ST', 10.5, 'landed'), (378, 'ST2', LAND_F, 'in the reeds'), (1154, 'ST2', END_NEAR, 'the greeting')]
    fx = Post(s)
    she = lambda key, r, u, f, what: mv.add(key, [f'execute {at_pt(("ST", float(r), float(u), float(f)))} run tp @s ~ ~ ~'], what)     # noqa: E731
    # ---- E1: under the opening flash the two stand on the ending's own stage; the picture is tilted and comes level 15-28. The low
    # cut 12-22: a magenta crescent through the whole picture, the actor under it; she springs back; the slow beat 28-48 has the hum of
    # the blade only, its point glowing
    lie = mv.add('lie', [cand(floor_pt(d), TP) for d in (4.7, 4.0, 3.2)], 'E1 her place at tick 0: crouched at f 4.7')
    # (the damage number of the kill stays out of the picture)
    # the first look goes away from the slabs: the moon stands in it for that time and is back between them when the lens whips round (22)
    s.at(0, K.ovl(*SEAM_CUT), *moon_view(tr, 0, 0.30, 0.17, 0.07)).at(22, MOON_HOME).at(1, 'kill @e[type=minecraft:text_display,tag=dmgText]')
    fx.look(0, 'talk_wide')
    fx.add(0, 'tilt_open', 30)
    s.at(12, mv.add('in', [cand(floor_pt(d), glide(7)) for d in (2.9, 3.4)], 'E1 the low cut in to f 2.9'), snd('leap'))
    her_cut(s, 'ec1', 'ending', 12, 18, ST(-0.7, 1.2, -0.7))
    s.st(15, ST(0, 1.2, 1.6), snd('air_slash')).st(18, ST(0, 0.1, 2.9), K.p('dust_ring', r=10)).st(24, ST(0, 0.1, 1.3), K.p('dust_ring', r=8))
    s.at(e('up'), mv.add('up', [cand(floor_pt(d), leap(8, 4)) for d in (4.1, 4.6)], 'E1 back out of reach to f 4.1'), snd('step_light'))
    s.at(28, raw('block.beacon.ambient', 0.3, 0.5)).at(32, snd('land_grass')).at(e('raise', 2), snd('blade_charge')).at(e('raise', 2), api.rig('look/blade/violet')).at(50, api.rig('look/blade/off'))
    # ---- E2: both lunge (50-54, she to f 3.5); five clashes, each at a point of its own: the first and the third the hard ones
    s.at(e('lunge'), mv.add('lunge', [cand(floor_pt(d), glide(4)) for d in (3.5, 4.0)], 'E2 the lunge to f 3.5'), snd('leap'))
    for k, name, heavy in (('KE2', 'clash', 1), ('KL2', 'clash_a', 0), ('KL3', 'clash_arc', 1), ('KL4', 'clash_b', 0), ('KL5', 'clash_star', 0)):
        t, pt = api.CONTACT[k][1][0], ST(*api.CONTACT[k][2])
        fx.clash(t, name)
        for c in CLASH_HEAVY if heavy else (snd('air_clash'), snd('blade_tick')):
            s.st(t, pt, c)
        s.st(t, pt, K.p('clash_spark')).st(t + 1, pt, K.p('clash_spark'))
    s.at(e('burst'), snd('bolt_crackle'))
    s.at(e('shove'), mv.add('shove', [cand(floor_pt(d), leap(10, 5)) for d in (7.2, 6.4)], 'E2 shoved back to f 7.2'), snd('blade_lock'))
    s.st(e('shove'), KE2, K.p('clash_spark')).at(90, snd('land_grass'))
    # ---- E3: the actor alone in the picture: over the hand (its steps 100 / 108), the slide (dirt every 3 t), the run (a step every 4 t).
    # She runs beside him far behind (118-166), out of focus of the lens
    s.st(97, ST(0, 0, -1.4), snd('grass_step')).st(108, ST(0, 0, -4.9), snd('land_grass'))
    for t in range(108, 121, 3):
        f = -4.9 - 1.1 * (t - 108) / 12
        s.st(t, ST(0, 0.05, f), K.p('dust_ring', r=6)).st(t, ST(0, 0, f), snd('grass_step'))
    s.at(110, STOP, she('beside', -6.5, 0, -1, 'E3 off screen: her start beside the actor'), f'execute rotated as {STAGE} run rotate @s ~ 0', RIG_NOW)
    s.at(118, mv.add('along', [cand(floor_pt(12.2, -6.5), glide(48))], 'E3 she runs along, 6.5 b beyond the actor'))
    for t in range(122, 164, 4):
        f = -5.6 + 12.2 * (t - 122) / 43
        s.st(t, ST(0, 0, f), snd('grass_step'), *([K.p('dust_ring', r=5)] if t % 8 == 2 else []))
    # ---- E4: both run in; the standoff is the coil 174-180 (the blade's hum), the burst E4_DASH-E4_STOP: her glide of 6 t (1.04 b/t), the
    # launch (the leap's burst, a sweep, a dust ring where each stood), her afterimages on the way, the dust of the hard stop
    assert e('run') == 150 and e('clash') == 190 and E4_COIL < E4_DASH < E4_STOP < e('clash') and E4_STOP - E4_DASH <= 8
    s.at(166, STOP, she('far', 0, 0, 13.3, 'E4 her place before the run in'), FACE_ACTOR, RIG_NOW, mv.add('close', [cand(floor_pt(d), glide(8)) for d in (11.0, 10.0)], 'E4 she runs in to f 11'))
    s.at(168, snd('grass_step')).at(172, snd('grass_step'))
    poles(s, 166, 190, ((4.55, 3.85, .13, 3.0), (4.2, 7.5, .11, -4.0), (3.9, 8.1, .08, 2.0)))
    s.at(E4_COIL, snd('blade_charge')).at(E4_COIL + 2, snd('grass_step'))
    s.at(E4_DASH, mv.add('run', [cand(floor_pt(d), glide(E4_STOP - E4_DASH)) for d in (EX_F, EX_F + 0.6)], f'E4 the burst to f {EX_F}'), snd('leap'))
    s.st(E4_DASH, ST(0, 0.1, 11.0), K.p('dust_ring', r=14)).st(E4_DASH, ST(0, 0.1, 0.0), K.p('dust_ring', r=12))
    s.st(E4_DASH, ST(0, 1.2, 5.5), raw('entity.player.attack.sweep', 0.9, 0.8))
    for t in range(E4_DASH + 1, E4_STOP, 2):
        s.me(t, K.p('afterimage', len=14), y=0)
    s.st(E4_STOP, ST(0, 0.1, EX_F), K.p('dust_ring', r=10)).st(E4_STOP, ST(0, 0.1, 2.5), K.p('dust_ring', r=10)).at(E4_STOP, snd('land_far'))
    # ---- E5: cut meets cut at KE5 at 190 (both still for 2 ticks): the biggest light but one; the lock to 205 throws sparks
    s.at(e('clash'), snd('clash_big'))
    fx.clash(e('clash'), 'clash_max', 14)
    fx.add(e('clash', 6), 'clash_lock', 206)
    for c in CLASH_HEAVY:
        s.st(e('clash'), KE5, c)
    for d in (0, 1, 2, 5, 8, 11, 14):
        s.st(e('clash', d), KE5, K.p('clash_spark'))
    # ---- E6: the fight in the air: every cut has its own sky and roll; the clashes light the whole picture
    s.at(206, STOP, she('air', 0, AIR_U, EX_F, 'E6 her place in the air'), FACE_ACTOR, RIG_NOW, moon_far(), snd('thrown'))
    s.at(292, *moon_view(tr, 292, 0.40, 0.17, 0.075, 20.0))        # (20 b away: air_moon lets what stands there through its sky)
    fx.look(206, 'air_sky')
    fx.clash(206, 'clash', 10)
    for t, sky, tilt in ((222, 'air_sky', 'tilt_l'), (240, 'air_sky', 'tilt_r'), (256, 'air_sky2', 'tilt_l'), (274, 'air_sky2', 'tilt_r'), (292, 'air_moon', None)):
        fx.look(t, sky, tilt)
    for k, name, heavy in (('KA1', 'clash_air1', 0), ('KA5', 'clash_air2', 0), ('KA2', 'clash_air3', 1), ('KA3', 'clash_air4', 1), ('KA4', 'clash_c', 0)):
        t, pt = api.CONTACT[k][1][0], ST(*api.CONTACT[k][2])
        fx.clash(t, name, min([18] + [c - t for c in (240, 256, 274, 292, 306) if c > t]))     # (a new sky is laid over it: it ends with its shot)
        for c in CLASH_HEAVY if heavy else (snd('air_clash'), snd('blade_tick')):
            s.st(t, pt, c)
        for d in range(3):
            s.st(t + d, pt, K.p('clash_spark'))
    s.st(e('a1'), ST(*api.CONTACT['KA1'][2]), snd('air_slash')).st(e('a3'), ST(*api.CONTACT['KA3'][2]), snd('air_white'))
    KA4 = ST(*api.CONTACT['KA4'][2])
    s.st(e('a4'), KA4, snd('blade_lock'))
    fx.add(e('a4', 2), 'clash_lock', 306)
    for t in (300, 302, 304):
        s.st(t, KA4, K.p('clash_spark'))
    # ---- E7: thrown apart by the last flash: she falls to f 10.5 (28 t, real gravity), the actor lands 338; the slabs and the moon stand between them; the
    # last sparks fall between them; then nothing moves but the reeds (to 378)
    s.at(e('off'), STOP, she('high', 0, 5.5, EX_F, 'E7 her place at the parting'), RIG_NOW, mv.add('fall', [cand(floor_pt(d), leap(28, FALL_H)) for d in (10.5, 9.5)], 'E7 her fall to f 10.5'),
         MOON_HOME, snd('leap'))
    fx.look(306, 'talk_wide')
    fx.clash(306, 'clash_a', 14)
    s.st(306, ST(0, 6.8, 3.5), K.p('clash_spark')).st(308, ST(0, 6.4, 3.5), K.p('clash_spark')).st(311, ST(0, 5.6, 3.5), K.p('clash_spark'))
    # the music ends with her landing, one thud with his (338), then only the wind over the reeds to 400
    s.me(e('land'), K.p('dust_ring', r=12), y=.1).at(e('land'), api.music(0))
    s.st(338, ST(0, 0.1, -1.5), K.p('dust_ring', r=10)).st(338, ST(0, 0, -1.5), snd('land_far')).at(338, snd('cs0_wind'))
    s.at(400, 'stopsound @a[tag=player] * minecraft:item.elytra.flying')
    # ST2: the same origin facing the moon; she and the actor change to it at the cut 378 (instantly: the parts' one-tick glide off around it)
    mp = api.MOON_POS
    mk2 = mv.add('stage2', [
        f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
        f'execute at {STAGE} run summon minecraft:marker ~ ~ ~ {{Tags:{tags(STAGE2_T)}}}',
        f'execute as {STAGE2} at @s facing {api.xyz((mp[0], CY, mp[2]), 3)} run tp @s ~ ~ ~ ~ 0'],
        'E9 ST2: the stage origin facing the moon')
    s.at(304, mk2)
    s.at(376, *snap_parts(True))
    s.at(378, STOP, mv.add('reeds', [cand(floor_pt(d, frame='ST2'), TP) for d in (LAND_F, 8.0)], 'E9 her place in the reeds before the moon'), FACE_ACTOR2, RIG_NOW,
         *actor_stage2(), MOON_HOME)
    s.at(380, *snap_parts(False))
    # ---- E9: the scabbard, the sheathe (click 452), line 17 at 420, a big petal crosses the frame 422-469
    for i in range(17, 24):
        assert api.LINE_AT[i][:2] == ('ending', e(f'l{i}')), i
        say(s, e(f'l{i}'), i)
    assert tr.shot_at(e('music')).t == e('music'), 'the music comes in with a cut'
    s.at(e('music'), api.music(3)).at(e('sheathed'), snd('sheathe_click'))
    # (round V, T1-STAGE-1: line 17 is up: the petal crosses BEHIND her, 3.2 b before the lens of the close shot E9b)
    # (12-22g: in and out beside the picture, which is 4 b wide to each side there at a field of view of 90 and more: it came
    # up from nothing in the open sky and went out beside her cheek)
    p3, c9, p3a, p3b = PETAL[3], tr.shot_at(430).cam, 424, 469
    assert tr.shot_at(p3a) is tr.shot_at(p3b - 1), 'E9b holds while the petal crosses it'
    across = lambda t: before_cam(c9, 4.6 - 0.2 * (t - p3a), 0.85 - 0.013 * (t - p3a) + 0.06 * math.sin((t - p3a) / 5), 3.2)     # noqa: E731
    s.at(p3a, petal_summon(p3, across(p3a)))
    for t in range(p3a + 1, p3b):
        s.at(t, petal_move(p3, across(t)))
    s.at(p3b, petal_kill(p3))
    # ---- E12: she turns away toward the moon (650-700, <= 4 deg / t; the feet step)
    tm = mv.turn('turn_moon', api.xyz(mp, 3), 4, 'the moon (api.MOON_POS)', right=True)
    for t in range(e('turn'), e('turn', 50)):
        s.at(t, tm)
    s.at(e('turn', 8), snd('grass_step')).at(e('turn', 28), snd('grass_step'))
    # ---- E11: the sword held up over the head goes out in light (578): three star cards, twelve splinters rising, a chime
    s.at(578, *vanish(ST2(0.2, 2.0, 0.05), ST2(0.2, 3.3, 0.1)))
    fx.add(578, 'fade_star', 592)
    # ---- E14: she walks on toward the moon (882-910), seen from behind; E16: back at her place, the pivot (1072-1094, <= 9 deg / t), the
    # walk-in f 9.0 -> 4.5 (1094-1154, 0.075 b/t); E17: the hat tip
    s.at(880, *snap_parts(True))
    s.at(882, STOP, f'execute {at_pt(("ST2", 2.2, 0.0, 3.0))} run tp @s ~ ~ ~', RIG_NOW, mv.add('on', [cand(floor_pt(4.9, 2.2, 'ST2'), glide(28))], 'E14 she walks on toward the moon'))
    s.at(884, *snap_parts(False)).at(886, snd('grass_step')).at(898, snd('grass_step'))
    # (E15: the great moon stands behind the poles of the grove)
    s.at(910, *moon_view(tr, 910, 0.62, 0.36, 0.35, 16.0)).me(1020, K.p('petals_wind'))
    poles(s, 910, 1072, MOON_POLES, 16.0)
    s.at(1070, *snap_parts(True))
    s.at(1072, STOP, f'execute {at_pt(("ST2", 0.0, 0.0, LAND_F))} run tp @s ~ ~ ~', RIG_NOW, MOON_HOME)
    s.at(1074, *snap_parts(False))
    tp9 = mv.turn('turn_back', f'entity {STAGE2} feet', 9, 'the actor', right=True)
    for t in range(e('pivot'), e('pivot', 22)):
        s.at(t, tp9)
    s.at(e('walk'), FACE_ACTOR2, mv.add('walk', [cand(floor_pt(d, frame='ST2'), glide(e('stop') - e('walk'))) for d in (END_NEAR, 5.5)],
                                        f'E16 the walk-in to {END_NEAR} b (0.075 b/t)'))
    for t in range(e('walk'), e('stop'), 12):
        s.at(t, snd('grass_step'))
    s.me(e('pull', 10), K.p('petals_wind'))
    talk_looks(fx)
    # ---- the tail (scarlet/: the reward coda is cut): the rig and the actor hold their H pose (a clip past its length shows
    # its last frame), the black at H + END_TAIL['black'] (opaque before the hand-back), the fin under it
    s.at(api.SEQ_LEN['ending'] + api.END_TAIL['black'], K.ovl(*api.END_BLACK))
    s.at(api.SEQ_LEN['ending'] + api.END_TAIL['release'] - 1, *roots(False, ROOTS_END))     # (while the stage marker stands)
    mv.add('stage', [
        f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
        f'summon minecraft:marker {num(END_P0[0])} {CY} {num(END_P0[1])} {{Tags:{tags(STAGE_T)}}}',
        f'execute as {STAGE} at @s run tp @s ~ ~ ~ {num(END_YAW)} 0'], 'The stage of the ending: always the same spot of the field')
    mv.write(W)
    head = ('The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat '
            'tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).')
    write(W, 'ending', s, head, api.SEQ_LEN['ending'] + api.END_TAIL['len'], track=tr,
          start_head=[mv.ref('stage'), *roots(True, ROOTS_END), STOP, lie, FACE_ACTOR, RIG_NOW, *stands(tr), *actor_spawn('ending'), api.play('ending')],
          cancel=[KILL_PROPS, KILL_LOOSE[0]], cancel_first=roots(False, ROOTS_END))


# ---- services -----------------------------------------------------------------------------------------------------------------
def _events(name):
    """The clip events of a sequence on its own clock (intro: intro_end's shifted by api.SKIP_T, prefixed end_)."""
    out = dict(api.CLIPS[api.SEQ_CLIPS[name][0]][2])
    if name == 'intro':
        out.update({f'end_{k}': api.SKIP_T + v for k, v in api.CLIPS['intro_end'][2].items()})
    return out


_LIB = []


def _with_lib(build):
    """The shared seq/lib/** is written with the first service of a build."""
    def run(W):
        if W not in _LIB:
            _LIB.append(W)
            lib(W)
        build(W)
    return run


def tracks_built(name):
    """The track of a sequence built earlier in this build (api.SEQS order), or built now without files."""
    if name not in TRACKS:
        _BUILD[name](_NullWriter())
    return TRACKS[name]


class _NullWriter:
    """A writer that writes nothing (tracks(): the tables without the files)."""

    def w(self, rel, body):
        return None


def tracks():
    """{sequence: cam.Track} of the locked sequences (and STAGED), built without writing a file (tests, the shot sheets)."""
    if len(TRACKS) < len(LOCK):
        W = _NullWriter()
        for n in api.SEQS:
            _BUILD[n](W)
    return TRACKS


_BUILD = {'intro': build_intro, 'cs1': build_cs1, 'lead60': build_lead60, 'repel': build_repel, 'lead5': build_lead5,
          'lead_re': build_lead_re, 'ending': build_ending}
SERVICES = [api.Service(n, api.SEQ_CLIPS[n], _with_lib(_BUILD[n]), _events(n), dict(api.SEQ_ARGS.get(n, {}))) for n in api.SEQS]
assert [s.name for s in SERVICES] == list(api.SEQS)
