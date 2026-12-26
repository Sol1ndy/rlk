"""Scene c, 200 .. 500: the stand-off and the change. After ten seconds of fighting everything is still; 홍련 is there again; then the lightning comes over the water to 라이덴, and she rises.
The figures' own motion: tools/raiden/clips/op_c2.mjs, tools/player_motion/cine/op_c2.mjs, tools/scarlet_op_c2.mjs (all named op_c2; the last two run on to 590). The lightning: tools/op_fx/effects_c2.py."""
import math
from random import Random

from . import api
from .engine import HR, RD, ST, mix
from .scene_d import way

S, BESIDE, CAME, CRAWL, FACE, RISE, CALM, EYES, SKY, END = api.SPLIT_C, 228, 234, 268, 306, 352, 396, 442, 456, api.ARMOR_C
(CX, CY, CZ), _ = api.PLANE_C, 0


def build(sc):
    sc.av.put(S, api.C_AV)
    sc.av.play(S, 'op_c2')
    sc.rd.put(S, (api.PLANE_C, 0.0))
    sc.rd.play(S, 'op_c2')
    sc.hr.show(CAME - 2, api.C_HR, 'op_c2')                   # (no sooner: the water mirrors a figure that is there, seen or not)
    shots(sc)
    faces(sc)
    for t, i in ((307, 161), (404, 162), (446, 163)):
        sc.line(t, i)
    sc.at(RISE + 3, 'function rlk:view/talk/end')              # 홍련's line goes before 라이덴's feet leave the water: it would stand on them
    sc.at(END + 3, 'function rlk:view/talk/end')               # the pillar takes her last words with it: the armour comes without letters
    blade(sc)
    still(sc)
    comes(sc)
    crawl(sc)
    sealed(sc, (CAME + 4, RISE))
    rages(sc)
    calm(sc)
    to_the_sky(sc)
    steps(sc, ((sc.av, ((221, 'r'), (235, 'l'))), (sc.rd, ((222, 'r'), (234, 'l'))), (sc.hr, ((CAME + 1, 'l'), (CAME + 1, 'r')))))
    sounds(sc)


def shots(sc):
    # ---- 200-228 the stand-off, from the side: 라이덴 left, the player right, nine blocks of water between them; both are still low from the last blow and draw themselves up. The lens comes very slowly nearer
    sc.shot(S, way(S, BESIDE, (275.3, 201.32, 445.0), (280.5, 202.05, 445.0), (275.9, 201.36, 445.0), (280.5, 202.03, 445.0)), 'the stand-off')
    # ---- 228-268 before the player, low: the petals come together at his side, 홍련 stands there, he looks at her; she lifts her head from under the brim, to 라이덴, who stands behind the lens
    sc.shot(BESIDE, [(BESIDE, ST(.12, 1.10, 2.55), ST(1.02, 1.30, 0)), (CRAWL, ST(.36, 1.12, 2.26), ST(1.07, 1.33, 0))], 'beside him')
    # ---- 268-306 over the water to her feet: low, but so high that the lines that run over the water are seen in their windings and not from the edge
    sc.shot(CRAWL, [(CRAWL, RD(-.50, 1.10, 6.1), RD(0, .92, 0)), (FACE, RD(-.30, .82, 3.15), RD(0, .86, 0))], 'over the water')
    # ---- 306-352 홍련's face, from her left: so it turns to the lens when she looks at the player, and the arm at the brim stays behind it
    sc.shot(FACE, [(FACE, HR(-.56, 1.36, 1.22), HR(.06, 1.75, 0)), (RISE, HR(-.52, 1.37, 1.04), HR(.05, 1.78, 0))], 'her face')
    # ---- 352-396 she leaves the water, the lens rises with her
    sc.shot(RISE, [(RISE, RD(-.98, .22, 1.95), RD(0, .82, 0)), (RISE + 10, RD(-.96, .24, 1.98), RD(0, .92, 0)), (CALM, RD(-.66, 1.08, 2.15), RD(0, 2.05, 0))], 'up')
    # ---- 396-442 her face, from her left, so far round that the vortex stands free beside it (and that the cut to the front is a cut)
    sc.shot(CALM, [(CALM, RD(-.72, 2.42, 1.02), RD(.04, 2.66, 0)), (EYES, RD(-.58, 2.48, .76), RD(.02, 2.72, 0))], 'calm')
    # ---- 442-500 her eyes, from the front, as near as the lens comes; they open. When she draws herself together it goes back with her, sees the spear go up out of the picture, and sinks until all of it stands before the sky
    sc.shot(EYES, [(EYES, RD(-.03, 2.62, .80), RD(0, 2.70, 0)), (EYES + 7, RD(-.04, 2.60, .88), RD(0, 2.69, 0)), (463, RD(-.33, 2.12, 1.88), RD(-.09, 2.50, 0)), (END, RD(-1.05, .32, 2.45), RD(-.08, 2.42, 0))], 'to the sky')
    sc.lens((S, 'wide'), (BESIDE, 'half'), (CRAWL, 'full'), (FACE, 'half'), (RISE, 'full'), (CALM, 'near'), (EYES, 'half'), (SKY, 'full'))


