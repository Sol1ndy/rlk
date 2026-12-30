"""Scene f, 200 .. 1290: the words between the two, she takes the armour off, into the third phase. A skip lands at 1211.
200 thrown back by his last cut the armour tips over and catches itself on its great hands; she raises her head: 171. The glaive points at him while she asks: 172; he looks at his hand and at her: 173. She lowers the glaive for good, its point sinks into
the water: 174, a long pause, 175. A piece of the armour comes loose, lies on the water and goes under: 176; her own hand, opened, and the great one on the water does the same: 177; her eyes on him: 178, past him: 179.
1085 p2_out: the fist breaks the shaft (1101), the ropes tear (1121, 1129), her feet come down (1137), the great hands close round her (1163), nothing for a breath, the great sword cuts through all of it from inside (1193 .. 1211).
1211 she stands with the great sword and five hands: 180; behind the player, into play.
Motion: tools/raiden/clips2/p2_f2.mjs and p2_out.mjs, tools/raiden/clips3/p3_f3.mjs, tools/player_motion/cine/op_f2.mjs; the water, splinters and sounds of the armour that breaks come by themselves (api.OUT_EV). Effects: tools/op_fx/effects_f2.py."""
from mboss_scarlet import cam as C

from . import api
from .engine import RD, ST, W, mix, turn
from .scene_c2 import steps

T0, OUT, LAND, HOME = api.SPLIT_F, 1085, api.LAND_F, 1253
PIECE = 712                                                   # the piece comes loose
SIDE = 14                                                     # degrees: the player's figure, and with it the view of play, ends turned this far to the left of 라이덴, so that its back does not hide her (as at the end of scene c)
CX, CY, CZ = api.PLANE_C


def her(r, u, f):
    """a point of the world as seen from her place: r to her right (west), u over the water, f ahead (south)"""
    return CX - r, CY + u, CZ + f


def build(sc):
    sc.av.put(T0, api.F_AV)
    sc.rd.put(T0, api.A_RD)
    for t, clip in ((T0, 'op_f2'), (LAND, 'op_f3')):
        sc.av.play(t, clip)
    for t, clip in ((T0, 'p2_f2'), (OUT, 'p2_out'), (LAND, 'p3_f3')):
        sc.rd.play(t, clip)
    sc.rd.volt(LAND, 'high')                       # (p2_out has lit the great sword; a skip lands behind that)
    sc.rd.volt(LAND + 7, 'low')                    # (the lens comes close to the blade: only thin threads until it goes home)
    sc.rd.volt(HOME, 'high')
    for t, line in ((262, 171), (335, 172), (450, 173), (520, 174), (640, 175), (710, 176), (800, 177), (925, 178), (1040, 179), (1220, 180)):
        sc.line(t, line)
    shots(sc)
    home(sc)
    things(sc)
    steps(sc, ((sc.av, ((248, 'r'), (258, 'l'), (1163, 'r'), (1263, 'l'), (1273, 'r'))),))
    sounds(sc)


