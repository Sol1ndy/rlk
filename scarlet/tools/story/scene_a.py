"""Scene a, 일심정토 (story.md 4): the player wakes with both hands on the water; a voice; the Shogun.

A1 and A2 are two different poses of the player's figure (tools/player_motion/cine/op_a.mjs: the clip changes two ticks before the picture does). In A1 the lens stands about where
the eyes would be, a little above and behind them: from the eyes themselves the hands lie below the picture. Head, trunk, sword and hair are not drawn as long as that lasts.
"""
import json
import math

import build_dialogue as talk
from op_fx.mesh import SCALE

from . import api
from .engine import RD, SHADE, ST, W, keyed

EYES, FRONT, SHOGUN, FACE, REST = 22, 150, 330, 400, 470      # the cuts
SPARKS = (427, 430, 435, 441)                                 # on the spear
NOT_SEEN = ('head', 'body', 'weapon', 'hair1', 'hair2', 'hair3')          # parts of the figure, in A1


def ease(t, a, b):
    """0 .. 1 from tick a to tick b, soft at both ends"""
    u = min(1.0, max(0.0, (t - a) / (b - a)))
    return u * u * u * (u * (6 * u - 15) + 10)


def mix(a, b, u):
    return [x + (y - x) * u for x, y in zip(a, b)]


def toward(eye, turn, up, far=4.0):
    """the point that lies `far` from the eye (r, u, f), turned `turn` degrees to the right of straight ahead and `up` degrees upward"""
    y, p = math.radians(turn), math.radians(up)
    return [eye[0] + far * math.sin(y) * math.cos(p), eye[1] + far * math.sin(p), eye[2] + far * math.cos(y) * math.cos(p)]


def water(r, f, place=api.A_AV):
    """a point on the water, r to the right and f ahead of a figure at that place, who looks south; the rings lie a finger above the floor"""
    x, y, z = place[0]
    return x - r, y + .04, z + f


def build(sc):
    sounds(sc)
    storm(sc)
    waking(sc)
    reveal(sc)
    the_shogun(sc)
    strike(sc)
    two(sc)
    wave(sc)
    rescue(sc)
    alone(sc)


# ---- A1: out of the player's eyes ----------------------------------------------------------------------------------------------------------------------------------------------------
def own_eyes(t):
    rise, pain = ease(t, 64, 124), ease(t, 38, 45) * (1 - ease(t, 47, 66))
    breath = math.sin((t - 6) / 40 * math.pi)                  # (the figure's own: 80 ticks)
    eye = mix((.0, .80, .60), (.0, 1.15, .44), rise)
    eye[1] += -.035 * pain + .006 * breath
    return ST(*eye), ST(*toward(eye, -9 * ease(t, 118, 164), -40 + 45 * rise - 4 * pain + .5 * breath))


def waking(sc):
    sc.cover(0, 'black', 0, 60, 1)                             # the client counts these ticks itself, and runs on while the server is busy with the figures:
    sc.cover(26, 'black', 0, 1, 1)                             # so the scene ends the black, under the closed lids
    sc.post(0, None, 'op_air', 'air')
    sc.post(20, 140, 'op_lids', 'roll')
    sc.post(33, 43, 'op_static')                               # in the first narrow look: from 44 to 64 the lids are down
    sc.post(100, 110, 'op_static')
    sc.av.show(0, api.A_AV, 'op_a')
    part = 'execute as @e[type=minecraft:item_display,tag=rlk_cine_%s] run data merge entity @s {view_range:%s}'
    sc.at(0, *[part % (p, '0f') for p in NOT_SEEN])
    sc.at(FRONT, *[part % (p, '2f') for p in NOT_SEEN])
    # under the black the lens looks north for a moment, just as the second picture will: a client gets ready what lies in a direction when it first looks there, and at the cut a piece of the old ground hung in the sky for three pictures
    sc.shot(0, lambda _t: beside(FRONT), 'not seen')
    sc.shot(EYES, own_eyes, 'the hands', soft=2)
    sc.line(40, 101)
    sc.fx(60, 'ripple', water(-.27, 1.20))                     # the left hand presses the body up
    sc.fx(80, 'ripple', water(.05, 1.75))                      # a drop, from the hair or the chin