def faces(sc):
    """라이덴's eyes: half shut from the first lightning on, closed on the way up, half open before the lens, and at 444 on the player"""
    for t, f in ((292, 'half'), (358, 'closed'), (CALM, 'half'), (EYES + 2, 'open')):
        sc.at(t, *sc.rd._on('function rlk:boss/raiden/rig/face/' + f))


def blade(sc):
    """the lightning on her blade (the rig's own part, pv.py does not draw it): a thin line on it from the first strikes at her feet on; all of it in the storm and when it points to the sky"""
    for t, level in ((292, 'low'), (RISE + 4, 'high'), (CALM, 'low'), (470, 'high')):          # (at 500 the second rig takes over: this one goes, and the lightning with it)
        sc.rd.volt(t, level)


# ---- the quiet after the fight ----------------------------------------------------------------------------------------------------------------------------------------------------------------
def still(sc):
    """what is left of the last blow: a ring runs away from the feet of each of the two, water drops from the blades"""
    for who in (sc.rd, sc.av):
        x, _y, z = who.joint(S, 'pelvis')
        sc.fx(S, 'c2_wave', (x, CY, z))
    for who, ticks in ((sc.rd, (203, 208, 214, 219, 225)), (sc.av, (205, 211, 218, 224))):
        for t in ticks:
            sc.fx(t, 'c2_drip', who.joint(t, 'tip'))


# ---- 홍련 comes as she goes: petals --------------------------------------------------------------------------------------------------------------------------------------------------------------
def comes(sc):
    """petals from all round into the place at the player's right; she is there in the thick of them"""
    look = 'function rlk:boss/scarlet/rig/look/form/'
    for t, form in ((CAME - 2, 'fade2'), (CAME - 1, 'fade1'), (CAME, 'normal')):
        sc.at(t, *sc.hr._on(look + form))
    for t in (221, 223, 225, 227, 229, 231):
        sc.fx(t, 'c2_gather', *api.C_HR)
    for t in (CAME, CAME + 2):                                 # the rest flies on past her. (Not with the burst of her own fight: the game leaves its twenty leaves hanging before her)
        sc.fx(t, 'c2_part', *api.C_HR)


# ---- the lightning over the water ------------------------------------------------------------------------------------------------------------------------------------------------------------
def spot(phi, r):
    """r away from her in the direction phi (a yaw: 0 = south, where the two stand; 90 = west)"""
    a = math.radians(phi)
    return CX - r * math.sin(a), CY, CZ + r * math.cos(a)


def runs(sc, rnd, t, p, q):
    """a line comes over the water from p to q (x, z): it runs 3 blocks, dies, runs on a little beside. -> the tick in which it is there"""
    (x, z), (a, b) = p, q
    n = max(1, round(math.hypot(a - x, b - z) / 2.8))
    for i in range(n):
        u, off = (i + 1) / n, 0 if i + 1 == n else rnd.uniform(-.45, .45)
        x1, z1 = p[0] + (a - p[0]) * u + off, p[1] + (b - p[1]) * u + off * .5
        sc.fx(t, 'c2_run', (x, CY, z), math.degrees(math.atan2(x - x1, z1 - z)))
        x, z, t = x1, z1, t + 4
    return t


