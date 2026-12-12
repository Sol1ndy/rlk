#!/usr/bin/env python3
"""lz_equal.py <old roguelike> <new roguelike>: the sliced zone builds leave the same blocks as the old one-tick builds.

For every room/lz file of the new tree (old = a tree from before round Z's second step of tools/flatten_zones.py, e.g.
`git archive origin/wip/z roguelike/data | tar -x -C <dir>`):
  1. form: every command carries the guard of its slice, slices are 1..n in file order, the file ends with `return n`;
  2. the lines after the first section (terrain, pits, water, props) are the old lines, in the old order;
  3. the first section (plain fills) replayed on a world of unknown blocks leaves, position by position, what the old
     section leaves (the same positions written, the same block at each) - so what follows sees the same world;
  4. no slice ends while a fluid or a falling block placed so far waits for a later line to hold it (the tool's own rule,
     recomputed here on the final file).
Prints the totals; exit 1 on the first difference.
"""
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True
old_root, new_root = Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve()
sys.path.insert(0, str(new_root / 'tools'))
import flatten_zones as fz  # noqa: E402

LZ = 'data/rlk/function/room/lz'
G = re.compile(r'^execute if score #zs room matches (\d+) (run |positioned )')


def prefix_end(cmds):
    caps = [d[1] for t, d, _ in cmds if t == 'f' and d[6] == 'minecraft:polished_deepslate']
    return fz.terrain_start(cmds, caps[-1] - 210) if caps else 0


def world(cmds):
    g = {}
    for t, d, _ in cmds:
        if t != 'f':
            continue
        x0, y0, z0, x1, y1, z1, blk = d
        for x in range(x0, x1 + 1):
            for y in range(y0, y1 + 1):
                for z in range(z0, z1 + 1):
                    g[(x, y, z)] = blk
    return g


def main():
    files = sorted((new_root / LZ).glob('*.mcfunction'))
    tot = {'files': 0, 'slices': 0, 'old_writes': 0, 'new_writes': 0, 'max_slices': 0}
    for p in files:
        new = p.read_text(encoding='utf-8').splitlines()
        old = (old_root / LZ / p.name).read_text(encoding='utf-8').splitlines()
        # 1. form
        ks = []
        for ln in new:
            if ln.startswith('#') or not ln.strip():
                continue
            m = G.match(ln)
            if m:
                ks.append(int(m.group(1)))
                continue
            assert re.fullmatch(r'return \d+', ln) and ln == new[-1], (p.name, ln)
        n = int(new[-1].split()[1])
        assert ks and ks[0] == 1 and ks[-1] == n and all(b - a in (0, 1) for a, b in zip(ks, ks[1:])), (p.name, 'slice order')
        plain = fz.unguard(new)
        co, cn = fz.parse(old), fz.parse(plain)
        ko, kn = prefix_end(co), prefix_end(cn)
        # 2. the rest
        assert [c[2] for c in co[ko:]] == [c[2] for c in cn[kn:]], (p.name, 'lines after the first section differ')
        # 3. the first section
        wo, wn = world(co[:ko]), world(cn[:kn])
        assert wo == wn, (p.name, 'first section leaves other blocks', len(wo), len(wn))
        tot['old_writes'] += sum(fz.vol(d[:6]) for t, d, _ in co[:ko] if t == 'f')
        tot['new_writes'] += sum(fz.vol(d[:6]) for t, d, _ in cn[:kn] if t == 'f')
        # 4. slice ends
        cost, need = fz.replay(cn)
        live = [i for i, c in enumerate(cn) if c[0] != 'c']
        assert len(live) == len(ks), p.name
        wait = 0
        for j, i in enumerate(live[:-1]):
            wait = max(wait, need[i])
            if ks[j + 1] != ks[j]:
                assert wait <= i, (p.name, 'slice', ks[j], 'ends before line', wait, 'holds what it placed')
        tot['files'] += 1
        tot['slices'] += n
        tot['max_slices'] = max(tot['max_slices'], n)
    print('lz_equal:', ' '.join(f'{k} {v}' for k, v in tot.items()), '- OK')


if __name__ == '__main__':
    main()
