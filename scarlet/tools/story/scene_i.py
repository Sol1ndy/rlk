"""Scene i, the farewell before the gate (story.md 13): the two come out of the vortex over the stepping stones; 홍련 thanks, 플레이어 waves it aside; out of joy she half draws her sword, sees where
they stand and lets it go home; a few steps past him, a word over the shoulder, a hand at the hat, petals. Then the vortex goes out and the road is open.

Their ways over the ground are in i.json (the clips' feet stand on the same table: tools/scarlet_op_i.mjs). The lens stays on the south and west side of the two, he on the left, she on the right."""
import json

from mboss_scarlet import cam as C

from . import api
from .engine import W
from .scene_b2 import glide
from .scene_d import HUM, way

I = json.loads((api.HERE / 'i.json').read_text(encoding='utf-8'))
F, HER, HIM = I['floor'], glide(I['hr']), glide(I['av'])
HE, SHE = I['av'][0][0], I['hr'][0][0]                        # they come out of the light
TWO, GATE, PALM, HIM_, LAUGH, KIND, HILT, STEEL, WARY, ROUND, PAST, SHOULDER, BYE, GONE, LAND = 92, 166, 251, 377, 470, 594, 730, 796, 822, 858, 994, 1131, 1238, 1294, 1335
FADE = 1312
END = ((890.5, 201.0, 111.7), 180.0)                          # the middle of the great stone; the same place as api.I_AV_END


def shots(sc):
    def cut(t0, t1, name, focus, *move):
        sc.shot(t0, way(t0, t1, *move), name)
        sc.lens((t0, focus))
    cut(0, 10, 'under', 'wide', (889.5, 202.5, 110.2), (891.3, 203.2, 111.75), (888.5, 202.5, 110.2), (891.3, 203.6, 112.5))      # still black: ground the later pictures need is made ready
    cut(10, TWO, 'gate', 'wide', (890.1, 201.32, 114.7), (890.55, 201.75, 104.5), (890.35, 201.95, 112.6), (890.75, 202.45, 105.0))
    cut(TWO, GATE, 'two', 'half', (889.95, 202.72, 111.45), (891.3, 202.25, 108.45), (890.05, 202.68, 111.2), (891.35, 202.27, 108.45))
    cut(GATE, PALM, 'light', 'full', (890.45, 201.75, 112.2), (890.85, 202.6, 107.5), (890.6, 201.75, 111.9), (890.85, 202.7, 107.5))
    cut(PALM, HIM_, 'palm', 'near', (890.38, 202.0, 109.9), (891.5, 202.3, 108.75), (890.43, 202.0, 109.8), (891.55, 202.32, 108.7))
    cut(HIM_, LAUGH, 'aside', 'near', (890.8, 202.35, 110.32), (889.62, 202.42, 109.45), (890.66, 202.35, 110.28), (889.62, 202.44, 109.4))
    cut(LAUGH, KIND, 'laugh', 'near', (890.72, 202.42, 109.95), (891.75, 202.4, 108.58), (890.8, 202.43, 109.84), (891.75, 202.42, 108.58))
    cut(KIND, HILT, 'kind', 'near', (890.85, 202.2, 111.45), (891.35, 202.4, 108.55), (890.95, 202.22, 111.1), (891.4, 202.42, 108.55))
    cut(HILT, STEEL, 'want', 'near', (890.32, 201.95, 109.85), (891.55, 202.28, 108.6), (890.42, 201.93, 109.72), (891.55, 202.25, 108.55))
    cut(STEEL, WARY, 'steel', 'near', (890.54, 201.62, 108.52), (891.45, 202.0, 108.32), (890.6, 201.63, 108.5), (891.45, 202.02, 108.32))
    cut(WARY, ROUND, 'wary', 'full', (890.9, 201.7, 112.7), (890.75, 202.25, 109), (890.9, 201.7, 112.5), (890.75, 202.25, 109))
    cut(ROUND, ROUND + 64, 'round', 'near', (892.75, 201.65, 110.95), (890.98, 202.45, 107.6), (892.63, 201.67, 110.74), (891.0, 202.47, 107.6))
    cut(ROUND + 64, PAST, 'sorry', 'near', (890.32, 201.95, 109.85), (891.55, 202.28, 108.6), (890.42, 201.93, 109.72), (891.55, 202.25, 108.55))
    cut(PAST, SHOULDER, 'past', 'full', (890.95, 201.45, 114.5), (890.85, 202.4, 109.5), (890.8, 201.6, 114.05), (891.05, 202.5, 110.5))
    sc.lens((1032, 'half'))
    cut(SHOULDER, BYE, 'shoulder', 'near', (889.75, 202.4, 110.2), (891.3, 202.45, 111.75), (889.9, 202.4, 110.32), (891.3, 202.46, 111.75))
    cut(BYE, GONE, 'bye', 'near', (889.25, 202.2, 111.15), (891.35, 202.4, 111.75), (889.4, 202.2, 111.2), (891.35, 202.4, 111.75))
    cut(GONE, LAND, 'petals', 'full', (887.2, 202.5, 109.6), (890.7, 202.2, 110.9), (887.0, 202.55, 109.5), (890.4, 202.35, 110.4))


