#!/usr/bin/env python3
"""The player's corner HUD (사용자 12-23): the gauges at the bottom left (BU burst energy, BE beta energy, HP) and the skill
panel at the bottom right (four round icons in a diamond, their keys and costs), drawn by one action bar line.

    python3 tools/build_player_hud.py [--datapack <pack root>] [--resourcepack <unpacked resource pack>] [--preview <out.png>]

Datapack (always): data/rlk/function/player/hud/def.mcfunction - every string the HUD is put together from, in storage
rlk:hud def, and the empty line rlk:hud v (what each part of the line is: PARTS below). player/hud/** (hand-written) picks
the strings by index and sends the line.
Resource pack (--resourcepack):
  assets/rlk/font/sk.json, assets/rlk/textures/font/sk/*.png   font rlk:sk: gauge squares, letters, discs, emblems, rings
  assets/minecraft/shaders/core/text.vsh, text.fsh             the corner anchor (below), soft edges for the HUD's glyphs
  assets/minecraft/textures/gui/sprites/hud/*.png              the vanilla HUD, transparent (hot bar, experience, air ...)
  assets/minecraft/textures/gui/sprites/spectator/*.png, lang  the spectator's menu: no icons, no words (a cutscene's camera is a
                                                               spectator's: a number key opens that menu); its key numbers: text.vsh
  assets/rlk/items/h/*.json                                    the weapon in the hot bar is not drawn either (GUI context empty)

How a line of the action bar gets into the corners
  The client draws the action bar around the middle of the screen: x = guiWidth / 2 - width / 2, text top = guiHeight - 72
  (Hud.extractOverlayMessage: translate (w / 2, h - 68), y -4). Every string here has a net advance of 0, so the line starts
  exactly at guiWidth / 2; a glyph T px above the lower screen edge has ascent T - 65. The x part needs the shader: core/text
  gets, for GUI text only, a mark in the vertex colour: red byte 254 = "x counts from the left edge", 253 = "from the right
  edge"; the green byte is the brightness, the blue byte (0 .. 15) the colour of PALETTE. guiWidth comes from the projection
  (ortho: ProjMat[0][0] = 2 / width), so it holds at every GUI scale and window size. Any other text keeps its place.
Glyph rules: a cell <= 256 px; TEX texels per GUI px; the cell's last column carries a pixel of alpha 1 / 255 (not drawn:
text.fsh drops it), so the advance is always width + 1.
"""
import argparse
import json
import struct
import sys
import zlib
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import build_dialogue as talk  # noqa: E402  (the shader parts of the spoken lines; this file owns text.vsh / text.fsh)
TEX, SS = 4, 4                  # texels per GUI px, samples per texel (each way)
LEFT, RIGHT = 254, 253          # the red byte of the mark
PALETTE = {'white': 0, 'burst': 1, 'ice': 2, 'amber': 3, 'trail': 4}
RGB = {0: (1.0, 1.0, 1.0), 1: (1.0, 0.36, 0.30), 2: (0.66, 0.88, 1.0), 3: (1.0, 0.76, 0.36), 4: (0.86, 0.20, 0.17)}


def mark(side, bright, pal='white'):
    return f'#{LEFT if side == "l" else RIGHT:02X}{bright:02X}{PALETTE[pal]:02X}'


