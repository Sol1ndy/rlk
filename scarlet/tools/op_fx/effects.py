"""The effects by name. EFFECTS[name] = Fx: its looks (each a list of cards; more than one: drawn by lot at every call), its particles, the lines before and after them.
The table of places, directions, sizes and sounds stands at the head of tools/build_story_fx.py."""
import re

from . import paint                                           # noqa: F401  (the pictures have to be known before the cards)
from .card import CARD, CLOCK, FLOOR, NEW, NS, TAG, born, glyph, item, num, qmul, qrot, turn
from .mesh import SCALE, add

EFFECTS = {}
WAVE, RIFT, FAR = 'rlk_st_wave', 'rlk_st_rift', 'rlk_st_far'  # tags by which a later call finds them


class Dust:
    """n particles at pos (in the effect's frame) spread by `spread` (world axes), thrown about by `speed`. colours, size, fall, life: only for the pictures without the game"""

    def __init__(self, kind, n, pos=(0, 0, 0), spread=(0, 0, 0), speed=0.0, colours=((1, 1, 1),), size=0.1, fall=0.04, life=(8, 18)):
        self.kind, self.n, self.pos, self.spread, self.speed, self.colours, self.size, self.fall, self.life, self.local, self.dir = kind, n, pos, spread, speed, colours, size, fall, life, True, None

    def line(self):
        at = ' '.join('^' + (num(v) if v else '') for v in self.pos)
        return f'particle minecraft:{self.kind} {at} {" ".join(num(v) for v in self.spread)} {num(self.speed)} {self.n} force @a[tag=player]'


DROPS = dict(colours=((0.62, 0.84, 0.95), (0.80, 0.94, 1.0), (0.42, 0.68, 0.86)), size=0.10, fall=0.05, life=(8, 16))
SOIL = dict(colours=((0.42, 0.30, 0.20), (0.33, 0.24, 0.16), (0.52, 0.39, 0.27)), size=0.13, fall=0.04, life=(10, 26))
BLADES = dict(colours=((0.36, 0.55, 0.20), (0.45, 0.64, 0.27), (0.30, 0.46, 0.17)), size=0.12, fall=0.035, life=(10, 26))


LEAVES = dict(colours=((0.96, 0.68, 0.78), (0.90, 0.52, 0.66), (0.99, 0.82, 0.88)), size=0.13, fall=0.0012, life=(60, 120))


def splash_of(n, **kw):       # the pale drops of 라이덴's fight: the game's own splash is dark blue and stands out on this water (not for the scene at 60 %: there the lens is near, and the game shades every drop: grey flakes)
    return Dust('dust{color:[0.82,0.95,1.0],scale:0.5}', n, **kw, **DROPS)


def soil(n, **kw):
    return Dust('block{block_state:"minecraft:coarse_dirt"}', n, **kw, **SOIL)


def grass(n, **kw):
    return Dust('block{block_state:"minecraft:grass_block"}', n, **kw, **BLADES)


class Fx:
    def __init__(self, what, looks=(), dust=(), before=(), after=()):
        self.what, self.looks, self.dust, self.before, self.after = what, [list(x) for x in looks], list(dust), list(before), list(after)

    def functions(self, name):
        """{function below story/fx: lines}"""
        out, body = {}, []
        # looks that differ only in the last digit of a picture's character, and that digit is the number of the look: one macro line for all of them
        digit = [[re.sub('[\ue000-\uf8ff]', lambda m: f'\\u{ord(m[0]) // 16:x}$(v)' if ord(m[0]) % 16 == i else m[0], l) for l in born(*cards)] for i, cards in enumerate(self.looks)]
        if len(digit) > 1 and all(b == digit[0] for b in digit):
            body = [f'execute store result storage rlk:story fx.v int 1 run random value 0..{len(digit) - 1}', f'function {NS}e/{name} with storage rlk:story fx']
            out[f'e/{name}'] = [f'# one of the looks of {name}', *('$' * ('$(v)' in l) + l for l in digit[0])]
        elif len(self.looks) > 1:
            body = [f'execute store result storage rlk:story fx.v int 1 run random value 0..{len(self.looks) - 1}', f'function {NS}e/{name} with storage rlk:story fx']
            out[f'e/{name}'] = [f'$function {NS}e/{name}_$(v)']
            for i, cards in enumerate(self.looks):
                out[f'e/{name}_{i}'] = [f'# one of the looks of {name}', *born(*cards)]
        elif self.looks:
            body = born(*self.looks[0])
        out[name] = [f'# {self.what}', *self.before, *body, *(d.line() for d in self.dust), *self.after]
        return out


