#!/usr/bin/env python3
"""test_blade.py: 홍련's blade trail against the rig's blade (round W, lane WB; w_brief.md §2 WB; round V's wind-up rules kept).

    python3 test_blade.py <roguelike dir> [-v]          (run from a copy outside the datapack, tools/dev/sim/README.md §1)

Reads what ships: tools/scarlet_blade_track.json (the rig build's sidecar), the rig's anchor table (rig/an/load) and the pattern
functions p/<key>/** as generated. It replays every trail card of every pattern on the pattern clock (summon, the one-tick
interpolation of a data merge, the fading frames, the ride / detach, the kill) and compares it with the blade the rig shows
(the sword part's transform per clip tick, interpolated as the client does: translation lerp, rotation slerp), with the clips
the pattern's own files play (rig/play/*, rig/state/hidden). It fails when
  track    the sidecar is not the built rig's blade, a fight clip is missing, its sword transforms (sp / sq) do not carry the blade
  windup   a hit's wind-up pose is reached later than the rule (h - 10 single / first, h - 6 chain) or not held (round V's rule);
           a gauntlet cut: the pose shown before it counts
  ahead    any point of a trail card lies, at any instant, where the blade has not been: farther than AHEAD_TOL from every blade
           position shown since the card's tick - 2 (nothing may show where the blade is going to go). In a cut the light goes on beyond
           the tip, along the blade or leaning out of the cut's plane (blade.bow_of), to blade.RADIUS from her chest at most: there the
           blade counts as that long
  removed  any card of round V's drawn path (sw_path / sw_head cards, rlk_hr_swh / swl / swt, core/sw/aim / march / head)
  present  for any hit, a tick from the trail's start to the end of its follow-through without the band on the blade
  size     a band / ribbon / wave thinner than MIN_THICK (its bright core), a piece's rim wall or chord thinner
  life     a piece of a cut that does not change its frame every tick from its first one (blade.frame0) to the last, or is not gone
           after it (or on the tick blade.taken names: another light takes over); the line of the tip that does not go through its LINE_FRAMES pictures, or is not gone, in LINE_LIFE t; a card alive after the pattern's end; a band that is not killed
           when its run ends
  cut      a swept piece outside a hit's swing (a wind-up, a recovery: only the thin line of the tip may show there, 12-22f)
  seam     two neighbouring pieces of a cut of which the nearer one (from before her) lies on top: their overlap would show (blade.lay)
  colour   a band / piece not in the colour of its own cut, or between the cuts not in that of the hit the blade is on its way to
           (white-rimmed P, the flash colour N: api.HITS / api.FLASH_AT); a red cut on the player that a block or a parry does not stop
  ribbon   a ribbon that grows before the move began or aims anywhere but the hand's place one tick back; a wave before its hit
  clock    a trail command outside the pattern-tick files, a schedule, a game-time read
"""
import json
import math
import re
import sys
from pathlib import Path

import numpy as np

WT = Path(sys.argv[1]).resolve()
VERBOSE = '-v' in sys.argv[2:]
sys.path.insert(0, str(WT / 'tools'))
sys.dont_write_bytecode = True
from mboss_scarlet import api, blade as B, glow as GL  # noqa: E402
import mboss_hr_fx_light as LT  # noqa: E402

MOD = WT / 'data/rlk/function/boss/scarlet'
FAILS, N = [], [0]
AHEAD_TOL = 0.10          # b: a point of a trail card nearer the blade's coming positions than its past ones, farther than this from
#                           the past ones, is ahead (a planar piece lies up to ~0.2 b beside the client's curved sweep: not ahead)
AHEAD_CUT = 0.36          # b: the same for a piece of a cut, whose light is up to 3.5 b long: within the tick it opens in, a card turns in its
#                           own plane while the blade swings in a curve; out there that is up to 7 deg, for half a tick
ON_BLADE_TOL = 0.03       # b: the band against the blade
MIN_THICK = 0.12
STATS = dict(ahead=0.0, ahead_at='', band=0.0, pieces=0, bands=0, ribs=0, waves=0, cards_max=0)


def check(ok, msg, detail=''):
    N[0] += 1
    if not ok:
        FAILS.append(msg)
        print('FAIL', msg, detail)
    elif VERBOSE:
        print('ok  ', msg, detail)


# ----------------------------------------------------------------------------- track
TJ = json.loads((WT / 'tools/scarlet_blade_track.json').read_text())
T = TJ['clips']
LO, HI = TJ['blade']
fight = [k for k in api.CLIPS if k not in api.CINE_CLIPS]
check(sorted(T) == sorted(fight), 'track: one row per fight clip', sorted(set(fight) ^ set(T)))
check(all(len(T[k]['t']) == api.CLIPS[k][0] + 1 == len(T[k]['b']) == len(T[k]['sp']) == len(T[k]['sq']) for k in T),
      'track: ticks 0 .. len per clip (b, t, sp, sq)')
MAN = json.loads((WT / 'tools/scarlet_rig_manifest.json').read_text())
AN = {}
for line in (MOD / 'rig/an/load.mcfunction').read_text().splitlines():
    m = re.match(r'data modify storage rlk:hr rig\.an\[(\d+)\]\.(\w+) set value (\[.*\])$', line)
    if m and m.group(2) in ('blade_tip', 'blade_mid'):
        AN[(int(m.group(1)), m.group(2))] = [[float(v.lstrip('^') or 0) for v in s_.split()] for s_ in json.loads(m.group(3))]


def qrot(q, v):
    x, y, z, w = q
    u = (x, y, z)
    c1 = B.cross(u, v)
    c2 = B.cross(u, c1)
    return tuple(v[i] + 2 * (w * c1[i] + c2[i]) for i in range(3))


def qslerp(a, b, u):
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


def blade_of(sp, sq, lo=LO):
    return B.add(sp, qrot(sq, (0, lo, 0))), B.add(sp, qrot(sq, (0, HI, 0)))


worst, worst2 = 0.0, 0.0
for k in T:
    cid = MAN['clips'][k]['id']
    for t in range(api.CLIPS[k][0] + 1):
        tip, mid = AN[(cid, 'blade_tip')][t], AN[(cid, 'blade_mid')][t]
        base = [2 * m_ - t_ for m_, t_ in zip(mid, tip)]
        worst = max(worst, math.dist(tip, T[k]['t'][t]), math.dist(base, T[k]['b'][t]) / 3)
        if t >= T[k]['f0'] + 2 and all(T[k]['on'][t - 2:t + 1]):      # (a sword just shown again: its key comes from the hidden pose)
            b2, t2 = blade_of(T[k]['sp'][t], T[k]['sq'][t])
            worst2 = max(worst2, math.dist(t2, tip))
check(worst <= 0.012, f'track: the sidecar is the built rig\'s blade (worst {worst:.4f} b against rig/an/load)')
check(worst2 <= 0.05, f'track: the shown sword transforms (sp / sq) carry the blade of the anchor table (tip worst {worst2:.3f} b, from f0)')


