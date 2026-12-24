"""The turning rings, the three crescents and the hanging moons: where their discs of light lie (glyph cards: tools/mboss_hr_fx_glyph_moon.py,
the presets moon_* of tools/build_mboss_hr_fx.py). A disc lies in the plane its cut really swept: plane() fits it to the blade's own way
(blade.Swing: tools/scarlet_blade_track.json), so a clip that is tilted another way takes its light along."""
import math

from . import blade as B


def _solve3(m, v):
    """m x = v (3 x 3, Cramer)"""
    def det(a):
        return (a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1]) - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0]) + a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0]))
    d = det(m)
    return tuple(det([[v[r] if c == k else m[r][c] for c in range(3)] for r in range(3)]) / d for k in range(3))


def plane(clip, h, back=2.0, on=1.5, up=(0.0, 1.0, 0.0)):
    """The plane that the blade sweeps from h - back to h + on, in her frame ([left, up, forward] from her feet): (middle, normal, first, last,
    radius). middle: the point of the plane that the tip turns about; the normal is on the side of `up`; first / last: the directions from the
    middle to the tip at the two ends; radius: how far the tip is out."""
    sw = B.Swing(clip, h)
    us = [h - back + k * (back + on) / 24 for k in range(25)]
    bl = [sw.blade(u) for u in us]
    # the normal: the way the blade turns, step by step, added up (long steps count for more)
    n = (0.0, 0.0, 0.0)
    for (b0, t0), (b1, t1) in zip(bl, bl[1:]):
        c = B.cross(B.sub(t0, b0), B.sub(t1, b1))
        n = B.add(n, c if B.dot(c, up) >= 0 or up is None else B.mul(c, -1))
    n = B.unit(n)
    # the middle: least squares over the chords of the tip's way (every point of the way is as far from it), held in the plane
    pts = [t for _b, t in bl]
    q = pts[len(pts) // 2]
    m, v = [[0.0] * 3 for _ in range(3)], [0.0] * 3
    for i, p in enumerate(pts):
        d = B.sub(p, q)
        rhs = (B.dot(p, p) - B.dot(q, q)) / 2
        for r in range(3):
            for c in range(3):
                m[r][c] += d[r] * d[c]
            v[r] += d[r] * rhs
    for r in range(3):
        for c in range(3):
            m[r][c] += 4.0 * n[r] * n[c] + (0.02 if r == c else 0.0)
        v[r] += 4.0 * n[r] * B.dot(n, q) + 0.02 * (0.0, 1.15, 0.0)[r]
    mid = _solve3(m, v)
    flat = lambda p: B.unit(B.sub(B.sub(p, mid), B.mul(n, B.dot(B.sub(p, mid), n))))      # noqa: E731
    return mid, n, flat(pts[0]), flat(pts[-1]), max(math.dist(p, mid) for p in pts)


def lay(n, down):
    """(yaw, pitch, roll) of a glyph card that looks along the normal n, the bottom of its picture toward `down`: roll goes into G.card"""
    yaw, pitch = math.degrees(math.atan2(-n[0], n[2])), -math.degrees(math.asin(max(-1.0, min(1.0, n[1]))))
    y, p = -math.radians(yaw), math.radians(pitch)
    x_ax = (math.cos(y), 0.0, -math.sin(y))
    y_ax = (math.sin(y) * math.sin(p), math.cos(p), math.cos(y) * math.sin(p))
    return yaw, pitch, math.degrees(math.atan2(B.dot(down, x_ax), -B.dot(down, y_ax)))


def carry(p, v, k):
    return B.add(p, B.mul(v, k))


class Disc:
    """A disc of light in her frame: middle p, normal n, its strongest place toward `down`, rim radius r (blocks). sd: the side of its picture
    that the blade came over (1 left, -1 right); so_far: where on the rim the blade is on the tick of the hit (deg, 0 = where it stops)"""

    def __init__(self, p, n, down, r, sd=1, so_far=0.0):
        n = B.unit(n)
        down = B.unit(B.sub(down, B.mul(n, B.dot(down, n))))
        self.p, self.n, self.down, self.r, self.sd, self.so_far = p, n, down, r, sd, so_far
        self.right = B.cross(n, down)
        self.yaw, self.pitch, self.roll = lay(n, down)

    def at(self, deg):
        """the direction from the middle to the rim, deg from the strongest place (+ to the right of who looks at it)"""
        return B.add(B.mul(self.down, math.cos(math.radians(deg))), B.mul(self.right, math.sin(math.radians(deg))))

    def bearing(self, v):
        return math.degrees(math.atan2(B.dot(v, self.right), B.dot(v, self.down)))


R_IN = 0.80                                  # the rim of a disc in its picture (mboss_hr_fx_glyph_moon.R_IN)
AHEAD = (0.0, 0.0, 1.0)                      # toward the player
FLOOR = 0.70                                 # no disc comes lower than this: the pool of light on the reeds (glow.LIGHT_H) would cut it off with a straight edge
STUBS = 0.36                                 # ... nor a ring than this: its turns mow the reeds, their pool lies on the stubs (glow.LOW)
# ring c (1-5): its rim (b), how strong it is, how far its strongest place is turned from her front toward where the blade runs on (deg)
RINGS = {1: (2.95, 0.96, 24), 2: (3.05, 0.96, 24), 3: (3.35, 1.0, 14), 4: (2.90, 0.96, 24), 5: (3.45, 1.0, 14)}
WIDEN = 1.24                                 # how much wider its lines get before they are gone


def ring(c):
    from . import api
    r, _a, turn = RINGS[c]
    mid, n, _first, _last, _r = plane('rings', api.ev('rings', f'r{c}'))
    # laid a little flatter where its near edge would run into the ground
    top = max(0.0, mid[1] - STUBS) / (r * 1.06)
    flat = math.hypot(n[0], n[2])
    if flat > top:
        n = (n[0] * top / flat, math.sqrt(1 - top * top), n[2] * top / flat)
    d = Disc(mid, n, AHEAD, r)
    sd = 1 if c % 2 else -1                  # (an odd turn runs to her left = the player's right)
    return Disc(mid, n, d.at(sd * turn), r)


def about(v, axis, deg):
    """v (at right angles to the axis) turned about it"""
    a = math.radians(deg)
    return B.add(B.mul(v, math.cos(a)), B.mul(B.cross(axis, v), math.sin(a)))


def over_floor(p, n, r, y):
    """the middle p of a disc raised until its lowest point lies y over the height 0"""
    return (p[0], max(p[1], y + r * math.sqrt(max(0.0, 1 - n[1] * n[1]))), p[2])


CRESCENTS = (3.7, 4.1, 3.9)                  # tri: the radius of each (the second is the widest)
LEAN = 20                                    # ... turned so far (deg) about the line to where the blade stops, open to the player
STOP = 0.60                                  # ... its strong end lies so far (b) beyond the tip there: on the rim of the blade's light


def crescent(c):
    """tri's crescent c (1-3): it stands on the point where the blade stops, in the plane of the cut, and is twice as large as the blade's own round"""
    from . import api
    h, r = api.ev('tri', f'h{c}'), CRESCENTS[c - 1]
    mid, n, _first, last, r0 = plane('tri', h)
    n = max((about(n, last, a) for a in (LEAN, -LEAN)), key=lambda v: v[2])
    d = Disc(over_floor(carry(mid, last, r0 + STOP - r), n, 1.06 * r, FLOOR), n, last, r)
    f = d.bearing(B.sub(B.Swing('tri', h).blade(h)[1], mid))
    return Disc(d.p, n, last, r, 1 if f < 0 else -1, f)


MOONS = (5.0, 5.0, 5.2)                      # nb: the radius of each
OPEN = 34                                    # ... turned so far (deg) out of the player's view about their long line (0 = a full circle to the eye)
END = 2.6                                    # ... where they end on the ground: so far (b) from under her along the strip


def falling(c):
    """nb's moon c (1-3): thrown down from the sky, its lower end on the ground at the near end of the strip that is struck"""
    from . import api
    h, yaw = api.LEAP_H['nb'], math.radians(api.NB_YAW[c - 1])
    s = (-math.sin(yaw), 0.0, math.cos(yaw))              # along the strip, away from her
    side = (-1, 1, -0.35)[c - 1]                          # the side of the sky it comes from (- her right = the player's left)
    sd, r = 1 if side < 0 else -1, MOONS[c - 1]
    d = B.unit((-side * 0.70, -0.72, 0.10))
    n = B.unit(B.sub((0.0, 0.15, 1.0), B.mul(d, B.dot((0.0, 0.15, 1.0), d))))
    # (the side of its rim that it comes over is the one nearer to the player)
    n = max((about(n, d, a) for a in (OPEN, -OPEN)), key=lambda v: sd * B.cross(d, v)[2])
    p = over_floor(carry((s[0] * END, -h, s[2] * END), d, -r), n, r, FLOOR - h)
    return Disc(p, n, d, r, sd, -sd * 88)
