#!/usr/bin/env python3
"""field_preview.py: preview images of the generated map (no game client here): a top-down colour map with the zones and
oblique / eye-level views ray-marched over the block grid the generators produce (the valley's structure templates in
data/rlk/structure/field + the arena theme's layout in a look). numpy + Pillow (dev tool, not part of the pack).

    python3 tools/field_preview.py <out dir> [--look moon|crimson|dark] [--only top,z0,...] [--night | --tod <time of day>]

Each eye-level view is drawn at the hour the player sees there (rlk:field/sky: field_terrain.sky_clock of the place it shows:
a bright day at the spawn, sunset in Z4, dusk on the approach, the new-moon midnight in the arena, the look's crimson / black
sky); the overview views (aerial, seam_high) in daylight. --night / --tod force one hour on every view. Light: the sky light
(15 x the vanilla day timeline's sky_light_factor, tinted by its sky_light_color) and, where the sky light is low, the block
light of the map's light blocks / froglights (the flood of tools/field_check.py), warm; a rough stand-in for the game's
lighting (no sky occlusion, no smooth lighting).
"""
import math
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

TOOLS = Path(__file__).resolve().parent
ROOT = TOOLS.parent
sys.path.insert(0, str(TOOLS))
sys.dont_write_bytecode = True
import field_nbt as N  # noqa: E402
import field_terrain as T  # noqa: E402

Y0, Y1 = 196, 251

COL = [('pink_petals', (120, 132, 160)), ('verdant_froglight', (255, 190, 104)), ('copper_grate', (120, 132, 160)),
       ('water', (38, 62, 140)), ('short_dry_grass', (190, 180, 140)), ('tall_dry_grass', (200, 190, 150)),
       ('grass_block', (86, 140, 56)), ('cherry_leaves', (232, 168, 200)), ('birch_leaves', (112, 158, 72)),
       ('spruce_leaves', (46, 78, 52)), ('dark_oak_leaves', (44, 92, 34)), ('flowering_azalea', (120, 130, 80)),
       ('azalea_leaves', (88, 124, 52)), ('leaves', (62, 118, 42)),
       ('birch_log', (212, 208, 196)), ('cherry_log', (66, 38, 48)), ('spruce_log', (60, 42, 28)), ('dark_oak_log', (55, 40, 25)),
       ('log', (100, 75, 45)), ('short_grass', (104, 160, 66)), ('tall_grass', (104, 160, 66)), ('fern', (78, 132, 58)),
       ('bush', (78, 128, 52)), ('firefly_bush', (90, 110, 60)), ('gravel', (130, 126, 122)), ('coarse_dirt', (112, 82, 58)),
       ('rooted_dirt', (138, 102, 78)), ('dirt_path', (148, 120, 70)), ('podzol', (98, 68, 34)), ('dirt', (126, 92, 62)),
       ('mud_bricks', (140, 105, 80)), ('packed_mud', (150, 110, 80)), ('mud', (66, 58, 58)),
       ('mossy_cobblestone', (98, 118, 88)), ('mossy_stone', (108, 122, 98)), ('cobbled_deepslate', (72, 72, 78)),
       ('deepslate_tile', (60, 60, 66)), ('deepslate', (76, 76, 82)), ('cobblestone', (118, 118, 118)), ('polished_andesite', (140, 142, 142)),
       ('andesite', (134, 134, 134)), ('polished_tuff', (110, 112, 104)), ('tuff', (106, 108, 98)), ('chiseled_stone', (120, 120, 118)),
       ('stone_brick', (118, 118, 116)), ('stone', (124, 124, 124)), ('pale_moss_carpet', (176, 182, 168)),
       ('pale_moss', (168, 176, 158)), ('moss_carpet', (88, 122, 44)), ('moss', (84, 118, 44)), ('mycelium', (112, 98, 112)),
       ('crimson_nylium', (148, 28, 40)), ('crimson_roots', (160, 30, 46)), ('nether_wart_block', (118, 14, 14)),
       ('dandelion', (240, 220, 40)), ('poppy', (210, 40, 40)), ('oxeye', (235, 235, 225)), ('azure', (200, 210, 235)),
       ('cornflower', (80, 110, 220)), ('wildflowers', (236, 214, 110)), ('leaf_litter', (150, 110, 60)), ('bamboo_block', (170, 160, 70)),
       ('bamboo', (108, 158, 58)), ('lily_pad', (40, 110, 40)), ('dripleaf', (70, 140, 50)), ('froglight', (240, 200, 120)),
       ('lantern', (255, 190, 90)), ('slab', (110, 110, 112)), ('stairs', (120, 120, 120)), ('wall', (118, 118, 118)),
       ('iron_bars', (110, 110, 110)), ('clay', (160, 165, 180)), ('snow', (245, 245, 250)), ('concrete', (210, 210, 210)),
       ('terracotta', (120, 90, 80)), ('planks', (150, 120, 75))]
