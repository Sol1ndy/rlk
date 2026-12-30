"""Scene c, 0 .. 200: the fight at its height, ten seconds of it. The player and 라이덴, one choreography for two bodies: tools/player_motion/cine/op_c1.mjs, tools/raiden/clips/op_c1.mjs (their contacts tick by tick in there).

All cameras stand west of the two (x < 280.5): she is on the left, he is on the right. His clip carries his whole way from C_AV; hers stays on the spot, and her body is put to its places here: P1 the lock, P2 the blows,
P3 where she comes out of the sky, P4 far off with the lightning; from P4 she is driven back over the water to LAST."""
import op_fx.effects  # noqa: F401  (all of them first: a part's file takes names out of another's)
from op_fx.effects_c1 import CHARGE, SHAFTS, STAGE, WAYS, add, at, blade, push, touch
from . import api
from .engine import W
from .scene_d import way

X, Y = 280.5, 201.0
P1, P2, P3, P4, LAST = ((X, Y, z) for z in (437.4, 443.68, 445.0, 436.0, 429.0))
FLY, NEAR, UNDER, EMPTY, SKY, DOWN, RUN, FACE, CUT, END = 26, 43, 67, 92, 110, 122, 140, 153, 168, api.SPLIT_C      # the cuts
HEAVE, BLOW4, FALL, AWAY, GRAZE, HIT, THROUGH = 18, 80, 128, 137, 176, 181, 182.5
STRIKES = ((146, 277.6, 445.9), (152, 283.3, 444.4), (158, 278.9, 446.2))            # the bolts beside him: tick, x, z


def build(sc):
    ways(sc)
    shots(sc)
    lightning(sc)
    water(sc)
    sounds(sc)


def ways(sc):
    sc.post(0, None, 'op_air', 'air')                                                        # the colours of the place, to the end of the scene
    sc.av.show(0, api.C_AV, 'op_c1')
    sc.rd.show(0, ((X, Y, P1[2] + push(0)), 0.0), 'op_c1')
    sc.rd.move(0, 8, lambda t: (X, Y, P1[2] + push(t)), 0.0)
    sc.rd.blink(38, (P2, 0.0), 'dash', 'guard', 44)
    sc.rd.blink(99, (P3, 0.0), 'guard', 'air', 112, left=(280.5, 201, 445.75))          # (her clip has carried her two blocks ahead of her place)
    sc.rd.blink(AWAY, (P4, 0.0), 'low', 'guard', 143)
    sc.rd.move(182, 198, driven, 0.0)
    for t in (48, 54, 60, 73, 80, 86):                                                       # the blows carry her two blocks on inside the clip: her round shadow, which stays with her place, goes along
        sc.at(t, f'tp @e[type=minecraft:item_display,tag=rlk_rd_shadow,limit=1] {X} {Y} {at("rd", t, "pelvis")[2]:.2f}')


def driven(t):
    """back over the water after his cut: fast at first, then the feet hold her"""
    u = 1 - (1 - min(1, max(0, (t - THROUGH) / (198 - THROUGH)))) ** 2.6
    return X, Y, P4[2] + (LAST[2] - P4[2]) * u


def jolt(t, k):
    """what a blow at tick t does to the lens: k degrees"""
    return (t - 1, 0, 0), (t + 1, .05 * k, k), (t + 3, -.02 * k, -.45 * k), (t + 5, 0, 0)