def fx(name, what):
    def deco(f):
        r = f()
        EFFECTS[name] = Fx(what, **(r if isinstance(r, dict) else {'looks': [r]}))
        return f
    return deco


INNER = {}                                                    # functions the effects call


# ---------------------------------------------------------------------------------------------------------------- scene a: the storm
BEAT = ((0, 0), (2, 2), (4, 1), (6, 3), (7, None), (8, 0), (10, 2), (12, 1), (14, None), (15, 3), (17, 0), (18, None), (20, 2))   # (age, shape of the bolt), None dark
FORKS = (('l', -1, (4.6, 7.0), 3.55, ((0, None), (1, 0), (4, 1), (7, None), (9, 2), (12, 0), (14, None), (17, 1), (19, None))),            # side, sign, size, how high its middle, shapes
         ('r', 1, (3.4, 5.4), 2.75, ((0, 1), (3, 2), (6, None), (10, 0), (13, None), (15, 1), (18, None))))


def beat(stem, shapes, **first):
    """keys of a card that jumps from picture to picture"""
    keys = [(t, dict(p=None if k is None else f'{stem}_{k}')) for t, k in shapes]
    return [(0, {**keys[0][1], **first}), *keys[1:]]


@fx('bolt_sky', 'lightning from the sky into the point: a new shape every two ticks, dark now and then; it forks to the ground, 3.4 b below the point')
def bolt_sky():
    out = [glyph(beat('bolt', BEAT, s=(3.5, 14.0), a=0.99), 22, pos=(0, 6.95, 0), bb='vertical', view=4)]
    for side, g, (w, h), up, shapes in FORKS:
        out.append(glyph(beat('fork' + side, shapes, s=(w, h), a=0.95, at=(g * (w / 2 - 0.1), 0, 0.08 + 0.04 * g)), 20, pos=(0, up - 3.4, 0), bb='vertical', view=4))
    out.append(glyph(beat('arc', ((0, 5), (2, None), (4, 3), (6, None), (8, 1), (10, 4), (12, None), (15, 5), (17, None)), s=1.1, a=0.95, at=(0, 0, 0.2)), 18, bb='center', view=4))
    out.append(glyph(beat('pool', [(t, None if b is None else i % 2) for i, (t, b) in enumerate(BEAT)], s=6.4, a=0.62), 22, floor=0.05, view=4))
    return out


@fx('pillar', 'a pale violet pillar of light')
def pillar():
    out = []
    for w, a, ks in ((2.6, 0.34, (1, 0.92, 1.06, 0.95, 1.0)), (1.1, 0.58, (0.94, 1.06, 0.93, 1.03, 0.97))):
        back = (0, 0, -0.35 - 0.1 * w)                       # behind the bolt and behind her (cards in one plane would flicker through each other)
        keys = [(0, dict(p='pillar', s=(w * 0.35, 24), a=0.1, at=back)), (6, dict(s=(w, 24), a=a * ks[0]))]
        keys += [(t, dict(s=(w * (0.97 + 0.06 * (i % 2)), 24), a=a * k)) for i, (t, k) in enumerate(zip((17, 26, 37, 48), ks[1:]))]
        out.append(glyph(keys + [(60, dict(s=(w * 0.4, 24), a=0.1))], 60, pos=(0, 11.95, 0), bb='vertical', view=4))
    out.append(glyph([(0, dict(p='pool_1', s=1.2, a=0.1, at=(0, 0.045, 0))), (7, dict(s=4.4, a=0.55)), (30, dict(s=4.8, a=0.45)), (50, dict(s=4.6, a=0.5)), (60, dict(s=3.6, a=0.1))], 60, flat=True, view=4))
    return out


