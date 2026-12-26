"""Burst skills 1 to 3 (퍼니싱 엣지 · 라이징 브레이크 · 오버 드라이브): the red effects.

Imported by tools/build_skill_fx.py (the font, the cards, the functions), tools/skill_fx_paint.py's helpers paint the pictures. What a module gives:
  GLYPHS        name -> (width, height in texels, height in blocks at size 1); the names begin with 'r_'
  design(G)     G = the generator's module: G.fx(name, notes, cards, particles, sounds, before, after) for every function of the table in
                tools/dev/plan/split/skills.md 10.4, with G.Card, G.T, G.swing, G.upright, G.floor, G.thrust, G.on_blade, G.spark, G.pillar, G.facing ...
  painters(P)   P = tools/skill_fx_paint.py (needs numpy): name -> painter(canvas); canvas.ramp may be set to another colour ramp first
  AURA          the crackles beside the body while the super armour of a burst skill holds (fx/sa)
  SHOWS         what tools/dev/skfx_sheet.py shows: name -> ([(tick, function, who)], number of ticks[, the body's way: [(tick, up, forward)]])
"""
import math

_Q, _L, _H, _V = (256, 256), (256, 64), (256, 128), (96, 256)
GLYPHS = {
    # the ring: quarter tiles (corner = the middle of the swing) and the upright pieces that stand on its line; full discs that turn
    'r_arc_hot': (*_Q, 5.0), 'r_arc_wide': (*_Q, 5.0), 'r_arc_thin': (*_Q, 5.0), 'r_cres_0': (*_Q, 5.0), 'r_cres_1': (*_Q, 5.0),
    'r_zap_0': (*_Q, 5.0), 'r_zap_1': (*_Q, 5.0), 'r_zap_2': (*_Q, 5.0),
    'r_wall_0': (144, 96, 1.8), 'r_wall_1': (144, 96, 1.8), 'r_wall_2': (144, 96, 1.8), 'r_wall_3': (144, 96, 1.8),
    'r_sweep': (*_Q, 5.0), 'r_whirl_0': (*_Q, 5.0), 'r_whirl_1': (*_Q, 5.0), 'r_ring_0': (*_Q, 5.0), 'r_ring_1': (*_Q, 5.0),
    'r_disc_0': (*_Q, 5.0), 'r_disc_1': (*_Q, 5.0), 'r_disc_2': (*_Q, 5.0), 'r_pale_0': (*_Q, 5.0), 'r_pale_1': (*_Q, 5.0),
    # on the floor
    'r_floor': (*_Q, 6.0), 'r_glow': (*_Q, 6.0), 'r_fan': (*_Q, 6.0), 'r_shock': (*_Q, 4.0),
    'r_crack_0': (*_Q, 10.0), 'r_crack_1': (*_Q, 10.0), 'r_crack_2': (*_Q, 10.0), 'r_crack_3': (*_Q, 10.0),
    'r_net_0': (*_Q, 4.0), 'r_net_1': (*_Q, 4.0),
    # flashes, fire, sparks
    'r_flare': (*_H, 1.2), 'r_star_0': (*_Q, 2.0), 'r_star_1': (*_Q, 2.0),
    'r_blast_0': (*_Q, 5.0), 'r_blast_1': (*_Q, 5.0), 'r_blast_2': (*_Q, 5.0),
    'r_crown_0': (*_H, 2.4), 'r_crown_1': (*_H, 2.4), 'r_flame_0': (*_H, 1.6), 'r_flame_1': (*_H, 1.6),
    'r_bolt_0': (*_V, 3.6), 'r_bolt_1': (*_V, 3.6),
    'r_ember_0': (*_Q, 4.0), 'r_ember_1': (*_Q, 4.0), 'r_chip_0': (*_Q, 4.0), 'r_chip_1': (*_Q, 4.0),
    'r_smoke_0': (*_H, 2.0), 'r_smoke_1': (*_H, 2.0), 'r_smoke_2': (*_H, 2.0),
    # along the blade and the body
    'r_blade_0': (*_L, 0.5), 'r_blade_1': (*_L, 0.5), 'r_beam_0': (*_V, 3.6), 'r_beam_1': (*_V, 3.6),
    'r_draw_0': (*_Q, 4.0), 'r_draw_1': (*_Q, 4.0), 'r_rise_0': (*_V, 3.6), 'r_rise_1': (*_V, 3.6),
    'r_slash_0': (*_L, 1.2), 'r_slash_1': (*_L, 1.2), 'r_scr_0': (128, 128, 2.0), 'r_scr_1': (128, 128, 2.0),
    'r_aura_0': (128, 256, 2.7), 'r_aura_1': (128, 256, 2.7), 'r_heat_0': (64, 128, 0.8), 'r_heat_1': (64, 128, 0.8), 'r_heat_2': (64, 128, 0.8),
    'r_glint_0': (64, 96, 0.6), 'r_glint_1': (64, 96, 0.6),
}
# (tick of the skill - 1, function, who); the ticks are those of tools/dev/plan/split/skills.md 10.4
_SA = [(0, 'sa_on', 'p'), *((t, 'sa', 'p') for t in range(4, 200, 4))]


def _armour(last):
    """the super armour's looks up to the tick at which it ends"""
    return [c for c in _SA if c[0] < last] + [(last, 'sa_off', 'p')]


def _leap(ahead):
    """the way of the body in 라이징 브레이크 as player/sk/b2/air moves it (the ticks here are those of the skill - 1): 5 blocks up and 40 % of the way
    `ahead` in 3 to 11, still until 25, down again and the rest of the way in 26 to 33"""
    up, on, way = 0.0, 0.0, [(2, 0.0, 0.0)]
    for first, share, speeds in ((3, 0.4, (0.95, 0.95, 0.85, 0.70, 0.55, 0.40, 0.30, 0.20, 0.10)), (26, 0.6, (-0.10, -0.25, -0.45, -0.65, -0.80, -0.90, -0.95, -1.00))):
        way.append((first - 1, up, on))
        for t, v in enumerate(speeds, first):
            up, on = max(0.0, up + v), on + share * ahead / len(speeds)
            way.append((t, up, on))
    return way[1:]


SHOWS = {
    'b1': ([(0, 'b1_w', 'p'), (9, 'b1_s', 'p'), (12, 'b1_h', 'p'), (12, 'hit', 'e'), (34, 'b1_l', 'p'), *_armour(35)], 44),
    # the camera stays on the ground: the take-off, then the impact (at tick 20 instead of 33)
    'b2_low': ([(0, 'b2_w', 'p'), (2, 'b2_j', 'p'), (20, 'b2_h', 'p'), (20, 'hit', 'e')], 42),
    # the whole skill with the camera at the body, five blocks ahead
    'b2_air': ([(0, 'b2_w', 'p'), (2, 'b2_j', 'p'), (12, 'b2_c', 'p'), (25, 'b2_f', 'p'), (33, 'b2_h', 'p'), (33, 'hit', 'e'), *_armour(47)], 54,
               _leap(5.0)),
    'b3': ([(0, 'b3_w', 'p'), (3, 'b3_h', 'p'), (3, 'hit', 'e'), (12, 'b3_l', 'p'), (15, 'b3_g', 'p'), *_armour(20)], 32),
    'od': ([(0, 'od', 'p'), (10, 'od', 'p'), (20, 'od', 'p'), (30, 'od', 'p'), (38, 'od_off', 'p')], 50),
}
# the crackles of the super armour, three looks taken in turn: (left, up, forward, picture, height, the age at which it flashes)
AURA = [((0.55, 0.50, -0.05, 'r_glint_0', 0.55, 0), (-0.52, 1.00, -0.15, 'r_glint_1', 0.50, 0), (0.50, 1.20, -0.10, 'r_glint_1', 0.45, 2)),
        ((-0.56, 0.60, 0.05, 'r_glint_1', 0.55, 0), (0.50, 1.25, -0.15, 'r_glint_0', 0.45, 0), (-0.50, 1.20, -0.10, 'r_glint_1', 0.45, 2)),
        ((0.54, 0.85, 0.10, 'r_glint_1', 0.50, 0), (-0.56, 0.15, -0.05, 'r_glint_0', 0.50, 0), (-0.52, 0.80, 0.00, 'r_glint_1', 0.55, 2))]

# colour ramps: 0 = the faintest edge, 1 = white. White-hot with a red-orange skin (the boss's own cuts are thin and crimson)
HOT = ((0.0, (0xA8, 0x0C, 0x0C)), (0.18, (0xE6, 0x30, 0x14)), (0.42, (0xFF, 0x66, 0x2A)), (0.66, (0xFF, 0xA0, 0x6C)), (0.85, (0xFF, 0xDE, 0xC8)), (1.0, (0xFF, 0xFF, 0xFF)))
RED = ((0.0, (0x9C, 0x08, 0x10)), (0.22, (0xE8, 0x24, 0x20)), (0.48, (0xFF, 0x60, 0x50)), (0.76, (0xFF, 0xB6, 0xA6)), (1.0, (0xFF, 0xFF, 0xFF)))
# white steel with a warm breath: the disc of 오버 드라이브
PALE = ((0.0, (0xB8, 0x84, 0x84)), (0.35, (0xDC, 0xC4, 0xC2)), (0.7, (0xF6, 0xEC, 0xEA)), (1.0, (0xFF, 0xFF, 0xFF)))
SMOKE = ((0.0, (0x58, 0x36, 0x38)), (0.5, (0x98, 0x70, 0x6E)), (1.0, (0xDE, 0xBC, 0xB4)))
R = 0.90                            # the line of the quarter arcs, as a share of the tile
RD = 0.86                           # the line of the full discs, as a share of half the picture
LINE = 40 / 96                      # the white line of the upright pieces, as a share of the picture's height from its top
FOOT = 1.1 / 3.75                   # the floor under the middle of the shock wave's flash, as a share of half the picture


