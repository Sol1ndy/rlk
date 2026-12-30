"""Scene h, 0 .. 250: the last fight. 라이덴 with the great sword and the five hands, far off to the north; what she thrusts into the vortex before her comes out of others round the player. There is one sword: it is always gone at her side while
it is out at his (tools/raiden/clips3/p3_h1.mjs, STABS; tools/story/h1.json, blades: tick, vortex, point).

  0-43   the ring, once round the clock            43-73   the ninth, and one from behind him: 홍련; back to back           73-107  the two run at 라이덴 between the vortices
  107-146 three swords                              146-166 she goes into a vortex and falls out of the air   166-204 her last thrust, and he goes in along it
  204-226 out of the one before her, his cut       226-250 the point sinks into the water; the last poses are the first ones of scene_h2.py

Most cameras stand west of them (x < 280.5): 라이덴 is on the left, the two are on the right."""
import json
import math
from pathlib import Path

from . import api
from .engine import W

X, Y = 280.5, 201.0
PLACES = json.loads(Path(__file__).with_name('h1.json').read_text())
BLADES = {t: (tuple(v), tuple(p)) for t, v, p in PLACES['blades']}
RING, ROW, BACK, LAST = (12, 17, 22, 26, 30, 34, 38, 41, 44), (79, 83, 87, 94, 98, 102), 48, 183
RIFT, FRONT = (X - .15, 202.75, 443.65), (X, 202.62, 443.5)            # the vortex before her, in the fight and at the end
OVER = (281.5, Y, 440.9)                                               # under the place where she falls out of the air
ABOVE = (281.5, 207.3, 440.7)                                           # the vortex she falls out of
IN, TOP, NINTH, ROUND, RUSH, AFTER, MEET, LOCKED, TWO, STAND, UP, FAR, BREAST, ALONG, OUT, END, STILL = 10, 22, 43, 55, 73, 90, 107, 118, 129, 139, 149, 166, 181, 188, 204, 226, 237      # the cuts
BEHIND, LOCK, SWEEP, CROSS, FALL, HIT = 46, 118, 134, 142, 157, 219
THROUGH = 209                                                         # here he is out of her own vortex
PLANE = (api.PLANE_C, 0.0)


def build(sc):
    ways(sc)
    shots(sc)
    rifts(sc)
    steel(sc)
    water(sc)
    sounds(sc)


# ---- who is where ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def line(t):
    rows = PLACES['hr']
    i = max(k for k in range(len(rows) - 1) if k == 0 or rows[k][0] <= t)
    a, b = rows[i], rows[i + 1]
    u = max(0, min(1, (t - a[0]) / (b[0] - a[0])))
    return [p + (q - p) * u for p, q in zip(a[1:], b[1:])]


def her_way(t):
    """홍련's place and heading (the same as `way` in tools/scarlet_op_h1.mjs)"""
    side = (lambda k: max(FAR, k)) if t >= FAR else (lambda k: min(FAR - 1, k))
    return tuple((a + 2 * b + c) / 4 for a, b, c in zip(*(line(side(t + d)) for d in (-1, 0, 1))))


def ways(sc):
    sc.post(0, None, 'op_air', 'air')                                                        # the colours of the place, to the end of the scene
    sc.av.show(0, api.H_AV, 'op_h1')
    for t, seen in ((OUT, False), (THROUGH, True)):                                          # between the two vortices he is nowhere: his parts are out of sight, the clip goes on
        sc.av.seen.append((t, seen))
        sc.at(t, sc.av.parts(f'view_range:{2 * seen}f'))
    sc.rd.show(0, PLANE, 'p3_h1')
    sc.rd.put(150, (OVER, 0.0))                                                              # (nothing of her is there at that tick: it is all in the vortex)
    sc.rd.put(FAR, PLANE)
    sc.rd.away.append((149, 152))
    sc.at(149, *sc.rd._on('function rlk:boss/raiden/rig3/hide'))
    sc.at(152, *sc.rd._on('function rlk:boss/raiden/rig3/unhide'))
    came = BEHIND - 1
    *p, yaw = her_way(came)
    sc.hr.show(came, (tuple(p), yaw), 'op_h1')
    look = 'function rlk:boss/scarlet/rig/look/form/'
    for t, form in ((came, 'fade1'), (came + 1, 'normal')):
        sc.at(t, *sc.hr._on(look + form))
    for a, b in ((came, FAR - 1), (FAR, 249)):
        sc.hr.move(a, b, [(t, *her_way(t)[:3]) for t in range(a, b + 1)], lambda t: her_way(t)[3])