@fx('arcs', 'small sparks and short arcs')
def arcs():
    return dict(looks=[[glyph([(0, dict(p=f'arc_{i}', s=0.66)), (2, dict(p=f'arc_{(i + 2) % 6}', s=0.72))], 3 + i % 2, bb='center')] for i in range(6)])


@fx('ground', 'mist and low light crawling out from her feet')
def ground():
    out = [glyph([(0, dict(p='creep_0', s=1.4, a=0.1, at=(0, 0.05, 0))), (8, dict(s=3.6, a=0.8)), (24, dict(s=5.6, a=0.6)), (40, dict(s=6.8, a=0.1))], 40, flat=True, view=3),
           glyph([(0, dict(p='creep_1', s=1.0, a=0.1, at=(0, 0.06, 0))), (13, dict(s=3.2, a=0.7)), (40, dict(s=5.6, a=0.1))], 40, flat=True, roll=130, view=3)]
    for i, (x, z, g) in enumerate(((0.5, -0.9, 1), (-0.6, -0.5, -1), (0.8, 0.5, 1), (-0.7, 0.8, -1))):
        out.append(glyph([(0, dict(p=f'wisp_{i % 3}', s=(1.4, 0.35), a=0.1)), (10, dict(s=(3.4, 0.62), a=0.62, at=(0.5 * g, 0.12, 0))), (24, dict(s=(4.8, 0.74), a=0.46, at=(1.1 * g, 0.17, 0))),
                          (40, dict(s=(6.0, 0.8), a=0.1, at=(1.7 * g, 0.2, 0)))], 40, pos=(x, 0.16, z), bb='vertical', view=3))
    return out


@fx('ripple', 'one ring of a drop or a step')
def ripple():
    return [glyph([(0, dict(p='ring_0', s=0.2, a=0.95, at=(0, 0.04, 0))), (7, dict(p='ring_1', s=0.78, a=0.9)), (14, dict(p='ring_2', s=1.18, a=0.75)), (24, dict(s=1.6, a=0.1))], 24, flat=True)]


@fx('wave', 'the giant sword wave')
def wave():
    s = SCALE['wave']
    return [item([(0, dict(p='wave', s=(s * 0.3, s * 0.2, s * 0.3))), (4, dict(s=s))], 200, tags=(WAVE,), view=8, tpd=1)]


@fx('wake', 'the water thrown up into a wall on either side')
def wake():
    out = []
    for g, pic in ((1, 'wallr'), (-1, 'walll')):              # left, right of the way: they run back and outwards from the spray of the wave itself; what one sees is their outer side
        q = qmul(turn('y', 58 * g), turn('x', 24))
        foot = lambda length, high, out_: dict(s=(length, high), at=add((3.4 * g + out_ * g, -0.06, -1.4), qrot(q, (0, high / 2, 0))), q=q)
        out.append(glyph([(0, dict(p=f'{pic}_0', **foot(4.4, 1.6, 0))), (3, dict(p=f'{pic}_1', **foot(4.7, 2.7, 0.2))), (6, dict(p=f'{pic}_2', **foot(5.0, 3.0, 0.4))), (10, dict(p=f'{pic}_3', a=0.9, **foot(5.2, 2.8, 0.7))), (15, dict(a=0.3, **foot(5.4, 2.4, 1.0)))], 15, view=3))
    out.append(glyph([(0, dict(p='trail', s=(6.6, 5.0), a=0.9, at=(0, 0.045, -1.4))), (18, dict(s=(8.4, 5.4), a=0.1))], 18, flat=True, view=3))
    return dict(looks=[out], dust=[splash_of(6, pos=(0, 0.2, 0), spread=(1.8, 0.1, 0.8), speed=0.2)])