def painters(P):
    import numpy as np
    value, sstep, Rng, jag = P.value, P.sstep, P.Rng, P.jag
    TAU = 2 * math.pi

    # ---------------------------------------------------------------------------------------------- light
    # Nothing has an outline: every line is white inside and falls off through peach and orange to a red that thins out
    FALL = ((0.0, 0.14, 0.34, 0.62, 1.0), (1.0, 0.86, 0.58, 0.32, 0.08))    # distance from the line's surface (share of the skin) -> place in the ramp

    def lit(cv, sd, skin, k=1.0, hottest=1.0, power=1.35):
        """light round a line: sd = distance to its surface in texels (negative inside), skin = how far the glow reaches, k = a mask"""
        x = np.clip((sd + 0.5) / (skin + 0.5), 0, 1)
        cv.over((1 - x) ** power * k, np.interp(x, *FALL) * hottest)

    def field(cv, lines, reach):
        """(distance to the surface of the nearest line, that line's half width there). lines = [(points, half widths)]"""
        sd, wd = np.full((cv.h, cv.w), 1e3), np.zeros((cv.h, cv.w))
        for pts, half in lines:
            m = max(half) + reach
            for i in range(len(pts) - 1):
                (x0, y0), (x1, y1) = pts[i], pts[i + 1]
                xa, xb = int(max(0, math.floor(min(x0, x1) - m))), int(min(cv.w, math.ceil(max(x0, x1) + m)))
                ya, yb = int(max(0, math.floor(min(y0, y1) - m))), int(min(cv.h, math.ceil(max(y0, y1) + m)))
                if xa >= xb or ya >= yb:
                    continue
                x, y = cv.x[ya:yb, xa:xb], cv.y[ya:yb, xa:xb]
                dx, dy = x1 - x0, y1 - y0
                ll = dx * dx + dy * dy
                t = np.clip(((x - x0) * dx + (y - y0) * dy) / ll, 0, 1) if ll > 0 else np.zeros_like(x)
                hw = half[i] + (half[i + 1] - half[i]) * t
                d = np.hypot(x - x0 - dx * t, y - y0 - dy * t) - hw
                v, q = sd[ya:yb, xa:xb], wd[ya:yb, xa:xb]
                near = d < v
                v[near], q[near] = d[near], hw[near]
        return sd, wd

    def hot(cv, lines, skin=4.0, glow=6.0, glow_a=0.40, k=1.0, hottest=1.0, power=1.35):
        """lines of light: a wide grainy red halo, the glow, the white inside. Their thin ends glow less"""
        if not lines:
            return
        sd, hw = field(cv, lines, skin + glow * 2.2 + 1.5)
        full = np.minimum(1.0, hw / 1.3)
        if glow:
            g = np.exp(-(np.maximum(sd, 0) / glow) ** 2) * full * k
            cv.grain(g, glow_a, 0.03 + 0.14 * g)
        lit(cv, sd, skin * (0.35 + 0.65 * full), k * np.minimum(1.0, hw * 1.7 + 0.12), hottest, power)

    def tree(pts, w0, w1, rnd, branches=3, reach=40, sub=0.6, tips=0.08, spread=(0.45, 1.05), again=0.0):
        """a strand of lightning with its side branches, as lines for hot(); both ends run out into points"""
        n = len(pts)
        half = [max(0.2, (w0 + (w1 - w0) * i / (n - 1)) * (min(1.0, 0.06 + min(i / 0.7, n - 1 - i) / (tips * (n - 1))) if tips else 1)) for i in range(n)]
        out = [(pts, half)]
        for _ in range(branches):
            i = int(rnd(0.10, 0.86) * (n - 1))
            j = min(n - 1, i + 2)
            a = math.atan2(pts[j][1] - pts[i][1], pts[j][0] - pts[i][0]) + rnd(*spread) * (1 if rnd() < 0.5 else -1)
            ln = reach * rnd(0.45, 1.0)
            q = jag(pts[i], (pts[i][0] + math.cos(a) * ln, pts[i][1] + math.sin(a) * ln), 0.2, rnd, 4)
            out.append((q, [max(0.18, half[i] * sub * (1 - k / (len(q) - 1))) for k in range(len(q))]))
            if again and rnd() < again:
                k = len(q) // 2
                a += rnd(0.5, 1.0) * (1 if rnd() < 0.5 else -1)
                b = jag(q[k], (q[k][0] + math.cos(a) * ln * 0.5, q[k][1] + math.sin(a) * ln * 0.5), 0.2, rnd, 3)
                out.append((b, [max(0.16, half[i] * sub * 0.55 * (1 - m / (len(b) - 1))) for m in range(len(b))]))
        return out

    # ---------------------------------------------------------------------------------------------- the ring: quarter tiles
    # like the arcs of skill_fx_paint.py: the lower left corner = the middle of the swing, +x = angle 0, the swing runs from 0 to 90 degrees.
    # Everything that lies along the swing is drawn three times, a quarter apart: what leaves a tile goes on in the next one
    def spot(cv, r, p):
        a = p * math.pi / 2
        return r * math.cos(a) * cv.w, cv.h - r * math.sin(a) * cv.h

    def along(cv, r0, p0, r1, p1, half, n=10):
        """a streak that follows the swing from (r0, p0) to (r1, p1), its head at the second end"""
        pts = [spot(cv, r0 + (r1 - r0) * i / n, p0 + (p1 - p0) * i / n) for i in range(n + 1)]
        return pts, [max(0.15, half * min(1.0, (i / n) ** 0.7 * 1.1, (n - i) / n * 4)) for i in range(n + 1)]

    STREAKS, TEETH = 911, 733       # one seed for all arcs: they fit each other at every joint

    def streaks(cv, count, depth, long, wide, seed=STREAKS, near=1.7):
        rnd = Rng(seed)
        out = []
        for _ in range(count):
            r, p, ln, w, o = R - 0.012 - depth * rnd() ** near, rnd(), rnd(0.35, 1.0) * long, rnd(0.35, 1.0) * wide, rnd(-0.004, 0.005)
            out += [along(cv, r, p + k - ln, r + o, p + k, w) for k in (-1, 0, 1)]
        return out

    def teeth(cv, count, high, long, wide, seed=TEETH):
        """the ragged outer edge: short white-hot flames that leave the line and lean back against the swing"""
        rnd = Rng(seed)
        out = []
        for i in range(count):
            p, h, ln, w = (i + rnd(0.0, 1.0)) / count, high * rnd(0.25, 1.0) ** 1.5, long * rnd(0.45, 1.0), wide * rnd(0.5, 1.0)
            for k in (-1, 0, 1):
                a, m, b = spot(cv, R + 0.002, p + k), spot(cv, R + 0.002 + h * 0.4, p + k - ln * 0.5), spot(cv, R + 0.002 + h, p + k - ln)
                out.append(([a, m, b], [w, w * 0.7, 0.2]))
        return out

    def band(cv, core, out, inner, depth, film, count, long, high):
        """a quarter of the ring: a white-hot band with a ragged outer edge. Inwards it cools smoothly through orange to red (`inner` texels), then a
        thin film that the blade has dragged along (`depth`, a share of the tile)"""
        r, p = P.polar(cv)
        d = (r - R) * cv.w
        hr = value(P.HAIR, p * 3, r * 60, 3) * 0.55 + value(P.HAIR + 1, p * 7, r * 27, 7) * 0.45
        u = np.clip((R - r) / depth, 0, 1)
        x = np.where(d <= 0, (1 - u) ** 1.1, 0) * (0.45 + 1.0 * hr)
        cv.grain(np.clip(x * 1.3, 0, 1), film, np.clip(0.06 + 0.42 * x, 0, 0.5))
        hot(cv, streaks(cv, count, depth * 0.62, long, 1.5), 3.4, 0, k=0.75, hottest=0.72)
        n = value(P.HAIR + 5, p * 12, r * 0 + 3.5, 12) * 0.6 + value(P.HAIR + 6, p * 31, r * 0 + 5.5, 31) * 0.4
        hw = core * (0.55 + 0.9 * n)
        cv.grain(np.exp(-(np.maximum(d, 0) / 16.0) ** 2) * (d > 0), 0.46, 0.05)
        hot(cv, teeth(cv, 38, high, 0.075, 2.0), 3.8, 0)
        lit(cv, np.abs(d) - hw, np.where(d < 0, inner * (0.8 + 0.5 * hr), out), hottest=1.0, power=1.15)

    def thin(cv):
        """what is left of it: red threads with white dashes that still run round"""
        r, p = P.polar(cv)
        for r0, w in ((R, 1.0), (R - 0.075, 0.7), (R - 0.20, 0.5)):
            d = np.abs(r - r0) * cv.w
            n = value(P.HAIR + 8, p * 7, r * 0 + r0 * 40, 7)
            cv.grain(np.exp(-(d / 7.0) ** 2) * 0.9, 0.36, 0.04)
            lit(cv, d - w * (0.3 + 1.2 * n), 4.0, sstep(0.14, 0.40, n), 0.72)
        rnd = Rng(STREAKS + 3)
        dash = []
        for i in range(30):
            r0, q, ln, w = (R, R, R - 0.075, R - 0.20)[i % 4] + rnd(-0.012, 0.012), rnd(), rnd(0.018, 0.075), rnd(0.8, 1.7)
            dash += [along(cv, r0, q + k - ln, r0, q + k, w, 4) for k in (-1, 0, 1)]
        hot(cv, dash, 3.0, 0)

    def rim_path(cv, rnd, r0, sway, knots, r_end):
        """a jagged strand that follows the rim over one quarter; both ends stand at r_end: the strands of neighbouring tiles meet"""
        ks = []
        for i in range(knots + 1):
            q = i / knots + (0 if i in (0, knots) else rnd(-0.3, 0.3) / knots)
            ks.append((r_end if i in (0, knots) else r0 + rnd(-1, 1) * sway, q))
        pts = [ks[0]]
        for a, b in zip(ks, ks[1:]):
            seg, amp = [a, b], 0.34 * abs(b[1] - a[1])
            for _ in range(3):
                nx = [seg[0]]
                for (ra, pa), (rb, pb) in zip(seg, seg[1:]):
                    nx += [((ra + rb) / 2 + rnd(-1, 1) * (amp * 0.2 + 0.011), (pa + pb) / 2 + rnd(-1, 1) * amp * 0.25), (rb, pb)]
                seg = nx
                amp *= 0.5
            pts += seg[1:]
        return [spot(cv, min(r, 0.985), q) for r, q in pts]

    def zap(cv, strands, w, twigs, sway, broken=0):
        """the lightning that braids round the ring"""
        rnd = Rng(cv.seed)
        out = []
        for i in range(strands):
            pts = rim_path(cv, rnd, R + (0.012, -0.05, 0.03)[i % 3], sway * (1 + 0.35 * i), 7 + i, (R, R - 0.05, R + 0.035)[i % 3])
            if broken:
                n = len(pts)
                for _ in range(broken):
                    a = int(rnd(0, 0.88) * n)
                    b = min(n - 1, a + int(n * rnd(0.08, 0.2)))
                    if b - a > 3:
                        out += tree(pts[a:b + 1], w * rnd(0.7, 1), w * 0.5, rnd, 1, 26, tips=0.3)
            else:
                out += tree(pts, w * (1 - 0.2 * i), w * (1 - 0.2 * i), rnd, twigs, 36, tips=0.05, again=0.5)
        hot(cv, out, 4.2, 5.5)

    def cres(cv, k):
        """the blade pulled back: one crescent in one tile, sharp at both ends, its front at angle 0 (it runs clockwise). A thick white-hot
        edge with teeth, the film behind it torn along the way. 1 = in shreds"""
        r, p = P.polar(cv)
        e = np.clip(np.sin(np.pi * np.clip((p - 0.03) / 0.94, 0, 1)), 0, 1) ** 0.75 * (0.55 + 0.45 * (1 - p))
        d = (r - R) * cv.w
        hr = value(cv.seed + 1, p * 3 + 20, r * 60) * 0.55 + value(cv.seed + 2, p * 8 + 50, r * 28) * 0.45
        u = np.clip((R - r) / np.maximum(0.40 * e, 1e-3), 0, 1)
        fan = np.where(d <= 0, (1 - u) ** 0.8, 0) * np.minimum(1, e * 1.6) * (0.35 + 1.1 * hr)
        if k:
            fan = fan * sstep(0.42, 0.62, hr)
        cv.grain(np.clip(fan * 1.3, 0, 1), 0.72, np.clip(0.06 + 0.52 * fan, 0, 0.62))
        rnd = Rng(cv.seed)
        lines = []
        for _ in range((20, 16)[k]):
            q, ln = rnd(0.10, 0.80), rnd(0.12, 0.42)
            rr = R - 0.30 * rnd() ** 1.5
            lines.append(along(cv, rr, min(0.95, q + ln), rr, q, rnd(0.7, 2.2)))
        hot(cv, lines, 3.8, 0, k=np.minimum(1, e * 2.5), hottest=0.84)
        barb = []
        for i in range((22, 10)[k]):
            q, high, ln = rnd(0.10, 0.88), 0.05 * rnd(0.3, 1.0), rnd(0.04, 0.09)
            a, m, b = spot(cv, R + 0.004, q), spot(cv, R + 0.004 + high * 0.4, q + ln * 0.5), spot(cv, R + 0.004 + high, q + ln)
            barb.append(([a, m, b], [2.2, 1.5, 0.2]))
        hot(cv, barb, 3.6, 0, k=np.minimum(1, e * 2))
        n = value(cv.seed + 3, p * 17, r * 0 + 3.5) * 0.6 + value(cv.seed + 4, p * 41, r * 0 + 6.5) * 0.4
        cv.grain(np.exp(-(np.maximum(d, 0) / 9.0) ** 2) * (d > 0) * np.minimum(1, e * 2), 0.42, 0.06)
        lit(cv, np.abs(d) - (6.6, 2.0)[k] * e * (0.45 + 1.1 * n), np.where(d < 0, (18.0, 9.0)[k], 6.0) * np.minimum(1, e * 1.4) + 0.3, np.minimum(1, e * 4), power=1.2)

    # ---------------------------------------------------------------------------------------------- full discs
    def comet(cv, rr, head, span, w, both=False, n=40):
        """a line that has run round by span degrees up to the angle `head` (counter-clockwise); both = it runs out at both ends"""
        c = cv.w / 2
        pts, half = [], []
        for i in range(n + 1):
            t = i / n
            a = math.radians(head - span * (1 - t))
            pts.append((c + rr * c * math.cos(a), c - rr * c * math.sin(a)))
            half.append(max(0.15, w * (math.sin(math.pi * t) ** 0.6 if both else min(1.0, t ** 0.8 * 1.05, (1 - t) * 9))))
        return pts, half

    def middle(cv):
        c = cv.w / 2
        return c, np.hypot(cv.x - c, cv.y - c) / c, np.arctan2(cv.y - c, cv.x - c) / TAU + 0.5

    def sweep(cv, span, inner=8.0, barbs=0):
        """the head of the cut: a comet at angle 0 (the picture's right), its tail behind it (clockwise). It turns with its card, so it is drawn
        as a whole. inner = how far the glow reaches inwards; barbs = flames that leave the line outwards and lean back"""
        c, r, _ = middle(cv)
        th = np.degrees(np.arctan2(c - cv.y, cv.x - c))
        q = np.mod(-th, 360.0) / span                     # 0 = the head, 1 = the end of the tail
        e = np.where(q < 1, np.clip(1 - q, 0, 1) ** 1.25, 0) * sstep(0.0, 0.05, q)
        d = (r - RD) * c
        hr = value(cv.seed + 1, th / 360 * 14 + 40, r * 70) * 0.55 + value(cv.seed + 2, th / 360 * 30 + 90, r * 34) * 0.45
        u = np.clip((RD - r) / np.maximum(0.42 * e ** 0.8, 1e-3), 0, 1)
        fan = np.where(d <= 0, (1 - u) ** 1.2, 0) * e ** 0.7 * (0.35 + 1.2 * hr)
        cv.grain(np.clip(fan * 1.2, 0, 1), np.clip(0.24 + 0.74 * fan, 0, 0.92), np.clip(0.04 + 0.64 * fan, 0, 0.70))
        rnd = Rng(cv.seed)
        lines = [comet(cv, RD - 0.01 - 0.30 * rnd() ** 1.6, -rnd(4, 90), rnd(20, 70), rnd(0.4, 1.2), n=10) for _ in range(26)]
        g = np.minimum(1, e * 2.2)
        hot(cv, lines, 2.6, 0, k=g, hottest=0.82)
        cv.grain(np.exp(-(np.maximum(d, 0) / 8.0) ** 2) * (d > 0) * g, 0.45, 0.06)
        teeth_ = []
        for _ in range(barbs):
            a, high, ln = rnd(3, 0.72 * span), 0.085 * rnd(0.35, 1.0), rnd(7, 15)
            teeth_.append(([(c + q * c * math.cos(math.radians(t)), c - q * c * math.sin(math.radians(t)))
                            for q, t in ((RD + 0.006, -a), (RD + 0.006 + high * 0.4, -a - ln * 0.5), (RD + 0.006 + high, -a - ln))], [1.9, 1.3, 0.2]))
        hot(cv, teeth_, 3.2, 0, k=g)
        lit(cv, np.abs(d) - 4.2 * e ** 0.6, np.where(d < 0, inner, 4.0) * e ** 0.4 + 0.3, np.minimum(1, e * 4), power=1.2)

    def whirl(cv, k):
        """what turns with the body inside the ring: soft orange ribbons with a bright edge that chase each other, a jagged white thread nearer to
        her, level white dashes. 1 = the ribbons are torn"""
        rnd = Rng(cv.seed)
        c, r, th = middle(cv)
        ang = np.degrees(np.arctan2(c - cv.y, cv.x - c))
        hr = value(cv.seed + 1, th * 7 + r * 1.5, r * 34, 7) * 0.6 + value(cv.seed + 2, th * 15 + r * 2, r * 15, 15) * 0.4
        for head, span, r0, deep, al in ((20, 230, 0.90, 0.17, 0.62), (205, 170, 0.80, 0.13, 0.50), (120, 110, 0.70, 0.08, 0.36)):
            q = np.mod(head - ang, 360.0) / span
            e = np.where(q < 1, np.clip(1 - q, 0, 1) ** 0.7, 0) * sstep(0.0, 0.10, q)
            rr = r0 - 0.05 * np.clip(q, 0, 1)               # it winds inwards
            u = np.clip((rr - r) / np.maximum(deep * (0.35 + 0.65 * e), 1e-3), 0, 1)
            x = np.where(r <= rr, 1 - u, 0) * e * (sstep(0.36, 0.60, hr) if k else 0.55 + 0.7 * hr)
            cv.grain(np.clip(x * 1.2, 0, 1), al * (1, 0.8)[k], np.clip(0.08 + 0.42 * x, 0, 0.5), low=0.12)
            lit(cv, np.abs(r - rr) * c - (0.9, 0.4)[k] * e, 4.5 * e + 0.2, np.minimum(1, e * 2) * (0.95, 0.8)[k], (0.86, 0.62)[k])
        pts = []
        for i in range(49):
            t, q = math.radians(228 + i * 2.6), 0.60 + 0.05 * math.sin(i * 0.37 + cv.seed) + rnd(-0.018, 0.018)
            pts.append((c + q * c * math.cos(t), c - q * c * math.sin(t)))
        hot(cv, tree(pts, (1.3, 0.9)[k], (1.3, 0.9)[k], rnd, 3, 16, tips=0.2), 3.2, 0)
        hot(cv, [comet(cv, rnd(0.58, 0.95), rnd(0, 360), rnd(3, 12), rnd(0.6, 1.3), True, 5) for _ in range((16, 24)[k])], 2.4, 0)

    def ringred(cv, k):
        """the red ring of 오버 드라이브: a neon line, thickest in the middle of its run, that has not quite closed. 1 = a thread is left of it"""
        c, r, th = middle(cv)
        q = np.mod(150 - np.degrees(np.arctan2(c - cv.y, cv.x - c)), 360.0) / 318.0
        e = np.where(q < 1, np.sin(np.pi * np.clip(q, 0, 1)), 0) ** (0.8, 1.6)[k]
        d = np.abs(r - RD) * c
        g = np.minimum(1, e * (4, 6)[k])
        if k:
            g = g * sstep(0.20, 0.42, value(cv.seed + 1, th * 26, r * 0 + 4.5, 26))        # it breaks
        x = np.exp(-(d / (11.0, 7.0)[k]) ** 2) * e
        cv.grain(np.where(x > 0.30, x, 0), (0.62, 0.45)[k], 0.14)      # no faint grain: where the two rings cross it would cut holes into the other one
        lit(cv, d - (1.2, 0.5)[k] * e, (8.0, 4.6)[k] * (0.25 + 0.75 * e), g, (1.0, 0.86)[k], power=1.15)

    def disc(cv, k):
        """the white disc's outer arc, one quarter of it: a bright rim that thins out inwards, a breath of a veil. 1 = its rest"""
        r, p = P.polar(cv)
        a = value(P.HAIR + 11, p * 3, r * 17, 3) * 0.5 + value(P.HAIR + 12, p * 5, r * 41, 5) * 0.5
        d = (r - R) * cv.w
        f = np.where(d < 0, sstep(0.62, 1.0, np.clip(r / R, 0, 1)) ** 1.6, 0)
        cv.grain(f * (0.35 + 1.0 * a), (0.70, 0.46)[k], 0.55 + 0.45 * a, low=0.12)
        n = value(P.HAIR + 15, p * 7, r * 0 + 9.5, 7)
        hot(cv, streaks(cv, (9, 6)[k], 0.26, 0.5, 1.0, STREAKS + 40, 1.1), 2.8, 0, k=0.85)
        lit(cv, np.abs(d) - (3.6, 1.2)[k] * (0.5 + n), np.where(d < 0, (24.0, 12.0)[k], (5.0, 4.0)[k]), power=1.6)

    def pale(cv, k):
        """the whole disc round her: a thin bright rim, a veil like a film of water that is stirred, a jagged white thread in it. 1 = it dissolves:
        a part of the rim (on her left and behind her) and the last wisps"""
        c, r, th = middle(cv)
        n = value(cv.seed + 1, th * 14, r * 0 + 2.5, 14)
        # the film is stirred: its wisps wind inwards and bend
        bend = 0.10 * value(cv.seed + 9, cv.x / 40.0, cv.y / 40.0)
        a = value(cv.seed + 2, th * 5 + (r + bend) * 3.4, (r + bend) * 5.5, 5) * 0.5 + value(cv.seed + 3, th * 11 + (r + bend) * 6.0, (r + bend) * 13, 11) * 0.5
        q = np.clip(r / RD, 0, 1)
        far = (r < RD) * sstep(0.12, 0.5, q)
        wisp = sstep((0.40, 0.56)[k], (0.80, 0.84)[k], a) * far
        side = 0.5 + 0.5 * np.cos((th - 0.5 - 125 / 360) * TAU)     # 1 on her left and behind her: there the disc has come round last
        if k == 0:
            cv.grain(far * (0.30 + 0.70 * q ** 4), 0.30, 0.42, low=0.12)
        cv.grain(np.where(wisp > 0.2, wisp, 0) * (0.45 + 0.55 * q), (0.46, 0.34)[k], 0.52 + 0.45 * wisp, low=0.12)
        rnd = Rng(cv.seed)
        lines = []
        for _ in range((7, 5)[k]):                          # threads that wind from the middle outwards
            r0, r1, a0, span = rnd(0.28, 0.6), rnd(0.66, 0.92), rnd(0, 360), rnd(60, 150)
            pts = []
            for i in range(17):
                t, rr = math.radians(a0 + span * i / 16), RD * (r0 + (r1 - r0) * i / 16)
                pts.append((c + rr * c * math.cos(t), c - rr * c * math.sin(t)))
            lines.append((pts, [max(0.15, rnd(0.5, 1.0) * math.sin(math.pi * i / 16)) for i in range(17)]))
        hot(cv, lines, 2.6, 0, k=(0.8, 0.55)[k])
        if k == 0:
            jagged = []
            for i in range(47):
                t, rr = math.radians(196 + i * 3.3), RD * (0.80 + 0.03 * math.sin(i * 0.5) + rnd(-0.02, 0.02))
                jagged.append((c + rr * c * math.cos(t), c - rr * c * math.sin(t)))
            hot(cv, [(jagged, [max(0.2, 1.1 * math.sin(math.pi * i / 46) ** 0.5) for i in range(47)])], 2.8, 0)
        d = (r - RD) * c
        run = 1.0 if k == 0 else sstep(0.30, 0.75, side)
        lit(cv, np.abs(d) - (1.9, 1.0)[k] * (0.25 + 0.9 * n) * (0.45 + 0.55 * side) * run, np.where(d < 0, (5.0, 3.0)[k] + (10.0, 5.0)[k] * side, 3.6) * (0.2 + 0.8 * run),
            (0.55 + 0.45 * np.maximum(side, sstep(0.3, 0.6, n))) * np.minimum(1, run * 3), power=1.6)

    # ---------------------------------------------------------------------------------------------- the ring seen from inside: upright pieces
    JOINT = 977                     # one seed for what the ends of all pieces have in common

    def wall(cv, k):
        """an upright piece of the ring. A level disc is a mere line from the height of the eyes; this piece gives it its body: lightning above, the
        white-hot band, under it the orange that cools to red. 0 and 1 the ring at its height, 2 swollen, 3 threads. The pieces stand edge to edge
        all round, any one beside any other: towards both ends the noise runs into the same values, and what crosses an end does so at fixed heights"""
        w, h = cv.w, cv.h
        y0 = LINE * h
        rnd = Rng(cv.seed)
        y = cv.y - y0
        x = cv.x / w
        own = sstep(0.0, 0.24, x) * sstep(0.0, 0.24, 1 - x)
        end = 1 - sstep(0.55, 0.98, y / (h - y0))           # nothing stands at the picture's lower edge

        def level(yy, wide, lo, hi):
            """a streak that runs through both ends of the picture and breaks off somewhere inside"""
            l, r = rnd(lo, hi) * w, rnd(lo, hi) * w
            return [([(-6.0, yy), (l * 0.5, yy), (l, yy)], [wide, wide, 0.2]), ([(w - r, yy), (w - r * 0.5, yy), (w + 6.0, yy)], [0.2, wide, wide])]
        # two strands of lightning above the band. They cross the ends at two heights and change places in between (0: they come back to their own)
        gate = (y0 - 9.0, y0 - 20.0)
        bolts = []
        for i in range((2, 2, 2, 1)[k]):
            wd = (1.5, 1.4, 1.6, 0.8)[k] * (1, 0.8)[i]
            mid = (w * rnd(0.36, 0.64), y0 - rnd(*((5, 13), (19, 31))[i if k in (0, 3) else 1 - i]))
            pts = jag((0.0, gate[i]), mid, 0.13, rnd, 5) + jag(mid, (float(w), gate[i if k in (0, 3) else 1 - i]), 0.13, rnd, 5)[1:]
            bolts += tree([(a, min(max(b, 4.0), y0 + 4)) for a, b in pts], wd, wd, rnd, 2, 20, tips=0)
        if k < 3:
            n = value(cv.seed + 3, cv.x / 23.0, cv.y * 0 + 2.5) * 0.6 + value(cv.seed + 4, cv.x / 9.0, cv.y * 0 + 4.5) * 0.4
            hr = value(cv.seed + 1, cv.x / 90.0, cv.y / 4.0 + 30) * 0.6 + value(cv.seed + 2, cv.x / 34.0, cv.y / 2.0 + 60) * 0.4
            same = value(JOINT, cv.x * 0 + 0.5, cv.y / 4.0 + 30) * 0.6 + value(JOINT + 1, cv.x * 0 + 0.5, cv.y / 2.0 + 60) * 0.4
            hr = same + (hr - same) * own
            hw = 5.0 + ((4.2, 4.6, 7.6)[k] * (0.62 + 0.76 * n) - 5.0) * own
            cv.grain(np.where(y <= 0, np.exp(-(y / 17.0) ** 2), np.exp(-(y / 40.0) ** 2)) * end, 0.62, 0.06)
            hot(cv, bolts, 3.8, 5.0, 0.55)
            lines = level(y0 + 13, 1.3, 0.2, 0.75) + level(y0 + 22, 1.0, 0.15, 0.6) + level(y0 + 31, 0.7, 0.1, 0.5)
            for _ in range((3, 3, 6)[k]):
                yy, ln = y0 + rnd(8, (30, 32, 46)[k]), rnd(0.25, 0.6) * w
                x1 = rnd(ln + 4, w - 4)
                lines.append(([(x1 - ln, yy), (x1 - ln / 2, yy), (x1, yy)], [0.2, rnd(0.6, 1.6), 0.2]))
            hot(cv, lines, 3.6, 0, k=end * 0.8, hottest=0.72)
            under, over = 28.0 + ((26.0, 26.0, 38.0)[k] - 28.0) * own, 8.0 + ((7.0, 7.0, 11.0)[k] - 8.0) * own
            lit(cv, np.abs(y) - hw, np.where(y > 0, under * (0.75 + 0.5 * hr), over), end, power=1.1)
        else:
            dash = []
            for i, (yy, hw) in enumerate(((y0, 1.0), (y0 + 13, 0.7))):
                n = 0.5 + (value(cv.seed + 3, cv.x / 26.0, cv.y * 0 + yy) - 0.5) * own
                cv.grain(np.exp(-((cv.y - yy) / 7.0) ** 2) * end * 0.9, 0.38, 0.05)
                lit(cv, np.abs(cv.y - yy) - hw * (0.3 + 1.2 * n), 4.4, end * sstep(0.14, 0.40, n), 0.72)
                for j in range(4):
                    ln = rnd(8, 26)
                    x0, yd = rnd(2, w - ln - 2), yy + rnd(-1, 1)
                    dash.append(([(x0, yd), (x0 + ln / 2, yd), (x0 + ln, yd)], [0.4, rnd(0.9, 1.8), 0.4]))
            hot(cv, dash, 3.0, 0)
            hot(cv, bolts, 3.6, 4.5)

    # ---------------------------------------------------------------------------------------------- floor
    def lumps(cv):
        """the unevenness of the ground, 0..1"""
        return value(cv.seed + 1, cv.x / 24.0, cv.y / 24.0) * 0.45 + value(cv.seed + 2, cv.x / 10.0, cv.y / 10.0) * 0.33 + value(cv.seed + 3, cv.x / 4.0, cv.y / 4.0) * 0.22

    def floor_glow(cv, k):
        """light on the floor, broken by its unevenness. 0 the red light of the blade, 1 the white-hot light of a blow"""
        c, r, th = middle(cv)
        lump = lumps(cv)
        f = np.clip(1 - r / 0.97, 0, 1)
        if k == 0:
            al = (0.52 * f ** 1.2 + 0.08 * sstep(0.0, 0.3, f)) * (0.40 + 1.2 * lump)
            cv.grain(np.ones_like(f), np.clip(al, 0, 0.55), np.clip(0.08 + 0.36 * f ** 1.4 * (0.5 + lump), 0, 0.5), low=0.12)
        else:
            al = (1.0 * f ** 1.1 + 0.09 * sstep(0.0, 0.3, f)) * (0.55 + 0.9 * lump)
            cv.grain(np.ones_like(f), np.clip(al, 0, 0.92), np.clip(0.10 + 1.15 * f ** 1.2 * (0.65 + 0.7 * lump), 0, 1), low=0.12)

    def spikes(cv, count, r0, r1, wmin, wmax, rnd, uneven=0.45):
        """needles that fly outwards from the middle: thickest near their beginning, sharp at the end (r0, r1: shares of the picture's radius)"""
        c = min(cv.w, cv.h) / 2
        out = []
        for i in range(count):
            a, w = TAU * (i + rnd(0.0, 1.0)) / count, rnd(wmin, wmax)
            p, q = r0 * rnd(0.6, 1.3) * c, r1 * rnd(uneven, 1.0) * c
            pts = [(cv.w / 2 + math.cos(a) * (p + (q - p) * t), cv.h / 2 + math.sin(a) * (p + (q - p) * t)) for t in (0, 0.22, 0.61, 1)]
            out.append((pts, [w * 0.35, w, w * 0.5, 0.15]))
        return out

    def rays(cv, seed, n0, n1):
        """light that is combed outwards from the middle: 0..1, uneven round the circle"""
        c, r, th = middle(cv)
        return value(seed, th * n0, r * 1.6, n0) * 0.55 + value(seed + 1, th * n1, r * 1.1 + 40, n1) * 0.45

    def fan(cv):
        """the blast that runs out over the floor: combed light from the middle outwards and long needles"""
        c, r, th = middle(cv)
        comb = rays(cv, cv.seed + 1, 131, 47)
        far = 0.50 + 0.48 * value(cv.seed + 3, th * 19, r * 0 + 3.5, 19)
        f = np.clip(1 - r / far, 0, 1)
        x = f ** 0.7 * sstep(0.30, 0.78, comb + 0.40 * f)
        cv.grain(np.clip(x * 1.3, 0, 1), np.clip(0.18 + 0.85 * x, 0, 0.95), np.clip(0.10 + 1.0 * f * (0.45 + 0.8 * comb), 0, 1))
        hot(cv, spikes(cv, 50, 0.08, 0.99, 0.7, 2.0, Rng(cv.seed), uneven=0.35), 3.6, 0)

    def shock(cv):
        """a pressure ring that runs outwards: an uneven white-hot front, behind it (inwards) what it drags along, combed towards the middle"""
        c, r, th = middle(cv)
        lump = value(cv.seed + 1, th * 9, r * 0 + 2.5, 9)
        comb = value(cv.seed + 2, th * 170, r * 3, 170) * 0.6 + value(cv.seed + 3, th * 61, r * 2 + 40, 61) * 0.4
        n = value(cv.seed + 4, th * 23, r * 0 + 7.5, 23) * 0.6 + value(cv.seed + 5, th * 57, r * 0 + 9.5, 57) * 0.4
        r0 = RD + 0.024 * (n - 0.5)
        u = (r0 - r) / (0.14 + 0.24 * lump)
        wake = np.where((u > 0) & (u < 1), (1 - np.clip(u, 0, 1)) ** 1.1, 0) * sstep(0.25, 0.75, comb)
        cv.grain(np.clip(wake * 1.2, 0, 1), 0.72, 0.06 + 0.42 * wake)
        cv.grain(np.where(u <= 0, np.exp(-((r - r0) / 0.05) ** 2), 0) * (0.3 + comb), 0.45, 0.08)
        lit(cv, np.abs(r - r0) * c - 3.0 * np.clip(n - 0.22, 0, 1) ** 1.2, np.where(r < r0, 8.0, 4.5), sstep(0.14, 0.42, n), power=1.2)

    CRACK = 4711                    # one seed for the four stages: the same cracks open and cool down

    def crack(cv, k):
        """the floor bursts: thick lightning cracks from the middle outwards. 0 they open, 1 open, 2 cooling, 3 what glows on"""
        c, r, th = middle(cv)
        rnd = Rng(CRACK)
        out = []
        for i in range(9):
            a, far = TAU * (i + rnd(0.15, 0.85)) / 9, rnd(0.70, 0.97)
            b = a + rnd(-0.45, 0.45)
            pts = jag((c + math.cos(a) * 0.03 * c, c + math.sin(a) * 0.03 * c), (c + math.cos(b) * far * c, c + math.sin(b) * far * c), 0.17, rnd, 6)
            out += tree(pts, 3.4, 0.9, rnd, 5, 58, sub=0.6, tips=0.10, again=0.8)
        w = (1.15, 1.0, 0.62, 0.34)[k]
        out = [(p, [max(0.16, h * w) for h in half]) for p, half in out]
        env = (1 - sstep(0.44, 0.60, r) if k == 0 else 1.0 if k < 3 else sstep(0.36, 0.58, value(cv.seed + 5, cv.x / 15.0, cv.y / 15.0)) * (1 - 0.4 * r))
        hot(cv, out, (6.0, 5.4, 4.0, 3.0)[k], (9.0, 8.0, 6.0, 4.5)[k], (0.62, 0.55, 0.42, 0.32)[k], env, (1.0, 1.0, 0.94, 0.66)[k])

    def net(cv, k):
        """the burst floor round the point of the sword: a dense white-hot web, thick in the middle. 1 = cooling"""
        c, r, th = middle(cv)
        rnd = Rng(CRACK + 1)
        rows, n = (0.0, 0.20, 0.42, 0.68, 0.95), 11
        node = {(0, j): (c, c) for j in range(n)}
        for i in range(1, 5):
            for j in range(n):
                a, q = TAU * (j + rnd(-0.32, 0.32) + 0.35 * (i % 2)) / n, rows[i] * rnd(0.82, 1.08)
                node[i, j] = (c + math.cos(a) * q * c, c + math.sin(a) * q * c)
        out = []
        for i in range(1, 5):
            for j in range(n):
                w0, w1 = (3.8, 3.0, 2.0, 1.2)[i - 1], (3.0, 2.0, 1.2, 0.3)[i - 1]
                if rnd() < (1.0, 0.95, 0.80, 0.55)[i - 1]:
                    q = jag(node[i - 1, j], node[i, j], 0.16, rnd, 4)
                    out.append((q, [w0 + (w1 - w0) * m / (len(q) - 1) for m in range(len(q))]))
                if i < 4 and rnd() < (0.75, 0.6, 0.42)[i - 1]:
                    q = jag(node[i, j], node[i, (j + 1) % n], 0.16, rnd, 4)
                    out.append((q, [w1 * 0.7] * len(q)))
        w = (1.0, 0.50)[k]
        out = [(p, [max(0.16, h * w) for h in half]) for p, half in out]
        cv.grain(np.exp(-(r / (0.42, 0.34)[k]) ** 2), (0.72, 0.40)[k], np.clip(0.60 - 0.55 * r, 0.05, 0.6) * (1.0, 0.55)[k])
        hot(cv, out, (5.5, 3.8)[k], (7.0, 5.0)[k], (0.6, 0.42)[k], hottest=(1.0, 0.92)[k])

    # ---------------------------------------------------------------------------------------------- flashes, fire, sparks
    def flare(cv):
        """the star at the hilt: a wide soft red bloom, a small white-hot heart, a long level line, a breath of a ray upwards"""
        w, h = cv.w, cv.h
        cx, cy = w / 2, h / 2
        r = np.hypot(cv.x - cx, cv.y - cy) / cy
        rnd = Rng(cv.seed)
        f = np.clip(1 - r / 0.98, 0, 1)
        n = value(cv.seed + 1, cv.x / 9.0, cv.y / 9.0) * 0.5 + value(cv.seed + 2, cv.x / 4.0, cv.y / 4.0) * 0.5
        cv.grain(np.ones_like(f), np.clip(1.0 * f ** 1.25 * (0.75 + 0.5 * n), 0, 0.90), np.clip(0.10 + 0.72 * f ** 2.0, 0, 0.8), low=0.12)
        up = np.exp(-((cv.x - cx) / 5.0) ** 2) * np.clip(1 - np.abs(cv.y - cy) / (cy * 0.96), 0, 1) ** 0.8
        cv.grain(up, 0.60, 0.22 + 0.4 * up)
        hot(cv, spikes(cv, 9, 0.12, 0.62, 0.3, 0.9, rnd, uneven=0.4), 3.4, 0, k=0.75, hottest=0.9)
        level = np.clip(1 - np.abs(cv.x - cx) / (cx - 2), 0, 1)
        lit(cv, np.abs(cv.y - cy) - 1.5 * level ** 1.6, 1.4 + 6.0 * level, np.minimum(1, level * 5) * (0.55 + 0.45 * level), 0.45 + 0.55 * level ** 1.5)
        cv.over((1 - sstep(0.07, 0.27, r + 0.10 * (n - 0.5))), 1.0)

    def star(cv, k):
        """the flash at the contact: thin needles round a white heart. 1 = they have flown off"""
        c, r, th = middle(cv)
        rnd = Rng(cv.seed)
        if k == 0:
            f = np.clip(1 - r / 0.80, 0, 1)
            cv.grain(np.ones_like(f), np.clip(0.95 * f ** 1.5, 0, 0.92), np.clip(0.10 + 0.9 * f ** 2, 0, 1), low=0.12)
            lines = spikes(cv, 34, 0.05, 0.80, 0.8, 2.2, rnd, uneven=0.35)
            for a, q in ((0.35, 0.98), (0.35 + math.pi, 0.90), (1.95, 0.88), (1.95 + math.pi, 0.96)):
                lines.append(([(c, c), (c + math.cos(a) * c * q, c + math.sin(a) * c * q)], [5.0, 0.2]))
            hot(cv, lines, 4.5, 0)
            cv.over(1 - sstep(0.12, 0.30, r), 1.0)
        else:
            cv.grain(np.exp(-((r - 0.36) / 0.13) ** 2), 0.42, 0.14)
            hot(cv, spikes(cv, 38, 0.34, 0.97, 0.5, 1.5, rnd, uneven=0.4), 3.4, 4.0, 0.34)

    def blast(cv, k):
        """the shock wave's flash: 0 white-hot light that bursts outwards, 1 the same torn open round a white heart, 2 the last needles and threads,
        the heart goes out"""
        c, r, th = middle(cv)
        rnd = Rng(cv.seed)
        lump = value(cv.seed + 1, th * 13, r * 0 + 3.5, 13) * 0.55 + value(cv.seed + 2, th * 37, r * 0 + 7.5, 37) * 0.45
        comb = rays(cv, cv.seed + 3, 139, 61)

        def threads(n, q0, q1, w):
            out = []
            for i in range(n):
                a = TAU * (i + rnd()) / n
                b = a + rnd(-0.25, 0.25)
                out += tree(jag((c + math.cos(a) * c * q0, c + math.sin(a) * c * q0), (c + math.cos(b) * c * q1, c + math.sin(b) * c * q1), 0.15, rnd, 5), w, 0.4, rnd, 3, 40)
            return out
        if k == 0:
            f = np.clip(1 - r / (0.48 + 0.50 * lump), 0, 1)
            x = f ** 0.8 * (0.55 + 0.75 * comb)
            cv.grain(np.ones_like(f), np.clip(1.15 * x, 0, 0.97), np.clip(0.08 + 1.25 * f ** 1.1 * (0.6 + 0.6 * comb), 0, 1), low=0.12)
            hot(cv, spikes(cv, 60, 0.10, 1.0, 1.0, 3.0, rnd, uneven=0.35) + threads(6, 0.12, 0.94, 1.8), 5.5, 0)
            cv.over(1 - sstep(0.14, 0.40, r - 0.10 * (lump - 0.5)), 1.0)
        elif k == 1:
            f = np.clip(1 - np.abs(r - 0.46 - 0.12 * (lump - 0.5)) / (0.20 + 0.34 * lump), 0, 1)
            x = f * sstep(0.30, 0.72, comb)
            cv.grain(np.clip(x * 1.2, 0, 1), 0.88, np.clip(0.10 + 0.80 * x * (0.5 + lump), 0, 0.9))
            hot(cv, spikes(cv, 56, 0.26, 1.0, 0.8, 2.6, rnd, uneven=0.4) + threads(7, 0.10, 0.94, 1.7), 5.0, 0)
            g = np.clip(1 - r / (0.26 + 0.40 * lump), 0, 1)
            cv.over(sstep(0.04, 0.50, g), np.clip(0.40 + 1.0 * g, 0, 1))
        else:
            cv.grain(np.exp(-((r - 0.66) / 0.15) ** 2) * sstep(0.42, 0.75, comb), 0.42, 0.12)
            hot(cv, spikes(cv, 40, 0.62, 1.0, 0.5, 1.4, rnd) + threads(7, 0.12, 0.88, 1.0), 3.6, 3.5, 0.32)
            g = np.clip(1 - r / (0.10 + 0.24 * lump), 0, 1)
            cv.over(0.8 * sstep(0.04, 0.70, g), np.clip(0.25 + 0.9 * g, 0, 0.9))
        # it stands on the floor, FOOT under its middle: a torn edge a little above, or the floor would cut it off in a straight line
        rag = value(cv.seed + 4, cv.x / 17.0, cv.y * 0 + 1.5) * 0.6 + value(cv.seed + 5, cv.x / 6.0, cv.y * 0 + 3.5) * 0.4
        cv.a *= sstep(0, 16, c * (1 + FOOT) - 26 * rag - cv.y)

    def crown(cv, k):
        """what the blow throws up round itself: thin jets of very uneven length that lean outwards; 1 = they have left the ground"""
        w, h = cv.w, cv.h
        rnd = Rng(cv.seed)
        cx, by = w / 2, h - 3.0
        lines = []
        for i in range((90, 70)[k]):
            u = rnd(-1, 1) * rnd(0.3, 1.0)
            a, far = u * 1.25 + rnd(-0.12, 0.12), h * (0.25 + 0.72 * rnd() ** 1.7) * (1 - 0.2 * u * u)
            x0, p = cx + u * w * 0.16, (0.0, rnd(0.35, 0.75))[k]
            wd = rnd(0.7, 2.4) * (1, 0.7)[k]
            pts = [(x0 + math.sin(a) * far * q * 1.2, by - math.cos(a) * far * q) for q in (p, p + (1 - p) * 0.3, p + (1 - p) * 0.65, 1)]
            lines.append((pts, [wd * (0.9, 0.3)[k], wd, wd * 0.5, 0.15]))
        f = np.clip(1 - np.hypot((cv.x - cx) / (w * 0.42), (cv.y - by) / (h * 0.62)), 0, 1)
        cv.grain(np.ones_like(f), np.clip((1.05, 0.34)[k] * f ** 1.2, 0, 0.95), np.clip(0.10 + (1.1, 0.4)[k] * f, 0, 1), low=0.12)
        hot(cv, lines, (4.2, 3.2)[k], 0)

    def licks(cv, up, side, wide, tall, lean, seed):
        """flames as a field, 0..1: up = the height over their foot (0..1 = the tallest), tongues `wide` texels broad that lean with the height"""
        s = side + lean * up
        a = value(seed, s / wide, up * 2.4 + 7) * 0.55 + value(seed + 1, s / (wide * 0.45), up * 3.4 + 19) * 0.45
        top = tall * (0.22 + 1.25 * a)
        return np.clip(1 - up / np.maximum(top, 0.02), 0, 1)

    def flame(cv):
        """fire that stands on the ground round the place where the foot has kicked off: white-hot low down in it, red at the tips. Its foot is torn"""
        w, h = cv.w, cv.h
        u = cv.x / w * 2 - 1
        n = value(cv.seed + 5, cv.x / 5.0, cv.y / 9.0) * 0.6 + value(cv.seed + 6, cv.x / 2.4, cv.y / 5.0) * 0.4
        rag = value(cv.seed + 7, cv.x / 13.0, cv.y * 0 + 1.5) * 0.6 + value(cv.seed + 8, cv.x / 5.0, cv.y * 0 + 3.5) * 0.4
        foot = h - 4.0 - 16.0 * u * u - 13.0 * rag
        up = (foot - cv.y) / (h - 6.0)
        tall = np.clip(1 - np.abs(u) ** 2.2, 0, 1) ** 0.8
        lean = 26.0 * u + 9.0 * np.sin(cv.x / 31.0 + cv.seed)
        q = licks(cv, np.maximum(up, 0), cv.x, 9.0, tall, -lean, cv.seed + 1)
        side = np.clip((1 - np.abs(u)) * 6.5 - 0.35 * rag, 0, 1) * np.clip(cv.y / 14, 0, 1)               # it runs out before the edges of its card
        below = np.where(up < 0, np.clip(1 + up * 11 / np.maximum(side, 0.12), 0, 1), 1.0)
        core = np.clip(q * 1.25 - 0.25, 0, 1) * np.where(up < 0.03, np.clip(0.55 + up * 9, 0, 1), 1)     # it is hottest a little above the ground
        cv.grain(np.clip(q * 2.6, 0, 1) * side * below * (0.70 + 0.6 * n), 0.92, np.clip(0.04 + 1.05 * core ** 1.1 * (0.65 + 0.7 * n) * side, 0, 1))

    def bolt(cv):
        """a thick bolt that stands on the floor: one strand that wanders, thin forks to the sides"""
        w, h = cv.w, cv.h
        rnd = Rng(cv.seed)
        x, y, n = w * rnd(0.44, 0.56), h - 3.0, 9
        pts = [(x, y)]
        for j in range(n):
            y -= (h - 7.0) / n * rnd(0.7, 1.3)
            x += (w * 0.5 - x) * 0.45 + rnd(-1, 1) * w * 0.17
            pts.append((x, max(3.0, y)))
        path = [pts[0]]
        for a, b in zip(pts, pts[1:]):
            path += jag(a, b, 0.17, rnd, 3)[1:]
        hot(cv, tree(path, 3.2, 1.5, rnd, 9, 52, sub=0.42, tips=0.05, spread=(0.35, 0.85), again=0.8), 5.5, 7.0, 0.5)

    def flecks(cv, spec, soft=2.2):
        """small tapered strokes. spec = [(x, y, dx, dy, half width, hot or not)]"""
        for white in (0, 1):
            hot(cv, [([(x, y), (x + dx * 0.4, y + dy * 0.4), (x + dx, y + dy)], [q * 0.5, q, 0.2]) for x, y, dx, dy, q, a in spec if a == white],
                soft, 0, hottest=(0.62, 1.0)[white])

    def scatter(rnd, seed, x, y):
        """does a speck stand at (x, y)? They come in swarms, not evenly"""
        v = value(seed, np.array([x / 34.0]), np.array([y / 34.0]))[0]
        return rnd() < (0.10 + 1.1 * v) ** 2

    def ember(cv, k):
        """embers that rise: small upright strokes, white-hot and orange, denser in the middle"""
        rnd = Rng(cv.seed)
        w, h = cv.w, cv.h
        spec = []
        while len(spec) < (150, 90)[k]:
            x, y = w * (0.5 + 0.47 * rnd(-1, 1) * rnd(0.35, 1.0)), h * rnd(0.03, 0.96)
            if not scatter(rnd, cv.seed + 1, x, y):
                continue
            big = rnd() < 0.25
            ln = (rnd(5, 11) if big else rnd(1.5, 5)) * (1, 0.75)[k]
            spec.append((x, y, (x / w - 0.5) * ln * 0.7, -ln, (rnd(0.8, 1.35) if big else rnd(0.35, 0.8)) * (1, 0.85)[k], int(rnd() < 0.5)))
        flecks(cv, spec)

    def chip(cv, k):
        """what flies off a cut: white chips and level dashes"""
        rnd = Rng(cv.seed)
        w, h = cv.w, cv.h
        spec = []
        while len(spec) < (110, 70)[k]:
            x, y = w * (0.5 + 0.47 * rnd(-1, 1) * rnd(0.5, 1.0)), h * (0.5 + 0.44 * rnd(-1, 1) * rnd(0.35, 1.0))
            if not scatter(rnd, cv.seed + 1, x, y):
                continue
            a = math.atan2(y - h / 2, x - w / 2) + rnd(-0.4, 0.4)
            ln = (rnd(2, 6) if rnd() < 0.75 else rnd(9, 20)) * (1, 0.7)[k]
            spec.append((x, y, math.cos(a) * ln, math.sin(a) * ln * 0.55, rnd(0.4, 1.2), int(rnd() < 0.6)))
        flecks(cv, spec)

    def smoke(cv, k):
        """dust seen from the side, reddish and lit from above; it tears apart"""
        w, h = cv.w, cv.h
        rnd = Rng(cv.seed)
        a = np.zeros((h, w))
        for i in range(40):
            t = rnd(-1, 1)
            x, y = w / 2 + t * w * 0.37, h * ((0.78, 0.68, 0.60)[k] - (0.42, 0.44, 0.42)[k] * rnd() * (1 - 0.8 * t * t))
            q = h * rnd(0.13, 0.30) * (1 - 0.3 * abs(t))
            a = 1 - (1 - a) * (1 - 0.62 * np.clip(1 - np.hypot(cv.x - x, (cv.y - y) * 1.1) / q, 0, 1) ** 1.1)
        n = (value(cv.seed + 1, cv.x / 30.0, cv.y / 24.0) * 0.34 + value(cv.seed + 2, cv.x / 14.0, cv.y / 12.0) * 0.30
             + value(cv.seed + 3, cv.x / 6.5, cv.y / 6.0) * 0.22 + value(cv.seed + 4, cv.x / 3.0, cv.y / 3.0) * 0.14)
        dens = np.clip(a * (1.25, 1.1, 0.95)[k] * (0.30 + 1.4 * n) - (0.20, 0.32, 0.42)[k], 0, 1)
        cv.grain(np.clip(dens * 1.8, 0, 1), (0.62, 0.50, 0.38)[k], np.clip(0.05 + 1.0 * n + 0.6 * (0.55 - cv.y / h), 0, 1))

    # ---------------------------------------------------------------------------------------------- along the blade and the body
    def blade(cv):
        """the blade in flames, its guard at the left: soft tongues that are blown back to the hand, white-hot along the middle, sparks"""
        w, h, mid = cv.w, cv.h, cv.h / 2
        u, v = cv.x / w, np.abs(cv.y - mid)
        rnd = Rng(cv.seed)
        side = np.where(cv.y < mid, 0.0, 400.0)             # the two sides burn differently
        tall = np.clip(1.10 - 0.62 * u, 0, 1) * sstep(0.0, 0.10, u) * (1 - sstep(0.88, 1.0, u))
        x = cv.x + 1.5 * v
        a = value(cv.seed + 1, (x + side) / 19.0, v / 26.0) * 0.6 + value(cv.seed + 2, (x + side) / 7.0, v / 15.0) * 0.4
        q = np.clip(1 - v / np.maximum((mid - 2) * tall * (0.10 + 1.25 * a), 1.0), 0, 1)
        cv.grain(np.clip(q * 1.7, 0, 1), 0.90, np.clip(0.05 + 0.86 * q ** 1.2, 0, 0.9), low=0.12)
        n = value(cv.seed + 3, cv.x / 13.0, cv.y * 0 + 2.5)
        body = sstep(0.0, 0.05, u) * (1 - sstep(0.93, 1.0, u))
        lit(cv, v - (1.2 + 2.6 * n) * np.clip((1.02 - u) * 2.2, 0, 1), 7.0, body, power=1.2)
        flecks(cv, [(rnd(0.1, 0.9) * w, mid + (1 if rnd() < 0.5 else -1) * rnd(8, 25), -rnd(4, 11), rnd(-2, 2), rnd(0.4, 0.9), int(rnd() < 0.5)) for _ in range(12)])

    def beam(cv):
        """the light that goes up from the raised sword: strands that twist round each other, white-hot below, red where it leaves the picture"""
        w, h, c = cv.w, cv.h, cv.w / 2
        t = 1 - cv.y / h                                    # 0 = the foot
        rnd = Rng(cv.seed)
        half = w * (0.40 - 0.10 * t)
        hr = value(cv.seed + 1, cv.x / 4.4, cv.y / 70.0) * 0.6 + value(cv.seed + 2, cv.x / 2.0, cv.y / 38.0) * 0.4
        body = np.clip(1 - np.abs(cv.x - c) / half, 0, 1)
        env = 1 - sstep(0.80, 0.995, t)
        cv.grain(np.ones_like(t), np.clip(body ** 1.1 * (0.25 + 1.15 * hr) * (0.95 - 0.35 * t), 0, 0.9) * env, np.clip(0.10 + 0.70 * body * (1 - 0.55 * t), 0, 0.8), low=0.12)
        lines = []
        for i in range(8):
            amp, f, ph = w * rnd(0.08, 0.30), rnd(0.8, 2.2), rnd(0, TAU)
            wd, top = rnd(0.7, 1.9), rnd(0.70, 1.0)
            pts = [(c + math.sin(q * f * math.pi + ph) * amp * (1 - 0.35 * q) + rnd(-1.2, 1.2), h - 2 - q * top * (h - 6)) for q in (j / 22 for j in range(23))]
            lines.append((pts, [max(0.2, wd * (1 - 0.6 * j / 22)) for j in range(23)]))
        hot(cv, lines, 4.0, 0, k=env)
        hot(cv, [([(c + rnd(-2, 2), h - 1 - q * h * 0.80) for q in (j / 10 for j in range(11))], [max(0.2, 4.0 * (1 - j / 10) ** 0.8) for j in range(11)])], 8.0, 0)
        spec = []
        for i in range(22):
            spec.append((c + rnd(-1, 1) * w * 0.42, rnd(0.05, 0.92) * h, 0.0, -rnd(5, 18), rnd(0.4, 1.0), int(rnd() < 0.5)))
        flecks(cv, spec)

    def draw(cv, k):
        """sparks that are drawn in to a point: their heads are at the inner end"""
        rnd = Rng(cv.seed)
        c = cv.w / 2
        spec = []
        for i in range((74, 52)[k]):
            a, q, ln = rnd(0, TAU), rnd(0.22, 0.97), rnd(6, 34)
            x, y = c + math.cos(a) * q * c, c + math.sin(a) * q * c
            b = a + 0.35
            ln = min(ln, q * c * 0.6)
            # from the head backwards: flecks() draws the thick end first
            spec.append((x - math.cos(b) * ln, y - math.sin(b) * ln, math.cos(b) * ln, math.sin(b) * ln, rnd(0.45, 1.3), int(rnd() < 0.5)))
        flecks(cv, spec, 2.6)

    def rise(cv, k):
        """long upright streaks: torn red bands and thin white-hot threads in them"""
        w, h = cv.w, cv.h
        rnd = Rng(cv.seed)
        x = value(cv.seed + 1, cv.x / 8.0, cv.y / 130.0) * 0.6 + value(cv.seed + 2, cv.x / 3.0, cv.y / 80.0) * 0.4
        u, t = np.abs(cv.x / w * 2 - 1), 1 - cv.y / h
        env = sstep(0.0, 0.06, t) * (1 - sstep(0.50, 0.98, t)) * np.clip(1.15 - u ** 1.5 * 1.15, 0, 1)
        f = sstep(0.42, 0.72, x) * env
        cv.grain(np.ones_like(f), np.clip(0.85 * f, 0, 0.8), np.clip(0.08 + 0.55 * f * x * (1.2 - 0.5 * t), 0, 1), low=0.12)
        lines = []
        for i in range((22, 16)[k]):
            x0, a, ln = w * (0.5 + 0.42 * rnd(-1, 1) * rnd(0.5, 1.0)), rnd(0.02, 0.50), rnd(0.22, 0.60)
            y0, y1 = h * (1 - a), h * max(0.02, 1 - a - ln)
            lines.append(([(x0, y0), (x0 + rnd(-1, 1), (y0 * 2 + y1) / 3), (x0 + rnd(-2, 2), y1)], [0.4, rnd(0.5, 1.5), 0.2]))
        hot(cv, lines, 3.6, 0, k=np.clip(1.2 - u ** 2, 0, 1))

    def slash(cv, k):
        """a straight cut seen from its side: a white lens with a red-hot glow and hair lines; 1 = thin, with lightning"""
        w, h, mid = cv.w, cv.h, cv.h / 2
        rnd = Rng(cv.seed)
        n = 24
        lens = [([(3 + (w - 6) * i / n, mid) for i in range(n + 1)], [max(0.2, (4.4, 1.2)[k] * (1 - abs(i / n * 2 - 1)) ** 0.62) for i in range(n + 1)])]
        hairs = []
        for _ in range((10, 6)[k]):
            y, a, ln = rnd(-0.30, 0.30) * h, rnd(0.08, 0.6), rnd(0.16, 0.34)
            hairs.append(([(a * w, mid + y), ((a + ln / 2) * w, mid + y * 0.95), ((a + ln) * w, mid + y * 0.9)], [0.2, 0.8, 0.2]))
        hot(cv, hairs, 2.6, 0, hottest=0.7)
        hot(cv, lens, (8.0, 4.5)[k], (9.0, 6.0)[k], 0.5)
        if k:
            hot(cv, [ln for i in range(2) for ln in tree(jag((w * (0.05 + 0.05 * i), mid), (w * (0.95 - 0.07 * i), mid), 0.05, rnd, 6), 1.1, 0.8, rnd, 4, 22, tips=0.13)], 3.4, 0)

    def scratch(cv, k):
        """sparks that the tip of the sword strikes from the floor: a small fountain; 1 = they scatter"""
        w, h = cv.w, cv.h
        rnd = Rng(cv.seed)
        cx, by = w / 2, h - 3.0
        f = np.clip(1 - np.hypot((cv.x - cx) / (w * 0.26), (cv.y - by) / (h * 0.42)), 0, 1) * sstep(0.0, 0.16, (h - cv.y) / h)
        cv.grain(np.ones_like(f), np.clip((1.0, 0.4)[k] * f ** 1.2, 0, 0.92), np.clip(0.14 + (1.0, 0.5)[k] * f, 0, 1), low=0.12)
        lines, spec = [], []
        for i in range((34, 12)[k]):
            a, far, p = rnd(-1, 1) * rnd(0.2, 0.95), h * (0.25 + 0.68 * rnd() ** 1.3), (0.0, rnd(0.25, 0.5))[k]
            wd = rnd(0.4, 1.2)
            q = [(cx + math.sin(a) * far * s * 0.9, by - math.cos(a) * far * s + 9 * s * s) for s in (p, p + (1 - p) * 0.35, 1)]
            lines.append((q, [wd, wd * 0.8, 0.15]))
        for i in range((22, 40)[k]):
            a, far = rnd(-1.0, 1.0), h * rnd(0.30, 0.97)
            spec.append((cx + math.sin(a) * far * 0.8, by - math.cos(a) * far * 0.95, math.sin(a) * 4, rnd(-4, 5), rnd(0.4, 0.95), int(rnd() < 0.6)))
        hot(cv, lines, 2.6, 0)
        flecks(cv, spec)

    def aura(cv, k):
        """the red light of the buff behind the body: a soft bloom as high as she is, tongues that leave it, sparks. The body hides its middle"""
        w, h = cv.w, cv.h
        b, c, foot = h / 2.7, w / 2, h - 6.0                # b = texels of one block
        x, t = (cv.x - c) / b, (foot - cv.y) / b
        n = value(cv.seed + 1, cv.x / 9.0, cv.y / 40.0) * 0.55 + value(cv.seed + 2, cv.x / 4.0, cv.y / 20.0) * 0.45
        d = np.hypot(x, t - np.clip(t, 0.35, 1.55)) - 0.20
        reach = (0.26 + 0.34 * sstep(0.30, 0.80, n)) * (1, 0.86)[k] * (0.75 + 0.25 * np.clip(t, 0, 1))
        f = np.clip(1 - np.maximum(d, 0) / reach, 0, 1) ** 1.2 * (0.55 + 0.7 * n) * sstep(0.0, 0.05, (h - cv.y) / h)
        cv.grain(np.ones_like(f), np.clip((1.0, 0.80)[k] * f, 0, 0.88), np.clip(0.05 + (0.62, 0.46)[k] * f, 0, 0.8), low=0.12)
        rnd = Rng(cv.seed)
        spec = []
        for i in range(30):
            x0, y0 = c + rnd(-1, 1) * w * 0.44, h * rnd(0.04, 0.86)
            spec.append((x0, y0, (x0 - c) * 0.05, -rnd(4, 14), rnd(0.35, 0.95), int(rnd() < 0.5)))
        flecks(cv, spec, 2.4)

    def heat(cv, k):
        """a tongue of red heat that leaves the body's edge: soft, broad at its foot, it leans and thins out as it climbs. 1 at its full height, 2 it has
        come off and tears"""
        w, h = cv.w, cv.h
        t = 1 - cv.y / h
        rnd = Rng(cv.seed)
        a, b, broad = ((0.03, 0.70, 15.0), (0.05, 0.95, 16.0), (0.24, 0.99, 13.0))[k]
        q = np.clip((t - a) / (b - a), 0, 1)
        ph, lean = rnd(0, TAU), rnd(-5, 5)
        n = value(cv.seed + 1, cv.x / 9.0, cv.y / 26.0) * 0.6 + value(cv.seed + 2, cv.x / 4.0, cv.y / 11.0) * 0.4
        mid = w * 0.5 + np.sin(q * 4.4 + ph) * (2 + 7 * q) + lean * q
        half = broad * np.sin(np.pi * np.clip(q, 0.0, 1.0) ** 0.62) ** 0.8 * (0.45 + 0.9 * n)
        f = np.clip(1 - np.abs(cv.x - mid) / np.maximum(half, 0.4), 0, 1) ** 1.1 * ((t > a) & (t < b))
        if k == 2:
            f = f * sstep(0.36, 0.60, n)
        cv.grain(np.ones_like(f), np.clip((0.78, 0.66, 0.46)[k] * f, 0, 0.72), np.clip(0.10 + (0.62, 0.52, 0.34)[k] * f, 0, 0.72), low=0.12)
        flecks(cv, [(w * rnd(0.2, 0.8), h * rnd(0.05, 0.7), rnd(-1, 1), -rnd(2, 6), rnd(0.3, 0.6), int(rnd() < 0.4)) for _ in range((3, 6, 5)[k])], 2.0)

    def glint(cv):
        """one crackle of the super armour, red-hot: a short hard bolt with a spark to each side. Its skin has a hard edge: a faint one would stand as a
        dark fringe before an effect that is drawn after it"""
        rnd = Rng(cv.seed)
        w, h = cv.w, cv.h
        pts = jag((w * rnd(0.36, 0.64), h - 5), (w * rnd(0.36, 0.64), 5), 0.21, rnd, 4)
        n, d = len(pts) - 1, 1 if rnd() < 0.5 else -1
        lines = [(pts, [0.3 + 1.7 * math.sin(math.pi * i / n) ** 0.7 for i in range(n + 1)])]
        for i in (0.26, 0.62):
            x, y = pts[int(i * n)]
            d = -d
            q = jag((x, y), (x + d * rnd(0.2, 0.34) * w, y + rnd(-0.2, 0.2) * h), 0.16, rnd, 3)
            lines.append((q, [1.2 * (1 - j / (len(q) - 1)) + 0.2 for j in range(len(q))]))
        sd, _ = field(cv, lines, 5)
        cv.over(np.clip(2.0 - sd, 0, 1), 0.34)
        cv.over(np.clip(0.6 - sd, 0, 1), 1.0)

    def of(ramp, f, *a, **k):
        def g(cv):
            cv.ramp = ramp
            f(cv, *a, **k)
        return g
    return {
        'r_arc_hot': of(HOT, band, 4.2, 5.0, 16.0, 0.50, 0.62, 13, 0.7, 0.050),
        'r_arc_wide': of(HOT, band, 7.4, 8.0, 30.0, 0.50, 0.62, 13, 0.7, 0.045), 'r_arc_thin': of(HOT, thin),
        'r_cres_0': of(HOT, cres, 0), 'r_cres_1': of(HOT, cres, 1),
        'r_zap_0': of(HOT, zap, 3, 1.7, 3, 0.040), 'r_zap_1': of(HOT, zap, 3, 1.6, 3, 0.045), 'r_zap_2': of(HOT, zap, 2, 1.2, 3, 0.06, 7),
        **{f'r_wall_{k}': of(HOT, wall, k) for k in range(4)},
        'r_sweep': of(HOT, sweep, 140.0, 22.0, 20), 'r_whirl_0': of(HOT, whirl, 0), 'r_whirl_1': of(HOT, whirl, 1), 'r_ring_0': of(RED, ringred, 0), 'r_ring_1': of(RED, ringred, 1),
        'r_disc_0': of(PALE, sweep, 300.0, 30.0), 'r_disc_1': of(PALE, disc, 0), 'r_disc_2': of(PALE, disc, 1), 'r_pale_0': of(PALE, pale, 0), 'r_pale_1': of(PALE, pale, 1),
        'r_floor': of(HOT, floor_glow, 0), 'r_glow': of(RED, floor_glow, 1), 'r_fan': of(RED, fan), 'r_shock': of(HOT, shock),
        **{f'r_crack_{k}': of(RED, crack, k) for k in range(4)}, 'r_net_0': of(RED, net, 0), 'r_net_1': of(RED, net, 1),
        'r_flare': of(RED, flare), 'r_star_0': of(HOT, star, 0), 'r_star_1': of(HOT, star, 1),
        **{f'r_blast_{k}': of(RED, blast, k) for k in range(3)},
        'r_crown_0': of(HOT, crown, 0), 'r_crown_1': of(HOT, crown, 1), 'r_flame_0': of(HOT, flame), 'r_flame_1': of(HOT, flame),
        'r_bolt_0': of(RED, bolt), 'r_bolt_1': of(RED, bolt),
        'r_ember_0': of(HOT, ember, 0), 'r_ember_1': of(HOT, ember, 1), 'r_chip_0': of(HOT, chip, 0), 'r_chip_1': of(HOT, chip, 1),
        **{f'r_smoke_{k}': of(SMOKE, smoke, k) for k in range(3)},
        'r_blade_0': of(HOT, blade), 'r_blade_1': of(HOT, blade), 'r_beam_0': of(RED, beam), 'r_beam_1': of(RED, beam),
        'r_draw_0': of(HOT, draw, 0), 'r_draw_1': of(HOT, draw, 1), 'r_rise_0': of(RED, rise, 0), 'r_rise_1': of(RED, rise, 1),
        'r_slash_0': of(RED, slash, 0), 'r_slash_1': of(RED, slash, 1), 'r_scr_0': of(HOT, scratch, 0), 'r_scr_1': of(HOT, scratch, 1),
        'r_aura_0': of(RED, aura, 0), 'r_aura_1': of(RED, aura, 1), **{f'r_heat_{k}': of(RED, heat, k) for k in range(3)},
        'r_glint_0': of(RED, glint), 'r_glint_1': of(RED, glint),
    }