# ---- cameras ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def jolt(t, k):
    """what a blow at tick t does to the lens: k degrees"""
    return (t - 1, 0, 0), (t + 1, .05 * k, k), (t + 3, -.02 * k, -.45 * k), (t + 5, 0, 0)


def shots(sc):
    keys = lambda *rows: [(t, W(*a), W(*b)) for t, a, b in rows]
    # 0-10 she drives the sword into the vortex before her, two of her black hands into two others
    sc.shot(0, keys((0, (277.5, 201.75, 443.45), (280.2, 202.6, 441.75)), (IN, (277.75, 201.8, 443.6), (280.2, 202.55, 442.1))), 'she thrusts', jolt=jolt(7, .5))
    # 10-22 low beside him: the first comes out of the air before his face, the second at his hip; the others open round him
    sc.shot(IN, keys((IN, (277.35, 201.45, 458.75), (280.55, 202.35, 460.1)), (TOP, (277.25, 201.45, 459.1), (280.7, 202.25, 460.3))), 'out of the air', soft=4, jolt=(*jolt(12, .6), *jolt(17, .5)))
    # 22-43 from above: the ring, one after the other round the clock; the lens sinks and goes along with them
    sc.shot(TOP, keys((TOP, (279.7, 207.5, 464.4), (280.5, 201.7, 460.95)), (32, (280.9, 206.6, 464.45), (280.5, 201.75, 460.95)), (NINTH, (282.0, 205.6, 464.1), (280.5, 201.8, 460.95))), 'the ring')
    # 43-55 low, from the west: the ninth he takes with both hands, and it holds him; behind him one more opens; who stands there
    sc.shot(NINTH, keys((NINTH, (277.25, 201.55, 461.2), (280.5, 202.35, 460.85)), (BEHIND, (277.3, 201.55, 461.25), (280.55, 202.35, 461.05)), (ROUND, (277.55, 201.55, 461.35), (280.6, 202.25, 461.45))), 'from behind', soft=4, jolt=(*jolt(44, .9), *jolt(BACK, 1.0)))
    # 55-73 half round the two, low, slowly
    r, m = 2.75, (X, 461.33)
    orbit = lambda t, a, h=201.5: (t, (m[0] - r * math.cos(math.radians(a)), h, m[1] + r * math.sin(math.radians(a))), (m[0], 202.12, m[1]))
    sc.shot(ROUND, keys(*(orbit(ROUND + 18 * i / 6, 8 + 164 * (.55 * i / 6 + .45 * (3 * (i / 6) ** 2 - 2 * (i / 6) ** 3))) for i in range(7))), 'back to back')
    # 73-90 before the two: the lens goes back over the water, blades from both sides
    z = lambda t: 460.2 - .385 * (t - 78)
    sc.shot(RUSH, keys((RUSH, (280.95, 201.5, 457.6), (281.0, 202.15, 461.0)), (78, (281.0, 201.5, z(78) - 3.5), (281.05, 202.1, z(78))), (AFTER, (281.3, 201.5, z(AFTER) - 3.45), (281.05, 202.1, z(AFTER)))), 'the run', soft=4, jolt=(*jolt(79, .5), *jolt(83, .5), *jolt(87, .5)))
    # 90-107 behind them: 라이덴 at the end of the lane
    sc.shot(AFTER, keys((AFTER, (281.1, 202.35, z(AFTER) + 3.3), (280.95, 202.15, z(AFTER) - 3)), (MEET, (281.2, 202.15, z(MEET) + 2.8), (280.85, 202.3, z(MEET) - 3))), 'the lane', soft=4, jolt=(*jolt(94, .5), *jolt(98, .5), *jolt(102, .5)))
    # 107-118 from the east (over the back of the shot before, so 라이덴 is on the right here and in the next), low: the leap through the picture
    sc.shot(MEET, keys((MEET, (285.1, 201.5, 444.4), (280.9, 202.75, 444.7)), (LOCKED, (284.8, 201.5, 443.2), (280.9, 202.65, 443.7))), 'the leap', soft=4)
    # 118-129 the same way, near: two blades on hers
    sc.shot(LOCKED, keys((LOCKED, (283.95, 201.95, 441.75), (280.9, 202.4, 443.25)), (TWO, (284.15, 201.95, 442.0), (281.0, 202.35, 443.35))), 'the lock', soft=4, jolt=jolt(LOCK, 1.4))
    # 129-139 over their shoulders: the wide cut over the water, he is under it and 홍련 over it
    sc.shot(TWO, keys((TWO, (279.7, 204.3, 447.6), (280.75, 201.85, 442.9)), (STAND, (280.1, 203.9, 447.2), (280.6, 201.95, 442.9))), 'the wide cut', soft=4, jolt=jolt(SWEEP, .6))
    # 139-149 low, from the west: the one that comes back stops on both their swords; 라이덴 goes backwards into the air
    sc.shot(STAND, keys((STAND, (277.75, 201.6, 444.5), (280.7, 202.45, 443.0)), (UP, (277.6, 201.65, 444.35), (280.6, 202.45, 442.4))), 'crossed', soft=4, jolt=jolt(CROSS, 1.2))
    # 149-166 before the two: nobody there; up, and down with her; the lens goes after the one who is thrown
    sc.shot(UP, keys((UP, (276.5, 201.4, 441.5), (281.0, 203.2, 443.0)), (152, (276.5, 201.35, 441.5), (281.15, 204.7, 442.1)), (154, (276.5, 201.35, 441.5), (281.2, 204.1, 442.4)), (FALL, (276.55, 201.4, 441.55), (281.3, 202.55, 443.2)), (161, (276.6, 201.45, 442.3), (281.8, 202.1, 445.2)), (FAR, (276.7, 201.5, 443.2), (282.0, 201.9, 446.8))),
            'out of the air again', soft=5, jolt=jolt(FALL, 2.0))
    # 166-181 her whole figure from the side, all five hands; the lens all but stands
    sc.shot(FAR, keys((FAR, (276.7, 201.75, 441.9), (280.5, 202.45, 441.25)), (BREAST, (277.1, 201.75, 442.0), (280.5, 202.4, 441.45))), 'five hands', soft=4, jolt=jolt(180, .9))
    # 181-188 at his breast: it goes past him along his blade
    sc.shot(BREAST, keys((BREAST, (278.35, 202.1, 455.0), (280.8, 202.2, 455.2)), (185, (278.4, 202.15, 455.05), (280.8, 202.25, 455.2)), (ALONG, (278.5, 202.2, 455.1), (280.8, 202.27, 455.2))), 'past his breast', soft=4, jolt=jolt(LAST, 1.0))
    # 188-204 behind him, over the steel: 라이덴 far off drives it into the one vortex, here it is out of the other; he goes along it and in
    sc.shot(ALONG, keys((ALONG, (278.8, 203.15, 457.7), (280.75, 202.1, 454.9)), (OUT, (279.05, 203.05, 457.25), (280.65, 202.1, 454.1))), 'along it', soft=4, jolt=jolt(191, .5))
    # 204-226 from the other side (he has gone through), low beside her hands: she feels it; something comes out of her own vortex, he is over her; the cut
    sc.shot(OUT, keys((OUT, (283.55, 201.5, 442.6), (280.5, 202.45, 442.0)), (208, (283.5, 201.5, 442.6), (280.5, 202.55, 442.1)), (213, (283.35, 201.45, 442.65), (280.5, 203.1, 442.1)), (217, (283.3, 201.45, 442.65), (280.5, 203.05, 441.9)), (222, (283.3, 201.45, 442.6), (280.5, 202.4, 441.6)), (END, (283.2, 201.45, 442.55), (280.5, 202.35, 441.6))), 'out of her own', soft=4, jolt=jolt(HIT, 2.2))
    # 226-237 before her, low: he slides away from her, out of the picture; one hand after the other falls, the point goes into the water
    sc.shot(END, keys((END, (277.0, 201.5, 445.5), (280.75, 202.35, 442.05)), (232, (277.2, 201.5, 445.3), (280.4, 202.05, 441.4)), (STILL, (277.35, 201.5, 445.15), (280.35, 201.9, 441.35))), 'nothing holds', soft=4)
    # 237-250 behind the two: he comes up, 홍련 beside him; the rings run out
    sc.shot(STILL, keys((STILL, (276.6, 201.55, 449.9), (280.8, 202.1, 443.9)), (250, (276.95, 201.5, 449.45), (280.75, 202.05, 443.8))), 'silence', soft=4)
    sc.lens((0, 'half'), (TOP, 'full'), (NINTH, 'half'), (AFTER, 'full'), (MEET, 'half'), (TWO, 'full'), (STAND, 'half'), (END, 'full'))


