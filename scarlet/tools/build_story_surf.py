#!/usr/bin/env python3
"""build_story_surf.py: what one sees of 일심정토, the place of 라이덴 (the arena rd_plane): sky, stars, vortex, mist and the water that mirrors them.

    python3 tools/build_story_surf.py [--datapack .] [--resourcepack <RP>]

It is one box round the whole arena (an item display, seen from inside), painted by the item shader from tools/op_surf.glsl by the direction one looks in: no
block, no edge and no step is in it. The box carries the mark of its tint (tools/scarlet_item.vsh); its texture is a sheet of numbers for the shader (silk of the
vortex, clouds, the net of light on the ground), which this file paints.
And two cards one looks into, painted by the same shader file (op_card): rlk:op/rift, a tear in the air (3.4 x 3.8 blocks at that scale; tools/op_fx/effects.py opens
and shuts it), and rlk:op/gate, the vortex between the pillars of the gate (7.0 x 7.8). Both show from both sides. The colour of their custom_model_data is the mark and the clock
(tools/scarlet_item.vsh); without one the tear stands open and the vortex turns.
And the mirror images of the bodies on the water: two grains in the hip of each (rlk:op/mirror), which go and turn with it and which the shader spreads over the water.
Datapack: rlk:story/surf/{ensure,clear}, called every tick by rlk:field/sky/tick (tools/build_field.py) while a player is in the box of the arena, and the functions these call;
story/surf/gate_go, once, as the displays of the vortex when the way through the gate opens (tools/field_door.py).
Resource pack: the sheet, models and items rlk:op/{place,rift,gate,mirror,mirror_leg}, the line of the sheet in the items atlas, the shaders, and the blocks of the place without a picture: they are glass, so no
camera is stopped by them, and the water lies a hair under the top of the floor, so the game's own shadows lie on it (their picture is ours: a soft one)."""
import argparse
import json
import sys
from pathlib import Path

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent))
import mboss_arena_rd_plane as P  # noqa: E402

HERE = Path(__file__).resolve().parent
NAME = 'rlk:op/place'
TINT = 0x00FAFA                                 # the mark: green 250, blue 250
MIRROR = (0x00FAF6, 0x80FAF6)                   # the marks of the two halves of a mirror image, + who it is in red
CARDS = {'rift': 0xFFFAF2, 'gate': 0x00FAFE}    # the cards as they stand: a tear that is open, a vortex that turns
# who is mirrored: the display that is the hip (the player's rigs have none: there it is the right leg, which hangs an eighth of a block beside), the item, who it is for the shader (op_figure)
HIPS = {'actor': ('524c4b4d-4349-4e45-8000-000000000006', 'mirror_leg', 0), 'avatar': ('524c4b50-4d52-4947-8000-000000000006', 'mirror_leg', 0),
        'hr': ('524c4b4d-4852-4400-8000-000000000000', 'mirror', 1), 'rd': ('524c4b4d-5242-4100-8000-000000000000', 'mirror', 2)}
UID = (1380731727, 1346454605, 1)               # [I;…,0]: the box. Another box (its numbers changed) takes the next last number: an old one is then thrown out
WATER = P.CY - .005                             # the water. It is seen from above only: a camera that dips under it sees the figures through it
DEEP, TOP = P.Y0 + .005, P.CY + 99              # the ground and the ceiling of the box
SPAWN_Y = 330                                   # above the world: there the game asks no chunk section whether the display may be seen
TAU = 6.283185307179586


# ------------------------------------------------------------------------------------------------ the functions

def box():
    """the display: its unit cube onto the box of the arena, a little inside the arena's edge: what lies beyond is never seen"""
    size, mid = [], []
    for a, b in ((P.X0 + .1, P.X1 + .9), (DEEP, TOP), (P.Z0 + .1, P.Z1 + .9)):
        size.append(b - a)
        mid.append((a + b) / 2)
    at = (P.CX + .5, SPAWN_Y, P.CZ + .5)
    move = ','.join(f'{m - o:.4f}f' for m, o in zip(mid, at))
    return (f'summon minecraft:item_display {at[0]} {at[1]} {at[2]} {{UUID:[I;{",".join(map(str, UID))},0],Tags:["rlk_room","rlk_st_surf"],'
            f'item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{NAME}"}}}},item_display:"none",view_range:8f,width:0f,height:0f,'
            f'brightness:{{sky:15,block:15}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[{move}],'
            f'scale:[{",".join(f"{s:.4f}f" for s in size)}]}}}}')