# ----------------------------------------------------------------------------- the pattern files
def pattern_ticks(key):
    """{pattern tick: [command lines]} of p/<key>: start (0), the tick file's own lines and ranges, the k/<t> files."""
    out = {}
    d = MOD / 'p' / key

    def add(t, ln):
        out.setdefault(t, []).append(ln)
    for ln in (d / 'start.mcfunction').read_text().splitlines():
        add(0, ln)
    for ln in (d / 'tick.mcfunction').read_text().splitlines():
        m = re.match(r'execute if score #pt hr matches (\d+)(?:\.\.(\d+))? (.*)$', ln)
        if not m or '/k/' in m.group(3) or '/b/' in m.group(3):
            continue
        ln = m.group(3)[4:] if m.group(3).startswith('run ') else 'execute ' + m.group(3)
        for t in range(int(m.group(1)), int(m.group(2) or m.group(1)) + 1):
            add(t, ln)
    if (d / 'k').is_dir():
        for f in (d / 'k').glob('*.mcfunction'):
            for ln in f.read_text().splitlines():
                add(int(f.stem), ln)
    return out


COND = re.compile(r'^execute ((?:(?:if|unless) score #\w+ hr matches \S+ ?)+)(?:run )?')


def cond_ok(ln, scen):
    """strip the leading score conditions of a line when they hold in the scenario (#ph, #q_hit); None when they do not"""
    m = COND.match(ln)
    if not m:
        return ln
    for neg, name, rng in re.findall(r'(if|unless) score (#\w+) hr matches (\S+)', m.group(1)):
        v = scen.get(name, 0)
        lo, _, hi = rng.partition('..')
        ok = (int(lo) if lo else -10 ** 9) <= v <= (int(hi) if hi else 10 ** 9) if '..' in rng else v == int(rng)
        if ok != (neg == 'if'):
            return None
    rest = ln[m.end():]
    return rest if m.group(0).endswith('run ') else 'execute ' + rest


def nums(s_, k):
    return [float(v.rstrip('f')) for v in re.search(k + r':\[([^\]]*)\]', s_).group(1).split(',')]


KEY_OF = {c: k for k, c in B.LETTER.items()}


def look_of(s_):
    """(kit model, colour) of the item in s_: a neutral model carries its colour as a tint, a painted one in its name (sw_fanu_p3)"""
    m = re.search(r'"minecraft:item_model":"rlk:mboss/hr_kit/(\w+)"', s_)
    if not m:
        return None
    tint = re.search(r'colors:\[(\d+)\]', s_)
    let = re.match(r'sw_(?:band|fanh?[urtb]|quad[urtb]|rib|wave)_([pyvb])\d?$', m.group(1))
    return m.group(1), KEY_OF.get(let.group(1)) if let else int(tint.group(1)) if tint else None


def xf_of(s_):
    return (tuple(nums(s_, 'translation')), tuple(nums(s_, 'left_rotation')), tuple(nums(s_, 'scale')), tuple(nums(s_, 'right_rotation')))


def put(xf, p):
    """the point p of a card's own frame under the transformation xf (a turn, a stretch, a turn, a shift)"""
    tr, q, s, r = xf
    v = qrot(r, p)
    return B.add(tr, qrot(q, (v[0] * s[0], v[1] * s[1], v[2] * s[2])))


class Card:
    def __init__(self, t, tags, model, xf, col, ipd, world):
        self.t, self.tags, self.model, self.col, self.ipd, self.world = t, tags, model, col, ipd, world
        self.keys = [(t, xf, xf, 0)]          # (tick, from, to, duration): the shown transform from instant tick on
        self.models = {t: model}
        self.cols = {t: col}
        self.kill = None
        self.detach = None

    @property
    def o(self):
        """the tick it opens on (it is made with no size)"""
        return self.keys[1][0] if len(self.keys) > 1 else self.t + 1

    def shown(self, tau):
        """the transform at the instant tau"""
        k = [x for x in self.keys if x[0] <= tau + 1e-9][-1]
        t0, a, b, d = k
        if d <= 0 or tau >= t0 + d:
            return b
        u = (tau - t0) / d
        return (B.lerp(a[0], b[0], u), qslerp(a[1], b[1], u), B.lerp(a[2], b[2], u), qslerp(a[3], b[3], u))

    def merge(self, t, xf, ipd):
        cur = self.shown(t)
        self.keys.append((t, cur, xf, ipd))


def replay(key, scen):
    """The trail cards of p/<key> in scenario scen ({#ph, #q_hit}): [Card], the clips played {tick: clip}, hidden ticks, the
    ribbon / wave / other trail lines [(tick, line)], the pattern's end tick. (#q_hit: does the grab land? The score itself is 0 until the
    pattern's own line sets it, so a card that asks for it a tick too early does not come.)"""
    ticks = pattern_ticks(key)
    scen = {**scen, '#hpp': scen.get('#q_hit', 0), '#q_hit': 0}
    cards, live, plays, hidden, other = [], {}, {}, [], []
    end = None
    back = clock = None
    for t in sorted(ticks):
        for ln0 in ticks[t]:
            ln = cond_ok(ln0, scen)
            if ln is None:
                continue
            m = re.match(r'scoreboard players set #q_hit hr (\d+)$', ln)
            if m:
                scen['#q_hit'] = int(m.group(1))
            m = re.search(r'rig/play/(\w+)$', ln)
            if m:
                plays[t] = m.group(1)
            if ln.endswith('rig/state/hidden'):
                hidden.append((t, None))
            if ln.endswith('rig/state/normal') and hidden and hidden[-1][1] is None and key not in ('a8', 'a13'):
                hidden[-1] = (hidden[-1][0], t)             # (q: gone behind her beams, back in the same clip)
                back = t
            m = re.match(r'scoreboard players set @s hrRigT (-?\d+)$', ln)
            if m:
                clock = (t, int(m.group(1)))
            if re.search(r'#done hr 1$', ln) and end is None:
                end = t
            if 'rlk_hr_tr' not in ln and 'core/sw/' not in ln and 'rlk_hr_sw' not in ln:
                continue
            m = re.search(r'summon minecraft:item_display ~ ~ ~ (\{.*\})\s*$', ln)
            if m and '"rlk_hr_tr"' in ln:
                s_ = m.group(1)
                tags = re.search(r'Tags:\[([^\]]*)\]', s_).group(1).replace('"', '').split(',')
                c = Card(t, tags, look_of(s_)[0], xf_of(s_), look_of(s_)[1],
                         int(re.search(r'interpolation_duration:(\d+)', s_).group(1)), world=not ln.startswith('summon'))
                c.where = ln[:ln.index('summon')]
                cards.append(c)
                for tg in tags:
                    live.setdefault(tg, []).append(c)
                continue
            sel = re.search(r'@e\[type=minecraft:item_display,tag=(\w+)(?:,tag=(\w+))?\]', ln)
            tg = [x for x in (sel.groups() if sel else ()) if x]

            def of(tg=tg):
                return [c for c in cards if all(x in c.tags for x in tg) and c.kill is None and c.t <= t]
            if ln.startswith('kill @e[type=minecraft:item_display') and tg:
                for c in of():
                    c.kill = t - (c.models.get(t - 1) == 'empty')      # (emptied on the tick before: gone since then)
                    if c.kill < t:
                        del c.models[c.kill]
                continue
            if ' run data merge entity @s {start_interpolation:0' in ln and tg:
                body = ln[ln.index('{start_interpolation'):]
                ipd = re.search(r'interpolation_duration:(\d+)', body)
                for c in of():
                    c.merge(t, xf_of(body), int(ipd.group(1)) if ipd else c.ipd)
                    lk = look_of(body)
                    if lk:
                        c.models[t], c.cols[t] = lk
                continue
            m = re.match(r'item modify entity @e\[[^\]]*\] contents \{type:"minecraft:set_components",components:'
                         r'\{"minecraft:item_model":"rlk:(?:mboss/hr_kit/)?(\w+)"\}\}$', ln)
            if m and tg:
                for c in of():
                    c.models[t] = m.group(1)
                continue
            if re.match(r'tag @e\[type=minecraft:item_display,tag=\w+\] remove rlk_hr_trr$', ln):
                for c in of():
                    c.detach = t
                continue
            other.append((t, ln))
    end = end if end is not None else max(ticks)
    for c in cards:
        c.cut = c.kill is None or c.kill > end      # alive at the pattern's end: core/pat_end / core/g/end kill it (checked below)
        if c.cut:
            c.kill = end
    # rig/state/normal starts the running clip again from its tick 0 (rig/tick adds 1 first): the pattern has to put the clip's clock back
    if back is not None:
        want = (back, back - max(p for p in plays if p <= back) - 1)
        assert clock == want, f'{key}: rig/state/normal at tick {back} starts {plays[max(p for p in plays if p <= back)]} again from its tick 0 (hrRigT {clock}, wanted {want})'
    return cards, plays, hidden, other, end


