#!/usr/bin/env python3
"""skfx_sheet.py: the beta skills' effects as the game camera sees them, tick by tick, without a client.

    python3 tools/dev/skfx_sheet.py <unpacked RP> <out folder> [name,name,...] [--last] [--cam far|near]
                                      [--size 480] [--cols 5] [--ground dark|bright|red|both]

It RUNS the generated functions (data/rlk/function/player/sk/fx) with the project's own command simulator
(tools/dev/sim/cb/tests/lib/psim.py), so the sheets show the real summon commands, transformations, frame changes, kills and
the turn of the cards to the body's yaw, and draws every card like the 26.3 client:
  - the glyph's place from its advance and ascent (40 font units = 1 block, the text's middle on the entity),
  - nearest texels, texels under alpha 0.1 thrown away, plain 'over' blending, only the front of a card,
  - depth is tested and written; the cards are drawn in the order they were summoned, one glyph page after the other (every
    picture of this font has a page of its own: CELL_MIN in tools/build_skill_fx.py).
Camera: 5 blocks behind the body, 2.6 above its feet, looking 13 degrees down, vertical view angle 70; --cam near = 3.3 blocks
behind, 8 degrees down, as measured from pictures of the running game. A 1.8-block dummy stands for the avatar, another one 3
blocks ahead (a little to the left, to be seen past the avatar) for the enemy. Particles and sounds are not drawn.
A show may name a third thing, the body's way: [(tick, blocks over the floor, blocks forward)], straight lines between them. The body
and the camera go along it and the enemy stands ahead of its end; the cards stay where they were made, except those that ride the
avatar (Card(ride=True) in tools/build_skill_fx.py): they are at her rider point at the end of every tick, like in the game (the leap of
라이징 브레이크).

Each picture is the END of a client tick (a motion that takes n ticks is then k/n done). --last calls fx/tick after the effects
instead of before them (the other possible order), to see that the first look survives it. Needs numpy and Pillow.
"""
import argparse
import json
import math
import re
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / 'tools/dev/sim/cb/tests/lib'), str(ROOT / 'tools')]
import psim  # noqa: E402
import skill_fx_red  # noqa: E402
import skill_fx_white  # noqa: E402
from mcsim import Ctx, Ent  # noqa: E402

