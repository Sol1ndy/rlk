#!/usr/bin/env python3
"""What a client shows of the avatar, drawn from the packets a 26.3 server really sent (record.py makes the recording).

usage: replay.py <recording.pkl> <out.jpg | out.gif> <from tick> <to tick> --rp <resource pack folder>
         [--sub 1 | 2]   pictures per tick (partial ticks): 1 for sheets, 2 for smooth GIFs
         [--view V]      game:PITCH[,CROP] = the F5 camera of the pack (CROP = the part of the screen's height that is shown);
                         az:YAW,PITCH = from outside (tools/dev/sim/preview/raiden_preview.py)
         [--w W] [--h H] [--cols C] [--step N] [--cam YAW] [--caption TEXT]
       replay.py <recording.pkl> --marks       the marks of the recording and their ticks
       replay.py <recording.pkl> --path A B    per tick: the server's position of the body and the position the client shows

What is reproduced (26.3): item displays (start_interpolation and duration, a new pose starts from the pose that is shown), riders at
1.8 b on the mannequin, the stepped position interpolation of living entities (class Step below), tints from custom_model_data.
Not reproduced: particles, blocks (only the block grid of the floor), text, the player's own body, sounds.
"""
import argparse, importlib.util, json, math, pickle, re, struct, sys
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from types import SimpleNamespace
import numpy as np
from PIL import Image, ImageDraw, ImageFont

HERE = Path(__file__).resolve().parent
_s = importlib.util.spec_from_file_location('preview', HERE.parent / 'sim/preview/raiden_preview.py')
PV = importlib.util.module_from_spec(_s); sys.modules['preview'] = PV; _s.loader.exec_module(PV)

# protocol 777 (java -DbundlerMainClass=net.minecraft.data.Main -jar server.jar --reports: registries.json, packets.json)
TYPES = {5: 'armor_stand', 15: 'block_display', 68: 'husk', 73: 'item_display', 84: 'mannequin', 135: 'text_display', 154: 'zombie'}
ITEM_MODEL, MODEL_DATA = 10, 17                                      # data component types
ADD, SYNC, MOVE, MOVE_ROT, ROT, REMOVE, DATA, PASSENGERS, CHAT, TELEPORT = 1, 35, 54, 55, 57, 78, 101, 109, 124, 128
LIVING = {'mannequin': 2, 'husk': 3, 'zombie': 3, 'armor_stand': 3}   # -> the entity type's update interval
DISPLAY = {'item_display', 'text_display', 'block_display'}


# ================================================== bytes ==================================================
def varint(b, p):
    n = s = 0
    while True:
        c = b[p]; p += 1; n |= (c & 0x7F) << s; s += 7
        if not c & 0x80: break
    return (n - (1 << 32) if n & 0x80000000 else n), p


def floats(b, p, n): return list(struct.unpack(f'>{n}f', b[p:p + 4 * n])), p + 4 * n
def string(b, p): n, p = varint(b, p); return b[p:p + n].decode(), p + n


def nbt(d, p, t=None):
    """network NBT -> python values"""
    if t is None: t = d[p]; p += 1
    if t == 0: return None, p
    if t in (1, 2, 3, 4, 5, 6):
        f, n = {1: ('b', 1), 2: ('h', 2), 3: ('i', 4), 4: ('q', 8), 5: ('f', 4), 6: ('d', 8)}[t]
        return struct.unpack('>' + f, d[p:p + n])[0], p + n
    if t == 8: n = struct.unpack('>H', d[p:p + 2])[0]; return d[p + 2:p + 2 + n].decode('utf-8', 'replace'), p + 2 + n
    if t == 9:
        et, n, p, o = d[p], struct.unpack('>i', d[p + 1:p + 5])[0], p + 5, []
        for _ in range(n): v, p = nbt(d, p, et); o.append(v)
        return o, p
    if t == 10:
        o = {}
        while True:
            et = d[p]; p += 1
            if et == 0: return o, p
            k, p = nbt(d, p, 8); o[k], p = nbt(d, p, et)
    if t in (7, 11, 12):
        f, w = {7: ('b', 1), 11: ('i', 4), 12: ('q', 8)}[t]; n = struct.unpack('>i', d[p:p + 4])[0]
        return list(struct.unpack(f'>{n}{f}', d[p + 4:p + 4 + w * n])), p + 4 + w * n
    raise ValueError(f'nbt type {t}')


def plain(c):
    """a text component as plain text"""
    if c is None: return ''
    if isinstance(c, list): return ''.join(map(plain, c))
    if isinstance(c, dict): return plain(c['']) if set(c) == {''} else str(c.get('text', '')) + plain(c.get('extra'))
    return str(c)