# ---- A2: the face, and what stands behind it ------------------------------------------------------------------------------------------------------------------------------------
def beside(t):
    go, near = ease(t, 206, 340), ease(t, 132, 216)
    eye = (1.10 * go, 1.13 + .06 * near + .01 * go, 1.22 - .24 * near + .38 * go)
    return ST(*eye), ST(*toward(eye, 180 + 19 * go, 0))


def reveal(sc):
    sc.rd.show(3, api.A_RD, 'op_a')
    sc.shot(FRONT, beside, 'the face', soft=2)
    sc.lens((0, None), (FRONT, 'near'), (266, 'half'), (270, 'full'), (275, 'wide'), (281, 'far'))
    sc.line(165, 102)
    sc.line(300, 103)


# ---- A3, A4: the Shogun ---------------------------------------------------------------------------------------------------------------------------------------------------------
def the_shogun(sc):
    sc.av.put(SHOGUN + 2, api.A_AV_FAR)                        # behind the lens: 44 b for the flight of the wave
    sc.shot(SHOGUN, [(SHOGUN, RD(.50, 1.14, 1.72), RD(.02, 1.67, 0)), (FACE, RD(.41, 1.19, 1.38), RD(.03, 1.73, 0))], 'the shogun', soft=2)          # the vortex between the spear and her head
    sc.shot(FACE, [(FACE, RD(-.50, 1.55, .92), RD(.02, 1.67, 0)), (REST, RD(-.44, 1.58, .80), RD(.01, 1.69, 0))], 'her face', soft=2)
    sc.lens((SHOGUN, 'near'))
    face = 'function rlk:boss/raiden/rig/face/'
    for t, f in ((404, 'half'), (407, 'closed'), (425, 'half'), (428, 'open')):
        sc.at(t, *sc.rd._on(face + f))
    for t in SPARKS:
        x, y, z = api.A_RD[0]
        sc.fx(t, 'arcs', (x - .62, y + 2.25 - (t % 3) * .22, z + .13))
    sc.fx(REST - 4, 'ripple', water(0, 0, api.A_RD))           # at her feet: the next shot begins with it
    sc.line(338, 104)
    sc.line(402, 105)                                          # its second half is typed as her eyes open: other steps than the line has by itself
    sc.at(402, f"data modify storage rlk:talk l.q set value [{talk.written(talk.typing(talk.story.LINES[105][1], (('영원', 20),)))}]")


# ---- what is heard: next to nothing. A hum under all of it, a drop and its echo, a bell that nobody struck (it swells: it is loudest 4 s / 3.3 s after its start) -----------------------
def sounds(sc):
    drop, torn, heart, cloth, bell = 'block.pointed_dripstone.drip_water_into_cauldron', 'block.sculk_sensor.clicking', 'entity.warden.heartbeat', 'item.armor.equip_leather', 'block.bell.resonate'
    heard = [(t, 'block.beacon.ambient', .7, .5) for t in (0, 150, 310)]
    heard += [(8, drop, 1, .8), (15, drop, .35, .8), (80, drop, 1, 1), (86, drop, .35, 1), (60, 'entity.player.swim', .15, 1.2)]
    heard += [(t + d, 'block.note_block.snare', .12, p) for t in (33, 100) for d, p in ((0, 2), (2, 1.4), (3, 1.8), (6, 1.2), (8, 2))] + [(33, torn, .4, 1.9), (100, torn, .4, 1.7)]          # the picture tears
    heard += [(110, bell, .35, .5), (196, bell, .35, .6), (152, cloth, .3, .8), (284, cloth, .35, .7)]          # the voice; the Shogun
    heard += [(41, heart, .5, .9), (234, heart, .3, .8), (254, heart, .35, .8), (270, heart, .4, .85), (404, heart, .35, .7), (418, heart, .4, .7)]
    heard += [(427, 'entity.lightning_bolt.thunder', .2, .5)] + [(t, 'entity.bee.sting', .2, 2) for t in SPARKS]          # her eyes open
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)