CLEAR = ('air', 'barrier', 'light', 'structure_void')
PLANTS = ('pink_petals', 'short_grass', 'tall_grass', 'fern', 'dandelion', 'poppy', 'oxeye', 'azure', 'cornflower', 'wildflowers', 'leaf_litter',
          'dry_grass', 'crimson_roots', 'moss_carpet', 'pale_moss_carpet', 'bush', 'lily_pad')


def colour(name):
    n = name.split(':')[-1].split('[')[0]
    for k, c in COL:
        if k in n:
            if k == 'pink_petals':
                return (200, 40, 40) if 'facing=south' in name or 'facing=west' in name else c
            if 'white_concrete' in n:
                return (236, 236, 232)
            if 'light_gray' in n:
                return (180, 180, 176)
            if 'pink' in n:
                return (236, 150, 176)
            if 'black' in n:
                return (24, 24, 28)
            return c
    return (255, 0, 255)


class Grid:
    def __init__(self, x0, z0, x1, z1):
        self.x0, self.z0 = x0, z0
        self.a = np.zeros((x1 - x0 + 1, Y1 - Y0 + 1, z1 - z0 + 1), np.int32)
        self.names = ['minecraft:air']
        self.idx = {'minecraft:air': 0}
        g = self.id('minecraft:grass_block')
        d = self.id('minecraft:dirt')
        s = self.id('minecraft:stone')
        self.a[:, :200 - Y0, :] = s
        self.a[:, 197 - Y0:200 - Y0, :] = d
        self.a[:, 200 - Y0, :] = g

    def id(self, b):
        k = self.idx.get(b)
        if k is None:
            k = self.idx[b] = len(self.names)
            self.names.append(b)
        return k

    def set(self, x, y, z, b):
        i, j, k = x - self.x0, y - Y0, z - self.z0
        if 0 <= i < self.a.shape[0] and 0 <= j < self.a.shape[1] and 0 <= k < self.a.shape[2]:
            self.a[i, j, k] = self.id(b)

    def lut(self):
        out = np.zeros((len(self.names), 5), np.int32)
        for i, nm in enumerate(self.names):
            n = nm.split(':')[-1].split('[')[0]
            out[i, :3] = colour(nm)
            out[i, 3] = 0 if n in CLEAR else 1
            out[i, 4] = 1 if any(p in n for p in PLANTS) or (n == 'bamboo') else 0
        return out