def uid(*i):
    i = [v & 0xffffffff for v in i]
    return f'{i[0]:08x}-{i[1] >> 16:04x}-{i[1] & 0xffff:04x}-{i[2] >> 16:04x}-{i[2] & 0xffff:04x}{i[3]:08x}'


def mirror(k, name):
    """the mirror image of one body (every tick): its display stands where the hip's stands and takes over every new pose of it, so it moves as the hip does"""
    hip, item, who = HIPS[name]
    ids = (*UID[:2], 2, k)
    me, st = uid(*ids), 'storage rlk:surf'
    follow = [f'execute at {hip} run tp {me} ~ ~ ~ ~ ~'] if name != 'avatar' else [
        '# in play the parts of the avatar ride it (char/motion/ride): so does this one, or it would run ahead of the feet on the screen',
        'scoreboard players set #surfRide field 0',
        f'execute as {hip} on vehicle run scoreboard players set #surfRide field 1',
        f'execute if score #surfRide field matches 0 at {hip} run tp {me} ~ ~ ~ ~ ~',
        f'execute if score #surfRide field matches 1 as {hip} on vehicle run ride {me} mount @s',
        f'execute if score #surfRide field matches 1 at {hip} run rotate {me} ~ ~']
    return [f'execute unless entity {me} run data remove {st} last.{name}',
            f'execute unless entity {me} at {hip} run summon minecraft:item_display ~ ~ ~ {{UUID:[I;{",".join(map(str, ids))}],Tags:["rlk_room","rlk_st_mirror"],'
            f'item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"rlk:op/{item}","minecraft:custom_model_data":{{colors:[{",".join(str(who * 65536 + m) for m in MIRROR)}]}}}}}},'
            f'item_display:"none",view_range:0f,width:0f,height:0f,brightness:{{sky:15,block:15}}}}',
            *follow,
            f'data modify {st} hip set from entity {hip}',
            f'data modify {st} now set value {{start_interpolation:0}}',
            *(f'data modify {st} now.{x} set from {st} hip.{x}' for x in ('transformation', 'interpolation_duration', 'teleport_duration', 'view_range')),
            f'execute store success score #surfNew field run data modify {st} last.{name} set from {st} now',
            f'execute if score #surfNew field matches 1 run data modify entity {me} {{}} merge from {st} now']


