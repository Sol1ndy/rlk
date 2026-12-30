"""Scene h, 250 .. 1985: the words after the last fight, the way out, and her last look. 라이덴's hands let go of the great sword, the black hands and the disc fall to ash; she speaks, the two answer; she opens the tear for them;
out of the player's eyes: back through the tear, she stays behind, smaller and smaller; then she is alone.
The figures' own motion: tools/raiden/clips3/p3_h2.mjs, tools/raiden/clips/op_h2.mjs, tools/player_motion/cine/op_h2.mjs, tools/scarlet_op_h2.mjs. The lens stays on one side of the line between them (east) until the tear opens."""
import math

from . import api
from .engine import HR, RD, ST, W, mix
from .scene_c2 import steps

S, ASH, HANDS, TO_HER, NEAR, WATER = api.SPLIT_H, 288, 324, 404, 456, 580
HIM, BESIDE, SWORD, BOW, BREAST, WAY = 716, 848, 965, 1086, 1200, 1308
YES, ASKS, STEP, GIVES, TEAR, PULL = 1412, 1468, 1540, 1600, 1655, 1700
ALONE, TURNS, LOOK, DARK = api.LAND_H, 1817, 1850, 1960
RIFT, RIFT_YAW, GAPE = (281.4, 203.1, 449.9), 180, (5.4, 4.6)          # GAPE: the scale to which the tear opens (tools/op_fx/effects_h2.py SIZE, tools/post_fx/story_h2.py WIDE, HIGH)
PASS, SEEN = 1729, 1728                                       # he goes through the tear; the screen effect that is its frame from then on begins (its clock runs from there)
(CX, CY, CZ) = api.PLANE_C
LINES = ((318, 201), (412, 202), (592, 203), (727, 204), (855, 205), (971, 206), (1103, 207), (1205, 208), (1315, 209), (1421, 210), (1477, 211), (1611, 212), (1862, 213))


def build(sc):
    sc.av.put(S, api.H_AV)
    sc.av.play(S, 'op_h2')
    sc.hr.put(S, api.H_HR)
    sc.hr.play(S, 'op_h2')
    sc.rd.put(S, (api.PLANE_C, 0.0))
    sc.rd.play(S, 'p3_h2')
    sc.rd.play(HANDS, 'op_h2')
    for t, i in LINES:
        sc.line(t, i)
    shots(sc)
    faces(sc)
    ash(sc)
    pulled(sc)
    alone(sc)
    steps(sc, ((sc.av, ((342, 'r'), (357, 'l'))), (sc.hr, ((1490, 'r'), (1504, 'l'))), (sc.rd, ((1349, 'l'), (1634, 'l'), (1813, 'l'), (1820, 'r'), (1827, 'l'), (1835, 'r'), (1843, 'l'), (1851, 'r'), (1858, 'l')))))
    sounds(sc)


def drift(t0, t1, side, eye0, look0, eye1, look1):
    """one slow move from tick t0 to t1 in the frame of a figure (side: RD, ST, HR): it runs already when the picture cuts to it and has not stopped when it cuts away"""
    def at(t):
        u = (t - t0) / (t1 - t0)
        u = .55 * u + .45 * u * u * (3 - 2 * u)
        return side(*mix(eye0, eye1, u)), side(*mix(look0, look1, u))
    return at