def item(b, p):
    """an item stack -> {components}; p None = a component that is not decoded (the rest of the packet is skipped)"""
    n, p = varint(b, p)
    if n <= 0: return None, p
    _, p = varint(b, p); add, p = varint(b, p); rem, p = varint(b, p); c = {}
    for _ in range(add):
        t, p = varint(b, p)
        if t == ITEM_MODEL: c['minecraft:item_model'], p = string(b, p)
        elif t == MODEL_DATA:
            n, p = varint(b, p); p += 4 * n; n, p = varint(b, p); p += n; n, p = varint(b, p)
            for _ in range(n): _, p = string(b, p)
            n, p = varint(b, p); c['minecraft:custom_model_data'] = {'colors': list(struct.unpack(f'>{n}i', b[p:p + 4 * n]))}; p += 4 * n
        else: return None, None
    for _ in range(rem): _, p = varint(b, p)
    return {'id': 'minecraft:paper', 'count': 1, 'components': c}, p


def display_data(kind, b, p):
    """entity data of a display: index -> value (8 start_interpolation, 9 duration, 10 teleport_duration, 11 .. 14 the transformation, 16 brightness, 23 item)"""
    o = {}
    while p is not None and p < len(b) and b[p] != 0xFF:
        i = b[p]; _, p = varint(b, p + 1)
        if i in (8, 9, 10, 16, 22, 1): o[i], p = varint(b, p)
        elif i in (11, 12): o[i], p = floats(b, p, 3)
        elif i in (13, 14): o[i], p = floats(b, p, 4)
        elif 17 <= i <= 21: o[i], p = floats(b, p, 1)
        elif i in (0, 3, 4, 5, 15, 24): o[i] = b[p]; p += 1
        elif i == 23 and kind == 'item_display': o[i], p = item(b, p)          # a text display's 23 is its text: not needed
        else: break
    return o


# ================================================== the client ==================================================
class Step:
    """net.minecraft.world.entity.SteppedInterpolationHandler: a living entity plays a queue of steps (position, yaw, ticks). A packet
    without its own path adds one step of `every` ticks; the queue is only played faster while more than `every` ticks are waiting."""
    def __init__(s, every): s.every, s.q, s.last, s.cur, s.rem, s.speed = every, [], None, 1., 0., 1.

    def add(s, e, path):
        if not s.q: s.last, s.cur = (list(e.pos), e.shown_yaw), 1.
        total, done, y0 = sum(n for _, _, n in path), 0, s.q[-1][1] if s.q else e.shown_yaw
        for pos, yaw, n in path: done += n; s.q.append((list(pos), y0 + ((yaw - y0 + 180) % 360 - 180) * done / total, n)); s.rem += n

    def tick(s, e):
        if not s.q: s.rem, s.speed = 0., 1.; return
        while s.q:
            pos, yaw, n = s.q[0]
            if s.cur < n:
                f, (lp, ly) = s.cur / n, s.last
                e.pos = [a + (b - a) * f for a, b in zip(lp, pos)]; e.shown_yaw = ly + ((yaw - ly + 180) % 360 - 180) * f; break
            s.cur -= n; s.last = (list(pos), yaw); s.q.pop(0)
        else: e.pos, e.shown_yaw = list(s.last[0]), s.last[1]
        want = max(s.rem / s.every, 1.); s.speed += (want - s.speed) / s.every
        if s.speed < s.rem: a = s.speed
        else: a, s.speed = s.rem, 1.
        s.cur += a; s.rem -= a


class Entity:
    def __init__(s, kind, pos, yaw):
        s.kind, s.pos, s.before, s.server = kind, list(pos), list(pos), list(pos)
        s.data = {9: 0, 10: 0, 11: [0, 0, 0], 12: [1, 1, 1], 13: [0, 0, 0, 1], 14: [0, 0, 0, 1]}
        s.a = s.b = None; s.t = s.dur = 0; s.start, s.new = False, True      # the pose shown from, the pose shown to
        s.ya = s.yb = yaw; s.yd, s.yt, s.turned = 1, 1, False                 # the same for the yaw
        s.on = None; s.left = 0; s.shown_yaw = yaw; s.steps = Step(LIVING.get(kind, 3))

    def shown(s, pt):
        if s.a is None: return s.b
        u = 1. if s.dur <= 0 else max(0., min(1., (s.t + pt) / s.dur)); mix = lambda k: [x + (y - x) * u for x, y in zip(s.a[k], s.b[k])]
        return {'t': mix('t'), 'q': slerp(s.a['q'], s.b['q'], u), 's': mix('s'), 'r': s.b['r']}

    def yaw(s, pt): u = min(1, (s.yt + pt) / s.yd) if s.yd > 0 else 1; return s.ya + ((s.yb - s.ya + 180) % 360 - 180) * u
    def at(s, pt): return [a + (b - a) * pt for a, b in zip(s.before, s.pos)]