def burst(k=1.0, side='r', sink=0.05):
    """water thrown up by something heavy; k: how big; side: which of the two mirrored sets of pictures; sink: how deep the foot of the upright picture lies under the water"""
    n = lambda t: round(t * (0.6 + 0.4 * k))
    up = lambda w, h: dict(s=(w * k, h * k), at=(0, (h / 2 - sink) * k, 0))
    foam = lambda s, a: dict(s=s * k, a=a)
    return [glyph([(0, dict(p=f'splash{side}_0', **up(2.6, 2.6))), (n(2), dict(p=f'splash{side}_1', **up(3.3, 3.3))), (n(5), dict(p=f'splash{side}_2', **up(3.7, 3.7))), (n(10), dict(p=f'splash{side}_3', **up(4.0, 3.6))), (n(15), dict(p=f'splash{side}_4', **up(4.2, 3.1))),
                   (n(20), dict(a=0.3, **up(4.4, 2.6)))], n(20), bb='vertical', view=3),
            glyph([(0, dict(p='foam_0', at=(0, 0.045, 0), **foam(1.4, 0.9))), (n(5), dict(p='foam_1', **foam(3.4, 0.85))), (n(20), foam(5.2, 0.1))], n(20), flat=True, view=3)]


PLUNGE = (('r', 4.4, 12.8, 2.1), ('l', -5.4, 11.8, 1.65))     # where the halves go in: the pictures, how far to the left, ahead, how big


@fx('wave_split', 'the wave is gone, two halves of it fly past left and right, turning, and go into the water')
def wave_split():
    out = []
    for n, g in (('half_l', 1), ('half_r', -1)):
        k = SCALE[n]
        tip = lambda y, z: qmul(turn('y', y * g), turn('z', z * g))
        out.append(item([(0, dict(p=n, s=k)), (5, dict(at=(1.6 * g, 0.1, 5.5), q=tip(14, 6), s=k * 0.95)), (11, dict(at=(3.4 * g, -1.0, 11.5), q=tip(36, 14), s=k * 0.86)), (17, dict(at=(5.0 * g, -6.0, 17.0), q=tip(56, 18), s=k * 0.72))], 17, view=8))
    for side, _x, _z, k in PLUNGE:
        INNER[f'e/burst_{side}'] = ['# half of the wave goes into the water', *born(*burst(k, side))]
    INNER['e/half'] = ['# where the halves of the wave go in', *(f'execute positioned ^{num(x)} ^ ^{num(z)} positioned ~ {FLOOR} ~ run function {NS}e/burst_{side}' for side, x, z, _k in PLUNGE), 'kill @s']
    INNER['e/halves'] = ['# the halves have flown for 13 ticks', f'execute as @e[type=minecraft:marker,tag=rlk_st_half] at @s run function {NS}e/half']
    mark = f'summon minecraft:marker ~ ~ ~ {{Tags:["{TAG}","rlk_room","rlk_st_half","rlk_st_n"]}}'
    w = f'@e[type=minecraft:item_display,tag={WAVE}]'         # it stays one tick more, under its halves: a new display is not drawn at once
    return dict(looks=[out], before=[f'execute as {w} run data modify entity @s data set value {{w:0}}', f'scoreboard players set {w} st 2', mark], after=[f'schedule function {NS}e/halves 13t replace'])


@fx('splash', 'a heavy burst of water')
def splash():
    return dict(looks=[burst(1.0, side) for side in 'rl'], dust=[splash_of(40, pos=(0, 0.4, 0), spread=(0.7, 0.3, 0.7), speed=0.3)])