def chain(sc, rnd, t, phi, far):
    """the same from the direction phi to her feet"""
    (x, _, z), (a, _, b) = spot(phi, far), spot(phi, .2)
    return runs(sc, rnd, t, (x, z), (a, b))


def crawl(sc):
    """268 .. 352: from all sides to her feet, one after the other, then more and more"""
    rnd = Random(268)
    ways = [(262, 150, 8.6), (269, -34, 8.4), (274, 104, 8.6), (279, 47, 8.3), (283, -118, 8.6), (287, 172, 8.8), (290, -62, 8.4), (293, 26, 8.2), (296, 82, 8.6), (299, -20, 5.6)]
    for i, (t, phi, far) in enumerate(ways):
        there = chain(sc, rnd, t, phi, far)
        if there < FACE:
            sc.fx(there - 1, 'c2_hop', spot(phi, .55))
            if i % 2 == 0:
                sc.fx(there, 'c2_wave', (CX, CY, CZ))
    for t, phi, r in ((280, 60, 1.3), (284, -70, 1.0), (287, 34, 2.1), (290, -50, 1.5), (293, 140, 1.4), (295, 52, 2.2), (298, -100, 1.0), (300, 150, 1.6), (302, 70, 1.1), (304, 10, .7)):
        sc.fx(t, 'c2_rise', spot(phi, r))
    for t, phi, r in ((291, 198, 13), (300, 158, 10)):
        sc.fx(t, 'c2_bolt', spot(phi, r))
    # behind 홍련 (the lens looks south past her): out of the south to 라이덴, some close beside her
    (hx, _, hz), _yaw = api.C_HR
    for t, (x, z), (a, b) in ((302, (2.6, 12.5), (1.2, .8)), (308, (-3.5, 13), (-2.2, 4)), (315, (.6, 14), (.9, 2.6)), (321, (4.6, 11), (2.2, 1.8)), (328, (-2.4, 12.5), (-1.7, 3.6)), (334, (2.0, 13.5), (1.3, 1.6)), (341, (-4.6, 11), (-2.4, 3.4)), (345, (3.4, 8.5), (1.8, 2))):
        runs(sc, rnd, t, (hx + x, hz + z), (hx + a, hz + b))
    for t, x, z in ((309, 2.1, 3.2), (313, 3.6, 5.0), (319, -2.6, 6.0), (326, 1.9, 2.8), (331, 3.0, 4.4), (338, -2.2, 5.0), (344, 2.3, 3.0), (349, -3.4, 5.2)):
        sc.fx(t, 'c2_hop', (hx + x, CY, hz + z))
    for t, x, z in ((314, 13.5, 8), (322, -4.6, 15), (331, 12, 10), (338, -6, 13), (347, -4, 11)):
        sc.fx(t, 'c2_bolt', (hx + x, CY, hz + z))


def sealed(sc, *spans):
    """the violet lightning that has bound 홍련's left wrist since the beginning"""
    for a, b in spans:
        for t in range(a, b):
            if (t - a) % 30 in (0, 5, 8, 9, 20, 24):
                sc.fx(t, 'wrist', sc.hr.joint(t, 'hand_l'))


