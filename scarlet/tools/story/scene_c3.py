"""Scene c, 1010 .. 1100 (story.md 9): the lightning strikes 라이덴, and out of it grows the armour of the second phase: one strike, one piece.
Her motion: tools/raiden/clips2/p2_armor.mjs (its events are the ticks of the strikes: tools/story/clips/c3.json, tools/mboss_raiden/api2.py). The lightning and the water: tools/op_fx/effects_c3.py."""
import math
from random import Random

from . import api
from .engine import W, mix
from .scene_d import way

S, CUT, N = api.ARMOR_C, api.ARMOR_C + 76, api.LAND_C
(CX, CY, CZ), _ = api.PLANE_C, 0
RING, DRUMS, ARMS, SODE, FORE, FIST, LEFT, RIGHT, BOLT, BLOW = S + 8, S + 17, (S + 24, S + 26, S + 28), S + 33, S + 35, S + 37, S + 43, S + 45, S + 60, S + 71


def build(sc):
    sc.rd.play(S, 'p2_armor')
    shots(sc)
    pillar(sc)
    strikes(sc)
    glaive(sc)
    blow(sc)
    sounds(sc)


# ---- the two shots ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def her(r, u, f):
    """right, up, ahead of her, as a place"""
    return CX - r, CY + u, CZ + f


E1, E2 = her(-.46, 0, 6.4), her(-.58, .52, 5.0)               # the lens at the blow (on the water), and after the cut


def curve(keys):
    """t -> the values of [(tick, value, ...), ...] on one smooth way that never turns back between two keys"""
    T, V = [k[0] for k in keys], [k[1:] for k in keys]
    def slopes(v):
        d = [(b - a) / (T[i + 1] - T[i]) for i, (a, b) in enumerate(zip(v, v[1:]))]
        return [d[0], *(0 if a * b <= 0 else 2 * a * b / (a + b) for a, b in zip(d, d[1:])), d[-1]]
    M = [slopes(v) for v in zip(*V)]
    def at(t):
        t = min(T[-1], max(T[0], t))
        i = min(len(T) - 2, max(j for j in range(len(T)) if T[j] <= t))
        h, u = T[i + 1] - T[i], (t - T[i]) / (T[i + 1] - T[i])
        return [a * (1 - u) ** 2 * (1 + 2 * u) + b * u * u * (3 - 2 * u) + h * u * (1 - u) * (m[i] * (1 - u) - m[i + 1] * u) for a, b, m in zip(V[i], V[i + 1], M)]
    return at


def shots(sc):
    # ---- S to CUT: low before her, from where the lens of scene_c5.py stands at the end. It gives way as the pieces come and looks up: a little for the ring and the thin arms, then so far that the fist falls and the great hands
    #      strike inside the picture. There it rests while the arm goes up. The glaive cuts across before it into the water, the water of the blow comes at the lens
    go = curve([(tick, math.log(far), *rest) for tick, far, *rest in (                                         # tick; how far before her, to her right, up; the point it looks at: right, up
        (S, 2.45, -1.05, .32, -.08, 2.42), (S + 22, 2.75, -.95, .34, .05, 2.60), (S + 34, 3.4, -.80, .40, .15, 2.55), (S + 44, 4.5, -.62, .48, .15, 2.35), (S + 51, 5.0, -.60, .46, .28, 2.65),
        (S + 61, 5.85, -.55, .44, .58, 3.42), (S + 66, 6.05, -.52, .44, .60, 3.42), (BLOW, 6.25, -.48, .45, .48, 2.98), (CUT, 6.4, -.46, .45, .42, 2.8))])
    def back(t):
        far, r, u, a, b = go(t)
        return W(*her(r, u, math.exp(far))), W(*her(a, b, 0))
    sc.shot(S, back, 'the armour', jolt=((S, 0, 0), (S + 1, .05, -1.4), (S + 3, -.03, .8), (S + 6, 0, 0), (BLOW, 0, 0), (BLOW + 1, .06, 1.2), (BLOW + 3, 0, 0)))
    # ---- CUT to the end: on the other side of the water: nearer, right over the water, before the finished armour. The water falls, and there it hangs, whole and at rest: her face over the blade, the great hands on both sides,
    #      the vortex behind her feet. The lens goes on towards her, slowly. (From behind the two she is no taller in the picture than they are: the view is too wide for that. They come in the next shot, scene_c4.py)
    sc.shot(CUT, way(CUT, N, E2, her(.14, 2.72, 0), her(-.46, .33, 4.3), her(.14, 2.96, 0)), 'the armour stands')
    sc.lens((S, 'full'))