def shots(sc):
    # 0-26 the lock, low and near: he drives her back, she stops him; the lens goes with them and in between the two faces
    sc.shot(0, [(0, W(278.0, 201.95, 439.45), W(280.5, 202.55, 438.9)), (8, W(278.05, 202.0, 438.95), W(280.5, 202.55, 438.35)), (HEAVE, W(278.35, 202.05, 438.7), W(280.5, 202.55, 438.2)), (FLY, W(278.4, 202.05, 438.7), W(280.5, 202.5, 438.35))], 'the lock', soft=4, jolt=jolt(HEAVE, .7))
    # 26-43 over the water, wide and from the side: he comes down and slides through the picture away from her; she is gone, and lightning runs over the water at him
    sc.shot(FLY, way(FLY, NEAR, (275.9, 201.4, 440.7), (280.6, 202.85, 440.9), (275.9, 201.4, 442.1), (280.6, 202.75, 442.5)), 'over the water')
    # 43-67 near, from the side: two blows, his leap over the third, his own; the lens all but stands
    sc.shot(NEAR, [(NEAR, W(277.85, 201.5, 445.8), W(280.5, 202.3, 445.15)), (54, W(277.85, 201.5, 446.0), W(280.5, 202.35, 445.4)), (60, W(277.85, 201.5, 445.95), W(280.5, 202.6, 445.35)), (UNDER, W(277.85, 201.5, 446.15), W(280.5, 202.35, 445.7))],
            'near', soft=5, jolt=(*jolt(47, .4), *jolt(62, .8)))
    # 67-92 low beside him, she comes at the lens: the thrust, the blow from above; the shaft runs off
    sc.shot(UNDER, [(UNDER, W(278.3, 201.25, 447.25), W(280.5, 202.5, 445.95)), (80, W(278.25, 201.3, 447.75), W(280.5, 202.45, 446.45)), (EMPTY, W(278.15, 201.35, 448.15), W(280.55, 202.25, 446.8))], 'under it', soft=5, jolt=jolt(BLOW4, .7))
    # 92-110 from the other side: she stands up, his blade comes, and there is nobody; nearer to his face while he looks for her
    sc.shot(EMPTY, way(EMPTY, SKY, (277.75, 201.6, 445.4), (280.6, 202.1, 446.95), (278.7, 201.65, 444.6), (280.65, 202.3, 446.3)), 'nobody')
    # 110-122 before her in the sky, from a little below: the lightning strikes into her blade; she turns it over and drops out of the picture
    sc.shot(SKY, [(SKY, W(278.70, 207.85, 446.95), W(280.15, 209.6, 445.2)), (118, W(278.92, 207.92, 446.68), W(280.2, 209.55, 445.1)), (DOWN, W(279.0, 207.95, 446.6), W(280.2, 209.15, 445.1))], 'in the sky', soft=4)
    # 122-140 low from the west where she comes down: he is on his way over backwards, the water goes up between them; they look at each other
    sc.shot(DOWN, [(DOWN, W(277.6, 201.3, 446.4), W(280.5, 202.2, 446.2)), (FALL, W(277.55, 201.3, 446.8), W(280.5, 202.45, 446.65)), (RUN, W(277.3, 201.3, 447.5), W(280.5, 202.3, 447.3))], 'out of the sky', soft=5, jolt=jolt(FALL, 2.2))
    # 140-153 low behind him: far off before the light she stands again, and he runs at her
    sc.shot(RUN, [(RUN, W(278.6, 201.35, 452.1), W(281.0, 202.1, 446.0)), (145, W(278.65, 201.35, 451.8), W(281.0, 202.1, 445.7)), (FACE, W(278.8, 201.4, 449.6), W(280.9, 202.1, 443.2))], 'far off', soft=5)
    # 153-168 before him: the lens goes back over the water, and he gains on it
    sc.shot(FACE, [(FACE, W(278.5, 201.4, 443.8), W(280.35, 202.0, 446.3)), (162, W(278.65, 201.4, 441.5), W(280.55, 202.05, 443.25)), (CUT, W(278.55, 201.35, 440.1), W(280.5, 202.55, 440.95))], 'between the bolts', soft=5)
    # 168-200 the last one: low, the lens all but stands: he flies through the picture down on her; it goes in to the cut; then it is dragged after her over the water and he is left behind
    sc.shot(CUT, [(CUT, W(277.35, 201.35, 437.8), W(280.5, 202.85, 437.45)), (175, W(277.8, 201.35, 437.5), W(280.5, 202.8, 437.1)), (HIT, W(278.2, 201.4, 437.0), W(280.5, 202.2, 436.6)), (184, W(278.2, 201.4, 436.8), W(280.5, 202.2, 436.2)),
                  (188.5, W(278.1, 201.4, 434.0), W(280.5, 202.05, 431.6)), (194, W(278.45, 201.45, 431.4), W(280.5, 201.95, 429.6)), (END, W(278.8, 201.5, 430.7), W(280.45, 201.8, 429.0))], 'the last one', soft=5, jolt=jolt(HIT, 1.1))
    sc.cover(GRAZE + 1, 'white', 0, 2, 1)                     # the blades are seen to meet; then a tick of white, and half of one
    sc.lens((0, 'half'), (FLY, 'full'), (NEAR, 'half'), (SKY, 'half'), (RUN, 'full'), (FACE, 'half'))


# ---- lightning and water ------------------------------------------------------------------------------------------------------------------------------------------------------------------
def low(p, y=Y):
    return p[0], y, p[2]