def load(look='moon', box=None):
    import mboss_arena_hr_field as A
    x0, z0, x1, z1 = box or (780, -180, 1000, 700)
    g = Grid(x0, z0, x1, z1)
    for p in sorted((ROOT / 'data/rlk/structure/field').glob('*.nbt')):
        t = N.loads(p.read_bytes())
        # the origin from the piece name is not stored: the generator's build step functions place them; read those
        PL[p.stem] = t
    for f in sorted((ROOT / 'data/rlk/function/field/build/s').glob('*.mcfunction')):
        for line in f.read_text().splitlines():
            if line.startswith('fill ') and line.endswith('minecraft:air strict'):
                a = line.split()
                for x in range(int(a[1]), int(a[4]) + 1):
                    for z in range(int(a[3]), int(a[6]) + 1):
                        if x0 <= x <= x1 and z0 <= z <= z1:
                            g.a[x - x0, int(a[2]) - Y0:, z - z0] = 0
            if line.startswith('place template '):
                a = line.split()
                name = a[2].split('/')[-1]
                ox, oy, oz = int(a[3]), int(a[4]), int(a[5])
                t = PL[name]
                pal = []
                for e in t['palette']:
                    props = e.get('properties')
                    pal.append(e['id'] + ('[' + ','.join(f'{k}={v}' for k, v in props.items()) + ']' if props else ''))
                ids = [g.id(b) for b in pal]
                for bl in t['blocks']:
                    x, y, z = bl['pos']
                    g.set(ox + x, oy + y, oz + z, pal[bl['state']])
    bx0, bz0, bx1, bz1 = T.ARENA_BOX
    lay = A.arena_layout(look)
    for x in range(max(bx0, x0), min(bx1, x1) + 1):
        for z in range(max(bz0, z0), min(bz1, z1) + 1):
            g.a[x - x0, 190 - Y0 if 190 >= Y0 else 0:, z - z0] = 0
    for (x, y, z), b in lay.items():
        g.set(x, y, z, b)
    return g


PL = {}


def topdown(g, path, scale=2, labels=True):
    a = g.a
    nx, ny, nz = a.shape
    lut = g.lut()
    solid = lut[a, 3] > 0
    # the highest solid cell per column
    idx = np.where(solid.any(axis=1), ny - 1 - np.argmax(solid[:, ::-1, :], axis=1), 0)
    top = np.take_along_axis(a, idx[:, None, :], axis=1)[:, 0, :]
    col = lut[top, :3].astype(float)
    h = idx.astype(float)
    shade = np.ones_like(h)
    shade[:, 1:] += (h[:, 1:] - h[:, :-1]) * 0.06
    shade[1:, :] += (h[1:, :] - h[:-1, :]) * 0.03
    shade = np.clip(shade, 0.55, 1.35)
    img = np.clip(col * shade[..., None] * (0.75 + 0.25 * np.clip((h - 4) / 40, 0, 1))[..., None], 0, 255).astype(np.uint8)
    img = np.transpose(img, (1, 0, 2))
    im = Image.fromarray(img).resize((img.shape[1] * scale, img.shape[0] * scale), Image.NEAREST)
    if labels:
        d = ImageDraw.Draw(im)
        for zn, cx, cz, r, amp in T.DISCS:
            px, pz = (cx - g.x0) * scale, (cz - g.z0) * scale
            d.ellipse((px - r * scale, pz - r * scale, px + r * scale, pz + r * scale), outline=(255, 255, 255))
            d.text((px + r * scale + 4, pz - 6), f'Z{zn}', fill=(255, 255, 255))
        for n in T.GATE_STYLE:
            bx = T.gate_box(n)
            d.rectangle(((bx[0] - g.x0) * scale, (bx[2] - g.z0) * scale, (bx[3] - g.x0 + 1) * scale, (bx[5] - g.z0 + 1) * scale), outline=(255, 60, 60), width=2)
            d.text(((bx[3] - g.x0) * scale + 6, (bx[2] - g.z0) * scale), f'G{n}', fill=(255, 120, 120))
        s5 = T.ZONE_S[4] + 40
        x5, z5, _w, _d = T.path_at(s5)
        d.text(((x5 - g.x0) * scale + 14, (z5 - g.z0) * scale), 'Z5', fill=(255, 255, 255))
        d.text(((880 - g.x0) * scale - 30, (8 - g.z0) * scale), 'hr_field', fill=(255, 255, 255))
        bx0, bz0, bx1, bz1 = T.ARENA_BOX
        d.rectangle(((bx0 - g.x0) * scale, (bz0 - g.z0) * scale, (bx1 - g.x0 + 1) * scale, (bz1 - g.z0 + 1) * scale), outline=(255, 210, 0))
    im.save(path)
    return im