# ----------------------------------------------------------------------------- the blade the rig shows (the test's own model)
class Rig:
    def __init__(self, plays, hidden, last):
        self.st = {}
        segs = sorted(plays.items())
        prev = None
        for i, (t0, clip) in enumerate(segs):
            tr = T[clip]
            n, f0 = len(tr['sp']) - 1, tr['f0'] if prev is not None else max(tr['f0'], tr.get('gl', 0))      # (gl: the way in from the glide)
            t1 = segs[i + 1][0] if i + 1 < len(segs) else last
            hid, back = min(((h, b or 1e9) for h, b in hidden if t0 <= h and (h < t1 or i + 1 == len(segs))), default=(None, None))
            for t in range(t0, t1 + 1):
                ct = min(n, t - t0)
                if hid is not None and hid <= t < back:
                    s = None
                elif ct >= f0:
                    s = (tuple(tr['sp'][ct]), tuple(tr['sq'][ct])) if tr['on'][ct] else None
                elif prev is not None and tr['on'][min(f0, n)]:
                    s = (B.lerp(prev[0], tr['sp'][f0], ct / f0), qslerp(prev[1], tuple(tr['sq'][f0]), ct / f0))
                else:
                    s = None
                self.st[t] = s
            prev = self.st[t1]

    def blade(self, tau, lo=0.0):
        """(from, tip) at the instant tau: from the sword's pivot (lo 0: the band grows from her hand) or the blade's base (LO)"""
        i = int(math.floor(tau + 1e-9))
        f = tau - i
        a = self.st.get(i)
        if a is None:
            return None
        if f < 1e-6:
            return blade_of(*a, lo=lo)
        b = self.st.get(i + 1)
        if b is None:
            return None
        return blade_of(B.lerp(a[0], b[0], f), qslerp(a[1], b[1], f), lo=lo)


def look_up(c, xf):
    """How bright the client draws a cut's piece, at the darkest of all headings of hers: the kit lights each kind by one side of its
    card (its name's letter: api.TRAIL_SIDES), the client turns that side by the inverse transpose of the card's matrix."""
    ax = {'u': (0, 1, 0), 'r': (1, 0, 0), 't': (0, 0, 1), 'b': (0, 0, -1)}[re.match(r'sw_(?:fanh?|quad)([urtb])_', c.model).group(1)]
    _t, q, sc, r = xf
    v = qrot(r, ax)
    n = B.unit(qrot(q, tuple(v[i] / sc[i] for i in range(3))))
    return min(LT.shade((n[0] * math.cos(a) - n[2] * math.sin(a), n[1], n[0] * math.sin(a) + n[2] * math.cos(a)))
               for a in (math.radians(d) for d in range(0, 360, 15)))


def card_points(c, xf, model):
    """points of the visible geometry of a card (its frame) for the transform xf"""
    pts = []
    lo = (0.92, 0.96, 1.0) if model.startswith('sw_tip') else (0.5, 0.7, 0.93, 1.0)
    if model.startswith(('sw_band', 'sw_rib')):
        b0 = 0.1031 if model.startswith('sw_band') else 0.0
        pts = [(0.0, 0.0, b0 + (1 - b0) * k / 8) for k in range(9)]
    elif model.startswith(('sw_fan', 'sw_tip_')):            # the wedge sprite: edges a = +-ARC_TAN b, the rim the chord b = 1
        pts = [(f * B.ARC_TAN * bb, 0.0, bb) for f in np.linspace(-1, 1, 9) for bb in lo]
    elif model.startswith(('sw_quad', 'sw_tipq')):
        pts = [(a, 0.0, bb) for a in (-0.5, -0.25, 0, 0.25, 0.5) for bb in lo]
    return [put(xf, p) for p in pts]


def seams(pieces, eye):
    """The neighbours of one cut whose order would show: [(tick, index)]. Neighbours share the tip's place between them; of the two the
    farther one from the eye before her (what the client draws first) has to lie on top, seen from that eye."""
    out = []
    seq = sorted(pieces, key=lambda c: (c.o, int(re.search(r'_i(\d+)', ' '.join(c.tags)).group(1))))
    for x, y in zip(seq, seq[1:]):
        if y.o - x.o > 1:
            continue
        fx, fy = x.keys[-1][2], y.keys[-1][2]
        mx, my = put(fx, (0, 0, 0.7)), put(fy, (0, 0, 0.7))
        n, nn = qrot(fx[1], (0, 1, 0)), qrot(fy[1], (0, 1, 0))
        if B.dot(n, nn) < 0:
            nn = B.mul(nn, -1)
        if B.dot(n, nn) < math.cos(math.radians(4)):
            continue                                             # (folded against each other: they cross in one line, no overlap)
        # (seen edge-on from the eye neither lies on top of the other)
        ex, ey = B.dot(n, B.unit(B.sub(eye, mx))), B.dot(nn, B.unit(B.sub(eye, my)))
        if min(abs(ex), abs(ey)) < 0.05 or ex * ey < 0:
            continue
        sgn = 1 if ex > 0 else -1
        # both planes at a corner they share: the far corner of x nearest to a far corner of y
        cx = [put(fx, (e * (B.ARC_TAN if x.model.startswith('sw_fan') else 0.5), 0, 1)) for e in (-1, 1)]
        cy = [put(fy, (e * (B.ARC_TAN if y.model.startswith('sw_fan') else 0.5), 0, 1)) for e in (-1, 1)]
        i, j = min(((i, j) for i in (0, 1) for j in (0, 1)), key=lambda ij: math.dist(cx[ij[0]], cy[ij[1]]))
        if math.dist(cx[i], cy[j]) > 0.05:
            continue
        up = sgn * B.dot(n, B.sub(cy[j], cx[i]))                 # (> 0: y on top)
        far = math.dist(my, eye) - math.dist(mx, eye)
        if abs(far) > 0.03 and (up > 0) != (far > 0):            # (equally far: the order hangs on where she stands anyway)
            out.append((x.t, y.t, round(up, 4)))
    return out


