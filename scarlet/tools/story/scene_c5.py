"""Scene c, 442 .. 1010: 라이덴's words, high over the water, her eyes on nothing; then she shuts them, opens them on the player, 「이 몸이 곧 영원이다.」, and the spear goes up to the sky. At 1010 the pillar strikes (scene_c3.py).
The figures' own motion goes on in the clips op_c2 (tools/raiden/clips/op_c2.mjs, tools/player_motion/cine/op_c2.mjs, tools/scarlet_op_c2.mjs). The lightning: tools/op_fx/effects_c2.py; what is new here: effects_c5.py.

The words are 442 .. 952. What comes behind them was written before there were any: its ticks are counted from B = 510. The lens is at her eyes from SHUT (934) on; they are shut from 946 to 954, and EYES (B + 442 = 952) is two ticks before they open."""
from random import Random

from . import api
from .engine import RD, ST, W, mix
from .scene_c2 import CX, CY, CZ, chain, sealed, spot

S, END = api.WORDS_C, api.ARMOR_C
B = 510
EYES, SKY = B + 442, B + 456
TIME, POWER, BACK, WILL, YOU, SHUT = S, S + 135, S + 260, S + 280, S + 405, S + 492      # one picture for every sentence; BACK: the light comes back; SHUT: the lens is at her eyes, they shut


def build(sc):
    words(sc)
    for t, i in ((S + 6, 163), (S + 135, 164), (S + 280, 165), (S + 405, 166), (EYES + 6, 167)):
        sc.line(t, i)
    sc.at(END + 3, 'function rlk:view/talk/end')               # the pillar takes her last words with it: the armour comes without letters
    for t, f in ((TIME, 'half'), (EYES - 6, 'closed'), (EYES + 2, 'open')):
        sc.at(t, *sc.rd._on('function rlk:boss/raiden/rig/face/' + f))
    sc.rd.volt(B + 470, 'high')                                # (at 1010 the second rig takes over: this one goes, and the lightning with it)
    to_the_sky(sc)
    sounds(sc)


# ---- 442-952 her words --------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def words(sc):
    """one picture for every sentence, and in each of them one sees what she says: the sky that runs on without her · the sea against the sky, the lights gone · the world that turns over round her · the player, unbowed"""
    time(sc)
    strength(sc)
    will(sc)
    and_you(sc)
    sc.lens((TIME, None), (YOU, 'near'))                      # (the sky, the sea, the turned world are painted by the effects themselves, with everybody sharp)


def eased(a, b, t):
    u = min(1.0, max(0.0, (t - a) / (b - a)))
    return u * u * (3 - 2 * u)


def time(sc):
    """442-577: low over the water, she on the left, the vortex on the right behind her. The lens goes slowly back and down: more and more sky. (EYE and YAW of c5_time are this way and this look)"""
    def way(t):
        x, y, z = mix((1.75, .62, 3.70), (2.30, .42, 4.85), (t - TIME) / (POWER - TIME))
        return RD(-x, y - .005, z), RD(-x + .562, y + 1.142, z - 3.961)
    sc.shot(TIME, way, 'the time')
    sc.post(TIME, POWER, 'c5_time', 'lens')
    for t, at in ((456, .84), (487, .66), (518, .92), (549, .74), (568, .88)):
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), sc.rd.joint(t, 'tip'), at))
    for t in (473, 535):
        sc.fx(t, 'c2_lash', mix(sc.rd.joint(t, 'pelvis'), sc.rd.joint(t, 'chest'), .5))