# ---- the lightning ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def to(p, q):
    """(yaw, pitch) of the way from p to q"""
    x, y, z = (b - a for a, b in zip(p, q))
    return math.degrees(math.atan2(-x, z)), -math.degrees(math.atan2(y, math.hypot(x, z)))


def along(sc, t, name, p, q, lens=(0, 0, 1), off=.3):
    """an effect that lies along the way from p to q, drawn a little towards the lens (it has a thickness to hide it)"""
    yaw, pitch = to(p, q)
    sc.fx(t, name, tuple(a + off * b for a, b in zip(p, lens)), yaw, pitch)


def pillar(sc):
    """S: through the raised spear, down her and out over the water"""
    sc.cover(S, 'white', 0, 2, 1)
    sc.fx(S - 1, 'c3_pillar', (CX, CY, CZ))
    sc.fx(S, 'c3_star', (CX, CY, CZ))
    sc.fx(S, 'c3_burst', (CX, CY, CZ), 0)


def strikes(sc):
    """one strike, one piece; then it runs over what has come"""
    at = lambda t, what: sc.rd.joint(t, what)
    halo = lambda t: sc.fx(t, 'c3_halo', tuple(a + b for a, b in zip(at(t + 1, 'halo'), (0, 0, .16))), 0)
    for e, what in ((RING, 'crest'), (DRUMS, 'top'), *zip(ARMS, ('stick1', 'stick2', 'palm3')), (SODE, 'sode'), (FORE, 'elbow'), (FIST, 'fist'), (LEFT, 'palm_l'), (RIGHT, 'palm_r')):
        sc.fx(e - 2, 'c3_near' if e in (LEFT, RIGHT) else 'c3_strike', at(e, what))                            # (the great hands lie right before the lens)
    for t in (RING - 1, RING + 2, RING + 4, DRUMS - 1, DRUMS + 2):
        halo(t)
    for e, what in zip(ARMS, ('stick1', 'stick2', 'palm3')):
        for t in (e - 1, e + 2):
            along(sc, t, 'c3_limb', mix(at(t + 1, 'halo'), at(t + 1, what), .22), at(t + 1, what), off=.2)
    for t in (SODE - 1, SODE + 2, FORE + 2, FIST + 1):
        along(sc, t, 'c3_bone', at(t + 1, 'shoulder'), at(t + 1, 'elbow'), off=.55)
    for t in (FORE - 1, FIST - 1, FIST + 2):
        along(sc, t, 'c3_bone', at(t + 1, 'elbow'), at(t + 1, 'fist'), off=.45)
    for e, what in ((LEFT, 'palm_l'), (RIGHT, 'palm_r')):
        x, _y, z = at(e, what)
        sc.fx(e - 1, 'c3_foot', (x, CY, z))
        sc.fx(e, 'c3_slap', (x, CY, z))
    rnd = Random(500)
    for t, r in ((S + 3, 9), (S + 11, 14), (S + 15, 8), (S + 21, 12), (S + 30, 10), (S + 39, 13), (S + 42, 9)):       # far behind her
        a = math.radians(180 + rnd.uniform(-34, 34))
        sc.fx(t, 'c2_bolt', (CX - r * math.sin(a), CY, CZ + r * math.cos(a)))