def shots(sc):
    def shot(t0, t1, name, eye0, look0, eye1, look1, lens, P=RD, Q=None, soft=0):
        Q = Q or P                                            # one slow move: it runs already when the picture cuts to it and has not stopped when it cuts away

        def at(t):
            u = .5 * (t - t0) / (t1 - t0) + .5 * C.smooth((t - t0) / (t1 - t0))
            return P(*mix(eye0, eye1, u)), Q(*mix(look0, look1, u))
        sc.shot(t0, at, name, soft=soft)
        rows.append((t0, lens))
    rows = []
    # ---- it reels and catches itself; he draws himself up; her face
    shot(200, 236, 'it falls', (-1.7, .62, 5.6), (.15, 1.55, 0), (-1.5, .50, 5.0), (.10, 1.45, 0), 'full')
    shot(236, 262, 'he draws himself up', (.95, 1.05, -2.3), (.15, 1.35, 6), (.85, 1.35, -2.2), (.15, 1.55, 6), 'half', ST)
    shot(262, 327, 'her head comes up', (.48, 1.02, 1.55), (.03, 1.70, .45), (.28, 1.34, 1.12), (.02, 2.02, .35), 'near')
    # ---- the glaive, the question, his answer
    shot(327, 356, 'the glaive', (1.75, 1.50, -1.0), (-1.0, 1.60, 4), (1.62, 1.52, -.8), (-1.0, 1.60, 4), 'full', ST)
    shot(356, 441, 'the question', (.12, 1.96, 1.32), (.03, 2.08, .3), (.05, 2.0, 1.0), (.03, 2.12, .3), 'near')
    shot(441, 520, 'his hand', (-.92, 1.52, 1.55), (.02, 1.42, 0), (-.80, 1.52, 1.36), (.02, 1.48, 0), 'near', ST)
    # ---- no enemy: the glaive goes down, the pause
    shot(520, 598, 'no enemy', (1.26, 1.92, 1.56), (.16, 2.50, .3), (1.08, 1.96, 1.24), (.10, 2.38, .3), 'half')
    shot(598, 640, 'the point sinks', (5.0, .55, 5.9), (2.7, 1.05, 1.5), (4.8, .50, 5.6), (2.6, 1.15, 1.5), 'full')
    shot(640, 706, 'do you know', (-.70, 1.83, .87), (.15, 2.01, .3), (-.58, 1.87, .77), (.14, 2.04, .3), 'near')
    # ---- the piece; her hand
    shot(706, 795, 'the piece', (-.05, 1.15, 3.7), (-.55, 1.40, .8), (-.18, .64, 2.75), (-.80, .62, 1.1), 'half')
    shot(795, 852, 'her hand', (-.16, 1.44, 1.38), (-.04, 1.70, .35), (-.14, 1.50, 1.20), (-.04, 1.78, .35), 'near')
    shot(852, 902, 'both hands', (-1.22, 2.02, 4.90), (-.98, 1.25, 1.0), (-1.16, 2.08, 4.62), (-1.0, 1.20, 1.0), 'half')
    shot(902, 925, 'he listens', (-1.0, 1.52, 1.6), (.05, 1.42, 0), (-.95, 1.52, 1.5), (.05, 1.42, 0), 'near', ST)
    shot(925, 1032, 'her eyes', (.38, 1.90, 1.34), (.02, 2.10, .3), (.07, 2.05, .84), (.03, 2.16, .3), 'near')
    shot(1032, 1085, 'to herself', (1.10, 1.86, 1.14), (-.02, 2.04, .2), (1.26, 1.92, 1.08), (-.04, 2.04, .2), 'near')
    # ---- the armour goes
    shot(1085, 1116, 'the shaft', (.75, .85, 4.9), (2.0, 2.05, .7), (.70, .75, 4.7), (1.95, 1.75, .7), 'full')
    shot(1116, 1143, 'the ropes', (-.24, .62, 1.90), (.09, 1.45, 0), (-.22, .50, 1.80), (.09, 1.05, 0), 'near')
    shot(1143, 1185, 'the hands close', (-.25, 1.35, 4.7), (0, 1.50, 0), (-.18, 1.40, 3.6), (0, 1.60, 0), 'half')
    shot(1185, LAND, 'the cut', (-1.72, .46, 3.20), (.05, 1.62, 0), (-1.95, .42, 3.65), (.05, 1.95, 0), 'half')
    shot(LAND, HOME, 'she stands there', (-.50, 1.70, 2.75), (.05, 1.95, 0), (-.62, 2.02, 1.55), (.03, 1.98, 0), 'near')
    sc.lens(*rows, (HOME, 'far'), (LAND + 54, 'out'), (sc.len - 1, None))


