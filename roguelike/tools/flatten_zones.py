#!/usr/bin/env python3
"""Flat zone floors (구역 높이 없앰): every zone of every room layout stands on the same floor, every door is cut at floor
level on both sides, so no zone needs a hill or a ramp to reach a door.

    python3 tools/flatten_zones.py            rewrite F:room/data + F:room/lz/* in place, print a summary
    python3 tools/flatten_zones.py --check    the same, but write nothing; exit 1 when a file would change

The room layouts (F:room/data, storage rlk:room L.*) and the zone builds (F:room/lz/<fn>_<theme>) are the output of
build/layouts3.py, which is not in this repository. That generator gave every zone a floor height `by` (0..5: floor
block y 200 + by, walls y 201..210 + by), cut each door at the higher zone's floor (door data h = the higher by,
y0 y1 l0 l1 my = 201..207 + h, wall-top marker tm = 210 + the lower by) and raised a hill (`hill_for`) in the lower zone
from its floor up to that door. This tool takes the feature out of that output and is a no-op on flat output (running
it twice changes nothing):

  F:room/data   every zone by:0 cy:201, every door h:0 y0:201 y1:205 l0:206 l1:207 my:201 tm:210.
  F:room/lz/*   a zone with by = b > 0 is lowered by b: its cell walls / light / wall top end at y 210 / 209 / 210,
                floor / wall patterns, inner terrain (gentle mounds, cliffs + ramps, rock pillars, rocks from the walls),
                pits, water, props and torches keep their place relative to the floor (wall patterns that lay below
                the raised floor are dropped), and the raised base itself (the columns up to y 200 + b) is gone.
                In front of every door that used to be higher than the zone, the hill is removed: the raised terrain
                reachable from the door's front row going only downhill (each step to a neighbour that is still above
                the zone's floor and not higher than where it comes from) - its columns, the stairs / plants / fences
                on it are dropped and the props standing on it move down onto the floor.
  Zones with by 0 and no hill are left alone, and so is everything outside the zones' own build files (lz files that
  no layout references, the chapter-boss / Raiden layouts, which are flat already).

Rerun this after regenerating with build/layouts3.py (better: give that generator by = 0 and no hill_for).

Round Z (lane ZR), the second step, on every F:room/lz/* file (it also is a no-op on its own output):

  cheaper   the first section of a build (cells, floor / wall patterns, the wall top: plain fills only) wrote most blocks
            two or three times - a 20 x 10 x 20 box of wall block, then the same box of air, the whole wall-top layer and then
            its inside as air again: on average 21 000 block changes to leave 3 600 blocks. Every fill of that section is
            cut down to the part no later fill of the section overwrites (box minus boxes, exact), so each position is
            written once and the section leaves exactly the same blocks whatever was there before
            (tools/dev/sim/zr/lz_equal.py replays both).
  sliced    every command gets a guard `execute if score #zs room matches <k> ...` and the file ends with `return <n>`:
            one call builds slice k only and answers the slice count. Slices are runs of lines in the old order, cut by
            a budget of block changes (SLICE_BUDGET, counted by replaying the build on an erased area), never where a
            fluid or a falling block placed so far still waits for a later line to hold it (`slice_cuts`). The game
            builds one slice a tick ahead of the door (room/zb_slice, room/zb_tick; room/zone_build finishes the rest
            at once), so no single tick carries a whole zone.
  door      the last slice is not built ahead: it is built in the tick the door opens (room/zb_step stops before it,
            room/zone_build -> room/zb_rest runs it). It holds every prop with a block above the 10-block walls
            (y >= WALL_TOP: a tree top would show over the wall of the room before while the door is still closed)
            and every later prop that touches a block one of them touches or the block below it (`door_slice`); those
            lines are moved to the end of the file in their old order. A file without such a prop has an empty last
            slice.
"""
import json
import re
import sys
from collections import deque
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FN = ROOT / 'data/rlk/function/room'
DATA = FN / 'data.mcfunction'
LZ = FN / 'lz'
THEMES = (1, 2, 3, 4, 5, 7)
CAPS = {'minecraft:tuff', 'minecraft:podzol', 'minecraft:red_sand'}   # the themes' u / u2 (the terrain columns' top)
DATA_NOTE = ' (그 뒤 tools/flatten_zones.py 로 구역 높이를 없앰)'
FLAT_DOOR = 'h:0,y0:201,y1:205,l0:206,l1:207,my:201'