def strength(sc):
    """577-722: from the west, she on the left, the two on the right, behind them the open sea. It gets up (c5_sea) as her open hand goes up; at 702 the hand comes down, one stroke, and the sea lies still. The two stand nearer to
    her than they do (7 b), 홍련 a little ahead of the player and beside him; under the next cuts they stand elsewhere again"""
    sc.av.put(POWER, ((280.5, 201.0, 447.5), 180.0))
    sc.hr.put(POWER, ((282.9, 201.0, 447.1), 180.0))
    sc.rd.put(POWER, (api.PLANE_C, 28.0))                     # (a little to the lens, so that the face is seen past the spear)
    sc.shot(POWER, lambda t: (W(275.3, 201.595, 443.7), W(280.5, 202.75, 443.7)), 'the strength')
    sc.post(POWER, WILL, 'c5_sea', 'lens')
    for k, x, z in ((70, 26, -7), (86, 20, 27), (89, 24, 4), (98, 17, -8), (107, 23, 31), (110, 16, 1), (118, 21, 6.5)):      # the STROKES of c5_sea_.fsh
        sc.fx(POWER + k - 1, 'c5_bolt', (CX + x, CY, CZ + z))
    sc.fx(BACK - 1, 'c5_bolt', (CX + 14.0, CY, CZ + 3.4))
    for t, at in ((590, .8), (617, .9), (640, .7), (655, .9), (669, .8), (681, .92), (692, .85)):
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), sc.rd.joint(t, 'tip'), at))
    for t in (648, 671, 688):
        sc.fx(t, 'c2_lash', mix(sc.rd.joint(t, 'pelvis'), sc.rd.joint(t, 'chest'), .5))
    for t, z in ((634, 4.6), (647, 7.6), (656, 2.6), (667, 5.4), (676, 8.0), (683, 3.2), (691, 5.8), (697, 1.8)):          # the wind of it tears drops off the water, past them and past the lens
        sc.fx(t, 'c5_gust', (CX + 1.6, CY + .1, CZ + z), 90)
    for t, who, foot in ((642, sc.av, 'r'), (652, sc.av, 'l'), (644, sc.hr, 'r'), (653, sc.hr, 'l')):
        x, _y, z = who.joint(t, 'foot_' + foot)
        sc.fx(t, 'step_water', (x, CY, z))
    for t, x, z in ((703, 2.0, 5.2), (704, -.8, 3.0), (705, 3.4, 2.2), (707, -.4, 6.4), (709, 1.2, 4.0)):                    # what the wind has thrown up comes down (all of it gone before the cut)
        sc.fx(t, 'c5_fall', (CX + x, CY + 2.4, CZ + z))
    sealed(sc, (POWER + 2, WILL))


def will(sc):
    """722-847: straight before her, as high as the middle of her body; the lens goes back while the world turns over round her (c5_roll: WAY is this way). The two stand right and left before her, their faces to her, and hang
    from the water in the end"""
    sc.av.put(WILL, ((276.5, 201.0, 444.4), 226.0))
    sc.hr.put(WILL, ((284.5, 201.0, 444.4), 134.0))
    sc.rd.put(WILL, (api.PLANE_C, 0.0))
    far = lambda t: 4.2 + 4.4 * eased(WILL + 4, WILL + 92, t) + .010 * max(t - WILL - 60, 0)
    sc.shot(WILL, lambda t: (RD(0, 1.995, far(t)), RD(0, 1.995, 0)), 'the will')
    sc.post(WILL, YOU, 'c5_roll', 'lens')
    for t, at in ((733, .86), (752, .7), (775, .9), (798, .8), (818, .9), (838, .72)):
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), sc.rd.joint(t, 'tip'), at))
    for t in (741, 789, 829):
        sc.fx(t, 'c2_lash', mix(sc.rd.joint(t, 'pelvis'), sc.rd.joint(t, 'chest'), .5))


def and_you(sc):
    """847-934: the upright world, the player, 홍련 behind his shoulder; drops fall. (The finished part, to_the_sky, begins with her eyes: 934)"""
    sc.av.put(YOU, api.C_AV)
    sc.hr.put(YOU, api.C_HR)
    sc.shot(YOU, [(YOU, ST(-.62, 1.47, 1.86), ST(.24, 1.36, 0)), (SHUT, ST(-.52, 1.51, 1.42), ST(.20, 1.40, 0))], 'and you')
    sc.post(YOU, SHUT, 'c5_quiet', 'roll')
    (x, _, z), _yaw = api.C_AV
    rnd = Random(847)
    for t in (848, 851, 855, 860, 866, 873, 881, 890, 901, 914):
        a, b = x + rnd.uniform(-1.6, 2.6), z + rnd.uniform(.6, 2.6)
        sc.fx(t, 'c5_fall', (a, CY + 2.5, b))
        sc.fx(t + 11, 'c5_ring', (a + rnd.uniform(-.6, .6), CY, b))
    for t in (853, 864, 878, 896, 917):
        sc.fx(t, 'c2_drip', sc.av.joint(t, 'tip'))
    sealed(sc, (YOU + 6, SHUT))


