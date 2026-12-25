"""The set of 홍련's entrance (CS0): the cards that stand in front of and behind the lens (font rlk:intro, painted by
tools/build_intro_cards.py), where the moon hangs in each shot, the light on the two figures. Pure data + line builders;
seq.build_intro puts the lines on the timeline, the pictures of tools/dev read the same data.

A card is one text_display with one glyph. A glyph is IS.UNIT font units high, so the display's scale is the card's height in
blocks. A text faces along its own yaw and is seen from that side only: a card is turned to the lens it is made for.
text_opacity is never 255: at 255 the client draws the text before the item displays and its soft texels cut holes into the
figures behind it; below that it goes to the translucent pass, where cards are drawn in the order they were summoned: the far
ones first (Set.lines sorts them by their distance from the lens).
"""
import math
import random
from collections import namedtuple

import mboss_lib as L

from . import cam as C
from . import post as PF

FONT = 'rlk:intro'
UNIT = 40                                    # font units a glyph is high: 1 block at scale 1 (a font unit is .025 b)
ASCENT = {'mid': UNIT // 2 - 2, 'base': UNIT - 2}      # the display stands in the middle of the picture / at its lower edge
TAG = 'rlk_hr_in'                            # every card of the scene
OPAQUE = -2                                  # text_opacity 254

Glyph = namedtuple('Glyph', 'cp px anchor')
_G = [('reed_near', (192, 256), 'base'), ('reed_mid', (256, 224), 'base'), ('reed_back', (256, 192), 'base'),
      ('bamboo_near', (136, 256), 'mid'), ('bamboo_dark', (176, 256), 'base'), ('leaves', (256, 160), 'mid'),
      ('rock_l', (224, 256), 'base'), ('rock_r', (224, 256), 'base'), ('rock_moss', (256, 256), 'base'), ('ledge', (256, 136), 'mid'),
      ('cherry', (256, 224), 'mid'), ('bokeh_pink', (256, 176), 'mid'), ('bokeh_green', (256, 176), 'mid'),
      ('petal', (144, 144), 'mid'), ('petal_back', (144, 144), 'mid'), ('leaf', (136, 136), 'mid'), ('dirt', (136, 136), 'mid'),
      ('fog', (256, 176), 'mid'), ('rays', (256, 256), 'mid'), ('glow', (160, 160), 'mid'), ('flare', (256, 136), 'mid'),
      ('brim', (256, 136), 'mid'), ('slab', (136, 256), 'base'), ('lantern', (144, 208), 'base'),
      ('leaves_r', (256, 160), 'mid'), ('cherry_tree', (256, 256), 'base')]
GLYPHS = {n: Glyph(0xE200 + i, px, a) for i, (n, px, a) in enumerate(_G)}

# ---- the picture as the client shows it -------------------------------------------------------------------------------------
FOV = 90                                     # the vertical field of view the places in the picture are given for
WIDE = 2 * math.tan(math.radians(FOV / 2)) * 16 / 9, 2 * math.tan(math.radians(FOV / 2))      # width, height of the picture 1 b away


def frames_of(her, p0, yaw0):
    """tick -> {'ST': (origin, yaw), 'HR': (her feet, yaw)}: the two frames of the scene in world coordinates (the stage is fixed)"""
    st = (tuple(p0), yaw0)

    def at(t):
        _fr, r, u, f, yaw = her(t)
        return {'ST': st, 'HR': (C.to_world(('ST', r, u, f), {'ST': st}), yaw0 + yaw)}
    return at


class Rail:
    """The lens as the client moves it: between two placements of the camera the entity goes straight and turns evenly (cam.Track)."""

    def __init__(self, track, frames):
        self.shots = []
        for s in track.shots:
            if s.way:
                self.shots.append((s, None))
                continue

            def ent(eye, look, at, keep=None):
                e, k = (C.to_world(p, frames(at)) for p in (eye, look))
                y, p = keep or tuple(C.quant(v) for v in C.yaw_pitch(e, k))
                f = C.forward(y, p)
                return tuple(e[i] + C.BACK * f[i] for i in range(3)), (y, p)
            p, r = ent(s.eye, s.look, s.t)
            segs = [(s.t, s.t, p, r, p, r)]
            for k in s.keys:
                p0, r0 = self._mix(segs[-1], k.t)
                p1, r1 = ent(k.eye, k.look, k.at, r0 if k.keep else None)
                segs.append((k.t, k.t + max(1, k.dur), p0, r0, p1, r1))
            self.shots.append((s, segs))

    @staticmethod
    def _mix(seg, t):
        t0, t1, p0, r0, p1, r1 = seg
        u = 1.0 if t1 <= t0 else max(0.0, min(1.0, (t - t0) / (t1 - t0)))
        turn = (r1[0] - r0[0] + 180.0) % 360.0 - 180.0
        return tuple(a + (b - a) * u for a, b in zip(p0, p1)), (r0[0] + turn * u, r0[1] + (r1[1] - r0[1]) * u)

    def at(self, t, shot=None):
        """(eye, yaw, pitch) at tick t (`shot`: of the shot that is live at that tick)"""
        t_live = t if shot is None else shot
        s, segs = [x for x in self.shots if x[0].t <= t_live][-1]
        if s.way:
            return s.way.at(max(t, s.t))
        p, (y, pt) = self._mix([x for x in segs if x[0] <= max(t, s.t)][-1], t)
        f = C.forward(y, pt)
        return tuple(p[i] - C.BACK * f[i] for i in range(3)), y, pt


def axes(yaw, pitch):
    """(right, up, towards the viewer) of a card with this rotation, as its viewer sees it"""
    f = C.forward(yaw, pitch)
    a = math.radians(yaw)
    r = (math.cos(a), 0.0, math.sin(a))
    return r, (f[1] * r[2] - f[2] * r[1], f[2] * r[0] - f[0] * r[2], f[0] * r[1] - f[1] * r[0]), f


def _f(v, n=4):
    v = round(v, n) + 0.0
    return ('%.*f' % (n, v)).rstrip('0').rstrip('.') + 'f'


def _op(v):
    """text_opacity as the signed byte it is stored in"""
    v = int(round(v))
    return f'{v - 256 if v > 127 else v}b'


def _at(v):
    """a coordinate for a command: never a whole number (a whole x or z stands for the middle of its block)"""
    v = round(v, 3)
    return '%.3f' % (v if abs(v - round(v)) > 5e-4 else v + .001)


class Card:
    """One card: where it stands, and its states: [(tick, interpolation ticks, {x y z (blocks, its own axes) h w roll op light})]"""

    def __init__(self, glyph, pos, rot, t0, t1, state, tag, group):
        self.g, self.pos, self.rot, self.t0, self.t1, self.tag, self.group = glyph, pos, rot, t0, t1, tag, group
        self.keys = [(t0, 0, state)]
        self.path, self.glide = [], 0            # the placements of one that flies: (tick, ticks, position, rotation); its teleport_duration
        self.cut = None                          # one that is there before its shot: the tick of the cut at which it is shown

    def to(self, t, dur, **st):
        """from tick t on it goes to this state in `dur` ticks (what is not named stays)"""
        assert t > self.keys[-1][0] and set(st) <= set(self.keys[0][2]) and t < self.t1, (self.g, t, st)
        self.keys.append((t, dur, {**self.keys[-1][2], **st}))
        return self

    def sway(self, amp, period=96, phase=0.0, t0=None, t1=None):
        """a slow swing about its foot / middle: a key each eighth of the period, straight between them"""
        a, b, base, s = t0 if t0 is not None else self.t0 + 1, t1 or self.t1, self.keys[-1][2]['roll'], period // 8
        for t in range(a, b - 1, s):
            self.to(t, s, roll=base + amp * math.sin(2 * math.pi * ((t + s - a) / period + phase)))
        return self

    def at(self, t):
        """its state at a tick (straight interpolation)"""
        cur = dict(self.keys[0][2])
        for i, (k, d, st) in enumerate(self.keys[1:], 1):
            if t < k:
                break
            u = 1.0 if d <= 0 else min(1.0, (t - k) / d)
            end = self.keys[i + 1][0] if i + 1 < len(self.keys) else None
            if end is not None and t >= end and d > 0:
                u = min(1.0, (end - k) / d)
            cur = {n: (cur[n] + (st[n] - cur[n]) * u if n != 'light' else st[n]) for n in cur}
        return cur

    def corners(self, t):
        """[top left, bottom left, bottom right, top right] in the world at tick t (the pictures of the tools)"""
        pos, rot = self.place(t)
        s, (r, u, f) = self.at(t), axes(*rot)
        px = GLYPHS[self.g].px
        w, h = s['h'] * px[0] / px[1] * s['w'], s['h']
        lo = -h / 2 if GLYPHS[self.g].anchor == 'mid' else 0.0
        c, n = math.cos(math.radians(s['roll'])), math.sin(math.radians(s['roll']))
        out = []
        for x, y in ((-w / 2, lo + h), (-w / 2, lo), (w / 2, lo), (w / 2, lo + h)):
            x, y = s['x'] + x * c - y * n, s['y'] + x * n + y * c
            out.append(tuple(pos[i] + r[i] * x + u[i] * y + f[i] * s['z'] for i in range(3)))
        return out

    def place(self, t):
        """(position, rotation) at tick t: the last placement reached, on the way to it (teleport_duration)"""
        pos, rot = self.pos, self.rot
        for k, d, p1, r1 in self.path:
            if t < k:
                break
            u = min(1.0, (t - k) / d) if d else 1.0
            turn = (r1[0] - rot[0] + 180.0) % 360.0 - 180.0
            pos, rot = tuple(a + (b - a) * u for a, b in zip(pos, p1)), (rot[0] + turn * u, rot[1] + (r1[1] - rot[1]) * u)
        return pos, rot

    # ---- commands
    def _tf(self, st, keys=None):
        """the transformation (only the parts that differ between two states)"""
        parts = {'translation': f"[{_f(st['x'])},{_f(st['y'])},{_f(st['z'])}]",
                 'left_rotation': f"[0f,0f,{_f(math.sin(math.radians(st['roll']) / 2), 5)},{_f(math.cos(math.radians(st['roll']) / 2), 5)}]",
                 'scale': f"[{_f(st['h'] * st['w'])},{_f(st['h'])},1f]"}
        return ','.join(f'{k}:{v}' for k, v in parts.items() if keys is None or k in keys)

    def summon(self, t=None):
        """its summon in the state it has at tick t (None: its first one)"""
        st = self.keys[0][2] if t is None else self.at(t)
        tags = ','.join(f'"{x}"' for x in ('rlk_room', 'rlk_mb_aux', TAG, self.group, self.tag, *([f'{TAG}_s{self.cut}'] if self.cut else ())))
        pos, rot = (self.pos, self.rot) if t is None else self.place(t)
        x, y, z = map(_at, pos)
        return (f'summon minecraft:text_display {x} {y} {z} {{Tags:[{tags}],Rotation:[{_f(rot[0], 2)},{_f(rot[1], 2)}],'
                f'teleport_duration:{self.glide},background:0,text_opacity:{_op(st["op"])},shadow:0b,see_through:0b,line_width:1000,view_range:{0 if self.cut and t is None else 3}f,'
                f'brightness:{{sky:{st["light"][0]},block:{st["light"][1]}}},'
                f'text:{{text:"\\u{GLYPHS[self.g].cp:04x}",font:"{FONT}",color:"white",shadow_color:0}},'
                f'transformation:{{{self._tf(st)},right_rotation:[0f,0f,0f,1f]}}}}')

    def merge(self, i):
        """its i-th state as a line"""
        (_t0, _d0, a), (_t, d, b) = self.keys[i - 1], self.keys[i]
        kt = [k for k, n in (('translation', 'xyz'), ('left_rotation', ('roll',)), ('scale', 'hw')) if any(abs(a[q] - b[q]) > 1e-9 for q in n)]
        body = [f'start_interpolation:0,interpolation_duration:{int(d)}']
        if abs(a['op'] - b['op']) > .5:
            body.append(f'text_opacity:{_op(b["op"])}')
        if a['light'] != b['light']:
            body.append(f'brightness:{{sky:{b["light"][0]},block:{b["light"][1]}}}')
        if kt:
            body.append(f'transformation:{{{self._tf(b, kt)}}}')
        return f'execute as @e[type=minecraft:text_display,tag={self.tag},limit=1] run data merge entity @s {{{",".join(body)}}}'


class Set:
    """The set of the scene: cards, the moon, the picture effect, the light on the figures, by tick."""

    def __init__(self, track, frames):
        self.track, self.frames, self.rail = track, frames, Rail(track, frames)
        self.cards, self.moons, self.fxs, self.lights, self.n = [], [], [], [], 0

    # ---- places
    def pic(self, t, px, py, d):
        """a card parallel to the picture of tick t: its anchor at (px, py) of the picture (0, 0 = top left), d b before the lens"""
        e, yaw, pitch = self.rail.at(t)
        r, u, f = axes(yaw + 180.0, -pitch)
        x, y = (px - .5) * WIDE[0] * d, (.5 - py) * WIDE[1] * d
        return tuple(e[i] + r[i] * x + u[i] * y - f[i] * d for i in range(3)), (yaw + 180.0, -pitch)

    def stand(self, p, t):
        """an upright card at a point of the stage, turned to the lens of tick t"""
        w, e = C.to_world(p, self.frames(t)), self.rail.at(t)[0]
        return w, (C.yaw_pitch(w, (e[0], w[1], e[2]))[0], 0.0)

    def passes(self, p, t0, t1):
        """the tick from t0 to t1 in which the lens is nearest to a point of the stage"""
        return min(range(t0, t1), key=lambda t: math.dist(C.to_world(p, self.frames(t)), self.rail.at(t)[0]))

    def foot(self, t, px, d):
        """an upright card whose foot stands on the ground `d` b before the lens, at px of the picture of tick t"""
        (x, _y, z), (yaw, _p) = self.pic(t, px, .5, d)
        return (x, self.frames(t)['ST'][0][1], z), (yaw, 0.0)

    # ---- things
    def put(self, glyph, t0, t1, where, h, w=1.0, roll=0.0, op=254, light=(15, 15), pre=1):
        """A card from the cut at t0 to t1. A new display is drawn only after its first client tick, so it is made `pre` ticks ahead, unseen
        (view_range 0, which the client reads at every frame), and shown at the cut itself: never in the shot before, never late."""
        self.n += 1
        c = Card(glyph, where[0], where[1], max(0, t0 - pre), t1, dict(x=0.0, y=0.0, z=0.0, h=h, w=w, roll=roll, op=op, light=light), f'{TAG}_{self.n}', f'{TAG}_g{t1}')
        c.cut = t0 if t0 > c.t0 else None
        self.cards.append(c)
        return c

    def fly(self, glyph, t0, t1, path, every=3, pre=0, **kw):
        """A card on a path through the PICTURE: path(t) = (px, py, d, h, w, roll). A placement every `every` ticks, the client goes
        straight between them, as it does with the camera."""
        spot = lambda t: self.pic(t, *path(t)[:3])                  # noqa: E731
        px = path(t0)
        c = self.put(glyph, t0, t1, spot(t0), px[3], w=px[4], roll=px[5], pre=pre, **kw)
        c.glide = every
        for t in range(t0 + 1, t1 - 1, every):
            e = min(t + every, t1 - 1)
            q = path(e)
            c.path.append((t, every, *spot(e)))
            c.to(t, every, h=q[3], w=q[4], roll=q[5])
        return c

    def seen(self, t, p):
        """(px, py, d) of a point of the stage in the picture of tick t: the inverse of pic"""
        e, yaw, pitch = self.rail.at(t)
        r, u, f = axes(yaw + 180.0, -pitch)
        v = [a - b for a, b in zip(C.to_world(p, self.frames(t)), e)]
        x, y, d = (sum(a * b for a, b in zip(v, n)) for n in (r, u, f))
        return .5 - x / d / WIDE[0], .5 + y / d / WIDE[1], -d

    def moon(self, t, p, d, at=None):
        """From the cut at t the moon stands at p with a disc d b across (None: home). `at`: its face is parallel to the picture of that
        tick, only so the flat disc is round in it; behind the slabs it turns no further than the room between them and the field's
        clouds allows (its edge would be cut off)."""
        if not p:
            self.moons.append((t, MOON_HOME, 1.0, None))
            return
        w, face = C.to_world(p, self.frames(t)), None
        if at is not None:
            _eye, yaw, pitch = self.rail.at(at)
            yaw = (yaw + 360.0) % 360.0 - 180.0
            k = min(1.0, MOON_ROOM / (d / 2) / max(1e-6, math.hypot(math.sin(math.radians(yaw)), math.sin(math.radians(pitch))))) if w[2] < -29.0 else 1.0
            face = (yaw * k, -pitch * k)
        self.moons.append((t, w, d / MOON_D, face))

    def fx(self, t, name):
        """the night over the picture from the cut at t on (None: none); the lens under it: post.LENS"""
        self.fxs.append((t, name))

    def stack(self):
        """the lens and the night, in the order they are drawn in"""
        out = PF.Stack('intro')
        for (t, name), (end, _n) in zip(self.fxs, (*self.fxs[1:], (None, None))):
            if name:
                out.put(t, end, 'air', name)
        return out

    def light(self, t, her=None, actor=None, hat=None, ahead=False):
        """From the cut at t the light on her / on the guest / on her hat alone: (sky, block), None = their own. The client takes a new light over at
        its next tick, so at the cut itself a figure stands in the old light for the first moment of the new picture; `ahead`: a tick before the cut,
        in the last moment of the old one, for a figure that is not in that picture or is small in it."""
        self.lights.append((t, her, actor, hat, ahead))

    # ---- the commands: {tick: [lines]}
    def lines(self, body):
        """`body`: the selector of her body (her own light comes from the rig's stored look)"""
        out = {}

        def add(t, *ls):
            out.setdefault(t, []).extend(ls)
        for t1 in sorted({c.t1 for c in self.cards}):
            add(t1, f'kill @e[type=minecraft:text_display,tag={TAG}_g{t1}]')
        for t, p, s, r in self.moons:                       # (the second pair of cards, unseen, is there ahead: a new size is drawn only after the client's
            if t:                                           # next tick. The two change places at the cut, in the very picture in which the lens changes)
                add(t - MOON_PRE, *moon_next(p, s, r))
                add(t, *moon_next(p, s, r), 'function rlk:view/moon/swap')
            else:
                add(t, *moon_lines(p, s, r))
        for t, ls in self.stack().lines('@a[tag=player]').items():
            add(t, *ls)
        lit = (None, None, None)
        for t, her, actor, hat, ahead in self.lights:
            t -= ahead
            if her != lit[0] or hat != lit[2] and not hat:
                add(t, her_light(her) if her else f'execute as {body} run {HER_LIGHT}')
            if hat and (hat != lit[2] or her != lit[0]):
                add(t, hat_light(hat))
            if actor != lit[1]:
                add(t, actor_light(actor))
            lit = (her, actor, hat)
        for t in sorted({c.t0 for c in self.cards}):
            add(t, *self.summons([c for c in self.cards if c.t0 == t]))
        for t in sorted({c.cut for c in self.cards if c.cut}):
            add(t, f'execute as @e[type=minecraft:text_display,tag={TAG}_s{t}] run data merge entity @s {{view_range:3f}}')
        for c in self.cards:
            for i in range(1, len(c.keys)):
                add(c.keys[i][0], c.merge(i))
            for t, _d, p, r in c.path:
                add(t, f'execute as @e[type=minecraft:text_display,tag={c.tag},limit=1] run tp @s {" ".join(map(_at, p))} {L.num(r[0], 2)} {L.num(r[1], 2)}')
        return out

    def summons(self, cards, t=None):
        """the far ones first: the client draws the cards in this order"""
        def far(c):
            e, yaw, pitch = self.rail.at(self.track.shot_at(min(c.t0 + 2, c.t1 - 1)).t)
            f = C.forward(yaw, pitch)
            return -sum((c.pos[i] - e[i]) * f[i] for i in range(3))
        return [c.summon(t) for c in sorted(cards, key=far)]

    def view_again(self, t):
        """잠금이 풀렸다가 틱 t 에 다시 잡힐 때 되돌릴 줄: 풀릴 때 치워진 화면 효과와 제자리로 간 달 (카드와 그녀의 빛은 풀려도 남아 있다)"""
        stack = self.stack()
        out = [stack.add(r, '@a[tag=player]') for r in stack.at(t - 1)]
        m = [x for x in self.moons if x[0] < t]
        return out + (moon_lines(*m[-1][1:]) if m and m[-1][1] != MOON_HOME else [])

    def actor_again(self, t):
        """배우를 틱 t 에 다시 세울 때 걸 줄: 그 컷의 빛 (새 배우는 제 빛으로 선다)"""
        return [actor_light(actor) for _k, _her, actor, _hat, _a in [x for x in self.lights if x[0] <= t][-1:] if actor]

    def at_skip(self, t):
        """the lights and the cards of tick t on a set that was struck (a skip; the effects and the moon: `stack`, `view_again`)"""
        out = []
        for _k, her, actor, hat, _a in [x for x in self.lights if x[0] <= t][-1:]:
            out += ([her_light(her)] if her else []) + ([hat_light(hat)] if hat else []) + ([actor_light(actor)] if actor else [])
        return out + self.summons([c for c in self.cards if c.t0 < t < c.t1], t)


MOON_HOME, MOON_D = (889.0, 218.0, -34.0), 18.0            # view/moon/home; the disc at scale 1 (tools/field_cards.py: 18 b)
MOON_PRE = 2                                               # so many ticks before a cut the moon of the next shot is placed, unseen
MOON_ROOM = 2.5                                            # how far (b) the edge of a disc behind the slabs may lean to the front or to the back
STRIKE = f'kill @e[type=minecraft:text_display,tag={TAG}]'
HER_LIGHT = 'function rlk:boss/scarlet/rig/m/bright'       # her own light back, from the rig's stored look
ACTOR_LIGHT = (15, 13)


def moon_lines(p, s, r):
    """the field's moon to p at the size s; `r` (yaw, pitch): its face there (None: as the field turns it, upright)"""
    if p == MOON_HOME and s == 1.0:
        return ['function rlk:view/moon/home']
    x, y, z = map(_at, p)
    out = [f'function rlk:view/moon/set {{x:{x}d,y:{y}d,z:{z}d,s:{L.num(s)}}}']
    if r:
        at = f'execute positioned {x} {y} {z} rotated {L.num(r[0], 2)} {L.num(r[1], 2)} as @e[type=minecraft:text_display,tag=rlk_fc_'
        out += [at + 'moon] run tp @s ~ ~ ~ ~ ~', at + 'halo] run tp @s ^ ^ ^-0.2 ~ ~']
    return out


def moon_next(p, s, r):
    """the same for the pair of cards that waits unseen (rlk:view/moon/ready); rlk:view/moon/swap shows it"""
    x, y, z = map(_at, p)
    out = [f'function rlk:view/moon/ready {{x:{x}d,y:{y}d,z:{z}d,s:{L.num(s)}}}']
    if r or p == MOON_HOME:
        r = r or (0.0, 0.0)
        at = f'execute positioned {x} {y} {z} rotated {L.num(r[0], 2)} {L.num(r[1], 2)} as @e[type=minecraft:text_display,tag=rlk_fc_'
        out += [at + 'moon2] run tp @s ~ ~ ~ ~ ~', at + 'halo2] run tp @s ^ ^ ^-0.2 ~ ~']
    return out


def her_light(v):
    return f'execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {{brightness:{{sky:{v[0]},block:{v[1]}}}}}'


def hat_light(v):
    return f'execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {{brightness:{{sky:{v[0]},block:{v[1]}}}}}'


def actor_light(v):
    s, b = v or ACTOR_LIGHT
    return f'execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {{brightness:{{sky:{s},block:{b}}}}}'


# ---- the set of the scene, shot by shot ------------------------------------------------------------------------------------------
ST, HR, W = C.ST, C.HR, C.W
# the petal of I3: ticks after it comes loose, its place in the picture, its width in the picture, its distance (b), its lean (degrees)
PETAL = ((0, .30, .40, .012, 1.30, 20), (23, .31, .50, .019, 1.20, -30), (38, .35, .46, .022, 1.10, 35), (62, .42, .49, .034, .95, -20), (88, .42, .46, .058, .80, 40),
         (103, .38, .51, .056, .75, 25), (118, .46, .54, .050, .72, -15), (134, .43, .53, .052, .66, 45), (145, .42, .47, .056, .60, 30), (151, .43, .43, .068, .52, 55),
         (160, .39, .50, .086, .42, 80), (170, .26, .66, .100, .38, 100), (180, .02, 1.08, .110, .36, 130))
PETAL_LOOSE, PETAL_SPIN = 18, 46             # it comes loose so many ticks after the cut; ticks of one turn about its long axis


# I18: tick on the clip intro_end, the height of the brim's front (its soft lower edge in the picture at 70 degrees): it ends just under her eyes, over her mouth, while her head comes up (test_seq F3)
BRIM = ((0, .503), (2, .526), (3, .512), (4, .493), (5, .466), (6, .438), (8, .391), (10, .376), (12, .383), (14, .404), (18, .420), (28, .422), (34, .426), (38, .436), (42, .458), (44, .481))
# the light down the blade before her face: ticks after it starts, its place on it (0 = the hilt, 1 = the tip), its size (b)
GLINT = ((0, .46, .06), (2, .34, .22), (4, .20, .32), (6, .06, .42), (9, .0, .38), (13, .0, .06))


def petal_at(t):
    """(px, py, d, h, w, roll) of the petal t ticks after it came loose: a smooth curve through PETAL's places, turning about its long axis"""
    i = max(0, min(len(PETAL) - 2, next((k for k in range(len(PETAL) - 1) if t <= PETAL[k + 1][0]), len(PETAL) - 2)))
    a, b = PETAL[i], PETAL[i + 1]
    p, q = PETAL[max(0, i - 1)], PETAL[min(len(PETAL) - 1, i + 2)]
    u = (t - a[0]) / (b[0] - a[0])
    out = []
    for n in range(1, 6):
        ma, mb = ((b[n] - p[n]) / (b[0] - p[0]) * (b[0] - a[0]), (q[n] - a[n]) / (q[0] - a[0]) * (b[0] - a[0]))
        out.append((2 * u ** 3 - 3 * u * u + 1) * a[n] + (u ** 3 - 2 * u * u + u) * ma + (3 * u * u - 2 * u ** 3) * b[n] + (u ** 3 - u * u) * mb)
    x, y, share, d, roll = out
    h = share * WIDE[0] * d / .60
    return x, y, d, h, .34 + .66 * abs(math.cos(math.pi * t / PETAL_SPIN)), roll


def motes(S, *spans):
    """Specks of light that drift through the air of a shot: span = (t0, t1, how many, the tick whose picture they hang in)"""
    rnd = random.Random(5)
    for t0, t1, n, at in spans:
        for i in range(n):
            d = rnd.uniform(1.8, 4.2)
            c = S.put('glow', t0, t1, S.pic(at, .04 + .92 * (i + rnd.random()) / n, rnd.uniform(.12, .82), d), rnd.uniform(.012, .026) * d, op=rnd.choice((90, 130, 180)))
            c.to(max(t0, 2), t1 - max(t0, 2), x=rnd.uniform(-.12, .12) * d, y=rnd.uniform(.03, .14) * d)


def dress(S, cut, e, e2):
    """The whole set. cut: shot -> its first tick (api.CS0_CUTS); e(event, d), e2(event, d): the tick of an event of her first clip / of her second one, d ticks
    later, on the scene's clock."""
    put, pic, stand = S.put, S.pic, S.stand
    names, first = list(cut), sorted(cut.values())
    span = lambda n: (cut[n], first[first.index(cut[n]) + 1])        # noqa: E731  the first tick of a shot and of the next one
    (I1, I2), (_, I3), (_, I5), (_, I6), (_, I8), (_, I9), (_, I10), (_, I10B), (_, I11), (_, I12), (_, I13), (_, I14), (_, I15), (_, I16), (_, I18) = map(span, names[:-1])
    mid = lambda a, b, k=.5: round(a + (b - a) * k)                   # noqa: E731  a tick in a shot: the picture its cards are placed in
    end = e2('end')
    motes(S, (I3, I3 + 90, 12, I3 + 28), (I8, I9, 12, mid(I8, I9)), (I12, I13, 14, mid(I12, I13)), (I15, I16, 12, mid(I15, I16, .8)))
    # ---- the night over the picture: cs0_close where a figure stands right before the lens (both are up once under the black of the arrival:
    # the client builds an effect's programs when it first shows it)
    S.fx(0, 'cs0_close')
    S.fx(12, 'cs0')
    # (it changes at a cut only; the two differ in the light on the figure, not in what is sharp. The last one stays to the end: the tick in which the player is
    # let go puts the same night on the play, view/post/grade)
    for t, n in ((I3, 'cs0_close'), (I8, 'cs0'), (I9, 'cs0_close'), (I10, 'cs0'), (I10B, 'cs0_close'), (I12, 'cs0'), (I13, 'cs0_close'),
                 (I14, 'cs0'), (I18, 'cs0_close'), (e2('stance', 7), 'cs0')):          # (the last one under the white arc of her turn)
        S.fx(t, n)
    # ---- the moon: where it hangs and how wide the disc is
    at1, at3, at6, at8, at13, at14 = mid(I1, I2, .7), I3 + 20, mid(I6, I8, .3), mid(I8, I9), mid(I13, I14), mid(I14, I15)
    S.moon(I1, ST(0, 27, 58), 27, at=at1)
    S.moon(I3, ST(0, 20, 58), 30, at=at3)
    S.moon(I5, ST(0, 20, 58), 30, at=I5)
    S.moon(I6, W(*pic(at6, .39, .32, 22)[0]), 13, at=at6)
    S.moon(I8, W(*pic(at8, .60, .40, 21)[0]), 13.4, at=at8)
    S.moon(I9, ST(0, 17.5, 58), 30, at=mid(I9, I10))
    S.moon(I10, ST(0, 19, 58), 26, at=mid(I10, I10B))
    S.moon(I12, ST(2.6, 12.6, 47), 21.7, at=mid(I12, I13))
    S.moon(I13, W(*pic(at13, .80, .37, 22)[0]), 21, at=at13)
    S.moon(I14, W(*pic(at14, .13, .30, 23.4)[0]), 13, at=at14)
    S.moon(I15, ST(-1.4, 9.0, 46), 44, at=mid(I15, I16, .6))
    S.moon(I16, ST(3.4, 9.0, 44.7), 24, at=e('land', 6))
    S.moon(I18, None, 18)
    # ---- the light on the figures: (sky, block). Dim figures take the sky's part, the moonlight: the arena's block light is a lantern's orange
    HAT = (9, 0)                                                    # seen from below the brim is a dark band
    S.light(0, hat=HAT)
    S.light(I8, her=(15, 8), hat=(4, 0))
    S.light(I9, hat=HAT)
    S.light(I10, actor=(0, 1), hat=HAT, ahead=True)
    S.light(I10B, hat=HAT)
    S.light(I12, her=(0, 1), hat=(0, 1))
    S.light(I13, hat=HAT, ahead=True)
    S.light(I15, her=(15, 8), hat=(9, 0))
    S.light(I16, her=(3, 0), hat=(3, 0))
    S.light(e('land', -5), hat=HAT)
    S.light(I18, hat=(8, 0), ahead=True)
    S.light(e2('stance', 18))
    # ---- I1: reeds and thin trunks either side of the path
    for r, f, h, ph in ((-2.0, -2.4, 1.35, 0), (-3.1, -1.2, 1.5, .3), (2.1, -2.1, 1.3, .55), (3.2, -.9, 1.5, .8), (-1.9, .6, 1.3, .2), (2.3, 1.3, 1.35, .7)):
        put('reed_mid', I1, I2, stand(ST(r, 0, f), at1), h).sway(3.0, phase=ph)
    for g, x, d, h in (('cherry_tree', .20, 25, 9.0), ('cherry_tree', .80, 23, 8.4), ('lantern', .335, 19, 2.6), ('lantern', .655, 21, 2.6), ('bamboo_dark', .07, 13, 9.5), ('bamboo_dark', .92, 12, 9.0)):
        put(g, I1, I2, S.foot(at1, x, d), h)
    # ---- I2: the lens goes along with the guest, reeds pass low before it. Nothing tall stands between the two (the user, 12-24: no trunks past the lens)
    at = mid(I2, I3)
    for i in range(9):                                               # (each one turned to the lens of the tick in which it passes)
        p = ST((1.70, 1.55, 1.62)[i % 3], -.1, -6.1 + .86 * i)
        put('reed_near', I2, I3, stand(p, S.passes(p, I2, I3)), (.92, .84, .95, .88)[i % 4], pre=1).sway(4.0, phase=i * .37)
    for g, x, d, h in (('cherry_tree', .66, 13, 7.0), ('lantern', .22, 9, 2.4), ('bamboo_dark', .90, 11, 8.0)):
        put(g, I2, I3, S.foot(at, x, d), h, pre=1)
    # ---- I3: a branch before the moon; the lens sinks after the petal, past lanterns and blossom far behind, to her hand before the mossy rock
    for x, y, d, h, a, ph in ((.88, .14, 3.1, 3.3, 4, .2), (.71, .33, 2.8, 2.3, -6, .5), (.93, .54, 2.6, 2.9, 10, .8)):
        put('cherry', I3, I5, pic(at3, x, y, d), h, roll=a).sway(1.2, period=112, phase=ph, t1=I3 + 150)
    put('rock_moss', I3, I5, stand(HR(-.55, .05, 1.62), I3 + 125), 1.35)
    at = I3 + 174
    for g, x, d, h in (('lantern', .20, 11, 2.6), ('cherry_tree', .335, 17, 7.0), ('cherry_tree', .72, 15, 6.4), ('lantern', .64, 10, 2.4)):
        put(g, I3, I5, S.foot(at, x, d), h)
    t0 = I3 + PETAL_LOOSE
    S.fly('petal', t0, t0 + PETAL[-1][0] + 1, lambda t: petal_at(t - t0))
    # ---- I5: her profile
    at = mid(I5, I6)
    put('reed_near', I5, I6, pic(at, .90, 1.26, .75), 1.12).sway(3.0)
    for g, x, d, h in (('cherry_tree', .78, 14, 6.6), ('lantern', .66, 10, 2.5), ('cherry_tree', .10, 15, 6.4)):
        put(g, I5, I6, S.foot(at, x, d), h)
    # ---- I6: the bottle before the moon, reeds against its light
    for x, y, d, h, ph in ((.12, .92, 2.2, 1.9, 0), (.36, .94, 2.7, 2.0, .4), (.60, .92, 3.0, 2.0, .7)):
        put('reed_mid', I6, I8, pic(at6, x, y, d), h).sway(3.0, phase=ph)
    # (a lantern and blossom far behind her when the lens has come round)
    at = mid(I6, I8, .8)
    for g, x, d, h in (('lantern', .10, 9, 2.4), ('cherry_tree', .22, 15, 6.6), ('cherry_tree', .93, 14, 6.0)):
        put(g, I6, I8, S.foot(at, x, d), h)
    for x, y, d, h, ph in ((.10, 1.04, 2.2, 2.0, 0), (.62, .98, 2.8, 2.0, .4)):
        put('reed_mid', I6, I8, pic(at, x, y, d), h).sway(3.0, phase=ph)
    # ---- I8: with her eyes: the branch on the right, trunks on the left
    for x, y, d, h, a, ph in ((.90, .10, 2.7, 2.8, 6, 0), (.79, .30, 2.4, 1.7, -4, .3), (.97, .40, 2.2, 2.2, 12, .6)):
        put('cherry', I8, I9, pic(at8, x, y, d), h, roll=a).sway(1.2, phase=ph)
    put('bamboo_dark', I8, I9, pic(at8, .13, 1.02, 3.4), 7.2)
    # ---- I9: the drink
    at = mid(I9, I10)
    put('reed_near', I9, I10, pic(at, .07, 1.28, .9), 1.45).sway(3.0)
    for g, x, d, h in (('cherry_tree', .12, 13, 6.6), ('lantern', .055, 9, 2.4), ('cherry_tree', .97, 16, 7.0)):
        put(g, I9, I10, S.foot(at, x, d), h)
    # ---- I10: the guest's outline before the field: lanterns and blossom either side of the path
    at = mid(I10, I10B)
    for g, x, d, h in (('cherry_tree', .10, 13, 8.0), ('cherry_tree', .80, 14, 8.4), ('bamboo_dark', .035, 10, 9.0), ('bamboo_dark', .31, 13, 8.6), ('bamboo_dark', .655, 14, 8.6), ('lantern', .24, 9, 2.9), ('lantern', .60, 9.5, 2.9)):
        put(g, I10, I10B, S.foot(at, x, d), h)
    for x, d, h, ph in ((.06, 1.5, 1.5, 0), (.33, 2.4, 1.3, .5)):
        put('reed_near', I10, I10B, pic(at, x, 1.06, d), h).sway(4.0, phase=ph)
    # ---- I10b: a lantern and blossom far behind her
    at = mid(I10B, I11)
    for g, x, d, h in (('lantern', .13, 9, 2.5), ('cherry_tree', .25, 15, 6.6), ('cherry_tree', .90, 13, 6.2), ('lantern', .80, 12, 2.5)):
        put(g, I10B, I11, S.foot(at, x, d), h)
    # ---- I11: the light between her hands
    at, t0 = mid(I11, I12), e('grip', 8)
    for g, x, d, h in (('cherry_tree', .13, 14, 6.4), ('cherry_tree', .90, 13, 6.4)):
        put(g, I11, I12, S.foot(at, x, d), h)
    c = put('glow', t0, t0 + 32, pic(t0 + 8, .53, .53, .47), .14, op=26, pre=0)
    c.to(t0 + 1, 5, op=254, h=.92).to(t0 + 7, 6, h=.74).to(t0 + 14, 6, h=.88).to(t0 + 21, 10, op=26, h=.20)
    c = put('flare', t0 + 2, t0 + 32, pic(t0 + 8, .53, .53, .455), .12, op=26, pre=0)
    c.to(t0 + 3, 4, op=254, h=.70).to(t0 + 8, 6, h=.50).to(t0 + 15, 5, h=.62).to(t0 + 21, 10, op=26, h=.10)
    # ---- I12: her outline: black rocks left and right, thin trunks, leaves, white reeds at her feet, the edge of the ground
    at = mid(I12, I13)
    put('bamboo_dark', I12, I13, stand(ST(-1.75, 0, 19.0), at), 5.2, w=1.35)
    for x, y, d, h, ph in ((.33, .86, 2.9, .95, 0), (.45, .87, 2.7, .8, .3), (.60, .86, 3.0, .95, .6), (.71, .87, 2.6, .9, .1)):
        put('reed_back', I12, I13, pic(at, x, y, d), h).sway(4.0, phase=ph)
    put('rock_l', I12, I13, pic(at, -.01, 1.12, 2.0), 5.7, w=1.24)
    put('rock_r', I12, I13, pic(at, 1.04, 1.12, 2.1), 6.0, w=1.24)
    for x, y, d, h, ph in ((.02, .86, 1.75, 1.0, .2), (.16, .88, 1.85, .85, .5), (.76, .86, 1.9, .95, .4), (.90, .88, 1.8, 1.1, .8)):      # at the rocks' feet
        put('reed_mid', I12, I13, pic(at, x, y, d), h).sway(4.0, phase=ph)
    put('ledge', I12, I13, pic(at, .06, 1.03, 1.7), 1.25, w=2.6)
    put('ledge', I12, I13, pic(at, 1.02, 1.05, 1.65), 1.25, w=2.6)
    put('leaves', I12, I13, pic(at, .13, .13, 1.6), 2.0).sway(1.2)
    put('leaves_r', I12, I13, pic(at, .93, .11, 1.9), 2.1).sway(1.2, phase=.4)
    # ---- I13: her face, the blurred moon beside it, blurred trunks and lit leaves on the other side
    put('fog', I13, I14, pic(at13, .18, .40, 9.0), 9.0, w=1.3, op=150)
    for x, d, h in ((.055, 6.4, 15.0), (.235, 7.4, 16.0)):
        put('bamboo_near', I13, I14, pic(at13, x, .46, d), h, w=.26)
    for g, x, y, d, h, ph in (('leaves', .13, .13, 5.6, 4.2, 0), ('leaves_r', .30, .30, 6.6, 3.6, .4), ('leaves_r', .97, .12, 6.0, 4.0, .7)):
        put(g, I13, I14, pic(at13, x, y, d), h).sway(1.4, period=112, phase=ph)
    # ---- I14: the field: reeds before the lens, a gust goes over them
    for i, (x, y, d, h) in enumerate(((.10, .74, .95, 1.2), (.34, .82, 1.05, 1.2), (.58, .80, 1.15, 1.3), (.80, .74, 1.0, 1.25), (.97, .80, .9, 1.1))):
        g = at14 - 6 + 5 * i
        c = put('reed_near', I14, I15, pic(at14, x, y + h * .72 / d, d), h * 1.22).sway(3.0, phase=i * .17, t1=at14 - 7)
        c.to(g, 8, roll=-15).to(g + 9, 12, roll=3).to(g + 22, 14, roll=-3)
    for g, x, d, h in (('cherry_tree', .64, 12, 7.0), ('slab', .93, 11, 9.5), ('lantern', .36, 11, 2.3), ('lantern', .54, 14, 2.4), ('bamboo_dark', .16, 10, 8.5), ('bamboo_dark', .46, 15, 9.0)):
        put(g, I14, I15, S.foot(at14, x, d), h)
    # ---- I15: thin trunks on both sides of her way (the lens goes back past them), where she stops leaves over her and a branch; the
    # reeds at her feet are pressed flat when she leaps
    far, near, leap = mid(I15, I16, .35), mid(I15, I16, .8), e('leap')
    for i, (r, f, h) in enumerate(((-7.2, 23.6, 7.4), (7.6, 24.4, 6.8), (-5.2, 19.4, 6.4), (5.3, 18.6, 6.6), (-3.5, 15.6, 5.8), (3.5, 15.0, 6.0))):
        put('bamboo_dark', I15, I16, stand(ST(r, 0, f), far if i < 4 else near), h).sway(.5, period=80, phase=i * .23)
    put('rock_l', I15, I16, stand(ST(-19.5, -.4, 25.0), far), 13.5, w=2.2)
    put('rock_r', I15, I16, stand(ST(19.8, -.4, 25.6), far), 14.0, w=2.2)
    put('leaves', I15, I16, stand(ST(-3.2, 3.8, 15.5), near), 1.7).sway(1.4, phase=.1)
    put('leaves_r', I15, I16, stand(ST(3.3, 3.7, 14.9), near), 1.7).sway(1.4, phase=.5)
    for r, f, h in ((7.2, 21.0, 5.6), (-8.0, 24.0, 5.4)):
        put('cherry_tree', I15, I16, stand(ST(r, -.1, f), near), h)
    for i, (r, f, h) in enumerate(((-1.05, 14.3, 1.15), (1.1, 14.2, 1.2), (-1.25, 13.1, 1.0), (1.35, 13.0, 1.05))):
        put('reed_mid', I15, I16, stand(ST(r, 0, f), near), h).sway(4.0, phase=i * .21, t1=leap - 8).to(leap, 2, roll=-58 if r < 0 else 58)
    for i, (x0, x1, y1, a) in enumerate(((.38, .22, .30, 40), (.46, .40, .10, -30), (.55, .62, .16, 70), (.63, .82, .36, -60))):
        S.fly('leaf', leap - 1, I16, lambda t, p=(x0, x1, y1, a): (p[0] + (p[1] - p[0]) * (t - leap + 1) / 4, .86 + (p[2] - .86) * (t - leap + 1) / 4, 1.3, .22, 1.0, p[3] + 30 * (t - leap + 1)), every=1)
    # ---- I16: what the push throws up; the fog she vanishes in and comes out of, the rays behind her on the way down, leaves past the
    # lens; earth and leaves out of the ground where she lands, the reeds pressed outward
    # (the two slabs left and right of the moon, as tall as they look from the ground; lanterns; the one she lands beside stands from I16 + 20)
    land, top = e('land'), I16 + 20
    for r, f in ((-3.4, 14.5), (6.0, 13.8)):
        put('slab', I16, I18, stand(ST(r, -.4, f), I16 + 2), 15.0, w=.42)
    for r, f, h in ((-3.5, 10.4, 10.5), (5.5, 9.8, 11.0)):
        put('bamboo_dark', I16, I18, stand(ST(r, 0, f), I16 + 2), h)
    for r, f, h in ((-6.4, 15.0, 7.4), (10.2, 15.2, 7.6)):
        put('cherry_tree', I16, I18, stand(ST(r, -.2, f), I16 + 2), h)
    put('cherry_tree', top + 4, I18, S.foot(land + 8, .10, 9.5), 5.4)
    put('cherry_tree', top + 4, I18, S.foot(land + 8, .99, 10.5), 6.0)
    for r, f, h, t0, t1 in ((-3.8, 8.9, 2.6, I16, top), (5.5, 8.2, 2.6, I16, top), (2.7, 9.3, 2.0, top, I18)):
        put('lantern', t0, t1, stand(ST(r, 0, f), I16 + 2 if t0 < top else land + 12), h)
    for x, y, d, h, ph in ((.93, 1.02, 1.3, 1.5, 0), (.80, 1.05, 1.9, 1.7, .4), (.07, 1.0, 1.7, 1.5, .7)):
        c = put('reed_near', I16, I18, pic(land + 8, x, y, d), h).sway(3.0, phase=ph, t1=land - 6)
        c.to(land, 4, roll=-34).to(land + 5, 14, roll=4).to(land + 20, 7, roll=0)
    c = put('fog', I16 + 8, top + 18, pic(top, .50, .40, 1.9), 9.0, w=1.5, op=26, pre=0)
    c.to(I16 + 9, 8, op=250).to(I16 + 18, 8, h=10.4).to(top + 6, 7, op=26, h=12.0)
    c = put('fog', I16 + 8, top + 18, pic(top, .38, .62, 1.7), 4.6, w=1.7, roll=14, op=26, pre=0)
    c.to(I16 + 10, 9, op=190, x=.25).to(top, 6, x=.5, h=5.4).to(top + 6, 6, op=26, x=.7, h=6.4)
    c = put('rays', top, top + 18, pic(top + 6, .50, .44, 30.0), 40.0, w=1.5, op=26, pre=0)      # (behind 26 b: a nearer card tears the haze of the sky)
    c.to(top + 1, 5, op=240, h=55.0, roll=6).to(top + 7, 6, op=150, h=75.0, roll=12).to(top + 13, 4, op=26, h=85.0, roll=14)
    for i, (x0, y0, x1, y1, a) in enumerate(((.30, .30, -.10, .75, 60), (.66, .22, 1.10, .58, -50), (.55, .75, .42, 1.25, 110), (.80, .70, 1.15, 1.10, 20))):
        S.fly('leaf', top + 3 + i, top + 15, lambda t, p=(x0, y0, x1, y1, a, top + 3 + i): (p[0] + (p[2] - p[0]) * (t - p[5]) / 10, p[1] + (p[3] - p[1]) * (t - p[5]) / 10,
              .9, .16, 1.0, p[4] + 14 * (t - p[5])), every=2)
    for i, (x, v, w, h, g) in enumerate(((.12, -.013, .30, .5, 'dirt'), (.30, -.006, .36, .7, 'dirt'), (.47, .006, .34, .6, 'dirt'), (.60, .013, .27, .45, 'dirt'),
                                        (.22, -.010, .42, .34, 'leaf'), (.54, .011, .40, .34, 'leaf'))):
        S.fly(g, land + 1, land + 22, lambda t, p=(x, v, w, h, i): (p[0] + p[1] * (t - land - 1), .82 - p[2] * 4 * ((t - land - 1) / 19) * (1 - (t - land - 1) / 19) * 1.25 + .3 * ((t - land - 1) / 19) ** 3,
              1.5, p[3], 1.0, 9 * (t - land - 1) * (1 if p[4] % 2 else -1)), every=2)
    # ---- I18: the front of the brim over her eyes, so close to the lens that it is a dark band; it goes up when she lifts it. Behind her
    # spots of light
    low = lambda t: BRIM[0][1] if t <= BRIM[0][0] else next((a[1] + (b[1] - a[1]) * (t - a[0]) / (b[0] - a[0]) for a, b in zip(BRIM, BRIM[1:]) if t <= b[0]), BRIM[-1][1])      # noqa: E731
    lift = lambda t: C.smooth((t - e2('brim', 1)) / 15)                # noqa: E731
    S.fly('brim', I18, e2('smile'), lambda t: (.5, low(t - I18) - .312 - .85 * lift(t), .16, .327, 1.45, -3 - 9 * lift(t)), every=2, pre=1)
    # (the lanterns, the blossom and the trunks round the way to the slabs: colour in the blur behind her face. They go with the haze: the last picture of the
    # scene is the first one of play, so nothing stands in it that is not in the arena itself)
    haze, gone = e2('brim', -4), e2('smile', 2)
    for g, x, d, h in (('cherry_tree', .375, 27, 8.6), ('cherry_tree', .635, 28, 9.0), ('bamboo_dark', .325, 24, 9.6), ('bamboo_dark', .685, 24, 9.6), ('lantern', .425, 22, 2.8), ('lantern', .575, 22, 2.8)):
        put(g, I18, gone, S.foot(end - 12, x, d), h).to(haze, 22, op=26)
    put('fog', I18, gone, pic(I18 + 24, .56, .50, 7.4), 8.6, w=1.7, op=250).to(haze, 22, op=26)
    for g, x, y, d, h, op in (('glow', .74, .46, 7.2, 7.5, 200), ('glow', .27, .46, 7.2, 6.0, 170), ('leaves_r', .93, .46, 6.8, 3.0, 254), ('bokeh_pink', .15, .50, 6.6, 7.0, 254), ('bokeh_green', .80, .50, 6.6, 6.4, 200)):
        put(g, I18, gone, pic(I18 + 24, x, y, d), h, op=op).to(haze, 22, op=26)
    t1 = e2('draw', 6)

    def glint(t):                                                   # the light runs down the blade to her hands, a flare that dies there
        k = t - t1
        i = max(0, next((n for n in range(1, len(GLINT)) if k <= GLINT[n][0]), len(GLINT) - 1))
        a, b = GLINT[i - 1], GLINT[i]
        u = min(1.0, max(0.0, (k - a[0]) / (b[0] - a[0])))
        v, h, q = a[1] + (b[1] - a[1]) * u, a[2] + (b[2] - a[2]) * u, min(1.0, max(0.0, k / 5))
        hilt, tip = (.23 + .02 * q, 1.06 - .02 * q, 6.03), (.13 + .12 * q, 2.36 + .02 * q, 5.09 + .07 * q)
        x, y, d = S.seen(t, ST(*(m + (n - m) * v for m, n in zip(hilt, tip))))
        return x, y, d - .06, h, 1.0, -8 + 10 * q
    S.fly('flare', t1, t1 + 14, glint, every=2)
    # ---- I20: the ears of the reeds the lens flies back over, some left and right of the player; gone while it is still flying
    for r, f, h, w in ((-1.35, 2.9, 1.30, 1.0), (.25, 2.2, 1.12, 1.0), (-1.5, 1.2, 1.38, 1.0), (.55, .3, 1.20, 1.0), (-1.45, -.5, 1.36, 1.0), (.75, -1.1, 1.30, 1.0), (-1.75, -1.9, 1.45, 1.0), (1.35, -2.2, 1.40, 1.0)):
        put('reed_near', end - 60, end - 14, stand(ST(r, 0, f), end - 6), h, w=w).sway(3.0, phase=.13 * f, t1=end - 34).to(end - 33, 18, op=26)
    return S