# round Z: slices (see the module doc). One slice = at most about SLICE_BUDGET cost units: 1 per block that changes on an
# erased area, CMD_COST per command, POS_COST per position a fill walks without changing it.
SLICE_BUDGET = 1200
CUT_MIN = 64
CMD_COST = 2
POS_COST = 0.02
GUARD = 'execute if score #zs room matches '
GUARD_RE = re.compile(r'^execute if score #zs room matches (\d+) (?:run (.+)|(positioned .+))$')
SLICE_NOTE = '# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다'
SLICE_NOTE_HEAD = '# 조각 지음(tools/flatten_zones.py)'
WALL_TOP = 211                                          # the first y above the 10-block walls (201..210)
FLUIDS = ('minecraft:water', 'minecraft:lava')
FALLING = ('minecraft:sand', 'minecraft:red_sand', 'minecraft:gravel', 'minecraft:anvil', 'minecraft:pointed_dripstone')
PROP = ROOT / 'data/rlk/function/room/prop'

LAYOUT_RE = re.compile(r'^data modify storage rlk:room L\.(\w+) append value (\{.*\})$')
FILL_RE = re.compile(r'^fill (-?\d+) (-?\d+) (-?\d+) (-?\d+) (-?\d+) (-?\d+) (\S+)$')
SET_RE = re.compile(r'^setblock (-?\d+) (-?\d+) (-?\d+) (\S+)( keep)?$')
EXE_RE = re.compile(r'^execute positioned (-?\d+) (-?\d+) (-?\d+) (run function rlk:room/prop/\w+)$')


def snbt_to_json(s):
    s = re.sub(r'([{,])(\w+):', r'\1"\2":', s)
    return json.loads(re.sub(r':(-?\d+)b\b', r':\1', s))


# ------------------------------------------------------------------------------------------------------- the layouts
def load_layouts(text):
    out = []
    for ln in text.splitlines():
        m = LAYOUT_RE.match(ln)
        if m:
            out.append(snbt_to_json(m.group(2)))
    return out


def flat_data(text):
    lines = text.splitlines()
    out = []
    for i, ln in enumerate(lines):
        if i == 0 and ln.startswith('#') and DATA_NOTE not in ln:
            ln += DATA_NOTE
        m = LAYOUT_RE.match(ln)
        if m:
            rec = snbt_to_json(m.group(2))
            nz, nd = len(rec['zones']), len(rec['doors'])
            ln, kz = re.subn(r',by:\d+,cy:\d+,', ',by:0,cy:201,', ln)
            ln, kd = re.subn(r',h:\d+,y0:\d+,y1:\d+,l0:\d+,l1:\d+,my:\d+,', ',' + FLAT_DOOR + ',', ln)
            ln, kt = re.subn(r',tm:\d+\}', ',tm:210}', ln)
            assert (kz, kd, kt) == (nz, nd, nd), (m.group(1), kz, kd, kt, nz, nd)
            chk = snbt_to_json(LAYOUT_RE.match(ln).group(2))
            assert all(z['by'] == 0 and z['cy'] == 201 for z in chk['zones'])
            assert all((d['h'], d['y0'], d['y1'], d['l0'], d['l1'], d['my'], d['tm']) == (0, 201, 205, 206, 207, 201, 210)
                       for d in chk['doors'])
        out.append(ln)
    return '\n'.join(out) + ('\n' if text.endswith('\n') else '')


# ------------------------------------------------------------------------------------------------------- a zone build
def interior(z):
    s = set()
    for c in z['cells']:
        for x in range(c['ix0'], c['ix1'] + 1):
            for zz in range(c['iz0'], c['iz1'] + 1):
                s.add((x, zz))
    return s