@fx('clash', 'sparks ground off along the blade that holds the wave, and a short light')
def clash():
    along = turn('y', -90)                                    # the picture's right side runs ahead; four cards round the blade, so that two of them show from wherever one looks
    looks = []
    for i in range(4):
        k = lambda j: dict(p=f'clash_{(i + j) % 4}', s=(2.7, 1.62), q=qmul(turn('z', 45 + 90 * j), along), at=qrot(turn('z', 45 + 90 * j), (0, 0, 0.27)))
        looks.append([glyph([(0, k(j))], 2) for j in range(4)])
    return dict(looks=looks)


SPLINTERS = ((-0.33, 1.17), (0.40, 0.74), (-0.78, 0.14), (0.76, -0.44), (-0.46, -1.06))         # where they break out: the corners of the sides (x, y)


def tear(blue, who):
    """gives the tears `who` the colour of this tick: red = their clock (the game's time mod 240), green 250, blue 242 = it opens, 238 = it shuts (tools/scarlet_item.vsh).
    Adding nothing to the time of day tells the client at once what tick it is. By itself it hears that every 20 ticks only and runs on between: ten ticks ahead it would show a tear open from the start"""
    return ['time of minecraft:overworld add 0', 'execute store result score #tear st run time query gametime', 'scoreboard players set #tearK st 240', 'scoreboard players operation #tear st %= #tearK st',
            'scoreboard players set #tearK st 65536', 'scoreboard players operation #tear st *= #tearK st', f'scoreboard players add #tear st {250 * 256 + blue}',
            f'execute as @e[type=minecraft:item_display,tag={who}] store result entity @s item.components."minecraft:custom_model_data".colors[0] int 1 run scoreboard players get #tear st']


@fx('rift_open', 'the air breaks open: a crack, then a jagged slit that stays')
def rift_open():
    """the slit is one item, rlk:op/rift: the shader draws it (op_rift in tools/op_surf.glsl). After 20 ticks its clock stops: it stands open (red 255). The splinters are cards, slim ones"""
    out = []
    for i, (x, y) in enumerate(SPLINTERS):
        r = 0.62 / (abs(x) + abs(y))
        out.append(glyph([(0, dict(p=None, s=(0.08 + 0.03 * (i % 3), 0.42 - 0.07 * (i % 2)), q=turn('z', 50 * i))), (4, dict(p=f'shard_{i % 3}')), (10, dict(at=(x * r, y * r - 0.12, 0.25), q=turn('z', 50 * i + 110 * (-1) ** i), a=0.6))], 10, pos=(x, y, 0.08), bb='center'))
    stands = f'components:{{"minecraft:custom_model_data":{{colors:[{0xFFFAF2}]}}}}'
    return dict(looks=[out], before=[
        f'summon minecraft:item_display ~ ~ ~ {{Tags:["{TAG}","{CARD}","rlk_room","{NEW}","{RIFT}"],item:{{id:"minecraft:paper",count:1,{stands[:-1]},"minecraft:item_model":"rlk:op/rift"}}}},item_display:"none",'
        f'brightness:{{sky:15,block:15}},view_range:4f,transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[3.4f,3.8f,1f],right_rotation:[0f,0f,0f,1f]}},'
        f'data:{{w:20,n:{{item:{{{stands}}},data:{{w:5980,n:{{data:{{w:0}}}}}}}}}}}}', *tear(242, f'{RIFT},tag={NEW}'), f'tp @e[tag={NEW}] ~ ~ ~ ~ ~', f'tag @e[tag={NEW}] remove {NEW}'])


def shut():
    """what a slit looks like while it shuts, in cards: nothing, the shader draws it"""
    return []


