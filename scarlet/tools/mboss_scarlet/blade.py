"""The blade track of 홍련's fight clips and everything drawn from it (round V lane VB: the track, the wind-ups, the cue's place;
round W lane WB: the TRAIL - w_brief.md §2 WB).

tools/build_scarlet_rig.mjs writes tools/scarlet_blade_track.json: per fight / gauntlet clip tick the blade's base and tip
(and her chest, head, hat crown) in her own frame, [left, up, forward] blocks from her feet, whether the sword shows, and f0
(the tick the sword's first key ends at: before it the rig blends in from the pose before the clip). That frame is the local
frame of a display entity standing at her feet with her yaw (+x left, +y up, +z forward), so a track point is a display
translation and `^left ^up ^forward` as it stands. A key sent on pattern tick t ends at its target tick: at the instant of
pattern tick t the client shows the blade of clip tick t and moves it to tick t + 1 during that tick.

From the track this module derives, per hit (clip, hit tick h):

  the swing    [a, b]: the ticks round h in which the tip travels >= V_SWING b / t (a = the wound pose, b = the follow-through's
               end, capped); the wind-up is `reached` at w = the first tick from which the blade stays within WIND_TOL of its
               pose at a (v_brief: w <= h - 10 for a single / first hit, <= h - 6 for a chain follow-up)
  the trail    (round W; the user, 11-12: the blade's way is NOT to be shown ahead of the cut - mark the way it has come) the
               band on the blade, the pieces it leaves on what it sweeps, the ribbon behind her where her body carries it, the
               wave of a line struck beyond its reach: see the section below. Round V's drawn path, its running head, the
               target lines, the tall mark and the standing lines are gone: nothing shows where the blade is going to go.

Everything is literal commands on pattern ticks (the pattern clock #pt hr): nothing here runs on the game clock, so a clock that
is slowed or frozen (lane VP's beat) keeps the trail in step with the blade.
"""
import json
import math
from pathlib import Path

from . import api

TRACK_FILE = Path(__file__).resolve().parents[1] / 'scarlet_blade_track.json'
_TRACK = {}

# --- the rules (v_brief §3 VB 1; w_brief §2 WB; tests/test_blade.py reads them) -----------------------------------------------
V_SWING = 0.30            # b / t of the tip: a swing tick
V_CUT = 1.2               # b / t of the tip: a cut (its follow-through is slower): the swing does not end while the blade is this fast
SWING_BACK, SWING_ON = 7, 3   # at most this many ticks of swing before / after the hit tick
WIND_TOL = 0.42           # b: the blade's base and tip stay this near their pose at the swing's start = the wind-up is held
LEAD_FIRST, LEAD_CHAIN = 10, 6      # the wind-up is reached this long before a single or first / a chain hit
ARC_TAN = 0.46            # the sector sprite: its edges run from the apex (a 0, b 0) to (a +-0.46, b 1) (mboss_hr_fx_paint.SW_ARC_TAN)
ARC_INNER = 0.30          # the sprite fades out below this share of the radius
MIN_THICK = 0.12          # b: the floor for any trail card (v_brief / w_brief: nothing thinner)
KIT = api.RP_KIT          # rlk:mboss/hr_kit/


_BLADE = []


def track(clip):
    if not _TRACK:
        d = json.loads(TRACK_FILE.read_text(encoding='utf-8'))
        _TRACK.update(d['clips'])
        _BLADE[:] = d.get('blade', (0.165, 1.6))
    return _TRACK[clip]


def have_track():
    return TRACK_FILE.exists()


# --- vectors -----------------------------------------------------------------------------------------------------------------
def sub(a, b):
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def add(a, b):
    return (a[0] + b[0], a[1] + b[1], a[2] + b[2])


def mul(a, k):
    return (a[0] * k, a[1] * k, a[2] * k)


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def norm(a):
    return math.sqrt(dot(a, a))


def unit(a):
    n = norm(a)
    return mul(a, 1 / n) if n > 1e-9 else (0.0, 0.0, 1.0)


def lerp(a, b, u):
    return (a[0] + (b[0] - a[0]) * u, a[1] + (b[1] - a[1]) * u, a[2] + (b[2] - a[2]) * u)


def angle(a, b):
    return math.degrees(math.acos(max(-1.0, min(1.0, dot(unit(a), unit(b))))))


def slerp(a, b, u):
    """unit vectors"""
    c = max(-1.0, min(1.0, dot(a, b)))
    th = math.acos(c)
    if th < 1e-4:
        return unit(lerp(a, b, u))
    if th > math.pi - 1e-3:                       # opposite: turn about any normal
        n = unit(cross(a, (0.0, 1.0, 0.0)) if abs(a[1]) < 0.9 else cross(a, (1.0, 0.0, 0.0)))
        b = unit(add(mul(a, math.cos(th)), mul(cross(n, a), math.sin(th))))
    s = math.sin(th)
    return add(mul(a, math.sin((1 - u) * th) / s), mul(b, math.sin(u * th) / s))


def quat(x, y, z):
    """The rotation whose matrix has the columns x, y, z (an orthonormal right-handed frame) as (qx, qy, qz, qw)."""
    m00, m10, m20 = x
    m01, m11, m21 = y
    m02, m12, m22 = z
    tr = m00 + m11 + m22
    if tr > 0:
        s = math.sqrt(tr + 1.0) * 2
        q = ((m21 - m12) / s, (m02 - m20) / s, (m10 - m01) / s, 0.25 * s)
    elif m00 > m11 and m00 > m22:
        s = math.sqrt(1.0 + m00 - m11 - m22) * 2
        q = (0.25 * s, (m01 + m10) / s, (m02 + m20) / s, (m21 - m12) / s)
    elif m11 > m22:
        s = math.sqrt(1.0 + m11 - m00 - m22) * 2
        q = ((m01 + m10) / s, 0.25 * s, (m12 + m21) / s, (m02 - m20) / s)
    else:
        s = math.sqrt(1.0 + m22 - m00 - m11) * 2
        q = ((m02 + m20) / s, (m12 + m21) / s, 0.25 * s, (m10 - m01) / s)
    if q[3] < 0:
        q = tuple(-v for v in q)
    return q


def frame_z(z, up=(0.0, 1.0, 0.0)):
    """A right-handed frame whose z is the unit vector z, its y as near `up` as it can be."""
    x = cross(up, z)
    if norm(x) < 1e-4:
        x = cross((0.0, 0.0, 1.0) if abs(z[2]) < 0.9 else (1.0, 0.0, 0.0), z)
    x = unit(x)
    return x, cross(z, x), z


# --- the swing -----------------------------------------------------------------------------------------------------------------
class Swing:
    """The blade round one hit of a clip (clip ticks)."""

    def __init__(self, clip, h, back=SWING_BACK, on=SWING_ON, a=None, b=None):
        tr = track(clip)
        self.clip, self.h = clip, h
        self.B = [tuple(p) for p in tr['b']]
        self.T = [tuple(p) for p in tr['t']]
        self.n = len(self.T) - 1
        sp = self.speed
        if a is None:
            a = h
            # (a hit whose own tick is already slow - the blade arrived a tick or two early: the swing is the run before it)
            while a > max(1, h - 3) and sp(a) < V_SWING:
                a -= 1
            while a > max(0, h - back) and sp(a) >= V_SWING:
                a -= 1
            a = min(a, h - 1)
        if b is None:
            b = h
            # (12-22f: past its last tick as long as the tip is still that fast: the third line of KCUT came back round her with its light cut
            # off on its fastest tick)
            while b < self.n and sp(b + 1) >= (V_SWING if b < h + on else V_CUT):
                b += 1
        self.a, self.b = a, b
        w = a
        while w > 0 and math.dist(self.T[w - 1], self.T[a]) <= WIND_TOL and math.dist(self.B[w - 1], self.B[a]) <= WIND_TOL:
            w -= 1
        self.w = w

    def speed(self, t):
        return math.dist(self.T[t], self.T[t - 1]) if 0 < t <= self.n else 0.0

    def blade(self, u):
        """(base, tip) at the float tick u, as the client's display interpolation shows it between two ticks."""
        u = max(0.0, min(float(self.n), u))
        i = min(self.n - 1, int(math.floor(u)))
        f = u - i
        if f < 1e-9:
            return self.B[i], self.T[i]
        b = lerp(self.B[i], self.B[i + 1], f)
        d0, d1 = sub(self.T[i], self.B[i]), sub(self.T[i + 1], self.B[i + 1])
        d = slerp(unit(d0), unit(d1), f)
        return b, add(b, mul(d, norm(d0) + (norm(d1) - norm(d0)) * f))


# a hit whose swing the rule of thumb misreads: a4's plunge is one whirl of the blade from the flip's first tick (the wind-up is
# the apex pose before it)
SWING_OPTS = {('a4', 'hit'): dict(back=9)}
# the hanging moons: from two ticks after each of the first two cuts on she only brings the blade up for the next one (no part of the cut)
SWING_OPTS.update({('nb', 'b1'): dict(b=22), ('nb', 'b2'): dict(b=32)})
# cuts that go straight down: from here on she only carries the blade over to the side for the next one; the upper cut: brings it up again
SWING_OPTS.update({('a3', 'h1'): dict(b=15), ('a3', 'h2'): dict(b=32), ('a3', 'h4'): dict(b=58), ('d4', 'h3'): dict(b=45), ('a2', 'hit'): dict(b=14)})


def swing_of(clip, event, **kw):
    return Swing(clip, api.ev(clip, event), **{**SWING_OPTS.get((clip, event), {}), **kw})


# --- commands ------------------------------------------------------------------------------------------------------------------
def f4(v):
    s = f'{v:.4f}'.rstrip('0').rstrip('.')
    return ('0' if s in ('-0', '') else s) + 'f'


def car(p):
    """`^left ^up ^forward` of a track point"""
    def c(v):
        s = f'{v:.3f}'.rstrip('0').rstrip('.')
        return '^' + ('' if s in ('0', '-0') else s)
    return f'{c(p[0])} {c(p[1])} {c(p[2])}'


SEL = '@e[type=minecraft:item_display,tag={}]'
AT_BODY = 'at @s'          # the body's place when the command runs


def _gate(cond, cmd):
    return f'execute {cond} {cmd[8:]}' if cmd.startswith('execute ') else f'execute {cond} run {cmd}'