def pit_cells(z):
    s = set()
    for p in z['pits']:
        for x in range(p['x0'], p['x1'] + 1):
            for zz in range(p['z0'], p['z1'] + 1):
                s.add((x, zz))
    return s


def rect_cells(x0, z0, x1, z1):
    return {(x, zz) for x in range(x0, x1 + 1) for zz in range(z0, z1 + 1)}


def door_front(d, inside):
    """the zone's cells right inside door d (the row against the wall opening)"""
    if d['x1'] - d['x0'] == 1:          # the opening crosses a wall plane at x (two walls thick), the door runs along z
        cells = [(x, zz) for zz in range(d['z0'], d['z1'] + 1) for x in (d['x0'] - 1, d['x1'] + 1)]
    else:
        assert d['z1'] - d['z0'] == 1, d
        cells = [(x, zz) for x in range(d['x0'], d['x1'] + 1) for zz in (d['z0'] - 1, d['z1'] + 1)]
    return [c for c in cells if c in inside]


def parse(lines):
    """[(kind, data, raw)]: kind f (fill: x0 y0 z0 x1 y1 z1 block), s (setblock: x y z block keep), e (prop), c (other)"""
    out = []
    for ln in lines:
        m = FILL_RE.match(ln)
        if m:
            v = list(map(int, m.groups()[:6]))
            x0, x1 = sorted((v[0], v[3]))
            y0, y1 = sorted((v[1], v[4]))
            z0, z1 = sorted((v[2], v[5]))
            out.append(('f', (x0, y0, z0, x1, y1, z1, m.group(7)), ln))
            continue
        m = SET_RE.match(ln)
        if m:
            out.append(('s', (int(m.group(1)), int(m.group(2)), int(m.group(3)), m.group(4), m.group(5) or ''), ln))
            continue
        m = EXE_RE.match(ln)
        if m:
            out.append(('e', (int(m.group(1)), int(m.group(2)), int(m.group(3)), m.group(4)), ln))
            continue
        assert ln.startswith('#') or not ln.strip(), ln
        out.append(('c', None, ln))
    return out


def terrain_start(cmds, b):
    """index of the first terrain line: after the last wall-top cap (polished deepslate at y 210 + b) and its air lines"""
    k = max(i for i, (t, d, _) in enumerate(cmds) if t == 'f' and d[6] == 'minecraft:polished_deepslate')
    assert cmds[k][1][1] == cmds[k][1][4] == 210 + b, cmds[k]
    k += 1
    while k < len(cmds) and cmds[k][0] == 'f' and cmds[k][1][6] == 'minecraft:air' and cmds[k][1][1] == cmds[k][1][4] == 210 + b:
        k += 1
    return k


def columns(cmds, k0, b):
    """terrain columns from index k0: {line index: (rect, t, its line indices)}; a column = body y 201..t-1 + cap (a
    theme's u block) at t on the same rectangle, or the cap alone when t = 201"""
    cols = {}
    i = k0
    while i < len(cmds):
        t, d, _ = cmds[i]
        if t == 'f':
            x0, y0, z0, x1, y1, z1, blk = d
            nx = cmds[i + 1] if i + 1 < len(cmds) else None
            if (y0 == 201 and nx and nx[0] == 'f' and nx[1][6] in CAPS and (nx[1][0], nx[1][2], nx[1][3], nx[1][5]) == (x0, z0, x1, z1)
                    and nx[1][1] == nx[1][4] == y1 + 1):
                cols[i] = cols[i + 1] = ((x0, z0, x1, z1), y1 + 1, (i, i + 1))
                i += 2
                continue
            if y0 == y1 == 201 and blk in CAPS and b <= 1:
                cols[i] = ((x0, z0, x1, z1), 201, (i,))
        i += 1
    return cols