def seg_dist(P, A, Bv):
    """distance of points P (n x 3) to the segments A[i] - B[i] (m x 3): (n,) of the min over segments"""
    d = Bv - A
    L2 = np.maximum((d * d).sum(1), 1e-12)
    w = P[:, None, :] - A[None, :, :]
    u = np.clip((w * d[None]).sum(2) / L2[None], 0, 1)
    proj = A[None] + u[..., None] * d[None]
    return np.sqrt(((P[:, None, :] - proj) ** 2).sum(2)).min(1)


def swept(rig, t0, tau, step=0.05, ends=None):
    """the blade lines shown in t0 .. tau: (from, end); ends(u, blade): where the light that goes on beyond the tip ends"""
    us = np.arange(max(t0, 0.0), tau + 1e-9, step)
    if len(us) == 0 or us[-1] < tau - 1e-9:
        us = np.append(us, tau)
    bl = [(u, rig.blade(u)) for u in us]
    bl = [s for u, x in bl if x for s in ((x,) if ends is None else (x, (x[1], ends(u, x))))]
    if not bl:
        return None
    return np.array([x[0] for x in bl]), np.array([x[1] for x in bl])


# the pattern ticks on which her body dashes, dives or lunges (1.5 b a tick or more): a cut's pieces of before stay where they were swept. What
# she sweeps within a dash goes along to where she arrives (12-22f); a dive (a4, a10) winds its light down her way
FAST_T = {'a4': range(17, 21), 'a9': (27, 28), 'a10': (21, 22), 'tri': (13, 14), 'hcut': (25, 26), 'blue': (21, 22), 'kcut': (21, 22), 'mx': (15, 16),
          'q': (*range(17, 21), *range(56, 60))}
DIVES = {'a4': range(17, 21), 'a10': (21, 22)}
PLUNGES = {'q': range(56, 60)}                       # the whole cut goes along, its sweeps of before too


def fast_of(key):
    """FAST_T; in a gauntlet (a8, a13) every glide and leap of her body, as the pattern's lines call them."""
    if key not in ('a8', 'a13'):
        return set(FAST_T.get(key, ()))
    out = set()
    for t, lns in pattern_ticks(key).items():
        for ln in lns:
            for m in re.finditer(r'mboss/mv/(?:glide|leap) \{t:(\d+)', ln):
                out |= set(range(t + 1, t + int(m.group(1)) + 1))
    return out


