"""Sequences of 홍련 (Scarlet) on the new combat: CS0 `intro`, CS1 `cs1`, the lead-ins `lead60` /
`lead5` / `lead_re {g}`, the counter at 60 % `repel`, the last one at 5 % `last` and the `ending` with its tail
(tools/dev/plan/combat/hr_design.md §3, §8; owner lane H2). scarlet/ pack: the reward coda `event` (화무십일홍 / 월하대작) is cut (hr_split.md: the flow's clear
screen takes its place): at its end she goes with the petals while the lens comes home, and the player is handed back (api.END_TAIL). The camera tables live here too (tools/mboss_scarlet/cam.py builds their lines).

CONTRACT = 2 below is the marker tools/build_mboss_scarlet.py looks for (api.SEQ_CONTRACT): this file implements api.SEQS.

Contract (api.Service): SERVICES = one api.Service per api.SEQS name; build(W) writes only under seq/ (W =
api.Writer('S2b', api.OWN['S2b'])): the entry points seq/<name>/{start,tick,cancel} (+ seq/<name>/skip of api.SEQ_EXTRA) and
their internal files: k/<t> | k/<a>_<b> (the lines of a tick or of a run of equal ticks), kb/<a>_<b> (dispatch), m/<key> (body
moves, the stage, turns), and for a locked sequence lock / again / actor / recam / fin / cam (+ c/, cb/: the camera lines; r/, rb/, p/, pb/: what
`again` and `actor` bring back at a tick); seq/lib/ shared. The core sets #sq hr 0 and calls start
(@s = the body, at it), then adds 1 to #sq and calls tick every tick; rig/tick runs after the module logic, so her clip
shows tick e when #sq = e. A sequence sets #sqdone hr 1 at its length (api.SEQ_LEN). cancel has no executor, is idempotent
and removes only what the sequence made.

Division of work (unchanged): the core owns invulnerability, cine, the bars, the gauge, floors, the phase switch, the HP
steps, the kill and the death finish; a sequence signals it through #sq_sig hr = api.SIG in the beat's tick
(repel hp1 / hp2 / hp3 at api.COUNTER_EV, rest when it is skipped, lead5 / lead_re refill, last empty) and never calls core functions. A sequence owns its
clips, rig looks / anchors / her yaw, the kit's effects, props, sounds, lines, overlays, the look requests, the music line
of its music event, the title, her body moves, and (new) the stage, the camera and the lock request, the actor calls.

The lock (hr_design §3.0, the framework's FN-cam): a locked sequence calls its seq/<name>/lock every tick of its lock span:
the request `#mbCam mb 1` (api.cam_req), the actor's clock and tick (api.actor*, '' until lane H3's manifest exists), the
camera lines of the tick. The framework holds the player in spectator mode on the live camera stand and releases them the
tick the request stops.
잠금은 장면이 끝날 때까지 놓지 않는다(12-24e). 예전에는 플레이어가 한 틱이라도 풀리면 그 장면이 끝날 때까지 다시 잡지 않아서, 컷신이 도는 동안
플레이어가 걸어 다녔고 화면 효과도 나오지 않았다. 지금은 잠금 구간 안이면 틱마다 요청하고, 잡혔던 적이 있는데(#sq_h hr 1) 지금은 풀려 있으면
seq/<name>/again 이 프레임워크의 release 가 걷어 간 것(이 틱에 떠 있어야 할 화면 효과, 달의 자리, HUD 비우기)을 되돌린 뒤 같은 틱에 다시 잡는다. 배우가
없으면 seq/<name>/actor 가 다시 세운다. 카메라와 아바타가 없어졌을 때는 프레임워크가 풀지 않고 새로 만들고(mboss/cam/av · hold), seq/<name>/recam 이
지난 두 틱의 카메라 줄을 다시 돌린다(컷의 카메라는 컷보다 두 틱 먼저 놓인다).
개발자 모드에서는 플레이어가 몸이므로 잡지 않는다.
The core ends a paused / reloaded sequence itself (§3.6): `cancel` (the request taken back, the stands, the stage, the actor, the
kit's line / overlay and the HUD hold gone in that tick) + its own end state; only the ending goes on after a pause, held again. `last`
hands its actor to the ending (#sq_keep hr; lane H3's clips meet).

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
  fight (say()); a line without a text (api.LINES) draws nothing;
- an instant move of her body is followed by RIG_NOW: the rig's follow runs in the tick's stale execution position, so
  without it her model stays where the body was until the body moves again (the 11-11 test: the CS0 skip showed an empty
  mark and she popped in when the fight began).

건너뛰기(12-24): 잠그는 장면은 모두(api.SKIPS) 점프 키를 1초 누르고 있으면 건너뛴다(Shift 는 게임이 관전을 끝내는 키라 쓰지 않는다). 키를 세고 오른쪽 위의 표시를
그리는 것은 rlk:view/skip/** 이고, 장면은 끝나기 api.SKIP_LAST 틱 전까지 틱마다 rlk:view/skip/tick 을 부른다. 다 찬 틱(seq/lib/skipgo, #sq_skd hr 1)에는 두 사람의
조각이 미끄러지지 않게 해 두기만 하고, 다음 틱에 seq/<name>/skip 이 장면의 끝 가까운 틱의 모습을 한 번에 세운다(land_tick: 플레이로 돌아가는 장면은 숨은 아바타가 배우의 자리에 서는
틱, 곧 놓아주기 5틱 앞이고, 엔딩으로 이어지는 `last` 는 끝나기 한 틱 앞이다; #sq_skd hr 99). 그 뒤로는 여느 때의 끝과 같은 줄이 돌므로, 건너뛴 뒤와 다 본 뒤가 같다. 세울 모습은 장면의 표와 클립에서 읽는다(landing): 마지막 컷이 끝나는 자리의 카메라, 그녀와 배우의 마지막 자세, 그때 걸려 있는 효과와
덮개, 달, 억새. 그래서 마지막 컷이나 덮개를 고치면 건너뛴 화면도 따라간다. 장면마다 따로 적는 것은 write 의 land 뿐이다.
"""
import json
import math
import re

from . import api
from . import blade as BL
from . import cam as C
from . import intro_set as IS
from . import post as PF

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
STAGE_R = 20.5                                                      # the stage of a scene is not farther from the axis (m/stage)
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
SKIP_FP = '#sq_skd'                                                  # a skip of a locked sequence: 1 = the next tick lands it, 99 = it was skipped, else 0
SKIP_OFF = 'function rlk:view/skip/off'                              # its prompt in the corner of the picture gone
HELD_FP = '#sq_h'                                                    # 1: this run of a locked sequence has seen the player held
KEEP_FP = '#sq_keep'                                                 # 1: the actor and the cameras of `last` are handed to the ending (its last tick kills her)
SEAM_FP = '#sq_seam'                                                 # 1: the ending found them where it wants them: it opens with a plain cut (0: it makes its own, under a white)
ACTOR_ROOT = '@e[type=minecraft:marker,tag=rlk_cine_root,limit=1]'    # lane H3's actor (its manifest's tags.root)
RIG_T = f'{api.RIG_OBJ_PREFIX}T'                                     # the rig's clip tick (S2a's objective, tools/scarlet_rig_api.md)
A, B = 1, 2                                                          # camera A = rlk_mb_cam1, B = rlk_mb_cam2
ST, ST2, HR, WP, ENT = C.ST, C.ST2, C.HR, C.W, C.ENT
MOON = WP(*api.MOON_POS)
# lock spans [t0, t1) on the sequence clock (hr_design §3.0): the request runs on t0 .. t1 - 1. A scene that hands the player back stands in the
# player's own view by then (cam.Track.home): nothing falls over the picture at a hand-back (12-24f)
# (`last` holds the player to its end and over it: the ending takes the lock over in the same tick)
LOCK = {'intro': (0, api.SEQ_LEN['intro']), 'cs1': (0, api.SEQ_LEN['cs1']), 'repel': (0, api.SEQ_LEN['repel']),
        'ending': (0, api.SEQ_LEN['ending'] + api.END_TAIL['release']), 'last': (0, api.SEQ_LEN['last'] + 1)}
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
HUD_OFF = ('intro', 'cs1', 'repel', 'ending', 'last')
HUD_HOLD = 'scoreboard players set @a[tag=player] hudHold 2'
HUD_BLANK = 'title @a[tag=player] actionbar ""'
HUD_FREE = 'scoreboard players set @a[tag=player] hudHold 0'          # a cancel: the HUD is back at once
NO_LEASH = ('cs1', 'repel', 'last')   # fight-state sequences with contact marks next to the avatar: the arena leash rests


# ---- her body on the stage as the sequences move it (the same table as tools/scarlet_cine.mjs ROOTS, which her clips are
# choreographed to; test_seq compares it with her_tracks.json): [t0, t1, from, to, apex, yaw0, yaw1, frame], a row holds its
# end until the next one starts; yaw 0 faces +f, 180 faces the actor. cam.Track leads a segment's points in her frame by it.
def _row(t0, t1, a, b=None, h=0.0, y0=180.0, y1=None, fr='ST'):
    return (t0, t1, tuple(map(float, a)), tuple(map(float, b or a)), float(h), float(y0), float(y0 if y1 is None else y1), fr)