class Out:
    """tick -> commands (pattern ticks); merged into a pattern builder with .into(pb)."""

    def __init__(self):
        self.t = {}

    def at(self, t, *cmds, cond=None):
        self.t.setdefault(int(t), []).extend(_gate(cond, c) if cond else c for c in cmds if c)

    def into(self, pb, cond=None):
        """Merge into a pattern builder (cond: an execute condition put before every line)."""
        for t in sorted(self.t):
            pb.at(t, [_gate(cond, c) for c in self.t[t]] if cond else self.t[t])
        return self


# =================================================================================================================================
# Round W (lane WB; w_brief.md §2 WB; the user, 11-12: 「보스의 검로가 보이는건 미리 경로를 보여주라는게 아니라 공격이 좀 더 잘
# 보이도록 이미 지나온 경로를 표시하라는 거야」): the TRAIL. Nothing is drawn where the blade is going to go (round V's drawn path, its
# running head, the target lines, the tall mark and the standing lines are gone); the blade leaves a bright ribbon on what it has
# swept. Everything is generated from the blade the rig SHOWS on the pattern clock (Shown: the sword part's transform per clip
# tick as the client gets it - the track's sp / sq - played at the pattern ticks the pattern plays its clips, the blend-in before
# a clip's f0 from the pose shown before):
#
#   the band     one card on the blade (a lance from the guard to the tip, W_BAND wide) with the sword part's own translation and
#                rotation (+ the constant turn of the lance onto the blade's axis): at pattern tick k it is sent the sword's
#                transform of tick k + 1 with one tick of interpolation, as the rig's own keys are, so it moves exactly as the
#                blade does. From the first known pose to the end of the last follow-through: the trail's head. In a cut it is
#                light in the cut's colour (sw_band_<c>), between two cuts a faint glow (sw_band): the steel shows.
#   the pieces   per pattern tick t the surface the blade sweeps t -> t + 1 (the client's own interpolation of the sword part),
#                in planar pieces of <= ARC_STEP deg of blade turn: a sector (sw_fan) where it turns about a point of its own
#                line, else a strip (sw_quad) where it moves sideways. Every piece of the sweep t -> t + 1 is summoned at t - LEAD with NO
#                width on the blade's line of tick t, and at t given its full shape with one tick of interpolation: it opens with
#                the blade, from where the blade was to where it goes (LAG = 0). It rides her model to the last sweep of its cut
#                (carried) and is then left in the world where it is; a dash leaves it behind her at once.
#                12-22f: a CUT's pieces (inside a hit's swing [a, b]) are a sheet of light that changes its frame every tick
#                (FRAMES: broad and white-hot, then thinner from the inside out, then gone); a slow tick of the swing starts at a
#                later frame (V_FRAME), so that the whole cut is one crescent that tapers to both ends. Where the blade is only
#                raised, lowered or carried round, its tip leaves nothing but a thin faint line for LINE_LIFE t (sw_tip / sw_tipq),
#                and nothing at all below V_LINE: a wind-up must not look like a cut.
#   the ribbon   where her BODY carries the blade (a dash, a lunge, a dive, a gauntlet approach, a leap into a cut): a band in the
#                world from where her sword hand was when the move began, grown each tick to the hand's place one tick back
#                (core/sw/rib): it stays one step behind her model at any clock speed.
#   the wave     a dash-through's line and kcut's three crossing lines strike beyond her blade's reach: ON the hit tick (never
#                before) the struck line flashes for WAVE_LIFE t.
#
# The band and the pieces carry rlk_mb_part: lane VP's beat (player/def/beat/**: its held ticks, the slow motion's stretched
# interpolation, the rocked-back tilt) treats them as it treats her rig's parts. The core's fight hook rides TR_RIDE cards to her
# model after rig/tick (RIDE_CMD: at the rig's root part). Every command is a literal line on a pattern tick: a held or slowed
# pattern clock holds the trail with the blade.
FRAMES = 8                    # a cut's piece: a frame a tick (mboss_hr_fx_paint.SW_N), gone after the last
V_FRAME = ((0.8, 0), (0.5, 1), (0.0, 2))   # b / t of the tip -> the frame the pieces of that tick start with
FILL_FRAMES = 4               # in these first frames a piece has its fill, and a fill of its own for the first half of a tick's way (half)
LINE_LIFE, LINE_FRAMES = 6, 3       # t; frames: the line of a blade that is only being moved
LINGER = {5: 2, 6: 3, 7: 4}   # in the patterns of phase 2 alone the threads a cut falls apart into hang in the air: frame -> the ticks it stays (else 1)
LINGER_KEYS = ('mx', 'nb', 'q', 'a8', 'a13')
TAKEN = {'tri': 1, 'rings': 3}      # so many ticks after the hit a cut's pieces are gone: a disc of its own (moon.py) carries the light on, and the
#                               threads of one turn do not lie over the next one
SOMERSAULT = {'a4': (19, 20)}       # what the blade leaves before the first tick is gone on the second one: she lands with the light of the last cut alone
CUTS_ONLY = ('nb', 'a1', 'a2', 'a3', 'a3s', 'a4', 'd4')     # only the cuts leave light: no threads where the blade is brought up between them
DARK = {'a10': (19, 20)}                    # the pattern ticks whose sweeps leave no light: the golden plunge has that of the blow alone (what her blade leaves on the way down would hang behind the HP bar)
RIM2 = {('a3', 0): 0.35, ('a3s', 0): 0.35}      # b: a second rim runs so far inside the first one (the opening cut the two chains share: nothing tells them apart)
RIM2_LIFT = 0.03          # b: ... and lies so far over it
V_LINE = 0.45                 # b / t: a blade moved slower than this leaves no line
RIDE_T = 2                    # t: a piece rides her model from its summon to its opening tick at least (then it stays where it was swept)
#                               12-22f: the pieces of ONE cut ride it together to the cut's last sweep (carried): in a chain she still steps
#                               0.3 b and turns 10 deg a tick while she cuts, and pieces left behind one by one stood apart by as much. Only a
#                               fast move of her body (FAST) leaves them where they were swept, along her way.
FAST = {'lunge', 'dash', 'streak', 'ghost lunge', 'dive', 'plunge', 'blink'}      # the kinds of a pattern's body moves (pb.motions) at 1.5 b a tick or more
DASH = FAST - {'dive'}        # 12-22f: ... and of these the ones of two or three ticks, 3 b and more a tick: what she sweeps on the way goes along to
#                               where she arrives, one crescent with the rest of the cut (left on the way it stood alone in the air between the
#                               launch and her: MX). A dive winds its light down her way; a plunge (a short one, a step of a dive's light would be a
#                               patch by itself) takes the whole cut along from its first sweep.
LEAD = 2                      # t: a piece is made this long before it opens (12-22f; 1 before): a client that reads two server ticks in one of its own
#                               draws a card it did not know yet at its full size at once, and the piece stood in the blade's way before the blade
#                               came. A piece it knows opens with the blade. (Never before she is seen: the first of a run is made a tick early.)
LAG = 0                       # t: the sweep t -> t + 1 opens on tick t, in step with the blade: the trail hangs on it. (Until 12-22e it
#                               opened one tick later, so that no corner of a planar piece could run ahead of the client's curved
#                               interpolation: at 60-90 deg a tick the trail and the blade then showed as two separate things.)
W_BAND = 0.44                 # b: the light on the blade (soft: RIB_CORE of it is at least half as bright as its middle)
RIB_CORE = 0.36               # the bright share of a band's / ribbon's / struck line's width and of a rim wall's height
RIBBON = 0.30                 # the bright rim of a cut's piece: this share of its length from the blade's base
WALL = 0.5                    # b: the rim wall of a cut's piece (the trail seen edge-on; soft: RIB_CORE of it is bright)
RIB_W = 0.46                  # b: a body ribbon's width
RIB_LIFE = 6                  # t: a ribbon is gone this long after its last growth
WAVE_W, WAVE_LIFE = 0.46, 4
ARC_STEP, LINE_ARC = 10.0, 24.0     # deg of blade turn per planar piece (its chord lies within 1 % of the radius inside the tip's way) / per line
MAX_PIECES = 14               # pieces of one tick at most (a tick turns the blade 120 deg at most: the rig's gate)
TIP_STEP, LINE_STEP = 0.8, 1.2      # b of tip travel per planar piece / per line
MIN_TURN = 3.0                # deg: under it the blade did not turn (a strip, or nothing)
STRIP_TURN = 7.5              # deg: a strip is straight: a wider turn that cannot be laid as a wedge is halved, or its inner corner would show
#                               ahead of the blade
WEDGE_R = 2.66                # b: a wedge reaches at most this far from the point the blade turned about: its light (the sprite from
#                               b 0.46 out) then lies on the blade (1.435 b from guard to tip); a wider turn is laid as strips
STRIP_LN = 2.1                # b: a strip's length: its light is as deep as a wedge's of an outstretched arm (1.1 b in from the tip)
FAN_CHORD = 1.0               # the wedge sprite's corners lie at b = this (its rim and the rim wall are the chord between them)
# how far from her chest the light of a cut runs (b), per pattern or per hit (key, api.HITS index): beyond the way of the tip, up to about
# where the hit itself ends (its range at most). None / not here: it ends at the tip. The blade's front edge stays the light's front edge.
RADIUS = {
    # the chains of the start
    'a1': 3.7, 'a2': 3.5, 'a3': 3.7, ('a4', 0): 3.1, ('a4', 1): 3.1,
    ('d4', 0): 3.0, ('d4', 1): 3.7, ('d4', 2): 3.7, ('d4', 3): 3.5,
    # the golden burst and the golden plunge (its light is one tick of 62 deg: grown beyond the tip and back in so short a turn it would have corners)
    'a9': 4.0, 'a10': None,
    # the golden dashes
    'hcut': 4.1, 'kcut': 3.2,
    # the turning rings, the three crescents, the violet cross, the hanging moons
    'rings': 2.95, 'tri': 4.0, ('tri', 0): None, ('mx', 1): 3.3,
    # the double slash, the grab, the two great sequences
    'a3s': 3.7, 'q': 3.2, ('q', 0): None, 'a8': 3.3, 'a13': 3.3,
    # the great attack
    'ult': 3.2,
}
REACH_FROM = (0.0, 1.15, 0.0)
REACH_IN, REACH_OUT = (70.0, 0.32), (55.0, 0.24)       # deg of the cut's turn (its share of the turn at most) over which the light grows
#                               out of the tip's way and comes back to it: a crescent pointed at both ends
# A cut straight down or across at eye height lies in a plane that holds the lens: flat in it, its light would be seen along its edge, a straight
# bar. In these patterns the light beyond the tip leans out of that plane, and its inner end to the other side: the rim is a bow, its face is
# seen. At both ends of the cut it lies in the plane (reaches), and near the tip the light goes through the blade all the way.
BOW_KEYS = ('a1', 'a2', 'a3', 'a3s', 'a4', 'd4')
BOW = 30.0                    # deg: the lean of a cut that is seen along its edge ...
BOW_FACE = (0.22, 0.62)       # ... and none for one whose face is this far open to the lens (1: seen square on)
BOW_IN = 0.5                  # how far the inner end goes the other way (1: the light goes exactly through the tip)
BOW_RING = 0.35               # a level cut all the way round her leans so much less: it would stand as a dome over her
BOW_ENDS = (110.0, 0.5)       # a light that leans grows and goes back over more of its turn than REACH_IN, REACH_OUT: a crescent
BOW_CHOP = {('a4', 0): (50.0, 0.2)}      # ... but goes back late where a long turn ends in the chop that hits: the chop is a crescent of its own
BOW_UP = {('a1', 0): 26.0, ('d4', 3): 20.0}      # deg: a level cut at knee height leans up: flat it would run under the tops of the reeds (glow.LIGHT_H)
LENS = (0.0, 2.8, 6.5)        # where the lens stands as a rule (her frame): behind the back of the one she fights
TR, TR_RIDE, TR_BAND, TR_GROW, TR_TGT, TR_NEW = 'rlk_hr_tr', 'rlk_hr_trr', 'rlk_hr_trb', 'rlk_hr_trg', 'rlk_hr_trt', 'rlk_hr_trn'
TR_SEAT = 'rlk_hr_tro'        # a riding card on the tick of its summon (core/sw/seat)
SEAT_FP = '#sw_o'             # 1: this tick summoned riding cards
TR_FAM = {'fan': 'rlk_hr_trf', 'quad': 'rlk_hr_trq', 'rib': 'rlk_hr_tri'}      # the model family of a cut's card (core/pp fades by it)
TR_LINE, TR_LFAM = 'rlk_hr_trl', {'fan': 'rlk_hr_trlf', 'quad': 'rlk_hr_trlq'}      # the lines of a moved blade
TR_SIDE = {s: f'rlk_hr_trs{s}' for s in api.TRAIL_SIDES}      # which side of a cut's piece looks up (side_of)
GROW_FROM = 0.26              # the share of the blade that is lit before the band of a `grow` (Shown.grow) creeps on (the hilt and a hand's breadth of steel)
TR_LOOK = 'rlk_hr_trk'        # + family, side, h: the pieces of one tick that change their picture together (look_tag)
BEAT_TAG = 'rlk_mb_part'      # lane VP's beat passes take displays with this tag (the rig's parts carry it)
TR_SEL = SEL.format(TR)
# colours: every cut of hers is filled with magenta, its rim is white for a parryable hit and has its flash's colour for an unparriable one
# (the blue one's light is blue altogether). The ints name the kind and tint the neutral cards (the faint band, the lines); the cards of a
# cut are painted per kind (LETTER: mboss_hr_fx_paint.SW_COLS)
COL = {'P': 0xFFC4F2, 'yellow': 0xFFE14A, 'purple': 0xD68BFF, 'blue': 0x5AA8FF}
LETTER = {COL['P']: 'p', COL['yellow']: 'y', COL['purple']: 'v', COL['blue']: 'b'}
WHITE = 0xFFFDFC              # white to the eye: the tint by which the item shader knows a card of light (build_mboss_hr_fx.CARD)
R_LANCE = (-math.sqrt(0.5), 0.0, 0.0, math.sqrt(0.5))   # turns a lance card's +z onto the sword part's +y (the blade's axis)