def check_trail(lab, key, scen, hits, wind_from=None):
    """hits = [(hit pattern tick, Swing, colour int, clip t0, its index in api.HITS)]"""
    cards, plays, hidden, other, end = replay(key, scen)
    last = max([c.kill or 0 for c in cards] + [end])
    rig = Rig(plays, hidden, last)
    def ends(u, bl):                                     # inside a cut the light may reach RADIUS from her chest, along the blade or leaning
        rad, i, s = max(((B.RADIUS.get((key, i), B.RADIUS.get(key)) or 0.0, i, s) for _h, s, _c, c0, i in hits if c0 + s.a <= u <= c0 + s.b),
                        default=(0.0, 0, None), key=lambda x: x[0])
        return B.beyond(bl, max(0.0, rad - math.dist(bl[1], B.REACH_FROM)), B.bow_of(key, i, s) if rad else None)
    taken = B.taken(key, [(h, s, c, None, i, c0) for h, s, c, c0, i in hits])
    body = [c for c in cards if not c.world]
    bands = [c for c in body if c.model.startswith('sw_band')]
    pieces = [c for c in body if c.model.startswith(('sw_fan', 'sw_quad'))]
    lines = [c for c in body if c.model.startswith('sw_tip')]
    STATS['lines'] = STATS.get('lines', 0) + len(lines)
    STATS['pieces'] += len(pieces)
    STATS['bands'] += len(bands)
    # --- removed
    check(not any(c.model in ('sw_path', 'sw_head') for c in cards) and not any(re.search(r'rlk_hr_sw[hlt]\b|core/sw/(aim|march|head)', ln) for _t, ln in other),
          f'{lab}: no card of round V\'s drawn path (path, head, target line, mark)')
    # --- life: nothing outlives the pattern; pieces fade and go; bands are killed
    def f0(c):
        return int(c.model[-1])

    def frames(c):
        return min(sum(stay(f) for f in range(f0(c), B.FRAMES)), (taken(c.o) or 999) - c.o) if c in pieces else B.LINE_LIFE

    def stay(f):                                         # the ticks a piece shows the picture f (in the patterns of phase 2 its threads hang longer)
        return B.LINGER.get(f, 1) if key in B.LINGER_KEYS else 1
    cut = [c for c in pieces + lines if c.cut and c.o + frames(c) < end - 1]
    check(not cut, f'{lab}: no trail card is left to the pattern\'s end ({end}) that should have gone before it', [(c.model, c.t) for c in cut][:3])
    bad, fast = [], fast_of(key)

    def in_swing(t):                                     # the sweep t -> t + 1 belongs to a cut
        return any(h[3] + h[1].a <= t and t + 1 <= h[3] + h[1].b for h in hits)
    for c in pieces + lines:
        o, n = c.o, frames(c)                            # it opens on o and shows a frame a tick, the last one on o + n - 1
        # a cut's pieces ride her model together to its last sweep, so that no step or turn of hers opens a gap between them
        e, dash = o, key not in ('a8', 'a13') and o in fast and o not in DIVES.get(key, ())
        plunge = PLUNGES.get(key, ())
        while c in pieces and e < o + B.FRAMES - f0(c) - 2 and (in_swing(e + 1) and (dash or e + 1 not in fast or e + 1 in plunge) or dash and e + 1 in fast):
            e += 1
            dash = dash or e in plunge
        def pic(d):                                      # the picture of its d-th tick: a piece's fill comes in halves (fanh) as long as it has one
            k = [f for f in range(f0(c), B.FRAMES) for _ in range(stay(f))][d] if c in pieces else d * B.LINE_FRAMES // B.LINE_LIFE
            return (c.model.replace('sw_fanh', 'sw_fan') if k >= B.FILL_FRAMES else c.model)[:-1] + str(k)
        want_ = {c.t: c.model, **{o + d: pic(d) for d in range(1, n) if (o + d < c.kill or not c.cut and o + d < o + n) and pic(d) != pic(d - 1)}}
        if (not c.cut and c.kill != o + n) or {t: m for t, m in c.models.items() if t < c.kill} != {t: m for t, m in want_.items() if t < c.kill} \
                or c.detach != e + 1 and not ((c.cut or o + n <= e + 1) and c.detach is None):
            bad.append(c)
    check(not bad, f'{lab}: every piece ({len(pieces)}) and line ({len(lines)}) rides her model to the end of its swing (a line: {B.RIDE_T} t), goes through '
          f'its frames tick by tick and is gone after the last', [(c.model, c.t, c.kill, sorted(c.models.items()), c.detach) for c in bad[:3]])
    # a client that reads two server ticks at once draws a card it does not know yet at its full size at once: a piece is made two ticks before it
    # opens, so that it opens with the blade then too (only the first of a trail, which opens with its band, is made one tick before: never while
    # she is hidden, never before the grab has landed)
    runs = {c.o for c in bands}
    early = [(c.model, c.t, c.o) for c in pieces + lines if c.o - c.t != (1 if c.o in runs else B.LEAD)]
    check(B.LEAD == 2 and all(c.o - c.t == 1 for c in bands) and not early, f'{lab}: every piece and line is made {B.LEAD} t before it opens (the first of a trail: 1 t)', early[:4])
    check(all(f0(c) == B.frame0(B.math.dist(rig.blade(c.o)[1], rig.blade(c.o + 1)[1])) for c in pieces if rig.blade(c.o) and rig.blade(c.o + 1)),
          f'{lab}: the faster the tip, the broader a piece begins (blade.frame0)')
    dull = [(c.model, c.t, round(look_up(c, c.keys[-1][2]), 2)) for c in pieces if look_up(c, c.keys[-1][2]) < 0.93]
    check(not dull, f'{lab}: every piece is lit in full, however it stands and wherever she looks', dull[:4])
    odd = seams(pieces, B.EYE_OF.get(key, B.EYE))
    STATS['seams'] = STATS.get('seams', 0) + len(odd)
    check(not odd, f'{lab}: of two neighbouring pieces the farther one lies on top (their overlap does not show)', odd[:4])
    # --- size
    check(all(c.keys[0][2][2] == (0.0, 0.0, 0.0) for c in bands) and all(c.keys[1][2][2][0] * B.RIB_CORE >= MIN_THICK - 1e-6 for c in bands if len(c.keys) > 1)
          and all(c.kill <= c.o + 1 for c in bands if len(c.keys) == 1), f'{lab}: the band is summoned with no size, its bright core then >= {MIN_THICK} b')
    thin = []
    for c in pieces:
        xf = c.keys[-1][2]
        ha = B.ARC_TAN if c.model.startswith('sw_fan') else 0.5
        l_, r_, o_, m_ = put(xf, (-ha, 0, 1)), put(xf, (ha, 0, 1)), put(xf, (0, 0, 0)), put(xf, (0, 0, 1))
        wall, chord, ribbon = xf[2][1] * B.RIB_CORE, math.dist(l_, r_), B.RIBBON * math.dist(o_, m_)
        if min(wall, chord, ribbon) < MIN_THICK - 1e-6:
            thin.append((c.t, round(wall, 3), round(chord, 3), round(ribbon, 3)))
    check(not thin, f'{lab}: every piece\'s rim wall, chord and bright ribbon >= {MIN_THICK} b', thin[:3])
    # --- ahead: every card point, at every instant of its life while it rides (her frame), where the blade has been
    worst, at, far = 0.0, '', 0.0
    for c in bands + pieces + lines:
        t_end = min(c.kill, c.detach if c.detach is not None else c.kill)
        k0 = c.t
        taus = [k0 + i / 4 for i in range(int((t_end - k0) * 4) + 1)]
        for tau in taus:
            if tau >= c.kill:
                continue
            xf = c.shown(tau)
            if min(xf[2][0], xf[2][2]) < 1e-6:
                continue                        # (no width yet: nothing drawn)
            sw = swept(rig, min(tau - 2.0, c.o - 1), tau, ends=ends)  # (since it opened: in her frame it lies still while it rides)
            if sw is None:
                worst, at = 99.0, f'{c.model} t{c.t} at {tau}: no blade shown'
                continue
            P = np.array(card_points(c, xf, c.model))
            dp = seg_dist(P, sw[0], sw[1])
            fu = swept(rig, tau + 0.05, tau + 1.5, ends=ends)
            raw = float(dp.max())
            if raw > STATS.get('beside', 0.0):
                STATS['beside'], STATS['beside_at'] = raw, f'{lab} {c.model} t{c.t} at {tau:.2f}'
            if raw > 0.3 and VERBOSE:
                print('   beside', lab, c.model, c.t, round(tau, 2), round(raw, 3))
            if fu is not None:
                df = seg_dist(P, fu[0], fu[1])
                dp = np.where(df < dp, dp, 0.0)        # ahead = off the way it has come AND nearer the way it is going
            else:
                dp = dp * 0.0                          # (the blade goes nowhere from here: she vanishes)
            d = dp.max()
            if c in bands and tau >= c.o and c.shown(tau)[2][0] > 0.01:
                bl = rig.blade(tau)
                if bl:
                    on = seg_dist(P, np.array([bl[0], bl[1]]), np.array([bl[1], ends(tau, bl)])).max()
                    STATS['band'] = max(STATS['band'], on)
                    if on > ON_BLADE_TOL:
                        worst, at = max(worst, 9.0), f'band t{c.t} at {tau}: {on:.3f} b off the blade'
            if c in pieces:
                far, d = max(far, d), d - AHEAD_CUT + AHEAD_TOL
            if d > worst:
                worst, at = d, f'{c.model} t{c.t} at {tau:.2f}'
    if max(worst, far) > STATS['ahead']:
        STATS['ahead'], STATS['ahead_at'] = max(worst, far), f'{lab} {at}'
    check(worst <= AHEAD_TOL, f'{lab}: nothing ahead of the blade - every point of the band and the pieces lies where the blade has '
          f'been at every instant (worst {worst:.3f} b, tol {AHEAD_TOL}; the pieces {far:.3f} b, tol {AHEAD_CUT}; the band on the blade within {ON_BLADE_TOL})', at)
    # --- present: the band on the blade from the trail's start (or the wind-up) through every follow-through
    alive = set()
    for c in bands:
        alive |= {c.t + i / 2 for i in range(int((c.kill - c.t) * 2))}
    first = min((c.o for c in bands), default=None)          # (summoned a tick early with no size)
    known = min((x for x in range(end + 1) if rig.blade(x) is not None), default=0)      # (before it: a blend from a pose not known here)
    hid = [(a, b) for a, b, f in GL.BODY_P1.get(key, ()) if f == 'gone']                    # (she is a ball of light: nothing of her is to be seen)
    for a, b in hid:
        on = [(c.o, c.kill) for c in bands if c.o < b and c.kill > a]
        check(not on, f'{lab}: no light on her blade while she is not to be seen ({a} - {b})', on[:3])
    for h, sw, col, c0, _i in hits:
        lo = max(first or 0, wind_from if wind_from is not None else c0 + sw.w)
        need = [lo + i / 2 for i in range(int((min(c0 + sw.b, end - 1) - lo) * 2) + 1)]
        miss = [x for x in need if x not in alive and rig.blade(x) is not None and not any(a <= x < b for a, b in hid)]
        check(first is not None and first <= max(c0 + sw.w, known) and not miss,
              f'{lab} hit@{h}: the trail is on the blade from its wind-up ({c0 + sw.w}; the trail from {first}) to the end of its '
              f'follow-through ({c0 + sw.b})', miss[:4])
    # --- colour
    hs = sorted(hits, key=lambda x: x[0])

    def want(t):                               # (a swing keeps its own hit's colour to its end: 12-22f)
        own = next((h for h in hs if h[3] + h[1].a <= t and t + 1 <= h[3] + h[1].b), None)
        return (own or next((h for h in hs if h[0] >= t + 1), hs[-1]))[2]
    badc, stray = [], []

    def hot(t):
        return any(h[3] + h[1].a <= t and t + 1 <= h[3] + h[1].b for h in hs)
    for c in pieces + lines:
        t = c.o - B.LAG                       # the sweep t -> t + 1 opens on t + LAG
        if hot(t) != (c in pieces):
            stray.append((c.model, c.t))
        if c.col != want(t):
            badc.append((c.t, hex(c.col or 0), hex(want(t))))
    for c in bands:
        for t, col in c.cols.items():
            k = t if t > c.t else c.o
            past = next((h[2] for h in reversed(hs) if h[0] <= k), None)
            if col != want(k) and (hot(k) or col != past):       # (the faint light after a cut may keep that cut's colour)
                badc.append(('band', t, hex(col or 0), hex(want(k))))
            if (hot(k) or want(k) != B.COL['P']) != (c.models[t] != 'sw_band'):
                stray.append((c.models[t], t))
    check(not badc, f'{lab}: the trail has the colour of the swing\'s own hit to its end, between the swings the next hit\'s (white-rimmed '
          'parryable, the flash colour unparriable)', badc[:3])
    check(not stray, f'{lab}: a swept piece only inside a hit\'s swing, before and after it the thin line of the tip; the bright light on the blade '
          'inside it and, before a cut that cannot be parried, for the whole wind-up', stray[:4])
    # --- ribbons and waves
    ribs = [c for c in cards if c.world and re.match(r'sw_rib_[pyvb]0$', c.model) and B.TR_GROW in c.tags]
    waves = [c for c in cards if c.world and B.TR_NEW in c.tags]
    STATS['ribs'] += len(ribs)
    STATS['waves'] += len(waves)
    for c in ribs:
        grows = sorted(t for t, ln in other if ln.endswith('core/sw/rib') and c.t < t <= (c.kill or 999))
        check(bool(grows) and grows[0] == c.t + 1 and c.keys[0][2][2][2] == 0.0 and c.keys[0][2][2][0] * B.RIB_CORE >= MIN_THICK - 1e-6,
              f'{lab}: the ribbon born at {c.t} starts with no length at her hand and grows from the next tick on (to the hand\'s place '
              f'one tick back: core/sw/rib)', grows[:2])
    for c in waves:
        check(re.match(r'sw_wave_[pyvb]0$', c.model) and any(c.t == h for h, *_r in hits) and c.kill == c.t + B.WAVE_LIFE and c.keys[0][2][2][0] * B.RIB_CORE >= MIN_THICK - 1e-6,
              f'{lab}: the struck line born at {c.t} appears ON a hit tick (never before) and is gone {B.WAVE_LIFE} t later')
    STATS['cards_max'] = max(STATS['cards_max'], max((sum(1 for c in cards if c.t <= t < (c.kill or 999)) for t in range(end + 1)), default=0))
    return cards