# ---- what is heard from the strike on: thunder, a hum that rises to the cut, nothing on the white; the roar of the wave from inside it, steel, water; nothing; a bell that swells into the dark -----------
def storm(sc):
    drop, cloth, swim, heart, torn = 'block.pointed_dripstone.drip_water_into_cauldron', 'item.armor.equip_leather', 'entity.player.swim', 'entity.warden.heartbeat', 'block.sculk_sensor.clicking'
    thunder, bolt, crack, rise, spark = 'entity.lightning_bolt.thunder', 'entity.lightning_bolt.impact', 'item.trident.thunder', 'entity.warden.sonic_charge', 'entity.bee.sting'
    glass, shard, anchor, sweep, spray, wing, thump = 'block.glass.break', 'block.amethyst_cluster.break', 'block.respawn_anchor.ambient', 'entity.player.attack.sweep', 'entity.player.splash.high_speed', 'entity.ender_dragon.flap', 'block.mud.fall'
    still = (SWING - 8, WHITE, RIDE, OPENS, 730)               # from one tick to the next there is nothing
    heard = [
        # the spear goes up, far thunder answers; the bolt; what is left of it
        (471, rise, .3, 1.9), (473, cloth, .35, .6), (474, thunder, .3, .5), (TOP - 1, bolt, 1, 1.4), (TOP - 1, thunder, 1, 1.2), (TOP - 1, crack, .8, 1.3), (TOP, 'block.beacon.activate', .6, .6), (TOP + 1, 'block.powder_snow.step', .5, .5),
        (490, anchor, .6, .7), *((t, spark, .2, 2) for t in (493, 498, 504)), *((FACE2 + d, 'block.note_block.snare', .12, p) for d, p in ((0, 2), (2, 1.4), (3, 1.8))), (FACE2, torn, .4, 1.9),
        # her face: a hum, sparks that pass, a heart with her eyes closed; they open, and it is gone
        (FACE2 + 1, 'block.beacon.ambient', .7, .8), (FACE2 + 6, anchor, .4, .6), (536, heart, .5, .7),
        # the cut: a step, a breath, the whole weight; it breaks off on the white
        (549, cloth, .4, .7), (554, rise, .45, 2), (557, swim, .2, .8), (564, 'item.spear.use', .7, .8), (CUT - 3, sweep, 1, .6), (CUT - 3, 'item.spear.lunge_1', 1, .7), (CUT - 2, 'item.mace.smash_air', .9, .8), (CUT - 1, bolt, 1, 1.6), (CUT - 1, crack, .9, 1.5),
        # only what has cracked; then the thunder of it, from far
        (BROKEN + 1, glass, .5, .5), (BROKEN + 1, shard, .5, .6), (582, shard, .35, .8), (589, shard, .25, .7), (585, thunder, .55, .5),
        (LEAVES - 1, 'entity.breeze.wind_burst', 1, .5), (LEAVES - 1, wing, 1, .5), (LEAVES, 'item.trident.riptide_3', 1, .6), (LEAVES, bolt, .7, .8), (LEAVES + 6, 'entity.breeze.shoot', 1, .5), *((t, spray, .7, .7) for t in range(LEAVES, RIDE, 4)),
        # inside the wave: a roar, and in it something that rises until steel ends it; the crack; she comes
        *((RIDE, 'item.elytra.flying', 1, p) for p in (.8, 1.2, 1.7)), (RIDE, 'item.trident.riptide_3', 1, .5), (RIDE, rise, .6, 1.36), (FLIES, 'entity.breeze.wind_burst', 1, .6), (FLIES, wing, 1, .7), *((t, spray, .6, .8) for t in range(FLIES + 2, MEETS, 4)),
        (622, glass, 1, .5), (622, 'block.respawn_anchor.deplete', 1, .8), (623, shard, .6, .5), (630, 'item.trident.riptide_1', .8, 1.3), (631, sweep, .8, 1.2), (632, wing, .5, 1.6),
        (MEETS, 'item.trident.hit_ground', 1, 1.4), (MEETS, 'block.anvil.land', .8, 1.8), (MEETS, 'item.mace.smash_ground', 1, .8), (MEETS, 'item.shield.block', .7, .7), *((t, 'block.grindstone.use', 1, p) for t, p in ((637, 1.7), (641, 1.5), (645, 1.8))),
        *((t, spray, .5, 1.1) for t in (638, 643)), (647, 'item.spear.use', .8, 1.2),
        # turned aside; the halves pass left and right; far behind them water, that is all
        (OPENS, sweep, 1, .6), (OPENS, 'item.trident.return', 1, .6), (SPLITS, 'item.mace.smash_air', 1, .7), (SPLITS, 'entity.breeze.wind_burst', 1, .7), (SPLITS, 'item.trident.hit_ground', 1, 1.1), (SPLITS + 13, 'entity.generic.splash', .6, .9), (SPLITS + 13, spray, .3, 1),
        *((t, 'block.lily_pad.place', v, p) for t, v, p in ((665, .3, 1.4), (667, .35, 1.1), (668, .2, 1.8), (670, .25, 1.5), (672, .3, 1), (676, .15, 1.7), (680, .12, 1.3))), *((t, drop, 1, p) for t, p in ((667, .9), (672, 1.1), (678, .8), (685, .8))), (669, cloth, .3, .8),          # what was thrown up falls back (673, swim, .12, 1.3), (679, swim, .12, 1.2), (682, 'item.armor.equip_iron', .35, 1.7),
        # his hand, and up by it; the crack hums; two kicks off the ground: spray, a dull thump under it, cloth in the wind; right behind them it closes
        (687, cloth, .45, 1.1), (688, heart, .35, .8), (690, cloth, .3, .9), (694, anchor, .4, .8), *((t, swim, v, p) for t, v, p in ((692, .15, 1.3), (696, .18, 1.1), (697, .15, 1.4), (702, .2, 1.2))),
        *((t, n, v, p) for t, n, v, p in ((704, spray, .3, 1.4), (704, thump, .35, .7), (706, spray, .35, 1.2), (706, thump, .45, .6), (705, wing, .2, 1.5), (707, cloth, .35, .8))),
        (716, 'block.glass.place', .9, .6), (716, 'block.respawn_anchor.charge', .7, 1.6), (719, shard, .4, 1.2),
        # she alone
        (738, 'block.beacon.ambient', .7, .5), (742, cloth, .3, .7), (752, cloth, .25, .8), (767, drop, 1, .6), (767, swim, .2, .6), (774, drop, .35, .6), (767, 'block.bell.resonate', .4, .7), (788, heart, .35, .7)]
    for t in still:
        sc.at(t, 'stopsound @a[tag=player] hostile')
    for t, name, vol, pitch in sorted(heard):
        sc.snd(t, 'minecraft:' + name, vol, pitch)
    x, y, z = LINE, LEVEL, 489.0
    for t, side in ((SPLITS + 3, 1), (SPLITS + 4, -1)):
        sc.snd(t, 'minecraft:' + wing, 1, .6, (x + 4 * side, y, z))
    sc.at(sc.len - 2, 'stopsound @a[tag=player] hostile minecraft:block.beacon.ambient')          # (a hum of 11 s: the next scene has its own air)


