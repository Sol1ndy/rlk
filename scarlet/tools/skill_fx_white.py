"""Burst skill 4 (템페스트): the white lines of light.

Imported by tools/build_skill_fx.py (the font, the cards, the functions), tools/skill_fx_paint.py's helpers paint the pictures. What a module gives:
  GLYPHS        name -> (width, height in texels, height in blocks at size 1); the names begin with 'w_'
  design(G)     G = the generator's module: G.fx(name, notes, cards, particles, sounds, before, after) for every function of the table in
                tools/dev/plan/split/skills.md 10.4, with G.Card, G.T, G.swing, G.upright, G.floor, G.thrust, G.on_blade, G.spark, G.pillar, G.facing ...
  painters(P)   P = tools/skill_fx_paint.py (needs numpy): name -> painter(canvas); canvas.ramp may be set to another colour ramp first
  SHOWS         what tools/dev/skfx_sheet.py shows: name -> ([(tick, function, who)], number of ticks)

The lines
  A line is a straight cut through the air from LINES: 29 of them in waves of 8, 7, 7 and 7. It is made of one to three ribbons (text
  displays with the same picture) that share its axis and look to different sides: a card is seen from its front only and has no
  thickness, and the player turns the camera round the body while the lines stand. ribbons() takes the places the camera can come to and
  gives each line as many as it needs: a line outside the cameras' circle is seen from one side only (one ribbon that looks inwards), one
  that passes near the body needs two or three. No line comes nearer than about a block to a place of the camera: there it would cover
  half of the picture.
  Every wave makes its own cards, and their whole life is written into them (life()): the cut, the thin line, a flash at every later wave,
  the flare of the last cut (65), the breaking (from 67 on), the pieces that hang in the air until about 95. So the ticks of WAVES and LAST
  have to be the ones at which the core calls the functions. The skill cannot be broken off (it is invulnerable); a cutscene or a death
  takes the cards away with fx/clear, a second use takes away what is left of the first (the tag rlk_sk_b4, see design()).
  What flashes shines through (see_through): the client draws it last and without the depth. So a broad, soft glow covers the picture and
  bites no holes into the lines behind it (soft() in painters() keeps it smooth). The calm lines and the pieces stand in the world and are
  hidden by what is before them.
  tools/dev/skfx_sheet.py does not know see_through: it draws the flashes with depth, with gaps where they cross.
"""
import math

# the lines and their pieces share one size: the pictures of a card's frames must have it in common
_L = (256, 128, 2.0)
GLYPHS = {
    'w_cut': _L, 'w_ray': _L, 'w_halo': _L, 'w_beam': _L, 'w_brk_0': _L, 'w_brk_1': _L, 'w_brk_2': _L,
    'w_edge_0': (256, 64, 0.5), 'w_edge_1': (256, 64, 0.5),
    'w_drip_0': (128, 256, 2.0), 'w_drip_1': (128, 256, 2.0), 'w_drip_2': (128, 256, 2.0), 'w_drip_3': (128, 256, 2.0),
    'w_frost_0': (192, 256, 3.2), 'w_frost_1': (192, 256, 3.2), 'w_frost_2': (192, 256, 3.2),
    'w_moon_s': (256, 256, 5.0), 'w_moon_h': (256, 256, 5.0), 'w_moon_m': (256, 256, 5.0), 'w_moon_t': (256, 256, 5.0), 'w_moon_b': (256, 256, 5.0),
    'w_near_t': (256, 256, 5.0), 'w_near_m': (256, 256, 5.0), 'w_near_h': (256, 256, 5.0), 'w_near_u': (256, 256, 5.0), 'w_near_v': (256, 256, 5.0),
    'w_bow': (256, 256, 5.0), 'w_veil': (256, 256, 8.0),
    'w_bolt_0': (256, 256, 6.0), 'w_bolt_1': (256, 256, 6.0),
    'w_fly_0': (256, 256, 6.0), 'w_fly_1': (256, 256, 6.0),
    'w_mote_0': (256, 256, 6.0), 'w_mote_1': (256, 256, 6.0),
    'w_hit_0': (256, 128, 1.2), 'w_hit_1': (256, 128, 1.2),
}
# the random numbers of the pictures, chosen by eye. (The generator's own seed is the picture's place in the font: it changes with every glyph
# that somebody adds.)
SEEDS = {
    'w_edge_0': 436, 'w_edge_1': 443, 'w_drip_0': 450, 'w_drip_1': 457, 'w_drip_2': 464, 'w_drip_3': 471, 'w_frost_0': 478, 'w_frost_1': 485,
    'w_frost_2': 492, 'w_veil': 534, 'w_bolt_0': 13, 'w_bolt_1': 548, 'w_fly_0': 555, 'w_fly_1': 562, 'w_mote_0': 569, 'w_mote_1': 576,
    'w_hit_0': 583, 'w_hit_1': 590,
}
SHOWS = {
    'b4_w': ([(0, 'b4_w', 'p'), (23, 'b4_v', 'p')], 25),
    'b4_x': ([(0, 'b4_v', 'p'), (2, 'b4_x1', 'p'), (10, 'b4_x2', 'p'), (18, 'b4_x3', 'p'), (26, 'b4_x4', 'p'),
              *[(2 + 3 * i, 'hit', 'e') for i in range(10)]], 34),
    'b4_e': ([(0, 'b4_v', 'p'), (2, 'b4_x1', 'p'), (10, 'b4_x2', 'p'), (18, 'b4_x3', 'p'), (26, 'b4_x4', 'p'),
              (33, 'b4_r', 'p'), (38, 'b4_e', 'p'), (38, 'hit', 'e'), (46, 'b4_l', 'p')], 72),
}

# the ticks of the skill's clock (tools/dev/plan/split/skills.md 10.4)
WAVES, LAST = (28, 36, 44, 52), 64

# (wave, tick within the wave, thickness, from, to); left, up, forward from the feet, blocks. The cut runs from the first point to the second
LINES = [
    (1, 0, 1.1, (8.89, 3.52, -7.71), (-10.5, -0.28, -4.62)),
    (1, 0, 1.1, (13.49, 9.24, -4.34), (0.59, 0, 7.83)),
    (1, 0, 0.6, (-8.51, 14.43, 0.01), (2.01, 0, -2.22)),      # the nearest one: from the usual camera it passes on the left of the body and of the enemy
    (1, 1, 1.25, (-7.4, 11.71, 4.54), (-6.65, 0, 2.04)),
    (1, 2, 0.6, (3.4, 0, 0.9), (-9.8, 12.12, 3.91)),
    (1, 3, 1.1, (5.4, 0, 0.02), (11.81, 11.51, -4.71)),
    (1, 4, 1.1, (2.45, 0, 5.11), (12.97, 14.46, 3.07)),
    (1, 5, 1.1, (0.95, 11.94, -12.53), (-7.96, 0, 0.82)),
    (2, 0, 1.25, (7.52, 0, 0.74), (3.54, 15.76, 12.39)),
    (2, 0, 0.6, (3.18, 11.23, 4.19), (-2.93, 0, -1.51)),
    (2, 1, 1.1, (-4.71, 0, 6.99), (-6.49, 3.39, -12.35)),
    (2, 2, 0.6, (-0.95, 0, 0.31), (5.77, 12.9, -6.35)),
    (2, 3, 1.1, (0.57, 0, -7.53), (-9.85, 10.37, -1.21)),
    (2, 4, 1.1, (-11.6, 7.55, -2.98), (-1.79, 0, 7.16)),
    (2, 5, 1.25, (3.19, 12.77, -13.47), (6.94, 0, -1.35)),
    (3, 0, 1.25, (0.06, 12.71, 14.12), (7.96, 0, 0.86)),
    (3, 0, 1.1, (-4.92, 0, 6.52), (-7.81, 5.99, -8.03)),
    (3, 1, 1.25, (9.64, 14.56, -4.59), (6.96, 0, 5.65)),
    (3, 2, 0.6, (1.81, 0, -1.28), (1.11, 11.61, 6.52)),
    (3, 3, 1.1, (-6.5, 0, 0.5), (-7.46, 11.83, 0.31)),
    (3, 4, 0.6, (1.2, 11.12, -5.45), (-2.39, 0, 2.26)),
    (3, 5, 1.1, (-13.45, 3.37, -4.59), (2.03, -0.2, -5.96)),
    (4, 0, 1.25, (-7.94, 0, 4.52), (1.84, 14.57, 14.11)),
    (4, 0, 0.6, (-7.29, 14.61, 5.2), (-0.34, 0, -2.69)),
    (4, 1, 1.1, (9.79, 3.99, -5.51), (3.83, -0.2, 6.47)),
    (4, 2, 0.6, (-1.25, 0, 3.49), (7.09, 10.36, -5.41)),
    (4, 3, 1.1, (-9.31, 0, -0.24), (1.15, 16.18, -5.61)),
    (4, 4, 0.6, (3.05, 11.61, 6.58), (-1.31, 0, 0.07)),
    (4, 5, 1.1, (0, 14.08, -14.17), (4.74, 0, -4.01)),
]


