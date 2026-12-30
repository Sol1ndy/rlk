"""Scene e, the entrance into 라이덴's space (story.md 10): the two come in out of the south; far off, before the vortex, she stands with her back to them. Every picture is nearer to her than the one before: her back, her hand,
her face first in the water (「당연히 에이가 …」), then above it; she turns round to them; at 「법칙」 the spear strikes the water and lightning runs over it, past the feet of the two; at 「영원」 her eyes open and the point of the spear comes round to the lens.
Then 홍련 nods to the player and goes away in petals, he draws, and the lens goes home into the view of play: the first phase.

Her body is the boss herself (engine.py, Shogun): she stays, and op_e2 is the guard in which her fight begins. It stands at yaw 0 from the first tick on: her clip turns her away and round again. A skip lands at LAST.
"""
from mboss_scarlet import cam as C

from . import api
from .engine import ST, W, mix, turn
from .scene_d import way

BACK, NAME, WATER, FACE_IT, STRIKE, THEY, EYES, LAST = 78, 206, 280, 488, 644, 679, 736, api.SCENES['e'][1]      # the cuts
(X, Y, Z), HR = api.PLANE_C, ((282.4, 201.0, 463.9), 180.0)
HIT, RING, OPEN = 663, 689, 791                               # the butt of the spear strikes the water; the lightning is at the feet of the two (the clips op_e: RING); her eyes are open
BYE = ((282.85, 201.0, 462.95), 146.0)                        # there 홍련 stands in the last picture: a step before the player and half turned to him, so that her face can be read (nobody sees her go there)
GONE = LAST + 16                                              # she is petals
RISE, UP = 380, 464                                           # the lens rises from the one in the water to the one above
PETALS = ((574, (279.2, 201.0, 440.2)),)                      # one petal comes down beside her when she has turned (none beside the one in the water: the mirror draws a ring on the water as a hoop): (tick, where)
SPARKS = (815, 818, 823, 829, 838, 849, 862)                  # on her blade


def come(t):
    """how far 홍련 still has to go at tick t (minus: behind her place): the same in tools/scarlet_op_e.mjs"""
    v, slow, stop = .095, 32, 50
    return 0.0 if t >= stop else -v * (stop - t) ** 2 / (2 * (stop - slow)) if t >= slow else -v * (stop - slow) / 2 - v * (slow - t)


def build(sc):
    figures(sc)
    pictures(sc)
    home(sc)
    water(sc)
    lightning(sc)
    petals(sc)
    sounds(sc)


# ---- who stands where, what they say, her eyes ---------------------------------------------------------------------------------------------------------------------------------------
def figures(sc):
    (x, y, z), yaw = HR
    sc.av.show(0, api.E_AV, 'op_e')
    sc.hr.show(0, HR, 'op_e')
    sc.hr.move(0, 50, lambda t: (x, y, z - come(t)), yaw)
    sc.rd.show(0, (api.PLANE_C, 0.0), 'op_e')
    for t, line in ((30, 151), (92, 152), (292, 153), (495, 154), (655, 155), (755, 156)):                 # (the second page of 152 begins at 206, that of 153 at 389; 「법칙」 is written at 661, 「영원」 at 788)
        sc.line(t, line)
    for t, f in ((1, 'closed'), (OPEN - 2, 'half'), (OPEN, 'open')):
        sc.at(t, *sc.rd._on('function rlk:boss/raiden/rig/face/' + f))
    sc.landing += sc.rd._on('function rlk:boss/raiden/rig/face/open')                                      # skipped while they were shut
    sc.av.play(LAST, 'op_e2')
    sc.hr.put(LAST, BYE)
    sc.hr.play(LAST, 'op_e2')
    sc.rd.play(LAST, 'op_e2')
    look = 'function rlk:boss/scarlet/rig/look/form/'
    for t, form in ((GONE - 1, 'fade1'), (GONE, 'fade2'), (GONE + 1, 'fade3'), (GONE + 2, 'gone')):
        sc.at(t, *sc.hr._on(look + form))
    for t in (GONE - 1, GONE, GONE + 1, GONE + 2, GONE + 4):
        sc.fx(t, 'c2_part', *BYE)
    sc.fx(GONE + 1, 'c2_leaves', *BYE)
    sc.hr.gone(GONE + 4)