def blade_span():
    """(bladeLo, tip): the blade along the sword part's local +y (the track's top-level `blade`)."""
    track('a1')
    return tuple(_BLADE)


def frame0(v):
    """The frame the pieces of a cut's tick start with: the faster the tip (v b / t), the broader."""
    return next(f for lo, f in V_FRAME if v >= lo)


def pictures(key, f0):
    """The frames a piece of a cut of the pattern key shows, tick by tick, from its first one (frame0) to its last."""
    return [f for f in range(f0, FRAMES) for _ in range(LINGER.get(f, 1) if key in LINGER_KEYS else 1)]


def kind_of(fam, col, fr, cut=True, side='u', half=False):
    """The kit kind of a piece (fam 'fan' | 'quad', side: side_of) of the colour int col, frame fr: of a cut, or the line of a moved blade.
    half: it lies in the first half of its tick's way, half a tick older than the rest (the fill dies in steps half as high)."""
    if cut and half and fam == 'fan' and fr < FILL_FRAMES:
        fam = 'fanh'
    return f'sw_{fam}{side}_{LETTER[col]}{fr}' if cut else f'sw_{"tip" if fam == "fan" else "tipq"}_{fr}'


def look_tag(pc):
    return f'{TR_LOOK}{pc["kind"][0]}{pc["side"]}{"h" if pc["kind"] == "fan" and pc["half"] else ""}'


def looks_of(pcs):
    """{look_tag: a piece of that look} of the pieces of one tick of a cut"""
    out = {}
    for pc in pcs:
        out.setdefault(look_tag(pc), pc)
    return dict(sorted(out.items()))


# --- quaternions (x, y, z, w) ----------------------------------------------------------------------------------------------------
def qmul(a, b):
    ax, ay, az, aw = a
    bx, by, bz, bw = b
    return (aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx,
            aw * bz + ax * by - ay * bx + az * bw, aw * bw - ax * bx - ay * by - az * bz)


def qrot(q, v):
    x, y, z, w = q
    u = (x, y, z)
    c1 = cross(u, v)
    c2 = cross(u, c1)
    return tuple(v[i] + 2 * (w * c1[i] + c2[i]) for i in range(3))


def qslerp(a, b, u):
    """JOML's Quaternionf.slerp (the client's display interpolation): the shorter way."""
    d = sum(x * y for x, y in zip(a, b))
    if d < 0:
        b, d = tuple(-x for x in b), -d
    if d > 0.9995:
        r = tuple(x + (y - x) * u for x, y in zip(a, b))
    else:
        th = math.acos(min(1.0, d))
        s = math.sin(th)
        r = tuple((math.sin((1 - u) * th) * x + math.sin(u * th) * y) / s for x, y in zip(a, b))
    n = math.sqrt(sum(x * x for x in r))
    return tuple(x / n for x in r)


# --- what the rig shows ----------------------------------------------------------------------------------------------------------
class Shown:
    """The sword her rig shows on a pattern's clock. st[t] = (translation, rotation) of the sword part at the instant of pattern tick
    t (the client moves it to st[t + 1] during that tick), None while the sword is not shown or its place is not known.
    segs = [(pattern tick, clip)] (api.play at that tick: its clip tick 0 is that pattern tick); a clip's ticks before its f0 (the
    sword's first key) are the rig's blend from the transform shown before - known when that is, else None (a pattern's first
    clip: the stance she comes from is not known at build time, nor whether she comes from the glide: until `gl`, 12-22f). hidden = pattern ticks of state/hidden (until the next clip);
    last = the last pattern tick wanted. A pair (from, to) in hidden: hidden from .. to - 1, shown again in the same clip."""

    def __init__(self, segs, hidden=(), last=None):
        self.st, self.clip = {}, {}
        self.lo, self.hi = blade_span()
        gone, hidden = [h for h in hidden if isinstance(h, tuple)], [h for h in hidden if not isinstance(h, tuple)]
        prev = None
        self.grow = None                                     # (from, to): the band creeps along the blade from the tick `from` on, whole at `to`
        segs = sorted(segs)
        for i, (t0, clip) in enumerate(segs):
            tr = track(clip)
            n, f0 = len(tr['sp']) - 1, int(tr.get('f0', 0))
            if prev is None:                                  # (she may come from the glide: its way in ends at `gl`)
                f0 = max(f0, int(tr.get('gl', 0)))
            t1 = segs[i + 1][0] if i + 1 < len(segs) else (t0 + n if last is None else last)
            hid = min((h for h in hidden if t0 <= h and (h < t1 or i + 1 == len(segs))), default=None)
            start = prev
            for t in range(t0, t1 + 1):
                ct = min(n, t - t0)
                if hid is not None and t >= hid or any(a <= t < b for a, b in gone):
                    s = None
                elif ct >= f0:
                    s = (tuple(tr['sp'][ct]), tuple(tr['sq'][ct])) if tr['on'][ct] else None
                elif start is not None and tr['on'][min(f0, n)]:
                    u = ct / f0
                    s = (lerp(start[0], tr['sp'][f0], u), qslerp(start[1], tuple(tr['sq'][f0]), u))
                else:
                    s = None
                self.st[t] = s
                self.clip[t] = (clip, ct)
            prev = self.st[t1]

    def known(self, t):
        return self.st.get(t) is not None

    def at(self, u):
        """(translation, rotation) at the float pattern tick u (the client's interpolation between two ticks)"""
        i = int(math.floor(u))
        f = u - i
        a = self.st.get(i)
        if f < 1e-9:
            return a
        b = self.st.get(i + 1)
        if a is None or b is None:
            return None
        return lerp(a[0], b[0], f), qslerp(a[1], b[1], f)

    def blade(self, u):
        """(base, tip) in her frame at the float pattern tick u, or None"""
        s = self.at(u)
        if s is None:
            return None
        p, q = s
        return add(p, qrot(q, (0.0, self.lo, 0.0))), add(p, qrot(q, (0.0, self.hi, 0.0)))


# --- how far the light runs beyond the blade -------------------------------------------------------------------------------------
_BOWS = {}


