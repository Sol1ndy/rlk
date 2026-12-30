"""The cards of the story's effects and the clock they live by.

A card is one display: a glyph of the font rlk:op on a text display (glyph()), or a model rlk:op/fx/<name> on an item display (item()). It brings its whole life with it, in its
own `data`: w = the ticks until its next step, n = that step (what changes on the display, and again w and n). The score `st` of a card counts w down, so a tick costs the clock
four commands however many cards there are, and a step two more (e/world, e/next).

keys: (age, state): p the picture (glyph; None: dark) or the model (item), s its size in blocks (a number, (width, height), for a model (x, y, z)), a its opacity 0 .. 1 (glyph only), at its
place in the card's own axes, q its turn (a quaternion x, y, z, w; the shape's own, before the size), c its colour. What a key leaves out stays as it was. Between two keys the size, the
place, the turn and the opacity go over evenly; picture and colour change at the key. The first motion begins one tick after the card is there (the client has to know where it stood).
life: the age at which the card goes.

The frame of an effect = the place and the direction it is called with: x to the left, y up, z ahead (what ^ ^ ^ counts in; a display's own axes too). A fixed card stands at the
effect's place, turned like it, `at` takes it elsewhere. bb = 'center' | 'vertical': turned to the camera; pos = its place in the effect's frame, `at` counts in the picture then
(x to the right, y up, z towards the camera). flat: it lies on the ground, its top edge ahead. floor = h: it lies h above the ground of the place whatever the height of the effect
(pos as with bb; it is not turned with the effect).
"""
import math

NS = 'rlk:story/fx/'
TAG, CARD, NEW = 'rlk_st_fx', 'rlk_st_c', 'rlk_st_n'          # everything of an effect; what the clock moves; a card that has to be turned like the effect
FONT = 'rlk:op'
FLOOR = 201                                                   # the height of the ground in both places of the story
PPB = 40                                                      # font units a block at scale 1
UP = 128                                                      # font units a picture is high (its width goes with its cell)
IDQ = (0.0, 0.0, 0.0, 1.0)
CELLS = {}                                                    # picture -> (width, height) in texels, filled by paint.py
CP = {}                                                       # picture -> its character


def num(v, n=4):
    s = f'{v:.{n}f}'.rstrip('0').rstrip('.')
    return '0' if s in ('-0', '') else s


def fl(v):
    return '[' + ','.join(num(x) + 'f' for x in v) + ']'


def qmul(a, b):
    ax, ay, az, aw = a
    bx, by, bz, bw = b
    return (aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx, aw * bz + ax * by - ay * bx + az * bw, aw * bw - ax * bx - ay * by - az * bz)


def qrot(q, v):
    x, y, z, w = q
    tx, ty, tz = 2 * (y * v[2] - z * v[1]), 2 * (z * v[0] - x * v[2]), 2 * (x * v[1] - y * v[0])
    return (v[0] + w * tx + y * tz - z * ty, v[1] + w * ty + z * tx - x * tz, v[2] + w * tz + x * ty - y * tx)


def turn(axis, deg):
    """a turn about an axis, right-handed"""
    v = {'x': (1, 0, 0), 'y': (0, 1, 0), 'z': (0, 0, 1)}.get(axis, axis)
    n = math.sqrt(sum(c * c for c in v))
    s = math.sin(math.radians(deg) / 2) / n
    return (v[0] * s, v[1] * s, v[2] * s, math.cos(math.radians(deg) / 2))


FLAT = turn('x', -90)                                         # a picture laid on the ground: its top edge ahead ... seen from above
FLAT = qmul(turn('y', 180), FLAT)


def opacity(a):
    """a text_opacity byte. Under 0.1 the shader draws nothing, under 4 / 255 the client takes it for opaque, 255 makes the card bite into what is behind it"""
    v = max(26, min(254, round(255 * a)))
    return f'{v - 256 if v > 127 else v}b'