def glaive(sc):
    """S + 50 .. S + 66: the fist goes up, the sky answers, and the last bolt comes down into it and is the glaive"""
    at = lambda t, what: sc.rd.joint(t, what)
    sc.fx(S + 50, 'arcs', at(S + 51, 'fist'))
    for t in (S + 53, S + 56, S + 58):
        sc.fx(t, 'c2_call', at(t + 1, 'fist'))
    sc.fx(BOLT - 1, 'c3_great', at(BOLT, 'fist'))
    sc.fx(BOLT, 'c3_star', (CX, CY, CZ))
    for t in (BOLT + 2, BOLT + 4):
        a, b = at(t + 1, 'butt'), at(t + 1, 'tip')
        along(sc, t, 'c3_shaft', a, b, (-1, 0, .3), .15)
        along(sc, t, 'c3_shaft', mix(a, b, .5), b, (-1, 0, .3), .15)
    for t, r, f in ((S + 51, -9, -5), (S + 58, 5, -13), (S + 65, -7, -11), (S + 79, 9, -12), (S + 85, -8, -13)):              # far away, behind her
        sc.fx(t, 'c2_bolt', her(r, 0, f))


# ---- the blow -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def blow(sc):
    """S + 71: the blade goes through the water before her (seen at S + 72); the water stands up there and bursts away on all sides, over the lens too: at S + 75 the picture is full of it, and under it is the cut"""
    a, b = (sc.rd.joint(BLOW + 1, what) for what in ('fist', 'tip'))
    x, _y, z = mix(a, b, (a[1] - CY) / (a[1] - b[1]))                                                          # where the blade goes through the surface
    sc.fx(BLOW + 1, 'c3_press', (x, CY, z), to((x, 0, z), E1)[0])                                              # (its gap to the lens: a piece of the wall right before it reads as handwriting)
    sc.fx(BLOW + 2, 'c3_wash', mix(E1, her(.42, 0, 0), .30), to(her(.42, 0, 0), E1)[0])
    # ---- on the other side of it the water comes down before the lens; the wall runs on behind her; the blade comes up out of the water and runs dry
    sc.fx(CUT, 'c3_fall', mix((E2[0], CY, E2[2]), her(.14, 0, 0), .24), to(her(.14, 0, 0), E2)[0])
    sc.fx(CUT, 'c3_run', (x, CY, z), to((x, 0, z), E2)[0])
    for t, r, f in ((S + 78, 1.9, 2.3), (S + 81, -2.1, 1.7)):
        sc.fx(t, 'c3_rain', her(r, 0, f))
    at = lambda t, what: sc.rd.joint(t, what)
    for t, k in ((S + 78, .9), (S + 80, .74), (S + 82, .95), (S + 85, .82), (S + 88, .9)):
        sc.fx(t, 'c2_drip', tuple(p - q for p, q in zip(mix(at(t + 1, 'fist'), at(t + 1, 'tip'), k), (0, .12, 0))))
    for t in (S + 81, S + 86):                                                                                       # the last of the lightning: it runs once more over the ring and the blade
        sc.fx(t, 'c3_halo', tuple(p + q for p, q in zip(at(t + 1, 'halo'), (0, 0, .16))), 0)
    along(sc, S + 84, 'c3_shaft', mix(at(S + 85, 'butt'), at(S + 85, 'tip'), .45), at(S + 85, 'tip'), (0, .2, 1), .2)
    along(sc, S + 83, 'c3_limb', mix(at(S + 84, 'halo'), at(S + 84, 'stick2'), .22), at(S + 84, 'stick2'), off=.2)