def functions():
    h = '# GENERATED by tools/build_story_surf.py. '
    box_id = uid(*UID, 0)
    return {
        **{f'mirror_{n}': [h + f'The mirror image on the water of 라이덴\'s 일심정토: {n}.', *mirror(k, n)] for k, n in enumerate(HIPS)},
        'ensure': [h + 'The sky and the water of 라이덴\'s 일심정토 stand (every tick while a player is there; rlk:field/sky/tick).',
                   'scoreboard players set #opSurf field 1',
                   '# petals drift low over the water, few and slow (#fcT field: the ticks of a second, rlk:field/sky/tick); not in a scene, where they would fall right before the lens',
                   f'execute if score #fcT field matches 7 unless score #stOn st matches 1 at @a[x={P.X0},y=190,z={P.Z0},dx={P.X1 - P.X0},dy=60,dz={P.Z1 - P.Z0},limit=1] run '
                   f'particle minecraft:cherry_leaves ~ {P.CY + 1.4:.1f} ~ 12 0.6 12 0 3 force',
                   '# the ground, should it not be there (the job that builds it gives up when its chunks come late): once a second',
                   *(f'execute if score #fcT field matches 3 unless block {" ".join(map(str, P.SENTINEL[0]))} {P.GLASS} run function rlk:mboss/ar/rd_plane/{x}'
                     for x in ('fl_on', 'ensure')),
                   '# whoever stands on the water is seen in it',
                   *(x for k, (n, (hip, _i, _w)) in enumerate(HIPS.items()) for x in (f'execute if entity {hip} run function rlk:story/surf/mirror_{n}',
                                                                                    f'execute unless entity {hip} run kill {uid(*UID[:2], 2, k)}')),
                   f'execute if entity {box_id} run return 1',
                   f'execute unless loaded {P.CX} {P.CY} {P.CZ} run return fail',
                   'kill @e[type=minecraft:item_display,tag=rlk_st_surf]',
                   box()],
        'clear': [h + 'Nobody is in 일심정토 any more.',
                  'scoreboard players set #opSurf field 0',
                  'kill @e[type=minecraft:item_display,tag=rlk_st_surf]',
                  'kill @e[type=minecraft:item_display,tag=rlk_st_mirror]'],
        'gate_go': [h + 'As the displays of the vortex in the gate (rlk:op/gate), once: from this tick on it goes, in 50 ticks it is drawn into its middle.',
                    '# (red = one more than the tick, game time mod 240; green 250, blue 254. After 200 ticks that clock starts again: kill them before. Adding nothing to the time of day tells the client what tick it is)',
                    'time of minecraft:overworld add 0',
                    'execute store result score #surfGo field run time query gametime',
                    'scoreboard players set #surfGoK field 240',
                    'scoreboard players operation #surfGo field %= #surfGoK field',
                    'scoreboard players set #surfGoK field 65536',
                    'scoreboard players operation #surfGo field *= #surfGoK field',
                    f'scoreboard players add #surfGo field {0x010000 + CARDS["gate"]}',
                    'data modify entity @s item.components."minecraft:custom_model_data" set value {colors:[0]}',
                    'execute store result entity @s item.components."minecraft:custom_model_data".colors[0] int 1 run scoreboard players get #surfGo field']}


# ------------------------------------------------------------------------------------------------ the sheet

def sheet():
    import numpy as np
    from PIL import Image

    def noise(n, nx, ny, seed, dx=0.):
        """noise of soft waves that repeats at the edges: nx x ny cells on n x n pixels, moved by dx tiles (about -.7 .. .7)"""
        g = np.random.default_rng(seed).random((ny, nx)) * TAU
        y, x = np.mgrid[0:n, 0:n]
        x, y = ((x + .5) / n + dx) * nx, (y + .5) / n * ny
        i, j = np.floor(x).astype(int), np.floor(y).astype(int)
        fx, fy = x - i, y - j
        u, v = (f * f * f * (f * (f * 6 - 15) + 10) for f in (fx, fy))

        def at(a, b):
            t = g[(j + b) % ny, (i + a) % nx]
            return np.cos(t) * (fx - a) + np.sin(t) * (fy - b)
        return (at(0, 0) * (1 - u) + at(1, 0) * u) * (1 - v) + (at(0, 1) * (1 - u) + at(1, 1) * u) * v

    def many(n, cells, seed, fall=.55, dx=0.):
        return sum(fall ** q * noise(n, nx, ny, seed + 17 * q, dx) for q, (nx, ny) in enumerate(cells)) / sum(fall ** q for q in range(len(cells)))

    def level(v, lo=1., hi=99.):
        a, b = np.percentile(v, [lo, hi])
        return np.clip((v - a) / (b - a), 0, 1)

    def silk(n=512):
        """the stuff of the vortex's arms, x across them (once round), y along them. red: broad strands, green: fine threads, blue: a slow bend"""
        w = .055 * many(n, [(3, 2), (6, 4), (12, 8)], 5) + .012 * many(n, [(10, 6), (20, 12)], 9)
        r = many(n, [(8, 2), (16, 4), (32, 7), (64, 12), (128, 20)], 21, .62, w)
        ridge = 1 - np.abs(level(many(n, [(22, 2), (44, 3), (88, 5), (150, 8)], 43, .72, w * 1.2), .5, 99.5) * 2 - 1)
        g = ridge ** 2.2 * (.35 + .65 * level(many(n, [(6, 3), (12, 6)], 77, .55, w)))
        return level(r), level(g, 1, 99.3), level(many(n, [(2, 1), (4, 2), (6, 3)], 91), 0, 100)

    def clouds(n=256):
        w = .10 * many(n, [(3, 3), (6, 6)], 4)
        return level(many(n, [(2, 2), (4, 4), (8, 8), (16, 16), (32, 32)], 33, .55, w)), level(many(n, [(3, 6), (6, 12), (12, 24), (24, 44)], 61, .55, w))

    def net(n=256, m=2048):
        """the light on the ground under small waves, as it really comes about: rays through a rough surface that repeats, counted where they land"""
        r = np.random.default_rng(11)
        y, x = np.mgrid[0:m, 0:m] / m
        dx = dy = 0.
        for _ in range(46):
            q, w = 3 + 13 * r.random() ** 1.3, r.random() * TAU
            kx, ky = round(q * np.cos(w)), round(q * np.sin(w))
            k = np.hypot(kx, ky)
            g = .0052 * k ** -.35 * np.cos(TAU * (kx * x + ky * y) + r.random() * TAU)
            dx, dy = dx + g * kx / k, dy + g * ky / k
        px, py = ((x + dx) * n).ravel(), ((y + dy) * n).ravel()
        i, j = np.floor(px).astype(int), np.floor(py).astype(int)
        o = np.zeros(n * n)
        for a, wa in ((0, 1 - px + i), (1, px - i)):
            for c, wc in ((0, 1 - py + j), (1, py - j)):
                o += np.bincount(((j + c) % n) * n + (i + a) % n, wa * wc, n * n)
        return np.clip((o.reshape(n, n) * n * n / m / m - .35) / 3.2, 0, 1) ** .8
    im = np.zeros((512, 768, 3))
    im[:, :512] = np.stack(silk(), -1)
    im[:256, 512:, :2] = np.stack(clouds(), -1)
    im[256:, 512:, 0] = net()
    im[256:, 512:, 1], im[256:, 512:, 2] = np.mgrid[0:256, 0:256][::-1] / 255               # the cards (rift, gate) show this square: its texels tell their own column and row
    return Image.fromarray((im * 255).round().astype(np.uint8), 'RGB')