class Card:
    def __init__(self, kind, keys, life, pos=(0, 0, 0), bb=None, flat=False, roll=0, floor=None, tags=(), view=2.0, light=15, tpd=0):
        self.kind, self.life, self.pos, self.bb, self.floor, self.tags, self.view, self.light, self.tpd = kind, life, pos, bb, floor, tuple(tags), view, light, tpd
        flat = flat or floor is not None
        assert not (flat and bb)
        st = dict(p=None, s=1.0, a=0.98, at=(0.0, 0.0, 0.0), q=IDQ, c='#FFFFFF')
        base = qmul(FLAT, turn('z', roll)) if flat else turn('z', roll) if roll else IDQ
        self.states = []
        for t, k in keys:
            assert set(k) <= set(st), k
            st = {**st, **k}
            self.states.append((t, dict(st, q=qmul(base, st['q']) if base != IDQ else st['q'])))
        ts = [t for t, _ in self.states]
        assert ts[0] == 0 and ts == sorted(set(ts)) and ts[-1] <= life, (kind, ts, life)
        if kind == 'glyph':
            for _t, s in self.states:
                assert s['p'] is None or s['p'] in CP, s['p']
            # a dark key is sized for the picture that comes next: the client gets a size only when a key changes it, so the picture would appear with that of a square
            names = [s['p'] for _t, s in self.states]
            for i, (_t, s) in enumerate(self.states):
                s['of'] = s['p'] or next((n for n in names[i:] if n), None) or next((n for n in reversed(names[:i]) if n), None)

    def at(self, t):
        """the state at age t (None: nothing to see), as the client has it: one tick behind the keys. For pictures without the game"""
        t -= 1
        if t < 0 or t >= self.life:
            return None
        S = self.states
        for (t0, a), (t1, b) in zip(S, S[1:]):
            if t < t1:
                u = (t - t0) / (t1 - t0)
                return {'p': a['p'], 'c': a['c'], 's': _mix(size3(a['s']), size3(b['s']), u), 'a': a['a'] + (b['a'] - a['a']) * u, 'at': _mix(a['at'], b['at'], u), 'q': nlerp(a['q'], b['q'], u)}
        s = S[-1][1]
        return {**s, 's': size3(s['s'])}

    # ---- commands
    def _tf(self, s):
        x, y, z = size3(s['s'])
        at = s['at']
        if self.kind == 'item':
            return at, s['q'], (x, y, z)
        w, h = CELLS[s['of']] if s['of'] else (1, 1)
        u = UP / PPB                                          # blocks a picture is high at scale 1
        sx, sy = x / (u * w / h), y / u
        off = qrot(s['q'], (-0.5 / PPB * sx, 0, 0))          # the client centres the advance, one unit wider than the picture
        return tuple(a + b for a, b in zip(at, off)), s['q'], (sx, sy, 1.0)

    def _look(self, s):
        if self.kind == 'item':
            return f'item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"rlk:op/fx/{s["p"]}"}}}}'
        return f'text:{{text:"{CP[s["p"]]}",font:"{FONT}",color:"{s["c"]}"}}' if s['p'] else 'text:{text:""}'

    def steps(self):
        """[(age, nbt of the change)], the last one empty: the end"""
        S = _split(self.states) if self.kind == 'glyph' else [(t, s, False) for t, s in self.states]
        ev = []
        for i, (t, s, _j) in enumerate(S):
            d = []
            if i and self._look(s) != self._look(S[i - 1][1]):
                d.append(self._look(s))
            if i + 1 < len(S):
                t1, s1, jump = S[i + 1]
                if any(s1[k] != s[k] for k in ('s', 'at', 'q', 'a')):
                    at, q, sc = self._tf({**s1, 'of': s.get('of')})
                    d += [f'start_interpolation:0,interpolation_duration:{0 if jump else t1 - t}', f'transformation:{{translation:{fl(at)},left_rotation:{fl(q)},scale:{fl(sc)}}}']
                    if self.kind == 'glyph' and s1['a'] != s['a']:
                        d.append(f'text_opacity:{opacity(s1["a"])}')
            if d:
                ev.append((t + 1, ','.join(d)))
        return ev + [(self.life + 1, '')]

    def life_nbt(self):
        """what stands in `data`: the wait until the first step and, one inside the other, all the steps"""
        ev = self.steps()
        data = ''
        for i in reversed(range(len(ev))):                    # inside out: the last step first
            t, d = ev[i]
            wait = ev[i + 1][0] - t if i + 1 < len(ev) else 0
            data = f'{d + "," if d else ""}data:{{w:{wait}{",n:{" + data + "}" if data else ""}}}'
        return f'{{w:{ev[0][0]},n:{{{data}}}}}'

    def summon(self):
        s = self.states[0][1]
        at, q, sc = self._tf(s)
        new = () if self.free else (NEW,)
        tags = ','.join(f'"{x}"' for x in (TAG, CARD, 'rlk_room', *new, *self.tags))
        what = 'item_display' if self.kind == 'item' else 'text_display'
        look = self._look(s) + (',item_display:"none"' if self.kind == 'item' else f',background:0,line_width:1000,text_opacity:{opacity(s["a"])}')
        line = (f'summon minecraft:{what} ~ ~ ~ {{Tags:[{tags}],billboard:"{self.bb or "fixed"}",{look},brightness:{{sky:{self.light},block:{self.light}}},view_range:{num(self.view)}f,teleport_duration:{self.tpd},'
                f'interpolation_duration:0,transformation:{{translation:{fl(at)},left_rotation:{fl(q)},scale:{fl(sc)},right_rotation:[0f,0f,0f,1f]}},data:{self.life_nbt()}}}')
        go = [f'positioned {" ".join("^" + (num(v) if v else "") for v in self.pos)}'] if self.free and any(self.pos) else []
        go += [f'positioned ~ {num(FLOOR + self.floor)} ~'] if self.floor is not None else []
        return f'execute {" ".join(go)} run {line}' if go else line

    @property
    def free(self):
        """it stands where it is summoned (the others are turned and placed like the effect, all of them by one tp)"""
        return bool(self.bb) or self.floor is not None