# ----------------------------------------------------------------------------- P1 / P2
def lead_rule(first):
    return B.LEAD_FIRST if first else B.LEAD_CHAIN


def rule_colour(key, idx):
    """The colour the rule asks of the trail of api.HITS[key][idx]: the white rim (COL['P']) for a hit that a parry stops, else the colour of the last
    flash that told it (api.FLASH_AT; a hit of a group without a flash of its own: the group's first) - read from the tables here, not
    from blade.colour_of"""
    if api.HITS[key][idx][6] == 'P':
        return B.COL['P']
    own = api.FLASH_AT[key].get(idx) or [v for v in api.FLASH_AT[key].values() if v][0]
    return {'yellow': 0xFFE14A, 'purple': 0xD68BFF, 'blue': 0x5AA8FF}[own[-1][0]]


def hits_of(key, scen):
    out, seen, prev = [], set(), None
    for i, row in enumerate(api.HITS[key]):
        clip, ev = row[0], row[1]
        ph = api.HIT_PH.get(key, {}).get(i)
        if (clip, ev) in seen or (ph is not None and ph != scen['#ph_n']) or (clip == 'q_air' and not scen.get('#q_hit')):
            continue
        seen.add((clip, ev))
        t0 = api.Q_AIR_T0 if clip == 'q_air' else 0
        h = t0 + api.ev(clip, ev)
        first = prev is None or h - prev > 24 or key == 'ult'
        out.append((i, clip, ev, h, t0, row[6], first))
        prev = h
    return out


PH = api.PH
for key in api.P1 + tuple(k for k in api.P2 if k not in api.GAUNTLETS):
    if not api.HITS.get(key):
        continue
    scens = [dict({'#ph': PH['p1'], '#ph_n': 1})] if key in api.P1 else [dict({'#ph': PH['p2'], '#ph_n': 2})]
    if key == 'rings':
        scens.append(dict({'#ph': PH['p2'], '#ph_n': 2}))
    if key == 'q':
        scens = [dict({'#ph': PH['p2'], '#ph_n': 2, '#q_hit': 1}), dict({'#ph': PH['p2'], '#ph_n': 2, '#q_hit': 0})]
    for scen in scens:
        lab = f'{key} P{scen["#ph_n"]}' + ('' if '#q_hit' not in scen else (' grab landed' if scen['#q_hit'] else ' grab missed'))
        hs = hits_of(key, scen)
        trail_hits = []
        for idx, clip, ev, h, t0, par, first in hs:
            sw = B.swing_of(clip, ev)
            if key != 'a3s' and (clip, ev) != ('q_grab', 'grab'):
                lead = sw.h - sw.w
                check(lead >= lead_rule(first), f'{lab} {clip}.{ev}@{h}: the wind-up is reached {lead} t before the hit and held '
                      f'(rule {lead_rule(first)}; swing {sw.a}-{sw.b})')
            # (rings in P1: the pattern ends 10 t after r4, r5 is P2's)
            trail_hits.append((h, sw, rule_colour(key, idx), t0, idx))
        if key == 'q' and not scen['#q_hit']:
            trail_hits = trail_hits[:1]
        check_trail(lab, key, scen, trail_hits)

