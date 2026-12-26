"""Scene b, second half (story.md 5; ticks 900 .. 1929 of its clock, the first half is scene_b1.py): to the front of the road, what stands in the way, the dash that the
lightning at her wrist ends, 「나한테 맡겨.」 and the view of play.

홍련's way over the ground lies in b2.json: her clip steps along the same table (tools/scarlet_op_b2.mjs, way()); the player's clip carries his own. While they stand at the front of
the road the lens is before them or behind them. From the dash on it stays on the west side: she runs to the left of the picture and is thrown back to the right, and there the player comes in.
"""
import json
import math

from mboss_scarlet import cam as C

from . import api
from .engine import W, turn

HALF, LAST = api.SPLIT_B, api.SCENES['b'][1]                  # the first tick of this file; the last picture (a skip lands there)
DASH, SLOW, HAND, BLAST, WIDE = 1390, 1402, 1424, 1440, 1442  # she kicks off; time stands nearly still; her hand; the lightning breaks out of it; the picture after it
SHEATH = 1822                                                 # the cut in the middle of the sheathing: from here on the sword is the rig's own again
FLOOR = api.B_AV[0][1]


def glide(keys):
    """t -> the value of [[tick, v ...], ...]: smooth through every key, never past one; the same curve as in the clips (tools/scarlet_clips.mjs, tracksOf)"""
    n = len(keys)
    h = [b[0] - a[0] for a, b in zip(keys, keys[1:])]
    d = [[(q - p) / w for p, q in zip(a[1:], b[1:])] for a, b, w in zip(keys, keys[1:], h)]

    def lean(k, i):
        if k in (0, n - 1) or d[k - 1][i] * d[k][i] <= 0:
            return 0.0
        a, b = h[k - 1], h[k]
        return (a + b) * 3 / ((2 * b + a) / d[k - 1][i] + (b + 2 * a) / d[k][i])

    def at(t):
        if t <= keys[0][0] or t >= keys[-1][0]:
            return tuple(keys[0 if t <= keys[0][0] else -1][1:])
        k = next(k for k in range(1, n) if t <= keys[k][0])
        u = (t - keys[k - 1][0]) / h[k - 1]
        return tuple((1 + 2 * u) * (1 - u) ** 2 * p + u * (1 - u) ** 2 * h[k - 1] * lean(k - 1, i) + u * u * (3 - 2 * u) * q - u * u * (1 - u) * h[k - 1] * lean(k, i)
                     for i, (p, q) in enumerate(zip(keys[k - 1][1:], keys[k][1:])))
    return at


WAY = glide(json.loads((api.HERE / 'b2.json').read_text(encoding='utf-8'))['way'])      # her body: x, z, yaw


def body(t):
    return WAY(t)[0], FLOOR, WAY(t)[1]


def build(sc):
    sc.av.play(HALF, 'op_b2')
    sc.hr.play(HALF, 'op_b2')
    sc.hr.move(HALF, LAST - 1, body, lambda t: WAY(t)[2])
    sc.av.put(LAST, api.B_AV_END)
    sc.hr.move(LAST, sc.len - 1, body, lambda t: WAY(t)[2])
    sc.av.play(LAST, 'op_b3')
    sc.hr.play(LAST, 'op_b3')
    pictures(sc)
    words(sc)
    in_the_way(sc)
    lightning(sc)
    sword(sc)
    sounds(sc)