def slerp(a, b, u):
    a, b = np.array(a, float), np.array(b, float); d = a @ b
    if d < 0: b, d = -b, -d
    if d > .9995: r = a + (b - a) * u; return list(r / np.linalg.norm(r))
    th = math.acos(d); return list((a * math.sin((1 - u) * th) + b * math.sin(u * th)) / math.sin(th))


class Client:
    def __init__(s): s.e = {}

    def packet(s, i, b):
        if i == REMOVE:
            n, p = varint(b, 0)
            for _ in range(n): e, p = varint(b, p); s.e.pop(e, None)
            return
        e, p = varint(b, 0)
        if i == ADD:
            kind, p = varint(b, p + 16); pos = struct.unpack('>ddd', b[p:p + 24]); p += 24
            # the motion (LpVec3: one byte 0, or six bytes and perhaps a varint), then pitch, yaw, head yaw
            q = p + 1 if b[p] == 0 else varint(b, p + 6)[1] if b[p] & 4 else p + 6
            s.e[e] = Entity(TYPES.get(kind, f'type {kind}'), pos, struct.unpack('>b', b[q + 1:q + 2])[0] * 360 / 256)
            return
        if i == PASSENGERS:
            n, p = varint(b, p)
            for x in s.e.values(): x.on = None if x.on == e else x.on
            for _ in range(n):
                r, p = varint(b, p)
                if r in s.e: s.e[r].on = e
            return
        o = s.e.get(e)
        if o is None: return
        if i == DATA:
            if o.kind not in DISPLAY: return
            m = display_data(o.kind, b, p); o.data.update(m); o.start |= 8 in m; o.new |= any(k in m for k in (11, 12, 13, 14))
        elif i in (MOVE, MOVE_ROT, ROT):
            path, pos = [], list(o.server); prop, p = varint(b, p)      # all three begin with the properties
            if i != ROT:
                steps = prop >> 1
                for _ in range(max(1, steps)):
                    n = o.steps.every
                    if steps: n, p = varint(b, p)
                    d = struct.unpack('>hhh', b[p:p + 6]); p += 6; pos = [c + v / 4096 for c, v in zip(pos, d)]; path.append((pos, n))
            s.move(o, path, None if i == MOVE else struct.unpack('>b', b[p:p + 1])[0] * 360 / 256)
        elif i == SYNC:
            kind, p = varint(b, p); n, path = 1, []
            if kind: n, p = varint(b, p)
            for _ in range(n):
                pos = list(struct.unpack('>ddd', b[p:p + 24])); p += 24; t = o.steps.every
                if kind: t, p = varint(b, p)
                path.append((pos, t))
            s.move(o, path, struct.unpack('>f', b[p:p + 4])[0])
        elif i == TELEPORT:
            v = struct.unpack('>ddddddffi', b[p:p + 60]); rel = v[8]
            s.move(o, [([(c if rel >> k & 1 else 0) + w for k, (c, w) in enumerate(zip(o.server, v[:3]))], o.steps.every)], v[6] + (o.yb if rel & 8 else 0))

    def move(s, o, path, yaw):
        if yaw is not None: o.ya, o.yb, o.yd, o.yt, o.turned = o.yaw(0), yaw, o.data.get(10, 0) if o.kind in DISPLAY else 3, 0, True
        if path: o.server = list(path[-1][0])
        if o.kind in LIVING:
            y = yaw if yaw is not None else o.steps.q[-1][1] if o.steps.q else o.shown_yaw
            o.steps.add(o, [(p, y, n) for p, n in path or [(o.server, o.steps.every)]])
        elif path: o.left = max(1, o.data.get(10, 0)) if o.kind in DISPLAY else 3

    def tick(s, packets):
        for o in s.e.values(): o.t += 1; o.yt += 1
        for i, b in packets: s.packet(i, b)
        for o in s.e.values():
            if o.kind in DISPLAY and (o.new or o.start):
                now = o.shown(0) if o.b is not None else None
                if o.new: o.a = now if o.data[9] and now else None; o.b = {'t': o.data[11], 's': o.data[12], 'q': o.data[13], 'r': o.data[14]}; o.dur = o.data[9] if o.a else 0
                if o.start: o.t = 0
                o.new = o.start = False
            if o.turned: o.yt, o.turned = 0, False
            o.before = list(o.pos)
            if o.kind in LIVING: o.steps.tick(o)
            elif o.left > 0: o.pos = [c + (t - c) / o.left for c, t in zip(o.pos, o.server)]; o.left -= 1

    def body(s): return next(((i, o) for i, o in s.e.items() if o.kind == 'mannequin'), (None, None))


