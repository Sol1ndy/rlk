"""Scene b, first half (story.md 5; ticks 0 .. 899 of its clock, the second half is scene_b2.py): out of the crack, the fall, the hand, the names, the hairpin.

The two clips (op_b1 of both rigs) begin when the figures come out of the crack and are written in the scene's ticks. 홍련's way over the ground lies in b1.json: her clip steps along
the same table (tools/scarlet_op_b1.mjs, way()). As long as they stand face to face the lens stays on their left hand side, she at the left of the picture and the player at the right;
it goes round with her when she walks round the player, and only the hairpin is seen from the other side.
"""
import json
import math

from . import api
from .engine import ST

HALF = api.SPLIT_B
B1 = json.loads((api.HERE / 'b1.json').read_text(encoding='utf-8'))
T0 = B1['from']
PLACE, YAW = api.B_AV
SOUTH, EAST = math.cos(math.radians(YAW)), -math.sin(math.radians(YAW))       # of the way the player looks
RIFT = (-.1, 4.7, -.8)                                        # the middle of the crack


def along(rows, t):
    """a table [[tick, value ...], ...]: straight from row to row"""
    i = next((i for i in range(len(rows) - 2) if rows[i + 1][0] > t), len(rows) - 2)
    a, b = rows[i], rows[i + 1]
    u = min(1.0, max(0.0, (t - a[0]) / (b[0] - a[0])))
    return [p + (q - p) * u for p, q in zip(a[1:], b[1:])]


def way(t):
    """홍련's body: (right, up, ahead) of the player's place and how far it is turned. The corners of the table are rounded, as in her clip"""
    n = 0 if t < B1['still'] else B1['soft']
    return [sum(v) / (2 * n + 1) for v in zip(*(along(B1['way'], t + k) for k in range(-n, n + 1)))]


def place(r, u, f):
    """a point of the world, seen from the player's place"""
    return PLACE[0] - r * SOUTH + f * EAST, PLACE[1] + u, PLACE[2] + r * EAST + f * SOUTH


def ease(t, a, b):
    """0 .. 1 from tick a to tick b, soft at both ends"""
    u = min(1.0, max(0.0, (t - a) / (b - a)))
    return u * u * (3 - 2 * u)


def glide(t0, t1, a, b):
    """one slow move of (eye, look) from a to b: a little softer at both ends than in the middle, but it never stands"""
    def at(t):
        u = .45 * (t - t0) / (t1 - t0) + .55 * ease(t, t0, t1)
        return tuple(ST(*(p + (q - p) * u for p, q in zip(x, y))) for x, y in zip(a, b))
    return at


def build(sc):
    sc.cover(0, 'black', 0, 34, 8)
    for t in range(0, T0 - 2, 10):                            # the player's own avatar stands at the stage and goes out of view only with the figure, which is made at T0 - 2: when the black
        sc.at(t, 'function rlk:char/cine/hide')               # lifts nobody may stand there yet
    sc.av.show(T0, api.B_AV, 'op_b1')
    sc.hr.show(T0, (place(*way(T0)[:3]), YAW + way(T0)[3]), 'op_b1')
    sc.hr.move(T0, HALF - 1, lambda t: place(*way(t)[:3]), lambda t: YAW + way(t)[3])
    pictures(sc)
    words(sc)
    crack(sc)
    sounds(sc)


# ---- the pictures ---------------------------------------------------------------------------------------------------------------------------------------------------------------
def pictures(sc):
    def shot(t0, t1, a, b, name):
        sc.shot(t0, glide(t0, t1, a, b), name, soft=2)
    look = ((-.43, 1.41, -.16), (.1, 1.49, .66))
    # under the black the lens looks twice: at the near slope of the first picture, then for as long as it can where 'her smile' does. The client gets the far ground last and builds what
    # lies in a direction only when it looks there: else the trees at the end of the road come out of the haze after that cut
    sc.shot(0, fall, 'not seen: the slope')
    sc.shot(6, lambda _t: tuple(map(lambda p: ST(*p), look)), 'not seen: the road')
    sc.shot(31, fall, 'out of the sky', soft=2)
    shot(100, 190, ((-1.8, 1.25, .95), (-.05, 1.27, .72)), ((-1.92, 1.08, .34), (0, .97, .25)), 'the hand held out')
    shot(190, 224, ((-.35, 1.3, .05), (.14, 1.08, -.55)), ((-.32, 1.3, 0), (.14, 1.08, -.55)), 'two nods')
    shot(224, 248, ((-.43, 1.41, -.16), (.1, 1.49, .66)), ((-.39, 1.42, -.08), (.1, 1.5, .66)), 'her smile')
    shot(248, 298, ((-1.95, .95, .3), (0, 1.0, .25)), ((-1.9, 1.42, .52), (.03, 1.4, .5)), 'up')
    shot(298, 372, ((-.78, 1.48, .48), (.05, 1.62, 1.42)), ((-.66, 1.53, .56), (.05, 1.63, 1.42)), 'the brim')
    shot(372, 444, ((-.21, 1.42, .74), (.04, 1.74, .05)), ((-.19, 1.45, .68), (.04, 1.76, .05)), 'the name')
    shot(444, 530, ((-.34, 1.6, .28), (.05, 1.64, 1.42)), ((-.2, 1.64, .48), (.05, 1.66, 1.42)), 'a name she seems to know')
    sc.shot(530, stroll, 'round the player', soft=4)
    shot(652, 694, ((-.72, 1.28, 1.2), (-.05, 1.61, 0)), ((-.82, 1.32, 1.0), (-.14, 1.62, -.1)), 'how does she know')
    shot(694, 768, ((.85, 1.84, -2.05), (-.12, 1.6, -.3)), ((.5, 1.92, -1.65), (-.1, 1.68, -.3)), 'what is that in your hair')
    shot(768, 830, ((1.0, 1.64, -.95), (.1, 1.8, -.36)), ((.86, 1.66, -.76), (.14, 1.82, -.34)), 'the hairpin')
    shot(830, HALF, ((-1.5, 1.57, .92), (-.43, 1.47, -.48)), ((-1.42, 1.55, .62), (-.53, 1.48, -.53)), 'a sword is a sword')
    sc.lens((0, 'wide'), (100, 'half'), (190, 'near'), (248, 'half'), (298, 'near'), (530, 'half'), (652, 'near'), (694, 'half'), (768, 'near'), (830, 'half'))