# (time of day, sky top, sky at the horizon, fog) of the preview sky; between keys linear
SKY_KEYS = ((0, (110, 150, 220), (180, 205, 240), (185, 205, 235)),
            (10000, (104, 142, 212), (196, 204, 222), (200, 205, 225)),
            (11800, (78, 98, 168), (238, 160, 98), (214, 150, 118)),
            (12800, (34, 40, 86), (150, 82, 74), (82, 56, 66)),
            (13700, (8, 10, 22), (22, 26, 46), (20, 24, 40)),
            (24000, (8, 10, 22), (22, 26, 46), (20, 24, 40)))
LOOK_SKY = {'moon': ((18, 48, 90), (47, 86, 132), (47, 86, 132)), 'crimson': ((32, 18, 58), (64, 26, 62), (64, 26, 62)),
            'dark': ((0, 0, 0), (2, 2, 3), (3, 3, 5))}        # build_field NIGHT


def _keys(keys, t):
    for (t0, *a), (t1, *b) in zip(keys, keys[1:]):
        if t0 <= t <= t1:
            u = (t - t0) / max(1, t1 - t0)
            return [np.array(x, float) * (1 - u) + np.array(y, float) * u for x, y in zip(a, b)]
    return [np.array(x, float) for x in keys[-1][1:]]


def sky_light(tod):
    """(sky light factor, sky light colour) of the vanilla day timeline (minecraft:day sky_light_factor / _color)"""
    f = float(_keys(((0, (1.0,), (1.0, 1.0, 1.0)), (11270, (1.0,), (1.0, 1.0, 1.0)), (13140, (0.24,), (0.48, 0.48, 1.0)),
                     (22860, (0.24,), (0.48, 0.48, 1.0)), (24000, (1.0,), (1.0, 1.0, 1.0))), tod % 24000)[0][0])
    col = _keys(((0, (1.0, 1.0, 1.0)), (11270, (1.0, 1.0, 1.0)), (13140, (0.48, 0.48, 1.0)), (22860, (0.48, 0.48, 1.0)),
                 (24000, (1.0, 1.0, 1.0))), tod % 24000)[0]
    return f, col


def _br(level):
    return 0.1 + 0.9 * (np.clip(level, 0, 15) / 15.0) ** 1.3


def light_grid(g):
    """block light of the grid (the flood of tools/field_check.py)"""
    import field_check as FC
    _c, opq, damp, emit = FC.classes(g)
    return FC.flood_light(g, opq, damp, emit)