# ------------------------------------------------------------------ shapes (GUI px, y down; boolean masks, sampled)
class Cell:
    def __init__(self, w, h):
        n = TEX * SS
        ys, xs = np.mgrid[0:h * n, 0:w * n]
        self.w, self.h, self.x, self.y = w, h, (xs + .5) / n, (ys + .5) / n

    def rect(self, x0, y0, x1, y1):
        return (self.x >= x0) & (self.x < x1) & (self.y >= y0) & (self.y < y1)

    def dist(self, cx, cy):
        return np.hypot(self.x - cx, self.y - cy)

    def disc(self, cx, cy, r):
        return self.dist(cx, cy) <= r

    def ring(self, cx, cy, r0, r1):
        d = self.dist(cx, cy)
        return (d >= r0) & (d <= r1)

    def poly(self, pts):
        inside = np.zeros(self.x.shape, bool)
        for (x0, y0), (x1, y1) in zip(pts, pts[1:] + pts[:1]):
            if y0 == y1:
                continue
            hit = (self.y >= min(y0, y1)) & (self.y < max(y0, y1))
            inside ^= hit & (self.x < x0 + (self.y - y0) * (x1 - x0) / (y1 - y0))
        return inside

    def bar(self, x0, y0, x1, y1, t):
        """a stroke of thickness t with square ends"""
        dx, dy = x1 - x0, y1 - y0
        n = np.hypot(dx, dy)
        ux, uy = dx / n, dy / n
        a = (self.x - x0) * ux + (self.y - y0) * uy
        b = np.abs((self.x - x0) * uy - (self.y - y0) * ux)
        return (a >= -t / 2) & (a <= n + t / 2) & (b <= t / 2)

    def angle(self, cx, cy):
        """degrees clockwise from straight up, 0 .. 360"""
        return np.degrees(np.arctan2(self.x - cx, cy - self.y)) % 360

    def alpha(self, mask, a=1.0):
        m = np.asarray(mask, float) * a
        h, w = m.shape
        return m.reshape(h // SS, SS, w // SS, SS).mean((1, 3))


def rot(pts, deg, cx=16.0, cy=16.0):
    r = np.radians(deg)
    c, s = np.cos(r), np.sin(r)
    return [(cx + x * c - y * s, cy + x * s + y * c) for x, y in pts]


def kite(l0, l1, w, at=.68):
    """a spear head along +x from l0 to l1, widest (half width w) at `at` of its length"""
    m = l0 + (l1 - l0) * at
    return [(l0, -.35), (m, -w), (l1, 0), (m, w), (l0, .35)]


def lens(length, w, bend=0.0, n=24):
    """a blade of light along x, both ends pointed; bend > 0 curves its middle down"""
    t = np.linspace(-1, 1, n)
    up = [(length * a, bend * (1 - a * a) - w * (1 - a * a)) for a in t]
    lo = [(length * a, bend * (1 - a * a) + w * .55 * (1 - a * a)) for a in t[::-1]]
    return up + lo


# ------------------------------------------------------------------ the glyphs: name -> (cell w, h, top above the screen's lower edge, alpha)
G = {}
CPS = {}
BASE = 0xE500


def glyph(name, w, h, top, alpha, texel=TEX):
    a = np.clip(np.rint(np.asarray(alpha) * 255), 0, 255).astype(np.uint8)
    assert a.shape == (h * texel, w * texel), (name, a.shape)
    a = a.copy()
    # the client refuses a font file in which a glyph's ascent (top - 65) is larger than its height: such a cell gets empty rows below
    pad = max(0, top - 65 - h)
    if pad:
        a, h = np.vstack([a, np.zeros((pad * texel, w * texel), np.uint8)]), h + pad
    assert w * texel <= 256 and h * texel <= 256, name
    if a[:, -1].max() == 0:
        a[0, -1] = 1
    G[name] = (w, h, top, a)
    CPS[name] = chr(BASE + len(CPS))


CELL, SQ, PITCH, CELLS = 5, 2, 8, 8          # a gauge cell: four squares of 2 px, 1 px apart; cells 8 px apart, 8 of them
ORDER = ((0, 0), (0, 3), (3, 0), (3, 3))     # a cell fills: upper left, lower left, upper right, lower right
ROW_X = 30                                   # the gauges' left edge from the screen's left edge
TOP = {'bu': 37, 'be': 28, 'hp': 18}         # the rows' upper edges above the screen's lower edge
HP_COLS, HP_ROWS = 40, 3
LBL_X = 9


def gauge_glyphs():
    for row in ('bu', 'be'):
        for k in range(1, 5):
            c = Cell(CELL, CELL)
            f = np.zeros(c.x.shape, bool)
            for x, y in ORDER[:k]:
                f |= c.rect(x, y, x + SQ, y + SQ)
            glyph(f'{row}_f{k}', CELL, CELL, TOP[row], c.alpha(f))
            if k < 4:
                e = np.zeros(c.x.shape, bool)
                for x, y in ORDER[k:]:
                    e |= c.rect(x, y, x + SQ, y + SQ)
                glyph(f'{row}_e{k}', CELL, CELL, TOP[row], c.alpha(e))
        # the glow over the cell that has just gained a square
        c = Cell(CELL + 6, CELL + 6)
        q = np.maximum(np.abs(c.x - 5.5), np.abs(c.y - 5.5))
        glyph(f'{row}_glow', CELL + 6, CELL + 6, TOP[row] + 3, c.alpha(np.clip(1 - np.maximum(q - 2.5, 0) / 3, 0, 1) ** 2, .8))
    for k in range(1, HP_ROWS + 1):
        c = Cell(SQ, 3 * HP_ROWS - 1)
        f = np.zeros(c.x.shape, bool)
        for i in range(k):
            y = 3 * (HP_ROWS - 1 - i)            # a column fills from below
            f |= c.rect(0, y, SQ, y + SQ)
        glyph(f'hp_f{k}', SQ, c.h, TOP['hp'], c.alpha(f))
        if k < HP_ROWS:
            glyph(f'hp_e{k}', SQ, c.h, TOP['hp'], c.alpha(c.rect(0, 0, SQ, c.h) & ~_under(c, k)))
    # the words
    for name, text, top, h in (('l_bu', 'BU', TOP['bu'], 5), ('l_be', 'BE', TOP['be'], 5), ('l_hp', 'HP', TOP['hp'] - 1, 6)):
        c = Cell(16, h)
        m = np.zeros(c.x.shape, bool)
        for i, ch in enumerate(text):
            m |= letter(c, ch, .5 + i * 7.6, .45, 6.4, h - .9)
        glyph(name, 16, h, top, c.alpha(m))
    # the dark plate under the gauges (1 texel per px: a soft gradient)
    w, h = 184, 52
    ys, xs = np.mgrid[0:h, 0:w]
    a = np.clip(1 - xs / w, 0, 1) ** 1.2 * np.clip((ys / h) * 1.5, 0, 1) ** 1.1
    glyph('plate', w, h, h, a * .62, texel=1)


def _under(c, k):
    """the lowest k squares and the gaps of an HP column"""
    m = np.zeros(c.x.shape, bool)
    for i in range(HP_ROWS):
        y = 3 * (HP_ROWS - 1 - i)
        if i < k:
            m |= c.rect(0, y, SQ, y + SQ)
        m |= c.rect(0, y + SQ, SQ, y + 3)
    return m


def letter(c, ch, x, y, w, h, t=.85):
    """wide technical capitals from strokes"""
    x0, x1, y0, y1, ym = x + t / 2, x + w - t / 2, y + t / 2, y + h - t / 2, y + h / 2
    s = {'B': [(x0, y0, x0, y1), (x0, y0, x1 - .5, y0), (x0, y1, x1, y1), (x0, ym, x1, ym), (x1 - .5, y0, x1 - .5, ym), (x1, ym, x1, y1)],
         'U': [(x0, y0, x0, y1), (x0, y1, x1, y1), (x1, y1, x1, y0)],
         'E': [(x0, y0, x0, y1), (x0, y0, x1, y0), (x0, ym, x1 - 1, ym), (x0, y1, x1, y1)],
         'H': [(x0, y0, x0, y1), (x1, y0, x1, y1), (x0, ym, x1, ym)],
         'P': [(x0, y0, x0, y1), (x0, y0, x1, y0), (x1, y0, x1, ym), (x0, ym, x1, ym)],
         '1': [(x1 - .6, y0, x1 - .6, y1), (x0 + .2, y0 + 1.1, x1 - .6, y0)],
         '2': [(x0, y0, x1, y0), (x1, y0, x1, ym), (x0, ym, x1, ym), (x0, ym, x0, y1), (x0, y1, x1, y1)],
         '3': [(x0, y0, x1, y0), (x1, y0, x1, y1), (x0 + .5, ym, x1, ym), (x0, y1, x1, y1)],
         '4': [(x0, y0, x0, ym), (x0, ym, x1, ym), (x1, y0, x1, y1)]}[ch]
    m = np.zeros(c.x.shape, bool)
    for q in s:
        m |= c.bar(*q, t)
    return m


# ------------------------------------------------------------------ the skill panel
IC = 32                                      # an icon cell; the disc's radius 13.5 at its middle
DISC_R = 13.5
MID = (-46, 46)                              # the diamond's middle: x from the right edge, y above the lower edge
OFF = 23.5
POS = {1: (-1, 0), 2: (0, -1), 3: (0, 1), 4: (1, 0)}      # 1 left, 2 top, 3 bottom, 4 right
KEY_AT = {1: (1, 1), 2: (1, 1), 3: (1, 23), 4: (23, 1)}     # the key's upper left corner in the icon cell (clear of the neighbours' costs)
COST_AT = (19, 20)                           # the cost's upper left corner in the icon cell
COST = {'be': (2, 2, 2, 2), 'bu': (3, 3, 4, 4)}
ARC = 8


def icon_top(n):
    return int(round(MID[1] - POS[n][1] * OFF + IC / 2))


def icon_x(n):
    return int(round(MID[0] + POS[n][0] * OFF - IC / 2))


def emblems():
    c = Cell(IC, IC)
    c.x, c.y = (c.x - 15.3) / .86 + 16, (c.y - 15.3) / .86 + 16
    z = lambda: np.zeros(c.x.shape, bool)
    e = {}
    # 1 트리플렛: three thrusts fanning out of one hand
    m = z()
    for deg, l1 in ((-58, 17.0), (-36, 20.5), (-14, 17.0)):
        m |= c.poly(rot([(x - 9.5, y) for x, y in kite(2.5, l1, 1.75)], deg, 16 + -1.2 + 9.5 * (np.cos(np.radians(deg)) - .81), 16 + 1.6 + 9.5 * (np.sin(np.radians(deg)) + .59)))
    e['be1'] = m & c.disc(16, 16, 11.4)
    # its follow-up: one long spear and the burst at its point
    m = c.poly(rot(kite(-10.5, 7.5, 2.3, .72), -36))
    for deg in (-81, -58, -14, 9):
        m |= c.poly(rot([(9.0, -.55), (12.0, 0), (9.0, .55), (6.6, 0)], deg, 16 + -2.4, 16 + 1.7))
    e['be1b'] = m
    # 2 슬래시: a drawn cut, a wide moon lying on its back with the blade's line under it
    moon = c.disc(16, 13.2, 9.8) & ~c.disc(16.9, 9.6, 9.6)
    e['be2'] = moon | c.poly(rot(lens(10.4, .8), 0, 16, 25.0)) | c.poly(rot(lens(5.2, .55), 0, 18.5, 10.2))
    # its follow-up: the second moon answers the first
    up = c.disc(16, 13.0, 9.4) & ~c.disc(16.6, 9.8, 9.4)
    dn = c.disc(16, 19.0, 9.4) & ~c.disc(15.4, 22.2, 9.4)
    e['be2b'] = (up & (c.y > 16.2)) | (dn & (c.y < 15.8))
    # 3 실드 브레이커: a shield split by a crack, its upper corner knocked off, the kick's arc under it
    sh = [(-7.2, -7.4), (0, -9.4), (7.2, -7.4), (7.2, .4), (4.6, 5.2), (0, 8.4), (-4.6, 5.2), (-7.2, .4)]
    crack = [(-9, 3.1), (-2.6, .3), (-.4, 1.7), (3.0, -3.9), (5.0, -3.0), (10, -8.6), (10, -7.0), (5.4, -1.3), (3.6, -2.0), (.3, 3.6), (-2.2, 2.1), (-9, 4.9)]
    body = c.poly(rot(sh, 0, 16, 15.6)) & ~c.poly(rot(crack, 0, 16, 15.6))
    e['be3'] = body | (c.ring(16, 14.2, 11.0, 12.0) & (c.y > 21.4))
    # 4 쇼크 웨이브: two crossing waves
    e['be4'] = c.poly(rot(lens(11.2, 1.75, 1.2), 45)) | c.poly(rot(lens(11.2, 1.75, 1.2), -45)) | (c.ring(9.4, 16, 12.0, 13.0) & (np.abs(c.y - 16) < 4.6) & (c.x > 16))
    # its follow-up: the wave that rises
    e['be4b'] = c.poly(rot(lens(11.4, 2.3, 2.4), -90, 14.4, 16)) | c.poly([(21.0, 12.4), (24.4, 16.2), (22.6, 16.2), (21.0, 14.5), (19.4, 16.2), (17.6, 16.2)]) | c.poly([(21.0, 17.0), (24.4, 20.8), (22.6, 20.8), (21.0, 19.1), (19.4, 20.8), (17.6, 20.8)])
    # burst (the skills come later; four emblems of our own): whirl, crown, three blades, nova
    m = z()
    for r, t, a0 in ((9.6, 1.9, 20), (6.5, 1.6, 140), (3.5, 1.3, 260)):
        a = (c.angle(16, 16) - a0) % 360
        w = t * np.clip(1 - a / 285, 0, 1)
        m |= (np.abs(c.dist(16, 16) - r + w / 2) <= w / 2) & (a < 285)
    e['bu1'] = m
    m = z()
    for x, top, w in ((0, -10, 2.3), (-4.5, -5.4, 1.9), (4.5, -5.4, 1.9), (-8.2, -.6, 1.6), (8.2, -.6, 1.6)):
        m |= c.poly([(16 + x, 16 + top), (16 + x * .62 + w, 16 + 4.0), (16 + x * .62 - w, 16 + 4.0)])
    e['bu2'] = m | c.poly([(7.2, 20.6), (16, 25.6), (24.8, 20.6), (24.8, 22.4), (16, 27.6), (7.2, 22.4)])
    m = z()
    for d in (0, 120, 240):
        m |= c.poly(rot([(-1.2, -10.4), (3.4, -4.6), (7.6, 2.6), (8.8, 5.2), (4.2, 1.8), (.6, -3.4)], d))
    e['bu3'] = m
    m = z()
    for i in range(8):
        r = 10.6 if i % 2 == 0 else 7.0
        m |= c.poly(rot([(0, -r), (1.5, -2.6), (-1.5, -2.6)], 45 * i))
    e['bu4'] = m | c.ring(16, 16, 1.3, 2.7)
    return c, e


def panel_glyphs():
    c, e = emblems()
    d = c.dist(16, 16)
    a = c.angle(16, 16)
    for n in POS:
        top = icon_top(n)
        glyph(f'disc_{n}', IC, IC, top, c.alpha(np.where(d <= DISC_R, .56 - .16 * (d / DISC_R) ** 2, 0)))
        glyph(f'rim_{n}', IC, IC, top, c.alpha(c.ring(16, 16, DISC_R - .75, DISC_R)))
        glyph(f'sel_{n}', IC, IC, top, c.alpha(np.where(c.ring(16, 16, DISC_R - .4, DISC_R + .9), 1, np.clip(1 - np.abs(d - DISC_R - .2) / 2.6, 0, 1) ** 2 * .55)))
        for k in range(1, ARC + 1):
            glyph(f'arc_{n}_{k}', IC, IC, top, c.alpha(c.ring(16, 16, DISC_R - .3, DISC_R + 1.5) & (a < 360 * k / ARC)))
        for k, al in enumerate((.80, .42, .18)):
            glyph(f'flash_{n}_{k}', IC, IC, top, c.alpha(np.where(d <= DISC_R, al, 0)))
        for key in (f'be{n}', f'bu{n}') + ((f'be{n}b',) if n != 3 else ()):
            glyph(key, IC, IC, top, c.alpha(e[key]))
        # the cost (a digit and a small cell of four squares) at the disc's lower right, the key at its outer side
        for cost in sorted({COST['be'][n - 1], COST['bu'][n - 1]}):
            k = Cell(13, 9)
            m = letter(k, str(cost), 1.2, 1.2, 4.2, 6.6, 1.05)
            for x, y in ORDER:
                m |= k.rect(6.9 + x * .75, 4.0 + y * .75, 6.9 + x * .75 + 1.5, 4.0 + y * .75 + 1.5)
            glyph(f'cost_{n}_{cost}', 13, 9, top - COST_AT[1], k.alpha(m))
        k = Cell(13, 9)
        glyph(f'costbg_{n}', 13, 9, top - COST_AT[1], k.alpha(np.where(_round(k, .1, .1, 12.9, 8.9, 1.6), .72, 0)))
        k = Cell(8, 8)
        box = k.rect(.2, .2, 7.8, 7.8) & ~(k.rect(.2, .2, 1.0, 1.0) | k.rect(7.0, .2, 7.8, 1.0) | k.rect(.2, 7.0, 1.0, 7.8) | k.rect(7.0, 7.0, 7.8, 7.8))
        num = letter(k, str(n), 2.3, 1.7, 3.4, 4.6, .85)
        glyph(f'keybg_{n}', 8, 8, top - KEY_AT[n][1], k.alpha(np.where(box, .78, 0)))
        glyph(f'key_{n}', 8, 8, top - KEY_AT[n][1], k.alpha(num | (box & ~(k.rect(.65, .65, 7.35, 7.35)))))
    # the right mouse button in the diamond's middle
    m = Cell(10, 14)
    body = _round(m, .6, .6, 9.4, 13.4, 4.2)
    inner = _round(m, 1.35, 1.35, 8.65, 12.65, 3.5)
    line = (body & ~inner) | (m.rect(4.6, .6, 5.4, 6.2) & body) | (m.rect(.6, 5.6, 9.4, 6.3) & body)
    glyph('mouse', 10, 14, MID[1] + 7, m.alpha(line | (inner & m.rect(6.1, 0, 10, 4.9))))
    # the dark corner under the panel
    w = h = 104
    ys, xs = np.mgrid[0:h, 0:w]
    q = np.hypot(xs - (w + MID[0]), ys - (h - MID[1])) / 60
    glyph('corner', w, h, h, np.clip(1 - q, 0, 1) ** 1.3 * .5, texel=1)


def _round(c, x0, y0, x1, y1, r):
    dx = np.maximum(np.maximum(x0 + r - c.x, c.x - (x1 - r)), 0)
    dy = np.maximum(np.maximum(y0 + r - c.y, c.y - (y1 - r)), 0)
    return (np.hypot(dx, dy) <= r) & c.rect(x0, y0, x1, y1)


# ------------------------------------------------------------------ strings (net advance 0)
SPACES = (256, 128, 64, 32, 16, 8, 4, 2, 1)
SP = {}
for _i, _w in enumerate(SPACES):
    SP[_w], SP[-_w] = chr(0xE4C0 + _i), chr(0xE4D0 + _i)


def move(n):
    s, out = (1 if n >= 0 else -1), ''
    n = abs(n)
    for w in SPACES:
        while n >= w:
            out += SP[s * w]
            n -= w
    return out


class Line:
    """glyphs at absolute x (from the anchor edge); text() closes the line back to 0"""
    def __init__(self):
        self.s, self.cur = '', 0

    def put(self, x, name):
        self.s += move(x - self.cur) + CPS[name]
        self.cur = x + G[name][0] + 1
        return self

    def text(self):
        return self.s + move(-self.cur)


def energy(row, n, filled):
    ln = Line()
    for i in range(CELLS):
        k = max(0, min(4, n - 4 * i))
        name = (f'{row}_f{k}' if k else None) if filled else (None if k == 4 else f'{row}_e{k}' if k else f'{row}_f4')
        if name:
            ln.put(ROW_X + PITCH * i, name)
    return ln.text()


def hp(n, filled):
    ln = Line()
    for i in range(HP_COLS):
        k = max(0, min(HP_ROWS, n - HP_ROWS * i))
        name = (f'hp_f{k}' if k else None) if filled else (None if k == HP_ROWS else f'hp_e{k}' if k else f'hp_f{HP_ROWS}')
        if name:
            ln.put(ROW_X + 3 * i, name)
    return ln.text()


def one(pairs):
    ln = Line()
    for x, name in pairs:
        ln.put(x, name)
    return ln.text()


# the parts of the line rlk:hud v.extra[i]: name -> index (the hand-written functions name the index; the test checks both)
PARTS = ('plate', 'corner', 'words', 'bu_e', 'bu_f', 'be_e', 'be_f', 'hp_e', 'hp_t', 'hp_f', 'glow',
         'disc', 'rim', 's1', 's2', 's3', 's4', 'flash', 'sel', 'arc', 'pad', 'cost', 'key')


def strings():
    d = {
        'bu_f': [energy('bu', n, True) for n in range(4 * CELLS + 1)],
        'bu_e': [energy('bu', n, False) for n in range(4 * CELLS + 1)],
        'be_f': [energy('be', n, True) for n in range(4 * CELLS + 1)],
        'be_e': [energy('be', n, False) for n in range(4 * CELLS + 1)],
        'hp_f': [hp(n, True) for n in range(HP_ROWS * HP_COLS + 1)],
        'hp_e': [hp(n, False) for n in range(HP_ROWS * HP_COLS + 1)],
        # the glow over the cell of square n (1 .. 32; 0 = none)
        'glow_be': [''] + [one([(ROW_X + PITCH * ((n - 1) // 4) - 3, 'be_glow')]) for n in range(1, 4 * CELLS + 1)],
        'glow_bu': [''] + [one([(ROW_X + PITCH * ((n - 1) // 4) - 3, 'bu_glow')]) for n in range(1, 4 * CELLS + 1)],
        'sel': [''] + [one([(icon_x(n), f'sel_{n}')]) for n in POS],
        # arc[n - 1][k]: k eighths of the ring around skill n; flash[n - 1][k]
        'arc': [[''] + [one([(icon_x(n), f'arc_{n}_{k}')]) for k in range(1, ARC + 1)] for n in POS],
        'flash': [[one([(icon_x(n), f'flash_{n}_{k}')]) for k in range(3)] for n in POS],
        # sk.be[n - 1], sk.bu[n - 1]: the emblem of skill n; sk.fu[n - 1]: of its follow-up; cost.be, cost.bu: all four costs
        'sk': {'be': [one([(icon_x(n), f'be{n}')]) for n in POS],
               'bu': [one([(icon_x(n), f'bu{n}')]) for n in POS],
               'fu': [one([(icon_x(n), f'be{n}b' if n != 3 else 'be3')]) for n in POS]},
        'cost': {m: one([(icon_x(n) + COST_AT[0], f'cost_{n}_{COST[m][n - 1]}') for n in POS]) for m in ('be', 'bu')},
    }
    fixed = {
        'plate': one([(0, 'plate')]), 'corner': one([(-104, 'corner')]),
        'words': one([(LBL_X, 'l_bu'), (LBL_X, 'l_be'), (LBL_X, 'l_hp')]),
        'disc': one([(icon_x(n), f'disc_{n}') for n in POS]), 'rim': one([(icon_x(n), f'rim_{n}') for n in POS]),
        'pad': one([(icon_x(n) + KEY_AT[n][0], f'keybg_{n}') for n in POS] + [(icon_x(n) + COST_AT[0], f'costbg_{n}') for n in POS]),
        'key': one([(icon_x(n) + KEY_AT[n][0], f'key_{n}') for n in POS] + [(MID[0] - 5, 'mouse')]),
    }
    color = {'plate': mark('l', 0), 'corner': mark('r', 0), 'words': mark('l', 235),
             'bu_e': mark('l', 92), 'bu_f': mark('l', 255, 'burst'), 'be_e': mark('l', 92), 'be_f': mark('l', 255),
             'hp_e': mark('l', 62), 'hp_t': mark('l', 255, 'trail'), 'hp_f': mark('l', 255), 'glow': mark('l', 255),
             'disc': mark('r', 0), 'rim': mark('r', 120), 'sel': mark('r', 255), 'arc': mark('r', 255, 'amber'),
             'flash': mark('r', 255), 'pad': mark('r', 10), 'cost': mark('r', 225, 'ice'), 'key': mark('r', 190),
             's1': mark('r', 110), 's2': mark('r', 110), 's3': mark('r', 110), 's4': mark('r', 110)}
    start = dict(fixed)
    start.update({'bu_e': d['bu_e'][0], 'bu_f': d['bu_f'][0], 'be_e': d['be_e'][0], 'be_f': d['be_f'][0],
                  'hp_e': d['hp_e'][-1], 'hp_t': '', 'hp_f': d['hp_f'][-1], 'glow': '', 'sel': '', 'arc': '', 'flash': '', 'cost': d['cost']['be'],
                  's1': d['sk']['be'][0], 's2': d['sk']['be'][1], 's3': d['sk']['be'][2], 's4': d['sk']['be'][3]})
    v = {'text': '', 'font': 'rlk:sk', 'shadow_color': 0, 'extra': [{'text': start[p], 'color': color[p]} for p in PARTS]}
    return d, v


def snbt(o):
    if isinstance(o, dict):
        return '{' + ','.join(f'{k}:{snbt(x)}' for k, x in o.items()) + '}'
    if isinstance(o, list):
        return '[' + ','.join(snbt(x) for x in o) + ']'
    if isinstance(o, str):
        return '"' + o + '"'
    return str(o)


# ------------------------------------------------------------------ writers
def png(a):
    h, w = a.shape
    raw = b''.join(b'\x00' + np.dstack([np.full((1, w, 3), 255, np.uint8), a[y:y + 1, :, None]]).tobytes() for y in range(h))
    chunk = lambda t, d: struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b''))


def blank(w, h):
    return png(np.zeros((h, w), np.uint8))


VSH = '''#version 330
#extension GL_ARB_separate_shader_objects : require

// core/text of the client with additions (rlk, tools/build_player_hud.py): GUI text whose colour carries the HUD's mark
// (red byte 254 / 253, blue byte 0 .. 15) counts its x from the left / right screen edge instead of from the middle; the spoken
// lines (red byte 252: tools/build_dialogue.py); and the key numbers of the spectator's menu are not drawn.

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
#include <minecraft:fog.glsl>
#include <minecraft:sample_lightmap.glsl>
#endif

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#ifdef IS_GUI
#include <minecraft:globals.glsl>
#endif

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
layout(location = 3) in ivec2 UV2;
#endif

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
uniform sampler2D Sampler2;
layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
#endif

layout(location = 2) out vec4 vertexColor;
layout(location = 3) out vec2 texCoord0;
#ifdef IS_GUI
layout(location = 4) out float rlkHud;
//TALK_DECL//
#endif

void main() {
    vec3 pos = Position;
    vec2 uv = UV0;
#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    vertexColor = Color * sample_lightmap(Sampler2, UV2);
#else
    vertexColor = Color;
#endif
#ifdef IS_GUI
    rlkHud = 0.0;
    rlkTalk = vec4(0.0);
    vec3 rlk = floor(Color.rgb * 255.0 + 0.5);
    if ((rlk.r == 254.0 || rlk.r == 253.0) && rlk.b < 16.0) {
        float w = 2.0 / abs(ProjMat[0][0]);
        float mid = floor(ceil(w - 0.01) * 0.5);
        pos.x += rlk.r == 254.0 ? -mid : floor(w + 0.01) - mid;
        rlkHud = 1.0;
        vec3 tint = vec3(1.0);
%s        vertexColor = vec4(tint * (rlk.g / 255.0), Color.a);
    }
//TALK_MAIN//
    // The spectator's menu (SpectatorGui.extractSlot: white text or its shadow whose line starts in the lowest 10 GUI px, over
    // the 182 px of the hot bar): off the screen. GameTime is 0 while no world is drawn: the title screen keeps its last line.
    else if (GameTime > 0.0 && (rlk == vec3(255.0) || rlk == vec3(63.0))) {
        int corner = gl_VertexIndex %% 4;
        float top = pos.y - (corner == 1 || corner == 2 ? 8.0 : 0.0);
        float mid = floor(ceil(2.0 / abs(ProjMat[0][0]) - 0.01) * 0.5);
        if (top > ceil(2.0 / abs(ProjMat[1][1]) - 0.01) - 10.5 && abs(pos.x - mid) < 92.0) {
            pos.x = -10000.0;
        }
    }
#endif
    gl_Position = ProjMat * ModelViewMat * vec4(pos, 1.0);
    texCoord0 = uv;
}
'''

FSH = '''#version 330
#extension GL_ARB_separate_shader_objects : require

// core/text of the client with additions (rlk, tools/build_player_hud.py): a HUD glyph (rlkHud, set by text.vsh) is
// averaged over the screen pixel (4 x 4 taps: its picture has 4 texels per GUI px) and is never cut at alpha 0.1; and the
// spoken lines (tools/build_dialogue.py).

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
#include <minecraft:fog.glsl>
#endif

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>

uniform sampler2D Sampler0;

#if !defined(IS_GUI) && !defined(IS_SEE_THROUGH)
layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
#endif

layout(location = 2) in vec4 vertexColor;
layout(location = 3) in vec2 texCoord0;
#ifdef IS_GUI
layout(location = 4) in float rlkHud;
//TALK_DECL//
#endif

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif

vec4 calculateFinalColor(vec4 color) {
    #ifdef OIT_ACCUMULATE
    color = sampleColorForAccumulation(color);
    #endif

    #if !defined(IS_SEE_THROUGH) && !defined(IS_GUI)

    #ifdef OIT_ACCUMULATE
    vec4 fogColor = vec4(FogColor.rgb * color.a, FogColor.a);
    #else
    vec4 fogColor = FogColor;
    #endif

    color = apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, fogColor);
    #endif

    return color;
}

void main() {
//TALK_MAIN//
    #ifdef IS_GRAYSCALE
    vec4 texColor = texture(Sampler0, texCoord0).rrrr;
    #else
    vec4 texColor = texture(Sampler0, texCoord0);
    #endif

    #ifdef IS_GUI
    if (rlkHud > 0.5) {
        vec2 dx = dFdx(texCoord0);
        vec2 dy = dFdy(texCoord0);
        float a = 0.0;
        for (int i = 0; i < 4; i++) {
            for (int j = 0; j < 4; j++) {
                a += texture(Sampler0, texCoord0 + dx * (float(i) * 0.25 - 0.375) + dy * (float(j) * 0.25 - 0.375)).a;
            }
        }
        texColor = vec4(1.0, 1.0, 1.0, a / 16.0);
    }
    #endif

    vec4 color = texColor * vertexColor * ColorModulator;

    #ifdef IS_GUI
    if (color.a < (rlkHud > 0.5 ? 0.008 : 0.1)) {
        discard;
    }
    #else
    if (color.a < 0.1) {
        discard;
    }
    #endif

    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #endif
}
'''

# the vanilla sprites that must not be seen (size as in the client's own files; no .mcmeta: drawn stretched)
BLANK = {'hotbar': (182, 22), 'hotbar_selection': (24, 23), 'hotbar_offhand_left': (29, 24), 'hotbar_offhand_right': (29, 24),
         'hotbar_attack_indicator_background': (18, 18), 'hotbar_attack_indicator_progress': (18, 18),
         'crosshair_attack_indicator_background': (16, 4), 'crosshair_attack_indicator_progress': (16, 4), 'crosshair_attack_indicator_full': (16, 16),
         'experience_bar_background': (182, 5), 'experience_bar_progress': (182, 5),
         'jump_bar_background': (182, 5), 'jump_bar_cooldown': (182, 5), 'jump_bar_progress': (182, 5),
         'locator_bar_background': (182, 5), 'air': (9, 9), 'air_bursting': (9, 9), 'air_empty': (9, 9),
         'crosshair': (15, 15)}          # the vanilla one (first person only); the aim mark of the shoulder view is ours (view/xhair)
# the spectator's menu (opened by a number key or the middle button while a cutscene holds the camera): icons and words
BLANK_SPEC = ('close', 'scroll_left', 'scroll_right', 'teleport_to_player', 'teleport_to_team')
MUTE = ['spectatorMenu.' + k for k in ('close', 'next_page', 'previous_page', 'root.prompt', 'team_teleport', 'team_teleport.prompt',
                                       'teleport', 'teleport.prompt')]


def spliced(text, decl, main):
    """the shader with the parts of the spoken lines (tools/build_dialogue.py) at their two marks"""
    for mark_, part in (('//TALK_DECL//\n', decl), ('//TALK_MAIN//\n', main)):
        assert text.count(mark_) == 1, mark_
        text = text.replace(mark_, part)
    return text


def write(p, data):
    p.parent.mkdir(parents=True, exist_ok=True)
    data = data.encode('utf-8') if isinstance(data, str) else data
    if not p.exists() or p.read_bytes() != data:
        p.write_bytes(data)
        return 1
    return 0


def resourcepack(rp):
    n = 0
    providers = [{'type': 'space', 'advances': {ch: w for w, ch in SP.items()}}]
    for name, (w, h, top, a) in G.items():
        n += write(rp / f'assets/rlk/textures/font/sk/{name}.png', png(a))
        providers.append({'type': 'bitmap', 'file': f'rlk:font/sk/{name}.png', 'ascent': top - 65, 'height': h, 'chars': [CPS[name]]})
    have = {f'{k}.png' for k in G}
    for p in (rp / 'assets/rlk/textures/font/sk').glob('*.png'):
        if p.name not in have:
            p.unlink()
            n += 1
    n += write(rp / 'assets/rlk/font/sk.json', json.dumps({'providers': providers}, ensure_ascii=True, indent=1) + '\n')
    tint = ''.join(f'        if (rlk.b == {i}.0) tint = vec3({r:.2f}, {g:.2f}, {b:.2f});\n' for i, (r, g, b) in RGB.items() if i)
    n += write(rp / 'assets/minecraft/shaders/core/text.vsh', spliced(VSH % tint, talk.VSH_DECL, talk.VSH_MAIN))
    n += write(rp / 'assets/minecraft/shaders/core/text.fsh', spliced(FSH, talk.FSH_DECL, talk.FSH_MAIN))
    for k, (w, h) in BLANK.items():
        n += write(rp / f'assets/minecraft/textures/gui/sprites/hud/{k}.png', blank(w, h))
    for k in BLANK_SPEC:
        n += write(rp / f'assets/minecraft/textures/gui/sprites/spectator/{k}.png', blank(16, 16))
    for lang in ('en_us', 'ko_kr'):         # merged: tools/build_player_rig.mjs keeps its own key in the same files
        p = rp / f'assets/minecraft/lang/{lang}.json'
        have = json.loads(p.read_text(encoding='utf-8')) if p.exists() else {}
        n += write(p, json.dumps({**have, **{k: '' for k in MUTE}}, ensure_ascii=False, indent=2, sort_keys=True) + '\n')
    for p in sorted((rp / 'assets/rlk/items/h').glob('*.json')):
        j = json.loads(p.read_text(encoding='utf-8'))
        for case in j['model'].get('cases', []):
            w = case['when'] if isinstance(case['when'], list) else [case['when']]
            if 'thirdperson_righthand' in w and 'gui' not in w:
                case['when'] = w + ['gui']
        n += write(p, json.dumps(j, ensure_ascii=False, indent=1))
    return n, len(providers) - 1


def preview(out, bg, states, scale=4):
    """the line drawn the way the client does (nearest neighbour), over a picture or a plain colour"""
    from PIL import Image
    if bg:
        img = Image.open(bg).convert('RGB')
    else:
        img = Image.new('RGB', (1920, 1080), (92, 118, 88))
    cv = np.asarray(img, float) / 255
    H, W = cv.shape[:2]
    gw, gh = -(-W // scale), -(-H // scale)
    mid = gw // 2
    inv = {v: k for k, v in CPS.items()}
    sp = {ch: w for w, ch in SP.items()}
    for part in states['extra']:
        c = part['color']
        r, g, b = int(c[1:3], 16), int(c[3:5], 16), int(c[5:7], 16)
        col = np.array(RGB[b]) * g / 255
        x = mid
        for ch in part['text']:
            if ch in sp:
                x += sp[ch]
                continue
            w, h, top, a = G[inv[ch]]
            k = a.shape[1] // w
            px = x - mid if r == LEFT else x - mid + W // scale
            py = gh - top
            big = np.kron(a, np.ones((max(1, scale // k), max(1, scale // k)))) if scale >= k else a[::k // scale, ::k // scale]
            X, Y = int(px * scale), int(py * scale) - (gh * scale - H)
            hh, ww = big.shape
            y0, x0 = max(0, Y), max(0, X)
            y1, x1 = min(H, Y + hh), min(W, X + ww)
            if y1 > y0 and x1 > x0:
                al = big[y0 - Y:y1 - Y, x0 - X:x1 - X] / 255
                al = np.where(al < .008, 0, al)[..., None]
                cv[y0:y1, x0:x1] = cv[y0:y1, x0:x1] * (1 - al) + col * al
            x += w + 1
        assert x == mid, part
    Image.fromarray((np.clip(cv, 0, 1) * 255).astype(np.uint8)).save(out)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--datapack', default=str(ROOT))
    ap.add_argument('--resourcepack')
    ap.add_argument('--preview')
    ap.add_argument('--bg')
    ap.add_argument('--scale', type=int, default=4)
    ap.add_argument('--state', default='', help='be=13,bu=20,hp=70,trail=92,sel=1,mode=bu,ready=1234,arc=1:5,flash=2:0,follow=1,glow=9')
    a = ap.parse_args()
    gauge_glyphs()
    panel_glyphs()
    d, v = strings()
    lines = ['# 자동 생성(tools/build_player_hud.py): 플레이어 HUD 의 글자열. 고치지 말고 생성기를 고칠 것',
             '# rlk:hud def = 조각들(번호로 고름), rlk:hud v = 액션바 한 줄(v.extra 의 순서: ' + ' '.join(f'{i} {p}' for i, p in enumerate(PARTS)) + ')',
             'data modify storage rlk:hud def set value ' + snbt(d),
             'data modify storage rlk:hud v set value ' + snbt(v)]
    f = Path(a.datapack) / 'data/rlk/function/player/hud/def.mcfunction'
    write(f, '\n'.join(lines) + '\n')
    print(f'HUD: {len(G)} glyphs, def.mcfunction {f.stat().st_size} bytes')
    if a.resourcepack:
        rp = Path(a.resourcepack)
        if not (rp / 'assets').is_dir():
            sys.exit(f'{rp}: not a resource pack root (no assets/)')
        n, m = resourcepack(rp)
        print(f'resource pack: font rlk:sk ({m} glyphs), core/text.vsh + .fsh, {len(BLANK) + len(BLANK_SPEC)} blank HUD sprites ({n} files written)')
    if a.preview:
        st = dict(x.split('=') for x in a.state.split(',') if x)
        i = {p: k for k, p in enumerate(PARTS)}
        ex = v['extra']
        be, bu, h = int(st.get('be', 13)), int(st.get('bu', 9)), int(st.get('hp', 88))
        ex[i['bu_f']]['text'], ex[i['bu_e']]['text'] = d['bu_f'][bu], d['bu_e'][bu]
        ex[i['be_f']]['text'], ex[i['be_e']]['text'] = d['be_f'][be], d['be_e'][be]
        t = int(st.get('trail', h))
        ex[i['hp_f']]['text'], ex[i['hp_e']]['text'], ex[i['hp_t']]['text'] = d['hp_f'][h], d['hp_e'][t], d['hp_f'][t]
        mode = st.get('mode', 'be')
        for n in POS:
            ex[i[f's{n}']]['text'] = d['sk'][mode][n - 1]
            on = str(n) in st.get('ready', '')
            ex[i[f's{n}']]['color'] = mark('r', 255 if on else 110, 'burst' if mode == 'bu' and on else 'white')
        if mode == 'bu':
            ex[i['rim']]['color'] = mark('r', 200, 'burst')
            ex[i['cost']] = {'text': d['cost']['bu'], 'color': mark('r', 255, 'burst')}
        ex[i['sel']]['text'] = d['sel'][int(st.get('sel', 0))]
        if 'follow' in st:
            n = int(st['follow'])
            ex[i[f's{n}']] = {'text': d['sk']['fu'][n - 1], 'color': mark('r', 255, 'amber')}
        if 'arc' in st:
            n, k = map(int, st['arc'].split(':'))
            ex[i['arc']]['text'] = d['arc'][n - 1][k]
        if 'flash' in st:
            n, k = map(int, st['flash'].split(':'))
            ex[i['flash']]['text'] = d['flash'][n - 1][k]
        if 'glow' in st:
            ex[i['glow']]['text'] = d['glow_be'][int(st['glow'])]
        preview(a.preview, a.bg, v, a.scale)


if __name__ == '__main__':
    main()