# ----------------------------------------------------------------------------- the gauntlets
for key in api.GAUNTLETS:
    rows = [r for r in api.SCRIPTS[key] if r[0] >= 0 and r[2]]
    cut_rows = [r for r in rows if r[1].startswith('A8.') and r[1] not in ('A8.T', 'A8.9')]

    def shown(tau):
        """(clip, clip tick) the rig shows at pattern tick tau (the clip started last; held past its end)"""
        r = [x for x in rows if x[0] <= tau]
        if not r:
            return None
        c = r[-1][2]
        return c, min(api.CLIPS[c][0], tau - r[-1][0])
    hits = []
    for t, step, clip, _c in cut_rows:
        s = t + api.ev(clip, 'hit')
        lab = f'{key} {step} {clip}@{s}'
        sw = B.swing_of(clip, 'hit')
        tau = t + sw.a if sw.a >= 3 else t - 1
        cc = shown(tau)
        ref_b, ref_t = T[cc[0]]['b'][cc[1]], T[cc[0]]['t'][cc[1]]
        check(math.dist(ref_t, sw.T[sw.h]) >= 0.8, f'{lab}: the wind-up holds the blade away from where the cut lands ({math.dist(ref_t, sw.T[sw.h]):.2f} b)')
        while tau - 1 >= 0:
            cc = shown(tau - 1)
            if not cc or not T[cc[0]]['on'][cc[1]]:
                break
            if math.dist(T[cc[0]]['t'][cc[1]], ref_t) > B.WIND_TOL or math.dist(T[cc[0]]['b'][cc[1]], ref_b) > B.WIND_TOL:
                break
            tau -= 1
        lead = s - tau
        check(lead >= B.LEAD_CHAIN, f'{lab}: the wind-up pose is shown {lead} t before the cut and held (rule {B.LEAD_CHAIN}: a gauntlet cut is a chain hit)')
        hits.append((s, sw, B.COL['P'], t, None))
    dive = [r for r in rows if r[1] == 'A8.9'][0]
    hj = dive[0] + api.ev('g_dive', 'hit')
    check(hj == api.JUDGE_T[key], f'{key}: the dive ends on the judge tick')
    check(hj - dive[0] >= 12, f'{key}: the dive reappears {hj - dive[0]} t before the judge (>= 12: nothing hits from an empty screen)')
    hits.append((hj, B.Swing('g_dive', api.ev('g_dive', 'hit')), B.COL['purple'], dive[0], None))
    # the trail must be on the blade from where it can be known: a cut whose clip starts from a shown pose (not after a vanish)
    cards = check_trail(f'{key} (G)', key, {'#ph': PH[key], '#ph_n': 2, '#gres': 1}, [h for h in hits], wind_from=None)
    # the station: nothing at the station before she is there (round V's standing path is gone)
    st = [c for c in cards if 'rlk_hr_gst' in getattr(c, 'where', '')]
    check(not st, f'{key}: no trail card stands at a cut\'s station (round V drew the cut there before she came)')

# ----------------------------------------------------------------------------- the scenes: the light of the player's stand-in
# the cuts of the counter scene (seq.actor_cut): {uid: (sequence, its clip, the ticks of its hit)}; the last duel has none: its blades meet, and
# the light of that is on the screen (rlk:clash_*)
SCENE_CUTS = {'rc1': ('repel', api.ev('repel', 'cut1')), 'rc2': ('repel', api.ev('repel', 'cut2'))}
_act = json.loads(api.ACTOR_MANIFEST.read_text(encoding='utf-8'))


def actor_blade(clip, u):
    """the blade in the hand of the player's stand-in at the float tick u, in the frame of a display on the stage's origin (+x = its left)"""
    k, sw = _act['clips'][clip]['tick'], _act['sword']
    t = min(int(u), len(k['hilt']) - 2)
    h, q = ([a + (b - a) * (u - t) for a, b in zip(k[n][t], k[n][t + 1])] for n in ('hilt', 'tip'))
    d = B.unit(B.sub(q, h))
    return [(-v[0], v[1], v[2]) for v in (B.add(h, B.mul(d, sw['blade_root'])), B.add(h, B.mul(d, sw['hilt_to_tip'])))]


for uid, (scene, hit) in SCENE_CUTS.items():
    made, opened, gone, odd = {}, {}, {}, []
    for f in sorted((MOD / 'seq' / scene / 'k').glob('*.mcfunction'), key=lambda f: int(f.stem)):
        t = int(f.stem)
        for ln in f.read_text().splitlines():
            m = re.search(rf'rlk_hr_tr_{uid}_(\d+)', ln)
            if not m or ln.startswith('#'):
                continue
            g, i = int(m.group(1)), re.search(r'rlk_hr_tr_i(\d+)', ln)
            if ' run summon minecraft:item_display ~ ~ ~ ' in ln:
                made[g, int(i.group(1))] = (t, look_of(ln), xf_of(ln))
            elif ' run data merge entity @s {start_interpolation:0' in ln:
                opened[g, int(i.group(1))] = (t, xf_of(ln))
            elif ln.startswith('kill @e['):
                gone[g] = t
            elif not ln.startswith('item modify entity @e[') and ' run tp @e[' not in ln:
                odd.append(ln[:120])
    lab = f'scene {scene}: the light of the player\'s cut at {hit}'
    check(made and set(made) == set(opened) and {g for g, _ in made} == set(gone) and not odd, f'{lab}: every piece is made, opened and taken away',
          (sorted(set(made) ^ set(opened)), sorted(gone), odd[:2]))
    late = [(k, made[k][0], opened[k][0], gone[k[0]]) for k in opened
            if not (opened[k][0] == k[0] and made[k][0] <= k[0] - B.LEAD and k[0] < gone[k[0]] <= k[0] + B.FRAMES and made[k][2][2][0] == 0)]
    check(not late, f'{lab}: made with no size {B.LEAD} t before it opens, gone within {B.FRAMES} t', late[:3])
    check(all(m[1][1] == B.COL['blue'] for m in made.values()), f'{lab}: the blue-white of the player\'s own light, not her magenta', {m[1][1] for m in made.values()})
    ways = {g: [np.array(x) for x in zip(*(actor_blade(scene, g + v / 20) for v in range(21)))] for g, _ in opened}
    way = max((float(seg_dist(np.array(card_points(None, xf, made[k][1][0])), *ways[k[0]]).max()), k) for k, (t, xf) in opened.items())
    check(way[0] <= 0.065, f'{lab}: every piece lies where the player\'s own blade passed on that tick', way)
    swift = max(range(hit - 4, hit + 5), key=lambda t: math.dist(actor_blade(scene, t)[1], actor_blade(scene, t + 1)[1]))
    check(any(g == swift for g, _ in opened), f'{lab}: the blade\'s fastest tick has its light', (swift, sorted({g for g, _ in opened})))

