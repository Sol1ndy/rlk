"""Scene j, 0 .. 290: the seal breaks (35 %, in the middle of the third phase). No words.

  0-82    the corner: what 라이덴 puts into the vortices beside her comes out of others round him (story/j.json: arms); two great palms drive him back, down on one knee
  82-131  five hands on one handle; the wave of the opening comes over the water; he is too late on his feet
  131-160 petals, and 홍련 has it on her bound left forearm: it pushes her half a block back, then it stands
  160-216 near: the lightning on her wrist, out of that very wave, tears in its light and bursts; the hand opens, closes, takes the hilt: now steel stands on it, in the left hand
  216-290 home behind him: he rises, she holds. The wave stays where it stands (tag rlk_rd_wv): boss/raiden/seal takes it over

Most cameras stand west of them (x < 280.5): 라이덴 and the wave on the left, the two on the right."""
import json
import math
from pathlib import Path

from . import api
from .api import CLK
from .engine import W

X, Y = 280.5, 201.0
EAST = api.J_RD[0][0] - X                                      # how far 라이덴 stands beside the line of the two
J = json.loads(Path(__file__).with_name('j.json').read_text())
BLOWS = (14, 30, 43, 54, 63)
CORNER, HANDS, SWING, RIDE, HIM, WRIST, OPEN = 20, 82, 102, 116, 125, 160, 202       # the cuts
DOWN, HOME = 74, 214                                          # the lens has come behind him; it leaves for home
LEAVES, COMES, MEETS, BURST, DRAW, BLADE, LAND = 113, 127, 132, 192, 204, 208, 240
WAVE = '@e[type=minecraft:item_display,tag=rlk_rd_wv,limit=1]'
CALL = 'positioned {} rotated 0 0 run function rlk:boss/raiden/fx/p3/wave'


def build(sc):
    ways(sc)
    shots(sc)
    corner(sc)
    wave(sc)
    steel(sc)
    water(sc)
    sounds(sc)


# ---- who is where ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def line(rows, t):
    i = max(k for k in range(len(rows) - 1) if k == 0 or rows[k][0] <= t)
    a, b = rows[i], rows[i + 1]
    u = max(0, min(1, (t - a[0]) / (b[0] - a[0])))
    return [p + (q - p) * u for p, q in zip(a[1:], b[1:])]


def her_way(t):
    """홍련's place (the same as `way` in tools/scarlet_op_j.mjs)"""
    side = (lambda k: min(MEETS, k)) if t < MEETS else (lambda k: max(MEETS, k))
    return tuple((a + 2 * b + c) / 4 for a, b, c in zip(*(line(J['hr'], side(t + d)) for d in (-1, 0, 1))))


def edge(t):
    """z of the wave's edge"""
    return line(J['wave'], t)[0]


def ways(sc):
    sc.post(0, None, 'op_air', 'air')
    sc.av.show(0, api.J_AV, 'op_j')
    sc.rd.show(0, api.J_RD, 'p3_j')
    sc.hr.show(COMES, (her_way(COMES), 180.0), 'op_j')
    look = 'function rlk:boss/scarlet/rig/look/form/'
    for t, form in ((COMES, 'fade1'), (COMES + 1, 'normal')):
        sc.at(t, *sc.hr._on(look + form))
    sc.hr.move(COMES, 222, [(t, *her_way(t)) for t in range(COMES, 223)], 180.0)
    sc.av.play(LAND, 'op_j2')
    sc.hr.play(LAND, 'op_j2')
    sc.rd.play(LAND, 'p3_j2')


# ---- cameras ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def jolt(t, k):
    """what a blow at tick t does to the lens: k degrees"""
    return (t - 1, 0, 0), (t + 1, .05 * k, k), (t + 3, -.02 * k, -.45 * k), (t + 5, 0, 0)