FX = 'rlk:player/sk/fx/'
# what is shown: name -> [(tick, function, who)], number of ticks. who: p = the body, e = the enemy, w1..w3 = a flying marker, with an
# x behind it = the wave strikes something in the tick it is made (an enemy right in front). The order is the one of player/sk/s4
SHOWS = {
    'ready': ([(0, 'ready', 'p')], 4),
    'sa': ([(0, 'sa_on', 'p'), (4, 'sa', 'p'), (8, 'sa', 'p'), (12, 'sa', 'p')], 15),
    'sa_break': ([(0, 'sa_break', 'p')], 9),
    's1': ([(0, 's1_w', 'p'), (5, 's1_h1', 'p'), (5, 'hit', 'e'), (8, 's1_h2', 'p'), (8, 'hit', 'e')], 12),
    's1_h3': ([(0, 's1_h3', 'p'), (0, 'hit', 'e')], 10),
    # 쿼드러플렛 on its own clock: the leap on 4, the hit on 13, two ticks of hit stop, the slide on 14
    's1b': ([(0, 's1b_w', 'p'), (3, 's1b_j', 'p'), (12, 's1b_h', 'p'), (12, 'hit', 'e'), (15, 's1b_l', 'p')], 27, [(3, 0, 0), (12, 0, 1.08), (14, 0, 1.08), (17, 0, 1.32)]),
    's1b_w': ([(0, 's1b_w', 'p')], 13),
    's1b_h': ([(0, 's1b_h', 'p'), (0, 'hit', 'e')], 15),
    's2_w': ([(0, 's2_w', 'p')], 7),
    's2_h': ([(0, 's2_h', 'p'), (0, 'hit', 'e')], 12),
    's2b_w': ([(0, 's2b_w', 'p')], 6),
    's2b_h': ([(0, 's2b_h', 'p'), (0, 'hit', 'e')], 13),
    's3': ([(0, 's3_w', 'p'), (3, 's3_h', 'p'), (3, 'hit', 'e'), (11, 's3_l', 'p')], 16),
    's3c_w': ([(0, 's3c_w', 'p')], 15),
    's3c_j': ([(0, 's3c_j', 'p')], 5),
    's3c_h2': ([(0, 's3c_h2', 'p'), (0, 'hit', 'e')], 10),
    's3c_l': ([(0, 's3c_l', 'p')], 5),
    's4': ([(0, 's4_h1', 'p'), (0, 'wv_1', 'w1'), (8, 's4_h2', 'p'), (8, 'wv_2', 'w2')], 21),
    's4_x': ([(0, 's4_h1', 'p'), (0, 'wv_1', 'w1x'), (0, 'hit', 'e'), (8, 's4_h2', 'p'), (8, 'wv_2', 'w2x'), (8, 'hit', 'e')], 18),
    's4b': ([(0, 's4b_h', 'p'), (0, 'wv_3', 'w3')], 15),
    's4b_x': ([(0, 's4b_h', 'p'), (0, 'wv_3', 'w3x'), (0, 'hit', 'e')], 10),
    'cancel': ([(0, 'hit', 'e'), (0, 'cancel', 'e')], 6),
    'down': ([(0, 'down', 'e')], 9),
    'kd': ([(0, 'kd_hit', 'p'), (8, 'kd_land', 'p'), (15, 'kd_kip', 'p')], 20),
    # the burst skills' own (names b1.. to b4.., od..)
    **skill_fx_red.SHOWS, **skill_fx_white.SHOWS,
}
WAVE_LIFE, WAVE_STEP, WAVE_H, WAVE_START = 12, 1.6, 1.1, 0.8
RIDER = 1.8                              # a standing mannequin carries its riders at its own height over its feet
UNSET = object()


# ------------------------------------------------------------------------------------------------- the world
class World(psim.PSim):
    """the command simulator with real display entities (summon NBT, data merge entity, interpolation)"""

    def __init__(self):
        super().__init__(ROOT / 'data/rlk/function')
        self.now, self.riders = 0, {}

    def carry(self):
        """the end of a tick: what rides goes to its vehicle's rider point"""
        for e, v in self.riders.items():
            e.pos[:] = v.pos[0], v.pos[1] + RIDER, v.pos[2]

    def cmd(self, t, ctx):
        if t[0] == 'ride':                                            # ride @s mount <the avatar>
            if ctx.ex in self.riders:
                return 0
            for v in self.select(t[3], ctx):
                self.riders[ctx.ex] = v
            return 1
        if t[0] == 'rotate':                                          # rotate @s ~ 0: to the command's own direction
            assert t[1:] == ['@s', '~', '0'], t
            ctx.ex.rot[:] = [ctx.rot[0], 0]
            return 1
        if t[0] == 'summon':
            super().cmd(t, ctx)
            e = self.ents[-1]
            e.nbt = psim.snbt_parse(t[5]) if len(t) > 5 else {}
            e.tr0, e.tr1, e.t0, e.dur = None, e.nbt.get('transformation'), self.now, 0
            e.lp, e.moved = tuple(e.pos), -99
            return 1
        if t[0] == 'data' and t[1] == 'merge' and t[2] == 'entity':
            e, new = ctx.ex, psim.snbt_parse(t[4])
            if 'transformation' in new:
                tr = dict(e.nbt['transformation'])
                tr.update(new['transformation'])
                e.tr0, e.tr1, e.t0, e.dur = self.pose(e, self.now), tr, self.now, int(new.get('interpolation_duration', 0))
                e.nbt['transformation'] = tr
            for k, v in new.items():
                if k not in ('transformation', 'start_interpolation', 'interpolation_duration'):
                    e.nbt[k] = v
            return 1
        return super().cmd(t, ctx)

    @staticmethod
    def pose(e, now):
        """the transformation the client shows at the end of tick `now` (linear between the two poses)"""
        a, b = e.tr0, e.tr1
        k = 1.0 if not e.dur or a is None else min(1.0, (now - e.t0 + 1) / e.dur)
        if k >= 1.0:
            return b
        out = {f: [x + (y - x) * k for x, y in zip(a[f], b[f])] for f in ('translation', 'scale')}
        return {**out, **{f: slerp(a[f], b[f], k) for f in ('left_rotation', 'right_rotation')}}