def shots(sc):
    # ---- 250 her hands open: low before her, the sword goes down past the lens into the water
    sc.shot(S, drift(S, ASH, RD, (-3.0, .62, 3.3), (.15, 1.10, 1.35), (-2.8, .66, 3.0), (.12, 1.15, 1.15)), 'the sword')
    # ---- 288 from behind her: what was black at her goes away with the wind, and through it the lens sees the two
    sc.shot(ASH, drift(ASH, HANDS, W, (281.75, 202.55, 436.7), (280.75, 202.5, 440.8), (281.6, 202.45, 437.1), (280.75, 202.35, 440.8)), 'ash')
    # ---- 324 her empty hands
    sc.shot(HANDS, drift(HANDS, TO_HER, RD, (-.66, 1.30, 1.55), (0, 1.36, 0), (-.50, 1.40, 1.38), (0, 1.46, 0)), 'her hands')
    # ---- 404 over the player's shoulder; 456 from her side, the open water before her; 580 near, from the front
    sc.shot(TO_HER, drift(TO_HER, NEAR, ST, (.95, 1.30, -2.5), (.35, 1.42, 6.5), (.93, 1.32, -2.2), (.32, 1.42, 6.5)), 'to her')
    sc.shot(NEAR, drift(NEAR, WATER, RD, (-1.62, 1.48, 1.22), (0, 1.45, .42), (-1.40, 1.50, 1.02), (0, 1.49, .36)), 'nearer')
    sc.shot(WATER, drift(WATER, HIM, RD, (-.62, 1.30, 1.22), (.04, 1.50, 0), (-.50, 1.30, .98), (.03, 1.55, 0)), 'the will')
    # ---- 716 the player; 848 the lens glides aside, and 홍련 stands there; 965 his face, the sword
    sc.shot(HIM, drift(HIM, BESIDE, ST, (.82, 1.52, 1.04), (-.31, 1.48, .09), (.73, 1.54, .90), (-.26, 1.52, .05)), 'he answers')
    sc.shot(BESIDE, drift(BESIDE, SWORD, ST, (.20, 1.50, 1.75), (-.15, 1.46, 0), (1.10, 1.52, 2.05), (.92, 1.48, 0)), 'not alone')
    sc.shot(SWORD, drift(SWORD, BOW, ST, (1.16, 1.04, .94), (-.20, 1.12, .13), (1.08, 1.10, .86), (-.19, 1.22, .11)), 'the sword sinks')
    # ---- 1086 라이덴 bows, from her side: the picture holds the two she bows to; her hand on her breast; she gives the way free
    sc.shot(BOW, drift(BOW, BREAST, W, (283.75, 202.2, 441.1), (280.95, 201.95, 442.66), (283.55, 202.25, 441.0), (280.9, 201.98, 442.5)), 'the bow')
    sc.shot(BREAST, drift(BREAST, WAY, RD, (-.60, 1.46, 1.18), (.02, 1.46, 0), (-.46, 1.48, 1.02), (.02, 1.50, 0)), 'her breast')
    sc.shot(WAY, drift(WAY, YES, RD, (-1.80, 1.02, 1.62), (-.24, 1.24, .20), (-1.55, 1.08, 1.45), (-.20, 1.30, .16)), 'the way is free')
    # ---- 1412 he nods; 1468 홍련 steps forward; 1540 the three, from behind 라이덴
    sc.shot(YES, drift(YES, ASKS, ST, (.40, 1.42, 1.62), (.50, 1.46, 0), (.36, 1.44, 1.48), (.47, 1.48, 0)), 'yes')
    sc.shot(ASKS, drift(ASKS, STEP, HR, (.75, 1.55, 2.05), (-.25, 1.50, .2), (.66, 1.55, 1.90), (-.18, 1.52, .5)), '홍련 asks')
    sc.shot(STEP, drift(STEP, GIVES, W, (281.95, 202.62, 438.5), (281.05, 202.12, 446), (281.8, 202.56, 438.85), (281.05, 202.12, 446)), 'the three')
    # ---- 1600 the hand; 1655 the tear behind the two
    sc.shot(GIVES, drift(GIVES, TEAR, RD, (-1.95, 1.30, 1.25), (.02, 1.40, .42), (-1.75, 1.32, 1.10), (.02, 1.44, .40)), 'so be it')
    sc.shot(TEAR, drift(TEAR, PULL, W, (281.35, 201.95, 444.3), (281.4, 202.5, 450), (281.38, 201.95, 444.7), (281.4, 202.5, 450)), 'the tear')
    sc.lens((S, 'full'), (ASH, 'full'), (HANDS, 'near'), (TO_HER, 'full'), (NEAR, 'half'), (WATER, 'near'), (HIM, 'near'), (BESIDE, 'half'), (SWORD, 'near'), (BOW, 'half'), (BREAST, 'near'), (WAY, 'full'), (YES, 'near'), (ASKS, 'half'), (STEP, 'wide'),
            (GIVES, 'half'), (TEAR, 'wide'), (PULL, 'wide'), (ALONE, 'full'), (TURNS, 'wide'), (LOOK, 'near'))