def heightmap(cols, z, inside, pits):
    """top block y of every interior cell off the pits: the zone's floor (200 + by) or its highest terrain column"""
    b = z['by']
    H = {c: 200 + b for c in inside if c not in pits}
    for i, (r, t, idx) in cols.items():
        if i != idx[0]:
            continue
        for c in rect_cells(*r):
            if c in H:
                H[c] = max(H[c], t)
    return H


def hills(H, z, doors):
    """the cells of the hills in front of the doors that are higher than the zone (see the module doc)"""
    b = z['by']
    base = 200 + b
    U = set()
    for d in doors:
        if d['h'] <= b:
            continue
        fr = [c for c in door_front(d, H) if H[c] > base]
        comp = set(fr)
        q = deque(fr)
        while q:
            c = q.popleft()
            for n in ((c[0] + 1, c[1]), (c[0] - 1, c[1]), (c[0], c[1] + 1), (c[0], c[1] - 1)):
                if n in H and n not in comp and base < H[n] <= H[c]:
                    comp.add(n)
                    q.append(n)
        U |= comp
    return U


def fill_line(x0, y0, z0, x1, y1, z1, blk):
    return f'fill {x0} {y0} {z0} {x1} {y1} {z1} {blk}'


def split_rect(r, U):
    """rectangle r minus the cells U, as rectangles (row runs along x merged down z; small and deterministic)"""
    x0, z0, x1, z1 = r
    runs = {}
    for zz in range(z0, z1 + 1):
        x = x0
        while x <= x1:
            if (x, zz) in U:
                x += 1
                continue
            s = x
            while x <= x1 and (x, zz) not in U:
                x += 1
            runs.setdefault(zz, []).append((s, x - 1))
    out, open_ = [], {}
    for zz in range(z0, z1 + 2):
        cur = set(runs.get(zz, []))
        for run in list(open_):
            if run not in cur:
                out.append((run[0], open_.pop(run), run[1], zz - 1))
        for run in sorted(cur):
            open_.setdefault(run, zz)
    return sorted(out, key=lambda q: (q[1], q[0]))


def flatten_zone(lines, z, doors, stats):
    b = z['by']
    cmds = parse(lines)
    inside = interior(z)
    pits = pit_cells(z)
    k0 = terrain_start(cmds, b)
    cols = columns(cmds, k0, b)
    H = heightmap(cols, z, inside, pits)
    U = hills(H, z, doors)
    if b == 0 and not U:
        return lines, 0
    s = 200 + b
    out = []
    done = set()
    for i, (t, d, raw) in enumerate(cmds):
        if t == 'c':
            out.append(raw)
            continue
        if i < k0:                                            # cells, floor / wall patterns, the wall top
            if t != 'f':
                raise AssertionError(('pattern section', raw))
            x0, y0, z0, x1, y1, z1, blk = d
            if y0 == y1 == 200:
                out.append(raw)
            elif y0 == y1 and rect_cells(x0, z0, x1, z1) <= inside:
                assert y0 - b >= 200, raw
                out.append(fill_line(x0, y0 - b, z0, x1, y1 - b, z1, blk))
            else:
                assert y0 >= 201, raw
                lo, hi = max(y0 - b, 201), y1 - b
                if hi >= lo:
                    out.append(fill_line(x0, lo, z0, x1, hi, z1, blk))
                else:
                    stats['wall_below'] += 1
            continue
        if i in cols:                                         # terrain columns
            r, top, idx = cols[i]
            if i in done:
                continue
            done.update(idx)
            assert top >= s, raw
            cells = rect_cells(*r)
            if top == s:
                stats['base'] += 1
                continue
            parts = [r]
            if cells & U:
                parts = split_rect(r, U)
                stats['hill'] += 1 if not parts else 0
                stats['hill_part'] += 1 if parts else 0
            for (x0, z0, x1, z1) in parts:
                if len(idx) == 2:
                    body = cmds[idx[0]][1][6]
                    if top - 1 - b >= 201:
                        out.append(fill_line(x0, 201, z0, x1, top - 1 - b, z1, body))
                cap = cmds[idx[-1]][1][6]
                out.append(fill_line(x0, top - b, z0, x1, top - b, z1, cap))
            continue
        if t == 'f':                                          # pits, water, shores, floors of houses
            x0, y0, z0, x1, y1, z1, blk = d
            cells = rect_cells(x0, z0, x1, z1)
            if y0 <= 199:
                hi = y1 - b if y1 > 200 else y1
                assert not (cells & U) or y1 <= 200, raw
                out.append(fill_line(x0, y0, z0, x1, hi, z1, blk))
            else:
                assert y0 == y1 and y0 - b >= 199, raw
                if cells & U:
                    stats['flat_on_hill'] += 1
                out.append(fill_line(x0, y0 - b, z0, x1, y1 - b, z1, blk))
            continue
        if t == 's':                                          # ramps, plants, fences, torches, sea grass
            x, y, zz, blk, keep = d
            if (x, zz) in U and y > s and not blk.startswith('minecraft:wall_torch'):
                stats['set_on_hill'] += 1
                continue
            out.append(f'setblock {x} {y - b} {zz} {blk}{keep}')
            continue
        x, y, zz, fn = d                                      # props
        if (x, zz) in U:
            stats['prop_on_hill'] += 1
            y = s + 1
        out.append(f'execute positioned {x} {y - b} {zz} {fn}')
    return out, 1

