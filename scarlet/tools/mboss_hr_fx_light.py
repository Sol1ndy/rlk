"""mboss_hr_fx_light.py - 홍련's light cards at their full colour from every side (12-22f; tools/build_mboss_hr_fx.py).

Why: the client's item shader (assets/minecraft/shaders/core/item.vsh, include/light.glsl) multiplies every card by
min(1, 0.4 + 0.6 (max(0, L0 . n) + max(0, L1 . n))), n = the direction of the quad, whatever brightness the display has. The two lamps
hang high (0.2, 1, -0.7 and -0.2, 1, 0.7): a card that lies flat gets 1.0 on its top and 0.4 on its underside, a card that stands
0.50 (facing east or west) to 0.74 (north, south). So a flash, the parry star or a pillar of light came out grey and changed with the
way one looked, and the two planes of a crossed beam had two different colours.

How: the client does not measure n on the finished card. FaceBakery.calculateFacing rounds the baked quad's own direction to the nearest of
the six axes, and only then the pose turns that axis like any normal (by the inverse transpose of the matrix). So bright_layer() bakes the
quad turned by TILT degrees (> 45) about an axis in its own plane: the axis the client picks is then no longer the one the quad
faces but the one it leans to; the item definition's `transformation` turns the finished quad back to where it belongs and
stretches it FLAT times along its own normal, where it has no thickness: the shape stays exactly the same, and n swings into the quad's
own plane, onto the direction p asked for. For a standing card p = up gives 1.0 from every side. One layer shows one side (the other is
culled), so a card that is seen from both has a layer for each: the item definition is a minecraft:composite of them. The underside of a
card that lies flat is lit like its top by a transformation that mirrors it in its own plane: no corner moves, only n turns round."""
import math

TILT = 46.0            # degrees: past 45 the client rounds to the axis the quad leans to
FLAT = 20.0            # the stretch along the quad's own normal
FACES = {'south': (0, 0, 1), 'north': (0, 0, -1), 'up': (0, 1, 0), 'down': (0, -1, 0), 'east': (1, 0, 0), 'west': (-1, 0, 0)}
# a face's texture axes: (the model axis its columns run along, their sense), (the same for its rows, from the top down)
FACE_ST = {'south': ((0, 1), (1, -1)), 'north': ((0, -1), (1, -1)), 'up': ((0, 1), (2, 1)), 'down': ((0, 1), (2, -1)),
           'east': ((2, -1), (1, -1)), 'west': ((2, 1), (1, -1))}
LAMPS = ((0.2, 1.0, -0.7), (-0.2, 1.0, 0.7))        # com.mojang.blaze3d.platform.Lighting DIFFUSE_LIGHT_0 / 1 (normalized below)
_L = [tuple(v / math.sqrt(sum(x * x for x in lamp)) for v in lamp) for lamp in LAMPS]


def shade(n):
    """how bright the client draws a card whose (unit, world) normal it takes for n: 0.4 .. 1"""
    return min(1.0, 0.4 + 0.6 * sum(max(0.0, dot(n, lamp)) for lamp in _L))


def cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def mmul(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(3)) for j in range(3)] for i in range(3)]


def transpose(a):
    return [[a[j][i] for j in range(3)] for i in range(3)]


def apply(m, v):
    return tuple(sum(m[i][j] * v[j] for j in range(3)) for i in range(3))


def turn(axis, deg):
    """the matrix of a turn by deg about the unit axis"""
    x, y, z = axis
    c, s = math.cos(math.radians(deg)), math.sin(math.radians(deg))
    t = 1 - c
    return [[t * x * x + c, t * x * y - s * z, t * x * z + s * y],
            [t * x * y + s * z, t * y * y + c, t * y * z - s * x],
            [t * x * z - s * y, t * y * z + s * x, t * z * z + c]]