def shots(sc):
    keys = lambda *rows: [(t, W(*a), W(*b)) for t, a, b in rows]
    hers = lambda *rows: keys(*((t, (a[0] + EAST, *a[1:]), (b[0] + EAST, *b[1:])) for t, a, b in rows))          # (written for a 라이덴 at x 280.5)
    # 0-20 behind her left shoulder: the sword goes into the vortex beside her; far off, before him, it comes out of another
    sc.shot(0, hers((0, (284.7, 202.35, 434.7), (281.0, 202.95, 438.3)), (CORNER, (284.75, 202.3, 434.55), (280.95, 203.1, 438.4))), 'in here', jolt=jolt(14, .5))
    # 20-82 low beside him, she small between him and the edge of the picture: one from the right, one from above, then the great palms, and the lens goes back with him over the water and comes to rest behind his shoulder, where he is on his knee: she is far off, and she is not finished
    sc.shot(CORNER, keys((CORNER, (277.75, 201.4, 447.75), (280.6, 202.15, 444.6)), (46, (277.75, 201.38, 447.7), (280.5, 202.25, 444.9)), (54, (277.8, 201.4, 447.75), (280.5, 202.15, 445.2)), (61, (277.9, 201.4, 449.2), (280.45, 201.95, 446.4)), (67, (278.3, 201.45, 451.0), (280.5, 202.0, 447.2)), (DOWN, (279.1, 201.55, 451.75), (280.7, 202.2, 446.4)), (HANDS, (279.25, 201.6, 451.55), (280.7, 202.45, 446.2))),
            'out there, on his knee', soft=4, jolt=(*jolt(30, .4), *jolt(43, 1.0), *jolt(54, 1.6), *jolt(63, 1.6)))
    # 82-102 her hands on the handle, one after the other
    sc.shot(HANDS, hers((HANDS, (279.35, 202.35, 438.2), (280.6, 203.15, 435.9)), (SWING, (279.3, 202.2, 437.75), (280.6, 203.4, 435.7))), 'five hands', soft=4, jolt=tuple(j for i, t in enumerate((84, 88, 91, 94, 97)) for j in ((t, 0, 0), (t + 1, .02, .35 + .08 * i))) + ((99, 0, 0),))
    # 102-116 low before her: it hangs, and comes
    sc.shot(SWING, hers((SWING, (278.3, 201.4, 439.0), (280.65, 203.25, 436)), (110, (278.35, 201.35, 439.45), (280.7, 203.1, 436)), (RIDE, (278.45, 201.35, 439.7), (280.7, 203.0, 436))), 'the great cut', soft=4, jolt=jolt(113, 1.5))
    # 116-125 on the wave, past her side: over its edge he is small, on one knee
    sc.shot(RIDE, lambda t: (W(X - 2.75 + .05 * (t - RIDE), 203.45 - .02 * (t - RIDE), ahead(t - 3) - 2.7 + .13 * (t - RIDE)), W(X - 1.1 + .06 * (t - RIDE), 202.3, ahead(t - 3) + 8)), 'on the wave')
    # 125-160 him, its light on him, and it is there; petals, and 홍련 stands in it: the lens goes with her out before the edge and stays
    sc.shot(HIM, keys((HIM, (278.35, 201.7, 447.5), (280.5, 202.0, 449.0)), (128, (278.2, 201.7, 447.35), (280.55, 202.0, 448.6)), (131, (277.8, 202.05, 447.7), (281.1, 202.1, 447.95)), (134, (277.8, 202.05, 447.75), (281.25, 202.1, 447.9)), (WRIST, (277.9, 202.05, 447.75), (281.35, 202.15, 447.9))), 'she has it', soft=3, jolt=jolt(132, 2.0))
    # 160-196 her wrist, near, along the edge
    sc.shot(WRIST, keys((WRIST, (280.12, 202.70, 446.98), (281.32, 202.5, 446.83)), (BURST - 1, (280.38, 202.68, 447.0), (281.28, 202.54, 446.87)), (OPEN, (280.2, 202.64, 447.05), (281.34, 202.5, 446.91))), 'the seal', soft=3, jolt=jolt(BURST, 1.2))
    home(sc)
    sc.lens((0, 'half'), (CORNER, 'full'), (HANDS, 'half'), (RIDE, 'out'), (HIM, 'half'), (WRIST, 'near'), (OPEN, 'half'), (HOME + 6, 'far'), (HOME + 40, 'out'), (sc.len - 1, None))