def load(file):
    """-> [(tick row of the tracer or None, [(packet id, payload)])], the recording. The packets of one server tick arrive in one burst (the
    server flushes at the tick's end), so a pause of more than 12 ms starts the next tick."""
    rec = pickle.load(open(file, 'rb')); ticks, cur, row, last = [], [], None, None
    for t, i, b in rec['raw']:
        if last is not None and t - last > .012: ticks.append((row, cur)); cur, row = [], None
        last = t
        if i == CHAT:
            try: s = plain(nbt(b, 0)[0])
            except (ValueError, IndexError, KeyError): continue
            if s.startswith('TR '): row = {k: int(v) for k, v in re.findall(r'(\w+)=(-?\d+)', s)}; row['wall'] = t
        elif i in (ADD, SYNC, MOVE, MOVE_ROT, ROT, REMOVE, DATA, PASSENGERS, TELEPORT): cur.append((i, b))
    return ticks + [(row, cur)], rec


# ================================================== pictures ==================================================
OPTS = SimpleNamespace(floor=None, floor_half=40., bg_top=(36, 38, 48), bg_bottom=(58, 60, 72), tex_mode='uv', translucent=True, flat=False, light='mc', alpha_cutout=.1,
                       blend='mc', alpha_scale=1.)
_assets = {}


def font(size):
    f = Path('/usr/share/fonts/truetype/wqy/wqy-zenhei.ttc'); return ImageFont.truetype(str(f), size) if f.exists() else PV.load_font(size)


def render(entities, lines, view, W, H, rp, ss=2, centre=(0, 1.1, 0), extent=1.9):
    if rp not in _assets: _assets[rp] = PV.Assets([rp], None)
    assets = _assets[rp]
    geo = PV.Geometry(SimpleNamespace(entities=entities), assets)
    if view.startswith('game'):                      # the camera of the F5 view: its pivot 2.85 b over the feet, 4.5 b back, 70 degrees
        pitch, _, crop = (view[5:] or '15').partition(','); pitch, crop = float(pitch), float(crop or .5); a = math.radians(pitch)
        v = PV.View('game', 0, pitch, True, np.array([0, 2.85 + 4.5 * math.sin(a), -4.5 * math.cos(a)]), 70.)
        f = H * ss / 2 / math.tan(math.radians(35)) / crop; c = v.cam(np.array(centre, float)[None])[0]; ox, oy = c[0] / c[2] * f, c[1] / c[2] * f

        def screen(C, w, h):
            z = np.maximum(C[..., 2], 1e-6); return np.stack([w / 2 + C[..., 0] / z * f - ox, h / 2 - C[..., 1] / z * f + oy], axis=-1)
        v.screen = screen
    else: v = PV.make_views([view], 0.)[0]; v.scale = min(W, H) * ss / (2 * extent); v.center = v.cam(np.array(centre, float))[:2]
    img, _ = PV.render_view(geo, v, W * ss, H * ss, OPTS, assets, lines)
    return Image.fromarray((img * 255).astype(np.uint8)).resize((W, H), Image.LANCZOS)


def scene(client, pt, cam):
    """the displays round the body, the mobs, the body's position; the camera's yaw is turned out"""
    bid, body = client.body()
    if body is None: return [], [], None
    p, out, mobs = body.at(pt), [], []
    for d in client.e.values():
        if d.kind == 'item_display':
            it = d.data.get(23)
            if not it or d.b is None: continue
            q = (0, 1.8, 0) if d.on == bid else tuple(a - b for a, b in zip(d.at(pt), p))
            if math.hypot(q[0], q[2]) > 9: continue
            s, light = d.shown(pt), d.data.get(16, -1)
            out.append(PV.Entity('item_display', q, d.yaw(pt) - cam, 0, {'Tags': [], 'billboard': 'fixed', 'item': it, 'transformation':
                {'translation': s['t'], 'left_rotation': s['q'], 'scale': s['s'], 'right_rotation': s['r']}, **({'brightness': {'sky': light >> 20 & 15, 'block': light >> 4 & 15}} if light >= 0 else {})}, 0))
        elif d.kind in ('husk', 'zombie'):
            q = [a - b for a, b in zip(d.at(pt), p)]
            if math.hypot(q[0], q[2]) < 12: mobs.append(q)
    return out, mobs, p


