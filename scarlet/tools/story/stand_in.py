"""The stand-in of a scene file that is not there (or does not load): the lines at their ticks and still pictures, so that the way through the story runs."""
from . import api
from .engine import HR, RD, ST

LINES = {'scene_a': ((40, 101), (165, 102), (300, 103), (338, 104), (402, 105), (474, 106)),
         'scene_b1': ((104, 111), (238, 112), (292, 113), (372, 114), (442, 115), (522, 116), (642, 117), (702, 118), (832, 119)),
         'scene_b2': ((902, 120), (992, 121), (1062, 122), (1152, 123), (1202, 124), (1262, 125), (1322, 126), (1540, 127), (1645, 128), (1692, 129), (1772, 130), (1872, 131)),
         'scene_d': ((40, 141), (80, 142), (150, 143), (202, 144)), 'scene_g': (),
         'scene_e': ((30, 151), (78, 152), (146, 153)),
         'scene_c1': (), 'scene_c2': ((310, 161), (404, 162), (446, 163)), 'scene_c3': (), 'scene_c4': ((596, 164),)}


def still(t0, t1, eye, look):
    return [(t0, eye, look), (t1, eye, look)]


def build(sc, part):
    n = sc.len
    if part == 'scene_a':
        sc.cover(0, 'black', 0, 8, 12)
        sc.av.show(0, api.A_AV, 'op_a')
        sc.rd.show(3, api.A_RD, 'op_a')
        sc.shot(0, still(0, 330, ST(1.4, 1.6, 2.6), ST(0, 1.3, 0)), 'the player')
        sc.shot(330, still(330, n, RD(1.2, 1.4, 3.6), RD(0, 1.4, 0)), 'the shogun')
        sc.hr.show(632, ((280.5, 201.0, 482.0), 180.0), 'op_a')
        sc.cover(n - 26, 'black', 20, 400, 0)
        sc.at(n - 60, 'function rlk:flow/fc_set {x:%s,y:%s,z:%s}' % api.B_AV[0])
        sc.lens((0, 'near'),)
    elif part == 'scene_b1':
        sc.cover(0, 'black', 0, 34, 8)
        sc.av.show(0, api.B_AV, 'op_b1')
        sc.hr.show(3, ((902.9, 201.0, 600.6), 330.0), 'op_b1')
        sc.shot(0, still(0, 450, ST(2.6, 1.7, 3.4), ST(0.6, 1.2, 0.6)), 'both')
        sc.shot(450, still(450, api.SPLIT_B, ST(-2.4, 1.7, 3.0), ST(0.6, 1.3, 0.6)), 'both again')
        sc.lens((0, 'half'),)
    elif part == 'scene_b2':
        s = api.SPLIT_B
        sc.av.play(s, 'op_b2')
        sc.hr.play(s, 'op_b2')
        sc.shot(s, still(s, 1400, ST(2.6, 1.7, 3.4), ST(0.6, 1.2, 0.6)), 'both')
        sc.shot(1400, still(1400, 1870, ST(-2.6, 1.9, -3.0), ST(0.6, 1.2, 2.0)), 'up the road')
        sc.av.put(1870, api.B_AV_END)
        sc.hr.put(1870, ((902.6, 201.0, 592.2), 60.0))
        sc.av.play(1870, 'op_b3')
        sc.hr.play(1870, 'op_b3')
        sc.shot(1870, sc.homeward, 'home', home='back')
        sc.lens((1870, 'out'), (n - 1, None))
    elif part == 'scene_d':
        sc.av.show(0, api.D_AV, 'op_d')
        sc.hr.show(0, api.D_HR, 'op_d')
        sc.shot(0, still(0, 200, ST(2.2, 1.7, -3.4), ST(0.8, 1.6, 8.0)), 'before the gate')
        sc.av.play(200, 'op_d2')
        sc.hr.play(200, 'op_d2')
        sc.shot(200, sc.homeward, 'home', home='back')
        sc.lens((0, 'full'), (200, 'out'), (n - 1, None))
    elif part == 'scene_g':
        sc.av.show(0, ((889.9, 201.0, 109.5), 180.0), 'op_g')
        sc.hr.show(0, ((891.6, 201.0, 110.1), 180.0), 'op_g')
        sc.shot(0, still(0, n, ST(.9, 1.7, -3.2), ST(.9, 1.6, 7.0)), 'into the vortex')
        sc.cover(36, 'black', 10, 200, 0)
        sc.lens((0, 'full'),)
    elif part == 'scene_c1':
        sc.av.show(0, api.C_AV, 'op_c1')
        sc.rd.show(0, (api.PLANE_C, 0.0), 'op_c1')
        sc.shot(0, still(0, api.SPLIT_C, ST(-6, 1.6, 4.5), ST(0, 1.0, 4.5)), 'the fight')
        sc.lens((0, 'full'),)
    elif part == 'scene_c2':
        s = api.SPLIT_C
        sc.av.put(s, api.C_AV)
        sc.av.play(s, 'op_c2')
        sc.hr.show(s + 24, api.C_HR, 'op_c2')
        sc.rd.put(s, (api.PLANE_C, 0.0))
        sc.rd.play(s, 'op_c2')
        sc.shot(s, still(s, api.ARMOR_C, ST(-6, 1.6, 4.5), ST(0, 1.0, 4.5)), 'the change')
    elif part == 'scene_c3':
        s = api.ARMOR_C
        sc.shot(s, still(s, api.LAND_C, ST(.9, 1.9, -3.2), RD(0, 2.2, 0)), 'the armour')
    elif part == 'scene_c4':
        s = api.LAND_C
        sc.av.play(s, 'op_c4')
        sc.hr.play(s, 'op_c4')
        sc.rd.play(s, 'op_c2')
        sc.shot(s, sc.homeward, 'home', home='hand')
        sc.hr.gone(s + 44)
        sc.lens((s, 'out'), (n - 1, None))
    else:
        sc.cover(0, 'black', 0, 20, 10)
        sc.av.show(0, api.E_AV, 'op_e')
        sc.hr.show(3, ((282.4, 201.0, 464.2), 180.0), 'op_e')
        sc.rd.show(0, (api.PLANE_C, 180.0), 'op_e')
        sc.shot(0, still(0, 140, ST(1.6, 1.9, -3.2), RD(0, 1.2, 0)), 'the back of the shogun')
        sc.av.play(140, 'op_e2')
        sc.hr.play(140, 'op_e2')
        sc.rd.put(140, (api.PLANE_C, 0.0))
        sc.rd.play(140, 'op_e2')
        sc.shot(140, sc.homeward, 'home', home='hand')
        sc.hr.gone(214)
        sc.lens((0, 'far'), (140, 'out'), (n - 1, None))
    for t, i in LINES[part]:
        sc.line(t, i)