# ------------------------------------------------------------------------------- round Z: cheaper and sliced builds
def unguard(lines):
    """a sliced file's lines without the guards, the slice note and the closing return (a plain file passes through)"""
    out = []
    for ln in lines:
        if ln.startswith(SLICE_NOTE_HEAD) or re.fullmatch(r'return \d+', ln):
            continue
        m = GUARD_RE.match(ln)
        if m:
            ln = m.group(2) if m.group(2) is not None else 'execute ' + m.group(3)
        out.append(ln)
    return out


def box_minus(a, b):
    """box a minus box b as disjoint boxes (x slabs, then z slabs, then y slabs); a box = (x0, y0, z0, x1, y1, z1)"""
    ax0, ay0, az0, ax1, ay1, az1 = a
    bx0, by0, bz0, bx1, by1, bz1 = b
    if bx0 > ax1 or bx1 < ax0 or by0 > ay1 or by1 < ay0 or bz0 > az1 or bz1 < az0:
        return [a]
    out = []
    if ax0 < bx0:
        out.append((ax0, ay0, az0, bx0 - 1, ay1, az1))
        ax0 = bx0
    if ax1 > bx1:
        out.append((bx1 + 1, ay0, az0, ax1, ay1, az1))
        ax1 = bx1
    if az0 < bz0:
        out.append((ax0, ay0, az0, ax1, ay1, bz0 - 1))
        az0 = bz0
    if az1 > bz1:
        out.append((ax0, ay0, bz1 + 1, ax1, ay1, az1))
        az1 = bz1
    if ay0 < by0:
        out.append((ax0, ay0, az0, ax1, by0 - 1, az1))
        ay0 = by0
    if ay1 > by1:
        out.append((ax0, by1 + 1, az0, ax1, ay1, az1))
    return out


def vol(b):
    return (b[3] - b[0] + 1) * (b[4] - b[1] + 1) * (b[5] - b[2] + 1)


def overlap(a, b):
    n = 1
    for k in range(3):
        n *= max(0, min(a[k + 3], b[k + 3]) - max(a[k], b[k]) + 1)
    return n


