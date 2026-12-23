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
pause: death, Ronova's revive, a menu; /reload; a relog; a killed stand), or the hold never came by tick 3, `lock` calls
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
- her lines in a locked sequence are drawn on the camera's text_display (lower third, dark backdrop; say()); the kit's
  subtitle line only when no camera holds the player (the developer mode, a run that lost its lock); a line without a text
  (api.LINES) draws nothing, and while no line and no prompt has one the sequences never touch the camera's texts;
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
# (12-22g) the red roots where she and her hat come down in the repel (the arena is crimson then): away while it plays - the hat lay
# inside a plant -, held by a light block of a level the arena does not use (invisible, no collision, free for the lens checks)
ROOTS, NO_ROOTS = 'minecraft:crimson_roots', 'minecraft:light[level=1]'
ROOTS_AT = ((-1.25, 3.55), (0.0, 3.0), (0.0, 4.0))      # ST(r, f), 3 x 3 blocks each: the hat's place, her back, her way on
# ... and for the ending's first shots: the same ground (the picture goes on after the kick, through a white flash) and her place there
ROOTS_END = (*ROOTS_AT, (-1.25, 5.35), (0.0, 5.3))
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
LINE_GAP = 2                                                         # ticks per typing step (two syllables per step)
TYPE_SND = 'execute as @a[tag=player] at @s run playsound minecraft:block.note_block.hat voice @s ~ ~ ~ 0.3 1 0'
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


def at_pt(pt):
    """The execute chain of a point: ST / ST2 at the stage marker (its yaw, pitch 0), HR at her body, W absolute."""
    if pt[0] == 'W':
        return f'positioned {C._xyz(pt)}'
    anchor = {'ST': STAGE, 'ST2': STAGE2, 'HR': BODY}[pt[0]]
    return f'at {anchor}' + (' rotated ~ 0' if pt[0] == 'HR' else '') + f' positioned {C._local(pt)}'


def roots(away, places=ROOTS_AT):
    """The lines that take the red roots at `places` away for a scene / put them back (while the stage marker stands)."""
    a, b = (NO_ROOTS, ROOTS) if away else (ROOTS, NO_ROOTS)
    return [f'execute {floor_pt(f, r)} run fill ~-1 ~ ~-1 ~1 ~ ~1 {a} replace {b} strict' for r, f in places]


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