def lightning(sc):
    fx = sc.fx
    chest = lambda t: at('rd', t, 'chest')
    # (off after the fourth blow, tick 80, whose burst takes it: there the blade sweeps past the lens, and the sheet on it would be nothing but large squares)
    for t, level in ((0, 'high'), (22, 'low'), (34, 'high'), (81, 'off'), (112, 'high'), (120, 'off'), (122, 'high'), (143, 'high'), (182, 'low'), (188, 'off')):
        sc.rd.volt(t, level)
    # the lock, the heave
    fx(0, 'c1_clash', touch(0))
    for t, *_ in SHAFTS:
        fx(t, f'c1_shaft_{t}', STAGE)
    for t in (4, 6, 10, 12, 15):
        fx(t, 'c1_spark', touch(t))
    fx(HEAVE, 'c1_break', touch(HEAVE))
    # she gathers it, is gone, runs over the water and is there
    fx(38, 'c1_break', chest(38))
    for i in range(4):
        fx(39 + i, f'c1_run_{i}', STAGE)
    fx(43, 'c1_out', low(at('rd', 44, 'pelvis')))
    fx(44, 'c1_clash', chest(44))
    # the blows
    for t in WAYS:
        fx(t, f'c1_way_{t}', STAGE)
    for t in (47, 53, 62, 72):
        fx(t, 'c1_spark' if t == 72 else 'c1_clash', touch(t))
        fx(t + 1, 'c1_spark', touch(t + 1))
    fx(BLOW4, 'c1_break', touch(BLOW4))
    for t in (82, 84):
        fx(t, 'c1_spark', touch(t))
    # his blade goes through what is left of her; far lightning while he looks for her
    fx(100, 'c1_break', (X, Y + 1.35, 445.5))
    fx(105, 'c1_high', (294.0, Y - 1, 446.0))
    # it runs together in the sky, she is there, it strikes into her blade; and down
    fx(110, 'c1_call', STAGE)
    fx(112, 'c1_break', add(chest(112), (.3, 0, -.4)))
    for t in CHARGE:
        fx(t, f'c1_charge_{t}', STAGE)
    for t, x, y, z in ((111, 293.0, 204.0, 434.0), (115, 297.0, 203.0, 442.0)):
        fx(t, 'c1_high', (x, y, z))
    for i in range(3):
        fx(124 + i, f'c1_trail_{i}', STAGE)
    fx(FALL, 'c1_fall', P3)
    fx(AWAY, 'c1_clash', chest(AWAY))
    for i in range(3):
        fx(AWAY + i, f'c1_away_{i}', STAGE)
    # far off she is there again
    for i in range(3):
        fx(RUN + i, f'c1_off_{i}', STAGE)
    fx(142, 'c1_out', P4)
    for i, (t, x, z) in enumerate(STRIKES):
        fx(t, f'c1_strike_{i}', (x, Y, z))
    for t, x, z in ((149, 298.0, 440.0), (155, 283.0, 460.0), (162, 285.5, 457.5)):                                       # and more of them far behind
        fx(t, 'c1_high', (x, Y, z))
    # the blade behind her full of it; the graze; the cut
    fx(GRAZE, 'c1_break', touch(GRAZE))
    fx(HIT, 'c1_spark', add(blade(HIT, .72), (-.08, 0, 0)))
    fx(183, 'c1_cut', STAGE)
    fx(183, 'c1_tear', add(chest(183), (.35, 0, driven(183.6)[2] - P4[2])))
    for t, name in ((185, 'chest'), (188, 'hand_l'), (192, 'chest'), (196, 'neck')):                                         # (where she is two ticks later: they stay in their place, she does not)
        x, y, z = at('rd', t, name)
        fx(t, 'arcs', (x, y, z + driven(t + 2)[2] - P4[2]))


