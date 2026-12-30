"""Scene c, 1100 .. 1180: out of the change into the second phase. A skip lands at its first tick: the blow of the armoured 라이덴 has just struck the water; its wind and spray hit the two. 「낭자, 조심하게!」, 홍련 is petals, and the picture goes over into play.
The figures' own motion: tools/player_motion/cine/op_c4.mjs, tools/scarlet_op_c4.mjs; 라이덴 in the armour stands in the first seconds of her quiet stance (tools/raiden/clips2/p2_idle.mjs)."""
from mboss_scarlet import cam as C

from . import api
from .engine import ST, W, turn
from .scene_c2 import sealed, steps

LAND, HOME, GONE, SAYS = (api.LAND_C + t for t in (0, 36, 44, 4))
SIDE = 14                       # degrees: the player's figure, and with it the view of play, ends turned this far to the left of 라이덴: straight at her the figure's own back would hide her


def build(sc):
    for who, clip in ((sc.av, 'op_c4'), (sc.hr, 'op_c4'), (sc.rd, 'p2_idle')):
        who.play(LAND, clip)
    sc.line(SAYS, 168)
    # ---- LAND to HOME: the two from the front, low, from the player's side: so her face is seen when she turns her head to him. The lens comes slowly nearer to her
    sc.shot(LAND, [(LAND, ST(.30, .74, 2.50), ST(.98, 1.10, 0)), (HOME, ST(.04, 1.08, 1.86), ST(1.04, 1.27, 0))], 'the two')
    wind(sc)
    sealed(sc, (LAND, GONE - 2))
    sc.av.put(HOME, (api.C_AV[0], api.C_AV[1] - SIDE))
    home(sc)
    steps(sc, ((sc.av, ((LAND + 53, 'r'), (LAND + 64, 'l'))),))
    sounds(sc)


def wind(sc):
    """what is left of the blow: it comes from behind the lens, throws foam and drops at them and is gone by LAND + 20"""
    (x, y, z), _yaw = api.C_AV
    for t, dx in ((LAND, .6), (LAND + 5, 1.6), (LAND + 11, -.2)):
        sc.fx(t, 'c2_front', (x + dx, y, z - 3.6), 0)
    for i, t in enumerate((LAND, LAND + 1, LAND + 2, LAND + 4, LAND + 6, LAND + 8, LAND + 11)):
        sc.fx(t, 'c2_spray', (x + .9 + (.35, -.4, .1, -.15)[i % 4], y + (1.0, 1.35, .8)[i % 3], z - 1.2))
    for t, who, foot in ((LAND + 1, 'av', 'l'), (LAND + 2, 'hr', 'l'), (LAND + 4, 'av', 'r'), (LAND + 6, 'av', 'l'), (LAND + 8, 'hr', 'l'), (LAND + 12, 'av', 'l'), (LAND + 15, 'hr', 'l')):
        fx, _, fz = getattr(sc, who).joint(t, 'foot_' + foot)
        sc.fx(t, 'c2_shin', (fx, y, fz - .1))


def home(sc):
    """LAND + 36 .. the end: behind the player, 홍련 at the right goes in petals, and the lens flows into the view of play"""
    soft = 6
    end = sc.len - 9 - soft
    (x, y, z), _yaw = api.C_AV
    eye0, look0 = W(x + .92, y + 1.0, z + 2.5), W(x + .95, y + 2.6, z - 3.0)

    def at(t):
        if t >= end:
            return sc.homeward(t)
        (_, *eye1), (_, *look1) = sc.homeward(end)
        frames = sc.frames(t)
        p, q = C.to_world(eye0, frames), C.to_world(look0, frames)
        u = C.smooth(max(0, t - HOME) / (end - HOME)) ** 1.4
        a, b = C.yaw_pitch(p, q), C.yaw_pitch(eye1, look1)
        eye = [i + (j - i) * u for i, j in zip(p, eye1)]
        return W(*eye), W(*(i + 4 * j for i, j in zip(eye, C.forward(turn(a[0], b[0], u), a[1] + (b[1] - a[1]) * u))))
    sc.shot(HOME, at, 'home', soft=soft, home='hand')
    sc.lens((LAND, 'half'), (HOME, 'far'), (LAND + 54, 'out'), (sc.len - 1, None))
    look = 'function rlk:boss/scarlet/rig/look/form/'
    for t, form in ((GONE, 'fade2'), (GONE + 1, 'fade3'), (GONE + 2, 'gone')):
        sc.at(t, *sc.hr._on(look + form))
    x, _y, z = sc.hr.joint(GONE, 'chest')
    for t, name in ((GONE - 1, 'c2_part'), (GONE, 'c2_leaves'), (GONE, 'c2_part'), (GONE + 1, 'c2_part'), (GONE + 2, 'c2_part'), (GONE + 4, 'c2_part')):
        sc.fx(t, name, (x, api.C_HR[0][1], z), api.C_HR[1])
    sc.hr.gone(GONE + 4)


def sounds(sc):
    """the end of the blow: wind and water that go past; cloth, steel; then the low hum of the armour, a heart, petals"""
    cloth, chain, heart, spray = 'item.armor.equip_leather', 'item.armor.equip_chain', 'entity.warden.heartbeat', 'entity.player.splash.high_speed'
    heard = [(LAND, 'block.beacon.ambient', .5, .5), (LAND, 'entity.breeze.wind_burst', .5, .6), *((t, spray, v, p) for t, v, p in ((LAND, .5, .8), (LAND + 4, .35, 1), (LAND + 9, .3, .9), (LAND + 14, .2, 1.1))), (SAYS + 1, cloth, .3, 1.1), (LAND + 18, chain, .22, 1.1), (LAND + 26, 'entity.player.attack.sweep', .12, .8),
             (LAND + 23, heart, .35, .7), (LAND + 30, 'entity.lightning_bolt.thunder', .25, .5), (HOME, 'block.respawn_anchor.ambient', .3, .6), (GONE, 'block.cherry_leaves.fall', .8, .9), (LAND + 51, heart, .3, .7), (LAND + 65, cloth, .15, 1), (LAND + 67, chain, .15, 1)]
    sc.at(LAND + 1, 'stopsound @a[tag=player] hostile minecraft:item.elytra.flying')         # (the wind of the storm, scene_c5.py: a sound of 11 s)
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