def slerp(a, b, k):
    """the turn between two rotations [x, y, z, w], the short way round like the client's"""
    c = sum(x * y for x, y in zip(a, b))
    b, c = ([-y for y in b], -c) if c < 0 else (b, c)
    if c > 0.99999:
        return [x + (y - x) * k for x, y in zip(a, b)]
    h = math.acos(c)
    u, v = math.sin((1 - k) * h) / math.sin(h), math.sin(k * h) / math.sin(h)
    return [x * u + y * v for x, y in zip(a, b)]


class Font:
    def __init__(self, rp):
        self.g, self.sp = {}, {}
        for p in json.loads((rp / 'assets/rlk/font/skfx.json').read_text(encoding='utf-8'))['providers']:
            if p['type'] == 'bitmap':
                img = np.asarray(Image.open(rp / 'assets/rlk/textures' / p['file'].split(':')[1]).convert('RGBA')).astype(np.float32) / 255
                h, w = img.shape[:2]
                k = p['height'] / h
                drawn = np.nonzero(img[..., 3].max(axis=0))[0]
                self.g[p['chars'][0]] = (img, w * k, p['height'], p['ascent'], int(0.5 + (drawn[-1] + 1) * k) + 1, Path(p['file']).stem)
            elif p['type'] == 'space':
                self.sp.update(p['advances'])

    def quads(self, text):
        """[(glyph, left, top, width, height in blocks, tint)] of a one-line text"""
        run = []
        for c in [text] + text.get('extra', []):
            col = c.get('color', 'white')
            rgb = (1, 1, 1) if col == 'white' else tuple(int(col[i:i + 2], 16) / 255 for i in (1, 3, 5))
            for ch in c.get('text', ''):
                run.append((ch, rgb, c.get('font')))
        assert all(f == 'rlk:skfx' for _, _, f in run), run
        total = sum(self.sp[c] if c in self.sp else self.g[c][4] for c, _, _ in run)
        x, out = 0, []
        for c, rgb, _ in run:
            if c in self.sp:
                x += self.sp[c]
                continue
            img, w, h, asc, adv, name = self.g[c]
            out.append((img, name, (1 - total / 2 + x) * 0.025, (asc + 2) * 0.025, w * 0.025, h * 0.025, rgb))
            x += adv
        return out


# ------------------------------------------------------------------------------------------------- the camera
def qmat(q):
    x, y, z, w = q
    return np.array([[1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)],
                     [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)],
                     [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)]])


class Camera:
    def __init__(self, w, h, pos=(0, 2.6, -5.0), pitch=13.0, yaw=0.0, fov=70.0):
        self.w, self.h, self.pos = w, h, np.array(pos, float)
        p, y = math.radians(pitch), math.radians(yaw)
        self.f = np.array([-math.sin(y) * math.cos(p), -math.sin(p), math.cos(y) * math.cos(p)])
        self.r = np.array([-math.cos(y), 0.0, -math.sin(y)])                 # the viewer's right (yaw 0 looks along +z, left = +x)
        self.u = np.cross(self.r, self.f)
        k = math.tan(math.radians(fov) / 2)
        yy, xx = np.mgrid[0:h, 0:w]
        a, b = ((xx + 0.5) / w * 2 - 1) * k * w / h, (1 - (yy + 0.5) / h * 2) * k
        self.d = self.f + a[..., None] * self.r + b[..., None] * self.u     # one unit deep: t = depth
        self.yaw = y

    def basis(self, mode, e):
        if mode == 'center':
            return np.stack([self.r, self.u, -self.f], axis=1)
        if mode == 'vertical':
            z = np.array([math.sin(self.yaw), 0, -math.cos(self.yaw)])
            return np.stack([self.r, np.array([0, 1.0, 0]), z], axis=1)
        y = math.radians(e.rot[0])
        return np.array([[math.cos(y), 0, -math.sin(y)], [0, 1, 0], [math.sin(y), 0, math.cos(y)]])