def cheapen(lines, stats):
    """the first section (plain fills up to the terrain): every fill cut down to what the later fills of the section
    leave of it. Only a later fill that overwrites at least CUT_MIN positions of it is taken out (a floor or a wall with
    a few small pattern patches stays whole and those few blocks are written twice, as before); a fill nothing is left
    of is dropped. A piece overlaps no later fill by CUT_MIN or more (the later ones only got smaller), so a second run
    changes nothing."""
    cmds = parse(lines)
    caps = [d[1] for t, d, _ in cmds if t == 'f' and d[6] == 'minecraft:polished_deepslate']
    if not caps:                                           # (a file no layout uses, without the wall top: left as it is)
        stats['z_plain'] += 1
        return lines
    k0 = terrain_start(cmds, caps[-1] - 210)               # a file no layout uses may still stand on a raised floor
    idx = [i for i in range(k0) if cmds[i][0] != 'c']
    assert all(cmds[i][0] == 'f' for i in idx), 'pattern section: fills only'
    repl = {}
    for n, i in enumerate(idx):
        d = cmds[i][1]
        box = d[:6]
        pieces = [box]
        for j in idx[n + 1:]:
            b = cmds[j][1][:6]
            if overlap(box, b) < CUT_MIN:
                continue
            nxt = []
            for q in pieces:
                nxt.extend(box_minus(q, b))
            pieces = nxt
            if not pieces:
                break
        if pieces == [box]:
            continue
        repl[i] = [fill_line(*q, d[6]) for q in pieces]
        stats['z_cut' if pieces else 'z_dropped'] += 1
        stats['z_saved'] += vol(box) - sum(vol(q) for q in pieces)
    if not repl:
        return lines
    out = []
    for i, (_, _, raw) in enumerate(cmds):
        out.extend(repl.get(i, [raw]))
    return out


_PROP_COST = {}


def prop_cost(fn):
    """block writes of a prop function, at most (its setblock lines)"""
    name = fn.rsplit('/', 1)[1]
    if name not in _PROP_COST:
        _PROP_COST[name] = (PROP / f'{name}.mcfunction').read_text(encoding='utf-8').count('setblock ')
    return _PROP_COST[name]


_PROP_PTS = {}
PROP_LINE = re.compile(r'^(?:setblock|execute positioned) ~(-?\d*) ~(-?\d*) ~(-?\d*) (.*)$')


def prop_pts(fn):
    """(writes, the blocks below them) of a prop function, relative to its position: every line writes one block at its
    own offset and reads that block or the one below (asserted: the three shapes the prop files use). The block below
    every written block counts as touched, so two lines that stack blocks on each other never change order"""
    name = fn.rsplit('/', 1)[1]
    if name not in _PROP_PTS:
        w, r = set(), set()
        for ln in (PROP / f'{name}.mcfunction').read_text(encoding='utf-8').splitlines():
            if ln.startswith('#') or not ln.strip():
                continue
            m = PROP_LINE.match(ln)
            assert m, (name, ln)
            q = (int(m.group(1) or 0), int(m.group(2) or 0), int(m.group(3) or 0))
            rest = m.group(4)
            w.add(q)
            if ln.startswith('execute'):
                assert re.fullmatch(r'(?:if|unless) block ~ ~(-1)? ~ \S+ run setblock ~ ~ ~ \S+( keep)?', rest), (name, ln)
            else:
                assert '~' not in rest, (name, ln)
            r.add((q[0], q[1] - 1, q[2]))
        _PROP_PTS[name] = (frozenset(w), frozenset(r))
    return _PROP_PTS[name]