# ------------------------------------------------------------------------------------------------- cards
def shapes(G):
    """the shapes that only the burst skills need: a card that turns and climbs, the ring with its upright pieces"""
    class Moving(G.Card):
        """a card with a list of motions: moves = [(age, ticks, {'size': s, 'at': place, 'turn': (axis, degrees), 'lift': blocks})], one after
        the other. 'at' and 'turn' are for cards that are fixed to the body's axes (the turns add up; the client turns the short way round,
        so one motion stays under 180 degrees), 'lift' is for those that face the camera: they climb without leaving their entity.
        lift = the height at which it begins. near = how many blocks a card that faces the camera stands before its own place, on the
        side of the camera, wherever that is: cards that lie over each other get one place and rising values in the order of the list"""

        def __init__(self, tl, *a, moves=(), lift=0.0, near=0.0, **kw):
            super().__init__(tl, *a, **kw)
            self.moves, self.lift, self.near = list(moves), lift, near
            assert self.bb or not near, tl
            for g in self.moves:
                assert all(not (g[0] < a < g[0] + g[1]) or f is None for a, f in tl), f'{tl}: a frame inside the motion {g}'
                assert abs(g[2].get('turn', (0, 0))[1]) < 180 and ('at' not in g[2] or not self.bb), g
            assert all(x[0] + x[1] <= y[0] for x, y in zip(self.moves, self.moves[1:])), f'{moves}: motions one after the other'

        def place(self, size=None, at=None):
            tr, q, s3 = super().place(size, at)
            return ((tr[0], tr[1] + self.lift, tr[2] + self.near) if self.bb else tr), q, s3

        def events(self):
            ev = {a: None if f is None else {'text': G.comp(f, self.tint)} for a, f in self.tl[1:]}
            keep, size, at = (self.pr, self.pu, self.lift), self.size, self.at
            for a, dur, to in self.moves:
                size, at, self.lift = to.get('size', size), to.get('at', at), to.get('lift', self.lift)
                if 'turn' in to:
                    m = G.rot(*to['turn'])
                    self.pr, self.pu = G.mul(m, self.pr), G.mul(m, self.pu)
                tr, q, s3 = self.place(size, at)
                e = ev.setdefault(a, {})
                assert e is not None
                e['start_interpolation'], e['interpolation_duration'] = '0', str(dur)
                turned = f'left_rotation:{G.fl(q)},' if any('turn' in t for _, _, t in self.moves) else ''
                e['transformation'] = f'{{translation:{G.fl(tr)},{turned}scale:{G.fl(s3)}}}'
            self.pr, self.pu, self.lift = keep
            return tuple((a, None if e is None else '{' + ','.join(f'{k}:{v}' for k, v in e.items()) + '}') for a, e in sorted(ev.items()))

    def ring(tiles, at, radius, plane=G.ID):
        """quarter tiles whose line runs at `radius` blocks: [(azimuth at which the tile begins, frame list)]"""
        return G.swing(tiles, at, radius / R, plane)

    def disc(tl, at, radius, head, plane=G.ID, **kw):
        """a full disc that lies in the plane, its line at `radius` blocks, the picture's right at the azimuth `head`"""
        n = next(f for _, f in tl if f).split()[0]
        return Moving(tl, at, radius * 2 / RD / G.GLYPHS[n][2], G.mul(plane, G.az(head)), G.mul(plane, G.az(head + 90)), **kw)

    def walls(pieces, up, radius, tall, to=()):
        """the ring as it is seen from inside: upright pieces that look at the middle, edge to edge all the way round. pieces = [(azimuth, frame
        list)], one for every equal share of the circle; up = the height of the white line (LINE = its place in the picture); tall = the height of
        the pieces in blocks, to = [(age, ticks, tall)]: all pieces together, about the white line"""
        half = math.pi / len(pieces)
        rr = radius * (1 + math.cos(half)) / 2                              # the ring's line runs through between corners and middles
        out = []
        for m, tl in pieces:
            w, h, b = G.GLYPHS[next(f for _, f in tl if f).split()[0]]
            d = G.az(m)
            s = 2 * rr * math.tan(half) * 1.008 / (w / h * b)               # a hair wider than its share: no crack between two pieces

            def z(t):
                return {'size': (s, t / b, s), 'at': (d[0] * rr, up - (0.5 - LINE) * t, d[2] * rr)}
            out.append(Moving(tl, z(tall)['at'], z(tall)['size'], G.az(m - 90), G.UP, moves=[(a, n, z(t)) for a, n, t in to]))
        return out

    def spark(tl, at, size, roll=0.0, to=(), wide=1.0, **kw):
        """a card that faces the camera; size = its height in blocks. to = [(age, ticks, size[, lift])]. It turns to the camera about the vertical
        like the pillars: cards that lie one behind the other stay parallel and never cut into each other, however the camera looks down"""
        b = G.GLYPHS[next(f for _, f in tl if f).split()[0]][2]

        def z(x):
            return (x / b * wide, x / b, x / b)
        return Moving(tl, at, z(size), bb='vertical', roll=roll, moves=[(a, d, dict(zip(('size', 'lift'), (z(x), *l)))) for a, d, x, *l in to], **kw)

    def pillar(tl, at, size, wide=1.0, to=(), lift=0.0, **kw):
        """an upright card that turns to the camera about the vertical; at = its foot, size = its height in blocks. to = [(age, ticks, size, wide[, lift])]"""
        b = G.GLYPHS[next(f for _, f in tl if f).split()[0]][2]

        def z(h, w):
            return (h / b if w is None else w / b, h / b, h / b)
        return Moving(tl, at, z(size, size * wide), bb='vertical', foot=True, lift=lift,
                      moves=[(a, d, dict(zip(('size', 'lift'), (z(h, h * w), *l)))) for a, d, h, w, *l in to], **kw)
    return Moving, ring, disc, walls, spark, pillar