def boxes(feet, yaw180, col):
    """a blocky dummy, 1.8 blocks tall"""
    x, y, z = feet
    a, b, c = col
    return [((x - 0.23, y, z - 0.12), (x - 0.01, y + 0.7, z + 0.12), c), ((x + 0.01, y, z - 0.12), (x + 0.23, y + 0.7, z + 0.12), c),
            ((x - 0.24, y + 0.7, z - 0.13), (x + 0.24, y + 1.35, z + 0.13), b), ((x - 0.42, y + 0.72, z - 0.1), (x - 0.25, y + 1.34, z + 0.1), a),
            ((x + 0.25, y + 0.72, z - 0.1), (x + 0.42, y + 1.34, z + 0.1), a), ((x - 0.22, y + 1.36, z - 0.22), (x + 0.22, y + 1.8, z + 0.22), a)]


GROUND = {'dark': ((62, 55, 58), (30, 30, 58), 0.24), 'bright': ((186, 172, 140), (150, 186, 226), 0.12), 'red': ((96, 20, 28), (120, 14, 26), 0.3)}


def scene(cam, kind, dummies):
    (gc, sky, rough) = GROUND[kind]
    d, c = cam.d, cam.pos
    img = np.zeros((cam.h, cam.w, 3)) + np.array(sky) / 255
    z = np.full((cam.h, cam.w), 1e9)
    t = np.where(d[..., 1] < -1e-6, -c[1] / np.minimum(d[..., 1], -1e-6), 1e9)
    p = c + d * t[..., None]
    m = t < 60
    k = (np.floor(np.nan_to_num(p[..., 0])).astype(np.int64) * 73856093 ^ np.floor(np.nan_to_num(p[..., 2])).astype(np.int64) * 19349663) % 97 / 97
    kk = (np.floor(np.nan_to_num(p[..., 0]) * 16).astype(np.int64) * 83492791 ^ np.floor(np.nan_to_num(p[..., 2]) * 16).astype(np.int64) * 2971215073) % 101 / 101
    sh = 1 - rough / 2 + rough * (0.5 * k + 0.5 * kk)
    img = np.where(m[..., None], np.array(gc) / 255 * sh[..., None], img)
    z = np.where(m, t, z)
    for feet, col in dummies:
        for lo, hi, cc in boxes(feet, 0, col):
            with np.errstate(divide='ignore', invalid='ignore'):
                a, b = (np.array(lo) - c) / d, (np.array(hi) - c) / d
            n, f = np.minimum(a, b), np.maximum(a, b)
            tn, tf = n.max(axis=-1), f.min(axis=-1)
            hit = (tn < tf) & (tn > 0.05) & (tn < z)
            ax = n.argmax(axis=-1)
            lum = np.choose(ax, [0.72, 1.0, 0.86])
            img = np.where(hit[..., None], np.array(cc) / 255 * lum[..., None], img)
            z = np.where(hit, tn, z)
    return img, z