# ---- the vortices ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def rift(sc, t, at, to, until):
    """a vortex in the place `at` that looks to the point `to`: open 4 ticks after t, closed 4 after `until`"""
    p = lambda v: ' '.join(f'{x:.2f}' for x in v)
    sc.at(t, f'execute positioned {p(at)} facing {p(to)} run function rlk:boss/raiden/fx/p3/vortex {{t:{until - t}}}')


def rifts(sc):
    x, y, z = api.PLANE_C
    hers = lambda at, to, t, until: rift(sc, t, (x + at[0], y + at[1], z + at[2]), (x + to[0], y + to[1], z + to[2]), until)
    # hers: before her, over her head and at her right side. (Open before the scene begins: the fight has just stopped in the middle of it)
    hers((-.15, 1.75, 3.15), (-1.55, 1.75, 0), 0, 104)          # (turned 24 degrees towards the lens of the first shot, which stands beside it)
    hers((-.05, 4.35, .05), (-.12, 3.15, -.6), 0, 105)
    hers((-1.75, 2.05, .25), (-.44, 2.17, -.6), 0, 104)
    for i, t in enumerate(RING):
        rift(sc, (5, 9, 12, 14, 16, 18, 20, 22)[i] if i < 8 else 39, *BLADES[t], (30, 32, 34, 36, 38, 40, 43, 45, 55)[i])
    rift(sc, 41, *BLADES[BACK], 53)
    for t in ROW:
        rift(sc, t - 11, *BLADES[t], t + 5)
    # she goes backwards into one, comes out of one over them
    hers((0, 1.75, -1.55), (0, 1.75, 3), 143, 150)
    rift(sc, 146, ABOVE, (OVER[0], Y, ABOVE[2] + .1), 156)
    # the last one: before her, and before his breast
    hers((0, 1.62, 3.0), (0, 1.62, 0), 167, 216)
    rift(sc, 177, *BLADES[LAST], 206)