def design(G):
    T, UP, FWD, LEFT, fx, snd, floor = G.T, G.UP, G.FWD, G.LEFT, G.fx, G.snd, G.floor
    Moving, ring, disc, walls, spark, pillar = shapes(G)
    F = 0.62                                          # height of the floor cards: on the reeds' tips (MARK_H of tools/mboss_scarlet/api.py)

    def ember(at, spread, scale, count, speed=0.0):
        """a few glowing specks (they die within a second)"""
        return G.dust(at, spread, scale, count, speed, (1.0, 0.36, 0.20))

    def wash(tl, at, size, *to):
        """red light on the floor; size in blocks, to = (age, ticks, size). It dies out by drawing in"""
        b = G.GLYPHS[next(f for _, f in tl if f).split()[0]][2]
        return Moving(tl, at, size / b, G.RIGHT, FWD, moves=[(a, d, {'size': x / b}) for a, d, x in to])

    def blade(guard, tip, a0, a1, then=(), third=145, **kw):
        """the blade in flames while a pose is held, from age a0 to a1: three cards about it, so that a camera on any side sees the face of one
        (third = the roll of the last one: for a blade that lies level it goes on over the top, since no camera looks up from the floor).
        then = [(guard, tip)]: the poses after it, one a tick. The flames go along with the sword and are gone with the last one"""
        poses = [(guard, tip), *then]
        mid = [tuple((a + b) / 2 for a, b in zip(*p)) for p in poses]
        way = [tuple((b - a) / math.dist(*p) for a, b in zip(*p)) for p in poses]
        moves = []
        for i, (u, v) in enumerate(zip(way, way[1:])):                  # the shortest turn from one direction of the blade to the next
            axis = G.cross(u, v)
            sin = math.hypot(*axis)
            moves.append((a1 + i, 1, {'at': mid[i + 1], 'turn': (tuple(x / sin for x in axis), math.degrees(math.atan2(sin, sum(a * b for a, b in zip(u, v)))))}))
        out = []
        for k, (roll, thick) in enumerate(((0, 1.5), (-70, 1.2), (third, 1.4))):
            seq = [x for i, a in enumerate(range(a0, a1 + len(then), 2)) for x in (a, f'r_blade_{(i + k) % 2}')]
            tl = T(*([0, ''] if a0 else []), *seq, a1 + len(then))
            c = G.on_blade(tl, guard, tip, roll, thick)
            out.append(Moving(tl, c.at, c.size, c.pr, c.pu, moves=moves, **kw))
        return out

    # ---- 퍼니싱 엣지
    low = (-0.50, 0.80, 0.10), (-1.53, 0.61, 0.85)
    drawn = [((-0.86, 0.55, -0.09), (-1.94, 0.38, 0.39)), ((-0.96, 0.59, 0.37), (-2.14, 0.53, 0.45)), ((-0.52, 0.74, 0.60), (-1.70, 0.77, 0.46)),
             ((-0.14, 0.74, 0.43), (-1.33, 0.74, 0.55))]          # the sword in the ticks 9 to 12, as she draws it back
    fx('b1_w', '퍼니싱 엣지의 시작(1): 붉은 불티가 칼자루로 모이고, 칼이 타오르고(3 ~ 12, 뒤로 당기는 칼을 따라간다), 칼자루의 붉은 별빛과 길게 누운 빛줄기, 발밑에 번지는 붉은 빛.',
       [floor(T(0, 'r_floor', 9), (-0.4, F, 0.3), 2.4, grow=(1, 7, 5.6 / 6)),
        spark(T(0, '', 3, 'r_ember_0', 8, 'r_ember_1', 11), (-0.9, 0.75, 0.4), 1.6, to=[(4, 4, 1.9, 0.3)]),
        spark(T(0, 'r_draw_0', 4, 'r_draw_1', 8), low[0], 3.2, to=[(1, 3, 1.5), (4, 1, 3.0), (5, 3, 0.9)]),
        *blade(*low, 2, 8, drawn, third=-140),
        spark(T(0, '', 2, 'r_flare', 7), (-0.52, 0.80, 0.02), 0.9, -3, to=[(3, 2, 2.0), (5, 2, 1.1)])],
       sounds=[snd('block.respawn_anchor.charge', 0.45, 1.3), snd('item.firecharge.use', 0.35, 0.7), snd('block.beacon.power_select', 0.3, 1.5),
               snd('entity.lightning_bolt.impact', 0.12, 1.7)])
    back = G.matmul(G.rot(FWD, 5), G.rot(LEFT, -9))
    fx('b1_s', '칼을 오른쪽 뒤로 당기는 주황 호(10): 시계 방향, 뒤로 갈수록 낮다.',
       [floor(T(0, 'r_floor', 3), (-0.9, F, 0.2), 4.2),
        *ring([(-125, T(0, 'r_cres_0', 2, 'r_cres_1', 3))], (0, 0.85, 0.1), 2.25, back),
        *ring([(-150, T(0, '', 1, 'r_cres_0', 2, 'r_cres_1', 3))], (0, 0.80, 0.1), 1.75, back),
        spark(T(0, 'r_chip_0', 2, 'r_chip_1', 3), (-1.5, 0.75, 0.6), 2.0)],
       sounds=[snd('entity.player.attack.sweep', 0.5, 0.6), snd('item.trident.riptide_1', 0.3, 1.2)])

    hot = ('r_arc_hot r_zap_0', 'r_arc_hot r_zap_1')
    wide = ('r_arc_wide r_zap_1', 'r_arc_wide r_zap_0')
    late = 'r_arc_wide r_zap_2'
    level = 0.85                                      # the height that the tip of the sword draws
    def piece(i):
        """one of the twelve upright pieces, counted from her right side round over the front. All of them stand at once, first as threads: a wall
        that is still open would show its cut-off ends. Then the band swells, in bulges that run on round the ring, and thins out; the threads
        that are left go out one after the other"""
        looks = {1: 3, 2: i % 2, 4: (2, 2, 0)[i % 3], 6: (2, 2, 1)[(i - 1) % 3], 8: (2, 1, 0)[(i - 2) % 3], 10: (2, 0, 1)[(i - 3) % 3], 12: i % 2, 17: 3}
        seq, last = [0, ''], None
        for age in sorted(looks):
            if looks[age] != last:
                last = looks[age]
                seq += [age, f'r_wall_{last}']
        return -90 + 30 * i, T(*seq, 19 + i // 3)

    fx('b1_h', '퍼니싱 엣지(13): 오른쪽에서 앞을 지나 왼쪽, 등 뒤로 한 바퀴 도는 큰 고리(둘레 5.5칸). 첫 틱은 칼끝이 그은 호 하나, 둘째 틱에 붉은 실로 이어지고 셋째 틱(15)에 '
       '흰 심지와 주황 빛의 띠로 닫힌다. 그 위를 번개가 탄다. 넓은 주황 띠로 굵어졌다가 '
       '25틱부터 얇아져 30틱에 붉은 실이 되고 32 ~ 35틱에 차례로 꺼진다(착지 전). 고리는 눈높이에서 선 하나로 눌리므로 안을 보는 세운 조각 열둘을 빙 둘러 겹친다: 어느 쪽에서 보아도 끊기지 않는다.',
       [wash(T(0, 'r_floor', 17), (0, F, 0.6), 9.0, (1, 3, 13.0), (12, 5, 6.0)),
        floor(T(0, 'r_shock', 4), (0, F + 0.02, 0), 3.4, grow=(1, 3, 11.0 / 4)),
        *walls([piece(i) for i in range(12)], level, 5.5, tall=2.4, to=[(12, 5, 1.0)]),
        *ring([(m, T(0, '', 2, hot[i % 2], 3, wide[i % 2], 5, wide[1 - i % 2], 7, late, 9, wide[i % 2], 11, late, 13, 'r_arc_hot', 15, 'r_arc_thin', 21))
               for i, m in enumerate((-105, -15, 75, 165))],
              (0, level, 0), 5.5),
        disc(T(0, '', 1, 'r_whirl_0', 5, 'r_whirl_1', 11), (0, 1.0, 0.3), 2.4, -60,
             moves=[(2, 3, {'turn': (UP, 150)}), (5, 3, {'turn': (UP, 110), 'size': 1.22}), (8, 3, {'turn': (UP, 70), 'size': 1.3})]),
        disc(T(0, 'r_sweep', 3), (0, level + 0.03, 0), 5.5, -20, moves=[(1, 1, {'turn': (UP, 120)}), (2, 1, {'turn': (UP, 120)})]),
        # (after the discs: the hit's star is drawn together with it, and its thin light would cut holes into them)
        spark(T(0, 'r_star_0', 1), (-1.3, level - 0.02, 4.8), 2.6, -78, wide=1.1),
        spark(T(0, '', 3, 'r_ember_0', 9, 'r_ember_1', 15), (0, 1.1, 1.9), 2.6, wide=2.3, to=[(4, 5, 2.9, 0.3), (9, 6, 3.2, 0.7)]),
        spark(T(0, '', 1, 'r_chip_0', 5, 'r_chip_1', 10), (0, 0.95, 1.5), 2.6, wide=1.8, to=[(2, 3, 3.1), (5, 5, 3.6)])],
       sounds=[snd('entity.player.attack.strong', 1.6, 0.6), snd('entity.player.attack.sweep', 1, 0.5), snd('entity.ravager.step', 0.6, 0.7),
               snd('item.trident.thunder', 0.55, 1.2), snd('item.trident.riptide_3', 0.6, 1.1), snd('entity.generic.explode', 0.4, 1.1),
               snd('entity.lightning_bolt.impact', 0.35, 1.3)])
    fx('b1_l', '퍼니싱 엣지의 착지(35): 낮은 먼지와 고리.',
       [floor(T(0, 'r_floor', 3), (0, F, 0), 2.6), floor(T(0, 'shock', 5), (0, F + 0.01, 0), 1.0, grow=(1, 4, 0.6), tint='#E8D8D4'),
        spark(T(0, 'r_smoke_1', 3, 'r_smoke_2', 6), (0, 0.32, 0.25), 0.8, to=[(1, 2, 1.1), (3, 3, 1.3)])],
       sounds=[snd('entity.generic.big_fall', 0.7, 0.9), snd('block.note_block.basedrum', 0.2, 0.6), snd('item.armor.equip_leather', 0.4, 1)])

    # ---- 라이징 브레이크
    fx('b2_w', '라이징 브레이크의 시작(1): 웅크린 발밑의 붉은 빛과 모여드는 불티.',
       [floor(T(0, 'r_floor', 2), (0, F, 0.1), 3.0), spark(T(0, 'r_draw_0', 2), (0, 0.6, 0.1), 2.6, to=[(1, 1, 1.2)])],
       sounds=[snd('item.armor.equip_leather', 0.5, 0.8), snd('block.respawn_anchor.charge', 0.35, 1.5), snd('entity.player.attack.sweep', 0.25, 1.5)])
    fx('b2_j', '발을 구른 바닥(3): 그녀가 떠난 자리에 남는 불길과 금, 퍼지는 고리, 위로 솟는 붉은 줄기, 떠오르는 불티.',
       [floor(T(0, 'r_glow', 2, 'r_floor', 9), (0, F, 0), 6.5),
        floor(T(0, 'r_net_0', 5, 'r_net_1', 13), (0, F + 0.02, 0), 3.4, 20),
        floor(T(0, 'r_shock', 5), (0, F + 0.04, 0), 1.6, grow=(1, 4, 6.2 / 4)),
        # (all at the place she leaves, one behind the other as the camera sees them: the great flames behind her, the small one before her feet)
        spark(T(0, '', 1, 'r_smoke_0', 4, 'r_smoke_1', 8, 'r_smoke_2', 12), (0.2, 0.6, 0), 1.2, to=[(2, 2, 1.6), (4, 4, 2.0), (8, 4, 2.3)], near=-1.2),
        pillar(T(0, 'r_flame_1', 2, 'r_flame_0', 4), (0, 0, 0), 1.9, 1.0, near=-0.45),
        pillar(T(0, 'r_rise_0', 2, 'r_rise_1', 4, 'r_rise_0', 6), (0, 0, 0), 3.0, 1.0, to=[(1, 1, 5.5, 0.8), (4, 2, 6.0, 0.5, 1.5)], near=-0.35),
        pillar(T(0, 'r_crown_0', 1, 'r_crown_1', 4), (0, 0, 0), 2.0, 1.0, to=[(1, 3, 2.6, 1.0)], near=-0.20),
        spark(T(0, '', 1, 'r_ember_0', 7, 'r_ember_1', 14), (0, 1.1, 0), 2.6, to=[(2, 5, 3.2, 0.9), (7, 7, 3.6, 1.8)], near=-0.10),
        pillar(T(0, 'r_flame_0', 1, 'r_flame_1', 3), (0, 0, 0), 1.0, 1.0, near=0.4)],
       particles=[ember((0, 0.3, 0), (0.6, 0.2, 0.6), 1.0, 14, 0.1)],
       sounds=[snd('entity.breeze.jump', 0.5, 0.8), snd('entity.generic.explode', 0.4, 1.2), snd('entity.ravager.step', 0.55, 0.8),
               snd('item.firecharge.use', 0.5, 0.6), snd('item.trident.riptide_2', 0.45, 1.2), snd('entity.player.attack.strong', 1, 0.7)])
    held = (-0.05, 1.20, 0.45), (-0.05, 2.45, 0.75)
    # (one place for all four, on the axis of the sword, each a little nearer to the camera than the one before: whichever side she is seen from, the
    # beam hides the steel in it and the star's white heart hides the foot of the beam)
    fx('b2_c', '공중에서 멈춘 동안(13 ~ 24): 곧게 세운 칼의 칼자루에서 자라는 붉은 별빛, 칼을 타고 하늘로 솟는 붉은 흰 빛기둥, 빨려드는 불티. 별빛은 등 뒤에서도 보이게 몸보다 크다.',
       [pillar(T(0, '', 1, 'r_beam_0', 3, 'r_beam_1', 5, 'r_beam_0', 7, 'r_beam_1', 9, 'r_beam_0', 12), (-0.05, 1.15, 0.60), 1.2, 0.5,
               to=[(1, 2, 4.8, 0.36), (3, 2, 5.4, 0.42), (5, 2, 5.8, 0.46), (9, 3, 6.0, 0.14)], near=0.21),
        *blade(*held, 0, 12),
        spark(T(0, '', 4, 'r_draw_1', 9), (-0.05, 1.45, 0.60), 4.2, 50, to=[(5, 4, 1.2)], near=0.24),
        spark(T(0, 'r_draw_0', 5), (-0.05, 1.45, 0.60), 4.4, 0, to=[(1, 4, 1.3)], near=0.27),
        spark(T(0, 'r_flare', 11), (-0.05, 1.20, 0.60), 1.0, 0, to=[(1, 3, 3.0), (4, 4, 4.0), (8, 3, 1.5)], near=0.30)],
       sounds=[snd('block.respawn_anchor.charge', 0.5, 0.9), snd('block.beacon.power_select', 0.45, 1.1), snd('item.trident.thunder', 0.3, 1.8),
               snd('entity.lightning_bolt.impact', 0.2, 1.6), snd('item.firecharge.use', 0.35, 0.6)])

    # the cut that comes down: from behind on her right over her head to her hands in front. An upright disc that is turned so that a camera behind
    # her sees its face; its front end lies where the tip of the sword really is. Angles in it: 0 = ahead, 90 = above, 180 = behind
    side = G.az(32)
    down = G.mul(G.rot(UP, 32 + 90), FWD)               # the axis of the turn: the cut runs over from behind to the front

    def run(deg):
        """the direction in the disc"""
        c, s = math.cos(math.radians(deg)), math.sin(math.radians(deg))
        return tuple(side[i] * c + UP[i] * s for i in range(3))
    # (age, where the tip of the sword is at the end of that tick, how far the crescent has grown, its middle)
    way = [(3, 140, 0.42, (0.26, 2.20, -0.89)), (4, 124, 0.66, (0.29, 1.93, -0.34)), (5, 94, 0.88, (-0.07, 1.44, 0.10)), (6, 43, 1.0, (-0.87, 1.29, 0.27)),
           (7, -8, 1.0, (-1.05, 1.37, 0.56))]

    def crescent(tl, size, far, **kw):
        """the crescent on that way; far = its face looks to her right and ahead, for a camera on that side (its picture runs the other way round)"""
        _, t0, z0, c0 = way[0]
        moves = [(a, 1, {'turn': (down, t1 - t), 'size': size * z, 'at': c}) for (_, t1, _, _), (a, t, z, c) in zip(way, way[1:])]
        return Moving(tl, c0, size * z0, run(t0), run(t0 + 90 if far else t0 - 90), moves=moves, ride=True, **kw)
    behind = (-0.10, 1.93, -0.29), (-0.06, 2.63, -1.24)
    fx('b2_f', '내려오는 칼(26, 바닥 위 5칸에서). 모두 몸과 함께 내려온다: 등 뒤로 젖힌 칼의 불길(28 ~ 29), 거기서 자라 오른쪽 뒤에서 머리 위를 지나 두 손 앞으로 떨어지는 주황 초승달(29 ~ 33). '
       '착지(34) 전에 모두 사라진다.',
       [*blade(*behind, 2, 4, ride=True),
        crescent(T(0, '', 3, 'r_cres_0', 7, 'r_cres_1', 8), 1.9 / R / 5, True, corner=True),
        crescent(T(0, '', 3, 'r_sweep', 8), 1.9 * 2 / RD / 5, False)],
       sounds=[snd('item.trident.riptide_3', 0.6, 1.4), snd('entity.player.attack.sweep', 0.7, 0.5), snd('entity.breeze.shoot', 0.5, 0.8), snd('item.firecharge.use', 0.4, 0.5)])

    fx('b2_h', '라이징 브레이크의 충격파(34): 칼끝(앞 1.9칸)의 흰 섬광과 사방으로 뻗는 빛, 발 앞 1.3칸을 가운데로 둘레 5칸에 퍼지는 고리, 갈라져 희게 달아오른 바닥, '
       '서는 번개, 솟는 불티와 먼지. 가장 무거운 한 방이다.',
       [wash(T(0, 'r_glow', 3, 'r_floor', 14), (0, F, 1.5), 13.0, (8, 6, 7.0)),
        floor(T(0, 'r_fan', 3), (0, F + 0.02, 1.7), 9.0, grow=(1, 2, 13.5 / 6)),
        floor(T(0, 'r_net_0', 9, 'r_net_1', 18), (0, F + 0.04, 1.9), 4.6, 40),
        floor(T(0, '', 1, 'r_crack_0', 2, 'r_crack_1', 7, 'r_crack_2', 12, 'r_crack_3', 17), (0, F + 0.06, 1.3), 12.0),
        floor(T(0, 'r_shock', 6), (0, F + 0.08, 1.3), 3.4, grow=(1, 5, 13.0 / 4)),
        pillar(T(0, '', 1, 'r_bolt_0', 2, 'r_bolt_1', 4, 'r_bolt_0', 5), (0.7, 0, 5.4), 5.2, 1.0),
        pillar(T(0, '', 3, 'r_bolt_1', 4, 'r_bolt_0', 6, 'r_bolt_1', 7), (2.9, 0, 3.6), 5.0, 1.0),
        pillar(T(0, 'r_bolt_1', 2, 'r_bolt_0', 4), (-2.7, 0, 3.2), 5.2, 1.0),
        spark(T(0, '', 1, 'r_smoke_0', 6, 'r_smoke_1', 11, 'r_smoke_2', 17), (0.3, 1.0, 4.2), 2.4, to=[(2, 4, 3.4), (6, 5, 4.2), (11, 6, 4.8)]),
        spark(T(0, '', 2, 'r_smoke_0', 6, 'r_smoke_1', 11, 'r_smoke_2', 16), (2.6, 0.7, 2.8), 1.6, to=[(3, 3, 2.3), (6, 5, 2.8), (11, 5, 3.2)]),
        spark(T(0, '', 2, 'r_smoke_0', 6, 'r_smoke_1', 11, 'r_smoke_2', 16), (-2.7, 0.7, 2.6), 1.6, to=[(3, 3, 2.3), (6, 5, 2.8), (11, 5, 3.2)]),
        pillar(T(0, 'r_rise_0', 2, 'r_rise_1', 5), (0, 0, 1.9), 5.0, 1.2, to=[(2, 3, 6.5, 0.8)]),
        pillar(T(0, 'r_crown_0', 2, 'r_crown_1', 5), (0, 0, 1.9), 2.6, 1.0, to=[(2, 3, 3.6, 1.0)], near=0.1),
        spark(T(0, 'r_blast_0', 1, 'r_blast_1', 3, 'r_blast_2', 6), (0, 1.1, 1.9), 7.5, near=0.5),
        spark(T(0, '', 3, 'r_chip_0', 7, 'r_chip_1', 13), (0, 1.4, 1.9), 5.2, to=[(4, 3, 6.4, 0.3), (7, 6, 7.4, 0.2)], near=0.6),
        spark(T(0, '', 3, 'r_ember_0', 9, 'r_ember_1', 18), (0.1, 1.5, 1.9), 4.8, to=[(4, 5, 5.4, 0.9), (9, 9, 6.0, 2.0)], near=0.7),
        spark(T(0, '', 4, 'r_ember_0', 11, 'r_ember_1', 19), (-0.3, 1.1, 0.7), 3.4, 180, to=[(5, 6, 3.8, 0.7), (11, 8, 4.2, 1.6)])],
       particles=G.flakes(ember((0, 0.4, 1.9), (1.6, 0.4, 1.6), 1.3, 40, 0.2),
                          'particle minecraft:block{block_state:"minecraft:pink_petals"} ^ ^0.3 ^1.9 1.2 0.3 1.2 0.35 60 force @a[tag=player]'),
       sounds=[snd('entity.generic.explode', 0.6, 0.8), snd('entity.ravager.step', 0.9, 0.6), snd('item.mace.smash_ground_heavy', 0.7, 0.8),
               snd('item.trident.thunder', 0.8, 0.9), snd('block.anvil.land', 0.5, 0.6), snd('entity.player.attack.strong', 1.8, 0.5),
               snd('entity.lightning_bolt.impact', 0.5, 1.1), snd('entity.generic.big_fall', 0.8, 0.7)])

    # ---- 오버 드라이브
    fx('b3_w', '오버 드라이브의 시작(1): 칼을 쥔 손의 짧은 섬광. 셋째 틱에는 앞으로 나오는 손을 따라 옮겨 간다.',
       [floor(T(0, 'r_floor', 2), (-0.3, F, 0), 2.8), spark(T(0, 'r_flare', 2), (-0.82, 0.77, -0.51), 0.8, 0, to=[(1, 1, 1.1)], near=0.08),
        spark(T(0, '', 2, 'r_flare', 3), (-0.70, 1.08, 0.18), 1.3, 0, near=0.08)],
       sounds=[snd('item.armor.equip_chain', 0.35, 1.6), snd('block.respawn_anchor.charge', 0.3, 1.8), snd('entity.player.attack.sweep', 0.3, 1.7)])
    tilt = G.matmul(G.rot(FWD, 4), G.rot(LEFT, 9))      # the back a little higher: from behind, the whole disc is seen and not only its far half

    def loop(tl, side, head, *turns):
        """a red ring round her that leans to a side (1 = the left side is up, -1 = the right side); its thick part runs round in it: from the
        azimuth `head` on, turns = (age, ticks, degrees)"""
        plane = G.matmul(G.rot(FWD, 17 * side), G.rot(LEFT, 9))
        return disc(tl, (0, 1.28, 0.1), 2.05, head, plane, moves=[(a, d, {'turn': (G.mul(plane, UP), deg)}) for a, d, deg in turns])
    fx('b3_h', '오버 드라이브(4): 오른쪽 뒤에서 앞을 지나 왼쪽으로 도는 흰 초승달(둘레 4.2칸), 6틱에 닫히는 얇은 고리와 몸을 두른 흰 원반. 6틱부터 서로 반대로 기운 붉은 고리 둘이 X 로 엇갈려 돈다. '
       '14틱에 모두 사라진다.',
       [floor(T(0, '', 1, 'r_floor', 6), (0, F, 0.4), 5.0),
        *ring([(a, T(0, '', 2, 'r_disc_1', 3, 'r_disc_2', 5)) for a in (-105, -195, -15, 75)], (0, 1.0, 0), 4.2),
        disc(T(0, 'r_disc_0', 2), (0, 1.02, 0), 4.2, -15, moves=[(1, 1, {'turn': (UP, 130)})]),
        disc(T(0, '', 1, 'r_pale_0', 5, 'r_pale_1', 8), (0, 1.02, 0.05), 1.6, 0, tilt, moves=[(2, 2, {'size': 1.85 * 2 / RD / 5}), (5, 3, {'size': 1.95 * 2 / RD / 5})]),
        loop(T(0, '', 2, 'r_ring_0', 5, 'r_ring_1', 6), 1, 60, (3, 2, 45), (5, 1, 40)),
        loop(T(0, '', 4, 'r_ring_1', 5, 'r_ring_0', 7, 'r_ring_1', 9), -1, 215, (5, 2, 45), (7, 2, 35)),
        spark(T(0, '', 1, 'r_chip_0', 4, 'r_chip_1', 10), (0, 0.9, 1.1), 2.2, wide=1.6, to=[(2, 2, 2.7), (4, 6, 3.3)])],
       sounds=[snd('entity.player.attack.strong', 1.3, 0.9), snd('entity.player.attack.sweep', 1, 0.75), snd('entity.ravager.step', 0.4, 0.95),
               snd('item.trident.riptide_2', 0.5, 1.5), snd('item.trident.thunder', 0.3, 1.7)])

    def spot(a, r, h, a0):
        """a fountain of sparks where the tip has run over the floor: azimuth, distance, height, the age at which it springs up"""
        d = G.az(a)
        return pillar(T(*([0, ''] if a0 else []), a0, 'r_scr_0', a0 + 2, 'r_scr_1', a0 + 5), (d[0] * r, 0.02, d[2] * r), h, 1.0, to=[(a0 + 2, 3, h * 1.25, 1.0)])
    fx('b3_l', '칼끝이 오른쪽 바닥을 긁는 불티(13): 앞에서 뒤로 이어지는 작은 불꽃 다섯과 바닥을 스치는 주황 자취.',
       [floor(T(0, 'r_floor', 5), (-1.2, F - 0.01, 0.6), 3.4),
        *ring([(-68, T(0, 'r_cres_0', 2, 'r_cres_1', 5))], (0, F + 0.01, 0), 1.7),
        spot(-22, 1.75, 0.9, 0), spot(-45, 1.70, 1.25, 0), spot(-66, 1.65, 1.05, 1), spot(-90, 1.6, 1.2, 2), spot(-115, 1.5, 0.9, 3)],
       sounds=[snd('block.grindstone.use', 0.35, 1.7), snd('item.trident.hit_ground', 0.4, 1.4), snd('entity.player.attack.sweep', 0.4, 1.2)])
    raised = (-0.70, 1.80, 0.15), (-0.95, 0.56, -0.05)
    fx('b3_g', '버프를 두름(16): 몸 둘레에서 터졌다가 몸으로 빨려드는 붉은 빛, 발밑에서 퍼지는 고리, 타오르는 칼, 솟는 불티.',
       [wash(T(0, 'r_floor', 9), (0, F + 0.03, 0), 2.8, (1, 3, 5.4), (4, 5, 1.4)),
        floor(T(0, 'r_shock', 5), (0, F + 0.05, 0), 1.2, grow=(1, 4, 5.4 / 4)),
        spark(T(0, 'r_flare', 3), (0, 1.15, 0), 1.4, 0, to=[(1, 2, 2.4)], near=-0.30),
        pillar(T(0, 'r_aura_0', 2, 'r_aura_1', 4, 'r_aura_0', 5, 'r_aura_1', 9), (0, 0, 0), 2.2, 1.0, to=[(1, 1, 2.75, 1.45), (2, 2, 2.6, 1.25), (5, 4, 2.0, 0.7)],
               near=-0.22),
        *blade(*raised, 0, 6),
        spark(T(0, '', 1, 'r_ember_0', 7, 'r_ember_1', 14), (0, 1.0, 0), 2.2, wide=1.3, to=[(2, 5, 2.6, 0.4), (7, 7, 3.0, 1.0)], near=-0.10)],
       particles=[ember((0, 0.9, 0), (0.4, 0.5, 0.4), 0.8, 14, 0.1)],
       sounds=[snd('entity.generic.explode', 0.3, 1.4), snd('block.respawn_anchor.charge', 0.6, 0.8), snd('item.firecharge.use', 0.6, 0.6),
               snd('entity.ravager.step', 0.45, 0.8), snd('block.beacon.activate', 0.4, 1.4)])

    # 버프 동안: 네 모습을 돌아가며
    def heat(a):
        return T(*([0, ''] if a else []), a, 'r_heat_0', a + 2, 'r_heat_1', a + 5, 'r_heat_2', a + 8)

    def wisp(l, u, f, h, a=0):
        """a wisp that leaves the edge of her outline and climbs, l and f as the camera sees her: from every side it stands beside her and never
        before her body. It goes with her when she runs"""
        return pillar(heat(a), (l, u, f), h, 1.0, to=[(a + 2, 3, h * 1.15, 1.0, 0.18), (a + 5, 3, h * 1.2, 1.0, 0.42)], ride=True)

    def tongue(l, u, f, h, a=0):
        """the same on the sword, whose place does not turn with the camera: two cards back to back, one for a camera behind her, one for one ahead"""
        b = G.GLYPHS['r_heat_0'][2]
        return [Moving(heat(a), (l, u, f), h / b, right, UP, foot=True, ride=True,
                       moves=[(a + 2, 3, {'size': h * 1.15 / b, 'at': (l, u + 0.18, f)}), (a + 5, 3, {'size': h * 1.2 / b, 'at': (l, u + 0.42, f)})])
                for right in (G.RIGHT, LEFT)]
    looks = [((0.46, 0.45, 0.05, 0.85), (-0.46, 1.00, 0.0, 0.75)), ((-0.46, 0.25, 0.05, 0.80), (0.44, 1.05, -0.02, 0.78)),
             ((0.46, 0.15, 0.0, 0.80), (-0.34, 1.35, 0.05, 0.70)), ((-0.46, 0.55, 0.0, 0.85), (0.34, 1.35, 0.05, 0.72))]
    n = len(looks)
    fx('od', '오버 드라이브 동안 10틱마다: 몸 가장자리에서 피어오르는 옅은 붉은 기운(네 모습을 돌아가며), 칼을 손에 들고 서거나 달릴 때는 칼에서도 한 줄기. 몸 앞뒤에는 두지 않는다.',
       after=['scoreboard players add #od skF 1', f'execute unless score #od skF matches 1..{n} run scoreboard players set #od skF 1',
              *[f'execute if score #od skF matches {i} run function {G.FN}/g/od_{i}' for i in range(1, n + 1)],
              f'execute if score @s pmClip matches 0 if score @s pmLoc matches 0..1 unless score @s pmSheath matches 1 run function {G.FN}/g/od_b'])
    for i, ((l, u, f, h), (l2, u2, f2, h2)) in enumerate(looks, 1):
        fx(f'g/od_{i}', f'오버 드라이브의 기운 {i}: 몸 가장자리의 두 줄기. 둘째는 다섯 틱 뒤에 피어 다음 박자까지 이어진다(한꺼번에 깜빡이지 않게).', [wisp(l, u, f, h), wisp(l2, u2, f2, h2, 5)])
    fx('g/od_b', '오버 드라이브의 기운: 늘어뜨린 칼의 날에서 피는 한 줄기(서거나 달리는 자세의 칼 자리. 공중이거나 칼이 등에 있으면 부르지 않는다).', tongue(-0.84, 0.94, 0.85, 0.7, 3))
    fx('od_off', '오버 드라이브가 끝난 틱: 남은 기운이 몸에서 흩어진다.',
       [spark(T(0, 'r_ember_1', 9), (0, 1.0, 0), 1.8, to=[(1, 8, 2.8, 0.7)], near=-0.05, ride=True), wisp(0.44, 0.7, 0.0, 0.9), wisp(-0.46, 0.9, 0.0, 0.9)],
       particles=[ember((0, 1.0, 0), (0.35, 0.5, 0.35), 0.6, 10)],
       sounds=[snd('block.respawn_anchor.deplete', 0.3, 1.5), snd('block.fire.extinguish', 0.15, 1.3)])

    # ---- 슈퍼아머 · 적에게
    fx('sa_on_r', '버스트의 슈퍼아머가 켜진 틱(붉은 쪽): 발밑에서 퍼지는 고리와 어깨 · 허리의 붉은 불티.',
       [floor(T(0, 'shock', 4), (0, F - 0.01, 0), 1.0, grow=(1, 3, 0.62), tint='#FF7048'),
        *G.crackles((0.52, 1.05, 0.0, 'r_glint_0', 0.62, 0), (-0.50, 1.25, -0.05, 'r_glint_1', 0.55, 0), (-0.58, 0.45, 0.05, 'r_glint_0', 0.5, 0), tint=G.WHITE)],
       sounds=[snd('block.respawn_anchor.charge', 0.22, 1.7)])
    fx('sa_off_r', '버스트의 슈퍼아머가 끝난 틱(붉은 쪽): 남은 빛 몇 점.', particles=[ember((0, 1.0, 0), (0.35, 0.5, 0.35), 0.5, 6)])
    fx('hit_5', '퍼니싱 엣지가 들어간 틱: 몸을 가로지른 붉은 흰 자국, 별빛과 조각.',
       [spark(T(0, 'r_star_0', 1, 'r_star_1', 4), (0, 0, 0), 2.6, 20), spark(T(0, '', 1, 'r_chip_0', 4, 'r_chip_1', 9), (0, 0, 0), 2.2, to=[(4, 5, 3.0)], near=0.03),
        spark(T(0, 'r_slash_0', 2, 'r_slash_1', 5), (0, 0.05, 0), 0.8, -6, near=0.06)],
       sounds=[snd('entity.player.attack.crit', 0.8, 0.8), snd('block.bone_block.hit', 0.6, 0.6), snd('entity.generic.explode', 0.2, 1.6)])
    fx('hit_6', '라이징 브레이크가 들어간 틱: 가장 큰 섬광, 위로 솟는 불티, 둔한 소리.',
       # (the star stands behind b2_h's flash: its orange light must not dull the white heart. Only pictures that b2_h shows after its flash or
       # not at all: an earlier one would cut its shape out of that flash)
       [spark(T(0, 'r_star_0', 2, 'r_star_1', 5), (0, 0, 0), 2.6, 10, to=[(2, 3, 3.8)], near=-0.35),
        spark(T(0, '', 3, 'r_chip_0', 6, 'r_chip_1', 12), (0, 0.2, 0), 3.0, to=[(6, 6, 3.8, 0.3)], near=0.3)],
       sounds=[snd('entity.player.attack.knockback', 0.9, 0.7), snd('block.bone_block.hit', 0.8, 0.5), snd('entity.generic.explode', 0.3, 1.2), snd('entity.player.attack.crit', 0.8, 0.6)])
    fx('hit_7', '오버 드라이브가 들어간 틱: 짧고 가벼운 별빛과 빗금.',
       [spark(T(0, 'r_star_0', 1, 'r_star_1', 3), (0, 0, 0), 2.0, 35), spark(T(0, '', 1, 'r_chip_0', 3, 'r_chip_1', 7), (0, 0, 0), 2.0, to=[(3, 4, 2.6)], near=0.03),
        spark(T(0, 'r_slash_0', 1, 'r_slash_1', 4), (0, 0.05, 0), 0.65, 18, near=0.06)],
       sounds=[snd('entity.player.attack.crit', 0.7, 1.05), snd('block.bone_block.hit', 0.5, 0.75)])