def home(sc):
    end = sc.len - 10
    eye0, look0 = (891.55, 201.7, 114.6), (890.35, 203.1, 106.0)

    def at(t):
        if t >= end:
            return sc.homeward(t)
        (_, *eye1), (_, *look1) = sc.homeward(end)
        u = C.smooth((t - LAND) / (end - LAND))
        a, b = C.yaw_pitch(eye0, look0), C.yaw_pitch(eye1, look1)
        eye = [p + (q - p) * u for p, q in zip(eye0, eye1)]
        return W(*eye), W(*(p + 4 * q for p, q in zip(eye, C.forward(a[0] + ((b[0] - a[0] + 180) % 360 - 180) * u, a[1] + (b[1] - a[1]) * u))))
    sc.shot(LAND, at, 'home', soft=6, home='back')
    sc.lens((LAND, 'full'), (1385, 'out'), (sc.len - 1, None))


# where and when a foot comes down: (tick, who, foot, in the water?)
STEPS = [(33, 'av', 'r', 0), (39, 'av', 'l', 1), (45, 'av', 'r', 1), (51, 'av', 'l', 0), (57, 'av', 'r', 0), (63, 'av', 'l', 1), (69, 'av', 'r', 1), (76, 'av', 'l', 0), (83, 'av', 'r', 0),
         (47, 'hr', 'r', 0), (53, 'hr', 'l', 0), (59, 'hr', 'r', 0), (65, 'hr', 'l', 1), (71, 'hr', 'r', 0), (77, 'hr', 'l', 1), (84, 'hr', 'r', 0), (91, 'hr', 'l', 0),
         (342, 'av', 'r', 0), (813, 'av', 'r', 0), (955, 'av', 'r', 0), (1008, 'hr', 'r', 0), (1014, 'hr', 'l', 1), (1021, 'hr', 'r', 1), (1028, 'hr', 'l', 0), (1035, 'hr', 'r', 0), (1042, 'hr', 'l', 0),
         (1146, 'hr', 'l', 0), (1245, 'hr', 'l', 0), (1253, 'hr', 'r', 0), (LAND + 27, 'av', 'l', 0), (LAND + 36, 'av', 'r', 0), (LAND + 45, 'av', 'l', 0)]


def ground(sc):
    for n, (t, who, side, wet) in enumerate(STEPS):
        x, _, z = getattr(sc, who).joint(t, 'foot_' + side)
        if wet:
            sc.fx(t, 'step_water', (x, F, z))
            sc.snd(t, 'minecraft:entity.player.swim', .10, 1.4 + .06 * (n % 3), at=(x, F, z))
            sc.snd(t, 'minecraft:block.pointed_dripstone.drip_water', .7, .9 + .08 * (n % 4), at=(x, F, z))
        else:
            sc.snd(t, 'minecraft:block.stone.step', .26, (.82 if who == 'hr' else .94) + .03 * (n % 3), at=(x, F, z))


