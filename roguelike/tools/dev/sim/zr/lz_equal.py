#!/usr/bin/env python3
"""lz_equal.py <old roguelike> <new roguelike>: the sliced zone builds leave the same blocks as the old one-tick builds.

For every room/lz file of the new tree (old = a tree from before round Z's second step of tools/flatten_zones.py, e.g.
`git archive origin/wip/z roguelike/data | tar -x -C <dir>`):
  1. form: every command carries the guard of its slice, slices are 1..n in file order, the file ends with `return n`
     (slice n, the one built when the door opens, may be empty);
  2. the lines after the first section (terrain, pits, water, props) are the old lines, in the old order, except that the
     lines of slice n were taken out and put at the end in their old order; every line that now runs before one it used to
     run after touches none of its blocks (recomputed here: a prop line touches its offsets and the block below each), and
     no prop of an earlier slice has a block at y >= 211 (above the walls) unless the file is counted in `tall_early`;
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


REL = re.compile(r'~(-?\d*) ~(-?\d*) ~(-?\d*)')
_P = {}


def touch(c):
    """(points, boxes) a line reads or writes"""
    t, d, _ = c
    if t == 'f':
        return set(), [d[:6]]
    if t == 's':
        return {d[:3], (d[0], d[1] - 1, d[2])}, []
    if t == 'e':
        x, y, z, fn = d
        name = fn.rsplit('/', 1)[1]
        if name not in _P:
            pts = set()
            for ln in (new_root / 'data/rlk/function/room/prop' / f'{name}.mcfunction').read_text(encoding='utf-8').splitlines():
                if not ln.startswith('#') and ln.strip():
                    a, b, c2 = REL.search(ln).groups()
                    q = (int(a or 0), int(b or 0), int(c2 or 0))
                    pts |= {q, (q[0], q[1] - 1, q[2])}
            _P[name] = pts
        return {(x + a, y + b, z + c2) for a, b, c2 in _P[name]}, []
    return set(), []


def meet(a, b):
    (pa, ba), (pb, bb) = a, b
    if pa & pb:
        return True
    for pts, boxes in ((pa, bb), (pb, ba)):
        if any(x[0] <= q[0] <= x[3] and x[1] <= q[1] <= x[4] and x[2] <= q[2] <= x[5] for q in pts for x in boxes):
            return True
    return any(fz.overlap(x, y) for x in ba for y in bb)


def split(ro, head, tail, first):
    """ro as a merge of head and tail (both in order): the index list of the tail lines in ro, or None"""
    i = j = 0
    idx = []
    for k, ln in enumerate(ro):
        h, t = i < len(head) and head[i] == ln, j < len(tail) and tail[j] == ln
        if h and (first == 'h' or not t):
            i += 1
        elif t:
            j += 1
            idx.append(k)
        else:
            return None
    return idx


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
    tot = {'files': 0, 'slices': 0, 'old_writes': 0, 'new_writes': 0, 'max_slices': 0, 'door_lines': 0, 'door_files': 0, 'tall_early': 0}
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
        assert ks and ks[0] == 1 and ks[-1] in (n - 1, n) and all(b - a in (0, 1) for a, b in zip(ks, ks[1:])), (p.name, 'slice order')
        plain = fz.unguard(new)
        co, cn = fz.parse(old), fz.parse(plain)
        ko, kn = prefix_end(co), prefix_end(cn)
        # 2. the rest
        live_n = [i for i, c in enumerate(cn) if c[0] != 'c']
        assert len(live_n) == len(ks), p.name
        last = {i for i, k in zip(live_n, ks) if k == n}
        assert all(i >= kn and cn[i][0] == 'e' for i in last), (p.name, 'the door slice holds something else than props')
        ro = [c for c in co[ko:] if c[0] != 'c']
        head = [cn[i][2] for i in live_n if i >= kn and i not in last]
        tail = [cn[i][2] for i in live_n if i in last]
        raw = [c[2] for c in ro]
        idx = split(raw, head, tail, 'h')
        if idx is None:
            idx = split(raw, head, tail, 't')
        assert idx is not None and len(idx) == len(tail), (p.name, 'lines after the first section differ')
        assert [c[2] for c in co[ko:] if c[0] == 'c'] == [c[2] for c in cn[kn:] if c[0] == 'c'], (p.name, 'comments differ')
        mv = set(idx)
        for a in idx:
            ta = touch(ro[a])
            for b in range(a + 1, len(ro)):
                if b not in mv:
                    assert not meet(ta, touch(ro[b])), (p.name, 'a line that stays touches a moved one', ro[a][2], ro[b][2])
        early = any(c[0] == 'e' and max(q[1] for q in touch(c)[0]) >= 211 for k, c in enumerate(ro) if k not in mv)
        tot['tall_early'] += early
        tot['door_lines'] += len(idx)
        tot['door_files'] += bool(idx)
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