def bow_of(key, idx, sw):
    """(deg, side) of the cut idx (api.HITS) of the pattern key, its Swing sw: the light beyond the tip leans deg toward `side`, a normal of the
    cut's plane (BOW); None: it lies in the plane."""
    if key not in BOW_KEYS or not RADIUS.get((key, idx), RADIUS.get(key)):
        return None
    if (key, idx) in BOW_UP:
        return BOW_UP[key, idx], (0.0, 1.0, 0.0)
    if (key, idx) not in _BOWS:
        rows = [sw.blade(sw.a + i / 4) for i in range(4 * (sw.b - sw.a) + 1)]
        way = [unit(sub(t, b)) for b, t in rows]
        n = (0.0, 0.0, 0.0)
        for x, y in zip(way, way[1:]):
            n = add(n, cross(x, y))
        n = unit(n)
        cum = [0.0]
        for x, y in zip(way, way[1:]):
            cum.append(cum[-1] + angle(x, y))
        mid = rows[next(i for i, c in enumerate(cum) if c >= cum[-1] / 2)]
        face = abs(dot(n, unit(sub(LENS, lerp(*mid, 0.7)))))
        deg = BOW * max(0.0, min(1.0, (BOW_FACE[1] - face) / (BOW_FACE[1] - BOW_FACE[0]))) * (BOW_RING if cum[-1] > 300 and abs(n[1]) > 0.7 else 1.0)

        def seen(side):                                       # the light's share of the picture, leaning to this side; as good as even: away from her
            pic, out = 0.0, []
            for (b, t), c in zip(rows, cum):
                k = math.sin(math.pi * c / max(1e-6, cum[-1]))
                e = beyond((b, t), 1.4 * k, (deg, side))
                out.append((_on_lens(add(b, mul(side, -BOW_IN * k * math.tan(math.radians(deg))))), _on_lens(e)))
            for (a, b), (c, d) in zip(out, out[1:]):
                pic += abs((d[0] - a[0]) * (c[1] - b[1]) - (d[1] - a[1]) * (c[0] - b[0])) / 2
            return pic + 0.02 * dot(side, sub(mid[1], REACH_FROM))
        _BOWS[key, idx] = (deg, max((n, mul(n, -1)), key=seen)) if deg > 1 else None
    return _BOWS[key, idx]


def _on_lens(p):
    """the point p of her frame in the picture of LENS, which looks at her chest"""
    f = unit(sub(REACH_FROM, LENS))
    r = unit(cross(f, (0.0, 1.0, 0.0)))
    v = sub(p, LENS)
    return dot(v, r) / dot(v, f), dot(v, cross(r, f)) / dot(v, f)


class Reach:
    """How far (b) beyond the blade's tip the light of the cuts of rows [(ticks, turn so far, reach, bow, BOW_CHOP)] ends at the float pattern tick
    u: at(u); bow(u) = which way it leans there (bow_of). less: so much shorter (a light inside the first)."""

    def __init__(self, rows, less=0.0):
        self.rows, self.less = rows, less

    def at(self, u):
        best = (0.0, None)
        for us, cum, full, bow, back in self.rows:
            if us[0] <= u <= us[-1]:
                i = min(len(us) - 2, max(0, next((j for j, x in enumerate(us) if x > u), len(us)) - 1))
                f = (u - us[i]) / (us[i + 1] - us[i])
                c, tot = cum[i] + (cum[i + 1] - cum[i]) * f, max(1e-6, cum[-1])
                p, q = (BOW_ENDS, back or BOW_ENDS) if bow else (REACH_IN, REACH_OUT)
                r = full * _ease(c / min(p[0], p[1] * tot)) * _ease((tot - c) / min(q[0], q[1] * tot))
                best = max(best, (r, bow), key=lambda x: x[0])
        return max(0.0, best[0] - self.less), best[1]

    def __call__(self, u):
        return self.at(u)[0]

    def bow(self, u):
        return self.at(u)[1]


def _ease(v):
    v = max(0.0, min(1.0, v))
    return v * v * (3 - 2 * v)


def reaches(key, hits, sh):
    """reach_at(u): how far (b) beyond the blade's tip, along the blade, the light of the cuts `hits` (colours()) ends at the float pattern tick
    u of the shown sword sh. In the middle of a cut it ends RADIUS from her chest; toward the cut's two ends it comes back to the tip."""
    rows = []
    for h in hits:
        a, b = h[5] + h[1].a, h[5] + h[1].b
        rad = RADIUS.get((key, h[4]), RADIUS.get(key))
        us = [a + i / 4 for i in range(4 * (b - a) + 1)]
        bl = [sh.blade(u) for u in us]
        if rad is None or any(x is None for x in bl):
            us, bl = zip(*[(u, x) for u, x in zip(us, bl) if x]) if rad is not None and any(bl) else ((), ())
        full = max(0.0, rad - max(math.dist(x[1], REACH_FROM) for x in bl)) if len(bl) > 1 else 0.0
        if full:
            cum = [0.0]
            for x, y in zip(bl, bl[1:]):
                cum.append(cum[-1] + angle(sub(x[1], x[0]), sub(y[1], y[0])))
            rows.append((us, cum, full, bow_of(key, h[4], h[1]), BOW_CHOP.get((key, h[4]))))
    return Reach(rows)


def beyond(bl, r, bow=None):
    """the end of the light on the blade bl = (base, tip), r beyond its tip; bow (bow_of): it leans out of the cut's plane"""
    if not r:
        return bl[1]
    way = unit(sub(bl[1], bl[0]))
    if bow:
        deg, side = bow
        side = unit(sub(side, mul(way, dot(side, way))))
        way = add(mul(way, math.cos(math.radians(deg))), mul(side, math.sin(math.radians(deg))))
    return add(bl[1], mul(way, r))


# --- the pieces: the surface the blade sweeps in one tick ------------------------------------------------------------------------
def splits(sh, t, arc=ARC_STEP, step=TIP_STEP):
    """Float ticks t .. t + 1 with <= arc deg of blade turn and <= step b of tip travel between two of them."""
    p0, p1 = sh.blade(t), sh.blade(t + 1)
    d0, d1 = sub(p0[1], p0[0]), sub(p1[1], p1[0])
    n = max(1, math.ceil(angle(d0, d1) / arc - 1e-6), math.ceil(math.dist(p0[1], p1[1]) / step - 1e-6))
    # (the client's slerp may bend the way: check the halves)
    while n < MAX_PIECES:
        us = [t + k / n for k in range(n + 1)]
        bl = [sh.blade(u) for u in us]
        if all(angle(sub(a[1], a[0]), sub(b[1], b[0])) <= arc + 1e-6 and math.dist(a[1], b[1]) <= step + 1e-6
               for a, b in zip(bl, bl[1:])):
            return us
        n += 1
    return [t + k / n for k in range(n + 1)]


def _plane(o, xv, zv, wall):
    """The transformation (translation, left rotation, scale, right rotation) that lays a card exactly on a parallelogram: its local
    x = 1 on o + xv, its local z = 1 on o + zv, its thickness along their normal. Any such map is a turn, a stretch along two axes
    square to each other and a turn before it (its singular value decomposition); of the four ways to write it, the one with the
    smallest turns, so that the client's step from the closed card opens the shortest way. Returns (transformation, normal)."""
    d, z1 = norm(zv), unit(zv)
    n = unit(cross(zv, xv))
    x1 = cross(n, z1)
    a, b = dot(xv, x1), dot(xv, z1)                        # in the frame (x1, z1): x -> (a, b), z -> (0, d); a > 0
    e, f, g = (a + d) / 2, (a - d) / 2, b / 2
    hi, lo = math.hypot(e, g) + math.hypot(f, g), math.hypot(e, g) - math.hypot(f, g)
    a1, a2 = math.atan2(g, f), math.atan2(g, e)
    ph, th = (a2 + a1) / 2, (a2 - a1) / 2                  # = R(ph) diag(hi, lo) R(th), angles from x1 toward z1

    def wrap(v):
        return math.remainder(v, 2 * math.pi)
    k = min(range(-2, 3), key=lambda j: abs(wrap(ph - j * math.pi / 2)) + abs(wrap(th + j * math.pi / 2)))
    ph, th = wrap(ph - k * math.pi / 2), wrap(th + k * math.pi / 2)
    sx, sz = (lo, hi) if k % 2 else (hi, lo)

    def about_y(v):                                        # (a turn from x toward z is one about -y)
        return (0.0, -math.sin(v / 2), 0.0, math.cos(v / 2))
    return (o, qmul(quat(x1, n, z1), about_y(ph)), (sx, wall, sz), about_y(th)), n


def _closed(b0, t0, ln, n, wall):
    """A card before it opens: no width, on the blade b0 -> t0 of the tick's start (its far end on the tip), its thickness as near n as
    the blade allows. From there it goes the blade's own way: the client lerps its place and slerps its turn as it does the sword's."""
    z0 = unit(sub(t0, b0))
    y0 = sub(n, mul(z0, dot(n, z0)))
    if norm(y0) < 1e-3:
        y0 = cross(z0, (0.0, 1.0, 0.0) if abs(z0[1]) < 0.9 else (1.0, 0.0, 0.0))
    y0 = unit(y0)
    return sub(t0, mul(z0, ln)), quat(cross(y0, z0), y0, z0), (0.0, wall, ln), (0.0, 0.0, 0.0, 1.0)


def side_of(xv, zv):
    """(xv or -xv, the letter of api.TRAIL_SIDES): how the card on the parallelogram xv, zv has to be laid, and which of its sides then
    looks up. The client lights a card by the inverse transpose of its matrix: its x side looks along xv squared with zv, its z side
    along zv squared with xv, its face along their normal. Laid the other way round (its sprites are the same mirrored) face and x side
    look the opposite way."""
    x1 = unit(sub(xv, mul(zv, dot(xv, zv) / dot(zv, zv))))
    z1 = unit(sub(zv, mul(xv, dot(zv, xv) / dot(xv, xv))))
    ny = unit(cross(zv, xv))[1]
    if abs(ny) >= min(0.62, max(abs(x1[1]), abs(z1[1]))):       # (from .62 on the lamps light it fully)
        return (xv if ny > 0 else mul(xv, -1)), 'u'
    if abs(x1[1]) >= abs(z1[1]):
        return (xv if x1[1] > 0 else mul(xv, -1)), 'r'
    return xv, 't' if z1[1] > 0 else 'b'