@fx('rift_close', 'every open rift closes, its sides fit into each other')
def rift_close():
    who = f'@e[type=minecraft:item_display,tag={RIFT}]'
    return dict(before=[*tear(238, RIFT), f'execute as {who} run data modify entity @s data set value {{w:0}}', f'scoreboard players set {who} st 8', CLOCK])


# ---------------------------------------------------------------------------------------------------------------- scene b: the clearing
def puff(stem, x, y, z, t, k, wide, high, life, **bb):
    """one billow that grows and thins from tick t on: stem its pictures, (x, y, z) in the frame, k its size, wide how far it drifts to the side, high how far it rises; it sits on y"""
    grow = ((0, 0.55), (3, 1.15), (7, 1.60), (11, 1.90), (life, 2.10))
    flat = bb.pop('flat_', 1.0)
    go = lambda s, u: dict(s=(s * k, s * k * flat), at=(wide * u, (0.34 * s * flat) * k + high * u, 0.05))
    pics = [f'{stem}_{min(i, 3)}' for i in range(5)]
    keys = [(u, dict(p=pics[i], a=(0.98, 0.98, 0.88, 0.62, 0.1)[i], **go(s, u / life))) for i, (u, s) in enumerate(grow)]
    if t:
        keys = [(0, dict(keys[0][1], p=None)), (t, dict(p=pics[0]))] + [(t + u, d) for u, d in keys[1:]]
    return glyph(keys, t + life, pos=(x, y, z), bb='vertical', **bb)


@fx('land', 'dust and grass of a hard landing')
def land():
    out = [puff(f'dust{side}', x, 0, z, t, k, 1.1 * x, 0.05, 15, flat_=0.55) for side, x, z, t, k in (('r', 0.45, 0.22, 0, 0.95), ('l', -0.50, 0.15, 0, 1.0), ('l', 0.10, -0.40, 1, 0.8), ('r', -0.15, 0.45, 1, 0.7), ('r', 0.75, -0.20, 2, 0.75), ('l', -0.80, -0.12, 2, 0.65))]
    return dict(looks=[out], dust=[grass(26, pos=(0, 0.1, 0), spread=(0.45, 0.05, 0.45), speed=0.15), soil(16, pos=(0, 0.1, 0), spread=(0.35, 0.05, 0.35), speed=0.12)])


@fx('kick', 'earth thrown back by a kick-off')
def kick():
    out = [puff(f'dust{side}', x, 0, z, t, k, 0, 0.25, 14) for side, x, z, t, k in (('r', 0.0, -0.35, 0, 0.9), ('l', 0.20, -0.95, 1, 0.8), ('r', -0.16, -1.60, 3, 0.62))]                      # one after the other, farther and farther back
    return dict(looks=[out], dust=[soil(30, pos=(0, 0.15, -0.35), spread=(0.25, 0.12, 0.25), speed=0.2), grass(14, pos=(0, 0.15, -0.35), spread=(0.25, 0.1, 0.25), speed=0.2)])


@fx('wrist', 'thin violet lightning wound round a wrist, one flicker')
def wrist():
    return dict(looks=[[glyph([(0, dict(p=f'wrist_{i}', s=0.40, at=(0, 0, 0.16)))], 2, bb='center', tags=('rlk_st_wrist',))] for i in range(8)])     # before the arm, seen from anywhere


def rage(s):
    """the forks of the blast, small: right before the lens their threads stay thin. One tick a whole one, then what is left of it"""
    return dict(looks=[[glyph([(0, dict(p=f'crack_{i % 2}', s=s * k)), (1, dict(p='crack_2'))], 2 + i % 2, bb='center', roll=a)] for i, (a, k) in enumerate(((0, 1), (25, 0.9), (-70, 0.8), (160, 0.95), (95, 0.85), (-35, 1.1)))])


fx('rage', 'lightning that rages at a hand right before the lens')(lambda: rage(0.62))
fx('rage_out', 'the same, half as far again: just before it breaks out')(lambda: rage(1.0))


