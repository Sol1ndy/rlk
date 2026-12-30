"""Scene f, 0 .. 200: the fight against the armour, ten seconds of it: the small quick one against the giant. The player and 라이덴, one choreography for two bodies: tools/player_motion/cine/op_f1.mjs, tools/raiden/clips2/p2_f1.mjs
(her great blade caught, up its shaft, thrown between the great hands, four lances, under the wide cut, the blow into the ring; the armour reels).

All cameras stand west of the two (x < 280.5): she is on the left, he is on the right. His clip carries his whole way from F_AV; her place moves (hers): on to the wide cut, back from his blow."""
import math

from op_fx.effects_f1 import BLOW, OUT, STAGE, WAYS, at, hers, touch
from . import api
from .engine import W

X, Y = 280.5, 201.0
CLIMB, HANDS, SPEARS, UNDER, CUT, LEAP, END, LAST = 26, 50, 74, 110, 133, 155, 168, 181                                    # the cuts
CAUGHT, TORN, CLAP, LAND, SLAM, SLAP, DOWN = 2, 45, 63, 68, 177, 179, 182
LANCES = ((78, 1.0), (86, -.6), (93, .9), (99, .3))                                                # tick in the water, how far beside his way


def build(sc):
    sc.post(0, None, 'op_air', 'air')                                                                # the colours of the place, to the end of the scene
    sc.av.show(0, api.F_AV, 'op_f1')
    sc.rd.show(0, ((X, Y, hers(0)), 0.0), 'p2_f1')
    sc.rd.move(1, 199, lambda t: (X, Y, hers(t)), 0.0)
    shots(sc)
    lightning(sc)
    water(sc)
    sounds(sc)


def jolt(t, k):
    """what a blow at tick t does to the lens: k degrees"""
    return (t - 1, 0, 0), (t + 1, .05 * k, k), (t + 3, -.02 * k, -.45 * k), (t + 5, 0, 0)


def shots(sc):
    sc.shot(0, [(0, W(278.35, 201.5, 444.9), W(280.6, 202.2, 446.0)), (5, W(278.1, 201.4, 444.9), W(280.6, 202.1, 446.1)), (17, W(276.1, 201.3, 446.0), W(280.4, 202.4, 444.4)), (CLIMB, W(275.9, 201.3, 446.2), W(280.4, 202.4, 444.4))], 'caught', soft=4, jolt=jolt(CAUGHT, 1.0))
    sc.shot(CLIMB, [(CLIMB, W(277.5, 201.4, 446.2), W(280.6, 202.1, 444.4)), (40, W(277.0, 201.6, 445.4), W(280.0, 203.2, 442.8)), (HANDS, W(276.8, 201.8, 445.6), W(279.4, 205.4, 442.8))], 'up the shaft')
    sc.shot(HANDS, [(HANDS, W(276.7, 206.3, 444.0), W(280.2, 207.9, 443.7)), (57, W(276.8, 206.3, 444.3), W(280.2, 207.6, 444.1)), (68, W(276.6, 202.0, 446.6), W(280.2, 202.7, 445.2)), (SPEARS, W(276.6, 201.5, 447.0), W(280.2, 202.7, 445.4))], 'between the hands', soft=4, jolt=jolt(CLAP, .5))
    sc.shot(SPEARS, [(SPEARS, W(277.7, 201.4, 453.4), W(280.6, 202.5, 455.9)), (86, W(277.6, 201.4, 451.2), W(280.6, 202.45, 452.5)), (98, W(277.2, 201.4, 449.8), W(280.4, 202.4, 448.4)), (UNDER, W(276.8, 201.35, 448.6), W(280.2, 202.6, 444.8))], 'the spears')
    sc.shot(UNDER, [(UNDER, W(276.9, 201.3, 447.2), W(280.4, 202.1, 445.9)), (124, W(276.6, 201.25, 446.5), W(280.4, 202.05, 445.1)), (CUT, W(276.7, 201.3, 446.4), W(280.4, 202.2, 444.3))], 'under the blade')
    sc.shot(CUT, [(CUT, W(277.0, 201.6, 447.0), W(280.4, 202.7, 443.6)), (143, W(277.2, 201.7, 446.8), W(280.4, 202.9, 443.3)), (150, W(277.4, 201.7, 446.3), W(280.4, 203.3, 443.1)), (LEAP, W(277.7, 201.8, 445.8), W(280.4, 204.1, 443.0))], 'over the arm', soft=4)
    # near him, a little under him: the fall into the ring; from the blow on the lens gives way
    sc.shot(LEAP, [(LEAP, W(278.85, 203.9, 444.3), W(280.6, 205.2, 443.05)), (157, W(278.8, 203.87, 444.3), W(280.6, 205.1, 443.0)), (BLOW, W(278.75, 203.85, 444.3), W(280.6, 204.35, 442.95)), (END, W(278.4, 203.6, 445.1), W(280.55, 204.0, 442.4))], 'into the ring', soft=4, jolt=jolt(BLOW, 1.4))
    sc.shot(END, [(END, W(278.9, 201.35, 446.4), W(280.2, 204.3, 440.6)), (174, W(279.0, 201.35, 446.4), W(280.2, 203.6, 440.6)), (LAST, W(279.0, 201.35, 446.3), W(280.1, 203.1, 440.6))], 'it reels', soft=3, jolt=jolt(SLAM, 1.4))
    sc.shot(LAST, [(LAST, W(275.1, 201.4, 448.0), W(280.4, 203.1, 445.7)), (199, W(275.6, 201.4, 447.6), W(280.4, 202.9, 445.6))], 'it is caught', soft=5)
    sc.cover(BLOW + 1, 'white', 0, 2, 1)
    sc.lens((0, 'half'), (CLIMB, 'full'), (LEAP, 'half'), (END, 'full'), (LAST, 'wide'))


