#!/usr/bin/env python3
"""How big the game makes the picture that holds all item pictures of a resource pack (the item atlas).

    python3 -I tools/dev/atlas_px.py <unpacked RP>

The client packs every item picture into one picture whose sides are powers of two. This pack is meant to fit into 4096 x 4096. It holds far fewer texels than that, but the large pictures can lie
so badly that the client doubles a side, and with it the graphics memory of the atlas. So this tool does not count texels: it packs as the client 26.3 does (Stitcher: the highest first, among equals
the widest; a tree of free rectangles). It exits with 1 when the atlas is larger than 4096 x 4096. The client writes the same into its log: 「Created: 4096x4096x0 minecraft:textures/atlas/items.png-atlas」.

What the client packs: the pictures named in assets/minecraft/atlases/items.json, every picture under textures/item/ of every namespace, and its own item pictures and armour trims (16 x 16). An animated
picture counts with one frame. Around every picture lies a border of one texel, of two or four with anisotropic filtering: all three are tried.

When it is too large, another shape of the same large picture usually helps: WIDE in tools/build_skill_room.py, COLS in tools/raiden_fx/bolts.py.
"""
import json
import sys
from pathlib import Path

FIT = 4096
VANILLA = 831 + 64                                      # the game's own item pictures and armour trims


def png_size(f):
    head = f.read_bytes()[:24]
    return int.from_bytes(head[16:20], 'big'), int.from_bytes(head[20:24], 'big')


def frame_size(f):
    """the size of one frame: an animated picture without sizes in its .mcmeta has square frames"""
    w, h = png_size(f)
    meta = Path(f'{f}.mcmeta')
    anim = json.loads(meta.read_text(encoding='utf-8')).get('animation') if meta.exists() else None
    if anim is None:
        return w, h
    side = min(w, h)
    if 'width' in anim or 'height' in anim:
        return anim.get('width', w if 'height' in anim else side), anim.get('height', h if 'width' in anim else side)
    return side, side


def pictures(rp):
    """{id: size} of the pack's own pictures in the atlas"""
    out = {}
    for src in json.loads((rp / 'assets/minecraft/atlases/items.json').read_text(encoding='utf-8')).get('sources', []):
        ns, _, path = src.get('resource', '').rpartition(':')
        f = rp / 'assets' / (ns or 'minecraft') / 'textures' / f'{path}.png'
        if f.exists():
            out[f] = frame_size(f)
    for f in (rp / 'assets').glob('*/textures/item/**/*.png'):
        out[f] = frame_size(f)
    return out


class Region:
    """a free rectangle; when a picture lies in it, what is left of it is cut into smaller ones"""
    __slots__ = ('w', 'h', 'full', 'parts')

    def __init__(self, w, h):
        self.w, self.h, self.full, self.parts = w, h, False, None

    def add(self, w, h):
        if self.full or w > self.w or h > self.h:
            return False
        if w == self.w and h == self.h and self.parts is None:
            self.full = True
            return True
        if self.parts is None:
            right, below = self.w - w, self.h - h
            self.parts = [Region(w, h)]
            if right > 0 and below > 0:
                if max(self.h, right) >= max(self.w, below):
                    self.parts += [Region(w, below), Region(right, self.h)]
                else:
                    self.parts += [Region(right, h), Region(self.w, below)]
            elif right == 0:
                self.parts.append(Region(w, below))
            else:
                self.parts.append(Region(right, h))
        return any(p.add(w, h) for p in self.parts)


def power(v):
    return 1 << (v - 1).bit_length() if v > 0 else 0


def stitch(sizes, border):
    """-> the sides of the atlas"""
    regions, wide, high = [], 0, 0
    todo = [(h + 2 * border, w + 2 * border) for w, h in [*sizes, *[(16, 16)] * VANILLA]]
    for h, w in sorted(todo, reverse=True):
        if any(r.add(w, h) for r in regions):
            continue
        # no room: the atlas grows to the right when only its width would double by it, downwards when only its height would, and otherwise along its shorter side
        wider, higher = power(wide) != power(wide + w), power(high) != power(high + h)
        if wider if wider != higher else power(wide) <= power(high):
            high = high or power(h)
            region, wide = Region(power(wide + w) - wide, high), power(wide + w)
        else:
            region, high = Region(wide, power(high + h) - high), power(high + h)
        region.add(w, h)
        regions.append(region)
    return power(wide), power(high)


if __name__ == '__main__':
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    sizes = pictures(Path(sys.argv[1]))
    if not sizes:
        sys.exit('atlas_px: no item pictures there')
    big = {b: stitch(sizes.values(), b) for b in (1, 2, 4)}
    texels = sum(w * h for w, h in sizes.values())
    print(f'item atlas: {len(sizes)} pictures, {texels / 1e6:.2f} M texels; ' + ', '.join(f'border {b}: {w} x {h}' for b, (w, h) in big.items()))
    if any(max(s) > FIT for s in big.values()):
        print(f'atlas_px: larger than {FIT} x {FIT}. The largest pictures: ' + ', '.join(f'{f.parent.name}/{f.name} {w} x {h}' for f, (w, h) in sorted(sizes.items(), key=lambda x: -x[1][0] * x[1][1])[:6]))
        sys.exit(1)