def fall(t):
    """from low on the path up into the morning, and down with the two"""
    a, b = ease(t, 26, 62), ease(t, 62, 82)
    return ST(-2.3 - .15 * b, .62 + .2 * b, 1.8 + .05 * b), ST(-.05, 1.7 + 2.7 * a - 3.65 * b, -.35 + .65 * b)


def stroll(t):
    """the lens goes round the other way, so that the player hides her only for a moment, and ends behind the sword on the back"""
    u = .3 * (t - 530) / 122 + .7 * ease(t, 530, 652)
    a, r = math.radians(-78 - 56 * u), 2.15 - .1 * u
    return ST(r * math.sin(a), 1.6 + .1 * u, .3 + r * math.cos(a)), ST(.1 + .1 * u, 1.3, .35 - .5 * u)


# ---- what is said: some lines leave the picture before their time, so that the next one is not read as the same breath ---------------------------------------------------------
def words(sc):
    for t, i, end in ((104, 111, 0), (236, 112, 0), (306, 113, 0), (380, 114, 440), (456, 115, 526), (546, 116, 636), (650, 117, 690), (716, 118, 814), (832, 119, 892)):
        sc.line(t, i)
        if end:
            sc.at(end, 'function rlk:view/talk/end')


# ---- the crack: open when she comes out of it, closed when the player has hit the ground --------------------------------------------------------------------------------------
def crack(sc):
    sc.fx(51, 'rift_open', place(*RIFT), YAW - 22)
    sc.fx(78, 'rift_close', place(*RIFT))
    sc.fx(75, 'land', place(-.12, 0, 1.12), YAW)              # (particles are there a tick before the body whose feet throw them up)
    sc.fx(82, 'land', place(.2, 0, -.5), YAW + 150)


# ---- what is heard: birds and wind before anything is seen; cloth, grass, two hands ------------------------------------------------------------------------------------------
def sounds(sc):
    def snd(name, *rows):
        for t, vol, pitch, *at in rows:
            sc.snd(t, f'minecraft:{name}', vol, pitch, at=place(*at))
    up, she, he, hands = RIFT, (-.12, .2, 1.15), (.2, .2, -.5), (.05, .9, .25)
    snd('entity.parrot.ambient', *((t, .35, pitch, r, 6.5, f) for t, pitch, r, f in ((3, 1.25, -7, 2), (15, 1.5, 5, -8), (27, 1.35, -4, 9), (152, 1.45, 8, -4), (340, 1.3, -8, -6), (505, 1.5, 7, 5), (640, 1.35, -6, 8), (870, 1.45, 8, 2))))
    snd('block.dry_grass.ambient', *((t, .5, .9, r, 1, f) for t, r, f in ((0, -3, 3), (30, 4, 2), (170, 3, -3), (420, -3, -2), (600, 4, 3), (800, -3, 3))))
    snd('block.glass.break', (51, .45, .5, *up))
    snd('block.respawn_anchor.deplete', (51, .4, .8, *up))
    snd('entity.breeze.wind_burst', (59, .45, .7, *up))
    snd('block.glass.place', (78, .5, .6, *up))
    snd('entity.player.big_fall', (75, .4, .8, *she))
    snd('entity.player.small_fall', (82, .7, .85, *he))
    snd('block.grass.break', (75, .9, .7, *she), (82, .8, .75, *he))
    snd('item.armor.equip_chain', (83, .25, 1.1, *he))
    snd('block.wool.hit', (249, .7, 1.05, *hands))
    snd('item.armor.equip_leather', (62, .45, .8, *up), (75, .5, .9, *she), *((t, vol, pitch, 0, 1.2, .4) for t, vol, pitch in (
        (106, .15, .95), (126, .2, 1.0), (158, .25, 1.05), (228, .15, 1.2), (249, .25, 1.3), (260, .4, .9), (284, .2, 1.1), (310, .22, 1.15), (346, .15, 1.1), (386, .2, 1.2), (392, .2, 1.0), (436, .15, 1.2),
        (576, .15, 1.1), (652, .18, 1.0), (744, .22, 1.15), (820, .15, 1.0), (834, .22, 1.2), (878, .15, 1.1))))
    snd('block.grass.step', *((t, .22, .95 + .1 * (t % 3), way(t)[0], 0, way(t)[2]) for t in (95, 103, 130, 139, 152, 157, 256, 268, 293, 299, 379, 545, 554, 563, 572, 581, 590, 599, 608, 619, 626, 657, 666, 675, 684, 693, 702,
        709, 840, 848, 856, 863)), *((t, .2, .85 + .08 * (t % 3), 0, 0, 0) for t in (253, 259, 281, 290, 579, 590, 650, 661, 879, 887)))
