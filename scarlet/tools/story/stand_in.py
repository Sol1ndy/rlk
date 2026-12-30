"""The stand-in of a scene file that is not there (or does not load): the lines at their ticks and still pictures, so that the way through the story runs."""
from . import api
from .engine import HR, RD, ST

LINES = {'scene_a': ((40, 101), (165, 102), (300, 103), (338, 104), (402, 105), (474, 106)),
         'scene_b1': ((104, 111), (238, 112), (292, 113), (372, 114), (442, 115), (522, 116), (642, 117), (702, 118), (832, 119)),
         'scene_b2': ((902, 120), (992, 121), (1062, 122), (1152, 123), (1202, 124), (1262, 125), (1322, 126), (1540, 127), (1645, 128), (1692, 129), (1772, 130), (1872, 131)),
         'scene_d': ((40, 141), (80, 142), (150, 143), (202, 144)), 'scene_g': (),
         'scene_e': ((30, 151), (84, 152), (292, 153), (495, 154), (655, 155), (755, 156)),
         'scene_c1': (), 'scene_c2': ((307, 161), (404, 162)), 'scene_c5': ((448, 163), (577, 164), (722, 165), (847, 166), (958, 167)), 'scene_c3': (), 'scene_c4': ((api.LAND_C + 4, 168),),
         'scene_f1': (), 'scene_f2': ((262, 171), (335, 172), (450, 173), (520, 174), (640, 175), (710, 176), (800, 177), (925, 178), (1040, 179), (1220, 180)),
         'scene_h1': (), 'scene_h2': ((310, 201), (405, 202), (585, 203), (720, 204), (840, 205), (950, 206), (1075, 207), (1185, 208), (1300, 209), (1412, 210), (1470, 211), (1600, 212), (1860, 213)),
         'scene_i': ((90, 221), (165, 222), (260, 223), (385, 224), (480, 225), (595, 226), (735, 227), (862, 228), (1000, 229), (1132, 230), (1245, 231)),
         'scene_j': ()}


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
        sc.shot(s, still(s, api.WORDS_C, ST(-6, 1.6, 4.5), ST(0, 1.0, 4.5)), 'the change')
    elif part == 'scene_c5':
        s = api.WORDS_C
        sc.shot(s, still(s, api.ARMOR_C, RD(-.7, 2.4, 1.8), RD(0, 2.6, 0)), 'her words')
    elif part == 'scene_c3':
        s = api.ARMOR_C
        sc.rd.play(s, 'p2_armor')
        sc.shot(s, still(s, api.LAND_C, ST(.9, 1.9, -3.2), RD(0, 2.2, 0)), 'the armour')
    elif part == 'scene_c4':
        s = api.LAND_C
        sc.av.play(s, 'op_c4')
        sc.hr.play(s, 'op_c4')
        sc.rd.play(s, 'p2_idle')
        sc.shot(s, sc.homeward, 'home', home='hand')
        sc.hr.gone(s + 44)
        sc.lens((s, 'out'), (n - 1, None))
    elif part == 'scene_f1':
        sc.av.show(0, api.F_AV, 'op_f1')
        sc.rd.show(0, (api.PLANE_C, 0.0), 'p2_f1')
        sc.shot(0, still(0, api.SPLIT_F, ST(-8, 1.8, 4.5), ST(0, 1.6, 4.5)), 'the fight')
        sc.lens((0, 'full'),)
    elif part == 'scene_f2':
        s, z = api.SPLIT_F, api.LAND_F
        sc.av.put(s, api.F_AV)
        sc.av.play(s, 'op_f2')
        sc.rd.put(s, (api.PLANE_C, 0.0))
        sc.rd.play(s, 'p2_f2')
        sc.rd.play(z - 126, 'p2_out')
        sc.shot(s, still(s, z, ST(-3.4, 1.8, -2.6), RD(0, 2.0, 0)), 'the words')
        sc.av.play(z, 'op_f3')
        sc.rd.play(z, 'p3_f3')
        sc.shot(z, sc.homeward, 'home', home='hand')
        sc.lens((s, 'full'), (z, 'out'), (n - 1, None))
    elif part == 'scene_h1':
        sc.av.show(0, ((280.5, 201.0, 446.5), 180.0), 'op_h1')
        sc.hr.show(0, ((282.3, 201.0, 448.0), 0.0), 'op_h1')
        sc.rd.show(0, (api.PLANE_C, 0.0), 'p3_h1')
        sc.shot(0, still(0, api.SPLIT_H, ST(-8, 1.8, 3), ST(0, 1.6, 3)), 'the last fight')
        sc.lens((0, 'full'),)
    elif part == 'scene_h2':
        s, z = api.SPLIT_H, api.LAND_H
        sc.av.put(s, api.H_AV)
        sc.hr.put(s, api.H_HR)
        sc.rd.put(s, (api.PLANE_C, 0.0))
        for who in (sc.av, sc.hr, sc.rd):
            who.play(s, 'op_h2')
        sc.shot(s, still(s, 1700, ST(-2.4, 1.8, -2.6), RD(0, 1.4, 0)), 'the words')
        sc.av.gone(1700)
        sc.hr.gone(1700)
        sc.shot(1700, still(1700, z, RD(1.0, 1.6, 6.5), RD(0, 1.4, 0)), 'the rift')
        sc.rd.play(z, 'op_h3')
        sc.shot(z, still(z, n, RD(.6, 1.7, 1.6), RD(0, 1.6, 0)), 'her last look')
        sc.cover(n - 26, 'black', 20, 400, 0)
        sc.lens((s, 'full'), (z, 'near'))
    elif part == 'scene_j':
        z = api.LAND_J
        sc.av.show(0, api.J_AV, 'op_j')
        sc.rd.show(0, api.J_RD, 'p3_j')
        sc.hr.show(122, api.J_HR, 'op_j')
        sc.shot(0, still(0, z, ST(-7, 1.8, 6), ST(0, 1.3, 5)), 'the wave')
        for who, clip in ((sc.av, 'op_j2'), (sc.hr, 'op_j2'), (sc.rd, 'p3_j2')):
            who.play(z, clip)
        sc.shot(z, sc.homeward, 'home', home='hand')
        sc.lens((0, 'full'), (z, 'out'), (n - 1, None))
    elif part == 'scene_i':
        z = api.SCENES['i'][1]
        sc.cover(0, 'black', 0, 14, 12)
        sc.av.show(0, api.I_AV, 'op_i')
        sc.hr.show(3, api.I_HR, 'op_i')
        sc.shot(0, still(0, z, ST(2.6, 1.7, 3.4), ST(-1.1, 1.3, 0)), 'before the gate')
        sc.hr.gone(z - 5)
        sc.av.put(z, api.I_AV_END)
        sc.av.play(z, 'op_i2')
        sc.at(z + 10, 'function rlk:field/door/open')
        sc.shot(z, sc.homeward, 'home', home='hand')
        sc.lens((0, 'half'), (z, 'out'), (n - 1, None))
    else:
        z = api.SCENES['e'][1]
        sc.cover(0, 'black', 0, 20, 10)
        sc.av.show(0, api.E_AV, 'op_e')
        sc.hr.show(3, ((282.4, 201.0, 464.2), 180.0), 'op_e')
        sc.rd.show(0, (api.PLANE_C, 0.0), 'op_e')
        sc.shot(0, still(0, z, ST(1.6, 1.9, -3.2), RD(0, 1.2, 0)), 'the back of the shogun')
        sc.av.play(z, 'op_e2')
        sc.hr.play(z, 'op_e2')
        sc.rd.play(z, 'op_e2')
        sc.shot(z, sc.homeward, 'home', home='hand')
        sc.hr.gone(z + 30)
        sc.lens((0, 'far'), (z, 'out'), (n - 1, None))
    for t, i in LINES[part]:
        sc.line(t, i)