def _wedge(ta, tb, q, b0, t0, wall):
    """The sector card between two blade lines that turn about the point q: its edges lie on the two lines, its far corners on the
    tips ta, tb (so the rim of a sweep is one unbroken line; shut() may set ta back a little). b0, t0 = the blade at the tick's start
    (_closed)."""
    c, m = sub(tb, ta), lerp(ta, tb, 0.5)
    zv = sub(m, q)
    if norm(cross(zv, c)) < 1e-6:
        return None
    xv, side = side_of(mul(c, 1 / (2 * ARC_TAN)), zv)
    xf1, n = _plane(q, xv, zv, wall)
    return dict(kind='fan', side=side, o=q, xv=xv, zv=zv, n=n, xf0=_closed(b0, t0, norm(zv), n, wall), xf1=xf1)


def _strip(ba, ta, bb, tb, b0, t0, wall, ln=STRIP_LN):
    """The strip card (ln long) between two blade lines that hardly turned: its far edge from tip to tip, its sides along the blade."""
    u = unit(add(unit(sub(ta, ba)), unit(sub(tb, bb))))
    c, m = sub(tb, ta), lerp(ta, tb, 0.5)
    if norm(sub(c, mul(u, dot(c, u)))) < MIN_THICK:        # (it slid along itself: the light on the blade is the trail there)
        return None
    zv = mul(u, ln)
    o = sub(m, zv)
    xv, side = side_of(c, zv)
    xf1, n = _plane(o, xv, zv, wall)
    return dict(kind='quad', side=side, o=o, xv=xv, zv=zv, n=n, xf0=_closed(b0, t0, ln, n, wall), xf1=xf1)


def sweep(sh, t, wall=WALL, arc=ARC_STEP, step=TIP_STEP, reach=None):
    """The pieces of the blade's way t -> t + 1: [dict(kind 'fan' | 'quad', u0, u1, xf0 = (translation, rotation, scale) with no
    width on the blade's line of tick t, xf1 = its full shape, + its geometry for the tests)]. All pieces of a tick open together
    from the tick's first blade line, each as far as its share of the way: at any instant they lie side by side behind the blade.
    Where the blade only slid along itself, or the piece would be narrower than MIN_THICK, there is none (the light on the blade
    is the trail there). reach (reaches()): how far beyond the tip the pieces end."""
    far = reach or Reach(())

    def end(bl, u):
        return beyond(bl, *far.at(u))
    b0, t0 = sh.blade(t)[0], end(sh.blade(t), t)
    us = splits(sh, t, arc, step)
    out, todo = [], list(zip(us, us[1:]))
    while todo:
        ua, ub = todo.pop(0)
        (ba, ta), (bb, tb) = sh.blade(ua), sh.blade(ub)
        da, db = unit(sub(ta, ba)), unit(sub(tb, bb))
        pc = None
        if angle(da, db) >= MIN_TURN and norm(cross(da, db)) > 1e-6:
            w0 = sub(ba, bb)
            bq, dd, ee = dot(da, db), dot(da, w0), dot(db, w0)
            den = 1 - bq * bq
            q = lerp(add(ba, mul(da, (bq * ee - dd) / den)), add(bb, mul(db, (ee - bq * dd) / den)), 0.5)
            ra, rb = norm(sub(ta, q)), norm(sub(tb, q))
            if min(dot(sub(ta, q), da), dot(sub(tb, q), db)) > 0.3 and max(ra, rb) <= WEDGE_R and math.dist(ta, tb) >= MIN_THICK \
                    and RIBBON * min(ra, rb) >= MIN_THICK:
                r, bow = far.at((ua + ub) / 2)
                if r and bow:                                      # (its inner end leans the other way)
                    full = max(x[2] for x in far.rows if x[3] is bow)
                    q = sub(q, mul(bow[1], BOW_IN * math.tan(math.radians(bow[0])) * min(ra, rb) * r / full))
                pc = _wedge(end((ba, ta), ua), end((bb, tb), ub), q, b0, t0, wall)
        if pc is None and angle(da, db) > STRIP_TURN and len(out) + len(todo) < MAX_PIECES - 1:
            um = (ua + ub) / 2
            todo[:0] = [(ua, um), (um, ub)]
            continue
        ea, eb = end((ba, ta), ua), end((bb, tb), ub)
        ln = STRIP_LN + (far(ua) + far(ub)) / 2
        pc = pc or _strip(ba, ea, bb, eb, b0, t0, wall, ln)
        if pc:
            pc.update(u0=ua - t, u1=ub - t, tips=(ea, eb), bases=(ba, bb), start=(b0, t0), back=0.0, ln=ln, half=(ua + ub) / 2 - t < 0.5)
            out.append(pc)
    return out


SEAM = (0.2, 0.35, 0.5, 0.7)  # b in from the tip: the bright part of a trail, where a slit between two pieces would show
SEAM_LAP = 0.004              # b: a wider slit is closed, and the piece then laps over the one before it by this much
SEAM_MAX = 0.09               # b: a piece's first side is set back this far at most


def _side(pc, end, d):
    """the point d b in from the tip on a piece's first (end 0) or last (end 1) side"""
    t = pc['tips'][end]
    if pc['kind'] == 'fan':
        r = sub(pc['o'], t)
        return add(t, mul(unit(r), min(d, norm(r))))
    return sub(t, mul(unit(pc['zv']), d))


def shut(seq, wall=WALL):
    """Close the slits between the pieces of one run (in the order of the way). Two blade lines are askew as a rule, so a flat piece
    cannot hold both: its sides leave the lines a little, and where the next piece leaves the line they share the other way, a slit of
    up to 4 cm opens from the tip inward, dark in the middle of the light. There the later piece begins a little earlier: its first
    far corner is set back along its rim until its side laps over the last side of the piece before."""
    for i, (a, b) in enumerate(zip(seq, seq[1:]), 1):
        if math.dist(a['tips'][1], b['tips'][0]) > 1e-6:
            continue
        ta, tb = b['tips']
        r = norm(sub(b['o'], ta)) if b['kind'] == 'fan' else 1e9
        back = 0.0
        for d in SEAM:
            way = sub(_side(b, 1, d), _side(b, 0, d))
            if d >= r - 0.1 or norm(way) < 1e-6:
                continue
            slit = dot(sub(_side(b, 0, d), _side(a, 1, d)), unit(way))
            if slit > SEAM_LAP:                            # (a finer one is no pixel wide from where the player stands)
                back = max(back, (slit + SEAM_LAP) / (1 - d / r))
        back = min(back, SEAM_MAX)
        if not back:
            continue
        tc = add(ta, mul(unit(sub(ta, tb)), back))
        if b['kind'] == 'fan':
            pc = _wedge(tc, tb, b['o'], *b['start'], wall)
        else:
            u = unit(b['zv'])
            pc = _strip(sub(tc, u), tc, sub(tb, u), tb, *b['start'], wall, b['ln'])
        if pc:
            seq[i].update(pc, back=back)


LAY = 0.002                   # b: how much one piece of a sweep lies above the next (lay)
EYE = (0.0, 1.62, 4.0)        # where the eye of the one she fights is, as a rule (her frame, +z = before her)
EYE_OF = {'nb': (0.0, 1.62 - api.LEAP_H['nb'], 4.0)}      # ... and under her where she cuts from the air


def _middle(pc):
    """the middle of a piece's flat card: what the client sorts it by"""
    return add(pc['o'], mul(pc['zv'], 0.7))


def lay(seq, eye=EYE, lift=0.0):
    """Lay the pieces of one run (in the order of the way) like tiles, a hair apart: neighbours overlap by a pixel of their sprite, and
    the client draws translucent cards from far to near and writes the depth of each. So of two neighbours the farther one has to lie on
    top: the nearer one then fails the depth test where they overlap, and neither a dark slit nor a bright spoke marks the seam."""
    d = [(math.dist(_middle(pc), eye), i) for i, pc in enumerate(seq)]
    h = [0] * len(seq)
    for i in range(1, len(seq)):
        if d[i] > d[i - 1]:
            h[i] = h[i - 1] + 1
    for i in range(len(seq) - 2, -1, -1):
        if d[i] > d[i + 1]:
            h[i] = max(h[i], h[i + 1] + 1)
    for pc, k in zip(seq, h):
        up = pc['n'] if dot(pc['n'], sub(eye, _middle(pc))) >= 0 else mul(pc['n'], -1)
        for xf in ('xf0', 'xf1'):
            pc[xf] = (add(pc[xf][0], mul(up, LAY * k + lift)), *pc[xf][1:])
        pc['lay'] = k


def band_xf(s, w=W_BAND, reach=0.0):
    """The band's transformation for the sword transform s = (translation, rotation): the sword's own frame, the lance turned onto
    its +y (sw_band's lance runs from bladeLo / tip to 1 of its length: scaled to the tip it starts at the guard). reach: in a cut it goes
    on beyond the tip, as far as the cut's light does."""
    p, q = s
    return p, qmul(q, R_LANCE), (w, w, blade_span()[1] + reach)


# --- cards -----------------------------------------------------------------------------------------------------------------------
def _ttags(key, *more, beat=True):
    base = (TR, BEAT_TAG) if beat else (TR,)
    return '[' + ','.join(f'"{t}"' for t in base + ('rlk_room', 'rlk_mb_aux', api.TAGS['pat'], f'rlk_hr_p_{key}') + more) + ']'


def _xf(t, q, s, r=(0.0, 0.0, 0.0, 1.0)):
    return (f'transformation:{{translation:[{",".join(f4(v) for v in t)}],left_rotation:[{",".join(f4(v) for v in q)}],'
            f'scale:[{",".join(f4(v) for v in s)}],right_rotation:[{",".join(f4(v) for v in r)}]}}')


def _item(model, col=None):
    """The item of a card: the kit model (col: the tint of a neutral one; None: painted in its colour)."""
    tint = '' if col is None else f',"minecraft:custom_model_data":{{colors:[{int(col)}]}}'
    return f'item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{KIT}{model}"{tint}}}}}'