def home(sc):
    """202 .. the end, one shot: from the other side, where the hilt is, he behind her; the hand comes across, draws, the blade stands on the wave (208). Then the lens goes back, out over the water and round behind him, into the view of play"""
    soft = 4
    end = sc.len - 9 - soft
    e0, l0, over = (284.45, 202.9, 446.92), (281.4, 202.2, 446.9), (285.0, 202.0, 450.6)
    still = lambda t: [a + b * (min(t, HOME) - OPEN) / (HOME - OPEN) for a, b in zip(e0, (.12, -.06, .10))]        # (it does not quite stand before that)

    def at(t):
        if t >= end:
            return sc.homeward(t)
        (_, *f), (_, *g) = sc.homeward(end)
        d = [b - a for a, b in zip(f, g)]
        n = math.hypot(*d)
        g = [a + 5.5 * b / n for a, b in zip(f, d)]
        v = max(0, t - HOME) / (end - HOME)
        u = v * v * (3 - 2 * v)
        return W(*((1 - u) ** 2 * a + 2 * u * (1 - u) * b + u * u * c for a, b, c in zip(still(t), over, f))), W(*(a + (b - a) * u for a, b in zip(l0, g)))
    sc.shot(OPEN, at, 'her left hand, home', soft=soft, home='hand', jolt=jolt(BLADE, 1.2))


# ---- the vortices ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def spot(v):
    return ' '.join(f'{x:.2f}' for x in v)


def rift(sc, t, at, to, until, kind='p3/vortex'):
    sc.at(t, f'execute positioned {spot(at)} facing {spot(to)} run function rlk:boss/raiden/fx/{kind} {{t:{until - t}}}')


def corner(sc):
    x, y, z = api.J_RD[0]
    own = lambda at, root, t, until: rift(sc, t, (x + at[0], y + at[1], z + at[2]), (x + root[0], y + root[1], z + root[2]), until)          # beside her, turned to the root of the arm that goes in
    own((1.80, 2.05, .25), (.56, 2.38, -.6), 0, 64)
    own((-1.75, 2.05, .25), (-.44, 2.17, -.6), 13, 36)
    own((-.05, 4.35, .05), (-.12, 3.15, -.6), 26, 49)
    for t, kind, at, to in J['arms']:
        if kind[:2] == 'h4':                                   # the palms come out of small ones (.5): the second stands near the lens and must not cover the first
            rift(sc, t, at, to, t + 18, 'e/p3/vortex_own')
            sc.at(t, f'execute as {sc.rd.sel} positioned {spot(at)} facing {spot(to)} run function rlk:boss/raiden/rig3/arm/{kind}')
        else:
            sc.rd.arm(t, kind, tuple(at), tuple(to), 14 if t < CORNER - 12 else 18)


# ---- the wave ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def ahead(t):
    """where a thing on the wave's way is sent in tick t when it glides for three ticks, as the lens does (scene_a.py: ahead)"""
    return 3 * edge(t + 1) - 2 * edge(t)


def wave(sc):
    flat = lambda z: f'{X} 201 {z:.3f}'
    sc.at(LEAVES, 'execute ' + CALL.format(flat(edge(LEAVES))))
    for t in range(LEAVES + 1, 222):
        sc.at(t, f'tp {WAVE} {flat(ahead(t) if RIDE <= t < HIM else edge(t + 1))} 0 0')
    for t, n in ((RIDE - 1, 3), (HIM - 1, 1)):
        sc.at(t, f'data merge entity {WAVE} {{teleport_duration:{n}}}')
    keep = f'scoreboard players set {WAVE} rdm 400'                                          # (by itself it is gone after 90 ticks: tools/raiden_fx/p3.py)
    sc.at(LEAVES + 6, keep)
    for t in range(BURST - 2, 246):                         # the water it throws up on both sides (raiden_fx/p3.py: wake) would stand right before the lens of `home`: none until the lens has left
        sc.at(t, 'scoreboard players set #rdfK tmp 0')
    sc.landing += ['kill @e[type=minecraft:item_display,tag=rlk_rd_wv]', 'execute ' + CALL.format(flat(api.J_WAVE[2] if len(api.J_WAVE) == 3 else api.J_WAVE[0][2])), keep]