def euler_zyx(m):
    """the degrees (x, y, z) with m = Rz Ry Rx: a model element's `rotation` {x, y, z}"""
    y = math.asin(max(-1.0, min(1.0, -m[2][0])))
    if abs(m[2][0]) < 1 - 1e-9:
        x, z = math.atan2(m[2][1], m[2][2]), math.atan2(m[1][0], m[0][0])
    else:
        x, z = 0.0, math.atan2(-m[0][1], m[1][1])
    return tuple(math.degrees(v) for v in (x, y, z))


def quat(m):
    t = m[0][0] + m[1][1] + m[2][2]
    if t > 0:
        s = math.sqrt(t + 1) * 2
        return ((m[2][1] - m[1][2]) / s, (m[0][2] - m[2][0]) / s, (m[1][0] - m[0][1]) / s, s / 4)
    i = max(range(3), key=lambda k: m[k][k])
    j, k = (i + 1) % 3, (i + 2) % 3
    s = math.sqrt(1 + m[i][i] - m[j][j] - m[k][k]) * 2
    q = [0.0] * 4
    q[i], q[j], q[k], q[3] = s / 4, (m[j][i] + m[i][j]) / s, (m[k][i] + m[i][k]) / s, (m[k][j] - m[j][k]) / s
    return tuple(q)


def _r(v, nd=5):
    return round(v, nd) + 0.0


def halves(el, face, axis):
    """An element's quad `face` cut in two along the middle of the model (8 on `axis`), each half with its part of the texture. Crossed quads
    have to be cut where they meet: the client draws translucent quads from far to near by their middles and writes their
    depth, so of two whole crossed quads one always hid half of the other (a dark line down the middle of every beam)."""
    lo, hi = el['from'][axis], el['to'][axis]
    assert lo < 8 < hi, (el, face)
    f = el['faces'][face]
    (sa, ss), (ta, ts) = FACE_ST[face]
    assert axis in (sa, ta), (face, axis)
    u0, v0, u1, v1 = f['uv']
    rot = f.get('rotation', 0)
    out = []
    for a, b in ((lo, 8), (8, hi)):
        on_s = axis == sa
        q0, q1 = ((a - lo) / (hi - lo), (b - lo) / (hi - lo)) if (ss if on_s else ts) > 0 else ((hi - b) / (hi - lo), (hi - a) / (hi - lo))
        U0, V0, U1, V1 = u0, v0, u1, v1
        if rot == 0:                                       # u = u0 + s du, v = v0 + t dv
            if on_s:
                U0, U1 = u0 + q0 * (u1 - u0), u0 + q1 * (u1 - u0)
            else:
                V0, V1 = v0 + q0 * (v1 - v0), v0 + q1 * (v1 - v0)
        elif rot == 90:                                    # u = u0 + t du, v = v1 - s dv
            if on_s:
                V0, V1 = v1 - q1 * (v1 - v0), v1 - q0 * (v1 - v0)
            else:
                U0, U1 = u0 + q0 * (u1 - u0), u0 + q1 * (u1 - u0)
        elif rot == 270:                                   # u = u1 - t du, v = v0 + s dv
            if on_s:
                V0, V1 = v0 + q0 * (v1 - v0), v0 + q1 * (v1 - v0)
            else:
                U0, U1 = u1 - q1 * (u1 - u0), u1 - q0 * (u1 - u0)
        else:
            raise ValueError(rot)
        frm, to = list(el['from']), list(el['to'])
        frm[axis], to[axis] = a, b
        out.append({**el, 'from': [_r(v) for v in frm], 'to': [_r(v) for v in to],
                    'faces': {face: {**f, 'uv': [_r(U0), _r(V0), _r(U1), _r(V1)]}}})
    return out