# ---- 352-396 she rises: the most of it --------------------------------------------------------------------------------------------------------------------------------------------------------
def rages(sc):
    rnd = Random(352)
    middle = lambda t: mix(sc.rd.joint(t, 'pelvis'), sc.rd.joint(t, 'chest'), .5)
    for t in (353, 356, 360, 363, 365, 368, 371, 373, 376, 378, 381, 383, 386, 388, 391):
        sc.fx(t, 'c2_lash', middle(t))
    for t in (358, 367, 375, 382, 389):
        sc.fx(t, 'c2_lick', middle(t))
    for t, phi, r in ((354, 150, 7), (359, 214, 5.5), (364, 126, 9), (369, 190, 9), (374, 162, 5), (379, 232, 7), (384, 140, 8), (388, 204, 6)):
        sc.fx(t, 'c2_bolt', spot(phi, r))
    for t, phi in ((349, 120), (355, -150), (361, 60), (366, 170), (372, -100), (377, 100), (383, -165), (388, 40)):
        chain(sc, rnd, t, phi, 5.6)
    for t in range(352, 394, 3):
        sc.fx(t, 'c2_rise', spot(rnd.uniform(0, 360), rnd.uniform(.4, 1.9)))
    for t in (354, 357, 360, 364, 369, 375):
        sc.fx(t, 'c2_drip', mix(sc.rd.joint(t, 'foot_l'), sc.rd.joint(t, 'foot_r'), .5))
    for t in (353, 363, 374, 385):
        sc.fx(t, 'c2_wave', (CX, CY, CZ))
    for t in (355, 361, 366, 372, 377, 384, 390):
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), sc.rd.joint(t, 'tip'), .15 + t % 5 * .2))


# ---- 396-442 the middle of it: still ---------------------------------------------------------------------------------------------------------------------------------------------------------
def calm(sc):
    """what goes on goes on far behind her; near her a thin arc now and then"""
    for t, at in ((399, .80), (411, .62), (418, .92), (429, .70), (438, .86)):
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), sc.rd.joint(t, 'tip'), at))
    for t, phi, r in ((403, 107, 18), (410, 190, 24), (418, 112, 26), (426, 187, 17), (434, 105, 21)):
        sc.fx(t, 'c2_bolt', spot(phi, r))


# ---- 442-500 the spear to the sky ------------------------------------------------------------------------------------------------------------------------------------------------------------
def to_the_sky(sc):
    rnd = Random(442)
    tip = lambda t: sc.rd.joint(t, 'tip')
    middle = lambda t: mix(sc.rd.joint(t, 'pelvis'), sc.rd.joint(t, 'chest'), .5)
    for t, phi, r in ((444, 150, 7), (444, 211, 7.5), (453, 208, 14), (459, 140, 12), (468, 148, 7), (469, 213, 8), (479, 216, 9), (483, 130, 9), (487, 186, 11), (491, 158, 7), (494, 222, 8), (497, 138, 8)):
        sc.fx(t, 'c2_bolt', spot(phi, r))
    for i, t in enumerate((457, 460, 463, 465, 467, 471, 475)):   # it runs up the spear while she raises it
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), tip(t), .1 + .14 * i))
    for t in (470, 477, 482, 485, 488, 490, 492, 494, 496, 497, 498):      # (470: the sky answers as soon as the spear stands)
        sc.fx(t, 'c2_call', tip(t))
    for t in (464, 473, 480, 486, 489, 493, 496, 498):
        sc.fx(t, 'c2_lash', middle(t))
    for t in (476, 485, 495):
        sc.fx(t, 'c2_lick', middle(t))
    for t, phi in ((458, 130), (464, -140), (470, 165), (475, 70), (480, -110), (484, 180), (488, 110), (491, -160)):
        chain(sc, rnd, t, phi, 5.6)
    for t in range(456, 500, 4):
        sc.fx(t, 'c2_rise', spot(rnd.uniform(0, 360), rnd.uniform(.4, 1.9)))
    for t in (456, 468, 482, 492):
        sc.fx(t, 'c2_wave', (CX, CY, CZ))


# ---- what is heard ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def steps(sc, rows):
    """a foot comes down in the water: a ring and a quiet sound"""
    for who, feet in rows:
        for t, foot in feet:
            x, _y, z = who.joint(t, 'foot_' + foot)
            sc.fx(t, 'step_water', (x, CY, z))
            sc.snd(t, 'minecraft:entity.player.swim', .14, 1.3 + t % 3 * .1, at=(x, CY, z))