@fx('blast', 'the explosion at the fingertips, out of a white picture of two ticks: lightning strikes out three times, another way each time, then smoke, earth and grass')
def blast():
    out = [glyph([(0, dict(p=None, s=0.8, at=(0, 0, 0.1))), (2, dict(p='spot'))], 3, bb='center'),
           glyph([(0, dict(p=None, s=4.2, at=(0, 0, 0.12))), (2, dict(p='crack_0')), (3, dict(p='crack_1', s=4.4)), (4, dict(p='crack_2', s=4.6))], 6, bb='center')]
    for i, (side, t, x, y, k) in enumerate((('r', 2, 0.0, 0.0, 1.0), ('l', 3, 0.62, 0.30, 0.8), ('r', 3, -0.55, 0.42, 0.85), ('l', 4, 0.10, 0.85, 0.7))):      # one billow after the other, up and apart
        go = lambda u: dict(at=(x * u, y * u + 0.12 * u, -0.05 * i))
        q = f'smoke{side}'
        out.append(glyph([(0, dict(p=None, s=0.7 * k, **go(0.2))), (t, dict(p=q + '_0')), (5, dict(p=q + '_1', s=1.9 * k, **go(0.8))), (9, dict(p=q + '_2', s=2.5 * k, a=0.88, **go(1.15))), (13, dict(p=q + '_3', s=2.9 * k, a=0.6, **go(1.4))), (17, dict(s=3.1 * k, a=0.1, **go(1.6)))], 17, bb='center'))
    return dict(looks=[out], dust=[soil(14, pos=(0, -0.6, 0), spread=(0.5, 0.2, 0.5), speed=0.35), grass(14, pos=(0, -0.6, 0), spread=(0.6, 0.2, 0.6), speed=0.3)])


@fx('smoke', 'a zombie goes up in dark smoke')
def smoke():
    out = []
    for i, (side, x, y, k) in enumerate((('r', 0.10, 0.42, 1.0), ('l', -0.14, 0.92, 1.1), ('l', 0.12, 1.36, 1.0), ('r', -0.06, 1.78, 0.8))):       # over the whole body, a little before it: take the body away at tick 3
        go = lambda u, up: dict(at=(x * (1 + 1.6 * u), up, 0.50 + 0.02 * i))
        q = f'smoke{side}'
        out.append(glyph([(0, dict(p=q + '_0', s=1.0 * k, **go(0, 0))), (2, dict(p=q + '_1', s=1.75 * k, **go(0, 0.04))), (6, dict(p=q + '_2', s=1.95 * k, a=0.9, **go(0.5, 0.35))), (9, dict(p=q + '_3', s=2.1 * k, a=0.65, **go(0.8, 0.70))), (13, dict(s=2.2 * k, a=0.1, **go(1, 1.05)))], 13, pos=(0, y, 0), bb='vertical'))
    return out


@fx('far_light', 'the faint violet glow at the end of the road')
def far_light():
    k = {90 * i + 45 * j: dict(a=(0.72, 0.92, 0.68, 0.86)[(2 * i + j) % 4]) for i in range(10) for j in (1, 2)}                    # it breathes
    for t in (38, 42, 247, 251, 253, 519, 713, 717):          # and now and then something flares up inside, for a tick or two
        k[t], k[t + 1 + t % 2] = dict(p='far_1'), dict(p='far_0')
    keys, a = [(0, dict(p='far_0', s=(92, 46), a=0.74))], 0.74
    for t in sorted(k):                                       # (a key without its own opacity takes the one of the moment)
        nxt = next((u, k[u]['a']) for u in sorted(k) if u >= t and 'a' in k[u])
        a += (nxt[1] - a) * (t - keys[-1][0]) / max(1, nxt[0] - keys[-1][0])
        keys.append((t, {**k[t], 'a': a}))
    return [glyph(keys, 900, pos=(0, 22.9, 0), bb='vertical', view=8, tags=(FAR,))]