# ---- the pictures: one slow move each, from (eye, look) to (eye, look), that runs already when the picture cuts to it and has not stopped when it cuts away ---------------------------
SHOTS = (
    (900, 'wide', 'to the front of the road', (897.6, 202.5, 602.9), (900.8, 202.4, 603.6), (900.75, 202.45, 596.8), (900.8, 202.3, 599.2)),
    (1002, 'near', 'a misunderstanding', (901.68, 202.5, 597.98), (900.79, 202.52, 599.08), (901.56, 202.5, 598.12), (900.75, 202.55, 599.08)),
    (1066, 'far', 'the end of the road', (901.35, 202.35, 601.75), (900.6, 202.9, 590.0), (901.2, 202.8, 601.0), (900.55, 204.3, 585.0)),
    (1150, 'half', 'he comes to her side', (901.75, 202.05, 595.9), (902.3, 202.1, 600.0), (901.5, 202.12, 596.6), (901.45, 202.15, 599.5)),
    (1204, 'near', 'a smile, and it goes', (901.4, 202.45, 597.55), (900.45, 202.55, 599.2), (901.25, 202.48, 597.75), (900.4, 202.62, 599.2)),
    (1262, 'far', 'something in the way', (901.2, 202.6, 602.2), (900.95, 202.0, 588.0), (901.2, 202.5, 601.4), (900.9, 201.9, 586.0)),
    (1322, 'half', 'the thumb on the guard', (900.45, 202.25, 597.3), (900.6, 202.24, 599.1), (900.5, 201.8, 597.35), (900.5, 201.9, 599.1)),
    (DASH, 'wide', 'gone', (900.55, 201.7, 601.9), (900.6, 201.8, 590.0), (900.5, 201.85, 601.1), (900.6, 201.85, 588.0)),
    (SLOW, 'half', 'a second that does not end', (897.9, 201.7, 588.05), (900.6, 202.05, 588.1), (898.15, 201.8, 587.6), (900.65, 202.05, 587.45)),
    (HAND, 'near', 'her hand', (899.55, 202.16, 588.02), (900.1, 202.06, 587.76), (899.6, 202.14, 587.92), (900.1, 202.05, 587.72)),
    (WIDE, 'wide', 'thrown back', (897.3, 202.3, 589.5), (901.0, 201.9, 588.2), (899.4, 201.95, 590.7), (902.4, 201.5, 591.2)),
    (1500, 'half', 'up again', (900.2, 201.95, 589.95), (902.35, 201.74, 591.5), (900.6, 202.08, 590.1), (902.15, 202.19, 591.25)),
    (1580, 'near', 'what holds her wrist', (901.1, 202.1, 591.42), (902.05, 202.28, 591.5), (901.28, 202.2, 591.32), (902.05, 202.29, 591.54)),
    (1640, 'half', 'he runs', (899.6, 202.1, 589.9), (901.7, 202.0, 594.0), (900.3, 202.15, 590.5), (901.75, 202.1, 592.3)),
    (1692, 'near', 'a wry smile', (901.0, 202.55, 591.5), (902.3, 202.5, 591.72), (901.2, 202.5, 591.7), (902.3, 202.57, 591.74)),
    (1770, 'half', 'the sword in the grass', (900.2, 201.9, 590.7), (901.7, 201.9, 592.2), (900.42, 201.85, 590.92), (901.78, 201.92, 592.2)),
    (SHEATH, 'half', 'the wrong hand', (900.72, 202.52, 592.06), (902.3, 202.28, 592.3), (900.92, 202.48, 591.97), (902.38, 202.36, 592.28)),
)


def pictures(sc):
    for (t0, _, name, *a), t1 in zip(SHOTS, [*(s[0] for s in SHOTS[1:]), LAST]):
        def at(t, t0=t0, t1=t1, a=a):
            u = .5 * (t - t0) / (t1 - t0) + .5 * C.smooth((t - t0) / (t1 - t0))
            return tuple(W(*(p + (q - p) * u for p, q in zip(x, y))) for x, y in zip(a[:2], a[2:]))
        sc.shot(t0, at, name, soft=2, jolt=[(t0, .02, .5)] if t0 in (DASH, WIDE) else ())
    sharp = [(s[0], s[1]) for s in SHOTS]
    sc.lens(*(b for a, b in zip([(0, '')] + sharp, sharp) if a[1] != b[1]))
    sc.shot(LAST, home(sc), 'home', home='back')
    sc.lens((LAST, 'near'), (1886, 'out'), (sc.len - 1, None))
    sc.post(SLOW, HAND, 'op_slow')
    sc.cover(BLAST, 'white', 0, 3, 1)