def shadow(n=64):
    """what lies under every body of the map: dark at the feet, gone at its rim. The game's own is a flat disc with a hard edge, and the pale water shows it up"""
    import numpy as np
    from PIL import Image
    y, x = (np.mgrid[0:n, 0:n] + .5) / n * 2 - 1
    r = np.clip((np.hypot(x, y) - .1) / .9, 0, 1)
    a = (255 * (1 - r * r * (3 - 2 * r))).round().astype(np.uint8)
    return Image.fromarray(np.stack([a * 0, a], -1), 'LA')


# ------------------------------------------------------------------------------------------------ the resource pack

def write(path, text):
    if not path.exists() or path.read_text(encoding='utf-8') != text:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding='utf-8')


def resource_pack(rp):
    def js(rel, obj):
        write(rp / 'assets' / rel, json.dumps(obj, separators=(',', ':')) + '\n')
    path = rp / 'assets/rlk/textures/op/place.png'
    path.parent.mkdir(parents=True, exist_ok=True)
    sheet().save(path, optimize=True)
    path = rp / 'assets/minecraft/textures/misc/shadow.png'
    path.parent.mkdir(parents=True, exist_ok=True)
    shadow().save(path, optimize=True)
    js('minecraft/textures/misc/shadow.png.mcmeta', {'texture': {'blur': True, 'clamp': True}})
    # every face shows a corner of the sheet's first texel: so the shader finds the sheet in the atlas. The faces look inwards: from outside nothing is there
    uv, y = [.25 / 48, .25 / 32, .75 / 48, .75 / 32], 16 * (WATER - DEEP) / (TOP - DEEP)
    js('rlk/models/item/op/place.json', {'ambientocclusion': False, 'textures': {'s': NAME, 'particle': NAME}, 'elements': [
        {'from': a, 'to': b, 'shade': False, 'faces': {f: {'uv': uv, 'texture': '#s', 'tintindex': 0}}} for f, a, b in (
            ('up', [0, y, 0], [16, y, 16]), ('up', [0, 0, 0], [16, 0, 16]), ('down', [0, 16, 0], [16, 16, 16]), ('south', [0, 0, 0], [16, 16, 0]),
            ('north', [0, 0, 16], [16, 16, 16]), ('east', [0, 0, 0], [0, 16, 16]), ('west', [16, 0, 0], [16, 16, 16]))]})
    # a card shows the square of the sheet the net of light is in, from the middle of its first texel to the middle of its last one: the shader reads in it where it is
    a, b = [.5 + 512, .5 + 256], [255.5 + 512, 255.5 + 256]
    (u, v), (p, q) = ([round(c[0] / 48, 6), round(c[1] / 32, 6)] for c in (a, b))
    js('rlk/models/item/op/card.json', {'ambientocclusion': False, 'textures': {'s': NAME, 'particle': NAME}, 'elements': [{'from': [0, 0, 8], 'to': [16, 16, 8], 'shade': False, 'faces': {
        'south': {'uv': [u, v, p, q], 'texture': '#s', 'tintindex': 0}, 'north': {'uv': [p, v, u, q], 'texture': '#s', 'tintindex': 0}}}]})
    for name, value in CARDS.items():
        js(f'rlk/items/op/{name}.json', {'model': {'type': 'minecraft:model', 'model': 'rlk:item/op/card', 'tints': [{'type': 'minecraft:custom_model_data', 'index': 0, 'default': value}]}})
    # the mirror images: two grains in the hip, one for each half, on them the first texel of the sheet. The right leg's hang 2 pixels to the side (the game turns a display's model round: there it is -x)
    for name, x in (('mirror', 8), ('mirror_leg', 6)):
        js(f'rlk/models/item/op/{name}.json', {'ambientocclusion': False, 'textures': {'s': NAME, 'particle': NAME}, 'elements': [
            {'from': [x, 8, 8], 'to': [x + .02, 8.02, 8], 'shade': False, 'faces': {'south': {'uv': uv, 'texture': '#s', 'tintindex': k}}} for k in range(2)]})
        js(f'rlk/items/op/{name}.json', {'model': {'type': 'minecraft:model', 'model': f'rlk:item/op/{name}', 'tints': [{'type': 'minecraft:custom_model_data', 'index': k, 'default': m} for k, m in enumerate(MIRROR)]}})
    js('rlk/items/op/place.json', {'model': {'type': 'minecraft:model', 'model': 'rlk:item/op/place', 'tints': [{'type': 'minecraft:constant', 'value': TINT}]}})
    atlas = rp / 'assets/minecraft/atlases/items.json'
    a = json.loads(atlas.read_text(encoding='utf-8'))
    if NAME not in {s.get('sprite', s.get('resource')) for s in a['sources']}:
        a['sources'].append({'type': 'minecraft:single', 'resource': NAME})
        write(atlas, json.dumps(a, indent=2) + '\n')
    js('rlk/models/block/op/none.json', {'textures': {'particle': 'minecraft:block/light_blue_concrete_powder'}})
    js(f'minecraft/blockstates/{P.GLASS.split(":")[1]}.json', {'variants': {'': {'model': 'rlk:block/op/none'}}})
    write(rp / 'assets/rlk/shaders/include/op_surf.glsl', (HERE / 'op_surf.glsl').read_text(encoding='utf-8'))
    for x in ('vsh', 'fsh'):                    # (as tools/build_scarlet_rig.mjs writes them)
        write(rp / f'assets/minecraft/shaders/core/item.{x}', (HERE / f'scarlet_item.{x}').read_text(encoding='utf-8').rstrip())


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--datapack', type=Path, default=HERE.parent)
    ap.add_argument('--resourcepack', type=Path)
    a = ap.parse_args()
    todo = functions()
    for name, lines in todo.items():
        write(a.datapack / f'data/rlk/function/story/surf/{name}.mcfunction', '\n'.join(lines) + '\n')
    if a.resourcepack:
        resource_pack(a.resourcepack)
    print(f'story surf: {len(todo)} functions' + (', the box, the cards, the mirror images, their sheet and the shaders' if a.resourcepack else ''))


if __name__ == '__main__':
    main()