# ---- the pictures ---------------------------------------------------------------------------------------------------------------------------------------------------------------------
def pictures(sc):
    sc.cover(0, 'black', 0, 14, 12)
    sc.post(0, None, 'op_air', 'air')
    # from behind the two, low: between them, far off, before the vortex, somebody stands
    sc.shot(0, way(0, BACK, (281.5, 201.62, 470.6), (281.2, 203.3, 440.5), (281.45, 201.8, 467.9), (281.0, 203.0, 440.5)), 'far off')
    # her back: the lens comes round until the vortex stands behind her head
    sc.shot(BACK, way(BACK, NAME, (X - 2.3, Y + .5, Z + 6.4), (X - .2, Y + 1.7, Z), (X - .25, Y + .8, Z + 2.35), (X + .1, Y + 1.5, Z)), 'her back')
    # the second page: her hand on the spear, still from behind; it rises along the shaft
    sc.shot(NAME, way(NAME, WATER, (X + 1.2, Y + .95, Z + 1.3), (X + .42, Y + 1.1, Z), (X + 1.0, Y + 1.72, Z + 1.15), (X + .22, Y + 1.5, Z)), 'the hand')
    # the one in the water, upside down, her eyes shut; with the second page (RISE) the lens rises along the one above. The effect reads how the lens stands from the depth of the water and has to know its height: tools/post_fx/story_e.py
    # says the same heights, distance and ticks (H0, H1, DIST, T0 and T1 = RISE and UP, counted from WATER)
    sc.post(WATER, FACE_IT, 'e_mirror', 'roll')
    sc.shot(WATER, [(WATER, W(X - 1.5, Y + 1.05, Z - 3.93), W(X, Y + .05, Z)), (RISE, W(X - 2.85, Y + 1.05, Z - 3.1), W(X, Y + .40, Z)), (UP, W(X - 1.6, Y + 1.62, Z - 1.35), W(X, Y + 1.40, Z - .1)),
                    (FACE_IT, W(X - 1.25, Y + 1.62, Z - 1.1), W(X, Y + 1.40, Z - .1))], 'the water')
    # she turns round to them, and to the lens, which goes round with her face
    sc.shot(FACE_IT, way(FACE_IT, STRIKE, (X - 1.45, Y + 1.5, Z + 1.55), (X + .05, Y + 1.42, Z), (X - .45, Y + 1.55, Z + 1.95), (X + .08, Y + 1.42, Z)), 'she turns')
    # from low before her feet: the butt goes up and strikes, the lightning runs under the lens; then the two, when it comes to them
    sc.shot(STRIKE, way(STRIKE, THEY, (X - .16, Y + .34, Z + 1.85), (X - .3, Y + .78, Z), (X - .2, Y + .32, Z + 1.7), (X - .33, Y + .76, Z)), 'the strike')
    sc.shot(THEY, way(THEY, EYES, (281.2, 201.95, 461.0), (281.45, 202.05, 463.6), (281.3, 201.95, 461.2), (281.45, 202.1, 463.6)), 'they')
    # her face; when the spear comes round, the lens goes back before the blade, which stays at the left of the picture with its point at the lens
    sc.shot(EYES, [(EYES, W(X + .62, Y + 1.58, Z + 1.42), W(X - .02, Y + 1.44, Z)), (796, W(X + .40, Y + 1.56, Z + 1.02), W(X + .01, Y + 1.47, Z)), (804, W(X + .40, Y + 1.56, Z + 1.0), W(X + .01, Y + 1.47, Z)), (818, W(X + .50, Y + 1.52, Z + 2.55), W(X - .06, Y + 1.36, Z + .1)),
                   (LAST, W(X + .46, Y + 1.52, Z + 2.48), W(X - .06, Y + 1.38, Z + .1))], 'her eyes')
    sc.lens((0, 'far'), (BACK, 'full'), (NAME, 'half'), (WATER, 'half'), (FACE_IT, 'half'), (STRIKE, 'full'), (THEY, 'half'), (EYES, 'near'))


# ---- behind the player, 라이덴 far off at the left: 홍련 at his right nods to him and goes; he draws; the lens goes home -----------------------------------------------------------------
def home(sc):
    soft = 6                                                  # (as in scene d)
    end = sc.len - 9 - soft
    eye0, look0 = ST(-.85, 1.72, -2.0), ST(1.0, 1.6, .7)

    def at(t):
        if t >= end:
            return sc.homeward(t)
        (_, *eye1), (_, *look1) = sc.homeward(end)
        frames = sc.frames(t)
        p, q = C.to_world(eye0, frames), C.to_world(look0, frames)
        u = C.smooth(max(0, t - LAST) / (end - LAST)) ** 1.4
        a, b = C.yaw_pitch(p, q), C.yaw_pitch(eye1, look1)
        eye = [i + (j - i) * u for i, j in zip(p, eye1)]
        return W(*eye), W(*(i + 4 * j for i, j in zip(eye, C.forward(turn(a[0], b[0], u), a[1] + (b[1] - a[1]) * u))))
    sc.shot(LAST, at, 'home', soft=soft, home='hand')
    sc.lens((LAST, 'half'), (LAST + 22, 'out'), (sc.len - 1, None))