# ---- A5: the strike. The spear is over her head at 487, the bolt strikes it; the face; from 549 on she draws it back, the blade is before her at 570 -----------------------------------
TOP, FACE2, SWING, CUT, WHITE, BROKEN, ASIDE = 487, 508, 553, 570, 572, 575, 598
ARCS = ((514, .62, 2.05, .05), (521, -.52, 1.95, -.35), (527, .55, 1.62, .15), (541, -.60, 1.60, -.30), (548, .60, 1.90, .10))          # past her face: tick, right, up, ahead


def crescent(sc):
    """what the blade leaves in the air: a torn crescent (rlk:op/fx/sweep) in the plane of the cut, her right side higher; its head goes with the point, tick by tick, until the picture is white"""
    px, pz, tag = api.A_RD[0][0], api.A_RD[0][2] + .45, 'rlk_st_cut'
    turned = lambda a, b: (a[3] * b[0] + a[0] * b[3] + a[1] * b[2] - a[2] * b[1], a[3] * b[1] - a[0] * b[2] + a[1] * b[3] + a[2] * b[0], a[3] * b[2] + a[0] * b[1] - a[1] * b[0] + a[2] * b[3],
                            a[3] * b[3] - a[0] * b[0] - a[1] * b[1] - a[2] * b[2])
    about = lambda axis, deg: tuple(math.sin(math.radians(deg) / 2) if i == axis else math.cos(math.radians(deg) / 2) if i == 3 else 0.0 for i in range(4))
    plane = turned(about(2, -13), about(0, 4.6))

    def q(t):
        x, _y, z = sc.rd.joint(t, 'tip')
        return '[' + ','.join(f'{v:.4f}f' for v in turned(plane, about(1, math.degrees(math.atan2(x - px, z - pz))))) + ']'
    size = f'scale:[{SCALE["sweep"]:g}f,{SCALE["sweep"]:g}f,{SCALE["sweep"]:g}f]'
    sc.at(CUT - 4, f'summon item_display {px} 202.23 {pz} {{Tags:["{tag}","rlk_room"],item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"rlk:op/fx/sweep"}}}},item_display:"none",'
                   'brightness:{sky:15,block:15},view_range:4f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}')
    for t in range(CUT - 2, WHITE):
        sc.at(t, f'data merge entity @e[type=item_display,tag={tag},limit=1] {{start_interpolation:0,interpolation_duration:{int(t > CUT - 2)},transformation:{{left_rotation:{q(t + 1)},{size}}}}}')
    sc.at(WHITE + 1, f'kill @e[type=item_display,tag={tag}]')