def door_slice(cmds):
    """the indices of the lines that are built last, in the tick the door opens: every prop with a block above the walls
    (y >= WALL_TOP: a tree top would show over the wall of the room before, while the door is still closed) and every
    later prop that touches a block one of them touches (grass and flowers under the tree, a second tree in its crown).
    A line that stays never touches a moved one that stood before it, so the same blocks are left. A fill or setblock
    line is never moved: in a file where one touches a moved prop only the tall props no later line touches are moved."""
    moved, pts, clash = [], set(), False
    for i, (t, d, _) in enumerate(cmds):
        if t == 'e':
            x, y, z, fn = d
            w, r = prop_pts(fn)
            mine = {(x + a, y + b, z + c) for a, b, c in w | r}
            if max(q[1] for q in mine) >= WALL_TOP or mine & pts:
                moved.append(i)
                pts |= mine
        elif t == 'f':
            clash |= any(d[0] <= q[0] <= d[3] and d[1] <= q[1] <= d[4] and d[2] <= q[2] <= d[5] for q in pts)
        elif t == 's':
            clash |= d[:3] in pts or (d[0], d[1] - 1, d[2]) in pts
    if not clash:
        return moved
    moved, boxes, pts = [], [], set()                      # what the later lines that stay touch
    for i in range(len(cmds) - 1, -1, -1):
        t, d, _ = cmds[i]
        if t == 'e':
            x, y, z, fn = d
            w, r = prop_pts(fn)
            mine = {(x + a, y + b, z + c) for a, b, c in w | r}
            if max(q[1] for q in mine) >= WALL_TOP and not (mine & pts) \
                    and not any(b[0] <= q[0] <= b[3] and b[1] <= q[1] <= b[4] and b[2] <= q[2] <= b[5] for q in mine for b in boxes):
                moved.append(i)
            else:
                pts |= mine
        elif t == 'f':
            boxes.append(d[:6])
        elif t == 's':
            pts.add(d[:3])
            pts.add((d[0], d[1] - 1, d[2]))
    return sorted(moved)


def is_fluid(blk):
    return blk.startswith(FLUIDS) or 'waterlogged=true' in blk or 'seagrass' in blk or 'kelp' in blk


def replay(cmds):
    """the build on an erased area (air; the base plate under it is not modelled): per command its cost (see SLICE_BUDGET)
    and `need` = the last command index that must have run before a tick may pass after this one - a fluid it placed has
    a side or the block below, a falling block has the block below, that a later line still turns into a block."""
    g = {}
    t_ch = {}
    cost = [0.0] * len(cmds)
    watch = []
    for i, (t, d, _) in enumerate(cmds):
        if t == 'f':
            x0, y0, z0, x1, y1, z1, blk = d
            v = (x1 - x0 + 1) * (y1 - y0 + 1) * (z1 - z0 + 1)
            n = 0
            if blk == 'minecraft:air':
                if v > 4 * len(g):
                    hit = [q for q in g if x0 <= q[0] <= x1 and y0 <= q[1] <= y1 and z0 <= q[2] <= z1]
                else:
                    hit = [(x, y, z) for x in range(x0, x1 + 1) for y in range(y0, y1 + 1) for z in range(z0, z1 + 1)
                           if (x, y, z) in g]
                for q in hit:
                    del g[q]
                    t_ch[q] = i
                n = len(hit)
            else:
                react = is_fluid(blk) or blk.startswith(FALLING)
                for x in range(x0, x1 + 1):
                    for y in range(y0, y1 + 1):
                        for z in range(z0, z1 + 1):
                            q = (x, y, z)
                            if g.get(q) != blk:
                                g[q] = blk
                                t_ch[q] = i
                                n += 1
                            if react:
                                watch.append((i, q, blk))
            cost[i] = n + CMD_COST + POS_COST * (v - n)
        elif t == 's':
            x, y, z, blk, keep = d
            q = (x, y, z)
            new = None if blk == 'minecraft:air' else blk
            if not (keep and q in g) and g.get(q) != new:
                if new is None:
                    del g[q]
                else:
                    g[q] = blk
                    if is_fluid(blk) or blk.startswith(FALLING):
                        watch.append((i, q, blk))
                t_ch[q] = i
                cost[i] = 1
            cost[i] += CMD_COST
        elif t == 'e':
            cost[i] = prop_cost(d[3]) + CMD_COST
    need = [0] * len(cmds)
    for i, (x, y, z), blk in watch:
        near = [(x, y - 1, z)]
        if is_fluid(blk):
            near += [(x + 1, y, z), (x - 1, y, z), (x, y, z + 1), (x, y, z - 1)]
        for q in near:
            if q in g and t_ch[q] > i:
                need[i] = max(need[i], t_ch[q])
    return cost, need