THROW_H = 6                                 # (HF-B) the throw's root apex, tenths (= tools/scarlet_cine.mjs THROW_H)
# (round W, lane WC: w_brief §4.5 / §4.6) her marks for the locks and the exchange: 1.3 b beyond the contact (her torso >= 1.2 b
# from the actor's; tools/scarlet_cine.mjs ROOTS, tools/player_motion/cine/clips.mjs)
LOCK_F = 2.25                               # CS1: the lunge to the lock at K1 (f 0.95)
R8_T = 118                                  # the repel's cut to the kick
REPEL_F = 1.95                              # the repel: she lands 1.3 b beyond KR (f 0.65), pulled in to 1.1 for the grab (30-36)
REPEL_F0 = 1.4                              # round X: her place at tick 0 (1 b up; was 1.0: the torsos 1.4 b apart at 2-3)
EX_F, EX_IN, EX_OFF = 4.75, 4.35, 5.3       # the ending's exchange: her mark (the actor at 2.5), the step in for the overhead, pushed off
FLY_H = 10                                  # the spring back to her landing mark: apex 1.0 b (tenths; was 4 b: the "thrusters")
# (round Y, lane YC: y_brief "YC" 2; the user: "the two approaching each other to cross blades are too slow, no tension - give it
# speed") the ending's approach E4 on its old clock (the event `run` 150 .. `clash` 190): no run of 38 t at 0.16 b/t any more. The
# standoff 150-174, the coil E4_COIL-180, the burst E4_DASH-E4_STOP (her root 11 -> 4.75 = 1.04 b/t, the actor's 0 -> 2.5: the
# gap closes 8.75 b in 6 ticks), the hard stop, the cut meeting the cut at 190, both still for 2 ticks (the freeze). The same
# numbers are in tools/scarlet_cine.mjs (E4) and tools/player_motion/cine/clips.mjs (E4T); APPROACH is what test_contact checks.
E4_COIL, E4_DASH, E4_STOP = 174, 181, 187
_SF = round(math.dist(api.CS0_P0[::2], api.SEAT_POS[::2]), 2)
HER = {
    'intro': [_row(0, 840, (0, 0, _SF), y0=0), _row(840, 880, (0, 0, _SF), y0=0, y1=180), _row(880, 1052, (0, 0, _SF)),
              _row(1052, 1148, (0, 0, _SF), (0, 0, 13.5)), _row(1234, 1258, (0, 0, 13.5), (0, 0, 6.5), 4.5), _row(1258, 1440, (0, 0, 6.5))],
    'cs1': [_row(0, 6, (0, 0, 9)), _row(6, 10, (0, 0, 9), (0, 0, LOCK_F)), _row(34, 50, (0, 0, LOCK_F), (0, 0, 9), 1.2), _row(50, 720, (0, 0, 9))],
    'repel': [_row(0, 6, (0, 1, REPEL_F0), (0, 0, REPEL_F)), _row(30, 36, (0, 0, REPEL_F), (0, 0, 1.1)), _row(56, 64, (0, 0, 1.1), (0, 0, 1.2)),
              _row(78, 101, (0, 0, 1.2), (0, 0, 3), THROW_H / 10), _row(129, 135, (0, 0, 3), (0, 0, 8)), _row(135, 140, (0, 0, 8), (0, 0, 9))],
    # (round W: the bodies a swordfighter's distance apart in the locks; the exchange on the ground instead of the aerial duel)
    'ending': [_row(0, 6, (0, 0, 4.8)), _row(6, 22, (0, 0, 4.8), (0, 0, 5.2)), _row(50, 54, (0, 0, 5.2), (0, 0, 3.5)),
               _row(80, 86, (0, 0, 3.5), (0, 0, 6.6)), _row(116, 136, (0, 0, 6.6), (0, 0, 11), 1.2), _row(E4_DASH, E4_STOP, (0, 0, 11), (0, 0, EX_F)),
               _row(254, 262, (0, 0, EX_F), (0, 0, EX_IN)), _row(266, 274, (0, 0, EX_IN), (0, 0, EX_F)), _row(304, 310, (0, 0, EX_F), (0, 0, EX_OFF)),
               _row(314, 334, (0, 0, EX_OFF), (0, 0, 9), FLY_H / 10),
               _row(334, 650, (0, 0, 9), fr='ST2'), _row(650, 700, (0, 0, 9), y0=180, y1=360, fr='ST2'),
               _row(700, 1072, (0, 0, 9), y0=0, fr='ST2'), _row(1072, 1094, (0, 0, 9), y0=0, y1=180, fr='ST2'),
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


# ---- her lines in a locked sequence: on the camera's text (mboss_lib.cam_line): typed two syllables per LINE_GAP ticks with
# the kit's own typing sound, held for api.LINE_AT's ticks on screen, a line of api.LINE_PAGES as consecutive pages (the hold
# split by their lengths). The text is in the world, 0.3 b before the lens: a full-screen overlay (a title) covers it, so
# nothing is ever typed over the black of a skip. Without a held player (the developer mode, a run that lost its lock)
# there is no camera text: the kit's subtitle line plays instead. A line whose text is empty adds nothing to the timeline.
LINE_OFF = L.cam_line(None) if api.CAM_TEXT else []                 # the camera's line / hint cleared: only while one can be up
HINT_OFF = L.cam_hint(None) if api.CAM_TEXT else []


def line_steps(lid, hold):
    """[(dt, text | None)]: the camera-text steps of line `lid` on its own clock (None = cleared at its end)."""
    pages = api.LINE_PAGES.get(lid) or (api.LINES[lid],)
    assert ' '.join(pages) == api.LINES[lid] and all('"' not in p and '\\' not in p for p in pages), lid
    total = sum(len(p) for p in pages)
    out, t0 = [], 0
    for i, pg in enumerate(pages):
        t1 = hold if i == len(pages) - 1 else t0 + max(round(hold * len(pg) / total), LINE_GAP * ((len(pg) + 1) // 2) + 10)
        idx = [k for k, ch in enumerate(pg) if ch != ' ']                # two syllables a step, spaces come along
        cuts = [idx[k + 1] + 1 for k in range(0, len(idx), 2) if k + 1 < len(idx)]
        if not cuts or cuts[-1] != len(pg):
            cuts.append(len(pg))
        for j, c in enumerate(cuts):
            assert t0 + j * LINE_GAP < t1 - 8, (lid, pg, t0, t1)
            out.append((t0 + j * LINE_GAP, pg[:c]))
        t0 = t1
    return out + [(hold, None)]


def say(s, t, lid, cond=''):
    """Line `lid` from tick t of timeline s (cond: an execute condition for both drawings)."""
    if not api.LINES[lid]:
        return s
    hold = api.LINE_AT[lid][2]
    held = f'entity @a[tag=player,tag={HOLD_TAG}]'
    kit = line(lid)
    pre = f'{cond} ' if cond else ''
    if kit:
        s.at(t, f'execute {pre}unless {held} run {kit}')
    for dt, text in line_steps(lid, hold):
        comp = None if text is None else f'{{text:"{text}",color:"{api.LINE_COLOR}"}}'
        cl = L.cam_line(comp)
        s.at(t + dt, gate(cond, cl) if cond else cl)
        if text is not None:
            s.at(t + dt, f'execute {pre}if {held} {TYPE_SND[8:]}')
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
               f'execute if score @s {api.RIG_OBJ_PREFIX}Form matches 1 run {api.rig("look/form/normal")}',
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
    release = [x for x in (f'scoreboard players set {L.CAM_REQ[0]} {L.CAM_REQ[1]} 0', K.hud('clear'), *LINE_OFF, *HINT_OFF,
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
    root = _tree(W, name, 'k', ticks, lambda t: s.t[t], 'the timeline')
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
    """The core's decor moon halo in the bright look of the arena's current look (moon -> p1b, crimson -> p2b) or back."""
    out = []
    for look, base in (('moon', 'p1'), ('crimson', 'p2')):
        c = K.prop('moon_halo', look=base + ('b' if bright else ''))
        if c:
            out.append(f'execute if data storage rlk:mboss {{look_{api.AID}:"{look}"}} as @e[type=minecraft:item_display,'
                       f'tag={api.TAGS["deco_moon_halo"]}] run {c}')
    return out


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


def petal_look(tag, look, scale=None):
    c = K.prop('petal_big', look=look)
    sel = f'@e[type=minecraft:item_display,tag={tag},limit=1]'
    return [f'execute as {sel} run {c}', f'execute as {sel} run {PETAL_BB}', *([f'execute as {sel} run {petal_scale(scale)}'] if scale else [])] if c else None


def petal_kill(tag):
    return f'kill @e[type=minecraft:item_display,tag={tag}]'


# The two halves of a cut petal (round W): the kit's whole petal texture on two half cards of the pack (item models
# rlk:hr_cine/petal_half_a = the upper half, _b = the lower: tools/build_blank_tex.py; no new texture), each its own
# billboard display with the centre of the whole card as its origin, so both start exactly where the whole petal was.
HALF_MODEL = 'rlk:hr_cine/petal_half_{}'


def _half_sel(tag, which):
    return f'@e[type=minecraft:item_display,tag={tag}_{which},limit=1]'


def half_summon(tag, which, pos, scale):
    k = num(scale)
    return (f'execute {pos} run summon minecraft:item_display ~ ~ ~ {{Tags:{tags(PROP_T, f"{tag}_{which}")},teleport_duration:1,view_range:2f,'
            f'billboard:"center",item_display:"none",brightness:{{sky:15,block:15}},shadow_radius:0f,'
            f'item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{HALF_MODEL.format(which)}"}}}},'
            f'transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[{k}f,{k}f,{k}f],right_rotation:[0f,0f,0f,1f]}}}}')


def half_move(tag, which, pos):
    return f'execute as {_half_sel(tag, which)} {pos} run tp @s ~ ~ ~'


def half_turn(tag, which, angle, over):
    """The half turns in the picture's plane by `angle` rad over `over` ticks (one interpolation, started now)."""
    return (f'execute as {_half_sel(tag, which)} run data merge entity @s {{start_interpolation:0,interpolation_duration:{int(over)},'
            f'transformation:{{left_rotation:{{angle:{num(angle)}f,axis:[0f,0f,1f]}}}}}}')


def half_kill(tag):
    return [f'kill @e[type=minecraft:item_display,tag={tag}_{w}]' for w in ('a', 'b')]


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
I3_P0, I3_Y = 124, (3.0, -3.0)                                      # (round W) the I3 petal: its first tick, its height before the lens
PETAL_HAND = 0.26                                                    # (round W) the card on her hand (the kit's: 0.8; 12-22g: 0.42 was as wide as her sleeve)
PETAL_REST = (0.093, 0.12, 0.089)                                    # ... where it rests, from her hand's anchor (left, up, forward): in the cup, its tip on the bottom


def build_intro(W):
    s, mv = Seq('intro'), Moves('intro')
    e = lambda k, d=0: ev('intro', k, d)                              # noqa: E731
    x = lambda k, d=0: api.SKIP_T + ev('intro_end', k, d)             # noqa: E731  intro_end events on the intro clock
    # ---- the camera: 20 shots (the stage is fixed and every eye is checked offline: no clamp)
    tr = C.Track('intro', {'ST': STAGE, 'HR': BODY}, LOCK['intro'][1], clamp=False, her=her_of('intro'), text=api.CAM_TEXT)
    # (the design's start f -9.0 is in the barrier ring, 26.6 b from the axis: f -7.4 is the walk disc's edge)
    # round V: the black of the arrival covers ticks 0-41 (CS0_MASK): I1 pushes in behind the walking actor 24-74, the side
    # track follows the last of the walk (the actor's f = -6 + 0.075 (t - 20), at the origin at 100)
    # (round V: the client's 4-b line from the viewpoint must clear the barrier ring by its 0.1-b corner rays: f -7.0)
    tr.cut(0, A, ST(0.6, 1.9, -7.0), ST(0, 1.4, -3.0), 'I1 arrival', ('actor',))
    tr.move(24, 74, ST(0.6, 1.7, -4.5), ST(0, 1.4, 0.0))
    tr.cut(I2_T, B, ST(-7.0, 1.2, -2.0), ST(0, 1.2, -2.0), 'I2 side track', ('actor',))
    tr.move(I2_T, 102, ST(-7.0, 1.2, -0.2), ST(0, 1.2, -0.2))
    tr.cut(110, A, ST(-3.0, 1.5, 14.0), WP(MOON[1] - 6, MOON[2], MOON[3]), 'I3 moon', ('moon',))
    tr.move(110, 169, look=MOON)
    tr.cut(170, B, HR(0.9, 0.75, 0.9), HR(0.25, 0.8, 0.35), 'I4 petal on her hand', ('her',))
    tr.move(220, 236, look=HR(0.3, 0.8, 0.1))
    tr.move(236, 249, look=HR(0, 1.55, 0))
    # (round V, VC 10: line 1 sits in the lower third; the lens looks at her shoulder so her face is in the upper half)
    tr.cut(250, A, HR(1.1, 1.42, 0.25), HR(0, 1.2, 0.05), 'I5 profile', ('her',))
    tr.move(250, 319, eye=HR(1.1, 1.42, 0.35))
    tr.cut(320, B, HR(-0.55, 0.5, -0.7), HR(-0.35, 1.05, 0.5), 'I6 bottle', ('her',))
    # I7 (12-22g: from 350, was 410: the pour was hidden behind her back and forearm in I6): from before her, a little over
    # the cup: the bottle's mouth over the cup, the pour, her face above it; then the cup turned in her hand to 460. (round V:
    # the client looks from 4 b behind the camera entity, so a lens that looks down at something low has its entity under the
    # floor: it looks down 9 degrees only)
    tr.cut(350, A, HR(0.22, 1.03, 1.2), HR(0, 0.88, 0.25), 'I7 the pour, the cup', ('her',))
    # I8 (12-22g): from her left, beside her head: the raised cup free against the sky, the moon beyond it, her profile under
    # the brim (from her right and below her fist covered the cup)
    tr.cut(460, B, HR(-1.2, 0.95, -0.08), HR(-0.27, 1.46, 0.68), 'I8 cup to the moon', ('her', 'moon'))       # 12-23: lower: the cup against the sky, not the cherry
    # (HF-B, HB-06: every line on a shot close on her, lines 4-10) I9 pushed in: the design's 2.4 b from her head -> 2.0-1.7
    # (12-23: from before her left side, low: the brim is a clear disc from below (12-22g had the lens in its plane: a slit), and
    # the cup she drinks from is seen, which her fist hid from behind)
    tr.cut(536, A, HR(-0.6, 1.25, 1.0), HR(0, 1.4, 0.12), 'I9 she drinks', ('her',))
    # the guest (no line) until line 5; line 5 (690-819): her face from before her (the cup set down 700-712), then I11 framing
    # her face with both hands on the sword, then she stands up on the rock in the same close frame
    tr.cut(666, B, ST(0.45, 1.75, -0.9), ST(0, 1.5, 20.7), 'I10 the guest', ('actor', 'her'))
    tr.cut(690, A, HR(-0.35, 1.45, 1.5), HR(0, 1.35, 0), 'I10b her (line 5)', ('her',))
    tr.cut(750, B, HR(0.8, 1.2, 0.95), HR(0.2, 1.02, 0.12), 'I11 hand on the sword', ('her',))
    tr.cut(790, A, HR(0.5, 1.45, 1.7), HR(0, 1.6, 0), 'I12a standing up', ('her',))
    # the silhouette against the moon where no line plays (820-838), then her turn to the actor and the smile in one close shot
    # from the actor's side (lines 6 and 7; the video's I13 framing)
    # (12-22g: the lens 1 b up, was 0.25: the disc stands on her hat; from the floor the hat hid all of it)
    tr.cut(820, B, ST(0, 1.0, 16.0), HR(0, 1.7, 0), 'I12 against the moon', ('her', 'moon'))
    tr.cut(838, A, ST(0.25, 1.75, 19.3), HR(0, 1.7, 0), 'I13 the turn, smile', ('her',))
    tr.cut(960, B, WP(878, 204.5, 2), WP(858, 203, 14), 'I14 the field', ())
    tr.cut(980, A, HR(0.7, 2.25, 1.5), HR(0, 1.9, 0), 'I14b her (line 8)', ('her',))
    # lines 9 and 10: a close shot before her that walks back with her (an HR eye moved onto itself is placed in her frame
    # every tick): the walk with the hand on the brim, the stop, the hat tipped back
    # (12-22g: the lens at 1.76, was 1.65: level with the raised brim, it saw the hat without one as she stepped off the rock)
    tr.cut(1040, B, HR(-0.45, 1.76, 1.75), HR(0, 1.65, 0), 'I15 walk, hat tipped', ('her',))
    tr.track(e('walk'), e('stop'), every=24)                         # the lens walks back before her (0.075 b/t, four segments)
    # round V (T1-STAGE-4: from under her path she was a 40-px speck in the dome): the leap from the side, 4.6 b off the
    # axis at her landing's depth: she crosses the frame a third of its height tall; the lens follows her (chase)
    tr.cut(1230, A, ST(-4.6, 1.3, 9.2), HR(0, 1.0, 0), 'I16 leap', ('her',))
    # (round W, T3-CHASE-1: the per-tick chase stepped up to 39 px with reversals) 4-tick segments led along her arc
    tr.track(e('leap'), e('land') + 1, every=4)
    tr.cut(1260, B, ST(1.6, 0.5, 4.2), HR(0, 0.9, 0), 'I17 landing', ('her',))
    # (HF-B, HB-07) under the brim: the lens a little over her eye line, so her low, forward-tipped brim (intro_end 0-40, head
    # about 25-44 degrees down) lies between it and her eyes (every eye pixel: the face's rows 4-5). It opens 2.0 b out on the
    # crouched figure and pushes in once she has risen (1298-1312) to 1.25 b: her mouth shows under the brim edge from 1302,
    # her eyes only when the brim lifts (1330-1346); the lens stays >= 0.5 b from the brim (her_tracks.json; test_seq F3)
    # (12-22g: 5 cm higher over the raised brim, and up with the brim as it lifts: at its height it was a bare line)
    tr.cut(1290, A, HR(0.15, 2.0, 1.9), HR(0, 1.55, 0), 'I18 under the brim', ('her',))
    tr.move(1298, 1312, eye=HR(0.15, 1.9, 1.4), ease='io')
    tr.move(1330, 1344, eye=HR(0.15, 2.1, 1.4), ease='io')
    tr.cut(1350, B, HR(0.4, 1.4, 1.6), HR(0, 1.3, 0), 'I19 draw, stance', ('her',))
    tr.move(1350, 1400, eye=HR(0.6, 1.3, 3.2))
    # ('actor?': the lens starts before the actor and arcs back over its head: the actor is in the picture from 1426 on)
    tr.cut(1406, A, ST(0.6, 1.8, 3.0), ST(0, 1.5, 6.5), 'I20 back to the player', ('her', 'actor?'))
    tr.move(1406, 1421, eye=ST(0.3, 2.9, 0.0))                       # the arc over the actor's head ...
    tr.move(1421, 1436, eye=ST(0, 2.6, -3.4))                        # ... to the F5 camera's place
    TRACKS['intro'] = tr
    STAGED['intro'] = [(0, 'ST', SEAT_F, 'seated'), (1148, 'ST', WALK_F, 'the walk ends'), (1258, 'ST', END_F, 'the landing'),
                       (1440, 'ST', END_F, 'control')]
    # ---- I1-I2: the ambient, the wind (2 s), the actor's steps (its clip's footfalls). scarlet/ pack: no rift closing behind
    # the actor any more (the kit's arrive_rift: the dungeon rift is gone; the player walks in from the valley)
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
    # ---- I3-I4: one petal falls through the moon shot and settles on her right hand. Round W (T3-PETAL-I3 / -I4: it popped in
    # at full size mid-frame; on her hand it was a 330 x 510 px card that rolled toward the lens and vanished at its biggest):
    # it enters from above the picture (2.5 b before the lens, above the top edge at a field of view of 90) and falls out at the
    # bottom (124-170); in I4 a smaller card (PETAL_HAND) drops onto the cup in her hand (176-190), stands in it, and is
    # lifted off by the wind to her left, away from the lens, shrinking to nothing (207-217) before it goes. (12-22g: its places
    # are in HER frame: the mover runs as the petal, whose own yaw is 0, so it flew off in a direction of the world, into the
    # lens; and the kit's slow rock, a new interpolation every 20 ticks, is off before the shrink, or it takes its place)
    p1 = PETAL[0]
    s.at(I3_P0, petal_summon(p1, before_cam(A, 0.6, I3_Y[0], 2.5)), snd('cs0_petals'))
    for t in range(I3_P0 + 1, 170):
        u = (t - I3_P0) / (170 - I3_P0)
        s.at(t, petal_move(p1, before_cam(A, 0.6 - 0.9 * u + 0.12 * math.sin(u * 2 * math.pi * 1.5), I3_Y[0] + (I3_Y[1] - I3_Y[0]) * u, 2.5)))
    s.at(170, petal_kill(p1))
    if K.prop('petal_big', look='whole'):
        px, py, pz = PETAL_REST
        on_hand = lambda h, x=0.0, z=0.0: (f'at {ANCHOR} rotated as {BODY} rotated ~ 0 '     # noqa: E731
                                           f'positioned ^{num(px + x)} ^{num(h)} ^{num(pz + z)}')
        s.at(176, api.rig('anchor/hand_r'), petal_summon(p1, on_hand(0.8), B, scale=PETAL_HAND))
        for t in range(177, 207):
            h = max(py, 0.8 - (0.8 - py) * (t - 176) / 14)
            s.at(t, api.rig('anchor/hand_r'), petal_move(p1, on_hand(h), B))
        # 207-217: lifted off her hand by the wind to her left (away from the lens), shrinking to nothing (one interpolation)
        s.at(207, f'tag @e[type=minecraft:item_display,tag={p1}] remove {PETAL_ROCK}',
                  f'execute as @e[type=minecraft:item_display,tag={p1},limit=1] run data merge entity @s {{start_interpolation:0,'
                  f'interpolation_duration:10,transformation:{{scale:[0f,0f,0f]}}}}')
        for t in range(207, 218):
            u = (t - 206) / 11
            s.at(t, api.rig('anchor/hand_r'), petal_move(p1, on_hand(py + 0.12 * u, 0.5 * u, -0.15 * u), B))
        s.at(218, petal_kill(p1))
    # ---- I6-I10: the bottle (rock bare 326, pour 359, back 424), the cup to the moon (the halo brighter 474-530, the chime
    # 486), the drink 612, the cup set down 700 (rock set)
    s.at(e('take_bottle'), rock('bare')).at(e('pour', 7), snd('cs0_pour'))
    # (12-23) the sake itself: a thin pale stream from the bottle's mouth into the cup while both hang still, 360-388
    s.me(e('pour', 8), f'execute positioned ^0.127 ^ ^0.455 run summon minecraft:item_display ~ ~ ~ {{Tags:["{PROP_T}","{PROP_T}_sake"],'
         'item:{id:"minecraft:white_stained_glass",count:1},item_display:"none",brightness:{sky:15,block:13},transformation:{translation:[0f,0.072f,0f],'
         'left_rotation:[0f,0f,0f,1f],scale:[0.012f,0.144f,0.012f],right_rotation:[0f,0f,0f,1f]}}', y=.706)
    s.at(e('pour', 36), f'kill @e[type=minecraft:item_display,tag={PROP_T}_sake]')
    s.at(e('bottle_down', 10), rock('bottle'), snd('cs0_cup'))
    s.at(e('raise', 4), halo(True)).at(e('raise', 16), snd('cs0_moon')).at(530, halo(False))
    s.at(e('drink', 12), snd('cs0_sip'))
    s.at(e('cup_down', 12), rock('set'))
    # ---- I11: both hands on the sheathed sword: the chain's sound 758, the white glint at the scabbard's mouth 770
    # (12-22g: 0.17 b nearer to the lens than the scabbard_mouth anchor, HR(.34, .68, .29): the anchor lies in her fist)
    s.at(e('grip', 2), snd('scab_raise'))
    s.me(e('glint', 6), f'execute positioned ^-0.34 ^ ^0.29 run {K.p("glint", c=api.C_WHITE)}', y=.68)
    # ---- I12: she stands up on the rock (the clip), turns to the actor 840-880 (4.5 deg / t, then exactly)
    turn = mv.turn('turn_pl', f'entity {PLB} feet', 4.5, 'the avatar', right=True)
    for t in range(e('turn'), e('turn', 40)):
        s.at(t, turn)
    s.at(e('turn', 40), FACE_ACTOR)
    # ---- I14: the field (the petals drift, the leaves' sound; 12-22g: from the shot's start, they came when it was over)
    s.st(e('l8', -34), WP(868, 203, 8), K.p('petals_drift')).at(e('l8', 10), snd('cs0_petals'))
    # ---- I15: off the rock 1040-1052 (rock and props gone 1052), the walk f 20.73 -> 13.5 (1052-1148, 0.075 b/t)
    walk = mv.add('walk', [cand(floor_pt(WALK_F), glide(e('stop') - e('walk')))],
                  f'I15 the walk to f {WALK_F} over {e("stop") - e("walk")} t (0.075 b/t)')
    s.at(e('walk'), rock_kill(), api.rig('look/props/none'), FACE_ACTOR, walk)
    for t in range(e('walk'), e('stop'), 12):
        s.at(t, snd('grass_step'))
    # ---- I16-I17: the leap f 13.5 -> 6.5 (1234-1258, apex 4.5 b), the afterimages, the landing (dust ring)
    lp = mv.add('leap', [cand(floor_pt(END_F), leap(e('land') - e('leap'), 45))], f'I16 the leap to f {END_F} (apex 4.5 b)')
    s.at(e('leap'), lp, snd('leap'))
    # (12-22g: from her chest: the preset puts its card 1.2 b under the point it is called at; in the air it hung at her feet)
    for t in (e('leap', 2), e('leap', 10)):
        s.me(t, K.p('afterimage', len=20), y=1.2)
    s.me(e('land'), K.p('dust_ring', r=12), y=.1).at(e('land'), snd('land_far'))
    # ---- I18-I20 on the intro_end clip: line 11, the draw (her names on the bar while the registry has them, the glint at the
    # blade tip, the white-lilac crescent), music 1
    assert api.LINE_AT[11] == ('intro_end', ev('intro_end', 'l11'), api.LINE_AT[11][2])
    s.at(api.SKIP_T, api.play('intro_end'), FACE_ACTOR)
    say(s, x('l11'), 11)
    s.at(x('draw', -4), snd('draw_spin'))
    s.at(x('draw'), L.title(*api.TITLE), snd('draw'))
    # (12-22g) the crescent stands on her right side and sweeps from low right over her head with the blade, 2 t later (a flat
    # one round her waist ran against the blade, its dust at the lens); the glint on the blade itself once it is out
    s.fx(x('draw', 3), 'blade_mid', K.p('glint', c=api.C_WHITE))
    s.me(x('draw', 2), K.p('qi_arc', r=16, yaw=180, pitch=0, roll=-60, c=api.C_LILAC))
    s.at(x('music'), api.music(1)).at(LOCK['intro'][1] - HB_PRE, K.ovl(*HB_MASK))
    mv.write(W)
    head = ('CS0 intro (hr_design §3.1): 20 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: '
            'line 11, the draw, the stance.')
    stage0 = [f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
              f'summon minecraft:marker {api.xyz(P0, 3)} {{Tags:{tags(STAGE_T)}}}',
              f'execute as {STAGE} at @s facing {api.xyz((api.SEAT_POS[0], P0[1], api.SEAT_POS[2]), 3)} run tp @s ~ ~ ~ ~ 0',
              '# the one avatar teleport: the player (and with them the avatar and the fall marker) to the stage origin, under the',
              '# arrival blindness',
              f'execute as {PL} at {STAGE} run tp @s ~ ~ ~ ~ 0', f'execute as {PL} run function rlk:view/sync',
              f'execute at {STAGE} run tp @e[tag=rlk_safe,limit=1] ~ ~ ~']
    write(W, 'intro', s, head, api.SEQ_LEN['intro'], track=tr, skip=True,
          start_head=stage0 + [*stands(tr), L.cam_resend(CS0_RESEND), *actor_spawn('cs0'), api.play('intro')],
          cancel=[stop_wind, KILL_PROPS] + halo(False))
    # ---- the skip (the core calls it after api.SKIP_HOLD t of sneak, then sets #sq to SKIP_T - 1: the next tick is I18)
    b18 = tr.shot_at(api.SKIP_T)
    assert b18.t == api.SKIP_T and b18.name.startswith('I18'), b18.name
    W.w('seq/intro/skip', [
        '# The intro skip (@s = the body; hr_design §3.1, v_brief VC 8): the black falls; under it the intro is cleared (a line on',
        '# screen, the wind, the rock and the props, a move in progress, the petal), she stands at f 6.5 facing the actor (the',
        '# landing\'s place) and her model with her (RIG_NOW: the rig\'s own follow runs in the tick\'s stale position, so without',
        '# it she stayed on the rock until the fight began), both cameras are made anew on I18; seq/intro/skipgo then sets #sq to',
        '# 1289 and the next tick plays intro_end from its tick 0. The actor shows its tick 1290 by itself (#cavT cine follows',
        '# #sq). Line 11 (while it has a text) is typed on the camera text, under the black until that has faded.',
        *[c for c in (K.hud('clear'), *LINE_OFF, K.ovl('black', 0, 20, 6), stop_wind) if c], *halo(False), HUD_HOLD, KILL_PROPS,
        STOP, rock_kill(), api.rig('look/props/none'),
        f'execute {floor_pt(END_F)} run {TP}', FACE_ACTOR, RIG_NOW,
        *skip_cams(tr, b18)])
    mv.write(W)


# =============================================================================================================================
# CS1 — the 60 % cutscene (hr_design §3.2; clip cs1 720) and its skip (-> #sq 566)
HER_F = 9.0                                                          # her mark: 9 b ahead of the actor
S13_T = 654                                                          # (HF-B) the wide of 홍련일섬 after line 16 (618 + 36)
S11_T = 608                                                          # the cut to S11: two ticks before she sinks into the iai
#                                                                      stance (609: in S10's close frame her face would dip under line 15)
# ---- S11 (round W; the user: "the petal is too small, and it feels like cutting one that hangs in the air, not one coming
# down"). The petal FALLS: summoned high above the frame during S10 (behind that lens), it drifts down with a sway through
# S11's foreground, on her left of the frame, and is still falling when her draw meets it: at CUT_T the blade of her clip
# (cs1 643-649, a level cut at her waist: tools/scarlet_cine.mjs DRAW_GE / DRAW_TH) passes through S11_CUT, the petal's
# place on that tick (test_seq P1: within 0.15 b of the blade's line by her_tracks.json). After it the two halves (the
# pack's half-petal models, tools/build_blank_tex.py) fall apart and on. The lens is 1.2 b from the cut point: the petal is
# about 370 px tall at 1080p at a field of view of 90 (520 at 70, 260 at 110); her face is 100 px clear of it on its
# other side for the whole of line 16 (test_seq P3).
CUT_T = 647                                                          # the tick her blade passes the petal
S11_CUT = HR(-1.0, 0.92, 1.15)                                       # ... there (on her blade's line at CUT_T): 1.15 b before her, 1 b to her left, waist high
S11_EYE = HR(-0.75, 1.15, 2.3)                                       # the S11 lens: 2.0 b from her head, 1.2 b from the cut point
S11_LOOK = HR(-0.65, 1.38, 0.5)
PETAL_S = 0.95                                                       # the cut petal's card (the kit's is 0.8): 0.82 b of petal
PETAL_ART = (0.625, 0.86)                                            # the petal's art on its card (width, height; petal_big_0)
PETAL_FALL, PETAL_V = 46, 0.055                                      # ticks it falls before the cut, b / t (1.1 b / s)
PETAL_SWAY, PETAL_SWAY_T = 0.12, 26                                  # the sway across the picture (b), its period (t)
HALF_T = 17                                                          # ticks the halves fall on after the cut
HALF_FLOOR = 0.06                                                    # ... and no lower than this over the floor


def petal_fall(t):
    """The falling petal's centre at tick t <= CUT_T (in her frame): straight down at PETAL_V with a sway along her
    left-right (across S11's picture), on S11_CUT at CUT_T with its full downward speed."""
    n = CUT_T - t
    return HR(S11_CUT[1] + PETAL_SWAY * math.sin(2 * math.pi * n / PETAL_SWAY_T), S11_CUT[2] + PETAL_V * n, S11_CUT[3])


def half_fall(which, k):
    """A half's centre k ticks after the cut: both keep falling; the upper one ('a') is carried along the blade's way (to
    her left and back) and falls slower at first, the lower one ('b') drops on at the petal's speed and drifts the other way."""
    vx, vy, vz, g = {'a': (-0.050, -0.012, -0.030, 0.0030), 'b': (0.022, -PETAL_V - 0.005, 0.012, 0.0020)}[which]
    return HR(S11_CUT[1] + vx * k, max(HALF_FLOOR, S11_CUT[2] + vy * k - g * k * k), S11_CUT[3] + vz * k)   # never under the floor


K1 = ST(*api.CONTACT['K1'][2])                                       # the blade lock
S2_T = 9                                                             # the cut to the clash (she arrives at 10)
S9B_T = 446                                                          # the cut to the drink's profile shot
S5_UP, S5B_T = 6.5, 198                                              # the overhead shot's height; the cut to the waiting actor


def her_mark(mv):
    """m/mark: her at ST(0, 0, 9.0), instantly (mv/ok as the design asks; a stage whose 9-b point is outside the safe disc:
    the nearest mark that passes, last the arena-floor check), facing the actor."""
    return mv.add('mark', [cand(floor_pt(d), TP, ok) for d, ok in ((HER_F, OK), (8.0, OK), (7.0, OK), (HER_F, OKW), (7.0, OKW),
                                                                   (5.0, OKW))],
                  'Her mark 9.0 b before the actor on the stage axis (candidates in order; none passes: she stays)')


def build_cs1(W):
    s, mv = Seq('cs1'), Moves('cs1')
    e = lambda k, d=0: ev('cs1', k, d)                                # noqa: E731
    tr = C.Track('cs1', {'ST': STAGE, 'HR': BODY}, LOCK['cs1'][1], lift=LIFT, over=OVER, her=her_of('cs1'), inside=CAMIN,
                 text=api.CAM_TEXT)
    # (round W: S1 holds through her lunge 6-9, both figures whole in the wide frame; S2 opens on the blades meeting)
    tr.cut(0, A, ST(-9.0, 2.2, 4.5), ST(0, 1.2, 4.5), 'S1 apart', ('her', 'actor'), full=True)
    tr.cut(S2_T, B, ST(-2.8, 1.3, 1.15), ST(0, 1.42, 1.15), 'S2 clash', ('her', 'actor'))
    tr.move(S2_T + 1, 22, eye=ST(-1.75, 1.42, 1.15))
    tr.cut(34, A, ST(-13.0, 3.0, 4.0), ST(0, 1.0, 4.0), 'S3 pushed apart', ('her', 'actor'))
    tr.cut(84, B, ST(0.55, 1.75, -1.3), ST(0, 1.4, 9.0), 'S4 over the shoulder', ('her', 'actor?'))
    # (HF-B, HB-06) line 13 (110-161) on a close shot of her: the over-the-shoulder wide keeps the beat before it
    tr.cut(110, A, HR(0.45, 1.45, 1.7), HR(0, 1.6, 0), 'S4b her (line 13)', ('her',))
    # S5 (round W, the user: "the view from above does not show both avatars"): straight down from 6.5 b over the middle
    # of the stage axis, the axis lying ACROSS the picture (screen-up = the actor's right: she on the left, the actor on the
    # right, as in S1): both figures head to foot inside the picture at a field of view of 70, 90 and 110 (at 70 the picture
    # is 16.2 x 9.1 b on the floor; the figures stand 9 b apart). It was 5 b up with the axis running up the picture: 7 b
    # of floor at 70 (10 b at 90), the two figures just outside the top and the bottom edge. S5b: the actor waiting, while
    # she sheathes and takes the bottle (the clip's cut at 200: off screen)
    tr.cut(180, B, ST(0, S5_UP, 4.5), ST(0.05, 0, 4.5), 'S5 from above', ('her', 'actor'), full=True)
    tr.cut(S5B_T, A, ST(0.85, 1.55, 2.3), ST(0, 1.4, 0), 'S5b the actor waits', ('actor',))
    tr.cut(220, B, HR(0.5, 1.6, -1.6), ST(0, 1.2, 0), 'S6 hat swing', ('her', 'actor'))
    tr.cut(276, A, HR(0.2, 1.45, 1.9), HR(0, 1.45, 0), 'S7 the bottle', ('her',))
    # S8: on the actor's left (the design's ST(0.5, 1.5, 1.8) is where the point of its blade comes up in the half guard
    # 350-370: 0.15 b from the lens by lane H3's manifest)
    tr.cut(340, B, ST(-0.7, 1.5, 2.1), ST(0, 1.45, 0), 'S8 the actor', ('actor',))
    tr.cut(380, A, HR(-0.3, 1.5, 1.5), HR(0, 1.5, 0), 'S9 the offer', ('her',))
    # S9b (round W, the drink): from her right front, three quarters on her face: the bottle comes up before her mouth and
    # tips back with her head in profile (from straight ahead its base covered her face); no line plays here
    tr.cut(S9B_T, B, HR(1.05, 1.55, 0.8), HR(0, 1.52, -0.1), 'S9b the drink', ('her',))
    tr.cut(500, A, HR(0.1, 1.38, 0.95), HR(0, 1.6, 0), 'S10 under the brim', ('her',))
    # (HF-B, HB-06) line 16 (618-653): S11 is a close shot of her in the iai stance from her front left; it holds through
    # the draw and the slash to the line's end. Round W: the petal falls through its foreground on the other side of the
    # picture from her face and is cut on its way down (S11_CUT, CUT_T: see above)
    tr.cut(S11_T, B, S11_EYE, S11_LOOK, 'S11 the petal, her iai', ('her',))
    # (the design's eye r 0.4 hides her behind the actor: 1.2 b to the right shows both, the actor near, her beyond)
    tr.cut(S13_T, A, ST(1.2, 2.1, -4.2), ST(0.2, 1.2, 4.0), 'S13 홍련일섬', ('her', 'actor?'))
    TRACKS['cs1'] = tr
    STAGED['cs1'] = [(0, 'ST', HER_F, 'S1 apart'), (10, 'ST', LOCK_F, 'the lock'), (50, 'ST', HER_F, 'landed'),
                     (720, 'ST', HER_F, 'the end')]
    mark = her_mark(mv)
    # ---- S1: the white mask (hides the game-mode switch, the actor's spawn and her placement)
    s.at(0, K.ovl('white', 0, 2, 2))
    # ---- S2: the lunge f 9.0 -> 1.5 (6-10), the cut stopped at K1 at 10: the gold flash, arcs 14-22, sparks every 3 t 12-30
    lunge = mv.add('lunge', [cand(floor_pt(d), glide(e('lock') - e('lunge'))) for d in (LOCK_F, LOCK_F + 0.6)], f'S2 the lunge to f {LOCK_F}')
    s.at(e('lunge'), lunge, snd('lunge'))
    for t in range(e('lunge'), e('lock') - 2, 2):                    # (12-22g: not at 8: that one stood in the clash's frame)
        s.me(t, K.p('afterimage', len=20), y=0)
    s.at(e('lock'), gold(0, 1, 2)).st(e('lock'), K1, K.p('clash_gold')).at(e('lock'), snd('blade_lock'))
    # (round Y) the impact of a 1.7 b/t lunge: sparks from the contact tick, the heavy clash under the lock's ring
    s.st(e('lock'), K1, K.p('clash_spark')).st(e('lock', 1), K1, K.p('clash_spark'))
    for c in CLASH_HEAVY:
        s.st(e('lock'), K1, c)
    for t in range(e('lock', 4), e('lock', 13), 2):
        s.st(t, K1, K.p('clash_arc'))
    for t in range(e('lock', 2), e('push', 1), 3):
        s.st(t, K1, K.p('clash_spark'))
    s.at(e('lock', 4), snd('arc_crackle')).at(e('lock', 8), snd('arc_crackle'))
    # ---- S3: shoved off 30-34, the leap back f 1.5 -> 9.0 (34-50, apex 1.2 b), lands low
    back = mv.add('back', [cand(floor_pt(d), leap(e('land') - e('leap'), 12), ok) for d, ok in ((HER_F, OK), (8.0, OK), (7.0, OK),
                                                                                             (HER_F, OKW), (7.0, OKW), (5.0, OKW))],
                  'S3 the leap back to her mark (apex 1.2 b)')
    s.at(e('push', 2), snd('thrown')).at(e('leap'), back).at(e('land'), snd('land_grass'), FACE_ACTOR)
    # ---- S4: line 13; S5: the grass (petals on the wind, a few dark leaves); she sheathes and takes the bottle off screen
    for i in (13, 14, 15, 16):
        assert api.LINE_AT[i][:2] == ('cs1', e(f'l{i}')), i
        say(s, e(f'l{i}'), i)
    s.st(180, ST(0, 0.8, 4.5), K.p('petals_wind')).st(200, ST(0, 0.8, 4.5), K.p('petals_wind'))
    s.st(186, ST(0, 4.0, 4.5), K.p('leaves_dark', n=8))
    # ---- S6: the hat swept off and back on (240 / 260); S9: she drinks from the bottle (464, 478); S10: the props gone 500
    s.at(e('hat_off'), snd('hat_swing')).at(e('hat_on', 2), snd('hat_swing'))
    s.at(e('drink', 6), snd('cs0_sip')).at(e('drink', 20), snd('cs0_sip'))     # (HI) the kit's sip, was a raw stand-in
    s.at(e('props_off'), api.rig('look/props/none'))
    # (round W, T3-PETAL-I3: S10's petal passed behind her head and was never seen: it is gone; the S11 petal falls from above)
    p2 = PETAL[2]
    # ---- S11 (round W): the second petal FALLS through the close frame's foreground (CUT_T - PETAL_FALL .. CUT_T: 601-647,
    # in the picture from about 609 at a field of view of 90) and her draw meets it at CUT_T: the glowing line and the
    # glint on that tick; the two halves fall apart from the next
    pp = S11_CUT
    t0 = CUT_T - PETAL_FALL
    s.at(t0, petal_summon(p2, at_pt(petal_fall(t0)), scale=PETAL_S))
    for t in range(t0 + 1, CUT_T + 1):
        s.at(t, petal_move(p2, at_pt(petal_fall(t))))
    s.at(CUT_T, petal_look(p2, 'cut', scale=PETAL_S), snd('petal_cut'))
    # (12-22g) the glint 0.1 b behind the petal as the lens sees it: on the petal it covered the cut
    d = [a - b for a, b in zip(pp[1:], S11_EYE[1:])]
    gl = HR(*(a + 0.1 * x / math.hypot(*d) for a, x in zip(pp[1:], d)))
    s.at(CUT_T, f'execute {at_pt(gl)} run {K.p("glint", c=api.C_WHITE)}' if K.p('glint', c=api.C_WHITE) else None)
    # ---- S12: the draw at 642: negative 3 t, pink-white 3 + 4 t
    s.at(e('draw'), K.ovl('negative', 0, 3, 0), snd('negative')).at(e('draw', 3), K.ovl('pinkwhite', 0, 3, 4))
    # ---- S13 홍련일섬: the red line across the view through the actor's chest (650), the petal burst at her, the red tint,
    # the slash; the arena turns crimson and the rig's P2 accents at 660; the dark leaves in two halves on consecutive
    # ticks (one burst of 40 is too many commands for a tick); music 2 at 676. The petal's halves (CUT_T + 1 .. + HALF_T):
    # each its own card, falling on and apart, turning
    s.at(CUT_T + 1, petal_kill(p2), half_summon(p2, 'a', at_pt(half_fall('a', 1)), PETAL_S), half_summon(p2, 'b', at_pt(half_fall('b', 1)), PETAL_S))
    s.at(CUT_T + 2, half_turn(p2, 'a', -1.1, HALF_T - 2), half_turn(p2, 'b', 0.8, HALF_T - 2))
    for k in range(2, HALF_T):
        s.at(CUT_T + k, half_move(p2, 'a', at_pt(half_fall('a', k))), half_move(p2, 'b', at_pt(half_fall('b', k))))
    s.at(CUT_T + HALF_T, half_kill(p2))
    s.st(e('slash'), ST(0, 1.3, 0), K.p('scarlet_line', len=600, yaw=90, roll=13))
    s.at(e('slash'), K.ovl('red_tint', 0, 4, 20), snd('iai_slash'))      # (HI) the kit's 홍련일섬 recipe, was a raw stand-in
    s.me(e('slash'), K.p('petal_burst', r=20))
    s.me(e('slash', 6), K.p('leaves_dark', n=20), y=6).me(e('slash', 7), K.p('leaves_dark', n=-20), y=6)
    s.at(e('recolour'), api.arena_look('crimson'), api.rig('look/phase/p2'))
    s.at(e('music'), api.music(2)).at(LOCK['cs1'][1] - HB_PRE, K.ovl(*HB_MASK))
    mv.stage(api.STAGE_FMAX['cs1'])
    head = ('CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, 홍련일섬, the crimson field; '
            'locked 0-720, skippable 40-560 -> 566.')
    write(W, 'cs1', s, head, api.SEQ_LEN['cs1'], track=tr, skip=True,
          start_head=[mv.ref('stage'), 'scoreboard players set #mbNoLeash mb 1', STOP, mark, FACE_ACTOR, RIG_NOW, *stands(tr),
                      *actor_spawn('cs1'), api.play('cs1')],
          cancel=[KILL_PROPS])
    # ---- the skip (the core counts the hold, calls this, then sets #sq to 565: the next tick is 566, inside S10)
    to = api.SKIP['cs1']['to']
    s10 = tr.shot_at(to)
    assert s10.name.startswith('S10') and not s10.moves, s10.name
    seek = [f'scoreboard players set @s {RIG_T} {to - 1}'] if api.rig_real() else []
    W.w('seq/cs1/skip', [
        '# The CS1 skip (@s = the body; hr_design §3.2): the black falls; under it a line on screen and the petals go, she stands on her',
        f'# mark facing the actor with the sword sheathed, the hat on and the bottle gone (the state of tick {to}), her clip is',
        f'# moved to tick {to - 1} (the rig shows {to} at the next rig/tick: the clip keys every part there), her model put at the',
        f'# mark now (RIG_NOW), both cameras made anew on S10; seq/cs1/skipgo then sets #sq to {to - 1}. Line 15, line 16 and the',
        '# slash follow.',
        *[c for c in (K.hud('clear'), *LINE_OFF, K.ovl('black', 0, 20, 6)) if c], HUD_HOLD, KILL_PROPS, STOP, mark, FACE_ACTOR,
        RIG_NOW,
        api.rig('look/sword/sheathed'), api.rig('look/hat/worn'), api.rig('look/scabbard/hip'), api.rig('look/props/none'),
        api.rig('look/face/calm'), *seek,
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


def build_repel(W):
    s, mv = Seq('repel'), Moves('repel')
    e = lambda k, d=0: ev('repel', k, d)                              # noqa: E731
    assert [e(k) for k in api.COUNTER_EV] == [49, 101, 129]
    at60 = f'if score #sq_at {OBJ} matches 60'
    at5 = f'if score #sq_at {OBJ} matches 5'
    tr = C.Track('repel', {'ST': STAGE, 'HR': BODY}, LOCK['repel'][1], lift=LIFT, over=OVER, her=her_of('repel'), inside=CAMIN,
                 text=api.CAM_TEXT)
    # (round W: she lands 1.3 b beyond KR, the bodies apart: the lock from the side at its middle, both whole in the picture)
    tr.cut(0, A, ST(-2.3, 1.35, 1.0), ST(0, 1.6, 1.0), 'R0 deflect / R1 blade lock', ('her', 'actor'))
    tr.move(4, 26 - 1, eye=ST(-1.9, 1.35, 1.0), look=ST(0, 1.5, 1.0))
    # R2 / R3: further round to the actor's right than the design's ST(1.9, 1.5, -0.4): from there the actor, stepping in to
    # f 0.5, stands before her (shot sheet); here the hilt on her hat is between the two heads. (12-22g: from 42, was 26: the
    # actor's head covers the seized wrist from this side; the lens of the lock holds through the grab at 36)
    tr.cut(42, B, ST(2.2, 1.5, 0.1), ST(0, 1.4, 0.8), 'R3 hat strike', ('her', 'actor'))
    # R4 (round X: the actor hops back to f -0.7 and cuts from a sword's reach, then passes her right side 1 b off): from the
    # actor's left, wide, both figures side-on (from ST(-2.2, 1.2, 2.4) the pass-by filled the lens)
    tr.cut(52, A, ST(-3.6, 1.5, 1.6), ST(0, 1.2, 0.4), 'R4 two cuts', ('her', 'actor'))
    # R5: three-quarter from the actor's right (the design's head-on ST(0, 1.6, 3.6) has the actor's head before hers: she
    # stands behind it; from here her head and the hooked arm over the right shoulder are beside the actor's)
    tr.cut(68, B, ST(2.1, 1.6, 2.7), ST(0, 1.3, 1.5), 'R5 back to back', ('her', 'actor'))
    # R6: the design's frame again (HF-B, HB-01: the throw goes low over the actor's right shoulder; the step back and the
    # higher look of H2 were for the old 2.2-b arc)
    # (12-22g: R6 and R8 over the crimson roots, which are 1 b tall: from 0.7 / 0.8 b a plant 1-2 b ahead filled the picture)
    tr.cut(78, A, ST(-2.8, 1.45, 1.8), ST(0, 1.2, 2.0), 'R6 the throw', ('her', 'actor'))
    tr.cut(102, B, ST(1.6, 1.2, 4.6), ST(0, 0.6, 2.6), 'R7 over her', ('her', 'actor'))
    # (round W, T4-REPEL-KICK: the kick was on screen for 3 frames) R8 from 118: the leg drawn back 120-128 and the kick 129 read
    tr.cut(R8_T, A, ST(-2.4, 1.4, 2.6), ST(0, 0.75, 2.8), 'R8 the kick', ('her',))
    tr.cut(132, B, ST(-5.0, 2.4, -2.0), ST(0, 1.0, 4.0), 'R9 apart (60 % only)', ('her', 'actor'))
    TRACKS['repel'] = tr
    STAGED['repel'] = [(6, 'ST', REPEL_F, 'the lock'), (36, 'ST', 1.1, 'the grab'), (68, 'ST', 1.2, 'back to back'),
                       (101, 'ST', 3.0, 'on her back'), (135, 'ST', 8.0, 'kicked away (60 %)'), (140, 'ST', HER_F, 'the hand-back (60 %)')]
    # ---- R0: she drops onto the raised blade: 1 b above ST(0, 0, REPEL_F0) at tick 0, down to f REPEL_F by 6; the gold wash, the gold
    # star and the light column at KR, the deflect
    drop = mv.add('drop', [cand(floor_pt(REPEL_F0), 'tp @s ~ ~1 ~')], f'R0 her place at tick 0: 1 b above ST(0, 0, {REPEL_F0}), the dive\'s end')
    land = mv.add('land', [cand(floor_pt(d), glide(6)) for d in (REPEL_F, REPEL_F + 0.5)], f'R0 down onto the blade: f {REPEL_F} by tick 6')
    s.at(0, gold(0, 4, 3), snd('deflect')).st(0, KR, K.p('clash_gold')).st(0, KR, K.p('light_column'))
    # ---- R1: the blade lock (sparks every 3 t, the blade ticks 8 / 16); R2: her sword wrist seized 36, f 1.1 (30-36)
    for t in range(4, 26, 3):
        s.st(t, KR, K.p('clash_spark'))
    s.at(8, snd('blade_tick')).at(16, snd('blade_tick'))
    s.at(30, mv.add('in', [cand(floor_pt(1.1), glide(6))], 'R2 she is pulled to f 1.1')).at(e('grab'), snd('grabbed'))
    # ---- R3: the hilt on her hat crown at 49: the gold star (12-22g: at the contact KH itself: the rig's anchor is read before
    # this tick's pose is shown, .45 b beside it), hp1
    s.st(e('strike'), ST(*api.CONTACT['KH'][2]), K.p('clash_gold')).at(e('strike'), sig('hp1'), snd('hat_clash'))
    # ---- R4: the actor's two cuts (56 rising, 62 level; white-gold: the player's cuts are never lilac), she staggers to f 1.2.
    # 12-22f: the light lies on the way of the actor's own blade (53-56 up from the lower left, 61-64 past her)
    cut_at = ST(0, 1.2, 1.0)
    s.st(e('cut1'), cut_at, raw('entity.player.attack.sweep', 0.7, 1.2)).st(e('cut2'), cut_at, raw('entity.player.attack.sweep', 0.7, 1.4))
    actor_cut(s, 'rc1', 'repel', e('cut1', -3), e('cut1'), ST(-3.6, 1.5, 1.6))
    actor_cut(s, 'rc2', 'repel', e('cut2', -1), e('cut2', 2), ST(-3.6, 1.5, 1.6))
    s.at(e('cut1'), mv.add('stagger', [cand(floor_pt(1.2), glide(8))], 'R4 she staggers to f 1.2'))
    # ---- R5: back to back (the step 68); R6: thrown over the actor's shoulder 78 -> on her back at f 3.0 at 101, the dust ring,
    # hp2. (HF-B, HB-01) a low arc (THROW_H): her clip carries her pelvis over the actor's right shoulder, the actor's hands on
    # her sword forearm to 96; the old 2.2-b apex sailed her 2 b over a bent actor
    s.st(68, ST(0, 0, 1.8), snd('step_light'))
    toss = mv.add('toss', [cand(floor_pt(d), leap(e('land') - e('throw'), THROW_H)) for d in (3.0, 2.4)],
                  f'R6 the throw: over the actor\'s shoulder to f 3.0 (apex {THROW_H / 10} b)')
    s.at(e('throw'), toss, snd('thrown'))
    s.me(e('land'), K.p('dust_ring', r=15), y=.1).at(e('land'), sig('hp2'), snd('land_back'))
    # ---- R7: lying (the petal burst at 5 % only); R8: the kick at 129 (kept cards: at 5 % it kills her in this tick and
    # death_start's kit clear would take the flash with it), hp3; she slides to f 8.0 by 135 (60 %)
    burst = K.p('petal_burst', r=10)
    s.at(110, gate(at5, [(f'execute positioned ~ ~0.3 ~ run {burst}' if burst else None), snd('petal_break')]))
    s.at(e('kick'), K.fixed('keep_on')).fx(e('kick'), 'chest', K.p('kick_flash')).at(e('kick'), K.fixed('keep_off'))
    slide = mv.add('slide', [cand(floor_pt(d), glide(6)) for d in (8.0, 7.0, 6.0)], 'R8 kicked away: she slides to f 8.0 by 135 (60 %)')
    s.at(e('kick'), snd('kick'), gate(at60, slide), sig('hp3'))
    # the lethal kick (5 %): the core kills her on hp3 in this tick (death_start -> core/stop_all -> this cancel -> the
    # ending's start): the actor is kept for the ending (lane H3: repel 129 = ending 0, no new spawn)
    if api.actor_ready():
        s.at(e('kick'), f'execute {at5} unless score {CX_FP} {OBJ} matches 1 run {sset(KEEP_FP, 1)}')
    # ---- R9 (60 % only): she rolls to her feet and stands at f 9.0 (135-140), the actor lands 139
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
          cancel=[KILL_PROPS], cancel_first=roots(False))


# =============================================================================================================================
# The ending (hr_design §3.5; clip ending 1372 = H) and its tail (scarlet/: no coda): the H pose held, the black at
# H + END_TAIL['black'], the hand-back under it at H + END_TAIL['release'], #sqdone at H + END_TAIL['len']; the framework's
# death finish follows under the black
SEAM_CUT = ('white', 0, 2, 1)      # the opening cut (ovl g, in, hold, out): fully white over ticks 0-1, out at 2
LAND_F = 9.0                       # her landing mark: 9 b from the stage origin (toward the moon, else along the stage)
END_NEAR = 4.5                     # E16: she walks in to 4.5 b
KE2, KE5 = ST(*api.CONTACT['KE2'][2]), ST(*api.CONTACT['KE5'][2])
E2_BACK = (ST(5.0, 1.8, 2.8), ST(0, 1.3, 3.0))     # (HF-B, HB-04) E2's eye / look after the pull-back with the shove (80-90)
E16_D = 1.75                                       # (HF-B) E16: the lens before her face, b
KA = [ST(*api.CONTACT[k][2]) for k in ('KA1', 'KA2', 'KA3', 'KA4')]


def build_ending(W):
    s, mv = Seq('ending'), Moves('ending')
    e = lambda k, d=0: ev('ending', k, d)                             # noqa: E731
    tr = C.Track('ending', {'ST': STAGE, 'ST2': STAGE2, 'HR': BODY}, LOCK['ending'][1], lift=LIFT, over=OVER, her=her_of('ending'), inside=CAMIN,
                 text=api.CAM_TEXT)
    # (round W: her marks 0.6 b farther from the actor - the locks a swordfighter's distance apart - and the aerial duel replaced by
    # the exchange on the ground in close shots between face and abdomen, cut between her side, the actor's side and the blades)
    tr.cut(0, A, ST(-3.6, 1.3, 2.9), ST(0, 1.1, 3.2), 'E1 she rises, the lunge', ('her', 'actor'), full=True)
    tr.cut(54, B, ST(1.6, 1.45, 2.4), ST(0, 1.45, 2.4), 'E2 clash', ('her', 'actor'))
    # (HF-B, HB-04) the shove (80-90: she to f 6.6, the actor to -0.6) left the close frame empty: B pulls back and pans with it
    tr.move(80, 90, eye=E2_BACK[0], look=E2_BACK[1], ease='io')
    tr.cut(94, A, ST(1.2, 0.35, 1.2), ST(0, 1.0, -0.4), 'E3 the actor (skid)', ('actor',))
    tr.cut(118, B, ST(-1.8, 0.5, 3.6), ST(0, 1.1, 1.0), 'E3 the actor (dash-cut)', ('actor',))
    # (round Y) E4 was one far side shot of a 38-t run (14 b off: two small figures jogging). Now: the standoff from the side,
    # drifting in (150-166); her coiling, low from her front left (166-178); the burst from a low side shot that pushes in with the
    # dash toward the point where the blades will meet (178-190); the cut on the impact (E5, 190)
    tr.cut(150, A, ST(-8.0, 1.2, 5.5), ST(0, 1.0, 5.5), 'E4 the standoff', ('her', 'actor'), full=True)
    tr.move(150, 164, eye=ST(-7.0, 1.05, 5.5))
    tr.cut(166, B, HR(0.8, 1.25, 2.0), HR(0, 1.1, 0), 'E4 her, the coil', ('her',))
    tr.cut(178, A, ST(-6.6, 0.75, 5.8), ST(0, 1.0, 5.3), 'E4 the burst', ('her', 'actor'), full=True)
    tr.move(E4_DASH, E4_STOP + 1, eye=ST(-3.4, 1.15, 4.1), look=ST(0, 1.25, 3.6), ease='io')
    tr.cut(190, B, ST(1.75, 1.45, 3.6), ST(0, 1.42, 3.6), 'E5 gold flash', ('her', 'actor'))
    tr.cut(212, A, ST(-1.75, 1.45, 3.65), ST(0, 1.42, 3.65), 'E6 the guard (side)', ('her', 'actor'))
    tr.cut(222, B, HR(0.85, 1.42, 1.05), HR(0.1, 1.3, 0.45), 'E6 a1, her side', ('her',))
    tr.cut(234, A, ST(-1.0, 1.5, 3.35), ST(0.05, 1.4, 2.5), 'E6 the actor', ('actor',))
    tr.cut(250, B, ST(1.6, 1.05, 3.45), ST(0, 1.65, 3.3), 'E6 a2, the blades (low)', ('her', 'actor'))
    tr.cut(270, A, HR(-0.8, 1.42, 1.0), HR(-0.1, 1.3, 0.4), 'E6 her, the wind-up', ('her',))
    tr.cut(280, B, ST(-1.45, 1.85, 6.0), ST(0.1, 1.35, 3.0), 'E6 a3, over her shoulder', ('actor', 'her'))
    tr.cut(292, A, ST(-1.75, 1.45, 3.65), ST(0, 1.42, 3.65), 'E6 a4 the lock (side)', ('her', 'actor'))
    # E7: the spring back seen at its landing: low before her landing mark (ST2 is made at the push-off, 304)
    tr.cut(312, B, ST2(1.3, 0.75, 10.6), ST2(0, 1.0, 8.2), 'E7 the spring, the landing', ('her',))
    tr.cut(338, A, WP(880, 206, 30), MOON, 'E8 the field', ('moon',))
    tr.cut(378, B, ST2(0.8, 1.2, 4.6), HR(0, 1.3, 0), 'E9 sheathe', ('her',))
    # (HF-B, HB-06: lines 17-22 on shots close on her) line 17 (420-477): the sheathe from 1.3 b, her face over the hands at
    # the hip, the red moon behind her head
    tr.cut(420, A, HR(0.45, 1.35, 1.35), HR(0.05, 1.42, 0), 'E9b her, sheathing (line 17)', ('her',))
    tr.cut(470, B, HR(0.2, 1.5, 1.3), HR(0, 1.6, 0), 'E10 her face', ('her',))
    tr.cut(556, A, ST2(0.4, 1.5, 1.7), ST2(0, 1.45, 0), 'E11 the actor', ('actor',))
    tr.cut(616, B, HR(0.45, 1.5, 1.95), HR(0, 1.4, 0), 'E12 turning away', ('her',))
    # line 20 (716-833): close behind her left shoulder (her back to the lens 700-760), so her look back over that shoulder
    # (760-800) turns her face to the lens
    tr.cut(700, A, HR(-0.95, 1.6, -0.85), HR(0, 1.55, 0.15), 'E12 her back, the look back', ('her',))
    tr.cut(846, B, ST2(-0.4, 1.5, 1.6), ST2(0, 1.45, 0), 'E13 the actor', ('actor',))
    tr.cut(882, A, ST2(-2.2, 1.6, -2.6), ST2(1.2, 1.2, 9.0), 'E14 the two', ('her', 'actor?'))
    # line 21 (910-1037): her face from before her (between her and the moon, the actor small beyond her), the lens drifting
    # round to her left as she looks up at the moon (990-1060); the moon over her shoulder where the line has ended. (12-22g:
    # on her left: she looks up to that side; from her right the brim covered her eyes)
    tr.cut(910, B, HR(-0.9, 1.6, 1.45), HR(0, 1.62, 0), 'E14b her (line 21)', ('her',))
    tr.move(960, 1037, eye=HR(-1.0, 1.45, 1.25), ease='io')
    # E15: over her right shoulder to the moon. In her own frame (she has faced the moon since 700, wherever ST2 points); the
    # design's ST2(0.5, 1.6, 8.0) sat 1 b behind her head: the brim hid the moon (shot sheet)
    tr.cut(1038, A, HR(1.3, 1.1, -2.2), MOON, 'E15 the moon', ('her', 'moon'))     # (12-22g: 1.1, was 1.5: the moon under the brim)
    # line 22 (1082-1209): 1.7 b from where her face comes round in the pivot (1072-1094); the lens walks back with her
    # (1094-1154, f 9.0 -> 4.5), the gesture (1160-1196) 1.7 b away
    tr.cut(1072, B, ST2(0.4, 1.6, 9.0 - E16_D), HR(0, 1.6, 0), 'E16 the greeting', ('her',))
    tr.move(1094, 1153, eye=ST2(0.4, 1.6, END_NEAR - E16_D))
    tr.cut(1212, A, HR(0.15, 1.5, 1.15), HR(0, 1.6, 0), 'E17 the hat tip', ('her',))
    tr.move(1290, 1330, eye=HR(0.15, 1.25, 1.15), ease='io')         # (12-22g) down with the tipped brim: her mouth stays in sight
    TRACKS['ending'] = tr
    STAGED['ending'] = [(0, 'ST', 4.8, 'lying'), (22, 'ST', 5.2, 'up'), (54, 'ST', 3.5, 'the lunge'), (86, 'ST', 6.6, 'shoved back'),
                        (136, 'ST', 11.0, 'out of reach'), (E4_STOP, 'ST', EX_F, 'the burst'), (262, 'ST', EX_IN, 'the overhead'),
                        (310, 'ST', EX_OFF, 'pushed off'), (334, 'ST2', LAND_F, 'landed'),
                        (1154, 'ST2', END_NEAR, 'the greeting')]
    # ---- E1: the hard cut (a white flash at tick 0: under it the game-mode switch, the actor, her place on her back at f 4.2);
    # she kips up 6-22 to f 4.6, raises the sword (the violet glow 30-48)
    lie = mv.add('lie', [cand(floor_pt(d), TP) for d in (4.8, 4.0, 3.2)], 'E1 her place at tick 0: on her back at f 4.8')
    s.at(0, K.ovl(*SEAM_CUT))
    s.at(e('up'), mv.add('up', [cand(floor_pt(5.2), glide(16))], 'E1 up to f 5.2'))
    s.at(e('raise', 2), api.rig('look/blade/violet'), snd('blade_charge')).at(48, api.rig('look/blade/off'))
    # ---- E2: both lunge (50-54, she to f 2.9), the brim grazed 52, the lock at KE2 56-80 (sparks every 3 t), the burst at 70,
    # shoved back to f 6.0 (80-86)
    s.at(e('lunge'), mv.add('lunge', [cand(floor_pt(d), glide(4)) for d in (3.5, 4.0)], 'E2 the lunge to f 3.5'))
    s.fx(e('graze'), 'hat_crown', K.p('clash_spark'))
    s.at(e('lock'), snd('blade_lock'))       # (HI) the kit's blade lock (as CS1's K1), was a raw stand-in
    # (round Y) the impact of the two lunges: the gold card and the heavy clash at the contact tick (the flash stays the burst's)
    s.st(e('lock'), KE2, K.p('clash_gold'))
    for c in CLASH_HEAVY:
        s.st(e('lock'), KE2, c)
    for t in range(e('lock'), e('shove'), 3):
        s.st(t, KE2, K.p('clash_spark'))
    s.at(e('burst'), gold(0, 1, 2), snd('bolt_crackle')).st(e('burst'), KE2, K.p('clash_gold'))
    for t in (e('burst'), e('burst', 2), e('burst', 4)):
        s.st(t, KE2, K.p('clash_arc'))
    s.at(e('shove'), mv.add('shove', [cand(floor_pt(d), glide(6)) for d in (6.6, 5.6)], 'E2 shoved back to f 6.6'))
    # ---- E3: the actor skids (steps 96 / 100), dash-cuts into the air (119-123: the light on its blade's way, the dust it leaves);
    # she springs back out of reach to f 11 (116-136)
    s.st(96, ST(0, 0, -1.0), snd('grass_step')).st(100, ST(0, 0, -1.4), snd('grass_step'))
    # (12-23: the plants come back under the full gold flash, was 96: a root could stand in the skid lens, and the next shots showed them before the feet)
    assert tr.shot_at(192).name.startswith('E5 gold flash')
    s.at(192, *roots(False, ROOTS_END))
    s.at(e('back'), mv.add('away', [cand(floor_pt(d), leap(20, 12)) for d in (11.0, 10.0, 9.0, 8.0)], 'E3 she springs back to f 11'))
    s.st(120, ST(0, 1.2, 0.5), raw('entity.player.attack.sweep', 0.7, 1.3))
    # (12-22f: the light lies on the way of the actor's own blade; the old crescent hung over the head in the low shot that follows)
    actor_cut(s, 'ec', 'ending', 119, 123, ST(-1.8, 0.5, 3.6))
    s.st(119, ST(0, 0.1, 0.2), K.p('dust_ring', r=12))               # (12-22g: the afterimage here was HER shape, at the actor)
    # ---- E4: both run in (150-188; she f 11 -> 4.0 at 0.18 b/t), steps every 4 t; E5: cut meets cut at KE5 at 190 (gold)
    # (round Y) the standoff (run 150: a foot set, the blade's low hum at the coil), the burst E4_DASH-E4_STOP: her glide of 6 t
    # (1.04 b/t), the launch (the leap's burst, a sweep, a dust ring where each stood), her afterimages along the way, the dust
    # of the hard stop; E5: cut meets cut at KE5 at 190: the gold flash, the gold card, three ticks of sparks, arcs, the kit's
    # big clash under the round W perfect-parry stack (CLASH_HEAVY)
    assert e('run') == 150 and e('clash') == 190 and e('run') < E4_COIL < E4_DASH < E4_STOP < e('clash') and E4_STOP - E4_DASH <= 8
    s.at(e('run'), snd('grass_step')).at(e('run', 12), snd('grass_step'))
    s.at(E4_COIL, snd('blade_charge')).at(E4_COIL + 2, snd('grass_step'))
    s.at(E4_DASH, mv.add('run', [cand(floor_pt(d), glide(E4_STOP - E4_DASH)) for d in (EX_F, EX_F + 0.6)], f'E4 the burst to f {EX_F}'), snd('leap'))
    s.st(E4_DASH, ST(0, 0.1, 11.0), K.p('dust_ring', r=14)).st(E4_DASH, ST(0, 0.1, 0.0), K.p('dust_ring', r=12))
    s.st(E4_DASH, ST(0, 1.2, 5.5), raw('entity.player.attack.sweep', 0.9, 0.8))
    for t in range(E4_DASH + 1, E4_STOP, 2):
        s.me(t, K.p('afterimage', len=14), y=0)
    s.st(E4_STOP, ST(0, 0.1, EX_F), K.p('dust_ring', r=10)).st(E4_STOP, ST(0, 0.1, 2.5), K.p('dust_ring', r=10)).at(E4_STOP, snd('land_far'))
    s.at(e('clash'), gold(0, 6, 6), snd('clash_big')).st(e('clash'), KE5, K.p('clash_gold'))
    for c in CLASH_HEAVY:
        s.st(e('clash'), KE5, c)
    for d in range(3):
        s.st(e('clash', d), KE5, K.p('clash_spark'))
    s.st(e('clash'), KE5, K.p('clash_arc')).st(e('clash', 2), KE5, K.p('clash_arc'))
    # ---- E6 (round W, w_brief §4.6; the user: the aerial duel "as if thrusters were attached"): the exchange on the ground, 2.25 b
    # apart. At every clash a burst of sparks at the blades' crossing point (clash_spark x 3 over 3 t, the gold flash card and arcs),
    # a flash and a ringing sound; the lock at KA4 throws sparks every 2 t. She steps in for the overhead (254-262) and back
    s.at(254, mv.add('ex_in', [cand(floor_pt(d), glide(8)) for d in (EX_IN, EX_F)], f'E6 the step in to f {EX_IN} (the overhead cut)'))
    s.at(266, mv.add('ex_back', [cand(floor_pt(d), glide(8)) for d in (EX_F, EX_F + 0.4)], f'E6 back to f {EX_F}'))
    for i, k in enumerate(('a1', 'a2', 'a3', 'a4')):
        t = e(k)
        s.st(t, KA[i], K.p('clash_gold')).st(t, KA[i], K.p('clash_spark')).st(t + 1, KA[i], K.p('clash_spark')).st(t + 2, KA[i], K.p('clash_spark'))
        s.st(t, KA[i], K.p('clash_arc')).st(t + 2, KA[i], K.p('clash_arc'))
    for t in range(e('a4', 2), e('off'), 2):
        s.st(t, KA[3], K.p('clash_spark'))
    s.st(e('a1'), KA[0], snd('air_slash')).at(e('a1'), gold(0, 1, 2))
    s.st(e('a2'), KA[1], snd('air_clash')).at(e('a2'), gold(0, 1, 2))
    s.at(e('a3'), gold(0, 3, 6)).st(e('a3'), KA[2], snd('air_white'))
    s.st(e('a4'), KA[3], snd('blade_lock'))
    s.at(e('off'), mv.add('off', [cand(floor_pt(d), glide(6)) for d in (EX_OFF, EX_F)], f'E6 pushed off to f {EX_OFF}'))
    # ---- E7: pushed off 304, she flies back in an arc to her landing mark (314-334): 9 b from the stage origin toward the
    # moon when that passes mv/ok, else along the stage. ST2 = the same origin facing that mark (made at 314)
    mp = api.MOON_POS
    mk2 = mv.add('stage2', [
        f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
        f'execute at {STAGE} run summon minecraft:marker ~ ~ ~ {{Tags:{tags(STAGE2_T)}}}',
        f'execute as {STAGE2} at @s rotated as {STAGE} run tp @s ~ ~ ~ ~ 0',
        f'execute as {STAGE2} at @s facing {api.xyz((mp[0], CY, mp[2]), 3)} positioned ^ ^ ^{num(LAND_F)} if {OK} at @s facing '
        f'{api.xyz((mp[0], CY, mp[2]), 3)} run tp @s ~ ~ ~ ~ 0',
        f'execute store result storage rlk:{OBJ} seq.face.yaw float 0.01 run data get entity {STAGE2} Rotation[0] 100'],
        'E7 ST2: the stage origin facing her landing mark (toward the moon when that point passes mv/ok, else as ST)')
    fly = mv.add('fly', [cand(floor_pt(d, frame='ST2'), leap(20, FLY_H)) for d in (LAND_F, 8.0, 7.0)],
                 f'E7 the spring back to her landing mark, 9 b from the stage origin (apex {FLY_H / 10} b: round W)')
    # (round W: ST2 is made at the push-off, so that E7's camera, prepared 3 t before the spring, can stand in it)
    s.at(e('off'), mk2).at(e('fly'), fly, snd('leap')).st(316, ST(0, 1.5, EX_OFF), K.p('petals_wind'))
    s.st(330, ST(0, 0, 0), snd('land_far')).at(e('land'), snd('land_far'))
    # ---- E8: she rises and turns to the actor (338-350); the actor is turned to ST2 (char/cine/face, 12 t)
    face2 = [f'function rlk:char/cine/face with storage rlk:{OBJ} seq.face'] if api.actor_ready() else []
    s.at(338, *face2)
    tpl = mv.turn('turn_pl', f'entity {PLB} feet', 15, 'the avatar')
    for t in range(338, 350):
        s.at(t, tpl)
    s.at(350, FACE_ACTOR2)
    # ---- E9: the scabbard, the sheathe (click 452), line 17 + music 3 at 420, a big petal crosses the frame 422-469
    for i in range(17, 24):
        assert api.LINE_AT[i][:2] == ('ending', e(f'l{i}')), i
        say(s, e(f'l{i}'), i)
    assert e('music') == e('l17')
    s.at(e('music'), api.music(3)).at(e('sheathed'), snd('sheathe_click'))
    # (round V, T1-STAGE-1: line 17 is up: the petal crosses BEHIND her, 3.2 b before the lens of the close shot E9b)
    # (12-22g: in and out beside the picture, which is 4 b wide to each side there at a field of view of 90 and more: it came
    # up from nothing in the open sky and went out beside her cheek)
    p3, c9, p3a, p3b = PETAL[3], tr.shot_at(430).cam, 422, 469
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
    # ---- E15: the moon gaze (the halo brighter 980-1060, the heart petals 1020); E16: the pivot back (1072-1094, <= 9 deg / t),
    # the walk-in f 9.0 -> 4.5 (1094-1154, 0.075 b/t); E17: the hat tip (the heart petals 1300)
    s.at(980, halo(True)).at(1060, halo(False)).me(1020, K.p('petals_heart'))
    tp9 = mv.turn('turn_back', f'entity {PLB} feet', 9, 'the avatar', right=True)
    for t in range(e('pivot'), e('pivot', 22)):
        s.at(t, tp9)
    s.at(e('walk'), FACE_ACTOR2, mv.add('walk', [cand(floor_pt(d, frame='ST2'), glide(e('stop') - e('walk'))) for d in (END_NEAR, 5.5)],
                                        f'E16 the walk-in to {END_NEAR} b (0.075 b/t)'))
    for t in range(e('walk'), e('stop'), 12):
        s.at(t, snd('grass_step'))
    s.me(e('pull', 10), K.p('petals_heart'))
    # ---- the tail (scarlet/: the reward coda is cut): the rig and the actor hold their H pose (a clip past its length shows
    # its last frame), the black at H + END_TAIL['black'] (opaque before the hand-back), the fin under it
    s.at(api.SEQ_LEN['ending'] + api.END_TAIL['black'], K.ovl(*api.END_BLACK))
    mv.stage(api.STAGE_FMAX['ending'])
    mv.write(W)
    head = ('The ending (hr_design §3.5): she rises, the clash, the aerial duel, the landing, the sheathe, lines 17-23, the hat '
            'tip; H at its end, held, then the black and the hand-back (api.END_TAIL; no coda in scarlet/).')
    write(W, 'ending', s, head, api.SEQ_LEN['ending'] + api.END_TAIL['len'], track=tr,
          start_head=[mv.ref('stage'), *roots(True, ROOTS_END), STOP, lie, FACE_ACTOR, RIG_NOW, *stands(tr), *actor_spawn('ending', carry=True), api.play('ending')],
          cancel=[KILL_PROPS] + halo(False), cancel_first=roots(False, ROOTS_END))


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