def draw(cam, base, world, font):
    img, zb = base[0].copy(), base[1].copy()
    batches = {}
    for e in world.ents:
        if e.etype != 'text_display' or not e.alive:
            continue
        tr = world.pose(e, world.now)
        b = cam.basis(e.nbt.get('billboard', 'fixed'), e)
        s = np.array(tr['scale'], float)
        m = b @ qmat(tr['left_rotation']) * s
        o = np.array(e.pos, float) + b @ np.array(tr['translation'], float)
        for q in font.quads(e.nbt['text']):
            batches.setdefault(q[1], []).append((m, o, q, e))
    for name, lst in batches.items():
        for m, o, (tex, _, left, top, w, h, rgb), e in lst:
            X, Y = m[:, 0], m[:, 1]
            n = np.cross(X, Y)
            dn = cam.d @ n
            with np.errstate(divide='ignore', invalid='ignore'):
                t = ((o - cam.pos) @ n) / dn
            ok = (dn < 0) & (t > 0.05) & (t <= zb + 1e-4)
            if not ok.any():
                continue
            p = cam.pos + cam.d * np.where(ok, t, 0)[..., None] - o
            u, v = (p @ X / (X @ X) - left) / w, (top - p @ Y / (Y @ Y)) / h
            ok &= (u >= 0) & (u < 1) & (v >= 0) & (v < 1)
            if not ok.any():
                continue
            th, tw = tex.shape[:2]
            c = tex[np.clip((v[ok] * th).astype(int), 0, th - 1), np.clip((u[ok] * tw).astype(int), 0, tw - 1)]
            op = (int(e.nbt.get('text_opacity', -1)) & 255) / 255
            a = c[:, 3] * op
            keep = a >= 0.1
            iy, ix = np.nonzero(ok)
            iy, ix, a, c = iy[keep], ix[keep], a[keep], c[keep]
            img[iy, ix] = img[iy, ix] * (1 - a[:, None]) + c[:, :3] * np.array(rgb) * a[:, None]
            zb[iy, ix] = t[iy, ix]
    return img


# ------------------------------------------------------------------------------------------------- one show
AV = ((228, 196, 150), (150, 158, 176), (70, 72, 84))
EN = ((210, 206, 214), (120, 40, 52), (48, 44, 54))


def show(name):
    """(calls, number of ticks, the body's place as a function of the tick: (blocks over the floor, blocks forward))"""
    calls, n, *way = SHOWS[name]
    ticks, up, ahead = zip(*(way[0] if way else [(0, 0, 0)]))
    return calls, n, lambda t: (float(np.interp(t, ticks, up)), float(np.interp(t, ticks, ahead)))


def foe(name):
    """where the enemy of a show stands: ahead of the place where the body's way ends"""
    _, n, way = show(name)
    return FOE[0], FOE[1], FOE[2] + way(n)[1]


def run(name, tick_last=False):
    """yield (tick, world) for every tick of a show"""
    calls, n, way = show(name)
    w = World()
    w.call(FX + 'init', Ctx(None, (0, 0, 0), (0, 0)))
    pl = Ent('player', (0, 0, 0), (0, 0), ['player'])
    en = Ent('husk', foe(name), (180, 0), ['foe'])
    av = Ent('mannequin', (0, 0, 0), (0, 0), ['rlk_av', 'rlk_body'])
    w.player = pl
    w.ents += [pl, av, en]
    for o in ('pmClip', 'pmLoc', 'pmSheath'):                        # she stands, the sword in her hand: what an effect asks of the pose
        w.setsc(('e', pl.id), o, 0)
    waves = {}
    if name[0] == 's' and name[1].isdigit():
        w.setsc('#id', 'sk', int(name[1]))                           # the running skill: the look of a hit goes by it
    if name[0] == 'b' and name[1].isdigit():
        w.setsc('#id', 'sk', int(name[1]) + 4)                       # the burst skills are 5 to 8

    def end(m):
        w.call(FX + 'wv_end', Ctx(m, tuple(m.pos), tuple(m.rot)))
        m.alive = False
        w.ents = [e for e in w.ents if e.alive]
    for t in range(n):
        w.now = t
        for e in (pl, av):
            e.pos[1:] = way(t)

        def age():
            if any('rlk_sk_fx' in e.tags for e in w.ents):
                w.call(FX + 'tick', Ctx(pl, tuple(av.pos), tuple(av.rot)))
        if not tick_last:
            age()
        for k, m in list(waves.items()):                            # the flying marker: 1.6 blocks a tick, level
            m.pos[2] += WAVE_STEP
            m.n += 1
            if m.n >= WAVE_LIFE:
                end(m)
                del waves[k]
            else:
                w.call(FX + 'wv_mv', Ctx(m, tuple(m.pos), tuple(m.rot)))
        struck = []
        for tk, fn, who in calls:
            if tk != t:
                continue
            e = {'p': pl, 'e': en}.get(who)
            if e is None:
                e = Ent('marker', (0, WAVE_H, WAVE_START), (0, 0), ['rlk_sk_wv'])
                e.n = 0
                w.ents.append(e)
                if not who.endswith('x'):
                    waves[who] = e
            w.call(FX + fn, Ctx(e, tuple(e.pos), tuple(e.rot)))
            if who.endswith('x'):
                struck.append(e)
        for m in struck:                                            # first the hits, then the wave falls apart (player/sk/wave/new)
            end(m)
        if tick_last:
            age()
        w.carry()
        assert not w.errors, dict(w.errors)
        yield t, w
    left = [e for e in w.ents if 'rlk_sk_fx' in e.tags]
    print(f'{name}: {n} ticks, {len(left)} card(s) still alive at the end')