def strike(sc):
    x, y, z = api.A_RD[0]
    sc.shot(REST, [(REST, RD(.10, .55, 3.7), RD(0, 1.95, 0)), (FACE2, RD(.06, .50, 3.25), RD(0, 2.2, 0))], 'the spear goes up', soft=2)
    sc.line(474, 106)
    sc.fx(TOP - 3, 'pillar', (x, y, z - .8))
    sc.fx(TOP - 1, 'bolt_sky', sc.rd.joint(TOP, 'tip'))
    sc.fx(TOP + 1, 'ground', (x, y, z))
    for t in (493, 498, 504):                                  # what is left of it runs about the blade
        a, b = sc.rd.joint(t, 'hand_r'), sc.rd.joint(t, 'tip')
        sc.fx(t, 'arcs', mix(a, b, (.86, .62, .95)[t % 3]))
    sc.post(TOP, FACE2, 'op_bolt')
    sc.post(FACE2 - 1, FACE2 + 2, 'op_tear')
    sc.shot(FACE2, [(FACE2, RD(-.34, 1.58, 1.22), RD(-.02, 1.72, 0)), (SWING, RD(-.30, 1.60, 1.12), RD(-.02, 1.72, 0))], 'straight into the lens', soft=2)
    face = 'function rlk:boss/raiden/rig/face/'
    for t, f in ((534, 'half'), (536, 'closed'), (543, 'half'), (545, 'open')):
        sc.at(t, *sc.rd._on(face + f))
    for t, r, u, f in ARCS:
        sc.fx(t, 'arcs', (x - r, y + u, z + f))
    # the cut: the lens gives way before her as she comes, the blade goes through below it
    sc.shot(SWING, [(SWING, RD(.38, 1.22, 2.75), RD(.30, 1.42, -.1)), (563, RD(.34, 1.26, 2.95), RD(.30, 1.28, -.1)), (WHITE + 2, RD(.12, 1.70, 4.45), RD(.02, 1.10, .3))], 'the cut', soft=2)
    crescent(sc)
    sc.cover(WHITE, 'white', 0, 3, 0)
    sc.post(BROKEN - 1, ASIDE, 'op_crack')
    sc.shot(BROKEN, [(BROKEN, RD(0, 1.35, 4.3), RD(0, .83, 0)), (ASIDE, RD(0, 1.37, 4.6), RD(0, .82, 0))], 'broken')          # the level cut of op_crack goes through at the height of her hands
    sc.lens((REST, 'half'), (FACE2, 'near'), (SWING, 'half'), (BROKEN, 'full'))