# ----------------------------------------------------------------------------- the clock, the core
bad = []
for p in MOD.rglob('*.mcfunction'):
    rel = p.relative_to(MOD).as_posix()
    if rel.startswith(('fx/', 'rig/')):
        continue
    txt = p.read_text()
    # round W integration: lane WC's sequence starts / skips kill the fight's blade cards (seq.KILL_FIGHT_FX: `kill @e[...,tag=rlk_hr_sw]`),
    # a clean-up on a sequence's first tick, not a trail command; only the other lines naming the trail's tags count here
    drawn = [l for l in txt.split('\n') if ('rlk_hr_tr' in l or 'rlk_hr_sw' in l) and not l.startswith('#')
             and not re.search(r'(?:^|\brun )kill @e\[', l)]
    if drawn and not re.match(r'p/\w+/(k/\d+|start|tick|cancel|fail)$|seq/(repel|ending)/k/\d+$|core/sw/|core/pp$|core/pat_end$|core/g/end$|tick$|ult/fail60$|g/', rel[:-11]):
        bad.append(rel)
    if ('rlk_hr_tr' in txt or 'rlk_hr_sw' in txt) and 'schedule ' in txt:
        bad.append(rel + ' (schedule)')
check(not bad, 'clock: every trail command sits in a pattern-tick file (a pure function of #pt hr; in a scene of #sq hr; no schedule)', str(bad[:5]))
rt = ''.join((MOD / f'core/sw/{n}.mcfunction').read_text() for n in ('rib', 'rib1'))
check('gametime' not in rt and 'schedule' not in rt, 'clock: the ribbon\'s run-time part reads no game time')
check(not any((MOD / f'core/sw/{n}.mcfunction').exists() for n in ('aim', 'march', 'head')), 'removed: round V\'s target line run-time files are gone')
hook = (MOD / 'tick.mcfunction').read_text().splitlines()
check(hook[-2] == B.RIDE_CMD and hook[-3].endswith('rig/tick'), 'the fight hook rides the trail\'s cards to her model right after rig/tick', hook[-3:])
# 12-22f: a riding card is summoned with no glide and gets it once it stands on her model (a glide from the summon on let a piece swing in from
# the south when the client read two server ticks in one of its own)
new, bare = [], []
for p in sorted((MOD / 'p').rglob('*.mcfunction')):
    ls = p.read_text().split('\n')
    riding = [ln for ln in ls if 'summon minecraft:item_display' in ln and f'"{B.TR_RIDE}"' in ln]
    new += [ln for ln in riding if 'teleport_duration:0,' not in ln or f'"{B.TR_SEAT}"' not in ln]
    new += [ln for ln in ls if 'summon' in ln and f'"{B.TR_SEAT}"' in ln and ln not in riding]
    # the mark stands under every condition the summons stand under
    heads = {ln[:ln.index('summon ')] for ln in riding}
    marks = {ln[:ln.index('scoreboard ')] for ln in ls if ln.endswith(f'scoreboard players set {B.SEAT_FP} hr 1')}
    if heads != marks:
        bare.append((str(p.relative_to(MOD)), heads ^ marks))
seat = [ln for ln in (MOD / 'core/sw/seat.mcfunction').read_text().splitlines() if ln[:1] not in ('', '#')]
check(not new and not bare and hook[-1] == B.SEAT_CMD == f'execute if score {B.SEAT_FP} hr matches 1 run function {api.NS}core/sw/seat' and seat == [
    f'execute as @e[type=minecraft:item_display,tag={B.TR_SEAT}] run data modify entity @s teleport_duration set value 1',
    f'tag @e[type=minecraft:item_display,tag={B.TR_SEAT}] remove {B.TR_SEAT}', f'scoreboard players set {B.SEAT_FP} hr 0'],
      'a new riding card has no glide until it stands on her model (core/sw/seat, right after the ride)', (new[:1], bare[:3], hook[-1], seat))
pp = (MOD / 'core/pp.mcfunction').read_text()
pe = (MOD / 'core/pat_end.mcfunction').read_text()
ge = (MOD / 'core/g/end.mcfunction').read_text()
check(all(x in pp for x in B.stop_lines()) and all(x in pe and x in ge for x in B.end_lines()),
      'a perfect parry\'s flinch stops the trail (the band goes, the rest fades); the pattern\'s / gauntlet\'s end takes what is left')
pre, st = ([ln for ln in (MOD / f'p/mx/{n}.mcfunction').read_text().splitlines() if ln[:1] not in ('', '#')] for n in ('pre', 'start'))
back = [i for i, ln in enumerate(st) if ln.endswith('p/mx/retreat')]
first = min(i for i, ln in enumerate(st) if 'rig/play/' in ln or '"rlk_hr_tr"' in ln)
check(pre[-3:] == ['execute if score #mx_pre hr matches 1.. run return 0', 'scoreboard players set #mx_pre hr -1', f'function {api.NS}p/mx/start']
      and len(back) == 1 and st[back[0]].startswith('execute unless score #mx_pre hr matches -1 ') and back[0] < first
      and 'scoreboard players set #mx_pre hr 0' in st[back[0] + 1:], 'mx: after its leap back the pattern starts as it does from afar (its tick 0 opens the light on her blade), and does not leap again', (pre[-3:], st[:first]))
red = [ln for f in MOD.rglob('*.mcfunction') for ln in f.read_text().splitlines() if 'core/hit_fx' in ln and ln[:1] != '#']
check(len(red) == 2 and all(ln == f'execute if score #mbHitEv mb matches 1.. unless score #parT tmp matches 1..3 run function {api.NS}core/hit_fx' for ln in red),
      'the red cut on the player comes only from a hit that was neither blocked nor parried', red)
rib = (MOD / 'core/sw/rib.mcfunction').read_text().splitlines()
check(rib[-2].startswith('execute as @e[type=minecraft:item_display,tag=rlk_hr_trg] at @s facing entity @e[type=minecraft:marker,tag=rlk_hr_trt')
      and rib[-1] == 'tp @e[type=minecraft:marker,tag=rlk_hr_trt,limit=1] ~ ~ ~',
      'the ribbon grows to the marker (the hand\'s place one tick back) BEFORE the marker comes to the hand\'s place now: never ahead of her')
rib1 = [ln for ln in (MOD / 'core/sw/rib1.mcfunction').read_text().splitlines() if ln[:1] not in ('', '#')]
steep = [ln for ln in rib1 if 'custom_model_data' in ln]
check(rib1[0] == 'tp @s ~ ~ ~ ~ ~' and rib1[1:3] == steep and [re.search(r'x_rotation=([-0-9.]+)\].*floats:\[([0-9])f\]', ln).groups() for ln in steep]
      == [('45..90', '1'), ('-90..-45', '2')], 'a ribbon that turned steeply down / up shows the look that is lit for it (the kit\'s sw_rib item)', steep)

print(f'test_blade: worst point of a trail card ahead of the blade {STATS["ahead"]:.3f} b ({STATS["ahead_at"]}); beside its way at most '
      f'{STATS.get("beside", 0):.3f} b ({STATS.get("beside_at", "")}); the band off the blade '
      f'{STATS["band"]:.3f} b; {STATS["bands"]} bands, {STATS["pieces"]} pieces, {STATS.get("lines", 0)} lines, {STATS["ribs"]} ribbons, {STATS["waves"]} waves; at most '
      f'{STATS["cards_max"]} trail cards alive in a pattern')
print(f'test_blade: {N[0] - len(FAILS)}/{N[0]} passed' + (f', {len(FAILS)} FAILED' if FAILS else ''))
sys.exit(1 if FAILS else 0)