def tcard(key, model, xf, col, tags, tpd=0, ipd=1, beat=True):
    """One literal summon of a trail card at the executor (xf = (translation, left rotation, scale[, right rotation]) in its frame)."""
    return ('summon minecraft:item_display ~ ~ ~ {Tags:' + _ttags(key, *tags, beat=beat) + ',billboard:"fixed",item_display:"none",'
            'brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,'
            f'teleport_duration:{int(tpd)},interpolation_duration:{int(ipd)},{_xf(*xf)},{_item(model, col)}}}')


def _model_cmd(sel, model, kit=KIT):
    """The next frame of the cards `sel`. Through the item slot, not `data modify`: an NBT edit makes the client start the card's
    interpolation again from where its last drawn picture stood, so a piece that had one drawn picture less than a full tick to open went
    on opening for another tick while its neighbour already stood on the blade's line (dark gaps in the crescent, 12-22f)."""
    return (f'item modify entity {sel} contents {{type:"minecraft:set_components",components:{{"minecraft:item_model":"{kit}{model}"}}}}')


# --- the trail of a pattern ------------------------------------------------------------------------------------------------------
TRAILS = {}               # key -> [record of trail()] (the tests)


def fast_ticks(moves):
    """The pattern ticks on which her body moves fast (a move called at t0 has her there on t0 + 1 .. t1): {tick: it is a dash (DASH; 2: a plunge)}"""
    return {t: 2 if kind == 'plunge' else kind in DASH for t0, t1, kind in moves if kind in FAST for t in range(t0 + 1, t1 + 1)}


def carried(o, last, hot_at, fast):
    """The last tick on which the pieces of the sweep that opens on tick o ride her model: the last sweep of the same swing (or of the
    swings that follow without a pause), at most tick `last`; the tick before a fast move of her body. A sweep made within a dash goes on to
    the dash's last tick at least, one made right before a plunge too (fast: fast_ticks())."""
    e, dash = o, bool(fast.get(o))
    while hot_at(o) and e < last and (dash and fast.get(e + 1) or hot_at(e + 1) and (dash or fast.get(e + 1, 2) == 2)):
        e += 1
        dash = dash or fast.get(e) == 2
    return e


def taken(key, hits):
    """gone_at(t): the tick on which the pieces of the sweep that opens on t are gone, though they have pictures left (TAKEN, SOMERSAULT); None: as
    they fade"""
    if key in SOMERSAULT:
        a, b = SOMERSAULT[key]
        return lambda t: b if t < a else None
    if key not in TAKEN:
        return lambda t: None
    return lambda t: next((h[0] + TAKEN[key] for h in hits if h[5] + h[1].a <= t and t + 1 <= h[5] + h[1].b and RADIUS.get((key, h[4]), RADIUS.get(key))), None)