def faces(sc):
    """라이덴's eyes: half shut over her hands, sunk into the water (203), closed in the bow, half shut at the last look back until it rests on what is not there any more"""
    for t, f in ((HANDS, 'half'), (372, 'open'), (470, 'half'), (508, 'open'), (612, 'half'), (672, 'closed'), (680, 'open'), (1126, 'half'), (1132, 'closed'), (1178, 'half'), (1184, 'open'), (1264, 'closed'), (1270, 'open'), (1440, 'half'), (1450, 'open')):
        sc.at(t, *sc.rd._on('function rlk:boss/raiden/rig/face/' + f))


# ---- 1700 out of his eyes ----------------------------------------------------------------------------------------------------------------------------------------------------------------------
def ease(t, a, b):
    u = max(0.0, min(1.0, (t - a) / (b - a)))
    return u * u * (3 - 2 * u)


TUGS, OFF = ((PULL, 1.0), (1712, 1.1)), 1722                 # two jerks at him, and the tick in which his feet leave the ground


def back(t):
    """how far he has been drawn back at tick t: a jerk, he stands against it; a second one, harder; then off the ground and away (tools/post_fx/story_h2.py counts the same). From 1772 on it is dark, and the lens rests"""
    t = min(t, 1772)
    jerk = sum(a * (1 - math.exp(-max(0.0, t - t0) / 1.6)) * (1 - .35 * ease(t, t0 + 4, t0 + 10)) for t0, a in TUGS)
    return jerk + max(0.0, t - OFF) ** 1.5 * .1


def own_eyes(t):
    """he looks at her all the time. Off the ground he comes into the line that runs from her through the middle of the tear: so she stands in it to the last"""
    f, look = .28 - back(t), (0.0, 1.38, 6.5)
    k, on = sum(a * (t - t0) / 3 * math.exp(1 - (t - t0) / 3) for t0, a in TUGS if t >= t0), ease(t, OFF - 3, PASS - 1)      # k: at a jerk the knees give and the head goes down, once
    far = (look[2] - f) / (look[2] - (api.H_AV[0][2] - RIFT[2]))
    line = (far * (RIFT[0] - api.H_AV[0][0]), look[1] + far * (RIFT[1] - 201 - look[1]), f)
    free = (.02 * math.sin(t * .17), 1.62 - .34 * k, f)
    return ST(*mix(free, line, on)), ST(look[0], look[1] - 1.5 * k * (1 - on), look[2])


def tear(cmd):
    return 'execute as @e[type=minecraft:item_display,tag=rlk_st_rift] run data merge entity @s ' + cmd


def pulled(sc):
    sc.fx(1662, 'rift_open', RIFT, RIFT_YAW)
    sc.at(1674, tear('{start_interpolation:0,interpolation_duration:14,transformation:{scale:[%gf,%gf,1f]}}' % GAPE))
    for t in range(1666, PULL, 3):
        sc.fx(t, 'h2_drawn', RIFT, RIFT_YAW)
    for t in range(1665, PULL, 5):
        sc.fx(t, 'h2_pull', (RIFT[0], CY, RIFT[2]), RIFT_YAW)
    for i, t in enumerate((*range(PULL - 2, OFF - 4, 2), *range(OFF - 4, PASS + 1))):          # what comes from ahead and goes past him into the tear: under him on the water, and beside him
        sc.fx(t, 'h2_rush', (280.5, 202.45, 441.8 + back(max(t, PULL))), RIFT_YAW)
        if i % 2:
            sc.fx(t, 'h2_pull', (280.5, CY, 445.7 + .8 * back(max(t, PULL)) - 1.6 * (i % 4 == 1)), RIFT_YAW)
    for t in range(1692, PULL, 2):                             # it has them: the soles are drawn back over the water
        for who, s in ((sc.av, 'l'), (sc.hr, 'r')):
            x, _y, z = who.joint(t, 'foot_' + s)
            sc.fx(t, 'c1_slide', (x, CY, z), 180.0)
    sc.av.gone(PULL)
    sc.hr.gone(PULL)
    for t in range(PULL, api.SCENES['h'][0], 15):             # (the player's own avatar still stands at the stage; one call hides it for a second)
        sc.at(t, 'function rlk:char/cine/hide')
    sc.shot(PULL, own_eyes, 'drawn away', soft=2)
    sc.fx(PASS - 11, 'rift_close', RIFT)                       # behind the lens, seen by nobody: from PASS on the screen effect is its frame
    sc.post(SEEN, ALONE + 1, 'h2_tear')