# (round W, lane WC: w_brief §4.5 / §4.6) her marks for the locks and the exchange: 1.3 b beyond the contact (her torso >= 1.2 b
# from the actor's; tools/scarlet_cine.mjs ROOTS, tools/player_motion/cine/clips.mjs)
LOCK_F = 2.25                               # CS1: the lunge to the lock at K1 (f 0.95)
REPEL_F = 1.95                              # the repel: her place from tick 0, 1.3 b beyond KR (f 0.65), where the lunge ends; pulled in to 1.1 for the grab (30-36)
EX_F = 4.75                                 # the ending: her mark at the clash KE5 (the actor at 2.5)
AIR_U = 6.5                                 # the fight in the air (206-306): her root's height, seen in close shots against the sky only
FALL_H = 24                                 # the parting 306-334: her fall from u 5.5 as a parabola (tenths): 0.0245 b/t2, real gravity
# (round Y, lane YC: y_brief "YC" 2; the user: "the two approaching each other to cross blades are too slow, no tension - give it
# speed") the ending's approach E4 on its old clock (the event `run` 150 .. `clash` 190): no run of 38 t at 0.16 b/t any more. The
# standoff 150-174, the coil E4_COIL-180, the burst E4_DASH-E4_STOP (her root 11 -> 4.75 = 1.04 b/t, the actor's 0 -> 2.5: the
# gap closes 8.75 b in 6 ticks), the hard stop, the cut meeting the cut at 190, both still for 2 ticks (the freeze). The same
# numbers are in tools/scarlet_cine.mjs (E4) and tools/player_motion/cine/clips.mjs (E4T); APPROACH is what test_contact checks.
E4_COIL, E4_DASH, E4_STOP = 174, 181, 187
# the charge before it (122-174): the two run at each other on one line, 0.4 b/t each. The gap in the two wide shots: 21.6 -> 15.2 (122-131), then
# 15 -> 11 (169-174); between them close shots of one alone, the other is set back meanwhile, out of the picture. The actor's stretches (first
# tick, last, f at the first; clips.mjs `ending`; the first follows two ticks after the snap of the cut 122), hers: HER
RUN_V = 0.4
ACTOR_RUNS = ((124, 133, 1.4), (142, 158, -6.0), (161, 174, -5.2))
_SF = round(math.dist(api.CS0_P0[::2], api.SEAT_POS[::2]), 2)
HER = {
    'intro': [_row(0, 830, (0, 0, _SF), y0=0), _row(830, 870, (0, 0, _SF), y0=0, y1=180), _row(870, 1052, (0, 0, _SF)),
              _row(1052, 1148, (0, 0, _SF), (0, 0, 13.5)), _row(1222, 1262, (0, 0, 13.5), (0, 0, 6.5), 10), _row(1262, 1440, (0, 0, 6.5))],
    # (84, 180, 220, 276: her mark changes under a cut, CS1_MARKS)
    'cs1': [_row(0, 6, (0, 0, 9)), _row(6, 10, (0, 0, 9), (0, 0, LOCK_F)), _row(34, 50, (0, 0, LOCK_F), (0, 0, 9), 1.2), _row(50, 84, (0, 0, 9)),
            _row(84, 180, (0, 0, 2.8)), _row(180, 220, (0, 0, 9)), _row(220, 276, (0, 0, 6.5)), _row(276, 720, (0, 0, 9))],
    'repel': [_row(0, 6, (0, 0, REPEL_F)), _row(30, 36, (0, 0, REPEL_F), (0, 0, 1.1)), _row(56, 64, (0, 0, 1.1), (0, 0, 1.2)),
              _row(78, 101, (0, 0, 1.2), (0, 0, 3)), _row(129, 135, (0, 0, 3), (0, 0, 8)), _row(135, 140, (0, 0, 8), (0, 0, 9))],
    # (round W: the bodies a swordfighter's distance apart in the locks; the exchange on the ground instead of the aerial duel)
    'ending': [_row(0, 12, (0, 0, 4.7)), _row(12, 19, (0, 0, 4.7), (0, 0, 2.9)), _row(24, 32, (0, 0, 2.9), (0, 0, 4.1), 0.4),
               _row(50, 54, (0, 0, 4.1), (0, 0, 3.5)), _row(80, 90, (0, 0, 3.5), (0, 0, 7.2), 0.5), _row(110, 122, (0, 0, 23)),
               _row(122, 146, (0, 0, 23), (0, 0, 13.4)), _row(150, 174, (0, 0, 20.6), (0, 0, 11)), _row(E4_DASH, E4_STOP, (0, 0, 11), (0, 0, EX_F)),
               _row(206, 306, (0, AIR_U, EX_F)), _row(306, 334, (0, 5.5, EX_F), (0, 0, 10.5), FALL_H / 10),
               _row(378, 650, (0, 0, 9), fr='ST2'), _row(650, 700, (0, 0, 9), y0=180, y1=360, fr='ST2'),
               _row(700, 882, (0, 0, 9), y0=0, fr='ST2'), _row(882, 910, (2.2, 0, 3), (2.2, 0, 4.9), y0=0, fr='ST2'), _row(1072, 1094, (0, 0, 9), y0=0, y1=180, fr='ST2'),
               _row(1094, 1154, (0, 0, 9), (0, 0, 4.5), fr='ST2'), _row(1154, 1500, (0, 0, 4.5), fr='ST2')],
    # (on the ending's stage; 5-49 she is not to be seen: her shadows are)
    'last': [_row(0, 7, (0, 0, 11.95)), _row(35, 50, (0, 0, 8.05), y0=0), _row(50, 53, (0, 0, 8.05), (-0.2, 0, 6.3), y0=0),
             _row(53, 55, (-0.2, 0, 6.3), (-0.2, 0, 5.3), y0=0), _row(55, 58, (-0.2, 0, 5.3), (-0.2, 0, 4.7), y0=0), _row(58, 72, (-0.2, 0, 4.7), y0=0),
             _row(72, 76, (-0.2, 0, 4.7), y0=0, y1=180), _row(76, 77, (-0.2, 0, 4.7)), _row(77, 78, (-0.2, 0, 4.7), (-0.17, 0, 3.75)),
             _row(78, 79, (-0.17, 0, 3.75), (-0.14, 0, 3.1)), _row(79, 80, (-0.14, 0, 3.1), (-0.12, 0, 2.54)), _row(80, 84, (-0.12, 0, 2.54)),
             _row(84, 85, (-0.12, 0, 2.54), (-0.12, 0, 2.5)), _row(85, 86, (-0.12, 0, 2.5), (-0.12, 0, 2.4)), _row(86, 87, (-0.12, 0, 2.4), (-0.12, 0, 2.24)),
             _row(87, 88, (-0.12, 0, 2.24), (-0.12, 0, 2.04)), _row(88, 94, (-0.12, 0, 2.04)), _row(94, 96, (-0.12, 0, 2.04), (-0.12, 0, 1.98)),
             _row(96, 97, (-0.12, 0, 1.98), (-0.1, 0, 2)), _row(98, 102, (-0.1, 0, 2.2)), _row(102, 103, (-0.1, 0, 2.2), (-0.09, 0, 3)),
             _row(103, 104, (-0.09, 0, 3), (-0.07, 0, 3.7)), _row(104, 105, (-0.07, 0, 3.7), (-0.05, 0, 4.15)), _row(105, 106, (-0.05, 0, 4.15), (-0.03, 0, 4.45)),
             _row(106, 107, (-0.03, 0, 4.45), (-0.01, 0, 4.62)), _row(107, 108, (-0.01, 0, 4.62), (0, 0, 4.7)), _row(108, 140, (0, 0, 4.7))],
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
# full-screen overlay, a title, covers it). fx/hud/clear takes it off at once.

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


def stands(tr):
    """A locked sequence's start: the old cameras gone, both made where their first shots put them
    (cam.Track.spawn: a one-tick helper at the stage placed and aimed as the shot, mboss/cam/spawn_at: the rotation on the
    grid in the summon NBT, the entity 4 blocks before the viewpoint). The first frame anyone sees is tick 2 or later: every
    locked sequence opens on a full mask (CS0 black, CS1 and the ending white, the repel gold)."""
    return [L.cam('kill'), *FIGHT_CLEAN, *tr.spawn(HELP, HELP_SUMMON)]


# ---- 건너뛰기: 장면의 끝(land_tick)의 모습을 어느 틱에서든 한 번에 세우는 줄
def rig_pose(clip, t):
    """그녀의 모형이 클립의 틱 t 에 취하고 있는 자세 (@s = 보스의 몸): 조각마다 t 까지의 마지막 키를 보간 없이, 클립이 그때까지 정한 손 · 얼굴 · 소품과 함께. 리그가 써 둔 키
    (rig/c/<클립>/k)에서 읽는다. 클립의 시계는 이번 틱의 rig/tick 에 돌 키가 없는 자리에 둔다: 키가 돌면 그 조각만 앞의 자세에서 미끄러져 온다."""
    if not api.rig_real():
        return [api.play(clip)]
    keys = {int(p.stem): p.read_text(encoding='utf-8').splitlines() for p in (L.FN / api.ROOT / 'rig/c' / clip / 'k').glob('*.mcfunction')}
    last = {}
    for k in sorted(k for k in keys if k <= t):
        for c in keys[k]:
            m = re.match(r'data merge entity (\S+) |scoreboard players set @s (\w+) |function \S+/rig/(m/\w+)/', c)
            if m:
                last[m[m.lastindex]] = c
    assert sum(c.startswith('data ') for c in last.values()) == len(api.rig_manifest()['parts']), (clip, t, 'a part without a key')
    free = next(k for k in range(t, t + 99) if k not in keys)
    return [api.play(clip), f'scoreboard players set @s {RIG_T} {free - 1}',
            *(re.sub(r'interpolation_duration:\d+', 'interpolation_duration:0', c) for c in last.values())]


def cover_left(s, t):
    """틱 t 에 화면을 덮고 있는 것(fx/hud/ovl)의 남은 시간만큼: 건너뛴 화면은 곧바로 바뀌므로 서서히 덮지 않는다."""
    for k in range(t, -1, -1):
        for c in reversed(s.t.get(k, [])):
            m = re.search(r'fx/hud/ovl \{g:"(\w+)",in:(\d+),hold:(\d+),out:(\d+)\}', c)
            if m:
                left = int(m[2]) + int(m[3]) - (t - k)
                return [K.ovl(m[1], 0, left, int(m[4]))] if left > 0 else []
    return []


def reeds_left(s, t):
    """틱 t 까지 타임라인이 벤 억새: 들판이 다시 다 자란 마지막 줄부터."""
    out = []
    for k in sorted(k for k in s.t if k <= t):
        for c in s.t[k]:
            if 'rlk:field/reeds/' in c:
                out = [c] if c.endswith('/grow') else out + [c]
    return out


def land_tick(name):
    """건너뛴 장면이 서는 틱. 플레이로 돌아가는 장면은 숨은 아바타가 배우의 자리에 서는 틱이다: 아바타가 클라이언트에서 그 자리에 다 온 뒤에 보여야 한다."""
    return LOCK[name][1] - (2 if name == 'last' else L.CAM_HOME_T['still'])


def landing(name, s, tr, length, t, kill, actor, view, fx, land, land_end, cover):
    """seq/<name>/skip 의 줄. 순서: 떠 있던 것을 치우고(lib/landed, 취소할 때의 줄 `kill`), 장면마다 다른 것 `land`(그녀의 자리도), 그녀의 자세, 배우, 카메라, 효과와 달, 덮개,
    억새, 그 틱의 줄(소리는 빼고), `land_end`. 플레이로 돌아가는 장면이 걷어 가는 흐림(lens_out)은 다시 걸지 않는다: 거는 틱부터 24틱을 걷히는 효과라, 놓아주는 틱에 끊긴다. `cover` = 끝나는 화면을 덮는 것이 장면에 없을 때의 짧은 덮개. 두 사람의 조각은 앞 틱(lib/skipgo)부터 미끄러지지 않으므로 새 자리에 바로 선다."""
    clip = api.SEQ_CLIPS[name][-1]
    moon = [] if tr.next else [c for c in (*view_state(s, length)[t], *(view(t) if view else ())) if 'posteffect' not in c]        # (`last`: land_end lays the ending's moon)
    return [f'function {SEQ}/lib/landed', sset('#sq', t), *kill, *land, RIG_NOW, *rig_pose(clip, t - (api.INTRO_END_T if name == 'intro' else 0)),
            *(actor(t) if actor else ()), *([f'scoreboard players set {" ".join(api.ACTOR_CLOCK)} {api.SEQ_LEN[name]}'] if api.actor_ready() else []),
            *[f'execute as {PL} run {x}' for x in actor_lines('tick')],
            *tr.land(t, HELP, HELP_SUMMON), *(c for c in (fx(t) if fx else ()) if not (tr.back and c.endswith(' rlk:lens_out'))), *moon, *(cover_left(s, t) or cover), *reeds_left(s, t - 1),
            *[c for c in s.t.get(t, []) if not re.search(r'\bplaysound\b|/fx/snd/|/fx/hud/ovl\b', c)], *land_end, *snap_parts(False)]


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
                                                       ('ending', api.SEQ_LEN['ending']), ('last', api.SEQ_LEN['last']))), 'actor clip lengths'
    return m


def actor_steps(clip, lo, hi, fallback):
    """[(tick, the root's f)] of the actor's footfalls in lo..hi: the manifest's `steps` of `clip` (H3), else `fallback`."""
    m = actor_man()
    if not m:
        return list(fallback)
    c = m['clips'][clip]
    return [(t, c['tick']['shift'][t][2]) for t in c['steps'] if lo <= t <= hi]


def actor_spawn(clip, carry=False, at=STAGE):
    """The actor at the stage (`at`: the marker it stands on), rotated as it, playing `clip` (spawn runs as the player; never in developer
    mode: the player is the body there and nothing is hidden). `carry`: the sequence before hands its actor over (the ending after
    `last`: the clips meet pose-exact; scarlet/ has no coda after the ending): no new
    spawn while it stands."""
    sp = api.actor('spawn')
    if not sp:
        return []
    root = f'unless entity {ACTOR_ROOT} ' if carry else ''
    return [f'execute as {PL} unless entity @s[tag=rlk_body] {root}at {at} run {sp}', *actor_lines('play', clip=clip)]


def view_state(s, t1):
    """{틱: 줄}: 잠금이 풀릴 때 프레임워크(mboss/cam/release)가 걷어 가는 것 가운데 그 틱의 줄이 돌기 전에 떠 있어야 할 것. 타임라인에서 그대로 읽는다:
    걸려 있는 화면 효과(그 효과를 건 줄 그대로, 조건도 함께)와 전장의 달(마지막으로 옮긴 줄과 그 뒤에 카드를 돌린 줄). 표를 따로 두지 않으므로 효과나
    달의 틱을 고쳐도 여기는 고칠 것이 없다."""
    on, moon, face, out = {}, [], {}, {}
    for t in range(1, t1):
        for c in s.t.get(t - 1, []):
            fx = re.search(r'posteffect (add|remove) \S+ (rlk:\w+)', c)
            card = re.search(r'tag=(rlk_fc_moon|rlk_fc_halo)\b', c)
            if fx:
                on.pop(fx[2], None)
                if fx[1] == 'add':
                    on[fx[2]] = c
            elif 'function rlk:view/moon/' in c:
                moon, face = ([] if '/moon/home' in c else [c]), {}
            elif card:
                face[card[1]] = c
        out[t] = [*on.values(), *moon, *(face.values() if moon else ())]
    return out