def trail(out, key, uid, sh, t0, t1, col_at, hot_at=None, cond_at=None, fast=None, reach=None, band=True, lift=0.0, mute=(), gone_at=None):
    """The band and the pieces of the shown sword sh on pattern ticks t0 .. t1 into out: the band shows the poses t0 .. t1, the
    pieces the sweeps t -> t + 1 for t0 <= t < t1. col_at(t) = the colour (int) of tick t's sweep; hot_at(t): it belongs to a
    swing (a cut; 2: that has struck); cond_at(t): an execute condition for the commands of tick t (or None); fast: fast_ticks(); reach:
    reaches(). band False: the pieces alone, lift b over their plane (a second light inside the first); mute: the ticks whose
    sweep leaves no line (another light covers it); gone_at: taken(). Returns the record (TRAILS)."""
    hot_at, reach = hot_at or (lambda t: False), reach or Reach(())
    cond_at, fast = cond_at or (lambda t: None), fast or {}
    rec = dict(uid=uid, shown=sh, t0=t0, t1=t1, pieces={}, band=[], col={}, hot={}, f0={}, bandcol={}, ride={}, born={}, life={}, reach=reach)
    fresh = set()             # the ticks that summon riding cards

    def band_look(k):
        """(model, tint) of the band on tick k (a painted one is untinted: the merge would keep the tint of the look before). Before a cut
        that cannot be parried her blade is lit in the cut's colour for the whole wind-up (the flash behind her is gone after half a second,
        HCUT strikes a second later); before one that can it has a faint light only."""
        letter = LETTER[col_at(k)]
        return (f'sw_band_{letter}', WHITE) if hot_at(k) or letter != 'p' else ('sw_band', col_at(k))
    # the band: runs of known transforms; at tick k it is sent the sword's transform of tick k + 1 (one tick of interpolation)
    t = t0 if band else t1 + 1
    while t <= t1:
        if not sh.known(t):
            t += 1
            continue
        e = t
        while e + 1 <= t1 and sh.known(e + 1):
            e += 1
        mine = f'{TR}_{uid}b{t}'
        sel = SEL.format(mine)
        look = band_look(min(t, t1 - 1) if t1 > t0 else t)
        # summoned a tick early with no size on the pose of tick t: from t it grows onto the blade as it moves (a display that
        # is new to the client cannot interpolate in its first tick)
        p0, q0, _s = band_xf(sh.st[t])
        out.at(t - 1, tcard(key, look[0], (p0, q0, (0.0, 0.0, 0.0)), look[1], (TR_RIDE, TR_SEAT, TR_BAND, mine)), cond=cond_at(t - 1))
        fresh.add(t - 1)
        rec['bandcol'][t] = look
        last = None
        for k in range(t, e + 1):
            if not sh.known(k + 1):
                break
            r, bow = reach.at(k + 1)                       # (where the light leans out of the cut's plane it ends at the tip)
            bp, bq, bs = band_xf(sh.st[k + 1], reach=0.0 if bow else r)
            if sh.grow:
                bs = (*bs[:2], bs[2] * min(1.0, GROW_FROM + (1 - GROW_FROM) * max(0.0, (k + 1 - sh.grow[0]) / (sh.grow[1] - sh.grow[0]))))
            xf = _xf(bp, bq, bs)
            new = band_look(k)
            extra = f',{_item(*new)}' if new != look else ''
            look = new
            rec['bandcol'][k] = look
            if xf != last or extra:
                out.at(k, f'execute as {sel} run data merge entity @s {{start_interpolation:0,interpolation_duration:1,{xf}{extra}}}',
                       cond=cond_at(k))
                last = xf
        out.at(e + 1, f'kill {sel}', cond=cond_at(e + 1))
        rec['band'].append((t, e))
        t = e + 1
    # the pieces
    ways, run, seen = {}, [], {}      # (seen: the tick since when the sword has been shown)
    if not band and sh.known(t0 - 1):
        seen[t0 - 1] = t0 - 1
    for t in range(t0, t1 + 1):
        if sh.known(t):
            seen[t] = seen.get(t - 1, t)
        pcs = []
        if t < t1 and sh.known(t) and sh.known(t + 1):
            cut = bool(hot_at(t))
            v = math.dist(sh.blade(t)[1], sh.blade(t + 1)[1])
            # (the cut has struck and her body springs away: a piece of its end would hang in the air above the crescent it belongs to)
            gone = hot_at(t) == 2 and t + 1 in fast or cut and gone_at and t >= (gone_at(t) or t + 1)
            if (cut or v >= V_LINE and key not in CUTS_ONLY and t not in mute) and not gone and t not in DARK.get(key, ()):
                pcs = sweep(sh, t, WALL, reach=reach) if cut else sweep(sh, t, WALL, LINE_ARC, LINE_STEP)
        if pcs:
            ways[t] = (cut, v, pcs)
            run += pcs
        elif run:
            shut(run)
            lay(run, EYE_OF.get(key, EYE), lift)
            run = []
    for t, (cut, v, pcs) in ways.items():
        col = col_at(t)
        f0 = frame0(v) if cut else 0
        pics = pictures(key, f0) if cut else [dt * LINE_FRAMES // LINE_LIFE for dt in range(LINE_LIFE)]
        o = t + LAG                                     # the tick it opens on
        life = min(len(pics), (cut and gone_at and gone_at(t) or o + 99) - o)
        grp = f'{TR}_{uid}_{t}'
        gsel = SEL.format(grp)
        born = max(seen[t] - 1, o - LEAD)
        if cond_at(born) != cond_at(o - 1):
            born = o - 1
        for i, pc in enumerate(pcs):
            fam, side = pc['kind'], pc['side']
            out.at(born, tcard(key, kind_of(fam, col, f0, cut, side, pc['half']), pc['xf0'], None if cut else col,
                                (TR_RIDE, TR_SEAT, *((TR_FAM[fam], TR_SIDE[side], look_tag(pc)) if cut else (TR_LINE, TR_LFAM[fam])), grp, f'{TR}_i{i}')), cond=cond_at(born))
            fresh.add(born)
            out.at(o, f'execute as {gsel[:-1]},tag={TR}_i{i}] run data merge entity @s {{start_interpolation:0,{_xf(*pc["xf1"])}}}',
                   cond=cond_at(o))
        ride = carried(t, t + (FRAMES - f0 if cut else LINE_LIFE) - 2, hot_at, fast) + LAG
        out.at(ride + 1, f'tag {gsel} remove {TR_RIDE}', cond=cond_at(ride + 1))
        looks = looks_of(pcs) if cut else {TR_LFAM[pc['kind']]: pc for pc in pcs}
        for dt in range(1, life):
            fr = pics[dt]
            if fr == pics[dt - 1]:
                continue
            for tg, pc in looks.items():
                s_ = gsel if len(looks) == 1 else f'{gsel[:-1]},tag={tg}]'
                out.at(o + dt, _model_cmd(s_, kind_of(pc['kind'], col, fr, cut, pc['side'], pc['half'])), cond=cond_at(o + dt))
        # another light takes over (taken()): the pieces are emptied, and removed a tick later. The client takes a removed display away at once,
        # but draws a new one only from its next tick on: between the two there would be no light at all.
        late = int(cut and gone_at is not None and gone_at(t) == o + life)
        if late:
            out.at(o + life, _model_cmd(gsel, 'empty', kit='rlk:'), cond=cond_at(o + life))
        out.at(o + life + late, f'kill {gsel}', cond=cond_at(o + life + late))
        rec['pieces'][t], rec['born'][t] = pcs, born
        rec['col'][t], rec['hot'][t], rec['f0'][t], rec['ride'][t], rec['life'][t] = col, cut, f0, ride, life
    for t in sorted(fresh):
        out.at(t, f'scoreboard players set {SEAT_FP} {api.OBJ} 1', cond=cond_at(t))
    rec['end'] = max([e + 1 for _t, e in rec['band']] + [t + LAG + rec['life'][t] for t in rec['pieces']] + [t0])
    TRAILS.setdefault(key, []).append(rec)
    return rec


# --- the light of a cut in a scene -----------------------------------------------------------------------------------------------
# 12-22f: where the player's stand-in cuts in a scene (the counter's two cuts, the dash-cut of the last duel) half a crescent of the kit
# stood in the air by the design's numbers: over her head, beside the blade, long after it had passed. The light now lies on the way the
# stand-in's own blade goes, piece by piece as hers does (sweep, shut, lay), and stays on the stage.
_ACTOR = {}                # tools/player_motion/cine/manifest.json (api.ACTOR_MANIFEST)


class Held:
    """The sword in the hand of the player's stand-in (char/cine, tools/build_player_cine.mjs) on a scene's clock: blade() and known() as
    Shown has them, in the frame of a display that stands at the stage's origin (+z = the stage's forward, +x = its left)."""

    def __init__(self, clip):
        if not _ACTOR:
            _ACTOR.update(json.loads(api.ACTOR_MANIFEST.read_text(encoding='utf-8')))
        tick, sword = _ACTOR['clips'][clip]['tick'], _ACTOR['sword']
        side = lambda p: (-p[0], p[1], p[2])                                                                    # noqa: E731
        self.hilt = [side(p) for p in tick['hilt']]
        self.way = [unit(sub(side(p), h)) for p, h in zip(tick['tip'], self.hilt)]
        self.lo, self.hi = sword['blade_root'], sword['hilt_to_tip']

    def known(self, t):
        return 0 <= t < len(self.hilt)

    def blade(self, u):
        """The blade's two ends at the float tick u (the client's interpolation between two ticks)"""
        t = max(0, min(int(math.floor(u)), len(self.hilt) - 1))
        e = min(t + 1, len(self.hilt) - 1)
        p, d = lerp(self.hilt[t], self.hilt[e], u - t), slerp(self.way[t], self.way[e], u - t)
        return add(p, mul(d, self.lo)), add(p, mul(d, self.hi))


SCENES = []               # the records of scene_trail() (the tests)
SCENE_COL = {COL['P']: COL['blue']}


def scene_trail(line, uid, sh, t0, t1, col, stage, eye):
    """The light of one cut in a scene: the pieces of the way t0 .. t1 of the blade sh (Held), in the colour col (COL; the parryable hits' is
    hers alone: a cut of the player's in it takes the blue light, SCENE_COL). line(tick, command) takes the commands; stage = the execute chain of the stage's origin and way (there the pieces stand from their summon to their end);
    eye = where the lens is meanwhile, in the frame of sh (lay). Returns the record (SCENES)."""
    ways, run, col = {}, [], SCENE_COL.get(col, col)
    for t in range(t0, t1):
        pcs = sweep(sh, t)
        if pcs:
            ways[t] = (frame0(math.dist(sh.blade(t)[1], sh.blade(t + 1)[1])), pcs)
            run += pcs
    shut(run)
    lay(run, eye)
    for t, (f0, pcs) in ways.items():
        grp = f'{TR}_{uid}_{t}'
        gsel, born, looks = SEL.format(grp), t - LEAD, looks_of(pcs)
        for i, pc in enumerate(pcs):
            line(born, f'execute {stage} run ' + tcard('scene', kind_of(pc['kind'], col, f0, True, pc['side'], pc['half']), pc['xf0'], None,
                                                       (TR_FAM[pc['kind']], TR_SIDE[pc['side']], look_tag(pc), grp, f'{TR}_i{i}'), beat=False))
            line(t, f'execute as {gsel[:-1]},tag={TR}_i{i}] run data merge entity @s {{start_interpolation:0,{_xf(*pc["xf1"])}}}')
        line(born, f'execute {stage} run tp {gsel} ~ ~ ~ ~ ~')
        for dt in range(1, FRAMES - f0):
            for tg, pc in looks.items():
                line(t + dt, _model_cmd(f'{gsel[:-1]},tag={tg}]', kind_of(pc['kind'], col, f0 + dt, True, pc['side'], pc['half'])))
        line(t + FRAMES - f0, f'kill {gsel}')
    rec = dict(uid=uid, shown=sh, t0=t0, t1=t1, col=col, pieces={t: pcs for t, (_f, pcs) in ways.items()}, f0={t: f for t, (f, _p) in ways.items()})
    SCENES.append(rec)
    return rec


RIG_ROOT = api.RIG_UUID.format(0)
# the core's fight hook, after rig/tick: the riding cards to her model (the rig's root part: its place and yaw, also when the core
# put her elsewhere inside the hook - rig/follow_now)
RIDE_CMD = f'execute at {RIG_ROOT} run tp {SEL.format(TR_RIDE)} ~ ~ ~ ~ ~'
# 12-22f: and those it has just put there for the first time glide with her from now on. A card is summoned with no glide: a summoned display
# faces south until RIDE_CMD turns it to her model's own way in the same tick. When the client reads two server ticks in one of its own (they
# do not arrive evenly), it draws the piece at its full size at once, and with a glide it swung in from the south within that tick: a finished
# piece of the crescent flashed beside her or before the player's face (seen in the real client: a8)
SEAT_CMD = f'execute if score {SEAT_FP} {api.OBJ} matches 1 run function {api.NS}core/sw/seat'


STOP_FRAME = 1
FOV_OFF = 'function rlk:view/post/fov_off'            # a pattern that changes the player's field of view (s3lib.PB.fov): every end gives it back


# her body turns into light in some attacks (glow.py): whatever ends the attack gives her her own look back (@s = her body)
FORM_OFF = (f'execute if score @s {api.RIG_OBJ_PREFIX}Form matches 1.. unless entity @s[tag={api.TAGS["ghost"]}] run '
            f'{api.rig("look/form/normal")}')


def stop_lines():
    """A perfect parry's flinch (core/pp): the band goes with the swing, the lines too; the cut (its pieces still ride her model;
    what is left of the one before does not) hangs in the air, full (a perfect parry is only made of a parryable hit: its colour), the
    ribbon at its last frame (the pattern ends PP_FLINCH t later, core/pat_end kills them)."""
    return [f'kill {SEL.format(TR_BAND)}', f'kill {SEL.format(TR_LINE)}'] + \
        [_model_cmd(f'{SEL.format(TR_FAM[f])[:-1]},tag={TR_SIDE[s]},tag={TR_RIDE}]', kind_of(f, COL['P'], STOP_FRAME, side=s))
         for f in ('fan', 'quad') for s in TR_SIDE] + \
        [f'tag {SEL.format(TR_RIDE)} remove {TR_RIDE}', f'tag {SEL.format(TR_GROW)} remove {TR_GROW}',
         f'kill @e[type=minecraft:marker,tag={TR_TGT}]', _model_cmd(SEL.format(TR_FAM['rib']), 'sw_rib_p2'), FORM_OFF, FOV_OFF]


def end_lines():
    """core/pat_end and the gauntlet's end: whatever of a trail is left, and her body's light."""
    return [f'kill {TR_SEL}', f'kill @e[type=minecraft:marker,tag={TR_TGT}]', FORM_OFF, FOV_OFF]


# --- the ribbon: her body carries the blade ---------------------------------------------------------------------------------------
RIBS = {}                 # key -> [dict(uid, t0, t1, col, cond, end)] (the tests)


def runtime(W, fn, sset):
    """core/sw/{seat,rib,rib1}: the run-time part of the riding cards and of the ribbon (written once by p1.py)."""
    o = api.OBJ
    W.w('core/sw/seat', [
        f'# The cards of the blade\'s light summoned this tick ({TR_SEAT}) stand on her model now (tick: right after the teleport that puts them',
        '# there): from here on they glide with it. Summoned with a glide they would swing in from the south (a new display\'s own turn).',
        f'execute as {SEL.format(TR_SEAT)} run data modify entity @s teleport_duration set value 1',
        f'tag {SEL.format(TR_SEAT)} remove {TR_SEAT}',
        sset(SEAT_FP, 0)])
    tgt = f'@e[type=minecraft:marker,tag={TR_TGT},limit=1]'
    W.w('core/sw/rib', [
        '# The growing ribbon (blade.py; rlk_hr_trg: one at a time; @s = the body, at the hand\'s place now): it turns to the',
        f'# marker {TR_TGT} (the hand\'s place one tick ago) and becomes as long as the way to it (one tick of interpolation: one',
        '# step behind her model, never ahead of it), then the marker comes here.',
        f'execute as {SEL.format(TR_GROW)} at @s facing entity {tgt} feet run function {api.NS}core/sw/rib1',
        f'tp {tgt} ~ ~ ~'])
    W.w('core/sw/rib1', [
        f'# @s = the growing ribbon, at it, facing the marker {TR_TGT}: turn there; its length = (marker - here) . the aim (x 1000).',
        'tp @s ~ ~ ~ ~ ~',
        '# (a steep one shows its look for the way down (1) or up (2): which of its sides looks up; the item definition sw_rib_* of the kit)',
        *[f'execute if entity @s[x_rotation={rng}] run item modify entity @s contents '
          f'{{type:"minecraft:set_components",components:{{"minecraft:custom_model_data":{{floats:[{n}f]}}}}}}' for rng, n in (('45..90', 1), ('-90..-45', 2))],
        f'execute positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {{Tags:["rlk_hr_tru","rlk_room","rlk_mb_aux"]}}',
        *[f'execute store result score #sw_{a} {o} run data get entity {tgt} Pos[{i}] 1000' for i, a in enumerate('xyz')],
        *[ln for i, a in enumerate('xyz') for ln in (
            f'execute store result score #sw_n {o} run data get entity @s Pos[{i}] 1000',
            f'scoreboard players operation #sw_{a} {o} -= #sw_n {o}',
            f'execute store result score #sw_u {o} run data get entity @e[type=minecraft:marker,tag=rlk_hr_tru,limit=1] Pos[{i}] 1000',
            f'scoreboard players operation #sw_u {o} -= #sw_n {o}',
            f'scoreboard players operation #sw_{a} {o} *= #sw_u {o}')],
        'kill @e[type=minecraft:marker,tag=rlk_hr_tru]',
        f'scoreboard players operation #sw_x {o} += #sw_y {o}',
        f'scoreboard players operation #sw_x {o} += #sw_z {o}',
        f'execute if score #sw_x {o} matches ..0 run return 0',
        f'execute store result entity @s transformation.scale[2] float 0.000001 run scoreboard players get #sw_x {o}'])


def hand(sh, t):
    """The point of her frame the ribbon follows at pattern tick t: her sword hand (the blade's base); not shown: chest high."""
    p = sh.blade(t) if sh is not None and sh.known(t) else None
    return p[0] if p else (0.0, 1.1, 0.25)


def ribbon(out, key, uid, sh, ta, tb, col, cond=None, w=RIB_W, seg=99):
    """The ribbon of a body move (the glide / leap called at pattern tick ta; the body there at tb). @s = the body: on pattern tick
    t the hook runs after the movement library moved it (its place of tick t; her model reaches it during this tick). The ribbon
    starts at the hand's place of ta; on ta + 1 .. tb + 1 it grows to the hand's place one tick back (core/sw/rib). seg: a new
    straight piece every seg ticks (a curved way: a leap); it starts where the one before ends: at the marker, before core/sw/rib brings
    the marker on. (Until 12-22e it started a tick further: every other tick of the way was missing, the ribbon was a row of dashes.)
    Then a piece fades and is gone RIB_LIFE t after its last growth."""
    def at_hand(t):
        return f'at @s rotated as @s rotated ~ 0 positioned {car(hand(sh, t))}'

    def piece(s, tags):
        return tcard(key, f'sw_rib_{LETTER[col]}0', ((0, 0, 0), (0, 0, 0, 1), (w, w, 0.0)), None, (TR_FAM['rib'], *tags, f'{TR}_{uid}r{s}'),
                     tpd=0, beat=False)
    tgt = f'@e[type=minecraft:marker,tag={TR_TGT},limit=1]'
    out.at(ta, f'kill @e[type=minecraft:marker,tag={TR_TGT}]',
           f'execute {at_hand(ta)} run summon minecraft:marker ~ ~ ~ {{Tags:{_ttags(key, TR_TGT, beat=False)}}}',
           f'tag {SEL.format(TR_GROW)} remove {TR_GROW}', f'execute {at_hand(ta)} run ' + piece(ta, (TR_GROW,)), cond=cond)
    end, starts = ta, list(range(ta, tb + 1, seg))
    for s, nxt in zip(starts, starts[1:] + [None]):
        e = nxt or tb + 1
        sel = SEL.format(f'{TR}_{uid}r{s}')
        for t in range(s + 1, e + 1):
            joint = t == nxt
            if joint:
                out.at(t, f'execute at {tgt} run ' + piece(t, ()), cond=cond)
            out.at(t, f'execute {at_hand(t + 1)} run function {api.NS}core/sw/rib', cond=cond)
            if joint:
                out.at(t, f'tag {sel} remove {TR_GROW}', f'tag {SEL.format(f"{TR}_{uid}r{t}")} add {TR_GROW}', cond=cond)
        out.at(e + 1, f'tag {sel} remove {TR_GROW}', cond=cond)
        out.at(e + 2, _model_cmd(sel, f'sw_rib_{LETTER[col]}1'), cond=cond)
        out.at(e + 4, _model_cmd(sel, f'sw_rib_{LETTER[col]}2'), cond=cond)
        out.at(e + RIB_LIFE, f'kill {sel}', cond=cond)
        end = max(end, e + RIB_LIFE)
    out.at(tb + 2, f'kill @e[type=minecraft:marker,tag={TR_TGT}]', cond=cond)
    RIBS.setdefault(key, []).append(dict(uid=uid, t0=ta, t1=tb, col=col, cond=cond, seg=seg, end=end))
    return end


WAVES = {}


def wave(out, key, uid, h, col, where, length=None, store=None, w=WAVE_W, cond=None):
    """The struck line of a hit that reaches beyond her blade (a dash-through's line, kcut's crossing lines): a band left in the
    world ON the hit tick h, WAVE_LIFE t. where = execute subcommands for its start and aim; its length a number, or store = the
    fake player holding it in half blocks (a dash's probed length)."""
    mine = f'{TR}_{uid}w'
    sel = SEL.format(mine)
    out.at(h, f'execute {where} run ' + tcard(key, f'sw_wave_{LETTER[col]}0', ((0, 0, 0), (0, 0, 0, 1), (w, w, length or 0.0)), None,
                                             (TR_FAM['rib'], TR_NEW, mine), tpd=0, ipd=0, beat=False),
           f'execute {where} run tp {SEL.format(TR_NEW)} ~ ~ ~ ~ ~', cond=cond)
    if store:
        out.at(h, f'execute as {SEL.format(TR_NEW)} store result entity @s transformation.scale[2] float 0.5 run scoreboard players get {store} {api.OBJ}',
               cond=cond)
    out.at(h, f'tag {SEL.format(TR_NEW)} remove {TR_NEW}', cond=cond)
    out.at(h + 2, _model_cmd(sel, f'sw_wave_{LETTER[col]}1'), cond=cond)
    out.at(h + 3, _model_cmd(sel, f'sw_wave_{LETTER[col]}2'), cond=cond)
    out.at(h + WAVE_LIFE, f'kill {sel}', cond=cond)
    WAVES.setdefault(key, []).append(dict(uid=uid, hit=h, col=col, len=length, store=store))
    return h + WAVE_LIFE


# --- a pattern's hits and its trail ----------------------------------------------------------------------------------------------
def colour_of(key, idx):
    """The trail colour of api.HITS[key][idx]: COL['P'] for a parryable hit, else its (group's) last flash's colour."""
    row = api.HITS[key][idx]
    if row[6] == 'P':
        return COL['P'], 'P'
    fl = api.FLASH_AT[key].get(idx) or next(v for v in api.FLASH_AT[key].values() if v)
    return COL[fl[-1][0]], fl[-1][0]


def pattern_hits(key, t0_of=None, only=None):
    """[(pattern tick of the hit, Swing, colour, colour name, HITS index, clip tick 0's pattern tick)] of a P1 / P2 pattern, one
    per clip event (t0_of: clip -> its pattern tick 0; only: the HITS indices to take)."""
    out, seen = [], set()
    for i, row in enumerate(api.HITS[key]):
        clip, ev = row[0], row[1]
        if (clip, ev) in seen or (only is not None and i not in only):
            continue
        seen.add((clip, ev))
        c0 = (t0_of or {}).get(clip, 0)
        sw = swing_of(clip, ev)
        col, name = colour_of(key, i)
        out.append((c0 + sw.h, sw, col, name, i, c0))
    return out


def colours(hits):
    """col_at, hot_at for trail() from hits = [(hit tick, Swing, colour, ..., clip t0)]: a sweep is hot inside a swing [a, b] and has that
    swing's colour to its very end (of two that overlap, the earlier one's: until 12-22e a cut took the next hit's colour the moment it had
    struck, so an unparriable purple cut turned white-gold on the player); between the swings it has the next hit's (after the last: the
    last one's). hot_at(t): 0 = no swing, 1 = in a swing, 2 = in a swing that has struck."""
    hs = sorted(hits, key=lambda x: x[0])

    def own(t):
        return next((h for h in hs if h[5] + h[1].a <= t and t + 1 <= h[5] + h[1].b), None)

    def col_at(t):
        return (own(t) or next((h for h in hs if h[0] >= t + 1), hs[-1]))[2]

    def hot_at(t):
        h = own(t)
        return 0 if h is None else 1 if t < h[0] else 2
    return col_at, hot_at


def end_of(hits):
    """The trail's last tick: the end of the last hit's follow-through (its swing's b)."""
    return max(h[5] + h[1].b for h in hits)


# --- the parry cue's place -------------------------------------------------------------------------------------------------------
CUE_LOW, CUE_HAT_R, CUE_OVER = 1.75, 0.8, 0.9
# 12-22f: the star's core and inner rays may not stand before her face. The F5 lens looks down on her by CUE_PIT (its pivot 2.3 b over the
# player's feet, her chest at 1.2 b, 4 b apart), so what stands before her is seen lower; under CUE_FACE b off the face it goes over the hat
CUE_FACE, CUE_FACE_AT, CUE_PIT = 0.95, (-0.62, 0.25), math.atan2(2.3 - 1.2, 4.0)


def cue_point(clip, t):
    """Where the parry cue's star stands at clip tick t (her frame): on the blade's middle - unless that is low (under CUE_LOW:
    from the F5 camera the avatar's own head covers it), on her hat (white-gold on white: review v C2) or before her face as the
    player sees it (the wind-up overhead, the blade held across her): then CUE_OVER above the hat's crown, clear of all."""
    tr = track(clip)
    t = max(0, min(len(tr['t']) - 1, t))
    m = lerp(tr['b'][t], tr['t'][t], 0.5)
    k = tr['k'][t]
    on_hat = math.hypot(m[0] - k[0], m[2] - k[2]) < CUE_HAT_R and k[1] - 0.7 <= m[1] <= k[1] + 0.35
    dy, dz = m[1] - k[1] - CUE_FACE_AT[0], m[2] - k[2] - CUE_FACE_AT[1]
    on_face = math.hypot(m[0] - k[0], dy * math.cos(CUE_PIT) - dz * math.sin(CUE_PIT)) < CUE_FACE
    if m[1] < CUE_LOW or on_hat or on_face or not tr['on'][t]:
        return (k[0], k[1] + CUE_OVER, k[2])
    return m


CUE_SIDE, CUE_AIR = 1.25, (1.75, 0.45)


def cue_beside(clip, t, side=0):
    """The star of a blow she strikes from high in the air (over her hat, or at its height, it would stand in her HP bar): beside her
    shoulder, on the side her blade is on at clip tick t (side: -1 / 1 = always her right / left)."""
    tr = track(clip)
    t = max(0, min(len(tr['t']) - 1, t))
    m, k = lerp(tr['b'][t], tr['t'][t], 0.5), tr['k'][t]
    return (k[0] + math.copysign(CUE_SIDE, side or m[0] - k[0]), CUE_AIR[0], k[2] + CUE_AIR[1])