def sounds(sc):
    """the quiet after the fight: drops, cloth, a hum; sparks and far thunder that come nearer; the storm; from one tick to the next nothing but a hum and a heart; and up to the pillar"""
    drop, cloth, chain, wet, heart, leaves = 'block.pointed_dripstone.drip_water_into_cauldron', 'item.armor.equip_leather', 'item.armor.equip_chain', 'entity.player.swim', 'entity.warden.heartbeat', 'block.cherry_leaves.fall'
    hum, wind, thunder, bolt, spark, rise = 'block.beacon.ambient', 'item.elytra.flying', 'entity.lightning_bolt.thunder', 'entity.lightning_bolt.impact', 'entity.bee.sting', 'entity.warden.sonic_charge'
    heard = [
        # the stand-off: water runs off the two, they draw themselves up, the cap of the spear goes down on the water; the petals
        (202, hum, .5, .5), *((t, drop, v, p) for t, v, p in ((203, .5, .9), (211, .3, 1.1), (219, .35, .8), (243, .25, 1))), (209, cloth, .25, .8), (227, cloth, .3, .7), (238, chain, .15, .9), (246, 'item.spear_wood.hit', .2, .6), (246, wet, .15, .8),
        (222, leaves, .5, .8), (228, leaves, .6, .9), (CAME, leaves, .9, 1.1), (CAME + 3, cloth, .3, 1.1), (253, heart, .3, .7),
        # the first lightning: thin, near the water; the thunder is far away
        *((t, spark, v, 2) for t, v in ((263, .10), (270, .12), (275, .14), (280, .14), (284, .16), (288, .18), (291, .18), (294, .2), (297, .2), (300, .2))), *((t, bolt, v, 1.9) for t, v in ((273, .10), (281, .12), (290, .15), (298, .2), (303, .22))),
        (266, thunder, .14, .5), (283, heart, .35, .75), (291, bolt, .22, 1.5), (293, thunder, .2, .55), (300, heart, .4, .8),
        # 홍련's face
        *((t, bolt, v, p) for t, v, p in ((314, .22, 1.6), (322, .25, 1.5), (331, .22, 1.7), (338, .25, 1.5), (347, .32, 1.6))), (316, thunder, .2, .55), (340, thunder, .25, .6), (340, cloth, .2, 1.1), (342, chain, .15, 1.1), *((t, spark, .16, 2) for t in (309, 319, 326, 333, 344)),
        # she leaves the water: the storm
        (RISE - 1, rise, .35, 1.5), (RISE, wind, .22, .7), *((t, drop, v, p) for t, v, p in ((355, 1, 1.1), (359, .7, 1.3), (365, .6, 1), (372, .4, 1.2))), (354, cloth, .25, .8),
        *((t, bolt, v, p) for t, v, p in ((354, .5, 1.4), (359, .35, 1.7), (364, .45, 1.5), (369, .4, 1.8), (374, .5, 1.3), (379, .4, 1.6), (384, .45, 1.5), (388, .5, 1.3), (391, .4, 1.7))), *((t, thunder, v, p) for t, v, p in ((355, .4, .7), (375, .45, .65), (389, .4, .6))),
        *((t, spark, .2, 2) for t in (357, 362, 367, 372, 377, 382, 386, 391)),
        # her face, her eyes on nothing
        (CALM + 1, hum, .6, .6), (401, heart, .45, .7), (411, spark, .1, 2), (418, spark, .12, 2), (424, heart, .45, .7), (429, spark, .1, 2), (416, thunder, .12, .5),
        # her eyes open; the spear goes up, the sky answers
        (EYES + 2, 'block.bell.resonate', .35, .5), (EYES + 2, spark, .2, 2), (454, cloth, .3, .7), (463, 'item.spear.use', .45, .6), (463, cloth, .35, .6), (465, wind, .22, .9), (466, rise, .45, 1), (467, chain, .25, .8), (469, thunder, .4, .55),
        *((t, spark, .2, 2) for t in (457, 463, 469, 475, 482)), *((t, bolt, v, p) for t, v, p in ((468, .4, 1.5), (470, .35, 1.7), (479, .35, 1.6), (485, .35, 1.7), (488, .45, 1.5), (491, .4, 1.7), (494, .5, 1.5), (497, .5, 1.6))), (480, thunder, .3, .6), (489, thunder, .45, .75)]
    sc.at(CALM, 'stopsound @a[tag=player] hostile')           # from one tick to the next there is nothing
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