CAMS = {'far': dict(pos=(0, 2.6, -5.0), pitch=13.0), 'near': dict(pos=(0, 2.6, -3.3), pitch=8.0)}
FOE = (0.9, 0, 2.9)


def sheet(name, rp, out, size, cols, grounds, tick_last=False, view='far'):
    font = Font(rp)
    way, bases = show(name)[2], {}

    def view_from(up, ahead):
        """the camera behind a body at this place of its way, and the empty scenes it sees"""
        if (up, ahead) not in bases:
            (x, y, z), pitch = CAMS[view]['pos'], CAMS[view]['pitch']
            cam = Camera(size, size * 9 // 16, pos=(x, y + up, z + ahead), pitch=pitch)
            bases[up, ahead] = cam, {g: scene(cam, g, [((0, up, ahead), AV), (foe(name), EN)]) for g in grounds}
        return bases[up, ahead]
    tiles = {g: [] for g in grounds}
    n_cards = []
    for t, w in run(name, tick_last):
        n_cards.append(sum(1 for e in w.ents if 'rlk_sk_fx' in e.tags))
        cam, base = view_from(*way(t))
        for g in grounds:
            tiles[g].append(draw(cam, base[g], w, font))
    n = len(n_cards)
    rows = (n + cols - 1) // cols
    W, H = cam.w + 4, cam.h + 4
    im = Image.new('RGB', (cols * W, rows * H * len(grounds)), (0, 0, 0))
    d = ImageDraw.Draw(im)
    for gi, g in enumerate(grounds):
        for i, a in enumerate(tiles[g]):
            x, y = (i % cols) * W, (gi * rows + i // cols) * H
            im.paste(Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)), (x, y))
            d.text((x + 5, y + 3), f'{name} +{i}  ({n_cards[i]})', fill=(255, 230, 120), stroke_width=1, stroke_fill=(0, 0, 0))
    p = out / f'{name}.jpg'
    im.save(p, quality=90)
    return p, im.size


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('rp', type=Path)
    ap.add_argument('out', type=Path)
    ap.add_argument('names', nargs='?', default='')
    ap.add_argument('--last', action='store_true')
    ap.add_argument('--size', type=int, default=480)
    ap.add_argument('--cols', type=int, default=5)
    ap.add_argument('--ground', default='both')
    ap.add_argument('--cam', default='far', choices=sorted(CAMS))
    a = ap.parse_args()
    a.out.mkdir(parents=True, exist_ok=True)
    gs = ['dark', 'bright'] if a.ground == 'both' else a.ground.split(',')
    for nm in (a.names.split(',') if a.names else SHOWS):
        print(*sheet(nm, a.rp, a.out, a.size, a.cols, gs, a.last, a.cam))