# ---- steel, lightning, petals --------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def mix(a, b, u):
    return tuple(p + (q - p) * u for p, q in zip(a, b))


def touch(t, who, on=None):
    """where the blade of `who` lies on the steel out of the vortex, or on 라이덴's own"""
    a, b = who.joint(t, 'guard'), who.joint(t, 'tip')
    c, d = BLADES[on] if on else (on_rd(t, 'butt'), on_rd(t, 'tip'))
    pairs = ((mix(a, b, i / 24), mix(c, d, j / 48)) for i in range(25) for j in range(49))
    p, q = min(pairs, key=lambda v: math.dist(*v))
    return mix(p, q, .5)


RD = None


def on_rd(t, name):
    return RD.joint(t, name)


def aim(a, b):
    """yaw and pitch from a to b"""
    x, y, z = (q - p for p, q in zip(a, b))
    return math.degrees(math.atan2(-x, z)), -math.degrees(math.atan2(y, math.hypot(x, z)))


def steel(sc):
    global RD
    RD, fx = sc.rd, sc.fx
    for t, level in ((0, 'high'), (104, 'low'), (112, 'high'), (147, 'off'), (152, 'high'), (160, 'low'), (170, 'high'), (HIT, 'off')):
        sc.rd.volt(t, level)
    out = lambda t, name: fx(t - 3, name, BLADES[t][0], *aim(*BLADES[t]))
    for t in (*RING[:-1], BACK, *ROW):
        out(t, 'h1_flat' if TOP <= t < NINTH else 'h1_thrust')
        fx(t - 2, 'h1_mouth', BLADES[t][0], *aim(*BLADES[t]))
    out(44, 'h1_hold')
    out(LAST, 'h1_last')
    for t in (44 - 2, LAST - 2, 190):
        fx(t, 'h1_mouth', BLADES[LAST if t > 100 else 44][0], *aim(*BLADES[LAST if t > 100 else 44]))
    # his parries, hers
    for t in (12, 17, 22, 30, 38, 41, 44, 83, 102):
        fx(t, 'c1_clash' if t == 44 else 'c1_spark', touch(t, sc.av, t))
    for t in (46, 48):
        fx(t, 'c1_spark', touch(t, sc.av, 44))
    for t in (BACK, 79, 98):
        fx(t, 'c1_clash' if t == BACK else 'c1_spark', touch(t, sc.hr, t))
    for t in (LAST, 185, 187, 189, 191, 193):
        fx(t, 'c1_clash' if t == LAST else 'c1_spark', touch(t, sc.av, LAST))
    # three swords
    for who in (sc.av, sc.hr):
        fx(LOCK, 'c1_clash', touch(LOCK, who))
        fx(CROSS, 'c1_clash', touch(CROSS, who))
        fx(CROSS + 2, 'c1_spark', touch(CROSS + 2, who))
    for t in (120, 122, 124):
        fx(t, 'c1_spark', touch(t, (sc.av, sc.hr)[t // 2 % 2]))
    fx(126, 'c1_break', touch(125, sc.av))
    fx(FALL, 'c1_break', touch(FALL, sc.hr))
    # she goes: small lightning round the vortex that has her, and where she will be
    fx(147, 'h1_mouth', (X, 202.75, 438.95), 0.0, 0.0)
    fx(150, 'h1_mouth', ABOVE, 0.0, 90.0)
    fx(173, 'c1_spark', sc.rd.joint(173, 'base'))
    for t in (179, 190, 205, THROUGH - 1):
        fx(t, 'h1_mouth', FRONT, 180.0, 0.0)
    # the ways of the blades
    fx(117, 'h1_sweep', (280.3, 203.0, 441.1), 40.0, 0.0)
    fx(SWEEP + 1, 'h1_sweep', (X, 202.3, 440.9), 0.0, 0.0)
    fx(CROSS - 1, 'h1_back', (X, 202.75, 441.0), 0.0, 0.0)
    fx(HIT, 'h1_down', (X + .3, 203.35, 441.75), 270.0, 0.0)
    fx(HIT + 1, 'c1_tear', sc.rd.joint(HIT + 1, 'chest'))
    fx(HIT + 1, 'c1_break', touch(HIT, sc.av))
    # he goes into the one and comes out of the other
    fx(202, 'h1_in', BLADES[LAST][0], 180.0, 0.0)
    fx(THROUGH - 1, 'h1_out', FRONT, 180.0, 0.0)
    fx(151, 'h1_out', ABOVE, 0.0, 90.0)
    fx(147, 'h1_in', (X, 202.75, 438.95), 180.0, 0.0)
    # 홍련: out of petals, and petals along the way of her blade
    x, y, z, _yaw = her_way(BEHIND)
    for t in (36, 38, 40, 42):
        fx(t, 'c2_gather', (x, Y, z), 90.0)
    for t in (BEHIND, BEHIND + 2):
        fx(t, 'c2_part', (x, Y, z), 90.0)
    for a, b in ((49, 51), (78, 81), (86, 88), (97, 100), (117, 119), (131, 136), (141, 143)):
        for t in range(a, b + 1):
            fx(t, 'h1_petal', sc.hr.joint(t, 'tip'))
    for t in (158, 160):
        fx(t, 'c2_part', her_way(t)[:3], 90.0)
    for t in (56, 63):
        fx(t, 'c2_leaves', (X, Y, 461.7), 90.0)


# ---- the water ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def water(sc):
    low = lambda p: (p[0], Y, p[2])
    fx = lambda t, name, pos, yaw=0.0: sc.fx(t, name, low(pos), yaw)
    foot = lambda who, t, side: who.joint(t, 'foot_' + side)
    av, hr, rd = sc.av, sc.hr, sc.rd
    # the dance: every step moves it, a deep one more; the points that come down low touch it
    for t, side in ((12, 'r'), (15, 'l'), (18, 'r'), (21, 'l'), (23, 'r'), (28, 'r'), (30, 'l'), (32, 'r'), (36, 'r'), (39, 'l'), (41, 'r'), (43, 'l')):
        fx(t, 'c1_foot', foot(av, t, side))
    fx(26, 'c1_slide', foot(av, 26, 'l'), 120.0)
    for t in (45, 47):
        fx(t, 'c1_slide', foot(av, t, 'l'), 0.0)
    for t, side in ((46, 'l'), (48, 'r'), (50, 'l'), (53, 'r')):
        fx(t, 'c1_foot', foot(hr, t, side))
    fx(BACK, 'c1_plunge', hr.joint(BACK, 'pelvis'))
    fx(59, 'ripple', (X, Y, 461.3))
    # the run: the leap over the low one, his slide under the high one. (The lens runs after them there, over what they throw up: small splashes)
    step = lambda t: 'ripple' if AFTER - 6 < t < MEET else 'c1_foot'          # (close under the lens: rings without drops)
    for t in range(75, 109, 4):
        fx(t, step(t), foot(av, t, 'l' if t % 8 == 3 else 'r'))
        if not 84 < t + 2 < 91:
            fx(t + 2, step(t), foot(hr, t + 2, 'l' if t % 8 == 3 else 'r'))
    fx(85, 'leap_water', hr.joint(85, 'pelvis'), 180.0)
    fx(91, 'c1_foot', foot(hr, 91, 'r'))
    for t in (93, 95):
        fx(t, 'c1_slide', foot(av, t, 'l'), 180.0)
    for who in (av, hr):
        fx(110, 'c1_plunge', who.joint(110, 'pelvis'))
        fx(LOCK, 'c1_plunge', who.joint(LOCK, 'pelvis'))
    fx(LOCK, 'c1_foot', foot(rd, LOCK, 'l'))
    for t in (120, 123):
        fx(t, 'c1_slide', foot(rd, t, 'r'), 180.0)
    # thrown off, under it and over it; the point of the great sword ploughs the water; the two are pushed
    for t in (127, 129):
        fx(t, 'c1_slide', foot(av, t, 'l'), 0.0)
        fx(t, 'c1_slide', foot(hr, t, 'r'), 0.0)
    fx(131, 'c1_plunge', hr.joint(131, 'pelvis'))
    fx(SWEEP, 'c1_scoop', (280.0, Y, 444.4), 90.0)
    for t, a in ((133, 35), (134, 10), (134, -14)):            # the wind of it tears the water open under its point
        a = math.radians(a)
        fx(t, 'c1_slide', (X + 3.7 * math.sin(a), Y, 440.9 + 3.7 * math.cos(a)), 90.0 - math.degrees(a))
    fx(138, 'c1_plunge', hr.joint(138, 'pelvis'))
    for t in (CROSS, 144):
        fx(t, 'c1_slide', foot(av, t, 'l'), 0.0)
        fx(t, 'c1_slide', foot(hr, t, 'r'), 0.0)
    for t, who, side in ((148, av, 'l'), (149, hr, 'l'), (152, hr, 'r'), (155, hr, 'l')):
        fx(t, 'c1_foot', foot(who, t, side))
    fx(147, 'ripple', (X, Y, 440.2))
    # out of the air: the water goes away in a ring and takes him with it; 홍련 comes down and ploughs through it
    fx(FALL, 'c1_plunge', (OVER[0], Y, OVER[2]))
    fx(FALL + 1, 'c1_crown', (OVER[0] - .1, Y, 443.6), 60.0)
    for t in (162, 164):
        fx(t, 'c1_slide', foot(av, t, 'l'), 0.0)
    fx(163, 'c1_plunge', hr.joint(163, 'pelvis'))
    fx(165, 'c1_slide', foot(hr, 165, 'r'), 0.0)
    # five hands: her step into it
    fx(179, 'c1_foot', foot(rd, 179, 'l'))
    fx(181, 'c1_slide', foot(rd, 181, 'r'), 180.0)
    for t, side in ((182, 'r'), (184, 'l'), (196, 'r'), (198, 'l')):
        fx(t, 'c1_foot', foot(av, t, side))
    for t in (184, 190):
        fx(t, 'c1_slide', foot(av, t, 'l'), 0.0)
    fx(200, 'c1_plunge', foot(av, 199, 'r'))
    # he is down, and slides away; her hands, the point; rings
    fx(221, 'c1_plunge', av.joint(221, 'pelvis'))
    fx(222, 'c1_foot', foot(av, 222, 'l'))
    for t in range(227, 238, 2):
        fx(t, 'c1_slide', foot(av, t, 'l' if t % 2 else 'r'), 0.0)
    for t, n in ((229, 'a2'), (230, 'a1'), (233, 'a3')):
        fx(t, 'ripple', rd.joint(t, 'palm_' + n))
    fx(233, 'c1_point', rd.joint(234, 'point'))
    for t in (234, 241):
        fx(t, 'ripple', rd.joint(t, 'point'))
    for t, side in ((225, 'r'), (229, 'l'), (233, 'r'), (238, 'l')):
        fx(t, 'step_water', foot(hr, t, side))
    fx(239, 'ripple', api.H_AV[0])


# ---- what is heard ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def sounds(sc):
    """the vortices breathe, steel comes out of them with a hiss and rings on steel; a hole of silence when she is gone; at the end drops"""
    bolt, spark, gone, ring, iron = 'entity.lightning_bolt.impact', 'entity.bee.sting', 'block.respawn_anchor.deplete', 'item.trident.hit_ground', 'block.anvil.land'
    swing, strong, grind, swim, splash, wet, wave, drop = 'entity.player.attack.sweep', 'entity.player.attack.strong', 'block.grindstone.use', 'entity.player.swim', 'entity.player.splash.high_speed', 'entity.generic.splash', 'item.trident.riptide_1', 'block.pointed_dripstone.drip_water_into_cauldron'
    cloth, wind, heart, spear, leaf = 'item.armor.equip_leather', 'entity.breeze.wind_burst', 'entity.warden.heartbeat', 'item.spear.use', 'block.cherry_leaves.break'
    heard = [
        (0, gone, .3, 1.5), (0, ring, .5, 1.4), (0, bolt, .3, 1.7), (2, gone, .22, 1.7), (5, swing, .5, .7), (7, spear, .55, .8), (7, bolt, .3, 1.6),
        *((t, gone, .12, 1.8) for t in (9, 14, 18)), *((t - 2, spear, .4, 1.1 + .03 * i) for i, t in enumerate(RING)), *((t, ring, .55, 1.45 + .05 * i) for i, t in enumerate(RING) if t not in (26, 34)), *((t, spark, .16, 2) for t in RING),
        (26, swing, .35, 1.5), (34, cloth, .3, 1.4), (30, swing, .4, 1.1), *((t, swim, .18, 1.2 + t % 3 * .1) for t in (15, 21, 28, 32, 36, 40)), (44, iron, .16, 1.7), (44, bolt, .35, 1.6), (46, grind, .3, 1.7),
        # 홍련
        *((t, leaf, .4, .9 + .05 * i) for i, t in enumerate((38, 41, 44, 46))), (46, spear, .5, 1.2), (47, swing, .6, .9), (BACK, ring, .8, 1.25), (BACK, iron, .2, 1.6), (BACK, bolt, .4, 1.5), (BACK + 1, wind, .3, 1.5), (52, leaf, .4, .8),
        (55, cloth, .22, .9), (58, drop, .4, .9), (62, heart, .3, .8), (66, cloth, .14, 1), (68, heart, .3, .85), (72, swim, .3, 1),
        # the run
        *((t, swim, .28, 1.2 + t % 3 * .1) for t in range(75, 109, 4)), *((t - 9, gone, .12, 1.7) for t in ROW), *((t - 2, spear, .42, 1.15) for t in ROW), *((t, ring, .55, p) for t, p in ((79, 1.5), (83, 1.6), (98, 1.45), (102, 1.7))), *((t - 1, swing, .5, p) for t, p in ((79, 1), (87, 1.2), (98, .95))),
        (85, cloth, .25, 1.2), (91, splash, .28, 1.3), (94, swing, .3, 1.5), (93, wave, .2, 1.6), (110, splash, .3, 1.4), (111, 'entity.ender_dragon.flap', .18, 1.7),
        # three swords
        (114, swing, .6, .6), (LOCK, ring, .85, 1.1), (LOCK, iron, .26, 1.4), (LOCK, bolt, .6, 1.3), (LOCK, 'item.mace.smash_air', .4, 1.1), (LOCK, splash, .35, 1), (120, grind, .32, 1.5), (123, grind, .26, 1.7), (126, wind, .35, 1.3), (126, ring, .5, 1.3),
        (131, swing, .55, .55), (131, cloth, .25, 1.1), (SWEEP, swing, .6, .8), (SWEEP, wave, .3, 1.4), (138, splash, .28, 1.3), (140, swing, .5, .7), (CROSS, ring, .85, 1.2), (CROSS, iron, .22, 1.5), (CROSS, bolt, .5, 1.4), (144, grind, .28, 1.7),
        # she is gone; out of the air
        (146, gone, .4, 1.3), (147, bolt, .3, 1.9), (150, drop, .5, .9), (151, gone, .35, 1.0), (153, spark, .25, 1.7), (155, swing, .7, .6), (FALL, ring, .9, .95), (FALL, iron, .3, 1.2), (FALL, bolt, .7, 1.1), (FALL, 'item.mace.smash_ground_heavy', .5, .9), (FALL, splash, .5, .8), (158, wind, .45, 1), (159, wave, .35, .9),
        (163, splash, .35, 1.1), (164, swim, .3, .8),
        # five hands
        (167, gone, .3, 1.1), (169, cloth, .25, .7), (171, 'item.armor.equip_chain', .3, .8), (173, spark, .2, 1.7), (178, gone, .2, 1.5), (179, strong, .5, .6), (180, spear, .8, .6), (180, bolt, .5, 1.3), (181, wet, .3, 1.1), (LAST, ring, .85, 1.35), (LAST, iron, .18, 1.8), (LAST, bolt, .4, 1.6),
        *((t, grind, .3, p) for t, p in ((184, 1.8), (187, 1.7), (191, 1.5), (195, 1.9))), (190, spear, .4, .7), (196, swim, .3, 1.2), (199, splash, .3, 1.4), (200, cloth, .3, 1.2), (203, gone, .45, 1.2),
        (205, heart, .45, .8), *((t, 'item.armor.equip_chain', .18, 1.6) for t in (202, 206)), (208, gone, .35, 1.5), (209, wind, .3, 1.5), (213, heart, .4, .85), (217, swing, .7, .9), (HIT, strong, .6, .7), (HIT, ring, .8, 1.0), (HIT, bolt, .7, 1.2), (HIT, wind, .45, .9),
        # and it is still
        (221, splash, .4, 1), *((t, swim, .24, .8) for t in (227, 231)), (226, wet, .14, 1.3), (229, wet, .14, 1.4), (233, wet, .22, .9), (233, 'item.armor.equip_chain', .16, .7), (240, drop, .45, .9), (246, drop, .35, 1.1)]
    sc.at(148, 'stopsound @a[tag=player] hostile')
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