@fx('far_light_off', 'the glow goes out')
def far_light_off():
    return dict(before=[f'kill @e[type=minecraft:text_display,tag={FAR}]'])


@fx('petals', '홍련 turns into petals: the effect of her own fight, and where her body stood a cloud of small petals that the wind takes')
def petals():
    k = 'rlk:boss/scarlet/fx/'
    return dict(before=[f'execute rotated ~ 0 positioned ~ ~0.95 ~ run function {k}p/ghost_burst', f'execute positioned ~ ~1.1 ~ run function {k}p/petal_burst {{r:18}}', f'execute rotated ~ 0 positioned ~ ~1 ~ run function {k}p/petals_drift', f'function {k}snd/petal_break'],
                dust=[Dust('cherry_leaves', 60, pos=(0, 1.0, 0), spread=(0.17, 0.42, 0.17), **LEAVES)])


@fx('step_water', 'the small splash of a step in shallow water')
def step_water():
    return dict(looks=[[glyph([(0, dict(p='ring_0', s=0.25, a=0.95, at=(0, 0.04, 0))), (6, dict(p='ring_1', s=0.8, a=0.8)), (14, dict(p='ring_2', s=1.25, a=0.1))], 14, flat=True)]], dust=[splash_of(8, pos=(0, 0.08, 0), spread=(0.12, 0.02, 0.12), speed=0.1)])
@fx('leap_water', 'water thrown back by a kick-off out of shallow water')
def leap_water():
    back = lambda w, h: dict(s=(w, h), at=(0.1 - w / 2, h / 2 - 0.04, 0))                                                       # low and lying back along their way; its low end under the foot
    return dict(looks=[[glyph([(0, dict(p='ring_0', s=0.35, a=0.95, at=(0, 0.04, 0))), (5, dict(p='ring_1', s=1.15, a=0.85)), (16, dict(p='ring_2', s=2.1, a=0.1))], 16, flat=True),
                        glyph([(0, dict(p='foam_0', s=(0.45, 0.8), a=0.85, at=(0, 0.035, -0.3))), (3, dict(p='foam_1', s=(0.8, 1.6), a=0.8, at=(0, 0.035, -0.6))), (13, dict(s=(1.2, 2.3), a=0.1, at=(0, 0.035, -0.75)))], 13, flat=True),
                        glyph([(0, dict(p='wallr_0', **back(0.9, 0.34))), (1, dict(p='wallr_1', **back(1.3, 0.56))), (3, dict(p='wallr_2', a=0.9, **back(1.6, 0.6))), (5, dict(p='wallr_3', a=0.75, **back(1.85, 0.55))), (9, dict(a=0.1, **back(2.05, 0.36)))], 9, bb='vertical', view=3)]])


# The scenes of the fight, e and i have a file for each of their makers: tools/op_fx/effects_<part>.py (`from .effects import *` and what they need of card, mesh, paint; pictures of their own with paint.pic /
# paint.many in the same file, after paint.block(<the part's own first character>)). Every name there begins with <part>_ (c1_, f2_ …).
BLOCKS = {'c1': 0xE200, 'c2': 0xE300, 'c3': 0xE400, 'c5': 0xE500, 'e': 0xE600, 'f1': 0xE700, 'f2': 0xE800, 'h1': 0xE900, 'h2': 0xEA00, 'i': 0xEB00, 'j': 0xEC00}
for _n in BLOCKS:
    if __import__('pathlib').Path(__file__).with_name(f'effects_{_n}.py').exists():
        try:
            __import__(f'{__package__}.effects_{_n}')
        except Exception as _e:                               # (a trial goes on without the file that does not load)
            if not __import__('os').environ.get('RLK_DRAFT'):
                raise
            print(f'note: tools/op_fx/effects_{_n}.py does not load: {_e!r}', file=__import__('sys').stderr)