# ------------------------------------------------------------------------------------------------- pictures
def painters(P):
    np = P.np

    def lens(u, a, p=0.6):
        """1 along the line, running out into a needle over the last share a of each half"""
        return np.clip((1 - np.abs(u)) / a, 0, 1) ** p

    def soft(cv, shell=True):
        """finishes a picture with a wide smooth glow. Canvas.rgba keeps 5 bits of the alpha: on dark ground its steps lie beside each other like
        boards. Here all 8 stay. And the client throws away what is fainter than 0.1: the glow would end in an edge. So its faintest part
        (shell) turns from white to a middle blue, which at that alpha hardly shows on dark or on bright ground"""
        def rgba():
            a, t = np.clip(cv.a, 0, 1), np.clip(cv.t, 0, 1)
            rgb = np.stack([np.interp(t, [k for k, _ in cv.ramp], [c[i] for _, c in cv.ramp]) for i in range(3)], -1)
            out = (P.sstep(0.24, 0.10, a) * shell)[..., None]
            rgb = np.round((rgb * (1 - out) + np.array((0x70, 0x8A, 0xC4)) * out) / 4.0) * 4.0
            a = np.where(a < 0.104, 0, np.round(a * 255))[..., None]
            return np.concatenate([np.where(a > 0, np.clip(rgb, 0, 255), 0), a], -1).astype(np.uint8)
        cv.rgba = rgba

    def cut(cv):
        """a cut in the tick it is made: a broad white core with hard edges and, on one side, the pale trail of the blade that swept there"""
        u, y = cv.x / cv.w * 2 - 1, cv.y - cv.h / 2
        ln = lens(u, 0.34)
        half = 8.0 * ln
        d = np.maximum(0, np.abs(y) - half)
        s = np.where(y < 0, d / (55 * ln + 1e-6), 9)        # 0 at the core, 1 at the end of the trail
        hair = P.value(8801, cv.x / 170, cv.y / 6.5) * 0.6 + P.value(8802, cv.x / 90, cv.y / 2.6) * 0.4
        cv.over(0.56 * np.clip(1 - s, 0, 1) ** 1.15 * (0.80 + 0.40 * hair), 0.5 + 0.45 * np.clip(1 - s, 0, 1) ** 2)
        cv.over((0.50 * np.exp(-d / 3.4) + 0.20 * np.exp(-(d / 13.0) ** 2)) * np.clip(ln * 1.4, 0, 1), 0.45 + 0.5 * np.exp(-d / 3))
        cv.over(np.clip(half + 0.5 - np.abs(y), 0, 1), 1.0)
        soft(cv)

    def beam(cv):
        """the line while it flashes: a thin core that blinds by its broad glow, which narrows with it towards the ends"""
        u, v = cv.x / cv.w * 2 - 1, np.abs(cv.y - cv.h / 2)
        ln = lens(u, 0.34)
        half = 4.2 * ln
        d = np.maximum(0, v - half) / (0.12 + 0.88 * ln)
        cv.over((0.42 * np.exp(-d / 3.6) + 0.27 * np.exp(-(d / 25.0) ** 2)) * np.clip(ln * 2, 0, 1), 0.55 + 0.42 * np.exp(-d / 8.0))
        cv.over(np.clip(half + 0.5 - v, 0, 1), 1.0)
        soft(cv)

    def ray(cv):
        """the line that stays: only its thin white core. Its glow is a picture of its own (halo)"""
        u, v = cv.x / cv.w * 2 - 1, np.abs(cv.y - cv.h / 2)
        half = 2.4 * lens(u, 0.24)
        cv.over(np.where(v < 1, np.clip(half * 2, 0, 1), v < half), 1.0)

    def halo(cv):
        """the glow of the line that stays"""
        u, v = cv.x / cv.w * 2 - 1, np.abs(cv.y - cv.h / 2)
        ln = lens(u, 0.24)
        d = np.maximum(0, v - 2.4 * ln)
        cv.over(0.72 * np.exp(-d / 2.3) * ln ** 0.5 * (v > 1), 0.3 + 0.65 * np.exp(-d / 1.8))

    # the broken line: every picture draws the same pieces, fewer and shorter ones each time, farther off the line and more turned. The card
    # is about 15 blocks long and 2.6 high: a texel is three times as long as it is high
    TX, TY = 15.0 / 256, 2.6 / 128

    def broken(cv, k):
        rnd = P.Rng(4711)
        if k == 0:                                          # the line itself is still there as a breath of light
            u, v = cv.x / cv.w * 2 - 1, np.abs(cv.y - cv.h / 2)
            cv.over(0.42 * np.exp(-v / 2.4) * lens(u, 0.24), 0.3)
        p, i = 0.03, 0
        while p < 0.97:
            i += 1
            big = i % 5 == 2                                # a few long bars stay where they are, the short pieces leave the line
            n = rnd(1.5, 2.6) if big else rnd(0.22, 0.8)
            gap, off, turn, keep, th = rnd(0.06, 0.26), rnd(-1, 1), rnd(-1, 1), rnd(), rnd(0.7, 1.2)
            mid = p + n / 30
            p += (n + gap) / 15
            if mid > 0.985 or keep < ((0, 0.25, 0.55) if big else (0.05, 0.62, 0.80))[k]:
                continue
            go, ang = (0.0, 0.26, 0.42)[k] * off * (0.12 if big else 1), math.radians((0, 4, 7)[k] * turn * (0.2 if big else 1))
            n *= (0.97, 0.80, 0.55)[k]
            hw = (0.034, 0.029, 0.022)[k] * th / TY
            x, y = mid * cv.w, cv.h / 2 + go / TY
            dx, dy = math.cos(ang) * n / 2 / TX, math.sin(ang) * n / 2 / TY
            cv.stroke([(x - dx, y - dy), (x + dx, y + dy)], [hw, hw * 0.8])     # bars with blunt ends: cut out of a line, not flakes
        for _ in range((14, 30, 20)[k]):                    # splinters: needles along the line, a texel high
            x, y = rnd(0.03, 0.97) * cv.w, cv.h / 2 + rnd(-1, 1) * rnd() * (0.10, 0.55, 0.85)[k] / TY
            cv.dot(x, int(y) + 0.5, 0.6 + 3.4 * rnd() * rnd(), rnd(0.55, 1.1), 0, 1, rnd(0.6, 1))

    def edge(cv):
        """the blade that shines: the guard at the left, the point at the right, lightning that crawls along it"""
        w, h, mid = cv.w, cv.h, cv.h / 2
        u, v = cv.x / w, np.abs(cv.y - mid)
        rnd = P.Rng(cv.seed)
        half = (3.2 + 2.6 * (1 - u)) * np.clip((1 - u) / 0.12, 0, 1) ** 0.7 * np.clip(u / 0.03, 0, 1)
        d = np.maximum(0, v - half)
        cv.grain(np.clip((1.02 - u) * 9, 0, 1) * np.clip(u * 12, 0, 1), 0.55 * np.exp(-(d / 8.5) ** 1.3), 0.3 + 0.4 * np.exp(-d / 4), low=0.13)
        cv.over(np.clip(half + 0.5 - v, 0, 1), 1.0)
        for i in range(3):
            q = P.jag((w * rnd(0.01, 0.06), mid + rnd(-5, 5)), (w * rnd(0.9, 0.99), mid + rnd(-6, 6)), 0.085, rnd, 6)
            P.bolt(cv, q, 1.5 - 0.3 * i, 0.7, rnd, 4, 26, 2.8, 1, tips=0.08)

    def drip(cv, k):
        """a bolt that drips from the blade to the ground and forks on its way"""
        w, h = cv.w, cv.h
        rnd = P.Rng(cv.seed)
        for i in range((1, 1, 2, 2)[k]):
            x0 = w * (0.5 + (0.0, 0.0, rnd(-0.1, 0.1), rnd(-0.12, 0.12))[k])
            q = P.jag((x0, 2), (w * (0.5 + rnd(-0.2, 0.2)), h - 5), 0.10, rnd, 6)
            n = len(q) - 1
            half = [(3.0, 2.6, 2.8, 3.6)[k] * (1 - 0.35 * j / n) * (1 - 0.3 * i) for j in range(n + 1)]
            for _ in range((3, 4, 3, 4)[k]):                # the forks go down and outwards
                j = int(rnd(0.12, 0.72) * n)
                s, ln = 1 if rnd() < 0.5 else -1, rnd(0.14, 0.34) * h
                t = P.jag(q[j], (min(w - 4, max(4, q[j][0] + s * ln * rnd(0.35, 0.75))), min(h - 4, q[j][1] + ln)), 0.14, rnd, 4)
                m = len(t) - 1
                cv.stroke(t, [max(0.3, half[j] * 0.62 * (1 - 0.85 * a / m)) for a in range(m + 1)], 1, 0.95, 3.0, 0.3)
            cv.stroke(q, half, 1, 1, 5.0, 0.4)
        for _ in range(16):                                 # what splashes where it meets the ground
            a, r = -rnd(0.1, 0.9) * math.pi, rnd(4, 26)
            cv.dot(q[-1][0] + math.cos(a) * r, h - 5 + math.sin(a) * r * 0.7, rnd(2, 5), rnd(1.2, 2.2), a, 1, rnd(0.7, 1))

    def frost(cv, k):
        """what stays of her where she stood: 0 the white splash, 1 and 2 the column of fine glitter that hangs there"""
        w, h = cv.w, cv.h
        rnd = P.Rng(cv.seed)
        cx = w / 2
        if k == 0:
            r = np.hypot((cv.x - cx) / (0.20 * w), (cv.y - h * 0.44) / (0.21 * h))
            a, b = cv.x * 0.8 + cv.y * 0.35 + 60, cv.y * 0.9 - cv.x * 0.45 + 200                    # askew, so that no cells can be seen
            lump = P.value(cv.seed + 1, a / 9, b / 13) * 0.5 + P.value(cv.seed + 2, a / 3, b / 4) * 0.5
            cv.over(0.4 * np.clip(1.2 - r, 0, 1) ** 2, 0.55)                                        # a breath of light, in it torn white
            cv.over(np.clip((lump * 1.5 + 0.8 * (1 - r) - 0.93) * 7, 0, 1), 1)
            for _ in range(86):                             # shards thrown up and out, more of them downwards again
                a = rnd(0, 2 * math.pi)
                r0, ln = rnd(0.05, 0.31) * h, rnd(0.02, 0.17) * h * rnd()
                x, y = cx + math.cos(a) * r0 * 0.60, h * 0.46 + math.sin(a) * r0 * 1.15
                b = a + rnd(-0.4, 0.4)
                q = (x + math.cos(b) * ln * 0.6, y + math.sin(b) * ln + 0.35 * ln)
                cv.stroke([(x, y), ((x + q[0]) / 2, (y + q[1]) / 2), q], [0.2, rnd(0.6, 1.5), 0.15], 1, rnd(0.8, 1))
        for _ in range((130, 300, 170)[k]):
            t, q = rnd(-1, 1) + rnd(-1, 1) + rnd(-1, 1), (rnd() + rnd() + rnd()) / 3
            y = h * (0.02 + 0.98 * q)
            wide = 0.045 + 0.045 * math.sin(math.pi * q) + 0.06 * q
            s = rnd(0.9, 2.5) if rnd() < 0.92 else rnd(2.8, 4.4)
            cv.dot(cx + t * wide * w * (1.4, 1, 1.3)[k], y, s, s * rnd(0.4, 0.8), rnd(0, math.pi), rnd(0.75, 1), rnd(0.45, 1))
        for _ in range((0, 3, 2)[k]):                       # one or two that catch the light
            x, y, s = cx + rnd(-0.12, 0.12) * w, h * rnd(0.3, 0.7), rnd(8, 17)
            for a in (0.2, 0.2 + math.pi / 2):
                cv.stroke([(x - math.cos(a) * s, y - math.sin(a) * s), (x, y), (x + math.cos(a) * s, y + math.sin(a) * s)], [0.15, 1.1, 0.15], 1, 1)

    def moon(cv, wide, part=None):
        """a quarter of the last cut, brushed white: wide(p) = its breadth as a share of the radius. Its rim lies where the arcs of the
        beta skills have theirs; the strokes of the brush run through all four quarters"""
        r, p = P.polar(cv)
        wd = np.maximum(wide(p), 1e-3)
        t = (P.RIM + 0.02 - r) / wd                         # 0 at the rim, 1 at the inner end
        hair = P.value(7711, p * 2, r * 110, 2) * 0.55 + P.value(7712, p * 4, r * 230, 4) * 0.45
        on = np.clip(wd * 40 - 0.3, 0, 1) if part is None else part(p, r) * np.clip(wd * 40 - 0.3, 0, 1)
        cv.over(on * 0.5 * np.exp(-np.clip(-t, 0, None) * wd * cv.w / 3.2) * (t <= 0), 0.35)
        al = np.clip(1.75 - 1.2 * t - 1.5 * t * hair, 0, 1) * np.clip(t * wd * cv.w, 0, 1) * (t < 1)
        cv.over(on * al, 0.35 + 0.75 * al)

    def near(cv, wide):
        """a quarter of the last cut where it passes close to the camera: a blinding band, crisp at its rim, that loses itself inwards in a pale
        haze. wide(p) = its breadth as a share of the radius"""
        r, p = P.polar(cv)
        wd = np.maximum(wide(p), 1e-4)
        t = (P.RIM + 0.02 - r) / wd                         # 0 at the rim, 1 at the inner end
        hair = P.value(7731, p * 2, r * 60, 2) * 0.6 + P.value(7732, p * 3, r * 150, 3) * 0.4
        on = np.clip(wd * cv.w / 2, 0, 1)
        cv.over(on * 0.75 * np.exp(np.clip(t, None, 0) * 13) * (t <= 0), 0.5)
        haze = np.clip(1 - (t - 0.36) / 0.64, 0, 1)
        al = np.where(t < 0.36, 1, haze ** 1.5 * (0.72 + 0.5 * hair)) * np.clip(t * wd * cv.w, 0, 1)
        cv.over(on * al, 0.6 + 0.4 * np.clip(al, 0, 1) ** 1.5)
        soft(cv)

    def bow(cv):
        """a round sweep of the blade: a thin crescent with a pale trail on its inner side, running out into needles at both ends"""
        r, p = P.polar(cv)
        ln = np.sin(np.pi * np.clip(p, 0, 1))
        d = (P.RIM + 0.02 - r) * cv.w                       # texels from the rim inwards
        half = 7.0 * ln ** 0.8
        t = np.clip(d / (62 * ln ** 0.7 + 1e-6), 0, 1)
        hair = P.value(7721, p * 2, r * 90) * 0.6 + P.value(7722, p * 4, r * 210) * 0.4
        cv.over(0.62 * (1 - t) ** 1.3 * np.clip(0.4 + 1.2 * hair, 0, 1.2) * (d > 0), 0.35 + 0.5 * (1 - t) ** 2)
        cv.over(0.6 * np.exp(-np.maximum(-d, d - half).clip(0) / 3.5) * np.clip(ln * 2, 0, 1), 0.45)
        cv.over(np.clip(np.minimum(d, half - d) + 0.5, 0, 1), 1.0)
        soft(cv)

    def veil(cv):
        """the light that fills the air while all lines flare. It stands close to the camera and covers the whole picture: no edge, no grain (its
        texels are large there), uneven like lit dust, so that the steps of the alpha do not lie in rings. Nowhere fainter than 0.17: at 160 of 255 it
        is still drawn everywhere"""
        dx, dy = cv.x / cv.w * 2 - 1, cv.y / cv.h * 2 - 1
        lump = P.value(cv.seed + 3, dx * 3.1 + 19, dy * 3.1 + 19) * 0.7 + P.value(cv.seed + 4, dx * 7.3 + 40, dy * 7.3 + 40) * 0.3
        r = np.hypot(dx + 0.08, dy) + 0.7 * (lump - 0.5)
        cv.over(np.maximum(0.17, 0.18 + 0.30 * np.exp(-(np.clip(r, 0, None) / 0.55) ** 2) + 0.09 * (lump - 0.5)), 1.0)
        soft(cv, shell=False)

    def strand(cv, q, w0, w1, fall=2.2, al=0.6):
        """a strand of lightning that winds instead of zigzagging, w0 to w1 texels wide to each side, with a short smooth glow"""
        q = [q[0]] + [(a[0] * t + b[0] * (1 - t), a[1] * t + b[1] * (1 - t)) for a, b in zip(q, q[1:]) for t in (0.72, 0.28)] + [q[-1]]   # corners cut off
        n, d, hw = len(q) - 1, np.full((cv.h, cv.w), 1e9), np.zeros((cv.h, cv.w))
        for i, ((x0, y0), (x1, y1)) in enumerate(zip(q, q[1:])):
            dx, dy = x1 - x0, y1 - y0
            t = np.clip(((cv.x - x0) * dx + (cv.y - y0) * dy) / (dx * dx + dy * dy + 1e-9), 0, 1)
            half = (w0 + (w1 - w0) * (i + t) / n) * np.minimum(1, (n - i - t) / n * 9)
            e = np.hypot(cv.x - x0 - dx * t, cv.y - y0 - dy * t) - half
            hw, d = np.where(e < d, half, hw), np.minimum(d, e)
        out = np.maximum(d, 0)
        cv.over(al * np.exp(-out / fall) * np.clip(hw * 1.5, 0, 1), 0.3 + 0.5 * np.exp(-out / 1.6))
        cv.over(np.clip(0.5 - d, 0, 1) * np.minimum(1, hw * 2 + 0.25), 1.0)

    def tree(cv, k):
        """forked lightning: 0 one heavy bolt from corner to corner, 1 arms that leave the middle"""
        w, h = cv.w, cv.h
        rnd = P.Rng(cv.seed)
        if k == 0:
            q = P.jag((w * 0.12, 3), (w * 0.72, h - 5), 0.12, rnd, 5)
            n = len(q) - 1
            for j, side in ((6, -1), (12, 1), (19, -1), (25, 1)):
                a, ln = math.atan2(h, w * 0.6) + side * rnd(0.5, 1.0), rnd(0.14, 0.32) * h
                strand(cv, P.jag(q[j], (q[j][0] + math.cos(a) * ln, q[j][1] + math.sin(a) * ln), 0.16, rnd, 3), 1.3, 0.3)
            strand(cv, q, 3.6, 2.0, 3.2, 0.66)
        else:
            for i in range(6):
                a = 2 * math.pi * (i + rnd(0.15, 0.85)) / 6
                ln = rnd(0.62, 0.96) * w / 2
                q = P.jag((w / 2, h / 2), (w / 2 + math.cos(a) * ln, h / 2 + math.sin(a) * ln), 0.17, rnd, 4)
                for j in (4, 9):
                    b, m = a + rnd(0.4, 0.9) * (1 if rnd() < 0.5 else -1), rnd(0.12, 0.3) * w / 2
                    strand(cv, P.jag(q[j], (q[j][0] + math.cos(b) * m, q[j][1] + math.sin(b) * m), 0.17, rnd, 3), 0.9, 0.25)
                strand(cv, q, 1.8, 0.5)

    def fly(cv, k):
        """splinters of the lines that fly out of the middle"""
        rnd = P.Rng(cv.seed)
        c = cv.w / 2
        for i in range((62, 74)[k]):                        # needles, not flakes: long and hardly wider than a texel or two
            a = 2 * math.pi * rnd()
            r = ((0.10, 0.34)[k] + (0.62, 0.60)[k] * math.sqrt(rnd())) * c
            ln, hw = (0.05 + 0.24 * rnd() * rnd()) * c * (1.3, 0.8)[k], rnd(0.5, 1.35) * (1.1, 0.8)[k]
            t = a + rnd(-0.3, 0.3)
            x, y = c + math.cos(a) * r, c + math.sin(a) * r
            cv.stroke([(x, y), (x + math.cos(t) * ln * 0.6, y + math.sin(t) * ln * 0.6), (x + math.cos(t) * ln, y + math.sin(t) * ln)],
                      [0.2, hw, 0.15], 1, 1)
        for _ in range((70, 90)[k]):
            a, r = rnd(0, 2 * math.pi), math.sqrt(rnd()) * 0.96 * c
            cv.dot(c + math.cos(a) * r, c + math.sin(a) * r, rnd(1.4, 3.6), rnd(1.2, 2.2), a, rnd(0.75, 1), rnd(0.6, 1))

    def motes(cv, k):
        """the last sparks: small, far apart, a few of them long"""
        rnd = P.Rng(cv.seed)
        c = cv.w / 2
        for i in range((64, 34)[k]):
            a, r = rnd(0, 2 * math.pi), math.sqrt(rnd()) * 0.94 * c
            s = rnd(1.3, 2.8) if rnd() < 0.8 else rnd(3.5, 8.0)
            cv.dot(c + math.cos(a) * r, c + math.sin(a) * r, s, min(s, rnd(1.2, 2.2)), rnd(0, math.pi), rnd(0.7, 1), rnd(0.55, 1))

    def strike(cv, k):
        """one of the ten quick cuts on an enemy"""
        w, h, mid = cv.w, cv.h, cv.h / 2
        u, v = cv.x / w * 2 - 1, np.abs(cv.y - mid)
        rnd = P.Rng(cv.seed)
        ln = lens(u, 0.8, 0.8)
        half = (9.0, 2.0)[k] * ln
        d = np.maximum(0, v - half)
        cv.grain(ln, (0.6, 0.4)[k] * np.exp(-(d / (9, 5)[k]) ** 1.3), 0.35 + 0.4 * np.exp(-d / 4), low=0.14)
        cv.over(np.clip(half + 0.5 - v, 0, 1), 1.0)
        for i in range((26, 34)[k]):                        # sparks that spring off to both sides, along the cut
            x, s, a = rnd(-0.55, 0.55), 1 if i % 2 else -1, rnd(0.3, 1.2)
            y0, n = rnd(*((5, 14), (14, 36))[k]), rnd(10, 30) * (1, 0.8)[k]
            x0 = (x + 1) * w / 2
            cv.stroke([(x0, mid + s * y0), (x0 + math.cos(a) * n, mid + s * (y0 + math.sin(a) * n))], [rnd(0.55, 1.25), 0.2], 1, rnd(0.75, 1))

    def full(v):
        return lambda p: np.full_like(p, v)
    parts = P._gaps(9031, 0.52)
    pics = {'w_cut': cut, 'w_ray': ray, 'w_halo': halo, 'w_beam': beam, **{f'w_brk_{k}': (lambda c, k=k: broken(c, k)) for k in range(3)},
            'w_edge_0': edge, 'w_edge_1': edge, **{f'w_drip_{k}': (lambda c, k=k: drip(c, k)) for k in range(4)},
            **{f'w_frost_{k}': (lambda c, k=k: frost(c, k)) for k in range(3)},
            # the cut runs clockwise seen from above, from 90 degrees of the quarter to 0
            'w_moon_s': lambda c: moon(c, lambda p: 0.40 * (1 - P.sstep(0.74, 1.0, p)) ** 0.7),
            'w_moon_h': lambda c: moon(c, lambda p: 0.40 * P.sstep(0.0, 0.4, p) ** 0.5),
            'w_moon_m': lambda c: moon(c, full(0.40)),
            'w_moon_t': lambda c: moon(c, lambda p: 0.40 * (1 - P.sstep(0.05, 0.97, p)) ** 0.9),
            'w_moon_b': lambda c: moon(c, full(0.15), parts),
            # the near side runs from its left end (t, 0) through its lowest place (t, 1 = m, 0) to the right end (m, 1 = h, 0) and hooks round
            'w_near_t': lambda c: near(c, lambda p: 0.61 * P.sstep(-0.15, 0.95, p)),
            'w_near_m': lambda c: near(c, lambda p: 0.085 + 0.525 * np.cos(np.pi / 2 * np.clip(p, 0, 1)) ** 2),
            'w_near_h': lambda c: near(c, lambda p: 0.085 * np.clip(1 - p / 0.42, 0, 1) ** 0.7),
            # .. and what is left of it for three ticks
            'w_near_u': lambda c: near(c, lambda p: 0.12 * P.sstep(-0.1, 0.95, p)),
            'w_near_v': lambda c: near(c, lambda p: 0.12 * np.cos(np.pi / 2 * np.clip(p, 0, 1)) ** 1.5),
            'w_bow': bow, 'w_veil': veil, 'w_bolt_0': lambda c: tree(c, 0), 'w_bolt_1': lambda c: tree(c, 1),
            'w_fly_0': lambda c: fly(c, 0), 'w_fly_1': lambda c: fly(c, 1), 'w_mote_0': lambda c: motes(c, 0), 'w_mote_1': lambda c: motes(c, 1),
            'w_hit_0': lambda c: strike(c, 0), 'w_hit_1': lambda c: strike(c, 1)}

    def own(name):
        def paint(cv):
            cv.seed = SEEDS[name]
            cv.n = P.blue(cv.seed, cv.h, cv.w)
            pics[name](cv)
        return paint
    return {n: own(n) if n in SEEDS else f for n, f in pics.items()}