def home(sc):
    """his face; then the lens goes round his left side and is behind him, where play begins"""
    (x, y, z), yaw = api.B_AV_END
    end = sc.len - 9

    def at(t):
        if t >= end:
            return sc.homeward(t)
        (_, *eye1), (_, *look1) = sc.homeward(end)
        n, k, a = end - LAST, max(0, t - LAST), 14             # one even sweep: it gathers speed and loses it over `a` ticks
        u = (k * k / a / 2 if k < a else k - a / 2 if k < n - a else n - a - (n - k) ** 2 / a / 2) / (n - a)
        far, up = math.hypot(eye1[0] - x, eye1[2] - z), eye1[1] - y
        a, r = math.radians(yaw + 8 - 188 * u), 1.05 + (far - 1.05) * C.smooth(u)
        eye = (x - r * math.sin(a), y + 1.54 + (up - 1.54) * u, z + r * math.cos(a))
        face, last = C.yaw_pitch(eye, (x, y + 1.57, z)), C.yaw_pitch(eye1, look1)
        v, w = C.smooth((u - .5) / .5), C.smooth((u - .9) / .1)
        return W(*eye), W(*(p + 4 * q for p, q in zip(eye, C.forward(turn(face[0], last[0], w), face[1] + (last[1] - face[1]) * v))))
    return at


# ---- what is said ----------------------------------------------------------------------------------------------------------------------------------------------------------------------
def words(sc):
    for t, i, end in ((904, 120, 988), (1006, 121, 1062), (1076, 122, 1142), (1154, 123, 1194), (1206, 124, 1250), (1264, 125, 1312), (1326, 126, 1382),
                      (1540, 127, 1590), (1643, 128, None), (1694, 129, 1764), (1780, 130, 1860), (1874, 131, None)):
        sc.line(t, i)
        if end:                                               # (it leaves the picture before its time, so that the next one is not read as the same breath)
            sc.at(end, 'function rlk:view/talk/end')


# ---- what stands in the way: four zombies on the road. The lightning throws them back and they go up in smoke ------------------------------------------------------------------------------
# place and yaw; in the ticks t0 .. t1 it drags itself on by .. a tick and turns by .. degrees; the blast throws it [x, up, z], so many ticks after the first
MOBS = ((900.6, 586.0, -40, 1396, BLAST, 0, 1, (1.9, .9, -1.4), 0), (903.1, 584.4, 80, 1262, 1396, .012, .1, (1.4, .8, -1.3), 1),
        (899.4, 584.4, -110, 1274, 1310, 0, -1.4, (.6, .7, -1.6), 3), (902.2, 583.2, 15, 1300, 1330, 0, 1.8, (.9, .6, -1.1), 4))


def in_the_way(sc):
    for k, (x, z, yaw, t0, t1, step, bend, far, late) in enumerate(MOBS):
        one, dead = f'@e[type=minecraft:zombie,tag=rlk_st_mob{k},limit=1]', f'524c4b4d-5354-4d42-8000-00000000000{k}'      # (@e does not find one that is dying)
        sc.at(1256, f'summon minecraft:zombie {x} {FLOOR} {z} {{UUID:[I;1380731725,1398033730,-2147483648,{k}],Tags:[{api.TAGS},"rlk_st_fx","rlk_st_mob","rlk_st_mob{k}"],Rotation:[{yaw}f,0f],'
                    'NoAI:1b,Silent:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty"}')
        for t in range(t0, t1):
            sc.at(t, f'execute as {one} at @s run tp @s ^ ^ ^{step} ~{bend} 0')
            x, z, yaw = x - step * math.sin(math.radians(yaw)), z + step * math.cos(math.radians(yaw)), yaw + bend
        t = BLAST + 1 + late
        sc.at(t, f'kill {one}')
        for n in range(1, 16):                                # up and back in nine ticks, then it slides; twenty after its death the game takes it away, in the smoke
            u, h = 1 - (1 - n / 15) ** 2.2, max(0, n * (9 - n)) / 20.25
            p = (x + far[0] * u, FLOOR + far[1] * h, z + far[2] * u)
            sc.at(t + n, f'tp {dead} {api.xyz(p)}')
        sc.fx(t + 16, 'smoke', p)