def home(sc):
    """1253 .. the end: behind the player, who takes the stance of play; the lens flows into the view of play (as scene_c4.py)"""
    sc.av.put(HOME, (api.F_AV[0], api.F_AV[1] - SIDE))
    soft = 6
    end = sc.len - 9 - soft
    (x, y, z), _yaw = api.F_AV
    eye0, look0 = W(x + .95, y + 1.0, z + 2.4), W(x + .75, y + 2.3, z - 4.0)

    def at(t):
        if t >= end:
            return sc.homeward(t)
        (_, *eye1), (_, *look1) = sc.homeward(end)
        frames = sc.frames(t)
        p, q = C.to_world(eye0, frames), C.to_world(look0, frames)
        u = C.smooth(max(0, t - HOME) / (end - HOME)) ** 1.4
        a, b = C.yaw_pitch(p, q), C.yaw_pitch(eye1, look1)
        eye = [i + (j - i) * u for i, j in zip(p, eye1)]
        return W(*eye), W(*(i + 4 * j for i, j in zip(eye, C.forward(turn(a[0], b[0], u), a[1] + (b[1] - a[1]) * u))))
    sc.shot(HOME, at, 'home', soft=soft, home='hand')


def things(sc):
    """what breaks off the armour, what the water does with it; the last sparks on the torn ring"""
    # it catches itself: the right hand strikes the water, the left one is pushed along on it; a lath of the great pauldron breaks off
    for t, n in ((209, 'palm_r'), (211, 'palm_l')):
        x, _y, z = sc.rd.joint(t + 1, n)
        sc.fx(t, 'f1_slap' if n == 'palm_r' else 'f1_slam', (x, CY, z), 0)
    x, _y, z = sc.rd.joint(210, 'tip')
    sc.fx(210, 'f2_ring', (x, CY, z))
    x, y, z = her(1.02, 2.25, .75)
    sc.fx(215, 'f2_lath', (x, y, z), 0)
    sc.fx(225, 'c1_foot', (x + .3, CY, z + .28))
    sc.fx(226, 'f2_ring', (x + .3, CY, z + .28))
    for t, n in ((214, 'chest'), (221, 'pelvis'), (233, 'pelvis')):
        x, y, z = sc.rd.joint(t, n)
        sc.fx(t, 'c2_drip', (x, y - .5, z))
    for t in (201, 206, 212, 217, 225, 232):
        sc.fx(t, 'c3_halo', her(-sc.rd.joint(t + 1, 'halo')[0] + CX, sc.rd.joint(t + 1, 'halo')[1] - CY - .06, sc.rd.joint(t + 1, 'halo')[2] - CZ + .30), 0, 14)
    for t, u in ((268, .3), (277, .7), (293, .45), (312, .6), (330, .4)):
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'shoulder'), sc.rd.joint(t, 'halo'), u))
    # the glaive goes into the water, and leaves it
    a, b = sc.rd.joint(612, 'tip'), sc.rd.joint(612, 'fist')
    x, _y, z = mix(a, b, (CY - a[1]) / (b[1] - a[1]) - .06)
    sc.fx(606, 'c1_point', (x, CY, z))
    for t in (607, 612, 621, 636, 660):
        sc.fx(t, 'f2_ring', (x, CY, z))
    for t in (1068, 1071, 1075, 1080, 1086):
        x, y, z = sc.rd.joint(t, 'tip')
        sc.fx(t, 'c2_drip', (x, max(CY + .1, y - .1), z))
        if t < 1072:
            sc.fx(t, 'f2_ring', (x, CY, z))
    # 「마모」
    x, _y, z = her(-.62, 0, .62)
    sc.fx(PIECE, 'f2_piece', (x, CY + 2.0, z), 0)
    sc.fx(PIECE + 36, 'f2_under', (x + .34, CY, z + .80), 0)
    for t in (17, 21, 27, 39, 53, 68):
        sc.fx(PIECE + t, 'f2_ring', (x + .28, CY, z + .55))
    # the great hands turn over
    for t, n in ((803, 'palm_l'), (809, 'palm_l'), (942, 'palm_r'), (948, 'palm_r')):
        x, y, z = sc.rd.joint(t, n)
        sc.fx(t, 'c2_drip', (x, y - .15, z))
        sc.fx(t, 'f2_ring', (x, CY, z))