# ---- 952-1010 the spear to the sky -------------------------------------------------------------------------------------------------------------------------------------------------------------
def to_the_sky(sc):
    # ---- her eyes, from the front, as near as the lens comes; they open. When she draws herself together it goes back with her, sees the spear go up out of the picture, and sinks until all of it stands before the sky
    sc.shot(SHUT, [(SHUT, RD(-.02, 2.64, 1.06), RD(0, 2.70, 0)), (EYES - 6, RD(-.03, 2.62, .80), RD(0, 2.70, 0)), (EYES, RD(-.03, 2.62, .80), RD(0, 2.70, 0)), (EYES + 7, RD(-.04, 2.60, .88), RD(0, 2.69, 0)), (B + 463, RD(-.33, 2.12, 1.88), RD(-.09, 2.50, 0)), (END, RD(-1.05, .32, 2.45), RD(-.08, 2.42, 0))], 'to the sky')
    sc.lens((SHUT, 'half'), (SKY, 'full'))
    rnd = Random(442)
    tip = lambda t: sc.rd.joint(t, 'tip')
    middle = lambda t: mix(sc.rd.joint(t, 'pelvis'), sc.rd.joint(t, 'chest'), .5)
    at = lambda *ticks: [B + t for t in ticks]
    for t, phi, r in ((444, 150, 7), (444, 211, 7.5), (453, 208, 14), (459, 140, 12), (468, 148, 7), (469, 213, 8), (479, 216, 9), (483, 130, 9), (487, 186, 11), (491, 158, 7), (494, 222, 8), (497, 138, 8)):
        sc.fx(B + t, 'c2_bolt', spot(phi, r))
    for i, t in enumerate(at(457, 460, 463, 465, 467, 471, 475)):   # it runs up the spear while she raises it
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), tip(t), .1 + .14 * i))
    for t in at(470, 477, 482, 485, 488, 490, 492, 494, 496, 497, 498):      # (470: the sky answers as soon as the spear stands)
        sc.fx(t, 'c2_call', tip(t))
    for t in at(464, 473, 480, 486, 489, 493, 496, 498):
        sc.fx(t, 'c2_lash', middle(t))
    for t in at(476, 485, 495):
        sc.fx(t, 'c2_lick', middle(t))
    for t, phi in ((458, 130), (464, -140), (470, 165), (475, 70), (480, -110), (484, 180), (488, 110), (491, -160)):
        chain(sc, rnd, B + t, phi, 5.6)
    for t in range(SKY, END, 4):
        sc.fx(t, 'c2_rise', spot(rnd.uniform(0, 360), rnd.uniform(.4, 1.9)))
    for t in at(456, 468, 482, 492):
        sc.fx(t, 'c2_wave', (CX, CY, CZ))


# ---- what is heard ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def sounds(sc):
    """the words: the place itself, low and far away, and nothing at all from 916 on; her eyes open; the spear goes up, the sky answers"""
    cloth, chain_, wind, thunder, bolt, spark = 'item.armor.equip_leather', 'item.armor.equip_chain', 'item.elytra.flying', 'entity.lightning_bolt.thunder', 'entity.lightning_bolt.impact', 'entity.bee.sting'
    heard = [
        (444, 'block.bell.resonate', .35, .5), (444, spark, .2, 2), (454, cloth, .3, .7), (463, 'item.spear.use', .45, .6), (463, cloth, .35, .6), (465, wind, .22, .9), (466, 'entity.warden.sonic_charge', .45, 1), (467, chain_, .25, .8), (469, thunder, .4, .55),
        *((t, spark, .2, 2) for t in (457, 463, 469, 475, 482)), *((t, bolt, v, p) for t, v, p in ((468, .4, 1.5), (470, .35, 1.7), (479, .35, 1.6), (485, .35, 1.7), (488, .45, 1.5), (491, .4, 1.7), (494, .5, 1.5), (497, .5, 1.6))),
        (480, thunder, .3, .6), (489, thunder, .45, .75)]
    wash, sink, drop, glass, hum = 'entity.player.splash.high_speed', 'ambient.underwater.enter', 'block.pointed_dripstone.drip_water', 'block.amethyst_block.resonate', 'block.bell.resonate'
    words = [
        (TIME + 4, hum, .22, .5), (478, glass, .16, .6), (512, glass, .2, .75), (518, wind, .1, .6), (542, glass, .24, .9),
        (586, sink, .3, .5), (612, wash, .16, .5), (628, wash, .22, .5), (634, wind, .2, .6), (646, wash, .28, .5), (668, wash, .32, .5), (687, wash, .38, .5),
        *((POWER + k, thunder, v, p) for k, v, p in ((71, .2, .6), (87, .3, .55), (99, .38, .6), (109, .38, .5), (119, .45, .55))), *((t, spark, .15, 2) for t in (648, 671, 688)),
        (BACK, bolt, .5, .9), (BACK, thunder, .5, .8), (BACK + 2, hum, .3, .5),
        (732, sink, .35, .5), (736, wind, .16, .5), (766, hum, .3, .5), (772, wash, .14, .5), (804, glass, .26, .5),
        (882, cloth, .16, .7), (904, chain_, .2, 1.1), (905, cloth, .3, .9), *((t, drop, v, p) for t, v, p in ((859, .5, .9), (866, .35, 1.1), (877, .5, .8), (892, .4, 1), (912, .45, .85))),
    ]
    for t, name, vol, pitch in sorted(words + [(B + t, *r) for t, *r in heard]):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