def ash(sc):
    """what she carried goes to ash, from the hands inwards; the wind blows to her right"""
    p = lambda t, n: sc.rd.joint(t, n)
    sc.fx(271, 'ripple', (279.55, CY, 444.1))                  # where the steel cuts the water, and where the grip goes under
    sc.fx(276, 'ripple', (279.68, CY, 443.7))
    sc.fx(281, 'h2_sunk', (279.85, CY, 443.2))
    for t, n, u in ((290, 'palm_a2', 0), (292, 'palm_a3', 0), (293, 'palm_a2', .5), (294, 'palm_a1', 0), (295, 'palm_a3', .5), (297, 'palm_a1', .5), (297, 'palm_a2', .85), (299, 'palm_a3', .85)):
        sc.fx(t, 'h2_ash', mix(p(288, n), p(288, 'disc'), u))
    for t, r, a in ((298, .75, 60), (299, .95, 130), (300, .5, 20), (301, .9, 90), (302, .85, -30), (303, .6, 200), (304, .95, 250), (305, .8, 300), (306, .3, 0)):
        a = math.radians(a)
        x, y, z = p(298, 'disc')
        sc.fx(t, 'h2_ash', (x + r * math.cos(a), y + r * math.sin(a), z))
    sc.fx(306, 'h2_ash', p(306, 'head'))                       # the golden horns are a part of the third figure's head: under the ash she gets the bare one (as rig3/bare does it at 324). At 307 and at no other tick: there the head has a new key anyway
    sc.at(307, 'data modify entity 524c4b4d-5242-4100-8000-000000000002 item.components."minecraft:item_model" set value "rlk:raiden/p1/head"')
    for t, at in ((326, (281.5, 202.7, 440.0)), (335, (281.9, 202.3, 439.7)), (347, (281.7, 202.8, 440.0)), (361, (282.0, 202.5, 439.7)), (378, (281.8, 202.7, 439.9))):
        sc.fx(t, 'h2_flakes', at)


# ---- 1790 she is alone -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def alone(sc):
    sc.rd.play(ALONE, 'op_h3')
    sc.landing += ['function rlk:char/cine/hide']
    sc.fx(ALONE, 'h2_tear', RIFT, RIFT_YAW)
    sc.fx(1801, 'rift_close', RIFT)
    sc.fx(1808, 'c2_wave', (RIFT[0], CY, RIFT[2]))
    sc.shot(ALONE, drift(ALONE, TURNS, W, (281.6, 202.5, 438.2), (280.95, 202.1, 450.6), (281.7, 202.45, 437.9), (280.95, 202.1, 450.6)), 'it shuts')
    sc.shot(TURNS, drift(TURNS, LOOK, W, (279.3, 201.55, 443.4), (280.75, 202.2, 437.0), (279.35, 201.6, 442.6), (280.7, 202.2, 436.6)), 'alone')
    sc.shot(LOOK, drift(LOOK, 1985, W, (279.30, 202.46, 439.72), (280.42, 202.44, 438.1), (279.80, 202.52, 438.98), (280.36, 202.56, 438.1)), 'her last look')
    for t in range(ALONE + 16, 1862, 2):                      # the rig's shadow stays with the body, and she walks away from it by her clip
        x, _y, z = sc.rd.joint(t, 'pelvis')
        sc.at(t, f'tp @e[type=minecraft:item_display,tag=rlk_rd_shadow] {x:.3f} {CY:.1f} {z:.3f}')
    sc.at(1940, 'function rlk:view/talk/end')
    sc.cover(DARK, 'black', 18, 400, 0)