def things(sc):
    """what is heard and seen besides the two"""
    for t in range(2, LAND - 40, 95):
        sc.snd(t, 'minecraft:block.portal.ambient', .7 if t > 90 else 1.1, .55, at=HUM)
    for t, way_ in ((HE, HIM), (SHE, HER)):                   # the light gives them back
        x, z, _ = way_(t)
        sc.fx(t - 3, 'i_veil', (x, 201.0, z + .28))
        sc.snd(t - 2, 'minecraft:block.portal.trigger', .12, 1.8, at=(x, 202, z))
        sc.snd(t, 'minecraft:entity.player.swim', .12, 1.1, at=(x, 201, z))
    cloth = lambda t, who, vol=.16, pitch=1.1: sc.snd(t, 'minecraft:item.armor.equip_leather', vol, pitch, at=getattr(sc, who).joint(t, 'chest'))
    for t, who, *how in ((268, 'hr'), (324, 'hr', .18, 1.25), (346, 'hr', .14, .95), (386, 'av', .16, 1.2), (400, 'av', .12, 1.35), (656, 'hr', .12), (760, 'hr', .2, .95), (810, 'av', .2, .9), (1064, 'hr', .18, 1.2),
                         (1240, 'hr', .14, 1.0), (1262, 'hr', .18, 1.25), (1266, 'av', .12, 1.2)):
        cloth(t, who, *how)
    hip = sc.hr.joint(803, 'guard')
    sc.snd(800, 'minecraft:block.iron_trapdoor.open', .3, 1.9, at=hip)
    sc.snd(801, 'minecraft:item.trident.return', .16, 1.7, at=hip)
    sc.fx(803, 'i_steel', hip)
    sc.snd(931, 'minecraft:block.iron_trapdoor.close', .3, 1.8, at=hip)
    for t, (x, y, z) in ((198, (892.6, 203.4, 109.6)), (440, (888.2, 203.2, 107.4)), (572, (893.3, 203.3, 106.8)), (1118, (892.8, 203.9, 109.4)), (1206, (893.2, 203.3, 110.2))):
        sc.fx(t, 'i_loose', (x, y, z))
    x, z, _ = HER(FADE)
    for t in range(FADE - 1, FADE + 7, 2):
        sc.fx(t, 'i_part', (x, 201.0, z))
    sc.fx(FADE + 2, 'i_stream', (x, 201.0, z))


def build(sc):
    sc.cover(0, 'black', 0, 15, 12)
    for t in range(0, HE - 2, 10):
        sc.at(t, 'function rlk:char/cine/hide')
    x, z, _ = HIM(200)
    sc.av.show(HE, ((x, F, z), 0.0), 'op_i')
    sc.hr.show(SHE, ((HER(SHE)[0], F, HER(SHE)[1]), HER(SHE)[2]), 'op_i')
    sc.hr.move(SHE, FADE, lambda t: (HER(t)[0], F, HER(t)[1]), lambda t: HER(t)[2])
    for t, form in ((FADE, 'fade2'), (FADE + 1, 'fade3'), (FADE + 2, 'gone')):
        sc.at(t, *sc.hr._on('function rlk:boss/scarlet/rig/look/form/' + form))
    sc.hr.gone(FADE + 4)
    sc.av.put(LAND, END)
    sc.av.play(LAND, 'op_i2')
    sc.at(LAND + 2, 'function rlk:field/door/open')
    shots(sc)
    home(sc)
    ground(sc)
    things(sc)
    for t, i in ((96, 221), (169, 222), (258, 223), (381, 224), (474, 225), (598, 226), (734, 227), (861, 228), (1000, 229), (1135, 230), (1241, 231)):
        sc.line(t, i)