# ---- the wave: the middle of its edge, 1.4 above the water, on the line from her to him ----------------------------------------------------------------------------------------------
LEAVES, RIDE, FLIES, MEETS, HELD, OPENS, SPLITS, LOOKS = 600, 612, 616, 636, 637, 649, 650, 666
LINE, LEVEL = api.A_RD[0][0], 202.4
STAND_IN = json.loads((api.HERE / 'a.json').read_text(encoding='utf-8'))
WAVE = '@e[type=item_display,tag=rlk_st_wave,limit=1]'


def her_way(t):
    return keyed(STAND_IN['way'], t)


def two(sc):
    """he has got up and stands a little further off; she comes out of the crack (before the wave is laid out: it is measured on her blade)"""
    x, y, z, yaw = STAND_IN['player']
    sc.av.put(540, ((x, y, z), yaw))
    (t, *spot, turn), *_ = STAND_IN['way']
    her = sc.hr
    # her figure (some fifty displays) is made while the picture rests on the Shogun's face, not in the middle of the flight; until her clip begins it is not to be seen (the engine's `show` makes it three ticks before)
    sc.at(FACE2 + 30, *her._body(spot, turn), f'data merge entity {SHADE} {{view_range:0f}}')
    her.seen.append((t, True))
    her._way(t, lambda _t: (tuple(spot), float(turn)))
    her.play(t, 'op_a')
    sc.at(t, f'data merge entity {SHADE} {{view_range:2f}}')
    her.move(t, 730, lambda t: her_way(t)[:3], lambda t: her_way(t)[3])


def touch(sc, t):
    """(where her blade is as high as the wave's edge, the direction of the blade)"""
    g, p = sc.hr.joint(t, 'guard'), sc.hr.joint(t, 'tip')
    u = (LEVEL - g[1]) / (p[1] - g[1])
    return [a + (b - a) * u for a, b in zip(g, p)], [b - a for a, b in zip(g, p)]


def flight(sc):
    """z of the wave's edge at a tick. It rises before her and shoots off; inside it (612: another picture) time seems to stand for 4 ticks, then it flies (full speed after 3 ticks more); from 636 on her blade holds it"""
    held = {t: touch(sc, t)[0][2] for t in range(MEETS, SPLITS + 1)}
    off = [446.0]
    for t in range(LEAVES, RIDE):
        off.append(off[-1] + .5 + .24 * max(0, t - LEAVES - 3))
    off[-2] = off[-1]                                          # one tick before the cut it is already where the next picture finds it, as the lens of that picture is: from there on both glide alike
    start, end, n = off[-1] + .6 * (FLIES - RIDE), held[MEETS], MEETS - FLIES
    v = (end - start - .9) / (n - 1.5)

    def z(t):
        u = t - FLIES
        if t < RIDE:
            return off[max(0, t - LEAVES)]
        return start + .6 * u if u < 0 else held[min(t, SPLITS)] if t >= MEETS else start + .6 * u + (v - .6) * u * u / 6 if u < 3 else end - v * (n - u)
    return z


def ahead(way, t):
    """Where a thing on `way` is sent in tick t when it glides for three ticks, as every lens on a way does. A new place comes every tick, so it goes a third of the rest each time: sent there, it is at its
    place in every tick, also when its speed changes. The wave and the lens that rides on it are sent alike, so nothing moves between them, however late a client's ticks come (with a glide of one tick
    the wave ran to and fro before the lens by a block and more)"""
    return 3 * way(t + 1) - 2 * way(t)