def ray(g, eye, yaw, pitch, W=1280, H=720, fov=70.0, maxd=420.0, tod=6000, look='moon', lv=None):
    a = g.a
    lut = g.lut()
    solid = lut[:, 3] > 0
    plant = lut[:, 4] > 0
    origin = (g.x0, Y0, g.z0)
    yr, pr = math.radians(yaw), math.radians(pitch)
    fwd = np.array([-math.sin(yr) * math.cos(pr), -math.sin(pr), math.cos(yr) * math.cos(pr)])
    right = np.array([-math.cos(yr), 0.0, -math.sin(yr)])
    up = np.cross(right, fwd)
    f = math.tan(math.radians(fov) / 2)
    uu, vv = np.meshgrid((np.arange(W) + 0.5) / W * 2 - 1, -((np.arange(H) + 0.5) / H * 2 - 1) * H / W)
    d = fwd[None, None, :] + (uu * f)[..., None] * right + (vv * f)[..., None] * up
    d = d.reshape(-1, 3)
    d /= np.linalg.norm(d, axis=1, keepdims=True)
    n = d.shape[0]
    p0 = np.array([eye[0] - origin[0], eye[1] - origin[1], eye[2] - origin[2]], float)
    cell = np.floor(np.broadcast_to(p0, (n, 3))).astype(np.int64)
    step = np.where(d > 0, 1, -1)
    with np.errstate(divide='ignore', invalid='ignore'):
        tdelta = np.where(d != 0, np.abs(1.0 / d), np.inf)
        nxt = np.where(d > 0, cell + 1 - p0, p0 - cell)
        tmax = np.where(d != 0, nxt * tdelta, np.inf)
    out = np.zeros((n, 3))
    hit = np.zeros(n, bool)
    tdist = np.full(n, np.inf)
    norm = np.zeros(n, np.int8)
    lit = np.zeros(n, float)
    idx = np.arange(n)
    shape = np.array(a.shape)
    for _ in range(int(maxd * 2.4)):
        if idx.size == 0:
            break
        tm = tmax[idx]
        ax = np.argmin(tm, axis=1)
        r = np.arange(idx.size)
        t_ax = tm[r, ax]
        cell[idx, ax] += step[idx, ax]
        tmax[idx, ax] += tdelta[idx, ax]
        c = cell[idx]
        inside = np.all((c >= 0) & (c < shape), axis=1)
        blk = np.zeros(idx.size, np.int64)
        ci = c[inside]
        blk[inside] = a[ci[:, 0], ci[:, 1], ci[:, 2]]
        s = solid[blk] & inside
        pl = plant[blk] & s
        if pl.any():
            # a plant: hit only where the ray crosses its inner lower part
            t_out = np.min(tmax[idx[pl]], axis=1)
            tm2 = (t_ax[pl] + t_out) * 0.5
            hp = p0 + d[idx[pl]] * tm2[:, None] - c[pl]
            # a cross of two thin blades (the vanilla plant model), up to 0.75 b
            ok = ((np.abs(hp[:, 0] - hp[:, 2]) < 0.12) | (np.abs(hp[:, 0] + hp[:, 2] - 1.0) < 0.12)) & (hp[:, 1] < 0.75)
            s[np.where(pl)[0][~ok]] = False
        if s.any():
            hi = idx[s]
            hit[hi] = True
            tdist[hi] = t_ax[s]
            norm[hi] = (ax[s] + 1) * np.where(step[hi, ax[s]] > 0, -1, 1)
            out[hi] = lut[blk[s], :3]
            if lv is not None:
                # the block light of the cell the ray came from (the lit face)
                pc = c[s].copy()
                pc[np.arange(pc.shape[0]), ax[s]] -= step[hi, ax[s]]
                okc = np.all((pc >= 0) & (pc < shape), axis=1)
                lit[hi[okc]] = lv[pc[okc, 0], pc[okc, 1], pc[okc, 2]]
        keep = (~s) & (t_ax < maxd)
        gone = ~inside & (((c < 0) & (step[idx] < 0)) | ((c >= shape) & (step[idx] > 0))).any(axis=1)
        idx = idx[keep & ~gone]
    shade = np.ones(n)
    shade[norm == 2] = 1.0
    shade[norm == -2] = 0.5
    shade[np.abs(norm) == 1] = 0.8
    shade[np.abs(norm) == 3] = 0.66
    # a little per-cell texture
    hp = (p0 + d * np.where(np.isfinite(tdist), tdist, 0)[:, None]).astype(np.int64)
    tex = 0.92 + 0.08 * ((hp[:, 0] * 73856093 ^ hp[:, 1] * 19349663 ^ hp[:, 2] * 83492791) % 100) / 100.0
    out *= (shade * tex)[:, None]
    sky_top, sky_bot, fogc = _keys(SKY_KEYS, tod % 24000)
    if look in LOOK_SKY and tod % 24000 >= 13700:
        sky_top, sky_bot, fogc = (np.array(v, float) for v in LOOK_SKY[look])
    f, scol = sky_light(tod)
    night = (1.0 - f) / 0.76
    fade = (140.0 - 80.0 * night, 400.0 - 140.0 * night)
    light = _br(15.0 * f)[None] * scol[None, :] + _br(lit)[:, None] * np.array((1.0, 0.86, 0.68)) * (lit > 0)[:, None]
    out = out * np.clip(light, 0.0, 1.15)
    fa = np.clip((tdist - fade[0]) / (fade[1] - fade[0]), 0, 1)[:, None]
    img = np.where(hit[:, None], out * (1 - fa) + fogc * fa, 0)
    img = img.reshape(H, W, 3)
    vg = np.repeat(np.linspace(0, 1, H)[:, None], W, axis=1)[..., None]
    sky = sky_top * (1 - vg) + sky_bot * vg
    hm = hit.reshape(H, W)
    img[~hm] = sky[~hm]
    return Image.fromarray(np.clip(img, 0, 255).astype(np.uint8))