# ---- steel, lightning, petals --------------------------------------------------------------------------------------------------------------------------------------------------------------------------
TEARS = (172, 182)                                             # twice a crack goes through the seal; after the second everything holds still
FLICKERS = (161, 163, 164, 167, 168, 170, 173, 175, 176, 179, 180, 183, 184)      # the lightning of the wave goes over into it, more and more


def steel(sc):
    fx, av, hr = sc.fx, sc.av, sc.hr
    for t, level in ((0, 'high'), (8, 'off'), (66, 'low'), (96, 'high'), (116, 'low')):
        sc.rd.volt(t, level)
    for t in (14, 43):
        fx(t, 'c1_clash', av.joint(t, 'guard'))
    fx(54, 'c1_clash', av.joint(54, 'guard'))
    fx(63, 'c1_spark', av.joint(63, 'hand_l'))
    # its light on him before it is there: it throws threads over the water ahead of it
    for t in range(124, MEETS, 2):
        fx(t, 'arcs', (281.0 + .5 * (-1) ** (t // 2), 201.35, edge(t) + 1.0))
    # the petals come before her
    for t in range(COMES - 1, MEETS + 1):
        x, y, z = her_way(t)
        fx(t, 'c2_part' if t % 2 else 'c2_leaves', (x, y + .9, z))
        fx(t, 'h1_petal', (x, y + 1.2, z + .3))
    wrist = lambda t: hr.joint(t, 'hand_l')
    fx(MEETS, 'c1_break', wrist(MEETS))
    for t in (134, 137, 142, 146, 151, 155, 158, 186, 188, 190):
        fx(t, 'wrist', wrist(t))
    for t in FLICKERS:
        fx(t, 'j_feed', wrist(t))
    for t in TEARS:
        fx(t, 'j_tear', wrist(t))
    fx(TEARS[1] + 1, 'j_tear', wrist(TEARS[1]))
    fx(BURST, 'j_burst', wrist(BURST))
    fx(BLADE, 'c1_clash', on_blade(BLADE))
    for t in (218, 229, 243, 261, 276):
        fx(t, 'c1_spark', on_blade(t))


def on_blade(t):
    """where her blade stands on the wave's edge"""
    x, _y, z = her_way(t)
    return (x - .30 - .08 * min(1, (t - BLADE) / 8), 202.6, z - .80)


def water(sc):
    fx, low = sc.fx, lambda p: (p[0], Y, p[2])
    fx(43, 'c1_foot', low(sc.av.joint(43, 'foot_r')))
    fx(60, 'c1_plunge', low(sc.av.joint(60, 'pelvis')))
    for t in (61, 63, 65):
        for side in 'lr':
            fx(t, 'c1_slide', low(sc.av.joint(t, 'foot_' + side)), 180.0)
    fx(70, 'c1_foot', low(sc.av.joint(70, 'foot_r')))
    fx(113, 'c1_foot', (X + EAST, Y, 437.2))
    fx(117, 'step_water', low(sc.av.joint(117, 'foot_l')))
    # she comes down into it; it goes away from her to both sides, and her heels plough
    x, _y, z = her_way(MEETS)
    fx(MEETS, 'c1_plunge', (x, Y, z))
    fx(MEETS, 'c1_crown', (x, Y, z - .2), 90.0)
    for t in (*range(133, 148, 2), 209, 211):
        for side in 'lr':
            fx(t, 'c1_slide', low(sc.hr.joint(t, 'foot_' + side)), 180.0)
    fx(231, 'step_water', low(sc.av.joint(231, 'foot_r')))
    fx(242, 'step_water', low(sc.av.joint(242, 'foot_l')))
    for t in range(RIDE - 1, HIM - 3):                      # drops hang over the water before the wave: they show how fast it is
        sc.at(t, f'particle minecraft:dust{{color:[0.82,0.95,1.0],scale:0.6}} {X - 1} 201.7 {edge(t) + 7:.2f} 3.0 0.3 3 0 12 force @a[tag=player]')


def sounds(sc):
    """steel and air come from where they are, quicker and quicker; the wave has the deepest voice of all, and when she stands in it there is hardly anything: her heart, the lightning on her wrist"""
    for t, name, vol, pitch in (
            (0, 'block.respawn_anchor.deplete', .45, .8), (14, 'block.anvil.land', .35, 1.5), (14, 'item.trident.hit_ground', .8, 1.0), (30, 'entity.player.attack.sweep', .9, .6), (43, 'block.anvil.land', .5, 1.2), (43, 'item.trident.hit_ground', 1, .8),
            (54, 'item.mace.smash_air', 1, .7), (54, 'entity.breeze.wind_burst', .5, .8), (60, 'entity.player.splash.high_speed', .7, .9), (63, 'item.mace.smash_air', .8, .9), (70, 'entity.generic.splash', .6, .8), (76, 'block.pointed_dripstone.drip_water_into_cauldron', .5, .8)):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
    for i, t in enumerate((84, 88, 91, 94, 97)):               # five hands
        sc.snd(t, 'minecraft:item.armor.equip_netherite', .55 + .08 * i, .70 + .06 * i)
        sc.snd(t, 'minecraft:entity.lightning_bolt.impact', .10 + .03 * i, 1.9)
    for t, name, vol, pitch in (
            (111, 'entity.player.attack.sweep', 1, .5), (113, 'entity.lightning_bolt.impact', .9, .6), (113, 'item.trident.riptide_1', 1, .55), (121, 'item.trident.riptide_1', .8, .75), (127, 'block.cherry_leaves.break', 1, .7), (127, 'entity.ender_dragon.flap', .5, 1.3),
            (MEETS, 'item.mace.smash_ground_heavy', 1, .7), (MEETS, 'entity.lightning_bolt.impact', .9, .8), (MEETS, 'entity.player.splash.high_speed', 1, .7), (138, 'entity.player.swim', .6, .6), (145, 'entity.player.swim', .4, .5),
            (152, 'entity.warden.heartbeat', .6, .8), (168, 'entity.warden.heartbeat', .7, .8), (161, 'entity.bee.sting', .25, 1.9), (167, 'entity.bee.sting', .3, 1.8), (TEARS[0], 'item.trident.hit_ground', .5, 1.9), (TEARS[0], 'block.respawn_anchor.deplete', .35, 1.8),
            (176, 'entity.bee.sting', .35, 1.9), (179, 'entity.bee.sting', .35, 2.0), (TEARS[1], 'item.trident.hit_ground', .7, 1.7), (TEARS[1], 'block.respawn_anchor.deplete', .5, 1.6),
            (BURST, 'entity.lightning_bolt.impact', 1, 1.5), (BURST, 'block.amethyst_cluster.break', 1, .6), (BURST, 'item.mace.smash_air', .8, .7), (BURST + 4, 'block.amethyst_block.chime', .6, .6),
            (200, 'item.armor.equip_leather', .6, 1.1), (DRAW, 'item.spear.use', .8, 1.3), (BLADE, 'block.anvil.land', .5, 1.3), (BLADE, 'item.trident.hit_ground', 1, .8), (BLADE, 'entity.lightning_bolt.impact', .5, 1.2), (210, 'entity.player.swim', .5, .6),
            (231, 'entity.player.splash', .3, 1.1), (246, 'item.armor.equip_leather', .4, .9), (229, 'block.grindstone.use', .18, .6), (261, 'block.grindstone.use', .22, .6)):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