def floor_lines(p, mobs, cam):
    """the grid of the floor's blocks and a box for every mob"""
    c, s, out = math.cos(math.radians(cam)), math.sin(math.radians(cam)), []
    line = lambda a, b, col, w: out.append(([[a[0] * c + a[2] * s, a[1], -a[0] * s + a[2] * c], [b[0] * c + b[2] * s, b[1], -b[0] * s + b[2] * c]], col, w, None))
    for q in range(-5, 6):
        x, z = q - p[0] % 1, q - p[2] % 1; line((x, 0, -5), (x, 0, 8), (92, 96, 110), 1); line((-5, 0, z), (5, 0, z), (92, 96, 110), 1)
    ring = [(-.3, -.3), (.3, -.3), (.3, .3), (-.3, .3)]
    for x, y, z in mobs:
        for k in range(4):
            (a, b), (d, e) = ring[k], ring[(k + 1) % 4]
            for u in (0, 1.95): line((x + a, y + u, z + b), (x + d, y + u, z + e), (214, 150, 96), 2)
            line((x + a, y, z + b), (x + a, y + 1.95, z + b), (214, 150, 96), 2)
    return out


def _job(a):
    entities, lines, view, W, H, rp, label, caption = a; im = render(entities, lines, view, W, H, rp); d = ImageDraw.Draw(im); d.text((5, 3), label, fill=(255, 224, 130), font=font(15))
    if caption: d.text((8, H - 30), caption, fill=(255, 255, 255), font=font(20), stroke_width=2, stroke_fill=(20, 20, 30))
    return im


def pictures(file, t0, t1, rp, sub=1, view='game:15,.5', W=300, H=320, cam=0., step=1, caption='', label=lambda r: f"t{r['t']}  clip {r.get('pmClip')}:{r.get('pmTick')}"):
    c, jobs = Client(), []
    for row, packets in load(file)[0]:
        c.tick(packets)
        if row is None or not t0 <= row['t'] <= t1 or (row['t'] - t0) % step: continue
        for k in range(sub):
            e, mobs, p = scene(c, (k + 1) / sub, cam)
            if p: jobs.append((e, floor_lines(p, mobs, cam), view, W, H, rp, label(row), caption))
    with ProcessPoolExecutor() as ex: return list(ex.map(_job, jobs, chunksize=2))


def save_gif(out, im, sub):
    """a GIF counts in hundredths of a second: two pictures of a tick last 20 and 30 ms"""
    im[0].save(out, save_all=True, append_images=im[1:], duration=50 if sub == 1 else [(20, 30)[k % 2] for k in range(len(im))], loop=0)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter); ap.add_argument('file'); ap.add_argument('out', nargs='?'); ap.add_argument('t0', nargs='?', type=int)
    ap.add_argument('t1', nargs='?', type=int); ap.add_argument('--rp'); ap.add_argument('--marks', action='store_true'); ap.add_argument('--path', nargs=2, type=int); ap.add_argument('--view', default='game:15,.5')
    ap.add_argument('--caption', default='')
    for k, v in (('sub', 1), ('w', 300), ('h', 320), ('cols', 6), ('step', 1)): ap.add_argument('--' + k, type=int, default=v)
    ap.add_argument('--cam', type=float, default=0.); a = ap.parse_args()
    if a.marks:
        ticks, rec = load(a.file); rows = [r for r, _ in ticks if r]
        for w, n in rec['marks']: print(next((r['t'] for r in rows if r['wall'] >= w), '-'), n)
        return
    if a.path:
        c = Client()
        for r, pk in load(a.file)[0]:
            c.tick(pk); b = c.body()[1]
            if r and b and a.path[0] <= r['t'] <= a.path[1]: print(r['t'], 'server', *(f"{r[k] / 1000:.3f}" for k in 'xz'), ' shown', f'{b.pos[0]:.3f} {b.pos[2]:.3f}', ' behind', f"{math.hypot(r['x'] / 1000 - b.pos[0], r['z'] / 1000 - b.pos[2]):.3f}")
        return
    im = pictures(a.file, a.t0, a.t1, a.rp, a.sub, a.view, a.w, a.h, a.cam, a.step, a.caption)
    if a.out.endswith('.gif'): save_gif(a.out, im, a.sub)
    else:
        cols = min(a.cols, len(im)); sheet = Image.new('RGB', (cols * a.w, math.ceil(len(im) / cols) * a.h))
        for k, x in enumerate(im): sheet.paste(x, (k % cols * a.w, k // cols * a.h))
        sheet.save(a.out, quality=88)
    print(a.out, len(im), 'pictures')


if __name__ == '__main__': main()