# ------------------------------------------------------------------------------------------------- the lines' geometry
# where the camera can be: (blocks behind the body, height), all the way round. The game's camera stands 3.5 behind, 2.6 up at the usual
# look, lower when the player looks up and higher when he looks down; farther away with other settings
VIEW = (3.5, 2.6)
CAMERAS = [(d * math.sin(math.radians(y)), h, -d * math.cos(math.radians(y)))
           for d, h in (VIEW, (3.4, 1.8), (3.2, 3.8), (5.0, 2.6), (4.8, 3.8)) for y in range(0, 360, 15)]
SIDE = 63.0                         # a ribbon is used up to this angle beside its face: there it still has 45 % of its breadth


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def unit(a):
    n = math.sqrt(dot(a, a))
    return tuple(x / n for x in a)


def ribbons(G, a, b):
    """the sides the line from a to b has to look to (unit vectors at right angles to it), as few as it needs"""
    d = unit(sub(b, a))

    def across(p):                                          # from the line to a point, at right angles
        v = sub(p, a)
        k = dot(v, d)
        return tuple(x - k * y for x, y in zip(v, d))
    e1 = unit(across((0.0, VIEW[1], -VIEW[0])))             # 0 degrees = the camera behind the body
    e2 = G.cross(d, e1)
    seen = []
    for c in CAMERAS:
        v = across(c)
        if dot(v, v) > 0.7 ** 2:                            # nearer than that the line goes past the camera's edge anyway
            seen.append(math.degrees(math.atan2(dot(v, e2), dot(v, e1))) % 360)
    seen.sort()
    gap, start = max(((b2 - a2) % 360 or 360, b2) for a2, b2 in zip(seen, seen[1:] + seen[:1]))
    arc = 360 - gap                                         # all sides the line is ever seen from: `arc` degrees from `start` on
    n = max(1, math.ceil(arc / (2 * SIDE) - 0.05))
    spare = max(0.0, 2 * SIDE * n - arc)
    faces = [start + arc * (i + 0.5) / n for i in range(n)]
    # what is to spare turns the nearest one towards the camera behind the body
    off = min(((-f + 180) % 360 - 180 for f in faces), key=abs)
    turn = max(-spare / 2, min(spare / 2, off))
    # that one first: drawn after it, the ribbons that are seen almost from the edge leave no dark seam in the middle of the line
    faces.sort(key=lambda f: abs((f + turn + 180) % 360 - 180))
    return [tuple(e1[i] * math.cos(math.radians(f + turn)) + e2[i] * math.sin(math.radians(f + turn)) for i in range(3)) for f in faces]