def wave(sc):
    z = flight(sc)
    sc.shot(ASIDE, [(ASIDE, W(270.6, 201.8, 445.0), W(280.5, 203.5, 444.8)), (RIDE, W(270.4, 201.8, 445.4), W(280.5, 203.8, 446.8))], 'it leaves her', soft=2)
    sc.fx(LEAVES - 1, 'wave', (LINE, LEVEL, z(LEAVES)))
    for t in range(LEAVES, SPLITS):
        sc.at(t, f'tp {WAVE} {LINE} {LEVEL} {ahead(z, t) if RIDE <= t < MEETS else z(t + 1):.3f} 0 0')
    for t, n in ((RIDE - 1, 3), (MEETS - 1, 1)):               # (counts from the next place on)
        sc.at(t, f'data merge entity {WAVE} {{teleport_duration:{n}}}')
    for t in range(LEAVES, MEETS):
        if t % 2 == 0 and t >= LEAVES + 4:
            sc.fx(t, 'wake', (LINE, 201.0, z(t)))
        if t >= RIDE and z(t) + 15 < 484:                      # drops stand over the water before it and run under it: without them nothing on that even floor tells how fast it flies
            sc.at(t, f'particle minecraft:dust{{color:[0.82,0.95,1.0],scale:0.6}} {LINE - 1} 201.7 {z(t) + 15:.2f} 3.2 0.3 4 0 16 force @a[tag=player]')
    # on it: the lowest place of its edge lies 2.3 to the right of its middle, so the lens stands that way and he is seen through the bowl, a little left
    ride = lambda t: z(t) if t >= RIDE else z(RIDE) - .6 * (RIDE - t)          # (before the cut the wave flies through another picture, and faster)
    sc.shot(RIDE, lambda t: (W(LINE - 1.45, 203.28, ahead(ride, t - 3) - 2.3), W(LINE - .95, 202.6, ahead(ride, t - 3) + 12)), 'on the wave')
    sc.lens((ASIDE, 'wide'), (RIDE, 'out'))


# ---- the rescue ----------------------------------------------------------------------------------------------------------------------------------------------------------------------
RIFT = (282.9, 202.95, 493.6)
FAR_RIFT, FAR_YAW, FAR_SIZE, FAR_OPEN = (286.85, 203.68, 491.12), 234, (4.08, 4.56), (6.2, 5.25)                                # (234: the lens sees the other side of it, whose wide part is where they go in)
# Beyond the crack the lens would see them again beside its far edge. So a part of 홍련 (hr) or of the player (cine) is taken away in the very pose in which it lies wholly beyond (first the parts that just go);
# the second ones would by then already look out at an edge: they draw in to nothing on their way through, in the tick before
THROUGH = ((710, 'hr', '', 'hat'), (711, 'hr', 'head face hat_strings torso arm_r arm_l forearm_l', 'sash_tails scabbard'),
           (714, 'cine', 'right_arm', 'head'), (715, 'cine', 'body hair1', 'weapon'), (716, 'cine', '', 'left_shin hair3'))