# ---- what is heard ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
def sounds(sc):
    """every strike: the crack of the bolt, and with it the metal that it leaves behind, ever heavier; before the blow, from one tick to the next, nothing; the blow, the wind of it, water; then it hangs and settles"""
    thunder, bolt, crack, spark, rise = 'entity.lightning_bolt.thunder', 'entity.lightning_bolt.impact', 'item.trident.thunder', 'entity.bee.sting', 'entity.warden.sonic_charge'
    anvil, bell, hum, chain, plate, core, drum = 'block.anvil.land', 'block.bell.use', 'block.bell.resonate', 'block.chain.place', 'item.armor.equip_netherite', 'block.heavy_core.place', 'block.note_block.basedrum'
    splash, spray, drop, ground = 'entity.generic.splash', 'entity.player.splash.high_speed', 'block.lily_pad.place', 'item.mace.smash_ground'
    heard = [
        # the pillar; the spear breaks in it
        (S - 1, bolt, 1, .8), (S - 1, thunder, 1, 1.1), (S - 1, crack, .8, .9), (S, splash, .6, .6), (S + 1, spray, .5, .7), (S + 2, 'block.amethyst_cluster.break', .5, .6), (S + 5, spark, .2, 2),
        # the ring, struck like a bell; the drums
        (RING - 1, bolt, .7, 1.2), (RING, anvil, .35, .6), (RING, bell, .6, .5), (RING + 1, hum, .4, .5), (RING + 3, chain, .35, .6), (S + 12, thunder, .3, .6),
        (DRUMS - 1, bolt, .6, 1.4), *((DRUMS + d, drum, v, p) for d, v, p in ((0, 1, .5), (1, .8, .6), (3, .5, .55), (4, .35, .7), (7, .2, .6))), (DRUMS + 1, chain, .3, .8),
        # three arms, three quick ones; the giant one, three heavy ones, and its weight
        *((e - 1, bolt, .45, p) for e, p in zip(ARMS, (1.5, 1.65, 1.8))), *((e, plate, .5, p) for e, p in zip(ARMS, (.9, 1.05, 1.2))),
        (SODE - 1, bolt, .6, 1.3), (SODE, anvil, .25, .8), (FORE - 1, bolt, .6, 1.15), (FORE, anvil, .25, .7), (FIST - 1, bolt, .8, 1), (FIST - 1, crack, .5, 1), (FIST, core, .9, .5), (FIST + 1, plate, .7, .6), (FIST + 3, chain, .4, .5),
        # the great hands strike the water
        (LEFT - 1, bolt, .5, 1.3), (LEFT + 1, ground, .6, .6), (LEFT + 1, splash, .6, .7), (RIGHT - 1, bolt, .5, 1.2), (RIGHT + 1, ground, .6, .55), (RIGHT + 1, splash, .7, .65), (RIGHT + 2, thunder, .5, .7),
        # the arm goes up, the sky answers; the last bolt, and in it steel
        (BOLT - 17, rise, .35, 2), (S + 50, plate, .45, .6), (S + 52, chain, .25, .5), (S + 53, spark, .2, 2), (S + 56, bolt, .3, 1.7), (S + 58, spark, .2, 2),
        (BOLT - 1, bolt, 1, 1), (BOLT - 1, thunder, 1, 1.25), (BOLT - 1, crack, .7, 1.1), (BOLT + 1, 'item.trident.return', .9, .5), (BOLT + 1, bell, .4, 1.2), (BOLT + 4, plate, .5, .5),
        # nothing; the blow
        (BLOW - 4, 'item.mace.smash_air', .8, .6), (BLOW - 3, 'entity.player.attack.sweep', 1, .5), (BLOW - 2, 'entity.ender_dragon.flap', .7, .6),
        (BLOW, 'item.mace.smash_ground_heavy', 1, .6), (BLOW, 'item.trident.hit_ground', 1, .6), (BLOW, thunder, .7, .8), (BLOW + 1, 'item.trident.riptide_3', .55, .6), (BLOW + 1, splash, .9, .6), *((t, spray, v, p) for t, v, p in ((BLOW + 1, .55, .6), (BLOW + 3, .5, .7), (CUT, .35, .8), (CUT + 3, .25, .9))),        # (the water swells slowly: louder than this it is heard over the blow, in the still picture after it)
        # after it: wind and falling drops; the disc runs out, the drums swing, chains
        (CUT, 'entity.breeze.wind_burst', .6, .6), *((t, drop, v, p) for t, v, p in ((S + 79, .3, 1.4), (S + 81, .35, 1.1), (S + 82, .2, 1.8), (S + 84, .25, 1.4), (S + 87, .2, 1.1))), (S + 78, 'block.grindstone.use', .12, .5), (S + 80, drum, .3, .5), (S + 82, chain, .25, .7), (S + 85, drum, .18, .5),
        *((t, spark, .15, 2) for t in (S + 81, S + 84, S + 86)), (S + 85, thunder, .3, .5)]
    sc.at(BLOW - 5, 'stopsound @a[tag=player] hostile')       # (this ends the wind of the storm too, scene_c5.py)
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