# ---- the lightning: far away at the end of the road; at her hand, faster and faster, until it breaks out; then a thin one that does not let go of her wrist ------------------------------------
def lightning(sc):
    sc.fx(1062, 'far_light', (900.5, 209.0, 505.0))
    sc.fx(WIDE, 'far_light_off', (900.5, 209.0, 505.0))
    eye0, eye1 = next((s[3], s[5]) for s in SHOTS if s[0] == HAND)
    for t in (1408, 1417, HAND, 1426, 1428, 1429, 1431, *range(1432, BLAST)):
        x, y, z = sc.hr.joint(t, 'hand_l')
        if t < HAND:
            sc.fx(t, 'arcs', (x - .06, y + .05 * (t % 3 - 1), z + .04 * (t % 4 - 1.5)))
        else:                                                 # the close picture: out of her fist, a little nearer to the lens, so that it plays before the hand and not behind it
            u, p = (t - HAND) / (BLAST - HAND), (x, y + .02 * (t % 3 - 1), z + .02 * (t % 4 - 1.5))
            eye = tuple(a + (b - a) * u for a, b in zip(eye0, eye1))
            sc.fx(t, 'rage' if t < 1437 else 'rage_out', tuple(a + (b - a) * .15 / math.dist(eye, p) for a, b in zip(p, eye)))
        loud = .12 + .5 * max(0, t - 1420) / 20
        sc.snd(t, 'minecraft:block.amethyst_block.resonate', loud, 1.8)
        sc.snd(t, 'minecraft:entity.bee.sting', loud * .6, 2)
    sc.fx(BLAST, 'blast', sc.hr.joint(BLAST, 'hand_l'))
    for t in (1444, 1446, 1449, 1451, 1456, 1463):            # it does not let go of her
        sc.fx(t, 'arcs', sc.hr.joint(t, 'hand_l'))
    for t, loud in ((1547, .3), (1550, .2), (1578, .3), (1580, .5), (1582, .5), (1586, .4), (1593, .6), (1595, .6), (1598, .5), (1604, .3), (1613, .6), (1615, .7), (1616, .5), (1620, .4), (1629, .4), (1631, .3), (1652, .2),
                    (1713, .3), (1716, .35), (1718, .25), (1748, .2), (1812, .2), (1846, .25), (1848, .2), (1889, .2)):
        sc.fx(t, 'wrist', sc.hr.joint(t, 'hand_l'))
        sc.snd(t, 'minecraft:block.amethyst_block.hit', loud, 2)
        sc.snd(t, 'minecraft:entity.bee.sting', loud * .4, 2)
    for t in (1589, 1601, 1607, 1610, 1623, 1626, 1635):      # in the close picture it hardly ever lets go, so it is seen that it holds her (without a sound of its own)
        sc.fx(t, 'wrist', sc.hr.joint(t, 'hand_l'))


# ---- the sword that leaves her hand: it turns over and over, falls into the grass, and lies there until her right hand takes it up; the point stays on the ground until she stands --------------
SWORD, LIES, AWAY = '@e[type=minecraft:item_display,tag=rlk_st_sword,limit=1]', (901.95, 201.05, 592.15), (-.3, 0.0, -.954)