def size3(s):
    if isinstance(s, (int, float)):
        return (float(s),) * 3
    return tuple(float(v) for v in s) if len(s) == 3 else (float(s[0]), float(s[1]), 1.0)


def _mix(a, b, u):
    return tuple(x + (y - x) * u for x, y in zip(a, b))


def nlerp(a, b, u):
    if sum(x * y for x, y in zip(a, b)) < 0:
        b = tuple(-x for x in b)
    q = _mix(a, b, u)
    n = math.sqrt(sum(x * x for x in q))
    return tuple(x / n for x in q)


def _split(states):
    """The keys (age, state, jump) of a glyph card whose opacity goes evenly over the middle. The byte is signed: on the way from 128 to 127 the client passes 0, so the card would
    flare up and go out for a moment. Here that one tick is a jump (this state is there at once)."""
    hi = lambda s: round(255 * s['a']) > 127
    out = [(*states[0], False)]
    for (t0, s0), (t1, s1) in zip(states, states[1:]):
        n = t1 - t0
        if hi(s0) == hi(s1):
            out.append((t1, s1, False))
            continue
        go = lambda j: {**s0, 's': _mix(size3(s0['s']), size3(s1['s']), j / n), 'at': _mix(s0['at'], s1['at'], j / n), 'q': nlerp(s0['q'], s1['q'], j / n), 'a': s0['a'] + (s1['a'] - s0['a']) * j / n}
        k = max(j for j in range(n) if hi(go(j)) == hi(s0))
        out += [(t0 + j, go(j), j == k + 1) for j in (k, k + 1) if 0 < j < n]
        out.append((t1, s1, k + 1 == n))
    return out


def glyph(keys, life, **kw):
    return Card('glyph', keys, life, **kw)


def item(keys, life, **kw):
    return Card('item', keys, life, **kw)


CLOCK = f'schedule function {NS}e/world 1t replace'


def born(*cards):
    """the lines that make these cards here: summoned, those that do not look at the camera turned like the effect, the clock running"""
    out = [c.summon() for c in cards]
    if any(not c.free for c in cards):
        out += [f'tp @e[tag={NEW}] ~ ~ ~ ~ ~', f'tag @e[tag={NEW}] remove {NEW}']
    return out + [CLOCK]


def engine():
    c = f'@e[tag={CARD}'
    return {
        'tick': ['# every tick of a scene (story/tick). The effects need nothing from it: they run on a clock of their own (e/world), in a scene and in play alike'],
        'clear': ['# everything of the effects is gone at once; also when nothing is there. The second line: the lances of scene f, which are the pictures of the fight (boss/raiden/fx/p2/spear)', f'kill @e[tag={TAG}]',
                  'kill @e[type=minecraft:item_display,tag=rlk_rd_lc]', f'schedule clear {NS}e/world', f'schedule clear {NS}e/halves'],
        'e/world': ['# the clock of the cards: at the end of every tick while one of them is there. 0 after its step = the end of a card', f'scoreboard players remove {c}] st 1',
                    f'execute as {c},scores={{st=..0}}] run function {NS}e/next', f'kill {c},scores={{st=..0}}]', f'execute if entity {c},limit=1] run {CLOCK}'],
        'e/next': ['# @s = a card whose wait is over (a new one has no score yet, so it comes here at the end of its first tick, with -1): its next step, then the wait until the one after',
                   'execute unless score @s st matches -1 run data modify entity @s {} merge from entity @s data.n', 'execute store result score @s st run data get entity @s data.w'],
    }