# ---- the water answers: every foot that comes down, the petals ----------------------------------------------------------------------------------------------------------------------
def water(sc):
    for who, feet in ((sc.av, ((4, 'l'), (12, 'r'), (20, 'l'), (28, 'r'), (37, 'l'), (46, 'r'), (696, 'r'), (911, 'r'), (921, 'l'))), (sc.hr, ((8, 'l'), (16, 'r'), (24, 'l'), (32, 'r'), (41, 'l'), (50, 'r'))),
                      (sc.rd, ((548, 'l'), (570, 'r'), (589, 'l'), (604, 'r'), (813, 'r'), (822, 'l')))):
        for t, foot in feet:
            x, _y, z = who.joint(t, 'foot_' + foot)
            sc.fx(t, 'step_water', (x, Y, z))
            sc.snd(t, 'minecraft:entity.player.swim', .12, 1.3 + t % 3 * .1, at=(x, Y, z))


# ---- 「법칙」: the butt of the spear strikes the water ---------------------------------------------------------------------------------------------------------------------------------
def lightning(sc):
    x, _y, z = sc.rd.joint(HIT, 'butt')
    sc.fx(HIT, 'e_ring', (x, Y, z), 25)
    sc.fx(HIT, 'ripple', (x, Y, z))
    sc.fx(RING - 6, 'e_pass', (281.4, Y, 459.0), 0)
    for t in (RING + 1, RING + 5, RING + 8, RING + 9, RING + 18):                        # what binds 홍련's left wrist answers it
        sc.fx(t, 'wrist', sc.hr.joint(t, 'hand_l'))
    for i, t in enumerate(SPARKS):                                                       # on her blade, once her eyes are open and the spear comes down
        sc.fx(t, 'arcs', mix(sc.rd.joint(t, 'butt'), sc.rd.joint(t, 'tip'), (.74, .82, .70, .78, .72, .80, .74)[i]))


def petals(sc):
    sc.fx(2, 'e_drift', (281.6, Y, 463.5), -90)
    for t, at in PETALS:
        sc.fx(t, 'e_petal', at)
        sc.fx(t + 40, 'ripple', at)
        sc.snd(t + 40, 'minecraft:block.pointed_dripstone.drip_water', .35, 1.3, at=at)


# ---- what is heard: the hum of her space, cloth, the spear on the water; at 「법칙」 a bolt that is not loud and goes away over the water; a bell that nobody struck swells until her eyes open ----------------------
def sounds(sc):
    cloth, chain, wet, heart, hum = 'item.armor.equip_leather', 'item.armor.equip_chain', 'entity.player.swim', 'entity.warden.heartbeat', 'block.beacon.ambient'
    thunder, bolt, spark, wood = 'entity.lightning_bolt.thunder', 'entity.lightning_bolt.impact', 'entity.bee.sting', 'item.spear_wood.hit'
    heard = [(t, hum, .6, .5) for t in range(0, LAST, 140)]
    heard += [(192, cloth, .12, .7), (286, cloth, .12, .7), (394, cloth, .12, .75)]                                                                     # her chin, her head
    heard += [(508, cloth, .15, .8), (532, cloth, .25, .7), (552, cloth, .3, .75), (573, cloth, .25, .7), (592, cloth, .3, .75)]                          # she turns round
    heard += [(541, chain, .12, .7), (541, wet, .12, .9), (609, wood, .2, .6), (609, wet, .15, .8)]                                                      # the spear leaves the water and stands again
    heard += [(649, cloth, .2, .7), (HIT, wood, .5, .5), (HIT, wet, .3, .6), (HIT, bolt, .32, 1.6), (HIT + 2, thunder, .16, .55)] + [(HIT + d, spark, .14, 2) for d in (1, 3, 6, 9)]
    heard += [(RING - 3, bolt, .2, 1.9)] + [(RING + d, spark, .16, 2) for d in (-3, -1, 1, 4, 8, 18)] + [(RING + 3, cloth, .25, 1.0), (RING + 16, chain, .15, .9)]
    heard += [(716, 'block.bell.resonate', .3, .5), (757, heart, .3, .7), (OPEN - 12, heart, .35, .7), (OPEN, thunder, .16, .5), (OPEN + 14, heart, .35, .7)]
    heard += [(801, cloth, .3, .75), (805, chain, .15, .7), (808, 'item.spear.attack', .35, .6), (814, wood, .25, .7), (815, cloth, .3, .7)] + [(t, spark, .18, 2) for t in SPARKS]      # the point comes round
    heard += [(LAST + 4, cloth, .15, 1.1), (LAST + 21, chain, .35, 1.1), (LAST + 30, 'entity.player.attack.sweep', .3, .75), (LAST + 42, cloth, .3, .9)]                            # 홍련 nods; he draws
    for t, name, vol, pitch in heard:
        sc.snd(t, 'minecraft:' + name, vol, pitch)