VIEWS = {
    # name: (eye x, y, z, yaw, pitch)
    'z0': ((902.5, 208.5, 620.5), 174.0, 9.0),
    'z1': ((893.0, 203.2, 548.0), 160.0, 2.0),
    'z2': ((832.0, 212.0, 432.0), 200.0, 12.0),
    'z3': ((905.0, 203.2, 335.0), 178.0, 1.0),
    'z4': ((870.5, 222.0, 236.0), 168.0, 16.0),
    'z5': ((889.0, 203.2, 112.0), 172.0, 1.0),
    'seam': ((873.0, 203.2, 65.0), 194.7, 2.0),
    'seam_high': ((918.0, 252.0, 104.0), 145.9, 33.4),
    'arena_in': ((880.5, 202.62, 31.5), 180.0, -6.0),
    'arena_south': ((884.0, 206.0, -14.0), 0.0, 4.0),
    'aerial': ((960.0, 300.0, 700.0), 160.0, 33.0),
}


# the place each eye-level view shows (its clock: field_terrain.sky_clock of this z); None = the overview, daylight
VIEW_Z = {'z0': 606, 'z1': 514, 'z2': 404, 'z3': 304, 'z4': 192, 'z5': 112, 'seam': 65, 'arena_in': 31, 'arena_south': -14,
          'aerial': None, 'seam_high': None}


def view_tod(name, look):
    z = VIEW_Z.get(name)
    if z is None:
        return 6000
    return T.sky_clock(z, look) % 24000


def main():
    outd = Path(sys.argv[1])
    outd.mkdir(parents=True, exist_ok=True)
    look = 'moon'
    if '--look' in sys.argv:
        look = sys.argv[sys.argv.index('--look') + 1]
    only = None
    if '--only' in sys.argv:
        only = set(sys.argv[sys.argv.index('--only') + 1].split(','))
    g = load(look)
    if not only or 'top' in only:
        im = topdown(g, outd / 'top.png', scale=2)
        w, h = im.size
        if w > 1600 or h > 1600:
            k = min(1600 / w, 1600 / h)
            im.resize((int(w * k), int(h * k)), Image.LANCZOS).save(outd / 'top.png')
    force = 18000 if '--night' in sys.argv else int(sys.argv[sys.argv.index('--tod') + 1]) if '--tod' in sys.argv else None
    lv = None
    for name, (eye, yaw, pitch) in VIEWS.items():
        if only and name not in only:
            continue
        tod = force if force is not None else view_tod(name, look)
        if lv is None and sky_light(tod)[0] < 0.9:
            lv = light_grid(g)
        suffix = '' if force is None else '_night' if force == 18000 else f'_t{force}'
        ray(g, eye, yaw, pitch, tod=tod, look=look, lv=lv).save(outd / f'{name}{suffix}{"" if look == "moon" else "_" + look}.png')
        print('view', name, 'time of day', tod)


if __name__ == '__main__':
    main()