def bright_layer(els, face, p, k=FLAT):
    """(elements, transformation of the item definition): the quads `face` of els (all in one plane), shown where they are but shaded as
    if they faced p, a unit vector in that plane (k = 1: half way between their own direction and p) or their own direction reversed."""
    n = FACES[face]
    if abs(dot(n, p) + 1) < 1e-9:
        ax = max(range(3), key=lambda i: abs(n[i]))
        assert all(e['from'][ax] == els[0]['from'][ax] == e['to'][ax] for e in els), (face, els)
        return [{'from': e['from'], 'to': e['to'], 'shade': False, 'faces': {face: e['faces'][face]}} for e in els], \
            {'translation': [_r(els[0]['from'][ax] / 8, 6) if i == ax else 0.0 for i in range(3)], 'left_rotation': [0.0, 0.0, 0.0, 1.0],
             'scale': [-1.0 if i == ax else 1.0 for i in range(3)], 'right_rotation': [0.0, 0.0, 0.0, 1.0]}
    assert abs(dot(n, p)) < 1e-9 and abs(dot(p, p) - 1) < 1e-6, (face, p)
    to = max((v for v in FACES.values() if dot(v, n) == 0), key=lambda v: dot(v, p))        # the axis the client will pick
    om = math.degrees(math.atan2(dot(n, cross(p, to)), dot(p, to)))
    E = mmul(turn(cross(n, to), TILT), turn(n, om))        # p onto that axis (in the plane), then the quad leans to it
    R = transpose(E)
    ax = max(range(3), key=lambda i: abs(n[i]))
    at = els[0]['from'][ax]
    assert all(e['from'][ax] == at == e['to'][ax] for e in els), (face, els)
    origin = [8.0, 8.0, 8.0]
    origin[ax] = float(at)
    S = [1.0, 1.0, 1.0]
    S[ax] = float(k)
    c = [v / 16 for v in origin]
    Rc = apply(R, c)
    x, y, z = euler_zyx(E)
    rot = {'origin': origin, 'x': _r(x), 'y': _r(y), 'z': _r(z)}
    return [{'from': e['from'], 'to': e['to'], 'rotation': rot, 'shade': False, 'faces': {face: e['faces'][face]}} for e in els], \
        {'translation': [_r(c[i] - S[i] * Rc[i], 6) for i in range(3)], 'left_rotation': [0.0, 0.0, 0.0, 1.0], 'scale': S,
         'right_rotation': [_r(v, 7) for v in quat(R)]}


def seen(el, face, tf):
    """What the client makes of a layer's quad (the tests): (its corners in blocks as (from-from, to-from ...) bits x y z, the normal it
    is shaded by), both in the card's model frame."""
    r = el.get('rotation', {'origin': (8, 8, 8), 'x': 0, 'y': 0, 'z': 0})
    E = mmul(turn((0, 0, 1), r['z']), mmul(turn((0, 1, 0), r['y']), turn((1, 0, 0), r['x'])))
    o = [v / 16 for v in r['origin']]
    qx, qy, qz, qw = tf['right_rotation']
    R = [[1 - 2 * (qy * qy + qz * qz), 2 * (qx * qy - qz * qw), 2 * (qx * qz + qy * qw)],
         [2 * (qx * qy + qz * qw), 1 - 2 * (qx * qx + qz * qz), 2 * (qy * qz - qx * qw)],
         [2 * (qx * qz - qy * qw), 2 * (qy * qz + qx * qw), 1 - 2 * (qx * qx + qy * qy)]]
    pts = []
    for i in range(8):
        c = [(el['to'] if i >> a & 1 else el['from'])[a] / 16 - o[a] for a in range(3)]
        v = apply(R, [a + b for a, b in zip(apply(E, c), o)])
        pts.append(tuple(v[a] * tf['scale'][a] + tf['translation'][a] for a in range(3)))
    turned = apply(E, FACES[face])
    axis = max(FACES.values(), key=lambda f: dot(f, turned))
    m = [v / s for v, s in zip(apply(R, axis), tf['scale'])]
    ln = math.sqrt(dot(m, m))
    return pts, tuple(v / ln for v in m)