def slice_cuts(cost, need, live):
    """the command indices each slice ends with: about equal cost shares, at most about SLICE_BUDGET each, cut only where
    no earlier line waits for a later one (need)"""
    total = sum(cost[i] for i in live)
    n = max(1, -(-int(total) // SLICE_BUDGET))
    cuts, acc, wait, k = [], 0.0, 0, 1
    for i in live[:-1]:
        acc += cost[i]
        wait = max(wait, need[i])
        if k < n and acc >= k * total / n and wait <= i:
            cuts.append(i)
            k += 1
    return cuts + [live[-1]]


def sliced(lines, stats):
    """the guarded file (see the module doc)"""
    cmds = parse(lines)
    last = set(door_slice(cmds))
    stats['z_door'] += len(last)
    stats['z_door_files'] += bool(last)
    stats['z_door_cost'] = max(stats['z_door_cost'], sum(prop_cost(cmds[i][1][3]) for i in last))
    cmds = [c for i, c in enumerate(cmds) if i not in last] + [c for i, c in enumerate(cmds) if i in last]
    n_last = len(last)
    body = cmds[:len(cmds) - n_last]
    live = [i for i, c in enumerate(body) if c[0] != 'c']
    cost, need = replay(body)
    cuts = slice_cuts(cost, need, live)
    stats['z_slices'] += len(cuts) + 1
    stats['z_slices_max'] = max(stats['z_slices_max'], len(cuts) + 1)
    out, k = [], 1
    for i, (t, _, raw) in enumerate(cmds):
        if t == 'c':
            out.append(raw)
            if i == 0:
                out.append(SLICE_NOTE)
            continue
        if t == 'e':
            assert raw.startswith('execute positioned '), raw
            out.append(f'{GUARD}{k} {raw[len("execute "):]}')
        else:
            out.append(f'{GUARD}{k} run {raw}')
        if k <= len(cuts) and i == cuts[k - 1]:
            k += 1
    assert k == len(cuts) + 1 and cmds[0][0] == 'c', lines[0]
    out.append(f'return {len(cuts) + 1}')
    return out


def main():
    check = '--check' in sys.argv[1:]
    text = DATA.read_text(encoding='utf-8')
    layouts = load_layouts(text)
    stats = {k: 0 for k in ('zones', 'files', 'lowered', 'hill_zones', 'base', 'hill', 'hill_part', 'wall_below',
                            'flat_on_hill', 'set_on_hill', 'prop_on_hill', 'z_plain', 'z_cut', 'z_dropped', 'z_saved', 'z_slices',
                            'z_slices_max', 'z_door', 'z_door_files', 'z_door_cost')}
    changed = []
    plain = {}                                              # file -> its lines without the slice guards, flattened
    seen = set()
    for lay in layouts:
        for z in lay['zones']:
            if z['fn'] in seen:
                continue
            seen.add(z['fn'])
            stats['zones'] += 1
            doors = [d for d in lay['doors'] if z['id'] in (d['a'], d['b'])]
            hit = 0
            for th in THEMES:
                p = LZ / f"{z['fn']}_{th}.mcfunction"
                lines, did = flatten_zone(unguard(p.read_text(encoding='utf-8').splitlines()), z, doors, stats)
                plain[p] = lines
                hit |= did
            if hit:
                stats['lowered'] += z['by'] > 0
                stats['hill_zones'] += any(d['h'] > z['by'] for d in doors)
    for p in sorted(LZ.glob('*.mcfunction')):               # round Z: every build file, also the ones no layout uses
        src = p.read_text(encoding='utf-8')
        lines = plain[p] if p in plain else unguard(src.splitlines())
        new = '\n'.join(sliced(cheapen(lines, stats), stats)) + ('\n' if src.endswith('\n') else '')
        if new != src:
            changed.append(p)
            if not check:
                p.write_text(new, encoding='utf-8')
    new = flat_data(text)
    if new != text:
        changed.append(DATA)
        if not check:
            DATA.write_text(new, encoding='utf-8')
    stats['files'] = len(changed)
    print('flatten_zones:', ' '.join(f'{k} {v}' for k, v in stats.items()))
    if check and changed:
        print('would change', len(changed), 'files')
        sys.exit(1)


if __name__ == '__main__':
    main()