# ---- lightning and water ------------------------------------------------------------------------------------------------------------------------------------------------------------------
def low(p):
    return p[0], Y, p[2]


def lightning(sc):
    fx = sc.fx
    for t, level in ((0, 'high'), (19, 'low'), (28, 'off'), (44, 'high'), (54, 'low'), (110, 'low'), (124, 'high'), (128, 'off'), (152, 'high'), (BLOW + 1, 'off')):
        sc.rd.volt(t, level, part='v_g')
    for part in ('v_l', 'v_r'):
        sc.rd.volt(50, 'high', part=part)
        sc.rd.volt(66, 'off', part=part)
    for t in WAYS:
        fx(t, f'f1_way_{t}', STAGE)
    # the blow from above, and the blades that grind on each other
    fx(CAUGHT, 'c1_break', touch(CAUGHT))
    for t in (4, 7, 9, 12, 15, 17):
        fx(t, 'c1_spark', touch(t))
    # the two palms come together where he was
    sc.at(CLAP, f'execute positioned {X - 1.05:.2f} {Y + 6.9:.2f} {hers(CLAP) + 3.9:.2f} rotated 0 0 run function rlk:boss/raiden/fx/p2/clap')
    # four lances gather beside her, are thrown, and come out of the sky where he has just been
    for i, (t, side) in enumerate(LANCES):
        lance(sc, i, t, side)
        foot = where(t, side)
        fx(t, 'c1_clash', (foot[0], Y + .4, foot[2]))
        fx(t + 5, 'arcs', (foot[0], Y + .9, foot[2]))
    # his blade in the ring
    x, y, z = at('rd', BLOW + 1, 'halo')
    fx(BLOW, 'c1_clash', at('av', BLOW, 'tip'))
    fx(BLOW + 1, 'f1_blow', (x, y, z + .3))
    for i in range(len(OUT)):
        fx(BLOW + 1 + 3 * i, f'f1_out_{i}', STAGE)
    sc.at(BLOW + 1, f'execute positioned {x:.2f} {y + .5:.2f} {z + .2:.2f} rotated -65 0 run function rlk:boss/raiden/fx/p2/burst')
    sc.at(BLOW + 3, f'execute positioned {x:.2f} {y + .5:.2f} {z + .2:.2f} rotated 50 0 run function rlk:boss/raiden/fx/p2/tear')
    # what is left of it runs over the armour
    for t, name in ((170, 'halo'), (174, 'elbow'), (179, 'halo'), (184, 'shoulder'), (190, 'halo')):
        fx(t, 'arcs', at('rd', t + 1, name))


def dips(t):
    """where the shaft or the blade of her glaive goes into the water"""
    a, b = at('rd', t, 'fist'), at('rd', t, 'tip')
    u = min(1, (a[1] - Y) / max(.01, a[1] - b[1]))
    return a[0] + (b[0] - a[0]) * u, Y, a[2] + (b[2] - a[2]) * u


def where(t, side):
    """the place a lance that lands at tick t goes to: a little beside the one he has just left"""
    x, _y, z = at('av', t - 3, 'pelvis')
    return x + side * .5, Y, z + .5