# ---- what is heard ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def sounds(sc):
    """water, wind, cloth; the tear; at the very end nothing"""
    drop, cloth, chain, wet, brush, leaves = 'block.pointed_dripstone.drip_water_into_cauldron', 'item.armor.equip_leather', 'item.armor.equip_chain', 'entity.player.swim', 'item.brush.brushing.sand', 'block.cherry_leaves.fall'
    hum, wind, heart, charge, glass, shard = 'block.beacon.ambient', 'item.elytra.flying', 'entity.warden.heartbeat', 'entity.warden.sonic_charge', 'block.glass.break', 'block.amethyst_cluster.break'
    heard = [
        # the sword goes out of her hands and under; what she carried goes to ash
        (252, hum, .3, .5), (257, drop, .3, .9), (266, cloth, .2, .8), (267, chain, .14, .7), (274, chain, .12, .6), (281, wet, .3, .6), (284, 'entity.player.splash', .16, .6), (287, drop, .3, .7),
        (288, brush, .22, .6), (296, brush, .28, .55), (303, brush, .22, .7), (298, leaves, .4, .6), (306, leaves, .3, .7),
        # her hands; the words: a drop now and then, no two in one distance, and the cloth of who moves
        (336, cloth, .16, 1.0), (383, cloth, .16, .9), (345, chain, .07, 1.4), (360, chain, .09, 1.7),
        *((t, drop, v, p) for t, v, p in ((371, .2, 1.1), (437, .16, .9), (541, .2, 1.0), (583, .22, .8), (664, .16, 1.15), (718, .22, .9), (786, .15, 1.05), (846, .2, .85), (946, .16, 1.1), (1082, .28, .8), (1096, .2, 1.0), (1167, .15, .9), (1201, .18, 1.1), (1301, .18, .9), (1396, .15, 1.0), (1462, .18, .85), (1562, .16, 1.1), (1604, .2, .9))),
        *((t, hum, .2, .5) for t in (420, 580, 740, 900, 1085, 1250, 1410, 1570)),
        (866, cloth, .12, 1.2), (930, cloth, .10, 1.1), (996, cloth, .14, 1.0), (1004, chain, .12, 1.3), (1050, cloth, .12, .9), (1062, chain, .08, 1.0),
        (1094, cloth, .12, 1.0), (1132, cloth, .14, .9), (1180, cloth, .10, 1.1), (1216, cloth, .12, 1.0), (1338, cloth, .14, .95), (1482, cloth, .16, .85), (1500, cloth, .12, 1.2), (1588, cloth, .12, .9), (1626, cloth, .16, 1.0),
        # the tear; the wind to it, the cloth in it; the pull; it shuts before him
        (1662, glass, .4, .5), (1662, 'block.respawn_anchor.deplete', .45, .7), (1664, shard, .3, .6), (1674, shard, .25, .5), (1758, shard, .14, .7), (1768, 'block.glass.place', .3, .5),
        (1663, wind, .22, .7), (1667, leaves, .5, .9), (1668, cloth, .25, 1.1), (1680, leaves, .5, 1.1), (1690, cloth, .25, .9), (1699, charge, .25, .8), (1701, wind, .42, .9), (1701, cloth, .35, .8), (1712, cloth, .4, .7), (1713, wet, .35, .8), (1714, heart, .4, .8), (1722, wind, .5, 1.3), (1723, wet, .3, 1.2), (1738, heart, .35, .7), (1756, heart, .28, .6), (1775, heart, .2, .55),
        # she is alone
        (1801, 'block.glass.place', .35, .6), (1804, shard, .16, 1.2), (ALONE + 1, hum, .18, .5), (1808, wet, .14, .7), (1808, cloth, .14, .9), (1811, drop, .25, .8), (1862, cloth, .10, 1.0), (1888, drop, .16, .9)]
    sc.at(PASS + 4, 'stopsound @a[tag=player] hostile minecraft:item.elytra.flying')   # through: the wind is cut off, only his heart is left
    for t in (1784, ALONE):                                   # (nothing is left of the wind; also where a skip has landed)
        sc.at(t, 'stopsound @a[tag=player] hostile')
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