def design(G):
    Card, T, snd = G.Card, G.T, G.snd
    FLOOR = 0.62

    class Light(Card):
        """a card that can also grow faint and lean over. fade = [(age, ticks, opacity 0..255)]; the client counts from byte to byte with
        the sign: a fade may not cross 128, it takes a step there (.. 128, then at once 127, then on). lean = {age: (right, up)}: the
        directions the picture has at the end of the motion that starts at that age. over = {age: True / False}: from that age on the card
        shines through everything (see_through): the client draws it last and without the depth, so its glow can be broad and soft and
        hides nothing. An age of over has to be one of a frame or a motion: it costs no write of its own"""

        def __init__(self, *a, fade=(), lean=None, over=None, **kw):
            super().__init__(*a, **kw)
            self.fade, self.lean, self.over = fade, lean or {}, over or {}

        def summon(self, kind):
            return super().summon(kind).replace('see_through:0b', f'see_through:{int(self.over.get(0, 0))}b')

        def events(self):
            ev = dict(super().events())
            for a, on in self.over.items():
                if a:
                    ev[a] = f'{{see_through:{int(on)}b,' + ev[a][1:]
            for a, (pr, pu) in self.lean.items():
                ev[a] = ev[a].replace('transformation:{', f'transformation:{{left_rotation:{G.fl(G.quat(pr, pu))},')
            for a, ticks, to in self.fade:
                old, op = ev.get(a), f'text_opacity:{to - 256 if to > 127 else to}b'
                if old is None or 'start_interpolation' not in old:
                    op += f',start_interpolation:0,interpolation_duration:{ticks}'
                else:
                    assert f'interpolation_duration:{ticks},' in old, f'the fade at {a} takes as long as the motion'
                ev[a] = '{' + op + (',' + old[1:] if old else '}')
            return tuple(sorted(ev.items()))

    class Before(Light):
        """a card in the plane of the picture: it belongs to the place `at` of the body and stands `shift` blocks to the viewer's right, up and
        towards him from there. It looks the same from all sides"""

        def __init__(self, tl, at, size, shift=(0, 0, 0), **kw):
            self.shift = shift
            super().__init__(tl, at, size, bb='center', **kw)

        def place(self, size=None, at=None):
            tr, q, s3 = super().place(size)
            return tuple(x + y for x, y in zip(tr, self.shift if at is None else at)), q, s3

    # Every card of the skill carries a tag of its own (the end of design()). The pieces of the lines outlive the skill by ten ticks, and a beat that
    # holds the world right after the press lets the stance's cards lag behind the skill's clock: so what an earlier use still shows goes when the
    # next one begins, and what is left of the stance when she vanishes. Not by rlk_sk_fx: that would take the aura of 오버 드라이브 with it
    TAG = 'rlk_sk_b4'
    GONE = f'kill {G.TD % TAG}'

    # ---- 검광
    # The calm line is two pictures. The client draws one picture of the font after the other, each for all cards at once: first the cores of
    # all lines, then their glows. So no glow keeps out the core of a line behind it or of its own second ribbon, wherever the camera is
    RAY = 'w_ray w_halo'

    def life(wave, late, k, j):
        """the pictures and the thickness of a line from its cut to its last splinter, in ages of its card. late = tick within its wave,
        k = thickness, j = 0..2, its turn when the lines flash again or break one after the other"""
        t0 = WAVES[wave - 1]
        e = LAST + 1 - t0                                   # they flare one tick after the last cut: the crescent is seen before
        # the height of the card in blocks: the white core is an eighth of it in w_cut, a fifteenth in w_beam, a twenty-seventh in w_ray
        fr = ([] if not late else [(0, '')]) + [(late, 'w_cut'), (late + 1, 'w_beam'), (late + 2, RAY)]
        hs = [(late + 1, 0, 4.2 * k), (late + 2, 3, 1.25 * k)]
        over = {late: True, late + 2: False}                # whatever flashes shines through, the calm line stands in the world
        for t in WAVES[wave:]:
            at = t - t0 + j
            if at > late + 5:
                fr += [(at, 'w_beam'), (at + 1, RAY)]
                hs += [(at, 0, 3.6 * k), (at + 1, 4, 1.25 * k)]
                over |= {at: True, at + 1: False}
        fr += [(e, 'w_beam'), (e + 2 + j, 'w_brk_0'), (e + 4 + j, 'w_brk_1'), (e + 11 + 2 * j, 'w_brk_2'), (e + 26 + 2 * j, None)]
        hs += [(e, 0, 2.8 * k), (e + 1, 1, 2.3 * k), (e + 2 + j, 0, 2.2 * k), (e + 4 + j, 7, 2.9 * k), (e + 11 + 2 * j, 4, 3.15 * k), (e + 15 + 2 * j, 5, 3.3 * k)]
        over |= {e: True, e + 4 + j: False}                 # the first broken picture still has a breath of the glow
        return late, fr, hs, [(e + 15 + 2 * j, 5, 128), (e + 20 + 2 * j, 0, 127), (e + 21 + 2 * j, 5, 30)], over, e

    def line(i, wave, late, k, a, b):
        d, ln = unit(sub(b, a)), math.sqrt(dot(sub(b, a), sub(b, a)))
        mid = tuple((x + y) / 2 for x, y in zip(a, b))
        j = i % 3
        late, fr, hs, fade, over, e = life(wave, late, k, j)
        cut = (ln / 4, 3.2 * k / 2, 1)
        grow = [(at, n, (ln / 4, h / 2, 1), mid) for at, n, h in hs]
        out = []
        for q, f in enumerate(ribbons(G, a, b)):
            # every other ribbon the other way round: the splinters of two ribbons are not the same ones side by side
            r = d if (i + q) % 2 else tuple(-x for x in d)
            up = G.cross(f, r)
            # the splinters leave their line a little askew, every ribbon to another side
            m = [G.matmul(G.rot(up, s * (1 if (i + q) % 2 else -1)), G.rot(f, s * (1 if (i // 2 + q) % 2 else -1))) for s in (2.0, 3.5)]
            lean = {e + 4 + j: (G.mul(m[0], r), G.mul(m[0], up)), e + 11 + 2 * j: (G.mul(m[1], r), G.mul(m[1], up))}
            if late:                                        # it shoots across in the tick it is made: from its first point to the last
                start = tuple(a[c] + (mid[c] - a[c]) * 0.03 for c in range(3))
                out.append(Light(fr, start, (0.1, cut[1], 1), r, up, grow=[(late, 1, cut, mid)] + grow, fade=fade, lean=lean, over=over))
            else:
                out.append(Light(fr, mid, cut, r, up, grow=grow, fade=fade, lean=lean, over=over))
        return out

    lines = {w: [c for i, row in enumerate(LINES) if row[0] == w for c in line(i, *row)] for w in range(1, len(WAVES) + 1)}
    # The pictures are drawn in the order they first come up in the frame. The light on the floor and the far side of the last cut have to be
    # drawn before the lines that stand in front of them: a line's glow that is there first keeps them out and gets a black border. These
    # two cards are made before the lines and show nothing (a hair's breadth under the floor): they only put those pictures first
    lines[1][:0] = [Light(T(0, f, LAST + 7 - WAVES[0]), (0, -0.5, 0), 0.0005) for f in ('floor', 'w_moon_s w_moon_h w_moon_m w_moon_t w_moon_b')]
    for cards in lines.values():                            # the cards that live longest get the first numbers: fx/tick finds them soonest
        for c in cards:
            G.kind_of(c)

    # ---- 자세
    # where the clip bu4 really holds the blade (it breathes by 0.04 round this); the table in skills.md has it 0.08 higher, the clip may be 0.15 off
    hold = (-0.21, 1.12, 0.42), (-1.47, 1.28, 0.67)

    def on(t):                                              # a point of the blade, 0 = the guard, 1 = the point
        return tuple(p + (q - p) * t for p, q in zip(*hold))

    def crawl(roll, first):
        # the light on the blade changes its picture every two or three ticks and grows thicker all the time
        at = (0, 2, 4, 7, 9, 12, 14, 17, 19, 21, 23)
        tl = [(a, f'w_edge_{(i + first) % 2}') for i, a in enumerate(at[:-1])] + [(at[-1], None)]
        c = G.on_blade(tl, *hold, roll, 0.75)
        s = c.size
        c.grow = [(a, b - a, (s[0], s[1] * (1 + 1.3 * (b / 23) ** 2), s[2])) for a, b in zip(at[1:], at[2:])]
        return c

    def drip(t, *looks, wide=1.0):
        l, u, f = on(t)
        return G.pillar(T(*looks), (l, 0.02, f), u + 0.02, wide)
    G.fx('b4_w', '템페스트의 자세(3): 역수로 쥔 칼이 빛나고 번개가 칼을 타고 기다가 땅으로 떨어진다. 두세 틱마다 자리와 꼴이 바뀌고, 뒤로 갈수록 밝아진다. 사라지는 틱(26)에 없어진다. 앞서 쓴 템페스트의 조각이 남아 있으면 먼저 지운다.',
         [G.floor(T(0, 'floor', 23), (-0.85, FLOOR, 0.55), 1.4, tint=G.ICE, grow=[(1, 12, 0.30), (14, 8, 0.48)]),
          crawl(0, 0), crawl(120, 1), crawl(-120, 0),
          drip(0.55, 0, '', 1, 'w_drip_0', 3, '', 5, 'w_drip_1', 7, '', 10, 'w_drip_2', 12, 'w_drip_0', 14, '', 16, 'w_drip_3', 18, 'w_drip_1', 20, 'w_drip_2', 23),
          drip(0.92, 0, '', 3, 'w_drip_1', 5, '', 8, 'w_drip_0', 10, '', 13, 'w_drip_1', 15, 'w_drip_2', 17, '', 19, 'w_drip_0', 21, 'w_drip_3', 23),
          drip(0.25, 0, '', 6, 'w_drip_0', 8, '', 12, 'w_drip_1', 14, '', 18, 'w_drip_0', 20, 'w_drip_1', 23),
          G.spark(T(0, 'flare', 3, '', 18, 'flare', 23), hold[0], 0.4, grow=(18, 5, 0.42))],
         sounds=[snd('entity.warden.sonic_charge', 0.45, 1.5), snd('block.respawn_anchor.charge', 0.4, 1.9), snd('entity.firework_rocket.twinkle', 0.35, 1.8),
                 snd('entity.lightning_bolt.impact', 0.14, 2)],
         before=[GONE, 'scoreboard players set #b4 skF 0'])
    G.fx('b4_v', '사라짐(26): 흰 섬광. 두 틱 뒤 앞으로 뻗는 빛줄기와 흩어진 흰 조각만 남고, 조각은 돌아올 때(59)까지 그 자리에 떠 있다. 자세의 빛이 남아 있으면(박자가 멈춘 틱만큼 늦는다) 먼저 지운다.',
         [G.spark(T(0, 'burst_0', 1, 'burst_1', 2), (0, 1.15, 0), 3.4),
          G.pillar(T(0, '', 2, 'w_frost_0', 5, 'w_frost_1', 11, 'w_frost_2', 17, 'w_frost_1', 23, 'w_frost_2', 29, 'w_frost_1', 34), (0, 0.05, 0), 2.7),
          G.thrust(T(0, '', 2, 'slit_0', 3, 'slit_1', 4, 'slit_3', 6), 0, 1.15, -0.4, 9.0, 0, 0.9),
          G.thrust(T(0, '', 2, 'slit_0', 3, 'slit_1', 4, 'slit_3', 6), 0, 1.15, -0.4, 9.0, -80, 0.9)],
         sounds=['stopsound @a[tag=player] player minecraft:entity.warden.sonic_charge',
                 snd('entity.illusioner.mirror_move', 0.6, 1.6), snd('item.trident.riptide_1', 0.45, 1.8), snd('entity.player.attack.sweep', 0.7, 1.8)],
         before=[GONE])
    what = ('첫 물결(28)', '둘째 물결(36)', '셋째 물결(44)', '넷째 물결(52)')
    cuts = ([snd('item.trident.throw', 0.7, 1.7), snd('entity.player.attack.sweep', 0.9, 1.9), snd('item.trident.riptide_3', 0.4, 1.8), snd('entity.lightning_bolt.impact', 0.2, 2)],
            [snd('item.trident.return', 0.6, 1.8), snd('entity.player.attack.sweep', 0.9, 1.6), snd('entity.breeze.shoot', 0.4, 1.8), snd('item.trident.throw', 0.5, 1.95)],
            [snd('item.trident.throw', 0.7, 1.5), snd('entity.player.attack.sweep', 0.9, 2), snd('item.trident.riptide_2', 0.4, 1.9), snd('entity.lightning_bolt.impact', 0.25, 1.8)],
            [snd('item.trident.return', 0.7, 1.6), snd('entity.player.attack.sweep', 1, 1.75), snd('item.trident.riptide_1', 0.45, 2), snd('item.trident.throw', 0.6, 1.85)])
    # between two waves a round sweep in the plane of the picture, each time on another side: age, middle, size, turn (0 = up and to the right)
    bows = ((5, (0, 1.4, 0), 0.62, 118), (5, (0, 1.3, 0), 0.66, -52), (5, (0, 1.5, 0), 0.56, 168), (4, (0, 1.2, 0), 0.70, 22))
    for w in range(1, len(WAVES) + 1):
        a, at, s, roll = bows[w - 1]
        bow = Before(T(0, '', a, 'w_bow', a + 2), at, (s, s, 1), (0, 0, 0.4), corner=True, roll=roll, over={a: True},
                     grow=(a + 1, 1, (s * 1.06, s * 1.06, 1)), fade=[(a + 1, 1, 160)])
        G.fx(f'b4_x{w}', f'검광의 {what[w - 1]}: 일고여덟 줄이 일대를 가로지른다. 그어진 틱에는 눈부시고, 곧 가늘게 남아 다음 물결마다 다시 번쩍인다. 끝에 둥근 베기 하나. '
             '가까운 줄은 어느 쪽에서도 보이게 세 장이다. 마지막 호(64) 뒤에 한꺼번에 번쩍이고 부서지는 것까지 카드가 스스로 한다.'
             + (' 맨 앞의 두 장은 보이지 않는다: 바닥의 빛과 마지막 호의 그림이 검광보다 먼저 그려지게 할 뿐이다.' if w == 1 else ''), [*lines[w], bow], sounds=cuts[w - 1])
    G.fx('b4_r', '다시 나타남(59): 위에서 바닥까지 떨어지는 곧은 빛줄기, 착지(62)의 고리.',
         [Before(T(0, 'w_beam', 1, RAY, 5), (0, 0, 0), (1.9, 1.2, 1), (0, 6.2, -0.3), roll=90, grow=[(1, 2, (1.2, 0.9, 1), (0, 3.4, -0.3)), (3, 2, (0.7, 0.3, 1), (0, 1.6, -0.3))]),
          G.spark(T(0, 'star_0', 1, 'star_1', 2), (0, 3.4, 0), 2.6, 12),
          G.floor(T(0, '', 3, 'floor', 6), (0, FLOOR, 0), 3.4, tint=G.ICE),
          G.floor(T(0, '', 3, 'shock', 6), (0, FLOOR + 0.02, 0), 1.2, grow=(4, 2, 0.6))],
         sounds=[snd('entity.phantom.swoop', 0.5, 1.5), snd('item.trident.riptide_2', 0.3, 1.5)],
         after=['scoreboard players set #b4 skF 1'])

    # ---- 마지막 호
    def close(tl, roll):
        """a quarter of the last cut where it passes close to the camera: a flat ellipse in the plane of the picture, its right end a little higher,
        its left end out of the picture. (A real ring would pass behind the camera or through it.)"""
        a, b, lean = 5.6, 0.92, 10.0
        s = (a, b) if roll % 180 == 0 else (b, a)
        return Before(tl, (0, 1.5, 0), (s[0] / 4.8, s[1] / 4.8, 1), (-2.0, -0.18, 0.6), corner=True, roll=roll + lean, over={0: True})
    # the blade after the last cut lies there from 66 to 78. If the cut hits, the core stops the clip for three ticks, but not the pictures: the light on
    # it comes when the blade is there either way (69). Three cards round the blade, as in the stance: seen from all sides
    low = (-0.72, 0.77, -0.24), (-1.66, 0.77, -1.14)
    G.fx('b4_e', '마지막 큰 호(64): 왼쪽에서 앞을 지나 오른쪽 뒤로 일대를 한 바퀴 쓰는 흰 호와, 카메라 앞을 지나는 그 호의 가까운 쪽. 한 틱 뒤 모든 검광이 번쩍이며 빛이 자욱해지고, 67 부터 조각과 번개로 흩어진다.',
         [G.floor(T(0, 'floor', 2), (0, FLOOR, 0), 7.0, tint=G.ICE),
          *G.swing([(0, T(0, 'w_moon_s', 2, 'w_moon_t', 3, 'w_moon_b', 5)), (-90, T(0, 'w_moon_h', 1, 'w_moon_m', 3, 'w_moon_t', 4, 'w_moon_b', 6)),
                    (180, T(0, '', 1, 'w_moon_h', 2, 'w_moon_m', 4, 'w_moon_b', 6)), (90, T(0, '', 2, 'w_moon_h', 3, 'w_moon_t', 5, 'w_moon_b', 7))], (0, 1.3, 0), 8.5, G.rot(G.FWD, -5)),
          close(T(0, 'w_near_t', 1, 'w_near_u', 4), 180), close(T(0, 'w_near_m', 1, 'w_near_v', 4), 270), close(T(0, 'w_near_h', 1), 0),
          *(G.on_blade(T(0, '', 5, 'w_edge_0', 8, 'w_edge_1', 11), *low, roll, 0.9) for roll in (0, 120, -120)),
          # these three shine through as well: with the depth the floor would cut them off in one straight line
          Before(T(0, '', 4, 'w_bolt_1', 6), (0, 1.3, 1.0), 5.4 / 6, (0, 0, 0.4), roll=20, over={0: True}),
          Before(T(0, '', 6, 'w_bolt_0', 8), (0, 2.4, 0), 5.4 / 6, (-0.3, 0, 0), over={0: True}),
          Before(T(0, '', 3, 'w_fly_0', 6, 'w_fly_1', 12), (0, 1.3, 0.6), 4.6 / 6, (0, 0, 0.2), grow=[(3, 3, 6.6 / 6), (6, 6, 8.4 / 6)], over={0: True}),
          Before(T(0, '', 1, 'w_veil', 4), (0, 1.8, 0), 9.5 / 8, (0, 0, 2.3), fade=[(3, 0, 160)], over={0: True})],
         particles=G.flakes(G.dust((0, 1.4, 0), (3.0, 1.4, 3.0), 0.7, 22)),
         sounds=[snd('entity.player.attack.sweep', 1, 0.5), snd('entity.player.attack.strong', 1.6, 0.6), snd('item.mace.smash_ground_heavy', 0.6, 1.2),
                 snd('item.trident.thunder', 0.8, 1.25), snd('entity.warden.sonic_boom', 0.3, 1.8), snd('block.glass.break', 1, 0.6)])
    G.fx('b4_l', '남은 불티(72): 천천히 가라앉으며 옅어진다.',
         [Before(T(0, 'w_mote_0', 9, 'w_mote_1', 21), (0, 1.7, 0), 5.0 / 6, (0, 0, 0.6), grow=[(1, 8, 5.4 / 6, (0, -0.15, 0.6)), (9, 11, 5.8 / 6, (0, -0.35, 0.6))], fade=[(9, 11, 128)]),
          Before(T(0, 'w_mote_1', 7, 'w_mote_0', 18), (0, 1.9, 1.5), 7.0 / 6, (0, 0, 0), roll=140, grow=[(1, 6, 7.4 / 6, (0, -0.1, 0)), (7, 10, 7.8 / 6, (0, -0.3, 0))], fade=[(7, 10, 128)])],
         particles=[G.dust((0, 1.2, 0), (2.2, 1.0, 2.2), 0.5, 12)],
         sounds=[snd('block.glass.break', 0.6, 1.6), snd('block.amethyst_cluster.break', 0.7, 1.5), snd('block.amethyst_block.chime', 0.6, 1.4)])

    # ---- 적에게: 열 번의 빠른 베기는 기울기와 높낮이가 셋씩 돌고, 다시 나타난 뒤(#b4 = 1)의 한 번은 무겁다
    def limited(*sounds):
        return [f'execute if score #hit skF matches ..2 run {s}' for s in sounds]
    for n, roll, crit, cut in ((1, 34, 1.25, 2.0), (2, -52, 1.5, 1.75), (3, 78, 1.1, 1.9)):
        G.fx(f'b4_h{n}', f'템페스트의 빠른 베기가 들어간 틱 {n}: 짧은 칼자국. g/hit_8 이 차례로 부른다.',
             [Before(T(0, 'w_hit_0', 1, 'w_hit_1', 4), (0, 0.1, 0), 1.3 / 1.2, roll=roll, grow=(1, 3, 1.35 / 1.2), over={0: True})],
             after=limited(snd('entity.player.attack.crit', 0.5, crit), snd('entity.player.attack.sweep', 0.35, cut), snd('block.bone_block.hit', 0.35, 0.6 + crit / 2)))
    G.fx('b4_hh', '템페스트의 마지막 호가 들어간 틱: 몸을 가로지르는 큰 칼자국과 별빛. g/hit_8 이 부른다.',
         [Before(T(0, 'star_0', 1, 'star_1', 3), (0, 0, -0.02), 2.6 / 2, roll=20, over={0: True}),
          Before(T(0, 'w_hit_0', 2, 'w_hit_1', 6), (0, 0.1, 0), 2.2 / 1.2, roll=-14, grow=(2, 4, 2.4 / 1.2), over={0: True})],
         after=limited(snd('entity.player.attack.crit', 0.9, 0.8), snd('block.anvil.land', 0.35, 1.3), snd('block.bone_block.hit', 0.6, 0.6)))
    FN = G.FN
    # one enemy after the other gets the next of the three, and the first one in a tick the one after the first one of the last hit: so no enemy sees the
    # same picture all the time, however many are hit
    G.fx('hit_8', '템페스트가 들어간 틱: 셋이 차례로(#one8 = 이 틱의 첫 적에게 준 것), 마지막 호(#b4 = 1)는 큰 것으로.',
         before=[f'execute if score #b4 skF matches 1 run return run function {FN}/b4_hh',
                 'execute if score #hit skF matches 1 run scoreboard players operation #hit8 skF = #one8 skF', 'scoreboard players add #hit8 skF 1',
                 'execute unless score #hit8 skF matches 1..3 run scoreboard players set #hit8 skF 1',
                 'execute if score #hit skF matches 1 run scoreboard players operation #one8 skF = #hit8 skF',
                 *[f'execute if score #hit8 skF matches {n} run function {FN}/b4_h{n}' for n in (1, 2, 3)]])

    for name, (_, cards, *_) in G.FX.items():               # the pictures on the enemies are over long before a next use: they need no tag
        for c in cards if name.startswith('b4_') and not name.startswith('b4_h') else ():
            c.summon = lambda kind, of=c.summon: of(kind).replace('"rlk_sk_fx"', f'"rlk_sk_fx","{TAG}"')