def sounds(sc):
    """after the fight: heavy things that settle, drops, a hum that has holes in it; hardly anything under her words; from the hands that close to the blade in them: nothing (p2_out has its own sounds)"""
    drop, cloth, chain, iron, plate, heart = 'block.pointed_dripstone.drip_water_into_cauldron', 'item.armor.equip_leather', 'item.armor.equip_chain', 'item.armor.equip_iron', 'item.armor.equip_netherite', 'entity.warden.heartbeat'
    hum, spark, wet, thunder, wood = 'block.beacon.ambient', 'entity.bee.sting', 'entity.player.swim', 'entity.lightning_bolt.thunder', 'item.spear_wood.hit'
    heard = [
        # it falls, it stands
        (200, hum, .45, .5), (201, plate, .5, .6), (204, chain, .45, .7), (209, 'entity.generic.splash', .5, .6), (209, 'item.mace.smash_ground', .3, .6), (211, wet, .4, .7), (213, plate, .35, .7), (217, chain, .25, .8), (219, wood, .22, .6), (226, wet, .28, 1.3),
        *((t, spark, v, 2) for t, v in ((201, .16), (206, .16), (212, .18), (217, .14), (225, .12), (232, .12), (268, .10), (277, .08), (293, .10), (312, .08), (330, .08))), *((t, drop, v, p) for t, v, p in ((215, .35, .9), (222, .3, 1.1), (234, .3, .8), (258, .25, 1))),
        (229, 'entity.player.breath', .15, .8), (240, cloth, .28, .9), (252, cloth, .2, 1), (263, chain, .2, .8), (270, cloth, .2, .9), (264, heart, .3, .7),
        # the glaive comes up; his hand; it goes down for good
        (316, iron, .3, .6), (328, chain, .3, .6), (340, iron, .22, .8), (346, drop, .25, .9), (392, drop, .2, 1.1), (441, cloth, .25, 1.1), (480, cloth, .2, 1), (500, cloth, .15, .9),
        (566, iron, .3, .6), (581, chain, .28, .6), (606, wet, .45, .6), (607, 'entity.generic.splash', .22, .8), (614, plate, .28, .5), (622, chain, .18, .7), (633, drop, .3, .8), (662, drop, .22, 1), (684, thunder, .10, .5),
        # the piece
        (PIECE, wood, .25, .8), (PIECE + 2, chain, .25, 1.1), (PIECE + 9, 'block.chain.fall', .25, 1.2), (PIECE + 17, wet, .32, 1.1), (PIECE + 18, wood, .18, .7), (PIECE + 40, wet, .14, .7), (PIECE + 58, wet, .10, .6), (PIECE + 74, drop, .2, .6),
        # the hands; her eyes
        (802, iron, .28, .6), (803, wet, .25, .8), (806, cloth, .2, 1), (815, drop, .25, .9), (824, iron, .18, .5), (860, drop, .2, 1.1), (905, heart, .3, .7), (922, cloth, .18, 1), (940, iron, .22, .6), (942, wet, .2, .8), (956, drop, .2, .8), (985, drop, .18, 1), (1012, heart, .3, .65),
        (1046, thunder, .10, .5), (1068, wet, .3, .7), (1070, iron, .3, .6), (1078, drop, .4, 1), (1088, iron, .35, .55), (1094, chain, .35, .55), (1097, heart, .4, .7), (1149, plate, .3, .5), (1154, chain, .25, .5),
        # she stands there; he takes his stance
        (LAND + 5, 'item.trident.return', .25, .6), (LAND + 9, plate, .3, .8), (LAND + 30, heart, .35, .7), (LAND + 44, 'item.trident.return', .2, .7), (LAND + 47, cloth, .2, 1), (LAND + 58, cloth, .15, .9), (LAND + 62, chain, .2, .9), (LAND + 60, hum, .3, .6)]
    sc.at(OUT + 90, 'stopsound @a[tag=player] hostile')
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