def water(sc):
    fx = lambda t, name, pos, yaw=0.0: sc.fx(t, name, low(pos), yaw)
    foot = lambda who, t, side: at(who, t, 'foot_' + side)
    # the lock: whoever gives way pushes the water; the kick into the heave
    for t, who, side in ((3, 'av', 'l'), (5, 'av', 'r'), (7, 'av', 'l'), (10, 'av', 'l'), (14, 'rd', 'l'), (17, 'rd', 'l')):
        fx(t, 'c1_foot', foot(who, t, side))
    for t in (0, 2, 4, 6):
        fx(t, 'c1_slide', foot('rd', t, 'r'), 180.0)
    # he comes down and slides
    fx(27, 'c1_plunge', at('av', 27, 'pelvis'))
    for t in range(28, 44, 3):
        fx(t, 'c1_slide', foot('av', t, 'l' if t % 2 else 'r'))
    fx(44, 'c1_foot', P2)
    # her point goes into the water and is torn through it under his feet; he comes down again and is thrown off
    fx(54, 'c1_point', at('rd', 54, 'tip'))
    fx(55, 'c1_plunge', at('av', 55, 'pelvis'))
    fx(57, 'c1_foot', at('rd', 57, 'tip'))
    fx(62, 'c1_plunge', at('av', 62, 'pelvis'))
    # the retreat: the feet that are pushed, the feet that step
    for t in (47, 50, 64, 67, 81, 83):
        fx(t, 'c1_slide', foot('av', t, 'l'))
    for t, who, side in ((46, 'rd', 'l'), (50, 'rd', 'r'), (53, 'rd', 'l'), (69, 'rd', 'r'), (72, 'rd', 'l'), (77, 'av', 'r'), (78, 'av', 'l'), (79, 'rd', 'l'), (92, 'av', 'l'), (101, 'av', 'r'), (102, 'av', 'l')):
        fx(t, 'c1_foot', foot(who, t, side))
    fx(86, 'c1_point', at('rd', 86, 'tip'))
    for t in (91, 95):
        fx(t, 'ripple', at('rd', t, 'tip'))
    fx(100, 'ripple', (X, Y, 445.7))
    # off the ground and over backwards; the ring she makes, and its curtain
    fx(DOWN, 'c1_plunge', at('av', 121, 'pelvis'))
    fx(FALL + 1, 'c1_crown', P3, 57.0)
    fx(131, 'c1_plunge', at('av', 131, 'pelvis'))
    for t in (133, 136):
        fx(t, 'c1_slide', foot('av', t, 'l'))
    fx(RUN, 'c1_veil', (X, Y, 448.6))
    for t, x, z in ((143, 281.8, 447.1), (145, 280.9, 446.2), (151, 282.0, 447.4)):                    # the last of it falls on the water
        fx(t, 'ripple', (x, Y, z))
    sc.fx(147, 'c1_through', (at('av', 147, 'chest')[0], Y + 1.1, 448.6))
    for t in range(144, 165, 4):
        fx(t, 'c1_foot', foot('av', t, 'l' if t % 8 == 0 else 'r'))
    fx(166, 'c1_plunge', foot('av', 165, 'r'))
    # her blade through the water at him; he comes down; she is driven back and ploughs it up
    fx(174, 'c1_scoop', (280.15, Y, 436.9), 0.0)
    fx(178, 'c1_plunge', at('av', 178, 'pelvis'))
    for t in range(HIT + 2, 197, 3):
        x, _y, z = foot('rd', t, 'l' if t % 2 else 'r')
        fx(t, 'c1_slide', (x, Y, z + driven(t)[2] - P4[2]), 180.0)