def lance(sc, i, t, side):
    """lance i of the fight (fx/p2/spear, 4.9 blocks long, its middle in its place): it grows beside her from tick 60 on, is thrown up at 70, comes down in three ticks, sticks in the water for 6 and burns down to a thread"""
    who, (x, y, z) = f'@e[type=minecraft:item_display,tag=rlk_rd_lc{i},limit=1]', at('rd', 66, 'halo')
    x, y, z, out = x + (1.8, 2.7, 3.6, 4.5)[i], y + (.9, 1.5, 1.7, 1.5)[i], z - (.2, .5, .8, 1.1)[i], (-10.0, -26.0, -42.0, -58.0)[i]
    d = lambda yaw, pitch: (-math.sin(math.radians(yaw)) * math.cos(math.radians(pitch)), -math.sin(math.radians(pitch)), math.cos(math.radians(yaw)) * math.cos(math.radians(pitch)))
    go = lambda k, p, back, yaw, pitch: sc.at(k, 'tp {} {:.2f} {:.2f} {:.2f} {:.1f} {:.1f}'.format(who, *(a - b * back for a, b in zip(p, d(yaw, pitch))), yaw, pitch))
    sc.at(60 + i, f'execute positioned {x:.2f} {y:.2f} {z:.2f} rotated {out:.1f} -52.0 run function rlk:boss/raiden/fx/p2/spear {{i:{i}}}')
    for k, back in ((69, .4), (70 + i // 2, -5.0), (71 + i // 2, -14.0), (72 + i // 2, -30.0)):
        go(k, (x, y, z), back, out, -52.0)
    # it passes close to the lens: from here on a thin line, a little shorter, and it is gone before the next one stands (the last two stand nearer to the lens: thinner)
    w = 0.4 if i > 1 else 0.7
    sc.at(73, f'data merge entity {who} {{start_interpolation:0,interpolation_duration:0,transformation:{{scale:[{w}f,{w}f,1.75f]}}}}')
    for k, back in ((74, 40.0), (t - 2, 27.0), (t - 1, 14.0), (t, 1.6)):
        go(k, where(t, side), back, side * 12.0, 56.0)
    sc.at(t + 3, f'data merge entity {who} {{start_interpolation:0,interpolation_duration:3,transformation:{{scale:[0.05f,0.05f,1.75f]}}}}')
    sc.at(t + 6, f'kill {who}')


def water(sc):
    fx = lambda t, name, pos, yaw=0.0: sc.fx(t, name, low(pos), yaw)
    foot = lambda t, side: at('av', t, 'foot_' + side)
    # he is driven back; the blade beside him; he is on the shaft
    fx(CAUGHT, 'c1_plunge', at('av', CAUGHT, 'pelvis'))
    for t in (3, 5, 8, 11, 14):
        fx(t, 'c1_slide', foot(t, 'l' if t % 2 else 'r'))
    fx(20, 'c1_plunge', dips(21))
    fx(24, 'c1_foot', foot(23, 'l'))
    for t in (29, 33, 38):
        fx(t, 'ripple', dips(t))
    fx(TORN, 'f1_slam', dips(TORN - 1))
    # he comes down, runs, and slides
    fx(LAND, 'c1_plunge', at('av', LAND, 'pelvis'))
    fx(70, 'c1_slide', foot(70, 'r'))
    for i in range(12):
        t = 73 + 3.4 * i
        fx(round(t), 'c1_foot', foot(t + .6, 'rl'[i % 2]))
    for i, (t, side) in enumerate(LANCES):
        fx(t, 'f1_hit', where(t, side))
    fx(116, 'c1_plunge', at('av', 117, 'pelvis'))
    for t in range(118, 131, 2):
        fx(t, 'c1_slide', foot(t, 'l' if t % 4 else 'r'), 180.0)
    sc.at(124, f'execute positioned {X} {Y} {hers(124):.2f} rotated 0 0 run function rlk:boss/raiden/fx/p2/gust')
    fx(137, 'c1_foot', foot(138, 'r'))
    fx(144, 'c1_slide', foot(144, 'r'))
    fx(145, 'c1_foot', foot(144, 'r'))
    # the armour: the point of the blade, the flat of the hand; he comes down
    fx(SLAM, 'f1_slam', dips(SLAM + 1))
    x, _y, z = at('rd', SLAP + 1, 'palm_l')
    fx(SLAP, 'f1_slap', (x + .25, Y, z + .75))
    for t in (183, 188):
        fx(t, 'ripple', dips(t))
    fx(DOWN, 'c1_plunge', at('av', DOWN, 'pelvis'))
    for t in (184, 187, 190):
        fx(t, 'c1_slide', foot(t, 'l' if t % 2 else 'r'))


# ---- what is heard ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def sounds(sc):
    """everything of hers is low and heavy, wood and iron; his is light: steel, cloth, feet in the water"""
    bolt, thunder, spark, ring, iron, wood = 'entity.lightning_bolt.impact', 'entity.lightning_bolt.thunder', 'entity.bee.sting', 'item.trident.hit_ground', 'block.anvil.land', 'item.shield.block'
    swing, grind, swim, splash, wet, wave = 'entity.player.attack.sweep', 'block.grindstone.use', 'entity.player.swim', 'entity.player.splash.high_speed', 'entity.generic.splash', 'item.trident.riptide_1'
    cloth, wind, plate, heavy, creak, step = 'item.armor.equip_leather', 'entity.breeze.wind_burst', 'item.armor.equip_netherite', 'item.mace.smash_ground_heavy', 'block.wooden_door.close', 'block.copper.step'
    heard = [
        # the great blade on his; it grinds, slips off, falls into the water
        (0, swing, .6, .5), (CAUGHT, ring, .7, .9), (CAUGHT, iron, .22, 1.1), (CAUGHT, bolt, .4, 1.4), (CAUGHT, splash, .3, 1.1), *((t, grind, .25, p) for t, p in ((5, 1.2), (11, 1.4), (17, 1.8))), *((t, spark, .18, 2) for t in (4, 7, 9, 12, 15)),
        *((t, swim, .2, .9) for t in (4, 8, 12)), (8, creak, .2, .6), (18, ring, .4, 1.6), (20, heavy, .3, 1.3), (20, splash, .45, .8), (23, cloth, .25, 1.3),
        # up the shaft: wood and iron under his feet; the arm throws him
        *((t, step, .4, 1.1 + .06 * i) for i, t in enumerate((27, 30, 33, 37, 40))), (41, plate, .4, .7), (TORN, wave, .35, .8), (TORN, splash, .4, .9), (46, swing, .6, .55), (48, wind, .4, 1.2), (49, cloth, .3, 1.1),
        # between the hands
        (52, plate, .35, .6), (57, swing, .5, .5), (CLAP, heavy, .55, .8), (CLAP, iron, .2, .7), (CLAP, bolt, .5, 1.2), (63, wind, .35, .8), (LAND, splash, .4, 1.2), (70, swim, .25, 1),
        *((60 + i, spark, .2, 1.4 + .1 * i) for i in range(4)), (72, 'item.trident.throw', .4, .8),
        # the lances
        *((t - 2, 'item.trident.throw', .45, 1.2) for t, _s in LANCES), *((t, bolt, .6, p) for (t, _s), p in zip(LANCES, (1.3, 1.45, 1.2, 1.5))), *((t, splash, .35, 1) for t, _s in LANCES), (87, thunder, .2, 1.3), (101, thunder, .22, 1.1),
        *((round(73 + 3.4 * i), swim, .24, 1.2 + i % 3 * .1) for i in range(12)),
        # the wide cut over him
        (112, plate, .4, .6), (116, splash, .3, 1.4), *((t, swim, .25, .8) for t in (119, 123, 127)), (121, swing, .8, .5), (123, wind, .5, .7), (124, wave, .3, 1.2), (137, swim, .25, 1.2),
        # up, and the blow
        (144, splash, .3, 1.3), (147, step, .45, .9), (151, 'entity.ender_dragon.flap', .22, 1.6), (152, plate, .4, .6), (157, swing, .7, .9), (BLOW, 'entity.player.attack.crit', .6, .7), (BLOW, iron, .3, .8), (BLOW, ring, .8, 1), (BLOW + 1, bolt, .9, .9), (BLOW + 1, thunder, .5, 1.2),
        (BLOW + 1, heavy, .5, .7), (BLOW + 2, 'block.glass.break', .3, .6),
        # it reels: wood that gives, the blade in the water, the hand on the water; then only drops
        (166, cloth, .25, 1), (166, creak, .4, .5), (171, plate, .5, .5), (SLAM, heavy, .5, .6), (SLAM, splash, .6, .6), (SLAM, iron, .16, .6), (DOWN, splash, .3, 1.4), (SLAP, wet, .6, .5), (SLAP, heavy, .3, .5), (184, creak, .3, .5), (184, swim, .25, .8), (190, spark, .12, 1.6), (193, plate, .2, .6),
        (196, 'block.pointed_dripstone.drip_water_into_cauldron', .4, .9)]
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