def laid(tip, edge):
    """the turn (x y z w) that brings the model (+Y to its tip, +Z to its edge) to lie along `tip`"""
    n = lambda v: tuple(c / math.hypot(*v) for c in v)
    cross = lambda a, b: (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
    y = n(tip)
    x = n(cross(y, edge))
    z = cross(x, y)
    m = [[x[i], y[i], z[i]] for i in range(3)]
    q = [math.copysign(math.sqrt(max(0.0, 1 + sum((1 if i == j else -1) * m[j][j] for j in range(3)))) / 2, m[(i + 2) % 3][(i + 1) % 3] - m[(i + 1) % 3][(i + 2) % 3]) for i in range(3)]
    return (*q, math.sqrt(max(0.0, 1 + m[0][0] + m[1][1] + m[2][2])) / 2)


def sword(sc):
    tail = 'item_display:"none",view_range:0f,teleport_duration:1,brightness:{sky:15,block:13},item:{id:"minecraft:stick",components:{"minecraft:item_model":"rlk:mboss/scarlet/sword"}}'
    last = None

    def put(t, grip, tip, edge, first=False):
        nonlocal last
        q = laid(tip, edge)
        q = [-c for c in q] if last and sum(a * b for a, b in zip(q, last)) < 0 else q
        last = q
        turned = f'transformation:{{translation:[0f,0f,0f],left_rotation:[{",".join(f"{c:.4f}f" for c in q)}],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}'
        if first:
            sc.at(t, f'summon minecraft:item_display {api.xyz(grip)} {{Tags:[{api.TAGS},"rlk_st_fx","rlk_st_sword"],{tail},{turned}}}')
        else:
            sc.at(t, f'tp {SWORD} {api.xyz(grip)}', f'data merge entity {SWORD} {{start_interpolation:0,interpolation_duration:1,{turned}}}')
    up, land = BLAST + 1, BLAST + 18
    x0, y0, z0 = sc.hr.joint(BLAST, 'hand_l')
    turns = 2 * math.pi * 2.25 / (land - up)

    def fly(t):
        k, n = t - up, land - up
        a = turns * (land - t)
        y = y0 + (LIES[1] - y0) * k / n + .0196 * k * (n - k)
        return (x0 + (LIES[0] - x0) * k / n, y, z0 + (LIES[2] - z0) * k / n), (AWAY[0] * math.cos(a), math.sin(a), AWAY[2] * math.cos(a))
    put(BLAST - 2, *fly(up), (-.954, 0, .3), first=True)
    for t in range(up, land + 1):
        put(t, *fly(t), (-.954, 0, .3))
    sc.at(up, f'data merge entity {SWORD} {{view_range:3f}}')
    for k, (lift, tilt) in enumerate(((.10, .16), (.14, .10), (.08, .02), (0, 0), (.03, .05), (0, 0))):       # it springs up once and lies
        put(land + 1 + k, (LIES[0] - .02 * k, LIES[1] + lift, LIES[2] + .015 * k), (AWAY[0], tilt, AWAY[2]), (-.954, 0, .3))
    for t in range(1806, SHEATH):
        x, y, z = sc.hr.joint(t, 'hand_r')
        put(t, (x, y, z), (AWAY[0], -max(0, y - FLOOR - .08) / math.sqrt(max(.2, 2.56 - (y - FLOOR) ** 2)), AWAY[2]), (-.954, 0, .3))
    sc.at(SHEATH, f'kill {SWORD}')


# ---- what is heard ---------------------------------------------------------------------------------------------------------------------------------------------------------------------
def sounds(sc):
    def s(t, event, vol=1.0, pitch=1.0, at=None):
        sc.snd(t, 'minecraft:' + event, vol, pitch, at)

    def quiet(t):
        sc.at(t, 'stopsound @a[tag=player] hostile')
    for t, x, z, pitch in ((915, 894, 597, 1.35), (1010, 908, 598, 1.5), (1170, 909, 604, 1.3), (1215, 893, 598, 1.45), (1735, 893, 586, 1.4), (1905, 906, 586, 1.35)):
        s(t, 'entity.parrot.ambient', .3, pitch, (x, 208, z))
    s(900, 'item.elytra.flying', .1, .6)
    s(1660, 'item.elytra.flying', .08, .6)
    for k, t in enumerate((911, 920, 929, 938, 947, 956, 965, 974, 983, 992, 1000)):
        s(t, 'block.grass.step', .24, (.95, 1.05, 1.0)[k % 3], body(t))
    for k, t in enumerate((1155, 1162, 1169, 1176, 1183, 1190, 1197)):
        s(t, 'block.grass.step', .24, (.85, .95, .9)[k % 3], (901.8, FLOOR, 602.4 - .42 * k))
    for t, vol in ((908, .2), (1015, .14), (1052, .15), (1156, .14), (1214, .14), (1292, .22), (1330, .15), (1352, .2)):
        s(t, 'item.armor.equip_leather', vol, 1.1)
    s(1070, 'entity.lightning_bolt.thunder', .1, .5)          # far, far away
    s(1264, 'entity.zombie.ambient', .3, .75, (900.8, FLOOR + 1.5, 592))
    s(1303, 'item.armor.equip_chain', .16, 1.3)
    # the thumb, two feet, one breath; then nothing at all
    s(1340, 'block.iron_trapdoor.open', .3, 1.9)
    s(1341, 'item.trident.return', .14, 1.7)
    s(1361, 'block.grass.step', .4, .75)
    s(1366, 'block.gravel.step', .3, .8)
    s(1372, 'entity.player.breath', .12, .7)
    # the dash
    s(DASH + 1, 'entity.breeze.wind_burst', .7, .9)
    s(DASH + 1, 'entity.player.attack.knockback', .7, .7)
    s(DASH + 1, 'block.gravel.break', .8, .8)
    s(DASH + 3, 'entity.phantom.swoop', .7, 1.4)
    s(DASH + 6, 'item.trident.return', .5, 1.3)
    s(DASH + 7, 'entity.player.attack.sweep', .6, 1.3)
    sc.fx(DASH + 1, 'kick', (900.3, FLOOR, 599.3), 182)
    # time stands: everything is cut off, one deep tone and a heart
    quiet(SLOW)
    s(SLOW, 'block.beacon.deactivate', .7, .5)
    for t in (1405, 1417, 1427, 1434):
        s(t, 'entity.warden.heartbeat', .7, .6)
    quiet(BLAST)
    s(BLAST, 'entity.generic.explode', .9, .9)
    s(BLAST, 'entity.lightning_bolt.impact', .9, 1.2)
    s(BLAST, 'entity.lightning_bolt.thunder', .5, 1.4)
    s(BLAST + 1, 'block.gravel.break', .8, .6)
    s(1452, 'entity.player.big_fall', .9, .7)
    s(1452, 'block.grass.break', .8, .7)
    sc.fx(1452, 'land', (902.2, FLOOR, 590.7), 330)
    for t in (1455, 1458, 1461):
        s(t, 'item.shovel.flatten', .25, .6)
    s(BLAST + 18, 'item.trident.hit_ground', .5, 1.4, LIES)
    s(BLAST + 22, 'block.chain.fall', .4, 1.5, LIES)
    s(BLAST + 17, 'block.fire.extinguish', .15, .6)
    # the thunder is cut off too: silence
    quiet(1470)
    for t, event, vol, pitch in (
            (1500, 'item.armor.equip_leather', .2, .9), (1508, 'entity.player.breath', .2, 1.1), (1511, 'block.grass.step', .3, .9), (1516, 'block.grass.fall', .5, .9), (1521, 'block.grass.step', .1, .9),
            (1523, 'item.armor.equip_leather', .3, 1.0), (1535, 'block.grass.step', .4, .8), (1537, 'block.grass.step', .12, .95), (1548, 'item.armor.equip_leather', .22, 1.1),
            (1552, 'block.grass.step', .3, .95), (1560, 'block.grass.step', .4, .85), (1568, 'block.grass.step', .3, 1.0), (1574, 'entity.player.breath', .16, 1.2),
            (1658, 'block.grass.step', .2, 1.0), (1667, 'block.grass.step', .2, .95), (1700, 'item.armor.equip_leather', .14, 1.2), (1778, 'block.grass.step', .24, .95), (1786, 'block.grass.step', .24, 1.05),
            (1788, 'item.armor.equip_leather', .22, .95), (1795, 'block.grass.step', .3, .8), (1806, 'block.grass.break', .16, 1.3), (1807, 'item.armor.equip_chain', .16, 1.5),
            (1817, 'block.grass.step', .22, 1.0), (1824, 'item.armor.equip_leather', .14, 1.1), (1832, 'item.armor.equip_chain', .12, 1.7), (1848, 'item.trident.return', .12, 1.5), (1856, 'block.iron_trapdoor.close', .28, 1.8),
            (1890, 'item.armor.equip_leather', .12, 1.1), (1893, 'block.grass.step', .2, .9), (1902, 'block.grass.step', .2, .85), (1911, 'block.grass.step', .2, 1.05), (1919, 'block.grass.step', .2, 1.0), (1926, 'block.grass.step', .18, .95)):
        s(t, event, vol, pitch)
    for k, t in enumerate((1634, 1638, 1642, 1646, 1650, 1654, 1658, 1664, 1671, 1679)):      # he comes running
        s(t, 'block.grass.step', (.3, .34, .38, .42, .46, .5, .5, .55, .3, .22)[k], (.85, .95)[k % 2])