def write(W, name, s, head, length, start_head=(), cancel=(), macro=False, track=None, chain=False, fin=True, keep=False, cancel_first=(),
          actor=None, view=None, land=(), land_fx=None, land_end=(), land_cover=()):
    """seq/<name>/{start,tick,cancel} + k/<t> + kb/<a>_<b>; for a locked sequence (LOCK) also lock / again / actor / recam / fin / cam +
    c/<t> + cb/<a>_<b> (+ r/, rb/, p/, pb/: the branches of again and actor) and skip (landing). start = its head lines, #sqdone 0, the lock of tick 0, then the
    tick-0 lines. `actor`: tick -> the lines that stand the scene's actor up as it is at that tick; `view`: tick -> what the scene lays
    over the held view besides its own timeline lines (view_state reads those): both for a hold that was lost. `chain`: the lock is
    inherited from the sequence before (roguelike/'s coda after the ending; unused in scarlet/): HELD_FP is not reset. `fin`: the stands,
    the actor and the stage go at the first tick without the lock (False: the next sequence takes them over). `keep`: a
    cancel while KEEP_FP is 1 leaves the actor and the two cameras standing for the sequence the core starts in the same tick (the end of
    `last` -> death_start -> core/stop_all -> the ending); if none follows, the framework's release stops the actor, and the
    cameras go with the fight (rlk_mb_aux). `land`, `land_fx` (tick -> lines), `land_end`: what is this scene's own when it is skipped: its state and her place, the
    effects that stand at its end, what comes last; `land_cover`: a cover for a landing the client needs some frames for (landing)."""
    base = f'{SEQ}/{name}'
    hold = [HUD_HOLD] if name in HUD_OFF else []
    blank = [HUD_BLANK] if name in HUD_OFF else []
    lock = LOCK.get(name)
    lock0, lockn, skip = [], [], []
    leash_off = ['scoreboard players set #mbNoLeash mb 0'] if name in NO_LEASH else []
    if lock:
        t0, t1 = lock
        assert t0 == 0 and track is not None, name
        cl = track.lines()
        assert all(0 <= t < t1 for t in cl), (name, [t for t in cl if not 0 <= t < t1])
        root = _tree(W, name, 'c', sorted(cl), lambda t: cl[t], 'the camera')
        W.w(f'seq/{name}/cam', [f'# {head}', '# The camera lines of this tick (@s = the body; from lock, only while the lock holds).', *root])
        req = api.cam_req()
        body = 'unless entity @a[tag=player,tag=rlk_body]'                    # not in the developer mode: its player is the body and is never held
        up = {t: ls for t in range(1, t1) if (ls := actor(t))} if actor and api.actor_ready() else {}
        W.w(f'seq/{name}/lock', [
            f'# {head}',
            f'# 이번 틱의 잠금 (@s = 보스의 몸, #sq {t0}..{t1 - 1} 의 모든 틱): 프레임워크가 플레이어를 잡아 두게 하는 요청(#mbCam mb 1; mboss/main 이 틱마다 지운다),',
            f'# 장면의 시계로 도는 배우, 카메라 줄(건너뛴 뒤에는 seq/{name}/skip 이 세운 그대로 둔다).',
            f'# {HELD_FP} = 이 장면에서 플레이어가 잡힌 적이 있다. 그런데 지금 풀려 있으면 풀릴 때 걷힌 것을 되돌리고(again) 이번 틱에 다시 잡는다. 한 번 풀렸다고 남은',
            '# 장면을 풀린 채로 두지 않는다. 배우가 없으면 이 틱의 모습으로 다시 세운다(actor). 개발자 모드(플레이어가 몸)에서는 잡지 않는다.',
            f'execute if entity @a[tag=player,tag={HOLD_TAG}] run scoreboard players set {HELD_FP} {OBJ} 1',
            f'execute if score {HELD_FP} {OBJ} matches 1 unless entity @a[tag=player,tag={HOLD_TAG}] {body} run function {base}/again',
            *([req] if isinstance(req, str) and req else list(req or [])),
            *([f'execute unless entity {ACTOR_ROOT} {body} run function {base}/actor'] if up else []),
            *gate(f'unless score {SKIP_FP} {OBJ} matches 99', api.actor_clock()),
            *[f'execute as {PL} run {x}' for x in actor_lines('tick')],
            f'execute if score {" ".join(L.CAM_NEW)} matches 1 run function {base}/recam',
            *gate(f'unless score {SKIP_FP} {OBJ} matches 99', f'function {base}/cam'),
            *([f'execute if score {SKIP_FP} {OBJ} matches 99 if score #sq {OBJ} matches {land_tick(name) + 1} run {track.landed()}'.replace('run execute ', '', 1)] if track.back else [])])
        W.w(f'seq/{name}/recam', [
            f'# {head}',
            '# 없어진 카메라가 새로 만들어진 틱 (@s = 보스의 몸; mboss/cam/anew): 지난 두 틱의 카메라 줄을 다시 돌린다. 컷의 카메라는 컷보다 두 틱 먼저 놓이므로, 놓인 뒤에',
            '# 없어졌어도 다음 컷이 제자리에서 열린다. 이번 틱의 줄은 이어서 lock 이 돌린다.',
            f'scoreboard players set {" ".join(L.CAM_NEW)} 0', f'scoreboard players remove #sq {OBJ} 2',
            *[x for _ in range(2) for x in (f'function {base}/cam', f'scoreboard players add #sq {OBJ} 1')]])
        # what a lost hold took away, by tick (a hold is never lost at tick 0: the start itself has just set everything up)
        st = view_state(s, t1)
        seen = {t: ls for t in range(1, t1) if (ls := st[t] + list(view(t) if view else ()))}
        W.w(f'seq/{name}/again', [
            f'# {head}',
            '# 잠금이 풀렸다가 다시 잡히는 틱 (@s = 보스의 몸): mboss/cam/release 가 걷어 간 것을 이 틱의 상태로 되돌린다: HUD 를 비우고, 떠 있어야 할 화면 효과와',
            '# 달의 자리를 다시 건다(r/<틱>). 억새를 벤 자리와 무대는 풀려도 그대로 남아 있다.',
            *blank, f'execute as {PL} run function rlk:view/post/clear',
            *_tree(W, name, 'r', sorted(seen), lambda t: seen[t], '풀렸던 화면 되돌리기')])
        if up:
            W.w(f'seq/{name}/actor', [
                f'# {head}',
                '# 장면의 배우가 없는 틱 (@s = 보스의 몸; 잠금이 풀리면 mboss/cam/release 가 배우도 치운다): 이 틱의 자리와 모습으로 다시 세운다(p/<틱>). 이어지는',
                '# char/cine/tick 이 이번 틱의 자세로 맞춘다.',
                *_tree(W, name, 'p', sorted(up), lambda t: up[t], '배우 다시 세우기')])
        lock0 = [f'function {base}/lock']
        lockn = [f'execute if score #sq {OBJ} matches ..{t1 - 1} run function {base}/lock']
        # 12-24f: the scene ends in the player's own view (cam.Track.home): the hidden avatar takes the actor's place and looks, and stands there
        # before the actor goes. Nothing falls over the picture
        assert not fin or track.back, f'{name}: a scene that hands the player back ends on Track.home'
        if track.back:
            _t, frame, on_back = track.back
            for call, arg in (('still', {'s': on_back}), ('ready', {})):
                s.at(t1 - L.CAM_HOME_T[call], f'execute at {track.anchors[frame]} run {L.cam(call, **arg)}')
        if fin:
            W.w(f'seq/{name}/fin', [
                f'# {head}',
                '# 잠금이 없는 첫 틱 (이 틱의 뒤쪽에서 mboss/cam/release 가 플레이어를 놓아준다): 무대가 사라진다. 카메라와 배우는 여기서 치우지 않는다: 플레이어가 그 화면',
                '# 그대로 자기 시점에 앉은 뒤에 mboss/cam/release 가 치운다. 잡혀 있지 않으면(개발자 모드) 여기서 치운다.',
                f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]', sset(HELD_FP, 0), SKIP_OFF, sset(SKIP_FP, 0), *leash_off,
                f'execute if entity @a[tag=player,tag={HOLD_TAG}] if entity {L.CAM_HOME} run return 0',
                L.cam('kill'), *actor_lines('stop')])
            s.at(t1, f'function {base}/fin')
        assert name in api.SKIPS and land, (name, 'a locked sequence can be skipped')
        to = land_tick(name)
        assert length - api.SKIP_LAST < to < length, (name, to, length)
        W.w(f'seq/{name}/skip', [
            f'# {head}',
            f'# 건너뛴 장면이 서는 틱 (@s = 보스의 몸): #sq {to} 의 모습을 한 번에 세운다. 그 뒤는 여느 때의 끝과 같다.',
            *[x for x in landing(name, s, track, length, to, cancel, actor, view, land_fx, land, land_end, land_cover) if x]])
        skip = [f'execute if score {SKIP_FP} {OBJ} matches 1 run return run function {base}/skip',
                f'execute if score {SKIP_FP} {OBJ} matches 0 if score #sq {OBJ} matches ..{length - api.SKIP_LAST} if function {SEQ}/lib/skipin run return run function {SEQ}/lib/skipgo']
    # a cancel releases everything at once (the core cancels on a pause / reload and goes to the end state itself): the lock
    # request of this tick taken back (the framework then releases the player in this tick), the kit's line / overlay off,
    # the HUD hold ended, a skip that had not landed yet undone
    release = [x for x in (f'scoreboard players set {L.CAM_REQ[0]} {L.CAM_REQ[1]} 0', K.hud('clear'), HUD_FREE,
                           *gate(f'if score {SKIP_FP} {OBJ} matches 1', snap_parts(False)), SKIP_OFF, sset(SKIP_FP, 0)) if x]
    stop_lines = [L.cam('kill'), *actor_lines('stop')]
    if keep:
        stop_lines = [f'execute unless score {KEEP_FP} {OBJ} matches 1 run {x}' for x in stop_lines] + [sset(KEEP_FP, 0)]
    W.w(f'seq/{name}/start', [f'# {head}', f'# Start (@s = the body, at it; #sq {OBJ} = 0){" — macro" if macro else ""}.',
                              *[c for c in start_head if c], sset('#sqdone', 0),
                              *([sset(HELD_FP, 0), f'scoreboard players set {" ".join(L.CAM_NEW)} 0'] if lock and not chain else []),
                              *([sset(SKIP_FP, 0)] if lock else []), *hold, *blank, *lock0,
                              *s.t.get(0, [])])
    ticks = sorted(t for t in s.t if t > 0)
    assert all(t <= length for t in ticks), (name, max(ticks), length)
    root = _tree(W, name, 'k', ticks, lambda t: s.t[t], 'the timeline')
    W.w(f'seq/{name}/tick', [f'# {head}',
                             f'# Tick (@s = the body; #sq {OBJ} 1.. = the clip tick shown this game tick); #sqdone at {length}.',
                             f'{sq(f"{length}..")} run scoreboard players set #sqdone {OBJ} 1', *hold, *lockn, *skip, *root])
    W.w(f'seq/{name}/cancel', [f'# {head}', '# Cancel (no executor; idempotent): what this sequence made.', *cancel_first,
                               f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
                               f'kill @e[type=minecraft:marker,tag={HELP_T}]',
                               *([*stop_lines, sset(HELD_FP, 0), *release] if lock else []), *leash_off,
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
    W.w('seq/lib/skipin', [
        '# 이번 틱에 장면을 건너뛰면 1: 점프 키를 다 누르고 있었거나(view/skip/tick), 시험이 정한 틱(#skp hr)이다.',
        f'execute if score #skp {OBJ} matches 1.. if score #skp {OBJ} = #sq {OBJ} run return 1',
        'return run function rlk:view/skip/tick'])
    W.w('seq/lib/skipgo', [
        '# 건너뛰기로 한 틱: 두 사람의 조각이 다음 틱(seq/<이름>/skip)에 새 자리로 미끄러지지 않고 바로 서게 한다. 클라이언트는 이미 받아 둔 시간으로 움직이므로 한 틱 먼저 보낸다.',
        sset('#skp', 0), sset(SKIP_FP, 1), *snap_parts(True)])
    W.w('seq/lib/landed', [
        '# 건너뛴 장면이 서는 틱의 앞부분 (@s = 보스의 몸): 장면이 띄워 둔 자막 · 덮개 · 화면 효과 · 빛 · 소리가 모두 그치고, 카메라가 없어지고, 달이 제자리로 간다.',
        '# 건너뛴 그 스페이스바로 뛰지도 않는다: 뗄 때까지 무시한다(#kdJ; view/move).',
        *[x for x in (sset(SKIP_FP, 99), K.hud('clear'), f'execute as {PL} run function rlk:view/post/clear', K.fixed('clear'), 'stopsound @a[tag=player] hostile', STOP, *FIGHT_CLEAN, L.cam('kill'), MOON_HOME,
                          'scoreboard players set #kdJ sk 1') if x]])


class Moves:
    """Helper functions seq/<name>/m/<key> (@s = the body): candidate destinations tried in order (return at the first)."""

    def __init__(self, name):
        self.name, self.files = name, {}

    def add(self, key, lines, head):
        assert key not in self.files, (self.name, key)
        self.files[key] = [f'# {head} (@s = the body).'] + [x for x in lines if x]
        return f'function {SEQ}/{self.name}/m/{key}'

    def ref(self, key):
        return f'function {SEQ}/{self.name}/m/{key}'

    def write(self, W):
        for k, v in self.files.items():
            W.w(f'seq/{self.name}/m/{k}', v)

    def stage(self, fmax):
        """m/stage: the stage marker at the avatar's feet on the floor, forward toward her (the avatar's own facing when she
        is nearer than 0.6 b), toward the arena centre when ST(0, 0, fmax) fails mv/ok; her yaw toward the actor. With its
        back at the wall the avatar is taken in to STAGE_R b from the axis: the scene ends in its play view, whose lens is 3.5 b
        behind it (cam.Track.home), and that lens has to be inside the walk disc too."""
        return self.add('stage', [
            f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
            f'execute at {PLB} positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:{tags(STAGE_T)}}}',
            f'execute as {STAGE} at {ARENA} unless entity @s[distance=..{num(STAGE_R)}] facing entity @s feet rotated ~ 0 positioned ^ ^ ^{num(STAGE_R)} run tp @s ~ {CY} ~',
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
FACE_PLB = f'execute facing entity {PLB} feet run rotate @s ~ 0'      # toward the avatar (lead-ins)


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


HALO_FULL, HALO_OWN = (0xfb, 0xff, 0xff), (0xfb, 0xd7, 0xff)       # tools/field_cards.py BRIGHT, NORMAL (the green byte is the brightness)


def halo(bright):
    """The moon card and its halo (tools/field_cards.py) at full brightness, or back."""
    return [f'function rlk:field/cards/moon_{"bright" if bright else "normal"}']


HALO_OFF = range(1406, 1438, 2)       # the ticks over which the moon of the intro comes back to its own brightness


def halo_at(u):
    """The moon card and its halo between full brightness (0) and their own (1); the end is halo(False)."""
    if u >= 1:
        return halo(False)
    c = '#%02x%02x%02x' % tuple(round(a + (b - a) * u) for a, b in zip(HALO_FULL, HALO_OWN))
    return [f'execute as @e[type=minecraft:text_display,tag={t}] run data modify entity @s text.color set value "{c}"' for t in ('rlk_fc_moon', 'rlk_fc_halo')]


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
# CS0 — intro (hr_design §3.1; clip intro 1290 + intro_end 150 = 1440). The stage is fixed: origin api.CS0_P0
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
    x = lambda k, d=0: api.INTRO_END_T + ev('intro_end', k, d)        # noqa: E731  intro_end events on the intro clock
    # ---- the camera: 17 shots (the stage is fixed and every eye is checked offline: no clamp). The places are for a field of view of
    # 90 (figures, faces and the moon have the footage's share of the picture there; inside it at 70 and 110)
    tr = C.Track('intro', {'ST': STAGE, 'HR': BODY}, LOCK['intro'][1], clamp=False, her=her_of('intro'))
    # (the design's start f -9.0 is in the barrier ring, 26.6 b from the axis: f -7.4 is the walk disc's edge)
    # round V: the black of the arrival covers ticks 0-41 (CS0_MASK); the client's 4-b line from the viewpoint must clear the barrier
    # ring by its 0.1-b corner rays: f -7.0. I1 is a crane: it rises behind the walking guest and lifts its head, the moon comes down
    # into the picture; the side track follows the last of the walk (the actor's f = -6 + 0.075 (t - 20), at the origin at 100)
    tr.cut(0, A, ST(0.25, 2.15, -7.0), ST(0.15, 0.75, -4.3), 'I1 arrival', ('actor',))
    tr.move(24, 50, ST(0.25, 2.2, -6.0), ST(0.1, 1.75, -3.0), ease='io')
    tr.move(50, 74, ST(0.25, 2.3, -5.0), ST(0.05, 2.7, -2.0), ease='io')
    # from the guest's right: it walks to the right of the picture, the lens beside it
    tr.cut(I2_T, B, ST(2.75, 1.15, -1.95), ST(0, 1.15, -2.0), 'I2 side track', ('actor',))
    tr.move(I2_T, 107, ST(2.75, 1.0, -0.75), ST(0, 1.08, -0.8))
    # I3 + I4 in one take (110-249): the moon and a branch; a petal; the lens turns left after it, faster and faster, past a mossy
    # rock behind her to the cup in her hand, and climbs to her chin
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
    tr.home(1414, 1437)                                              # ... into the player's own view
    TRACKS['intro'] = tr
    STAGED['intro'] = [(0, 'ST', SEAT_F, 'seated'), (1148, 'ST', WALK_F, 'the walk ends'), (1262, 'ST', END_F, 'the landing'),
                       (1440, 'ST', END_F, 'control')]
    # ---- the set (intro_set.py): the cards round the lens, the moon's place and size, the night over the picture, the light on the
    # figures, shot by shot: one function a tick
    S = IS.dress(IS.Set(tr, IS.frames_of(her_of('intro'), P0, YAW0)))
    SETS['intro'] = S
    struck = [IS.STRIKE, f'execute as {BODY} run {IS.HER_LIGHT}', IS.actor_light(None)]
    for t, ls in S.lines(BODY).items():
        s.at(t, mv.add(f'set_{t}', ls, f'The set at tick {t}'))
    # the moon is at full brightness for the whole scene (back to normal under the last black)
    s.at(0, halo(True))
    for k, t in enumerate(HALO_OFF):                                 # (step by step: the player sees it now)
        s.at(t, halo_at((k + 1) / len(HALO_OFF)))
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
    s.at(api.INTRO_END_T, api.play('intro_end'), FACE_ACTOR)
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
    s.at(x('music'), api.music(1))
    mv.write(W)
    head = ('CS0 intro (hr_design §3.1): 17 shots, lines 1-11; seated with the cup and the bottle, the walk, the leap; intro_end: '
            'line 11, the draw, the stance.')
    stage0 = [f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
              f'summon minecraft:marker {api.xyz(P0, 3)} {{Tags:{tags(STAGE_T)}}}',
              f'execute as {STAGE} at @s facing {api.xyz((api.SEAT_POS[0], P0[1], api.SEAT_POS[2]), 3)} run tp @s ~ ~ ~ ~ 0',
              '# the one avatar teleport: the player (and with them the avatar) to the stage origin, under the',
              '# arrival blindness',
              f'execute as {PL} at {STAGE} run tp @s ~ ~ ~ ~ 0', f'execute as {PL} run function rlk:view/sync']
    write(W, 'intro', s, head, api.SEQ_LEN['intro'], track=tr,
          start_head=stage0 + [*stands(tr), L.cam_resend(CS0_RESEND), *actor_spawn('cs0'), api.play('intro')],
          cancel=[stop_wind, KILL_PROPS, *struck, *halo(False)],
          actor=lambda t: actor_spawn('cs0') + S.actor_again(t), view=S.view_again,
          # (the rock and what stood on it gone, she on the landing's place, the music of the first phase)
          land=[rock_kill(), api.rig('look/props/none'), f'execute {floor_pt(END_F)} run {TP}', FACE_ACTOR, *S.at_skip(land_tick('intro')), api.music_to(1)],
          land_fx=lambda t: S.stack().standing(t, PL))


# =============================================================================================================================
# CS1 — the 60 % cutscene (hr_design §3.2; clip cs1 720)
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

CS1_FIRST = ('cs0_close', 'cs1_clash', 'cs1_under', 'lens_near', 'lens_half', 'lens_wide')      # effects of the scene the client builds under the white of its first ticks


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
    tr.home(way[-1][1], 718)                                   # and on into the player's own view


def card(tag, pos, text='', scale=1.0, up=0.0, more=''):
    """A text display of the change, turned to the lens, lit by itself; `up` b over its place in the picture."""
    k = num(scale)
    return (f'execute {pos} run summon minecraft:text_display ~ ~ ~ {{Tags:{tags(PROP_T, CARD_T, tag)},billboard:"center",background:0,shadow:0b,line_width:4000,view_range:3f,'
            f'brightness:{{sky:15,block:15}},text:{text or chr(34) * 2},transformation:{{translation:[0f,{num(up)}f,0f],left_rotation:[0f,0f,0f,1f],scale:[{k}f,{k}f,{k}f],'
            f'right_rotation:[0f,0f,0f,1f]}}{more}}}')


def glyphs(*rows):
    """A picture of the font rlk:phase (tools/post_fx/phase.py): rows of two glyphs over each other; E0FE takes back the gap a glyph leaves, E0FF a row."""
    return json.dumps({'text': '\uE0FF'.join(f'{chr(a)}\uE0FE{chr(a + 1)}' for a in rows), 'font': 'rlk:phase', 'color': 'white'})


def cs1_change(s, e, fx):
    """604-720: the screen effects, the red field behind them, the petals round her, the sounds, the music."""
    s.at(0, fx_on('cs1_petal'), fx_on('cs1_cut')).at(2, fx_off('cs1_petal'), fx_off('cs1_cut'))   # their first use makes the client build them: under the white of 0-2
    fx.add(PETAL_T, 'cs1_petal', e('slash'))
    fx.add(e('slash'), 'cs1_cut', CUT_END)
    s.at(e('recolour'), api.arena_look('crimson'), api.rig('look/phase/p2'))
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
    s.at(e('music'), api.music(2))


def build_cs1(W):
    s, mv = Seq('cs1'), Moves('cs1')
    e = lambda k, d=0: ev('cs1', k, d)                                # noqa: E731
    tr = C.Track('cs1', {'ST': STAGE, 'HR': BODY}, LOCK['cs1'][1], lift=LIFT, over=OVER, her=her_of('cs1'), inside=CAMIN)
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
    s.at(0, *map(fx_on, CS1_FIRST)).at(1, *map(fx_off, CS1_FIRST))
    fx = Post(s)
    s.at(e('lock'), snd('blade_lock'))
    fx.add(e('lock'), 'cs1_clash', e('leap'))
    s.at(e('lock'), api.music(0))                                    # the fight's music ends on the blow
    # up to S9 the night of the entrance scene, which the play before this scene has too (view/post/grade): cs0_close where she or the actor stands right
    # before the lens; it changes at a cut only. S10 is seen through a longer lens, which has its own
    for t, n in ((0, 'cs0'), (110, 'cs0_close'), (180, 'cs0'), (220, 'cs0_close'), (500, 'cs1_under')):
        fx.look(t, n)
    fx.look(FIELD_T, 'air_red')                        # the red field as it is played on (post_fx/play.py)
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
    cs1_change(s, e, fx)
    fx.lay()
    head = ('CS1 (hr_design §3.2): the clash, pushed apart, the hat and the bottle, the petal, the cut, the red field; '
            'locked 0-720.')
    write(W, 'cs1', s, head, api.SEQ_LEN['cs1'], track=tr,
          start_head=[*CS1_STAGE, 'scoreboard players set #mbNoLeash mb 1', STOP, mark, FACE_ACTOR, RIG_NOW, *stands(tr),
                      *actor_spawn('cs1'), api.play('cs1')],
          cancel=[KILL_PROPS, KILL_CARDS], actor=lambda t: actor_spawn('cs1'),
          # (she on her mark in the look of the second phase, the bottle gone, the field red, its music)
          land=[mark, FACE_ACTOR, api.rig('look/props/none'), api.rig('look/phase/p2'), api.arena_look('crimson'), api.music_to(2)],
          land_fx=lambda t: fx.stack.standing(t, PL),
          land_cover=[K.ovl('black', 0, 2, 2)])            # (the client draws all the reeds anew in their new colour: some frames)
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
# The counter at 60 % `repel` (hr_design §3.4; clip repel 140): locked, the bars stay on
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
    tr = C.Track('repel', {'ST': STAGE, 'HR': BODY}, LOCK['repel'][1], lift=LIFT, over=OVER, her=her_of('repel'), inside=CAMIN)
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
    # R9: from behind the actor's left shoulder, he coming down, she getting up far off; on into the player's own view
    tr.cut(132, B, ST(-1.5, 2.2, -2.9), ST(0.1, 1.2, 5.0), 'R9 apart', ('her', 'actor'))
    tr.home(134, 145)
    TRACKS['repel'] = tr
    STAGED['repel'] = [(6, 'ST', REPEL_F, 'the lock'), (36, 'ST', 1.1, 'the grab'), (68, 'ST', 1.2, 'back to back'),
                       (101, 'ST', 3.0, 'on her back'), (135, 'ST', 8.0, 'kicked away'), (140, 'ST', HER_F, 'on her feet')]
    fx = Post(s)
    # ---- R0: her lunge has met the raised blade: at f REPEL_F from tick 0; under a white of two ticks, then the light of the clash; the picture is
    # tilted, the other way from the grab on
    drop = mv.add('drop', [cand(floor_pt(REPEL_F), 'tp @s ~ ~ ~')], f'R0 her place at tick 0: ST(0, 0, {REPEL_F}), the lunge\'s end')
    land = mv.add('land', [cand(floor_pt(d), glide(6)) for d in (REPEL_F, REPEL_F + 0.5)], f'R0 her weight on the lock: f {REPEL_F} by tick 6')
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
    # ---- R7: she bounces and hangs in the air before the actor's raised knee, the light gathers in his leg; R8: the kick at 129, hp3; she flies
    # back to f 8.0 by 135
    s.st(112, KR, raw('block.beacon.ambient', 0.6, 1.7)).st(e('float'), KR, raw('block.amethyst_block.resonate', 0.6, 0.7))
    leg_light(s, 112, e('kick', -2), e('kick', 3))
    fx.add(e('kick'), 'clash_kick', LOCK['repel'][1] - 1)
    slide = mv.add('slide', [cand(floor_pt(d), glide(6)) for d in (8.0, 7.0, 6.0)], 'R8 kicked away: she flies to f 8.0 by 135')
    s.at(e('kick'), snd('kick'), slide, sig('hp3'))
    # ---- R9: she comes down on her feet and stands at f 9.0 (135-140), the actor lands 139
    up = mv.add('up', [cand(floor_pt(d), glide(5), ok) for d, ok in ((HER_F, OK), (HER_F, OKW), (8.0, OKW))],
                'R9 to her feet at f 9.0 (135-140)')
    s.at(135, up).st(139, ST(0, 0, 0), snd('land_grass')).at(e('end'), FACE_ACTOR)     # (HI) the kit's landing, was raw
    # (the reeds mown for the scene stay down: they grow again by themselves, a tuft here and there, field/reeds/heal)
    fx.look(132, 'air_red')                                   # the red field as it is played on (post_fx/play.py)
    mv.stage(api.STAGE_FMAX['repel'])
    # (where `slide` and `up` leave her on this stage, at once)
    ends = mv.add('end', [cand(floor_pt(d), TP, ok) for d, ok in ((HER_F, OK), (HER_F, OKW), (8.0, OKW), (7.0, OKW), (6.0, OKW))], 'A skip: her place at the end')
    mv.write(W)
    head = ('repel, the counter at 60 % (hr_design §3.4): the deflect, the blade lock, the grab, the hilt on her hat, two cuts, back to back, '
            f'the throw, the kick; HP steps at 49 / 101 / 129; locked 0-{LOCK["repel"][1]}, the bars on.')
    fx.lay()
    write(W, 'repel', s, head, api.SEQ_LEN['repel'], track=tr,
          start_head=[mv.ref('stage'), *roots(True), 'scoreboard players set #mbNoLeash mb 1', STOP,
                      drop, FACE_ACTOR, RIG_NOW, land, *stands(tr), *actor_spawn('repel'), api.play('repel')],
          cancel=[KILL_PROPS, *KILL_LOOSE, *LEG_OFF], cancel_first=roots(False), actor=lambda t: actor_spawn('repel'),
          land=[ends, FACE_ACTOR, sig('rest')], land_fx=lambda t: fx.stack.standing(t, PL))


# =============================================================================================================================
# The ending (hr_design §3.5; clip ending 1372 = H) and its tail (scarlet/: no coda): the H pose held, the lens on its way into the player's view
# (CRANE), the hand-back at H + END_TAIL['release'], #sqdone at H + END_TAIL['len']; the framework's death finish follows
SEAM_CUT = ('white', 0, 2, 1)      # the cover of the opening when the scene begins by itself (ovl g, in, hold, out): fully white over ticks 0-1, out at 2
E1 = ST(-1.3, 1.2, -0.35), ST(0.8, 1.0, 2.45)      # its first eye and look: `last` leaves camera A there
E1_MOON, E1_AIR, E1_TILT = (0.24, 0.20, 0.15), 'talk_wide', 'tilt_open'      # ... and what lies over that picture (a skipped `last` ends on it)
# The stage of the ending: always this spot of the field (x, z, yaw of its forward), whatever the fight left the two at (the cut is under
# the white). Every camera of the fight stands at r > 0 and looks past the two to the moon side; the actor left, she right
# (its marker is summoned with api.xyz: the game moves a whole x / z by half a block, and what stands at world coordinates - the shadows, the
# flower, the thrown sword of `last`, the moon - is reckoned from this point)
END_P0, END_YAW = (875.5, 10.5), -78.0
LAND_F = 9.0                       # her place in the talk: 9 b from the stage origin toward the moon (ST2)
END_NEAR = 4.5                     # E16: she walks in to 4.5 b
KE2, KE5 = ST(*api.CONTACT['KE2'][2]), ST(*api.CONTACT['KE5'][2])
CRANE = (1348, 1385)               # after the hat tip: the lens goes back over the actor's head into the player's own view ...
GONE = (1357, 1361, 1365, 1369)    # ... and she goes with the petals: her body in three steps of falling apart, and gone
SWORD_BACK = 1216                  # the actor's sword, gone since 578, is on its back again (out of the picture, right after the cut 1212)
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
    return moon_in(*(tr.nominal(q, t) for q in tr.shot_at(t).at(t)), x, y, width, dist)


def moon_in(eye, look, x, y, width, dist=40.0):
    """... where a lens at the stage point `eye` that looks at `look` shows it so."""
    eye, look = (end_xyz(*q[1:], frame=q[0]) for q in (eye, look))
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


SWORD_GONE = ('execute as @e[type=minecraft:item_display,tag=rlk_cine_weapon] run data merge entity @s {view_range:0f}',)      # the actor's sword out of view


def vanish(lo, hi):
    """The actor's sword goes out between the points lo and hi: it is gone at once, splinters of light rise from where it was."""
    out = list(SWORD_GONE)
    for i in range(14):
        u = i / 13
        p = [a + (b - a) * u for a, b in zip(lo[1:], hi[1:])]
        side = 0.06 * (-1) ** i
        out.append(f'execute {at_pt(("ST2", p[0] + side, p[1], p[2]))} run particle minecraft:end_rod ~ ~ ~ {num(0.35 * side / 0.06)} {num(1.0 + 0.5 * (i % 3))} {num(0.2 * (-1) ** (i // 2))} 0.05 0 force')
    return [*out, f'execute {at_pt(lo)} run {raw("block.amethyst_block.chime", 0.5, 1.4)}', f'execute {at_pt(lo)} run {raw("item.trident.return", 0.3, 1.5)}']


def talk_looks(fx):
    """The air of the talk, per shot: the violet field with its lanterns (what is out of focus is the lens's, post.LENS)."""
    for t, look in ((378, 'talk_soft1'), (420, 'talk_soft2'), (470, 'talk_soft3'), (556, 'talk_soft4'), (616, 'talk_soft1'), (700, 'talk_soft2'), (846, 'talk_soft4'),
                    (882, 'talk_wide'), (910, None), (1072, 'talk_soft3'), (1212, 'talk_soft5'), (CRANE[0], 'talk_out')):
        fx.look(t, look)


class Post:
    """The post effects of a scene, laid on the player: its lens (post.LENS), the sky or the air behind the figures (`look`), the roll of the
    picture (`look`, `tilt`), the lights on top (`clash`, `add`); post.Stack keeps them in this order. `lay` puts them on the timeline, last."""

    def __init__(self, s):
        self.s, self.stack, self.looks = s, PF.Stack(s.name), []

    def add(self, t, name, out=None, gate=None):
        """A light over everything from t to out"""
        self.stack.put(t, out, 'light', name, gate)

    clash = lambda self, t, name='clash', out=20, gate=None: self.add(t, name, t + out, gate)      # noqa: E731

    def tilt(self, t, name, out):
        self.stack.put(t, out, 'roll', name)

    def look(self, t, sky=None, tilt=None):
        """The sky and the roll from the cut at t on (None: none)."""
        self.looks.append((t, sky, tilt))

    def lay(self):
        self.looks.sort(key=lambda x: x[0])
        for k, layer in ((1, 'air'), (2, 'roll')):
            on = None                                                # (from, name) of what lies there now
            for t, name in [(x[0], x[k]) for x in self.looks] + [(None, None)]:
                if on and name != on[1]:
                    self.stack.put(on[0], t, layer, on[1])
                if name != (on and on[1]):
                    on = name and (t, name)
        for t, lines in self.stack.lines(PL).items():
            self.s.t[t] = lines + self.s.t.get(t, [])


# =============================================================================================================================
# `last` — the scene at 5 % right before the ending (hr_design §3.5). It plays on the ending's own spot of the field, so the ending takes
# the two over where they stand; everything that is not the two figures themselves is put there by world coordinates.
SHADE_T = 'rlk_hr_sh'                                               # her shadows
LOOSE_T = 'rlk_hr_ls'                                               # her sword on its way through the air


def end_yaw(yaw):
    """A yaw of the stage (0 looks along +f, 180 back at the actor) in the world."""
    return round((END_YAW + yaw + 180) % 360 - 180, 2)


class Shades:
    """Her shadows: a whole figure that holds a pose is ONE item display (items/mboss/scarlet/sh/<pose>.json: a composite of her ghost parts as
    they stand in one tick of a clip; SHADOWS in tools/scarlet_cine.mjs). Pose and colour of a standing one change through its item (an
    edit of its NBT would start the client's interpolation anew); `tint` = api.glow_tint(rgb, how far it has fallen apart 0 .. 7), or two of
    them: the body's, the blade's."""

    def __init__(self, s):
        self.s = s

    @staticmethod
    def sel(n):
        return f'@e[type=minecraft:item_display,tag={SHADE_T}_{n},limit=1]'

    @staticmethod
    def _item(pose, tint):
        body, blade = tint if isinstance(tint, tuple) else (tint, tint)
        return f'"minecraft:item_model":"{api.RP_RIG}sh/{pose}","minecraft:custom_model_data":{{colors:[{body},{blade}]}}'

    def put(self, t, n, pose, pt, yaw, tint, glide=0):
        """Shadow n stands at pt = (r, u, f) from tick t on. glide: the ticks its next ways take (go: `set` False)."""
        x, y, z = end_xyz(*pt)
        self.s.at(t, f'summon minecraft:item_display {x:.3f} {y:.3f} {z:.3f} {{Tags:{tags(SHADE_T, f"{SHADE_T}_{n}")},Rotation:[{end_yaw(yaw)}f,0f],item_display:"none",'
                     f'brightness:{{sky:15,block:15}},view_range:3f,teleport_duration:{glide},item:{{id:"minecraft:stick",components:{{{self._item(pose, tint)}}}}}}}')

    def go(self, t0, t1, n, pt, yaw, set=True):                                                           # noqa: A002
        """... goes to pt, turned to yaw, over the ticks t0 .. t1 (the duration reaches the client a tick ahead of the place)."""
        x, y, z = end_xyz(*pt)
        if set:
            self.s.at(t0 - 1, f'data merge entity {self.sel(n)} {{teleport_duration:{t1 - t0}}}')
        self.s.at(t0, f'tp {self.sel(n)} {x:.3f} {y:.3f} {z:.3f} {end_yaw(yaw)} 0')

    def look(self, t, n, pose, tint):
        self.s.at(t, f'item modify entity {self.sel(n)} contents {{type:"minecraft:set_components",components:{{{self._item(pose, tint)}}}}}')

    def off(self, t, n=None):
        self.s.at(t, f'kill @e[type=minecraft:item_display,tag={SHADE_T}{"" if n is None else f"_{n}"}]')


KILL_SHADES = f'kill @e[type=minecraft:item_display,tag={SHADE_T}]'
KILL_LS = f'kill @e[type=minecraft:item_display,tag={LOOSE_T}]'


def _basis_q(x, y, z):
    """The quaternion [x, y, z, w] of the rotation whose columns are the unit vectors x, y, z."""
    m = [[x[i], y[i], z[i]] for i in range(3)]
    tr = m[0][0] + m[1][1] + m[2][2]
    if tr > 0:
        k = math.sqrt(tr + 1) * 2
        return [(m[2][1] - m[1][2]) / k, (m[0][2] - m[2][0]) / k, (m[1][0] - m[0][1]) / k, k / 4]
    i = max(range(3), key=lambda a: m[a][a])
    j, h = (i + 1) % 3, (i + 2) % 3
    k = math.sqrt(1 + m[i][i] - m[j][j] - m[h][h]) * 2
    q = [0.0] * 4
    q[i], q[j], q[h], q[3] = k / 4, (m[j][i] + m[i][j]) / k, (m[h][i] + m[i][h]) / k, (m[h][j] - m[j][h]) / k
    return q


class Loose:
    """A loose thing of hers (the sword that has left her hand) as one item display that stands still and carries the flight in its
    transformation, tick by tick: way(t) -> (the grip ST point (r, u, f), the direction of the tip, the direction of the edge)."""

    def __init__(self, s, n, model, at, scale=1.5):
        self.s, self.n, self.model, self.at, self.scale, self.last = s, n, model, at, scale, None

    def sel(self):
        return f'@e[type=minecraft:item_display,tag={LOOSE_T}_{self.n},limit=1]'

    def _tf(self, place):
        grip, tip, edge = place
        o, w = end_xyz(*self.at), lambda v: BL.sub(end_xyz(*v), end_xyz(0, 0, 0))
        y = BL.unit(w(tip))
        e = w(edge)
        z = BL.unit(BL.sub(e, BL.mul(y, BL.dot(e, y))))
        q = _basis_q(BL.cross(y, z), y, z)
        if self.last and sum(a * b for a, b in zip(q, self.last)) < 0:
            q = [-v for v in q]
        self.last = q
        return BL.sub(end_xyz(*grip), o), q

    def put(self, t, place, extra='', seen=True):
        x, y, z = end_xyz(*self.at)
        T, q = self._tf(place)
        self.s.at(t, f'summon minecraft:item_display {x:.3f} {y:.3f} {z:.3f} {{Tags:{tags(LOOSE_T, f"{LOOSE_T}_{self.n}")},item_display:"none",brightness:{{sky:15,block:13}},'
                     f'view_range:{3 if seen else 0}f{extra},transformation:{{translation:[{",".join(f"{v:.4f}f" for v in T)}],left_rotation:[{",".join(f"{v:.5f}f" for v in q)}],'
                     f'scale:[{self.scale}f,{self.scale}f,{self.scale}f],right_rotation:[0f,0f,0f,1f]}},item:{{id:"minecraft:stick",components:{{"minecraft:item_model":"{self.model}"}}}}}}')

    def show(self, t):
        """... is seen from t on (put with seen False: a new display is drawn only a tick after it was made)."""
        self.s.at(t, f'data merge entity {self.sel()} {{view_range:3f}}')

    def go(self, t0, t1, place):
        """... is at `place` at t1 (sent at t0: the client goes there over t1 - t0 ticks)."""
        T, q = self._tf(place)
        self.s.at(t0, f'data merge entity {self.sel()} {{start_interpolation:0,interpolation_duration:{t1 - t0},transformation:{{translation:[{",".join(f"{v:.4f}f" for v in T)}],'
                      f'left_rotation:[{",".join(f"{v:.5f}f" for v in q)}]}}}}')

    def off(self, t):
        self.s.at(t, f'kill @e[type=minecraft:item_display,tag={LOOSE_T}_{self.n}]')


# ---- the scene (`last`): the great flurry comes back all at once. The blade he holds off belongs to a shadow; eight black ones rise round him and strike
# in the same tick; from straight above their hats close into a red lotus with him as its heart. It flies apart, she is thrown out of it, he is gone - and has
# taken the scabbard off her hip. Her thrust, the one no guard stops, ends in her own scabbard; he shuts it like a door, cuts once, and throws her the
# sheathed sword: with it in her hand the ending begins.
LC = 10.0                                                            # the heart of the flower on the stage's axis: where the actor holds off the eight
RING, HUB = 5.6, 1.95                                                # the ring the eight rise on, and how near the heart their rush ends
RUSH = (4.75, 3.7, 2.7, HUB)                                         # where they are 1 .. 4 ticks after `rush`
SHE = 180                                                            # the one of the eight that she herself is (180: toward the lens)
# the eight: angle round the heart (0 ahead of the actor), its tick after `burst`, the pose it rises in, its height; the pose all sink into
EIGHT = ((0, 5, 'leap', 0.0, 'cross4'), (315, 7, 'rise', 0.0, 'vert4'), (45, 9, 'vert', 0.0, 'cross2'), (270, 10, 'wrap', 0.0, 'cross4'),
         (90, 11, 'ring', 0.0, 'vert4'), (225, 12, 'dome', 0.0, 'cross2'), (135, 13, 'cross', -0.10, 'vert4'), (180, 14, 'air', -0.12, 'cross4'))
CLIMB = (0.8, 0.9, 1.0, 1.1, 1.2, 1.35, 1.5, 1.7)                    # the chime of each, higher and higher
BLACK, CRIMSON, EDGE, PALE = 0x000000, 0xE2225C, 0xFF5AD0, 0xFFF0FF  # a shadow's body, the hats of the flower, the light of a shadow's blade, and hot
LOT_T = 'rlk_hr_lt'                                                  # the flower's petals, its ground, its light; the lights of the thrust
KILL_LOT = [f'kill @e[type=minecraft:{k}_display,tag={LOT_T}]' for k in ('item', 'block')]
DARK = ['kill @e[type=minecraft:text_display,tag=rlk_hr_gl]', 'kill @e[type=minecraft:item_display,tag=rlk_hr_fx_c]']   # every light of the kit goes out
LOT_U = 1.20                                                         # the flower lies over the ears of the reeds (1.08 b) and under the hats (1.43 b)
# its petals of light, eight to a row (kit model lotus_petal: 1 b long from its foot): turned by, foot from the heart, length, height, tint, the ticks it opens in
PETALS = ((0.0, 1.78, 2.61, 0.035, 0xC8A8B4, 5), (22.5, 1.43, 2.13, 0.07, 0xF0D8E0, 4), (0.0, 0.957, 1.39, 0.105, 0xFFFFFF, 3))
AXIS = 1.0                                                           # the height of her thrust, of the mouth it goes into, of the light in it
MOUTH = 0.65                                                         # the mouth of the scabbard he holds out to her, on the stage's axis
GUARD = 0.16                                                         # her sword's guard, from the middle of its grip
SHEATHED = 0.58                                                      # the middle of the sheathed sword, from the mouth toward the tail
# the sheathed sword in her right hand, tick after `catch` -> its mouth, the way to its tail (tools/scarlet_cine.mjs brings the hand there)
TAKEN = ((0, (-0.79, 1.51, 4.35), (-0.05, -0.99, -0.08)), (1, (-0.80, 1.46, 4.36), (-0.05, -0.99, -0.08)), (3, (-0.80, 1.46, 4.36), (-0.05, -0.99, -0.08)),
         (4, (-0.55, 1.12, 4.42), (-0.02, -0.80, 0.60)))


def ring_pt(a, d, u=0.0):
    """The point d b from the heart of the flower at the angle a (0 ahead of the actor, 90 at his right), u over the floor."""
    return (d * math.sin(math.radians(a)), u, LC + d * math.cos(math.radians(a)))


def card_tint(rgb):
    """The tint of a card of light (always at full brightness: tools/scarlet_item.vsh knows it by the low bits)."""
    return (rgb & 0xF8F8F8) | 5 << 8 | 4


def tf(t, q=(0, 0, 0, 1), s=(1, 1, 1)):
    f = lambda v: '[' + ','.join(f'{num(x)}f' for x in v) + ']'                                                 # noqa: E731
    return f'transformation:{{translation:{f(t)},left_rotation:[{",".join(f"{x:.5f}f" for x in q)}],scale:{f(s)},right_rotation:[0f,0f,0f,1f]}}'


def lot(kind, tag, pt, yaw, more):
    """One display of the scene's own light at the stage point pt = (r, u, f), turned to the stage angle yaw."""
    x, y, z = end_xyz(*pt)
    return (f'summon minecraft:{kind}_display {x:.3f} {y:.3f} {z:.3f} {{Tags:{tags(LOT_T, f"{LOT_T}_{tag}")},Rotation:[{end_yaw(yaw)}f,0f],'
            f'brightness:{{sky:15,block:15}},view_range:4f,interpolation_duration:0,{more}}}')


def lot_to(kind, tag, ticks, t, q=(0, 0, 0, 1), s=(1, 1, 1)):
    """... all of that tag go to this transformation over `ticks`."""
    return (f'execute as @e[type=minecraft:{kind}_display,tag={LOT_T}_{tag}] run data merge entity @s '
            f'{{start_interpolation:0,interpolation_duration:{ticks},{tf(t, q, s)}}}')


def lot_off(tag):
    return f'kill @e[type=minecraft:item_display,tag={LOT_T}_{tag}]'


def ray(s, tag, a, b, rgb, *keys, kind='qbeam'):
    """A ray of light from the stage point a to b: keys (tick, width, the ticks it takes to get there); the last one takes it away."""
    d = (a[0] - b[0], b[1] - a[1], b[2] - a[2])                       # (a display's own +x is the stage's left)
    n, q = math.hypot(*d), BL.quat(*BL.frame_z(BL.unit(d)))
    (t0, w0, _n0), *rest = keys
    s.at(t0, lot('item', tag, a, 0, f'item_display:"none",{BL._item(kind, card_tint(rgb))},{tf((0, 0, 0), q, (w0, w0, n))}'))
    for t, w, k in rest:
        s.at(t, lot_to('item', tag, k, (0, 0, 0), q, (w, w, n)) if w else lot_off(tag))


def flower(s, t_open, t_fly, t_end):
    """The petals of light under the eight hats: there (too small to see) before the strike, open from t_open on, blown outward at t_fly."""
    for i, (a0, foot, ln, u, rgb, n) in enumerate(PETALS):
        for k in range(8):
            s.at(t_open - 4, lot('item', f'p{i}', (0, LOT_U + u + 0.003 * k, LC), a0 + 45 * k,
                                 f'item_display:"none",{BL._item("lotus_petal", card_tint(rgb))},{tf((0, 0, foot), s=(0.001, 0.001, 0.001))}'))
        s.at(t_open, lot_to('item', f'p{i}', n, (0, 0, foot), s=(ln, 1, ln)))
        spin = math.radians((150, -120, 170)[i])
        s.at(t_fly, lot_to('item', f'p{i}', t_end - t_fly, (0, (1.2, 2.0, 2.8)[i], foot + (6.5, 5.5, 5.0)[i]),
                           (math.sin(spin / 2) * 0.35, 0, math.sin(spin / 2) * 0.94, math.cos(spin / 2)), (ln * 0.7, 1, ln * 0.7)))


def sheathed_way(t0, t1, a, b):
    """The sheathed sword through the air, tick -> (its mouth, the way to its tail, the way of its edge): from a = (mouth, way) at t0 to b at t1. Its middle goes
    in a low arc, and it turns once over in the plane it flies in (the way f, up), as a thing does that is thrown with a turn of the hand."""
    c0, c1 = (BL.add(m, BL.mul(BL.unit(d), SHEATHED)) for m, d in (a, b))
    d0, d1 = BL.unit(a[1]), BL.unit(b[1])
    a0, a1 = (math.atan2(d[1], d[2]) for d in (d0, d1))
    while a1 - a0 < math.radians(200):
        a1 += 2 * math.pi

    def at(t):
        k = (t - t0) / (t1 - t0)
        c = [x + (y - x) * k for x, y in zip(c0, c1)]
        c[1] += 4 * 0.42 * k * (1 - k)
        th, side = a0 + (a1 - a0) * k, d0[0] + (d1[0] - d0[0]) * k
        n = math.sqrt(1 - side * side)
        way = (side, n * math.sin(th), n * math.cos(th))
        return BL.sub(c, BL.mul(way, SHEATHED)), way, (1.0, 0.0, 0.0)
    return at


def scabbard_way():
    """tick -> (mouth, the way to the tail, the way of the edge) of her scabbard while it is a thing of its own: in the actor's left hand (his clip's own
    table), through the air, in her right hand."""
    e = lambda k: ev('last', k)                                       # noqa: E731
    rows = actor_man()['clips']['last']['props']['scabbard']
    way = {int(t): (tuple(r['m']), tuple(r['d']), tuple(r['e'])) for t, r in rows.items() if e('take') <= int(t) <= e('throw')}
    way.update({e('catch') + d: (m, w, (1.0, 0.0, 0.0)) for d, m, w in TAKEN})
    way[e('catch') + 2] = way[e('catch') + 1]
    fly = sheathed_way(e('throw'), e('catch'), way[e('throw')][:2], way[e('catch')][:2])
    way.update({t: fly(t) for t in range(e('throw') + 1, e('catch'))})
    return way


def build_last(W):
    s, mv = Seq('last'), Moves('last')
    e = lambda k, d=0: ev('last', k, d)                               # noqa: E731
    burst, coil, top, rush, lotus, real, fly, take, whirl, lunge, mouth, slide, click, turn, cut, fling, throw, catch, draw = (e(k) for k in (
        'burst', 'coil', 'top', 'rush', 'lotus', 'real', 'scatter', 'take', 'whirl', 'lunge', 'mouth', 'slide', 'click', 'turn', 'cut', 'fling', 'throw', 'catch', 'draw'))
    out, near, back, end = fly + 3, take + 2, catch + 3, api.SEQ_LEN['last']      # the cuts of the picture that are no event: she slides up to the lens; close on him; her, from the front
    tr = C.Track('last', {'ST': STAGE, 'HR': BODY}, LOCK['last'][1], her=her_of('last'), clamp=False)
    # L1: over the actor's left shoulder, close; the burst throws the lens back and up, 0.9 b a tick, to a hard stop: from there one sees the whole ring
    e0, l0 = (-0.9, 1.74, 8.57), (-0.05, 1.45, 11.6)
    e1, l1 = (1.2, 2.9, 2.4), (0.0, 0.8, 10.0)
    # (the first shot is on B, so that A is free at the end: it stands in the ending's first place before that scene begins, Track.hand)
    tr.cut(0, B, ST(-0.95, 1.75, 8.5), ST(*l0), 'L1 over his shoulder: only a shadow; L2 the eight', ('actor',))
    tr.move(2, burst, eye=ST(*e0))
    keys = (0, 0.0), (2, 0.246), (4, 0.522), (6, 0.765), (8, 0.927), (10, 1.0)
    for (d0, _k), (d1, k) in zip(keys, keys[1:]):
        tr.move(burst + d0, burst + d1, eye=ST(*(a + (b - a) * k for a, b in zip(e0, e1))), look=ST(*(a + (b - a) * k for a, b in zip(l0, l1))))
    tr.move(burst + 12, top - 3, eye=ST(1.1, 2.8, 2.7))
    # L3: from straight above, the actor's way ahead is up in the picture: the ring of hats; the lens falls with the rush and stops dead with it, gives way as
    # the flower opens and is pushed up as it flies apart
    tr.cut(top, A, ST(0, 14, 10.9), ST(0, 0, 11), 'L3 the red lotus', ())
    tr.move(rush, lotus, eye=ST(0, 6.7, 10.24), look=ST(0, 0, 10.34))
    tr.move(lotus + 1, lotus + 6, eye=ST(0, 7.6, 10.6), look=ST(0, 0, 10.7), ease='io')
    tr.move(fly, fly + 2, eye=ST(0, 9, 9.25), look=ST(0, 0, 9.35))
    # L4: she slides up to the lens and stops, behind her the great moon; then he stands in it, small. The same way nearer: he has her scabbard
    tr.cut(out, B, ST(0.95, 1.15, 6.7), ST(0.1, 1.15, 0), 'L4 thrown out of the flower; the scabbard goes', ('her',))
    tr.move(e('halt'), near - 1, eye=ST(0.93, 1.13, 6.58))
    tr.cut(near, A, ST(0.75, 0.75, 2.7), ST(0.2, 1.25, 0.1), 'L4 he has it', ('actor',))
    tr.move(near + 1, whirl - 1, eye=ST(0.72, 0.76, 2.56))
    # L5: from the side: she whirls round, the thrust takes the lens along, ends in the scabbard; the last half block, the click; he shuts it like a door and cuts
    tr.cut(whirl, B, ST(3.9, 0.8, 2.35), ST(0, 1.1, 2.35), 'L5 the thrust into her own scabbard, the click, the one cut', ('her', 'actor'))
    tr.move(lunge - 1, mouth, eye=ST(2.5, 0.7, 0.95), look=ST(0, 1.05, 0.95))
    tr.move(slide, click, eye=ST(2.1, 0.75, 0.85), look=ST(0, 1.05, 0.85))
    tr.move(turn, cut, eye=ST(3.0, 0.55, 1.1), look=ST(0, 1.45, 1.1))
    # L6: from behind her: the lens is swept back with her as she is hurled down the field, and stays there; he stands before the great moon, small (the picture in
    # which he took it, the other way round), and throws her the sheathed sword: out of the moon at the lens, into her hand. L7: she, from the front, smiles and draws
    tr.cut(fling, A, ST(-1.7, 1.05, 3.9), ST(0.55, 1.05, 1.0), 'L6 he gives her the sword back', ('her', 'actor'))
    tr.move(fling, e('knee'), eye=ST(-1.9, 1.0, 5.5), look=ST(0.35, 1.05, 2.6))
    tr.move(e('knee') + 2, back - 1, eye=ST(-1.8, 1.0, 5.35), look=ST(0.45, 1.05, 2.45))
    tr.cut(back, B, ST(-0.5, 0.95, 1.8), ST(-0.1, 1.45, 4.7), 'L7 she draws', ('her',))
    tr.move(back + 1, end - 1, eye=ST(-0.5, 0.9, 1.95), look=ST(-0.1, 1.42, 4.7))
    tr.hand(end, *E1)
    TRACKS['last'] = tr
    STAGED['last'] = [(0, 'ST', 11.95, 'the parried blow'), (35, 'ST', 8.05, 'one of the eight'), (e('halt'), 'ST', 4.7, 'thrown out of the flower'),
                      (mouth, 'ST', 2.54, 'the thrust in the scabbard'), (click, 'ST', 2.04, 'the guard on the mouth'), (e('knee'), 'ST', 4.7, 'on her knee: the ending')]
    sh, fx = Shades(s), Post(s)
    fx.look(0, 'air_red')                                           # the red field as it is played on (post_fx/play.py): the fight comes from there
    look = lambda rgb, edge, gone=0: (api.glow_tint(rgb, gone), api.glow_tint(edge, gone))                     # noqa: E731

    def ear(t, *cmds):
        """Sounds: 2.5 b before the lens of that tick, so that they are as loud in every shot."""
        a, b = (p[1:] for p in tr.shot_at(t).at(t))
        n = 2.5 / math.dist(a, b)
        for c in cmds:
            s.st(t, ST(*(round(x + (y - x) * n, 2) for x, y in zip(a, b))), c)
    here = lambda *pt: at_pt(ST(*pt)) + ' rotated ~ 0'                                                         # noqa: E731
    fxat = lambda t, pt, cmd, rot='rotated ~ 0': s.at(t, f'execute {at_pt(ST(*pt))} {rot} run {cmd}' if cmd else None)     # noqa: E731
    seen = lambda on: f'execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {{view_range:{2 if on else 0}f}}'     # noqa: E731
    reeds = lambda f, r, how: f'execute {floor_pt(f, r)} run function rlk:field/reeds/{how}'                   # noqa: E731
    # her body on its way (HER), tick by tick: a step is sent a tick ahead and glides there
    way = her_of('last')
    for t in range(e('scatter'), end):
        (_f, *p0, y0), (_g, *p1, y1) = way(t), way(t + 1)
        if p0 != p1:
            s.at(t, f'execute {at_pt(ST(*p1))} run {glide(1)}')
        if y0 != y1:
            s.at(t, f'execute rotated as {STAGE} run rotate @s ~{num(y1)} 0')

    # ---- L1: the blade on his guard is hers; a wrong tone; what stands there is a shadow, black, its edge still alight; it bursts into dark petals
    s.at(0, K.ovl('white', 0, 1, 2), *moon_view(tr, 0, 0.30, 0.30, 0.17))
    ear(0, raw('block.anvil.land', 0.6, 1.4), raw('entity.player.attack.crit', 0.8, 1.0))
    ear(2, raw('entity.illusioner.mirror_move', 0.7, 1.3), raw('block.amethyst_block.resonate', 0.5, 0.8))
    s.at(burst - 2, api.rig('look/form/gone'))
    sh.put(burst - 2, 'k', 'cut', (0, 0, 11.95), 180, look(BLACK, EDGE), glide=1)
    for d, gone in ((0, 2), (1, 4), (2, 6)):
        sh.look(burst + d, 'k', 'cut', look(BLACK, EDGE, gone))
    sh.off(burst + 3, 'k')
    fxat(burst, (0, 1.2, 11.7), K.p('last_apart'))
    fx.add(burst, 'last_back', burst + 10)
    ear(burst, raw('entity.breeze.wind_burst', 0.7, 1.0), raw('block.amethyst_cluster.break', 0.8, 1.0))
    # ---- L2: eight of them rise out of the reeds round him, hat first, one after the other, faster and faster, each in another of her attacks ...
    for i, (a, d, pose, up, low) in enumerate(EIGHT):
        t = burst + d
        sh.put(t, i, pose, ring_pt(a, RING, up - 1.9), a + 180, look(BLACK, EDGE), glide=3)
        sh.go(t + 1, t + 4, i, ring_pt(a, RING, up), a + 180, set=False)
        fxat(t + 1, ring_pt(a, RING, 0.05), K.p('last_rise'))
        ear(t, raw('entity.illusioner.mirror_move', 0.35, 1.6), raw('block.amethyst_block.chime', 0.6, CLIMB[i]))
        # ... and in one tick all sink
        sh.look(coil, i, low, look(BLACK, PALE))
        sh.go(coil, coil + 1, i, ring_pt(a, RING), a + 180)
        sh.look(coil + 2, i, low, look(BLACK, EDGE))
    ear(coil, raw('entity.breeze.inhale', 0.5, 0.8), raw('item.armor.equip_leather', 0.5, 0.7))
    ear(coil + 1, raw('entity.warden.heartbeat', 0.9, 1.0))
    ear(coil + 5, raw('entity.warden.heartbeat', 0.9, 1.0))
    # ---- L3: eight stars, as every blow of hers one can parry announces itself (7 ticks before it); three still ticks; the rush
    for i, (a, *_x) in enumerate(EIGHT):
        fxat(top, ring_pt(a, RING - 0.75, 2.2), K.p('last_cue'))
        sh.look(top, i, _x[-1], look(BLACK, PALE))
    ear(top, *(raw('block.note_block.iron_xylophone', 0.7, p) for p in (0.9, 1.35, 1.8)))
    fx.add(top, 'last_rush', lotus)
    ear(rush, raw('entity.phantom.swoop', 0.8, 1.4), raw('item.trident.riptide_3', 0.5, 1.3))
    for k, d in enumerate(RUSH):
        for i, (a, *_x) in enumerate(EIGHT):
            sh.go(rush + k, rush + k + 1, i, ring_pt(a, d), a + 180, set=False)
    for i in range(len(EIGHT)):
        sh.look(rush + 1, i, 'cut', look(BLACK, PALE))
    # ---- the strike: a white tick, and the field is gone: black ground, eight hats of crimson, a light where he stands; the petals open under the
    # hats, then nothing moves. One of the hats turns white: that one is she
    turned8 = 0, 0, math.sin(math.pi / 8), math.cos(math.pi / 8)
    s.at(lotus, K.ovl('white', 0, 2, 0), seen(False),
         lot('block', 'ground', (0, LOT_U, LC), 0, f'block_state:{{id:"minecraft:black_concrete"}},{tf((-25, -0.02, -25), s=(50, 0.02, 50))}').replace('sky:15,block:15', 'sky:0,block:0'),
         *(lot('item', 'heart', (0, 2.3, LC), 0, f'billboard:"center",item_display:"none",{BL._item("sw_head", card_tint(0xE8F4FF))},{tf((0, 0, 0.01 * k), q, (sc, sc, sc))}')
           for k, (q, sc) in enumerate((((0, 0, 0, 1), 4.6), (turned8, 3.4)))))
    s.at(lotus + 1, f'execute as @e[type=minecraft:item_display,tag={LOT_T}_heart] run data merge entity @s {{start_interpolation:0,interpolation_duration:3,transformation:{{scale:[2.4f,2.4f,2.4f]}}}}')
    for i in range(len(EIGHT)):
        sh.look(lotus, i, 'cut', look(CRIMSON, PALE))
    fx.add(lotus, 'last_bloom', out)
    ear(lotus, *(raw('block.anvil.land', 0.8, p) for p in (0.8, 1.1, 1.4)), raw('item.mace.smash_ground_heavy', 0.5, 1.4))
    ear(lotus + 1, raw('block.amethyst_block.resonate', 0.6, 0.6))
    flower(s, lotus + 1, fly, out)
    hers = next(i for i, row in enumerate(EIGHT) if row[0] == SHE)
    sh.look(real, hers, 'cut', (api.glow_tint(0xFFF8FF),) * 2)
    ear(real, raw('block.amethyst_block.chime', 0.8, 2.0))
    # (under the black ground the reeds go down where she will plough through them)
    s.at(lotus + 3, reeds(LC, 0, 'cut_5')).at(lotus + 7, reeds(4.2, -0.2, 'mow'), reeds(2.6, -0.2, 'mow'))
    # ---- it flies apart: seven of them are petals, the eighth is thrown out of it, and where he stood there is nobody
    s.at(35, STOP, f'execute {floor_pt(8.05)} run {TP}', f'execute rotated as {STAGE} run rotate @s ~ 0', RIG_NOW)
    s.at(fly, f'kill @e[type=minecraft:block_display,tag={LOT_T}_ground]', lot_off('heart'), api.rig('look/form/normal'))
    fxat(fly, (0, 1.3, LC), K.p('last_ring'))
    sh.off(fly, hers)
    for i, (a, *_x) in enumerate(EIGHT):
        if i != hers:
            fxat(fly, ring_pt(a, HUB, 1.6), K.p('cut_petals'))
            for d, gone in ((0, 3), (1, 5), (2, 6)):
                sh.look(fly + d, i, 'fly', look(CRIMSON, PALE, gone))
                sh.go(fly + d, fly + d + 1, i, ring_pt(a, HUB + 0.8 * (d + 1)), a + 180, set=False)
    sh.off(out)
    s.at(out, *KILL_LOT)
    ear(fly, raw('entity.generic.explode', 0.5, 1.5), raw('entity.breeze.wind_burst', 0.9, 0.9), raw('block.cherry_leaves.break', 0.8, 1.0))
    # ---- L4: she ploughs the ground with both feet and stops dead before the lens, looking back into the empty circle; petals fall
    s.at(out, *moon_view(tr, out, 0.49, 0.40, 0.42, 34.0))
    ear(out, raw('entity.breeze.slide', 0.6, 1.0), raw('block.grass.break', 0.5, 0.8))
    for t in (out, out + 2, out + 4):
        s.me(t, K.p('kick_dust', r=9), y=0.05)
    for t, r, f in ((out + 1, -0.9, 4.2), (out + 3, 1.2, 2.2), (out + 7, 0.2, 5.4)):
        s.st(t, ST(r, 1.6, f), K.p('petals_drift'))
    ear(e('halt'), raw('block.grass.step', 0.6, 0.8))
    # ... a streak goes past her hip out of the dark behind the lens; he stands there, small before the moon, and the scabbard is gone (her clip's own state)
    ray(s, 'by', (0.62, 0.92, 6.35), (0.34, 1.0, 0.5), 0xCFE4FF, (take - 1, 0.55, 0), (take, 0.30, 1), (take + 1, 0.02, 1), (near, 0, 0))
    ear(take - 1, raw('entity.phantom.swoop', 0.7, 1.5), raw('entity.breeze.wind_burst', 0.5, 1.6))
    s.at(take, seen(True), reeds(1.5, 1.0, 'cut_5'))
    fxat(take, (0.35, 0.05, 0.3), K.p('kick_dust', r=14))
    fxat(take, (0.30, 1.0, 4.4), K.p('last_catch'))
    ear(take, raw('block.bamboo_wood.hit', 1.0, 1.2), raw('block.wooden_button.click_on', 0.8, 0.7))
    # ---- the same way, near: he turns it once round his hand
    s.at(near, *moon_view(tr, near, 0.47, 0.42, 0.52, 34.0))
    fist = lambda t: BL.add(held[t][0], BL.mul(held[t][1], 0.30))                                              # noqa: E731
    held = scabbard_way()
    fxat(near, fist(near), K.p('last_twirl'))
    ear(near + 1, raw('item.trident.throw', 0.3, 1.5))
    ear(e('knock'), raw('block.bamboo_wood.place', 1.2, 0.8), raw('item.armor.equip_leather', 0.8, 1.0))
    # ---- L5: she whirls round into the bow; blue: the thrust that no guard stops
    s.at(whirl, *moon_view(tr, whirl, 0.80, 0.40, 0.16))
    ear(whirl, raw('entity.player.attack.sweep', 0.6, 0.8))
    s.me(whirl + 1, K.p('last_blue'), y=0)
    ear(whirl + 1, raw('block.beacon.activate', 0.6, 1.8))
    s.me(e('bow'), K.p('kick_dust', r=8), y=0.05)
    ear(e('bow'), raw('entity.breeze.inhale', 0.7, 1.2), raw('entity.warden.heartbeat', 0.9, 1.0))
    s.me(lunge, K.p('blue_streak', n=1)).me(lunge + 1, K.p('blue_streak', n=1))
    fxat(lunge - 1, (-0.12, 0.05, 4.9), K.p('kick_dust', r=12))
    ear(lunge, raw('item.spear.lunge_3', 1.0, 0.9), raw('entity.breeze.wind_burst', 0.8, 1.1))
    # the question: a white picture, two black figures, one line of light from her hand through him and on (every other light of the kit is off: it would be a
    # black patch there); under it the whole field stands again but for the place round the two
    s.at(mouth, *DARK, reeds(1.5, 0, 'grow'), reeds(1.5, 1.0, 'cut_5'))
    fx.add(mouth, 'last_ask', slide)
    ray(s, 'ask', (0.10, AXIS, 1.15), (0.10, AXIS, -9.5), 0xE00898, (mouth, 0.30, 0), (mouth, 0.055, 2), (slide, 0, 0), kind='rod')
    ear(mouth, raw('entity.player.attack.strong', 1.0, 0.6), raw('item.trident.hit', 0.7, 0.5), raw('block.bell.resonate', 0.5, 0.6))
    # the answer: her own scabbard. The last half block goes home; the light on her blade is squeezed out at the mouth; the click, and it is out
    blade = HerBlade('last')
    gap = lambda t: max(0.02, blade.hilt[t][2] - GUARD - MOUTH)                                                # noqa: E731
    lay = lambda t: ((0, 0, 0), (0, 0, 0, 1), (0.24, 0.24, gap(t)))                                            # noqa: E731
    s.at(slide, lot('item', 'free', (0, AXIS, MOUTH), 0, f'item_display:"none",{BL._item("qbeam", card_tint(0xFF40C8))},{tf(*lay(slide))}'))
    for t in range(slide, click):
        s.at(t, lot_to('item', 'free', 1, *lay(t + 1)))
    s.at(click, lot_off('free'), api.music(0))
    fxat(slide, (0.02, AXIS, MOUTH), K.p('last_squeeze'))
    ear(slide, raw('block.grindstone.use', 0.35, 2.0), raw('block.chain.hit', 0.4, 1.6))
    ear(slide + 2, raw('block.chain.hit', 0.4, 1.9))
    ear(click, raw('block.iron_trapdoor.close', 1.0, 1.4), raw('block.bamboo_wood_trapdoor.close', 1.0, 1.1), raw('block.beacon.deactivate', 0.35, 1.8))
    # ... silence. Then the door shuts: the sheathed sword goes with his left hand, his blade comes up through her. One cut; the bar runs out in one piece
    ear(turn, raw('entity.player.attack.sweep', 1.0, 0.6))
    s.at(cut, sig('empty'))
    fx.add(cut, 'last_ink', fling)
    fxat(cut, (-0.09, 1.75, 1.05), K.p('last_cres'), 'rotated ~90 0')
    ear(cut, raw('item.mace.smash_ground_heavy', 1.0, 0.8), raw('entity.lightning_bolt.impact', 0.7, 0.8), raw('entity.player.attack.crit', 1.0, 0.7))
    ear(cut + 1, raw('block.bell.use', 0.6, 0.5))
    # (under the two-coloured picture the reeds go down where the next lenses stand, and where the ending wants them down: nothing on the field changes at the cut into it)
    s.at(cut + 1, *roots(True, ROOTS_END), reeds(5.5, -1.9, 'mow'), reeds(3.5, -1.9, 'mow'))
    # ---- L6: the blow runs down the field at the lens: she is hurled along before it, ends on her knee; on her far side torn reeds and petals go up. Behind the lens it mows
    # a lane to the edge of the field, which stands behind her in the next shot
    s.at(fling, *moon_view(tr, fling, 0.60, 0.36, 0.32)).at(back, *moon_view(tr, back, 0.43, 0.37, 0.26))
    fxat(fling, (0.1, 0.05, 1.7), K.p('dust_ring', r=16))
    ear(fling, raw('entity.breeze.wind_burst', 1.0, 0.6), raw('entity.lightning_bolt.thunder', 0.25, 0.7))
    for k in range(3):
        fxat(fling + k, (0, 0.05, 1.5 + 1.8 * k), K.p('last_gust'))
    for k in range(7):
        s.at(fling + k, reeds(7.5 + 3 * k, 0, 'mow'))
        s.st(fling + k, ST(0.6, 1.0, 1.5 + 1.3 * k), raw('block.azalea_leaves.break', 0.9, 0.8))
    for t in (fling + 1, fling + 3, fling + 5):
        s.me(t, K.p('kick_dust', r=8), y=0.05)
    s.me(e('knee'), K.p('kick_dust', r=7), y=0.05)
    ear(e('knee'), raw('block.grass.step', 0.6, 0.6))
    for t, r, f in ((fling + 4, 1.6, 2.2), (fling + 9, 1.0, 0.6), (back, 0.9, 3.6), (catch + 9, -0.9, 4.8)):
        s.st(t, ST(r, 1.9, f), K.p('petals_drift'))
    # the sword she could not hold comes back to her, sheathed; she smiles, draws, and is where the ending finds her
    ear(throw, raw('item.trident.throw', 0.8, 0.8))
    ear(throw + 3, raw('item.trident.throw', 0.4, 1.1))
    fxat(catch, held[catch][0], K.p('last_hold'))
    ear(catch, raw('block.bamboo_wood.place', 1.2, 1.0), raw('item.armor.equip_leather', 0.8, 1.1))
    ear(e('hip'), raw('block.wooden_button.click_on', 0.6, 0.8))
    fxat(draw, (0, 0.99, 3.75), K.p('last_draw'))
    ear(draw, raw('item.trident.return', 0.8, 1.4), raw('block.amethyst_block.chime', 0.8, 1.2))
    ear(e('low'), raw('block.grass.step', 0.8, 0.8), raw('item.armor.equip_chain', 0.5, 0.9))
    s.fx(end - 3, 'blade_tip', K.p('glint', c=5))
    # her scabbard and the hilt in it as things of their own: with his left hand, through the air, with her right one
    things = Loose(s, 'sc', f'{api.RP_RIG}scabbard', (0, 0, 2.5)), Loose(s, 'hi', f'{api.RP_RIG}hilt', (0, 0, 2.5))
    for th, born in zip(things, (take, turn)):
        th.put(born - 2, held[born], seen=False)                     # (a new display is drawn a tick late: it stands there unseen, and is shown in the tick)
        th.show(born)
        for t in range(born, e('hip') - 1):
            if t + 1 in (cut + 1, fling):                            # (his clip and hers jump at these cuts of the picture: the things too)
                th.go(t + 1, t + 1, held[t + 1])
            elif held[t + 1] != held[t]:
                th.go(t, t + 1, held[t + 1])
        th.off(e('hip') - 1)                                         # (what her clip shows from the tick `hip` on is sent, and drawn, a tick ahead)
    # he stands behind the last lens and raises his sword for the ending; a very wide picture (a field of view of 110) would show its tip: he is out of sight until the ending
    s.at(back, seen(False))
    s.at(end, seen(True))
    # the last tick: the core kills her, the ending takes the actor and the cameras over (KEEP_FP)
    s.at(end, sset(KEEP_FP, 1))
    mv.add('stage', [
        f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
        f'summon minecraft:marker {api.xyz((END_P0[0], CY, END_P0[1]))} {{Tags:{tags(STAGE_T)}}}',
        f'execute as {STAGE} at @s run tp @s ~ ~ ~ {num(END_YAW)} 0'], 'The stage: the ending\'s spot of the field')
    lay0 = mv.add('lay', [f'execute {floor_pt(11.95)} run {TP}'], 'L1 her place at tick 0: her blade on his guard')
    mv.write(W)
    head = ('last, the counter at 5 % (hr_design §3.4b): the shadow, the eight, the lotus; he has her scabbard, her thrust ends in it, the one cut, he throws her the '
            f'sword; the bar empty at {cut}; locked 0-{end}, the bars on; the ending follows on the same stage.')
    fx.lay()
    write(W, 'last', s, head, end, track=tr, fin=False, keep=True,
          start_head=[sset(KEEP_FP, 0), mv.ref('stage'), reeds(LC, 0, 'cut_2'), 'scoreboard players set #mbNoLeash mb 1', STOP, lay0, FACE_ACTOR, RIG_NOW,
                      *stands(tr), *actor_spawn('last'), api.play('last')],
          # (the ending goes on in the field as the blow left it, and lets it grow at a cut whose picture does not show it)
          cancel=[KILL_PROPS, KILL_SHADES, KILL_LS, *KILL_LOT, f'execute as {BODY} if score @s {api.RIG_OBJ_PREFIX}Form matches 1.. run {api.rig("look/form/normal")}'],
          actor=lambda t: actor_spawn('last') + ([seen(False)] if lotus < t <= take or back < t <= end else []),         # (37-61 and 125-139 he is not in the picture)
          # (the bar empty, silence; the tick before the ending shows the ending's first picture already: tr.hand)
          land=[*DARK, f'execute {floor_pt(way(end)[3])} run {TP}', FACE_ACTOR, sig('empty'), api.music(0)],
          land_fx=lambda t: PF.Stack('ending').put(0, 1, 'air', E1_AIR).put(0, 1, 'roll', E1_TILT).standing(0, PL),
          land_end=[seen(True), *moon_in(*E1, *E1_MOON)])


def build_ending(W):
    s, mv = Seq('ending'), Moves('ending')
    e = lambda k, d=0: ev('ending', k, d)                             # noqa: E731
    # (the stage is always the same spot of the field: the eyes stand where the table says, no clamp)
    tr = C.Track('ending', {'ST': STAGE, 'ST2': STAGE2, 'HR': BODY}, LOCK['ending'][1], her=her_of('ending'), clamp=False)
    # E1: past the actor's left shoulder: she crouches before him; as he slips under her cut (12-22) the lens goes round behind him to his
    # right side; the slow beat 28-48 past his right shoulder
    tr.cut(0, A, *E1, 'E1 she crouches, the low cut, the slow beat', ('her', 'actor'))
    tr.move(13, 19, eye=ST(-0.1, 1.15, -1.0), look=ST(0.05, 1.0, 2.6))
    tr.move(19, 27, eye=ST(1.5, 1.25, 1.0), look=ST(-1.0, 1.15, 2.7), ease='io')
    tr.move(28, 50, eye=ST(1.62, 1.28, 0.95), look=ST(-0.9, 1.17, 2.7))
    # E2: the clashes from the side, the blades in the middle of the picture; back with the shove
    tr.cut(54, B, ST(1.75, 1.45, 2.3), ST(0, 1.47, 2.2), 'E2 the clashes', ('her', 'actor'))
    tr.move(56, 78, eye=ST(1.45, 1.42, 2.4), look=ST(0, 1.45, 2.22))
    tr.move(80, 90, eye=ST(3.6, 1.5, 2.9), look=ST(0, 1.35, 3.0), ease='io')
    # E3: from his right side, low: the cartwheel, the slide. Then the charge 122-174: every lens stands on the same side of their line (r > 0),
    # so he always runs to the right of the picture and she to the left. Both, the great moon between them; her, the lens along with her, a little ahead;
    # him the same way; she comes at the lens; then both again (E4). The two lenses that go along with a runner start in the tick of their cut (a
    # tick later the runner would first slide 0.4 b across the picture)
    tr.cut(94, A, ST(2.2, 0.75, 0.1), ST(0, 0.75, -0.45), 'E3 the actor: over, the slide', ('actor',))
    for t0, t1, f0, f1 in ((95, 108, -0.9, -5.2), (108, 120, -5.2, -6.0)):
        tr.move(t0, t1, eye=ST(2.1, 0.7, f1 + 1.15), look=ST(0, 0.8, f1 + 0.6))
    tr.cut(122, B, ST(9.3, 0.8, 11.95), ST(0, 1.9, 11.95), 'E3 the two run at each other', ('her', 'actor'), full=True)
    tr.move(122, 131, eye=ST(9.0, 0.8, 11.7), look=ST(0, 1.85, 11.7))
    tr.cut(132, A, ST(1.45, 1.05, 17.8), ST(0, 1.2, 18.15), 'E3 she runs', ('her',))
    tr.move(132, 144, eye=ST(1.45, 1.05, 13.0), look=ST(0, 1.2, 13.35))
    tr.cut(145, B, ST(1.35, 1.0, -3.25), ST(0, 1.15, -3.75), 'E3 the actor runs', ('actor',))
    tr.move(145, 157, eye=ST(1.35, 1.0, 1.55), look=ST(0, 1.15, 1.05))
    tr.cut(158, A, ST(0.9, 0.55, 13.4), ST(-0.35, 1.2, 16.4), 'E3 she comes at the lens', ('her',))
    tr.move(159, 168, eye=ST(0.9, 0.55, 11.8), look=ST(-0.35, 1.3, 14.8))
    # E4: low and wide from the side: both run in (169-174), the coil, the burst E4_DASH-E4_STOP toward the point where the blades will meet
    tr.cut(169, B, ST(5.7, 0.7, 5.5), ST(0, 1.2, 5.5), 'E4 both run in, the coil, the burst', ('her', 'actor'), full=True)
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
    tr.home(*CRANE, 'ST2', back=True, via=(ST2(-0.25, 2.8, 0.3), ST2(0, 1.6, 5.2), 0.5))
    TRACKS['ending'] = tr
    STAGED['ending'] = [(0, 'ST', 4.7, 'crouched'), (19, 'ST', 2.9, 'the low cut'), (32, 'ST', 4.1, 'back'), (54, 'ST', 3.5, 'the lunge'),
                        (90, 'ST', 7.2, 'shoved back'), (174, 'ST', 11.0, 'out of reach'), (E4_STOP, 'ST', EX_F, 'the burst'),
                        (334, 'ST', 10.5, 'landed'), (378, 'ST2', LAND_F, 'in the reeds'), (1154, 'ST2', END_NEAR, 'the greeting')]
    fx = Post(s)
    she = lambda key, r, u, f, what: mv.add(key, [f'execute {at_pt(("ST", float(r), float(u), float(f)))} run tp @s ~ ~ ~'], what)     # noqa: E731
    # ---- E1: the two stand on the ending's own stage; the picture is tilted and comes level 15-28. The low
    # cut 12-22: a magenta crescent through the whole picture, the actor under it; she springs back; the slow beat 28-48 has the hum of
    # the blade only, its point glowing
    lie = mv.add('lie', [cand(floor_pt(d), TP) for d in (4.7, 4.0, 3.2)], 'E1 her place at tick 0: crouched at f 4.7')
    # After `last` its picture is cut straight to this one: the same two in the same places, the cameras stand (SEAM_FP), the moon hangs in the direction it had there. The
    # damage number of the kill stays out of the picture. The first look goes away from the slabs: the moon stands in it for that time and is back between them when the lens
    # whips round (22)
    s.at(0, 'kill @e[type=minecraft:text_display,tag=dmgText]', gate(f'if score {SEAM_FP} {OBJ} matches 0', K.ovl(*SEAM_CUT)), *moon_view(tr, 0, *E1_MOON)).at(22, MOON_HOME)
    fx.look(0, E1_AIR)
    fx.tilt(0, E1_TILT, 30)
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
    # ---- E3: the actor alone in the picture: over the hand (its steps 100 / 108), the slide (dirt every 3 t). She is set far ahead of him the
    # while, out of the picture; from 122 on the two run at each other. The lane of `last` closes again: this picture does not show it, the next ones do
    s.at(94, 'function rlk:field/reeds/grow', *roots(True, ROOTS_END))
    s.st(97, ST(0, 0, -1.4), snd('grass_step')).st(108, ST(0, 0, -4.9), snd('land_grass'))
    for t in range(108, 121, 3):
        f = -4.9 - 1.1 * (t - 108) / 12
        s.st(t, ST(0, 0.05, f), K.p('dust_ring', r=6)).st(t, ST(0, 0, f), snd('grass_step'))
    s.at(110, STOP, she('ahead', 0, 0, 23, 'E3 off screen: her start, far ahead of the actor'), FACE_ACTOR, RIG_NOW)
    s.at(122, mv.add('charge', [cand(floor_pt(d), glide(24)) for d in (13.4, 14.4)], 'E3 she runs at the actor'), snd('leap'))
    s.at(150, STOP, she('again', 0, 0, 20.6, 'E3 off screen: back for the second stretch'), RIG_NOW,
         mv.add('close', [cand(floor_pt(d), glide(24)) for d in (11.0, 10.0)], 'E3 / E4 she runs in to f 11'))
    # a foot comes down every two ticks, his and hers in turn (clips.mjs sprint, scarlet_cine.mjs RUN): the step, the dust it leaves
    for t in range(122, E4_COIL, 2):
        mine = [f + RUN_V * (t - a) for a, b, f in ACTOR_RUNS if a <= t < b]
        f = her_of('ending')(t)[3] if t % 4 == 2 else mine[0] if mine else None
        if f is not None:
            s.st(t, ST(0, 0.05, f), K.p('dust_ring', r=6)).st(t, ST(0, 0, f), snd('grass_step'))
    # ---- E4: both run in; the standoff is the coil 174-180 (the blade's hum), the burst E4_DASH-E4_STOP: her glide of 6 t (1.04 b/t), the
    # launch (the leap's burst, a sweep, a dust ring where each stood), her afterimages on the way, the dust of the hard stop
    assert e('run') == 150 and e('clash') == 190 and E4_COIL < E4_DASH < E4_STOP < e('clash') and E4_STOP - E4_DASH <= 8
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
    s.at(1072, RIG_NOW)                                     # (after the turn too: else her model stands at 910's place for the first tick of the shot)
    s.at(e('walk'), FACE_ACTOR2, mv.add('walk', [cand(floor_pt(d, frame='ST2'), glide(e('stop') - e('walk'))) for d in (END_NEAR, 5.5)],
                                        f'E16 the walk-in to {END_NEAR} b (0.075 b/t)'))
    for t in range(e('walk'), e('stop'), 12):
        s.at(t, snd('grass_step'))
    s.me(e('pull', 10), K.p('petals_wind'))
    talk_looks(fx)
    # ---- the tail (scarlet/: the reward coda is cut): the rig and the actor hold their H pose (a clip past its length shows its last frame). A gust;
    # the lens goes back over the actor's head, she turns to light and comes apart, and the wind carries the petals that are left of her off to the
    # moon. When the player can move the field is empty and the last petals go out; the music plays to its end (the framework stops what it knows of).
    # The reeds mown for the scene stay down, also at a cancel (the end of the fight cancels every scene, two ticks after the player is let go): they grow again
    # by themselves, a tuft here and there (field/reeds/heal), and all stand when a fight starts (core/deco)
    c0, c1 = CRANE
    s.at(SWORD_BACK, 'execute as @e[type=minecraft:item_display,tag=rlk_cine_weapon] run data merge entity @s {view_range:2f}')
    s.me(c0 - 10, K.p('petals_wind')).st(c0 - 10, ST2(0, 1.5, 2.5), raw('entity.breeze.wind_burst', 0.4, 0.6))
    s.me(c0 + 4, K.p('petals_gone'), y=0).st(c0 + 5, ST2(0, 1.5, 2.5), raw('block.cherry_leaves.break', 0.7, 0.8))
    for t, form in zip(GONE, ('fade1', 'fade2', 'fade3', 'gone')):
        s.at(t, api.rig(f'look/form/{form}'))
    s.st(GONE[0], ST2(0, 1.5, 2.5), raw('block.amethyst_block.resonate', 0.5, 0.7)).st(GONE[-1], ST2(0, 1.5, 2.5), raw('block.cherry_leaves.fall', 0.6, 0.8))
    s.st(c1 - 13, ST2(0, 1.6, 1.5), f'execute rotated ~180 0 run {K.p("petals_wind")}')     # (the same way as the two before it, which blow across her)
    s.at(LOCK['ending'][1], 'scoreboard players set #mbMusPh mb 0', 'data remove storage rlk:mboss mus')
    mv.add('stage', [
        f'kill @e[type=minecraft:marker,tag={STAGE_T}]', f'kill @e[type=minecraft:marker,tag={STAGE2_T}]',
        f'summon minecraft:marker {api.xyz((END_P0[0], CY, END_P0[1]))} {{Tags:{tags(STAGE_T)}}}',
        f'execute as {STAGE} at @s run tp @s ~ ~ ~ {num(END_YAW)} 0'], 'The stage of the ending: always the same spot of the field')
    cams = mv.add('cams', [L.cam('kill'), *tr.spawn(HELP, HELP_SUMMON)], 'Its own two cameras (it did not follow `last`, whose cameras stand where it wants them)')
    mv.write(W)
    head = ('The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat '
            'tip; H at its end, held, while she goes with the petals and the lens comes home (api.END_TAIL; no coda in scarlet/).')
    fx.lay()
    write(W, 'ending', s, head, api.SEQ_LEN['ending'] + api.END_TAIL['len'], track=tr,
          start_head=[mv.ref('stage'), *roots(True, ROOTS_END), STOP, lie, FACE_ACTOR, RIG_NOW, *FIGHT_CLEAN,
                      sset(SEAM_FP, 1), *[f'execute unless entity {L.cam_sel(c)} run {sset(SEAM_FP, 0)}' for c in (A, B)],
                      f'execute if score {SEAM_FP} {OBJ} matches 0 run {cams}', *actor_spawn('ending'), api.play('ending')],
          cancel=[KILL_PROPS, KILL_LOOSE[0]],
          # (from the cut at 378 the actor stands on ST2; its sword is gone from 578 on, until it is on its back again)
          actor=lambda t: actor_spawn('ending', at=STAGE2 if t > 378 else STAGE) + (list(SWORD_GONE) if 578 < t < SWORD_BACK else []),
          # (she before him in the reeds under the moon; the framework's clock of her death goes with the scene's)
          # (her light has gone out by then: nothing of her stands there; the red field at once, not the talk's air that clears up to it; the ending's music)
          land=[mk2, api.rig('look/blade/off'), f'execute {floor_pt(END_NEAR, frame="ST2")} run {TP}', FACE_ACTOR2, f'scoreboard players operation #mbT mb = #sq {OBJ}', api.music_to(3)],
          land_fx=lambda t: [c.replace('rlk:talk_out', 'rlk:air_red') for c in fx.stack.standing(t, PL)], land_end=[api.rig('look/form/gone')])


# ---- services -----------------------------------------------------------------------------------------------------------------
def _events(name):
    """The clip events of a sequence on its own clock (intro: intro_end's shifted by api.INTRO_END_T, prefixed end_)."""
    out = dict(api.CLIPS[api.SEQ_CLIPS[name][0]][2])
    if name == 'intro':
        out.update({f'end_{k}': api.INTRO_END_T + v for k, v in api.CLIPS['intro_end'][2].items()})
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
          'lead_re': build_lead_re, 'last': build_last, 'ending': build_ending}
SERVICES = [api.Service(n, api.SEQ_CLIPS[n], _with_lib(_BUILD[n]), _events(n), dict(api.SEQ_ARGS.get(n, {}))) for n in api.SEQS]
assert [s.name for s in SERVICES] == list(api.SEQS)