# ---- what is heard ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def sounds(sc):
    """steel on wood, the crack of small lightning, water; a hole of silence when she is gone, and thunder when she comes down"""
    bolt, thunder, spark, gone, ring, iron, wood = 'entity.lightning_bolt.impact', 'entity.lightning_bolt.thunder', 'entity.bee.sting', 'block.respawn_anchor.deplete', 'item.trident.hit_ground', 'block.anvil.land', 'item.shield.block'
    swing, grind, swim, splash, wet, wave, drop = 'entity.player.attack.sweep', 'block.grindstone.use', 'entity.player.swim', 'entity.player.splash.high_speed', 'entity.generic.splash', 'item.trident.riptide_1', 'block.pointed_dripstone.drip_water_into_cauldron'
    cloth, wind, heart = 'item.armor.equip_leather', 'entity.breeze.wind_burst', 'entity.warden.heartbeat'
    heard = [
        # the lock: the blow that the cut comes in on, the blades grind; the heave
        (0, ring, .6, 1.5), (0, iron, .14, 1.8), (0, bolt, .3, 1.7), *((t, spark, .2, 2) for t in (4, 6, 10, 12, 15)), (2, grind, .25, 1.6), (10, grind, .22, 1.8), *((t, swim, .14, 1.2) for t in (2, 6, 9, 14)), (15, cloth, .3, .9),
        (HEAVE, 'item.mace.smash_air', .45, 1.3), (HEAVE, ring, .6, 1.2), (HEAVE, bolt, .5, 1.4), (HEAVE + 1, swing, .5, .7), (HEAVE + 2, wind, .3, 1.5),
        # he slides; sparks round her, she is gone, comes over the water and is there
        (27, splash, .4, 1.2), (28, wave, .22, 1.4), *((t, swim, .22, .8) for t in (31, 36, 41)), *((t, spark, .16, 2) for t in (30, 33, 36, 38)), (35, cloth, .16, .8),
        (38, gone, .35, 1.7), (38, bolt, .3, 1.9), *((t, spark, .25, 1.8) for t in (39, 40, 41, 42)), *((t, wet, .16, 1.5) for t in (40, 42)), (41, bolt, .3, 1.8), (43, bolt, .55, 1.4), (44, wind, .3, 1.6),
        # two blows; the blade goes through the water, he is over it and comes down on her; she throws him off
        (45, swing, .5, .8), (47, ring, .6, 1.5), (47, iron, .12, 1.9), (47, bolt, .28, 1.8), (51, swing, .45, 1), (53, wood, .45, 1.4), (53, ring, .5, 1.7), (53, bolt, .26, 1.9), (54, wet, .2, 1.5),
        (55, cloth, .25, 1.2), (56, swing, .5, 1.1), (57, wave, .3, 1.7), (57, splash, .25, 1.4), (60, swing, .4, 1.3), (62, ring, .65, 1.3), (62, iron, .16, 1.6), (62, bolt, .4, 1.5), (62, splash, .3, 1.1), (63, grind, .3, 1.6),
        (64, 'item.mace.smash_air', .35, 1.4), (65, wind, .3, 1.4), *((t, swim, .2, .9) for t in (64, 67)),
        # the thrust, the blow from above; the shaft runs off, the point falls into the water
        (70, 'item.spear.use', .5, 1.2), (72, ring, .55, 1.8), (72, grind, .3, 1.9), (72, bolt, .28, 1.8), (78, swing, .6, .65), (BLOW4, iron, .22, 1.5), (BLOW4, ring, .7, 1.2), (BLOW4, bolt, .5, 1.4), (BLOW4, wet, .2, 1.3),
        (82, grind, .32, 1.7), (86, wet, .22, 1.5), (89, swing, .22, 1.4), *((t, swim, .16, 1.3 + t % 3 * .1) for t in (50, 69, 78, 92, 96)),
        # his blade goes through nothing: one crack, and it is still. Drops, a heart, thunder far away
        (99, swing, .55, 1.1), (100, gone, .4, 1.6), (100, bolt, .35, 1.8), (104, drop, .5, .9), (105, thunder, .14, .8), (107, heart, .4, .8), (109, cloth, .2, 1.1),
        # up there it runs together, strikes into her blade; the spear comes round
        (110, bolt, .3, 1.9), (111, spark, .25, 1.7), (112, bolt, .55, 1.5), (112, gone, .25, 1.9), (113, thunder, .22, 1.2), (114, bolt, .4, 1.7), (116, bolt, .35, 1.9), (118, swing, .5, .75), (120, cloth, .25, .9),
        # out of the sky; he is over backwards and slides
        (122, wet, .3, 1.2), (123, 'item.trident.riptide_2', .3, .9), (125, swing, .3, 1.5), (FALL, thunder, .55, 1.1), (FALL, bolt, .8, .9), (FALL, 'item.mace.smash_ground_heavy', .55, .8), (FALL, splash, .55, .8),
        (131, splash, .3, 1.2), *((t, swim, .25, .9) for t in (133, 136)), (AWAY, gone, .35, 1.7), (AWAY, bolt, .35, 1.8), *((t, spark, .22, 1.8) for t in (138, 139, 140, 141)), (142, bolt, .3, 1.4),
        # through the falling water, between the bolts, and up
        (RUN, 'weather.rain', .3, 1.3), (147, splash, .35, 1.4), *((t, swim, .28, 1.2 + t % 3 * .1) for t in range(144, 165, 4)), *((t, bolt, .6, p) for (t, _x, _z), p in zip(STRIKES, (1.2, 1.35, 1.05))), *((t, wet, .3, 1.1) for t, _x, _z in STRIKES),
        (146, thunder, .22, 1.3), (158, thunder, .25, 1.1), (166, splash, .3, 1.4), (167, 'entity.ender_dragon.flap', .2, 1.7),
        # the last one: the blade behind her cracks, comes through the water; the two graze; his cut
        *((t, spark, .22, 2) for t in (168, 170, 171, 173)), (173, wave, .35, 1.6), (174, swing, .5, .8), (GRAZE, ring, .8, 1.4), (GRAZE, iron, .2, 1.8), (GRAZE, bolt, .7, 1.2), (178, swim, .35, 1),
        (180, swing, .7, .95), (HIT, 'entity.player.attack.strong', .6, .7), (HIT, bolt, .7, 1.5), (HIT, wind, .45, 1), (HIT + 1, wave, .28, .9), *((t, swim, .3, .8) for t in (184, 188)), (189, wet, .16, 1.4), (190, 'item.armor.equip_chain', .16, .8),
        (192, spark, .12, 2), (194, drop, .5, .9), (198, drop, .35, 1.1)]
    sc.at(102, 'stopsound @a[tag=player] hostile')
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