def rescue(sc):
    sc.fx(622, 'rift_open', RIFT, 140)
    for t in range(MEETS, SPLITS, 2):
        p, d = touch(sc, t + 1)
        sc.fx(t, 'clash', [a + b * .06 for a, b in zip(p, d)], math.degrees(math.atan2(-d[0], d[2])))
    for t, side in ((MEETS, -.20), (638, .18), (641, -.20), (644, .18)):          # the heels plough the water
        sc.fx(t, 'step_water', (LINE - side, 201.0, her_way(t)[2] - (.34 if side > 0 else -.56)))
    sc.shot(HELD, [(HELD, W(277.95, 201.62, 491.72), W(280.8, 202.24, 491.3)), (OPENS, W(278.0, 201.62, 491.86), W(280.8, 202.24, 491.44))], 'held')
    # and from the wave's side: the two halves part like a curtain, she stands there, he behind her; far behind them what is left bursts
    sc.fx(SPLITS, 'wave_split', (LINE, LEVEL, flight(sc)(SPLITS)))
    sc.shot(OPENS, [(OPENS, W(280.95, 202.0, 488.35), W(280.62, 202.25, 491.4)), (LOOKS, W(280.93, 201.95, 488.75), W(280.65, 202.2, 491.4))], 'it parts')
    sc.shot(LOOKS, [(LOOKS, W(283.0, 202.34, 493.15), W(281.3, 202.20, 491.5)), (684, W(282.86, 202.30, 493.05), W(281.3, 202.22, 491.5))], 'over the shoulder', soft=2)          # past him (his long hair stays outside), at her; far behind her the Shogun
    for t, a, b in ((667, 279.0, 489.6), (672, 281.9, 488.7), (678, 278.6, 491.0)):          # what was thrown up falls back
        sc.fx(t, 'ripple', (a, 201.04, b))
    # his side and hers stay as they were; from here nothing lies between the lens and the hands (on the other side it is her scabbard)
    # the lens gives way before her: he is dragged up off the knee towards it
    sc.shot(684, [(684, W(282.42, 202.30, 492.0), W(281.0, 202.12, 492.48)), (689, W(282.42, 202.30, 492.0), W(281.0, 202.12, 492.48)), (694, W(283.16, 202.22, 492.14), W(281.3, 202.04, 492.36)), (697, W(283.86, 202.14, 492.32), W(281.65, 201.97, 492.22))], 'the hands')
    # off the ground and into it: low over the water, across their way; the lens goes along a little and lets them pass. The crack waits a run-up further off: taken there while no lens looks that way
    sc.at(686, f'tp @e[type=minecraft:item_display,tag=rlk_st_rift] {FAR_RIFT[0]} {FAR_RIFT[1]} {FAR_RIFT[2]} {FAR_YAW} 0', 'execute as @e[type=minecraft:item_display,tag=rlk_st_rift] run data merge entity @s {transformation:{scale:[%gf,%gf,1f]}}' % FAR_SIZE)
    sc.shot(697, [(697, W(283.98, 201.34, 494.86), W(283.24, 202.2, 491.9)), (704, W(284.85, 201.34, 494.32), W(284.13, 202.28, 491.6)), (709, W(285.4, 201.34, 493.62), W(285.35, 202.42, 491.2)), (716, W(285.65, 201.34, 493.25), W(286.3, 202.7, 490.8)), (730, W(285.7, 201.34, 493.1), W(286.45, 202.75, 490.7))], 'into the crack', soft=2)
    for t, a, b in ((692, 281.45, 491.62), (696, 282.34, 491.70), (697, 281.92, 492.86), (702, 283.50, 491.42)):
        sc.fx(t, 'step_water', (a, 201.0, b))
    for t, a, b in ((704, 283.50, 491.42), (706, 283.05, 491.98)):                                                              # their feet leave the ground: hers, the player's
        sc.fx(t, 'leap_water', (a, 201.0, b), 270)
    sc.at(704, 'execute as @e[type=minecraft:item_display,tag=rlk_st_rift] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{scale:[%gf,%gf,1f]}}' % FAR_OPEN)                    # it gapes as they come
    for t, who, away, drawn in THROUGH:                        # (scale 0, given after the rigs have set the key of the tick: so it goes with the pose; view_range alone acts up to a tick before the pose does)
        for p in (away + ' ' + drawn).split():
            one = f'execute as @e[type=minecraft:item_display,tag=rlk_{who}_{p}] run data merge entity @s '
            for k in (1, 0) if p in drawn.split() else (0,): sc.own(t - k, one + '{start_interpolation:0,interpolation_duration:%d,transformation:{scale:[0f,0f,0f]}}' % k)
            sc.at(t + 1, one + '{view_range:0f}')
    sc.hr.gone(714)                                            # each of them as soon as nothing is on this side any more
    sc.av.gone(717)
    sc.at(717, 'function rlk:char/cine/hide')                  # (the player's own avatar still stands at the stage: with the figure's end it would be in view again)
    sc.fx(716, 'rift_close', FAR_RIFT)                         # right on his heels: his boots are through in this tick
    sc.lens((HELD, 'half'), (LOOKS, 'half'), (684, 'near'), (697, 'full'))


# ---- A8: she has not moved. The spear comes down until its butt stands on the water (768); her face; the dark ----------------------------------------------------------------------------
def alone(sc):
    n = sc.len
    sc.shot(730, [(730, RD(-2.6, 1.15, 7.0), RD(0, 1.75, 0)), (772, RD(-2.3, 1.15, 6.4), RD(0, 1.75, 0))], 'alone', soft=2)
    sc.fx(767, 'ripple', water(.60, .13, api.A_RD))
    sc.shot(772, [(772, RD(-.10, 1.62, 1.28), RD(.04, 1.70, 0)), (n, RD(-.05, 1.66, .68), RD(.03, 1.72, 0))], 'her face, alone', soft=2)
    sc.cover(n - 26, 'black', 26, 400, 0)
    sc.at(n - 60, 'function rlk:flow/fc_set {x:%s,y:%s,z:%s}' % api.B_AV[0])
    sc.lens((730, 'full'), (772, 'near'))
