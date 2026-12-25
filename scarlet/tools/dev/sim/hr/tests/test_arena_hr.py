#!/usr/bin/env python3
"""test_arena_hr.py: the arena theme `hr_field` 「달빛 억새밭」 (stage S1K of the 홍련 plan; HR/PLAN.md §6, §9.3).

    python3 test_arena_hr.py <worktree>/roguelike [section ...]

 1. registry = api.ARENA_SPEC = the theme CHECK; the constants the theme copies = api's; the theme names; deterministic (a
    second interpreter gives the same layouts / look jobs / DECO); that interpreter runs with -B (V2, HR-55: it writes no
    bytecode into the tested tree, whatever the caller's environment)
 2. the walk disc (d <= 25): y 200 flat full opaque blocks (no block a body sinks into), the same in every look; at y 201 only
    reeds (#rlk:dash_pass); nothing over it below y 226; solid below; no hidden light block in the box; the share of the reeds
 3. the barrier is closed: at every y 201..215 no passable cell joins the walk disc to d > 27 (4-connected flood); every
    ring cell 25 < d <= 27 is barrier at y 202..215, at y 201 the hedge of the look or barrier
 4. looks: all six transitions moon <-> crimson <-> dark block-exact (look_lines applied to each source look gives the
    target layout exactly; idempotent on the target; reeds cut in a fight stand again); 2 slices; every fill <= 32 768,
    <= 8 000 commands per slice; only reeds, hedge, crowns and pole leaves differ between the looks; the generated
    l/<look>/<i> and s/<i> files = the emitter
 5. the build slices: <= 40, disjoint, covering the box, <= 32 768 blocks; <= 8 000 commands; every key in the box
 6. the lanterns: every light block of the box has its glow card (field_cards.LANTERNS); a player-movement flood from `start`
    (stand on collision, step up 1, drop any) stays in the walk disc with the arrival gap closed, and in the walk disc + the
    gap + the corridor floor (W.walkable) with it open (rlk:field/gate/arena/open), leaving the box only along the corridor
 7. plants: every plant on a valid support in every look (vanilla 26.3 tags + the pack's supports_vegetation; lily pads on
    water, carpets on a block)
 8. the moon: centre / bearing / elevation / size = api; the disc unobstructed from C and from `start` but for the thin poles
    (sight lines to 49 points of its face); the two slabs left and right of its bearing, leaning together; no sign or banner
 9. points: DECO (8 lotus on open water; the seat rock = api.SEAT_POS on the field, clear of reeds); POINTS; api.deco()
    returns the theme's DECO
10. the sim build (cmsim, the shipped tree): build -> the moon layout exactly, stamp hr_field@2:moon; look/crimson runs;
    a look/dark call during it is refused (the request waits: #hrLook as the core keeps it), then runs when the job ends
    (two ticks) -> dark exactly; ensure restores moon exactly
"""
import hashlib
import json
import math
import os
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
HR = HERE.parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HR / 's1k/lib'))

DP = Path(sys.argv[1]).resolve()
ONLY = set(sys.argv[2:])
sys.path.insert(0, str(DP / 'tools'))
import mboss_arena_hr_field as T  # noqa: E402
import build_mboss_arena as BA  # noqa: E402
from mboss_scarlet import api as API  # noqa: E402

FAILS, NCHK = [], [0]


def check(name, ok, info=''):
    NCHK[0] += 1
    print(('ok   ' if ok else 'FAIL ') + name, info if (info and not ok) else '')
    if not ok:
        FAILS.append(name)
    return ok


REG = json.loads((DP / 'tools/mboss_registry.json').read_text(encoding='utf-8'))
A = REG['arenas']['hr_field']
BX = A['box']
F = DP / 'data/rlk/function'
LOOKS = ('moon', 'crimson', 'dark')
LAY = {lk: T.arena_layout(lk) for lk in LOOKS}
B = 'minecraft:'
VAN = HR / 's1k/vanilla/data/minecraft/tags/block'


def want(n):
    return not ONLY or str(n) in ONLY


def bid(b):
    return b.split('[', 1)[0].replace(B, '') if b else None


def d_of(x, z):
    return math.hypot(x + 0.5 - A['cx'], z + 0.5 - A['cz'])


def bearing_of(x, z):
    return math.degrees(math.atan2(x - A['cx'], -(z - A['cz']))) % 360


def angdiff(a, b):
    return (a - b + 180) % 360 - 180


def in_box(c):
    return BX['x0'] <= c[0] <= BX['x1'] and BX['y0'] <= c[1] <= BX['y1'] and BX['z0'] <= c[2] <= BX['z1']


def tag(name, seen=None):
    """a vanilla block tag (26.3, HR/s1k/vanilla) resolved to block ids"""
    seen = seen if seen is not None else set()
    out = set()
    for v in json.loads((VAN / f'{name}.json').read_text(encoding='utf-8'))['values']:
        v = v if isinstance(v, str) else v['id']
        if v.startswith('#'):
            n = v[1:].replace(B, '')
            if n not in seen:
                seen.add(n)
                out |= tag(n, seen)
        else:
            out.add(v.replace(B, ''))
    return out


def rlk_tag(name):
    out = set()
    for v in json.loads((DP / f'data/rlk/tags/block/{name}.json').read_text(encoding='utf-8'))['values']:
        if v.startswith('#minecraft:'):
            out |= tag(v[len('#minecraft:'):])
        elif v.startswith('#'):
            out |= rlk_tag(v.split(':', 1)[1])
        else:
            out.add(v.replace(B, ''))
    return out


# light / opacity classes (vanilla: opaque full blocks stop light; leaves and water dampen it by one more; the thin
# blocks, plants, light, barrier pass it); spawning (free: no collision, no fluid)
PLANTS = {'pink_petals', 'short_dry_grass', 'tall_dry_grass', 'firefly_bush', 'short_grass', 'fern', 'bush'}
FREE = {'air', 'light'} | PLANTS
THIN = ('_wall', '_stairs', '_slab', 'iron_bars', 'moss_carpet', 'lily_pad', 'big_dripleaf', 'bamboo', '_grate')
DAMP = ('_leaves', 'water')
EMIT = {'verdant_froglight': 15}


def opaque(b):
    if b is None:
        return False
    n = bid(b)
    return not (n in FREE or n == 'barrier' or n.endswith(THIN) or n.endswith(DAMP))


def damp(b):
    return b is not None and bid(b).endswith(DAMP)


def emits(b):
    if b.startswith(B + 'light['):
        return int(b.split('level=')[1].split(',')[0].rstrip(']'))
    return EMIT.get(bid(b), 0)


def flood(cells):
    lv = {}
    buckets = [[] for _ in range(16)]
    for c, b in cells.items():
        e = emits(b)
        if e:
            lv[c] = max(lv.get(c, 0), e)
            buckets[e].append(c)
    for L_ in range(15, 1, -1):
        for c in buckets[L_]:
            if lv.get(c) != L_:
                continue
            x, y, z = c
            for n in ((x + 1, y, z), (x - 1, y, z), (x, y + 1, z), (x, y - 1, z), (x, y, z + 1), (x, y, z - 1)):
                if not in_box(n) or opaque(cells.get(n)):
                    continue
                nl = L_ - 1 - (1 if damp(cells.get(n)) else 0)
                if nl > lv.get(n, 0):
                    lv[n] = nl
                    buckets[nl].append(n)
    return lv


def spawnable(cells):
    out = []
    for (x, y, z), b in cells.items():
        if not opaque(b) or y + 2 > BX['y1']:
            continue
        f1, f2 = cells.get((x, y + 1, z)), cells.get((x, y + 2, z))
        if (f1 is None or bid(f1) in FREE) and (f2 is None or bid(f2) in FREE):
            out.append((x, y + 1, z))
    return out


WALK = [(x, z) for z in range(A['cz'] - 26, A['cz'] + 26) for x in range(A['cx'] - 26, A['cx'] + 26) if d_of(x, z) <= A['walk']]


def matches(b, want):
    """the block b fits the predicate `want` (id and the states it names)"""
    if b is None or bid(b) != bid(want):
        return False
    have = set(b.rstrip(']').partition('[')[2].split(','))
    return all(p in have for p in want.rstrip(']').partition('[')[2].split(',') if p)


def apply_cmds(state, cmds):
    """fill (replace <block>) / setblock (strict) on a {cell: block} dict; a function call (the cards) changes no block"""
    for c in cmds:
        t = c.split()
        if t[0] == 'function':
            continue
        if t[0] == 'setblock':
            x, y, z = map(int, t[1:4])
            if bid(t[4]) == 'air':
                state.pop((x, y, z), None)
            else:
                state[(x, y, z)] = t[4]
        elif t[0] == 'fill':
            x0, y0, z0, x1, y1, z1 = map(int, t[1:7])
            blk = t[7]
            only = t[9] if len(t) == 11 and t[8] == 'replace' else None
            assert t[-1] == 'strict' and len(t) == (11 if only else 9), c
            for x in range(min(x0, x1), max(x0, x1) + 1):
                for y in range(min(y0, y1), max(y0, y1) + 1):
                    for z in range(min(z0, z1), max(z0, z1) + 1):
                        if only and not matches(state.get((x, y, z)), only):
                            continue
                        if bid(blk) == 'air':
                            state.pop((x, y, z), None)
                        else:
                            state[(x, y, z)] = blk
        else:
            raise ValueError(c)


# ================================================================================================== 1
if want(1):
    print('== 1. registry, constants, names, determinism')
    spec = {k: v for k, v in API.ARENA_SPEC.items()}
    check('1a registry arenas.hr_field = api.ARENA_SPEC = the theme CHECK', all(A.get(k) == v for k, v in spec.items())
          and all(A.get(k) == v for k, v in T.CHECK.items()) and set(T.CHECK) <= set(A), (T.CHECK, A))
    check('1b the copied constants = api (MOON_POS, MOON_BEARING / ELEV / R, SEAT_POS, LOOK_ID)',
          T.MOON_POS == API.MOON_POS and (T.MOON_BEARING, T.MOON_ELEV, T.MOON_R) == (API.MOON_BEARING, API.MOON_ELEV, API.MOON_R)
          and T.SEAT_POS == API.SEAT_POS and T.LOOK_ID == API.LOOK_ID)
    names = ('THEME', 'AID', 'SENTINEL', 'POINTS', 'CHECK', 'DECO', 'slices', 'arena_layout', 'look_lines', 'props')
    check('1c the theme names', all(hasattr(T, n) for n in names) and T.THEME == T.AID == 'hr_field' and T.props() == [])
    check('1d api.theme_ready() and the look lines (request / job) are on', API.theme_ready()
          and API.arena_look('dark') == 'scoreboard players set #hrLook hr 3'
          and API.look_job('crimson') == 'function rlk:mboss/arena/hr_field/look/crimson')

    def digest():
        h = hashlib.sha1()
        for lk in LOOKS:
            h.update(json.dumps(sorted(LAY[lk].items())).encode())
            h.update(json.dumps(T.look_lines(lk)).encode())
        h.update(json.dumps(T.DECO, sort_keys=True).encode())
        return h.hexdigest()
    code = ('import sys, json, hashlib; sys.path.insert(0, sys.argv[1]); import mboss_arena_hr_field as T\n'
            'h = hashlib.sha1()\n'
            'for lk in T.LOOKS:\n'
            '    h.update(json.dumps(sorted(T.arena_layout(lk).items())).encode())\n'
            '    h.update(json.dumps(T.look_lines(lk)).encode())\n'
            'h.update(json.dumps(T.DECO, sort_keys=True).encode())\n'
            'print(h.hexdigest(), int(sys.dont_write_bytecode))')
    # V2 (HR-55, D6 note): -B, and the caller's PYTHONDONTWRITEBYTECODE kept out of the child, so 1f sees -B alone (the 3741fc4
    # call had no -B: run without that variable it wrote tools/__pycache__/*.pyc into the tested tree)
    env = {k: v for k, v in os.environ.items() if k != 'PYTHONDONTWRITEBYTECODE'}
    out = subprocess.run([sys.executable, '-B', '-c', code, str(DP / 'tools')], capture_output=True, text=True,
                         env=env).stdout.split()
    other, nobc = (out + ['', ''])[:2]
    check('1e deterministic: a second interpreter gives the same layouts, look jobs and DECO', other == digest(), other)
    check('1f V2 (HR-55): that interpreter writes no bytecode into the tested tree (-B: sys.dont_write_bytecode there)',
          nobc == '1', out)

# ================================================================================================== 2
if want(2):
    print('== 2. the walk disc')
    dash = rlk_tag('dash_pass')
    sh = {}
    for lk in LOOKS:
        lay = LAY[lk]
        bad_floor = [(x, z, lay.get((x, 200, z))) for x, z in WALK if not opaque(lay.get((x, 200, z)))]
        check(f'2a {lk}: every walk cell has a full opaque floor block at y 200 ({len(WALK)} cells)', not bad_floor, bad_floor[:4])
        y201 = [(x, z, lay[(x, 201, z)]) for x, z in WALK if (x, 201, z) in lay]
        bad = [c for c in y201 if bid(c[2]) not in dash or bid(c[2]) not in PLANTS]
        check(f'2b {lk}: at y 201 only plants of #rlk:dash_pass ({len(y201)} cells)', not bad, bad[:4])
        over = [(x, y, z, lay[(x, y, z)]) for x, z in WALK for y in range(202, 226) if (x, y, z) in lay]
        check(f'2c {lk}: nothing over the walk below y 226', not over, over[:4])
        hid = [c for c, b in lay.items() if bid(b) == 'light']
        check(f'2d {lk}: no hidden light block in the box', not hid, hid[:4])
        below = [(x, y, z) for x, z in WALK for y in range(BX['y0'], 200) if not opaque(lay.get((x, y, z)))]
        check(f'2e {lk}: solid below the walk floor (y 190..199)', not below, below[:3])
        sh[lk] = {}
        for x, z in WALK:
            n = bid(lay[(x, 200, z)])
            sh[lk][n] = sh[lk].get(n, 0) + 1
    tot = len(WALK)
    share = {k: round(v / tot, 3) for k, v in sh['moon'].items()}
    stones = sum(share.get(k, 0) for k in ('deepslate_tiles', 'cobbled_deepslate', 'tuff_bricks'))
    check('2f the floor: night earth 65..85 %, the stones of the path 3..10 %, no block a body sinks into (mud, soul sand)',
          0.65 <= share.get('podzol', 0) <= 0.85 and 0.03 <= stones <= 0.10 and not {'mud', 'soul_sand', 'dirt_path', 'farmland'} & set(share), share)
    check('2g the floor is the same in every look', sh['crimson'] == sh['dark'] == sh['moon'], sh['crimson'])
    kinds = [v for c, v in T.base_markers().items() if v[0] == 'reed' and c[1] == 201 and (c[0], c[2]) in set(WALK)]
    high = sum(1 for v in kinds if v[1] in ('tall', 'mid')) / tot
    check(f'2h standing reeds on 60..80 % of the walk ({high:.2f})', 0.60 <= high <= 0.80)

# ================================================================================================== 3
if want(3):
    print('== 3. the barrier')
    for lk in LOOKS:
        lay = LAY[lk]
        ring = [(x, z) for z in range(A['cz'] - 28, A['cz'] + 28) for x in range(A['cx'] - 28, A['cx'] + 28)
                if A['walk'] < d_of(x, z) <= T.BARRIER_R]
        holes = [(x, y, z) for x, z in ring for y in range(T.BARRIER_Y[0], T.BARRIER_Y[1] + 1)
                 if bid(lay.get((x, y, z))) != 'barrier' and not (y == 201 and lay.get((x, y, z)) == T.hedge(lk))]
        check(f'3a {lk}: every ring cell 25 < d <= 27 is barrier (y 201: or the hedge) up to y 215 ({len(ring)} columns)', not holes, holes[:4])
        leak = []
        for y in range(T.BARRIER_Y[0], T.BARRIER_Y[1] + 1):
            seen = {(x, z) for x, z in WALK}
            todo = list(seen)
            while todo:
                x, z = todo.pop()
                for n in ((x + 1, z), (x - 1, z), (x, z + 1), (x, z - 1)):
                    if n in seen:
                        continue
                    b = lay.get((n[0], y, n[1]))
                    if b is not None and bid(b) not in FREE:
                        continue
                    seen.add(n)
                    if d_of(*n) > T.BARRIER_R + 0.01:
                        leak.append((n[0], y, n[1]))
                        todo = []
                        break
                    todo.append(n)
        check(f'3b {lk}: closed: no passable path from the walk disc past the ring at any y 201..215', not leak, leak[:3])

# ================================================================================================== 4
if want(4):
    print('== 4. looks')
    em = BA.emit('hr_field')
    lines = {lk: T.look_lines(lk) for lk in LOOKS}
    for src in LOOKS:
        for dst in LOOKS:
            st = dict(LAY[src])
            for g in lines[dst]:
                apply_cmds(st, g)
            diff = [c for c in set(st) | set(LAY[dst]) if st.get(c) != LAY[dst].get(c)]
            check(f'4a {src} -> {dst}: block-exact', not diff, [(c, st.get(c), LAY[dst].get(c)) for c in diff[:3]])
            st = dict(LAY[src])                                 # reeds cut (4) and pressed (3) in the fight
            mown = [c for c, v in T.base_markers().items() if v == ('reed', 'mid') and (c[0] + c[2]) % 3]
            for c in mown:
                st[c] = T.reed('mid', src).replace('flower_amount=2', f'flower_amount={3 + c[0] % 2}')
            for g in lines[dst]:
                apply_cmds(st, g)
            diff = [c for c in set(st) | set(LAY[dst]) if st.get(c) != LAY[dst].get(c)]
            check(f'4a {src} -> {dst}: {len(mown)} cut reeds stand again', not diff, [(c, st.get(c), LAY[dst].get(c)) for c in diff[:3]])
    lc = T.look_cells()
    check(f'4b the job writes every changed cell ({len(lc)} cells in the union)', len(lc) > 5000)
    for lk in LOOKS:
        gs = lines[lk]
        real = [i for i, g in enumerate(gs) if g]
        want_idx = [0, 1]
        check(f'4c {lk}: real slices at {real} (= {want_idx}); {len(gs)} slices <= 40', real == want_idx and len(gs) <= 40)
        nc = [len(g) for g in gs]
        big = [c for g in gs for c in g if c.startswith('fill ') and (lambda t: (abs(int(t[4]) - int(t[1])) + 1)
                                                                       * (abs(int(t[5]) - int(t[2])) + 1)
                                                                       * (abs(int(t[6]) - int(t[3])) + 1))(c.split()) > 32768]
        check(f'4d {lk}: <= 8 000 commands per slice ({nc}), every fill <= 32 768 blocks', max(nc) <= 8000 and not big)
        check(f'4e {lk}: the emitter (build_mboss_arena.emit) gives the same groups', em['looks'][lk] == gs)
        for i, g in enumerate(gs):
            p = F / f'mboss/arena/hr_field/l/{lk}/{i}.mcfunction'
            body = [ln for ln in p.read_text(encoding='utf-8').split('\n') if ln and not ln.startswith('#')]
            body = [ln for ln in body if not ln.startswith('function rlk:mboss/arena/hr_field/done')]
            if body != g:
                check(f'4f {lk}: l/{lk}/{i} = the emitter', False)
                break
        else:
            check(f'4f {lk}: the generated l/{lk}/<i> files = the emitter', True)
        print(f'   {lk}: {sum(nc)} commands in {len(real)} real slices {nc}')
    kinds = {bid(LAY[a].get(c)) for a in LOOKS for b in LOOKS for c in LAY[a] if LAY[a].get(c) != LAY[b].get(c)}
    check('4g only reeds, the hedge, crowns and pole leaves differ between the looks', kinds == {'pink_petals', 'cherry_leaves', 'bamboo',
          'waxed_oxidized_copper_grate', 'waxed_weathered_copper_grate'}, kinds)

# ================================================================================================== 5
if want(5):
    print('== 5. build slices')
    sl = T.slices()
    vol = lambda b: (b[1][0] - b[0][0] + 1) * (b[1][1] - b[0][1] + 1) * (b[1][2] - b[0][2] + 1)  # noqa: E731
    boxv = (BX['x1'] - BX['x0'] + 1) * (BX['y1'] - BX['y0'] + 1) * (BX['z1'] - BX['z0'] + 1)
    check(f'5a {len(sl)} slices <= 40, each <= 32 768 blocks, together the box', len(sl) <= 40 and all(vol(b) <= 32768 for b in sl)
          and sum(vol(b) for b in sl) == boxv)
    em = BA.emit('hr_field')
    nc = [len(s) for s in em['build']]
    check(f'5b build slices <= 8 000 commands (max {max(nc)}, total {sum(nc)})', max(nc) <= 8000)
    files = sorted((F / 'mboss/arena/hr_field/s').glob('*.mcfunction'))
    check('5c s/<i> files = the emitter', len(files) == len(em['build']) and all(
        [ln for ln in (F / f'mboss/arena/hr_field/s/{i}.mcfunction').read_text(encoding='utf-8').split('\n')
         if ln and not ln.startswith('#') and not ln.startswith('function rlk:mboss/arena/hr_field/done')] == em['build'][i]
        for i in range(len(em['build']))))
    out = [c for lk in LOOKS for c in LAY[lk] if not in_box(c)]
    check('5d every block key inside the registry box', not out, out[:4])
    (sx, sy, sz), sb = T.SENTINEL
    check('5e the sentinel in every look', all(LAY[lk].get((sx, sy, sz)) == sb for lk in LOOKS))
    print('   blocks per slice (moon):', [sum(1 for c in LAY['moon'] if b[0][1] <= c[1] <= b[1][1]) for b in sl])

# ================================================================================================== 6
if want(6):
    print('== 6. light and the sky')
    lamps = sorted(c for c, b in LAY['moon'].items() if emits(b))
    glow = sorted((math.floor(x), math.floor(y), math.floor(z)) for x, y, z, _s in T.F.LANTERNS)
    check(f'6a every light block of the box ({len(lamps)}) has its glow card, in every look', lamps == glow
          and all(sorted(c for c, b in LAY[lk].items() if emits(b)) == lamps for lk in LOOKS), (lamps, glow))
    # 6f the wild hill ring of the box is not lit (as the valley's hills): no natural spawning in the map world at all
    init = (DP / 'data/rlk/function/field/init.mcfunction').read_text(encoding='utf-8').splitlines()
    rules = ('spawn_mobs', 'spawn_monsters', 'spawn_patrols', 'spawn_phantoms')
    miss = [r for r in rules if f'gamerule {r} false' not in init]
    check(f'6f the unlit wild ring: rlk:field/init turns natural spawning off ({", ".join(rules)} false)', not miss, miss)
    # 6c the player stays in: a movement flood from `start` (feet cells: two passable cells over a collision block;
    # step up 1 with head room, walk level, drop any depth); walls / slabs / leaves count as full blocks (more reach)
    def coll(b):
        return b is not None and bid(b) not in FREE and bid(b) != 'water' and not bid(b).endswith(('moss_carpet', 'lily_pad'))

    def passable(lay, c):
        return not coll(lay.get(c)) and (lay.get(c) is None or bid(lay.get(c)) != 'water')

    def reach(lay):
        st = (math.floor(A['start']['x']), round(A['start']['y']), math.floor(A['start']['z']))
        seen, todo, out = {st}, [st], []
        while todo:
            x, y, z = todo.pop()
            for dx, dz in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                nx, nz = x + dx, z + dz
                if not (BX['x0'] <= nx <= BX['x1'] and BX['z0'] <= nz <= BX['z1']):
                    out.append((nx, y, nz))
                    continue
                nxt = None
                if coll(lay.get((nx, y, nz))):
                    up = (nx, y + 1, nz)
                    if passable(lay, up) and passable(lay, (nx, y + 2, nz)) and passable(lay, (x, y + 2, z)):
                        nxt = up
                elif passable(lay, (nx, y + 1, nz)):
                    ny = y
                    while ny > BX['y0'] and not coll(lay.get((nx, ny - 1, nz))):
                        ny -= 1
                    nxt = (nx, ny, nz)
                if nxt and nxt not in seen:
                    seen.add(nxt)
                    todo.append(nxt)
        return seen, out
    lay = dict(LAY['moon'])
    seen, out = reach(lay)
    bad = sorted(c for c in seen if not (c[1] == 201 and d_of(c[0], c[2]) <= A['walk']))
    check(f'6c gap closed: the player stays on the walk disc ({len(seen)} feet cells)', not bad and not out, (bad[:4], out[:2]))
    gap = [(x, z) for x in range(879, 882) for z in range(A['cz'], A['cz'] + 28) if A['walk'] < d_of(x, z) <= T.BARRIER_R]
    for x, z in gap:
        for y in range(201, 216):
            lay.pop((x, y, z), None)
    seen, out = reach(lay)
    bad = sorted(c for c in seen if not (c[1] == 201 and (d_of(c[0], c[2]) <= A['walk'] or (c[0], c[2]) in gap
                                                          or T.W.walkable(c[0], c[2]))))
    def blocked_out(c):
        # a step out of the box onto a valley column that is not floor: its hill ground or the valley's barrier band
        # (y <= W.BAND_Y over a column beside the floor) fills both the feet and the head cell (the whole-map flood of
        # tools/field_check.py a follows the player on past the box)
        t = T.W.top_y(c[0], c[2])
        band = any(T.W.walkable(c[0] + dx, c[2] + dz) for dx in (-1, 0, 1) for dz in (-1, 0, 1))
        return all(y <= t or (band and y <= T.W.BAND_Y) for y in (c[1], c[1] + 1))
    outb = [c for c in out if not T.W.walkable(c[0], c[2]) and not blocked_out(c)]
    check(f'6d gap open: the player reaches only the walk disc, the gap and the corridor floor ({len(seen)} feet cells, '
          f'{len(out)} steps out of the box)', not bad and not outb and out, (bad[:4], outb[:2]))

# ================================================================================================== 7
if want(7):
    print('== 7. plants')
    own = {v.replace(B, '') for v in json.loads((DP / 'data/minecraft/tags/block/supports_vegetation.json').read_text(encoding='utf-8'))['values']}
    SUP = {'short_dry_grass': tag('supports_dry_vegetation'), 'tall_dry_grass': tag('supports_dry_vegetation'),
           'pink_petals': tag('supports_vegetation') | own,
           'big_dripleaf': tag('supports_big_dripleaf'), 'firefly_bush': tag('supports_vegetation'),
           'short_grass': tag('supports_vegetation'), 'fern': tag('supports_vegetation'), 'bush': tag('supports_vegetation')}
    for lk in LOOKS:
        lay = LAY[lk]
        bad, n = [], 0
        for (x, y, z), b in lay.items():
            name = bid(b)
            below = bid(lay.get((x, y - 1, z)))
            if name in SUP:
                n += 1
                if below not in SUP[name]:
                    bad.append(((x, y, z), name, below))
            elif name == 'lily_pad':
                n += 1
                if below != 'water':
                    bad.append(((x, y, z), name, below))
            elif name in ('moss_carpet', 'pale_moss_carpet'):
                n += 1
                if below is None or below in FREE:
                    bad.append(((x, y, z), name, below))
        check(f'7a {lk}: every plant ({n}) on a valid support (vanilla 26.3 tags)', not bad, bad[:4])
        water = [(c, b) for c, b in lay.items() if bid(b) == 'water']
        flow = [c for c, _b in water for q in ((c[0] + 1, c[1], c[2]), (c[0] - 1, c[1], c[2]), (c[0], c[1], c[2] + 1),
                                               (c[0], c[1], c[2] - 1), (c[0], c[1] - 1, c[2]))
                if lay.get(q) is None or bid(lay.get(q)) in FREE]
        check(f'7b {lk}: the pond water ({len(water)} cells) cannot flow (water / solid round and below)', not flow, flow[:3])
    # F2 (HR-43): no random-ticking floor block (mycelium, grass, nylium) under a cover that kills it at a random tick (an
    # opaque block, a slab / stairs with a full bottom face, full or waterlogged water: vanilla SpreadingSnowyBlock /
    # NyliumBlock turn it into dirt / netherrack, the look would drift); such a floor cell is the same block in every look
    TICKS = ('grass_block', 'mycelium', 'crimson_nylium', 'warped_nylium')

    def kills(b):
        if b is None:
            return False
        n = bid(b)
        return (opaque(b) or n == 'water' or 'waterlogged=true' in b or (n.endswith('_slab') and 'type=top' not in b)
                or (n.endswith('_stairs') and 'half=top' not in b))
    covered = set()
    for lk in LOOKS:
        lay = LAY[lk]
        bad = [((x, y, z), bid(b), bid(lay.get((x, y + 1, z)))) for (x, y, z), b in lay.items()
               if bid(b) in TICKS and kills(lay.get((x, y + 1, z)))]
        check(f'7d {lk}: no mycelium / grass / nylium under a cover that kills it ({len(bad)})', not bad, bad[:4])
        covered |= {(x, y, z) for (x, y, z), b in lay.items() if kills(lay.get((x, y + 1, z))) and b is not None
                    and y == 200}
    diff = [c for c in covered if len({LAY[lk].get(c) for lk in LOOKS}) != 1 or bid(LAY['moon'].get(c)) in TICKS]
    check(f'7e the floor under covers ({len(covered)} cells) is one non-ticking block in every look', not diff,
          [(c, [LAY[lk].get(c) for lk in LOOKS]) for c in diff[:2]])
# ================================================================================================== 8
if want(8):
    print('== 8. the moon, the composition')
    mx, my, mz = T.MOON_POS
    cx, cz = A['cx'], A['cz']
    br = math.degrees(math.atan2(mx - cx, -(mz - cz))) % 360
    el = math.degrees(math.atan2(my - A['cy'], math.hypot(mx - cx, mz - cz)))
    R = T.MOON_R
    check(f'8a the moon card: centre api.MOON_POS, bearing {br:.1f} ~ 12, elevation {el:.1f} ~ 22, r {R}, rlk:view/moon/home the same',
          abs(br - API.MOON_BEARING) < 0.5 and abs(el - API.MOON_ELEV) < 0.6 and T.F.MOON == API.MOON_POS
          and T.F.GLYPHS['moon'][1] == 2 * R == 2 * API.MOON_R)
    for lk in LOOKS:
        lay = LAY[lk]
        blocked = []
        for eye_name, eye in (('C', (cx, A['cy'] + 1.62, cz)), ('start', (A['start']['x'], A['start']['y'] + 1.62, A['start']['z']))):
            for i in range(-3, 4):
                for j in range(-3, 4):
                    tx, ty = mx + i * (R - .4) / 3 * (1 if abs(i) < 3 else 0.97), my + j * (R - .4) / 3
                    if math.hypot(tx - mx, ty - my) > R - .3 or ty < 210:
                        continue
                    tgt = (tx, ty, mz + 0.001)
                    v = [tgt[k] - eye[k] for k in range(3)]
                    n = math.sqrt(sum(a * a for a in v))
                    steps = int(n / 0.05)
                    for s in range(1, steps):
                        p = [eye[k] + v[k] * s / steps for k in range(3)]
                        c = (math.floor(p[0]), math.floor(p[1]), math.floor(p[2]))
                        b = lay.get(c)
                        if b is not None and bid(b) not in ('air', 'light', 'barrier', 'bamboo'):
                            blocked.append((eye_name, (round(tx, 1), round(ty, 1)), c, bid(b)))
                            break
        check(f'8b {lk}: the moon disc over y 210 unobstructed from C and from start but for thin poles (sight lines to its face)', not blocked, blocked[:4])
    feet = sorted((p[2], p[7]) for p in T.F.PROPS if p[0] == 'slab' and p[3] == T.F.SLAB['base'])
    side = [angdiff(bearing_of(x, T.F.SLAB['front']), br) for x, _lean in feet]
    check('8c two slabs, left and right of the bearing of the moon, their tops leaning together', len(feet) == 2 and side[0] < 0 < side[1]
          and feet[0][1] > 0 > feet[1][1], (feet, side))
    own = {c[0]: c[1:] for c in T.F.CARDS}
    for f in ('spawn_moon', 'spawn_red'):
        rows = (DP / f'data/rlk/function/field/cards/{f}.mcfunction').read_text(encoding='utf-8').split('\n')
        far = {k: [r.split('view_range:')[1].split('f')[0] for r in rows if f'"rlk_fc_{k}"' in r] for k in ('moon', 'halo', 'moon2', 'halo2')}
        check(f'8d {f}: a second moon and halo wait unseen in the same place (rlk:view/moon/ready, swap)', own['moon2'] == own['moon'] and own['halo2'] == own['halo']
              and far == {'moon': ['3'], 'halo': ['3'], 'moon2': ['0'], 'halo2': ['0']}, far)
    words = ('sign', 'banner', 'lectern', 'text', 'glyph', 'item_frame', 'map')
    texty = sorted({bid(b) for lk in LOOKS for b in LAY[lk].values() if any(w in bid(b) for w in words)})
    check('8e no sign / banner / text block', not texty, texty)

# ================================================================================================== 9
if want(9):
    print('== 9. points')
    D = T.DECO
    lay = LAY['moon']
    check('9a api.deco() returns the theme DECO (same shape as DECO_DEFAULT)', API.deco() is T.DECO
          and set(D) == set(API.DECO_DEFAULT) and len(D['lotus']) == len(API.DECO_DEFAULT['lotus']) == 8)
    bad = []
    cells = set()
    for x, y, z in D['lotus']:
        c = (math.floor(x), math.floor(z))
        cells.add(c)
        ok = y == A['cy'] - 0.1 and all(bid(lay.get((c[0] + dx, 200, c[1] + dz))) == 'water' for dx in (-1, 0, 1) for dz in (-1, 0, 1)) \
            and (c[0], 201, c[1]) not in lay and d_of(*c) > T.BARRIER_R
        if not ok:
            bad.append((x, y, z))
    check('9c 8 lotus points on open pond water (the cell and its 8 neighbours water, nothing above), distinct, outside the ring',
          not bad and len(cells) == 8, bad)
    sx, sy, sz = D['seat_rock']
    near = [(x, z) for x, z in WALK if math.hypot(x + 0.5 - sx, z + 0.5 - sz) <= T.SEAT_CLEAR
            and T.base_markers().get((x, 201, z)) in (('reed', 'tall'), ('reed', 'mid'))]
    check('9d the seat rock = api.SEAT_POS on the field (walk disc, solid floor), clear of standing reeds',
          D['seat_rock'] == API.SEAT_POS and d_of(math.floor(sx), math.floor(sz)) <= A['walk'] - 1
          and opaque(lay.get((math.floor(sx), 200, math.floor(sz)))) and not near, near)
    P = T.POINTS
    check('9e POINTS: centre / spawn = C, start = the registry start, moon = api.MOON_POS, seat facing the moon',
          P['spawn'][:3] == (880.0, 201.0, 8.0) and P['start'] == (A['start']['x'], A['start']['y'], A['start']['z'], A['start']['yaw'])
          and P['moon'][:3] == API.MOON_POS and P['seat'][:3] == API.SEAT_POS)

# ================================================================================================== 10
if want(10):
    print('== 10. the sim build / looks / the waiting request / restore (cmsim, the shipped tree)')
    import cmsim as M  # noqa: E402
    s, pl = M.setup(DP)
    M.PLAYER_LOAD[0] = 0
    C0 = M.C0
    shipped = s.load

    def load(fid):
        """the simulator's tick also calls functions of the old game that this pack does not have; the cards change no block"""
        if fid not in s.cache and (fid.startswith('rlk:field/cards/')
                                   or not (DP / f'data/rlk/function/{fid.split(":", 1)[1]}.mcfunction').is_file()):
            s.cache[fid] = []
        return shipped(fid)
    s.load = load
    s.call('rlk:mboss/ar/hr_field/fl_on', C0)
    M.run(s, 5)

    def world_of(s):
        return {k: v for k, v in s.blocks.items() if in_box(k)}

    def norm(lay):
        return {k: bid(v) + (('[' + v.split('[', 1)[1]) if '[' in v else '') for k, v in lay.items()}

    def run_job(limit=80, each=None):
        n = 0
        while (M.mb(s, '#mbArBuild') or 0) > 0 and n < limit:
            if each:
                each(n)
            M.world(s)
            n += 1
        return n
    s.call('rlk:mboss/arena/hr_field/build', C0)
    n = run_job(200)
    st = s.storage.get('rlk:mboss', {})
    w = world_of(s)
    NM = norm(LAY['moon'])
    diff = [c for c in set(w) | set(NM) if w.get(c) != NM.get(c)]
    check(f'10a the build job ({n} ticks) leaves the moon layout exactly; stamp hr_field@2:moon', not diff
          and st.get('built_hr_field') == 'hr_field@2:moon', (len(diff), [(c, w.get(c), NM.get(c)) for c in diff[:3]]))
    s.setsc('#spOn', 'mb', 1)                                   # as in a fight: the chunks stay loaded after a job
    s.call('rlk:mboss/ar/hr_field/fl_on', C0)
    M.run(s, 5)
    # the core's request: #hrLook hr keeps the wanted look; a job starts at the first tick with #mbArBuild 0
    req = {'look': None}
    started = []

    def core_tick(k):
        if req['look'] and (M.mb(s, '#mbArBuild') or 0) == 0:
            r = s.call(f'rlk:mboss/arena/hr_field/look/{req["look"]}', C0)
            if r:
                started.append((k, req['look']))
                req['look'] = None
    s.call('rlk:mboss/arena/hr_field/look/crimson', C0)
    r = s.call('rlk:mboss/arena/hr_field/look/dark', C0)
    check('10b a look call while a job runs is refused (the job keeps running)', not r and s.storage['rlk:mboss']['arjob']['look']
          == 'crimson')
    req['look'] = 'dark'
    ticks, last = [], {}

    def watch(k):
        core_tick(k)
        i = s.storage.get('rlk:mboss', {}).get('arjob', {}).get('i')
        if i is not None:
            last[k] = i
    n = 0
    for k in range(80):
        watch(k)
        before = dict(world_of(s))
        M.world(s)
        after = world_of(s)
        if before != after:
            ticks.append(k)
        if (M.mb(s, '#mbArBuild') or 0) == 0 and not req['look'] and k > 2:
            n = k
            break
    w = world_of(s)
    ND = norm(LAY['dark'])
    diff = [c for c in set(w) | set(ND) if w.get(c) != ND.get(c)]
    check(f'10c the request waits for the crimson job, then runs: dark exactly (started at {started})', not diff and started
          and started[0][1] == 'dark' and s.storage['rlk:mboss'].get('built_hr_field') == 'hr_field@2:dark',
          (len(diff), [(c, w.get(c), ND.get(c)) for c in diff[:3]]))
    first = started[0][0] if started else 0
    red, dark = [t for t in ticks if t < first], [t for t in ticks if t >= first]
    check(f'10d the crimson job changes the world on 2 ticks in a row ({red}); dark has its blocks, nothing changes', len(red) == 2
          and red[1] - red[0] == 1 and not dark, dark)
    r = s.call('rlk:mboss/arena/hr_field/ensure', C0)
    n = run_job(50)
    w = world_of(s)
    diff = [c for c in set(w) | set(NM) if w.get(c) != NM.get(c)]
    check(f'10e ensure (the next prep) restores moon with the look job ({n} ticks), not a rebuild; then ensure returns 1',
          not r and not diff and s.storage['rlk:mboss'].get('built_hr_field') == 'hr_field@2:moon'
          and s.call('rlk:mboss/arena/hr_field/ensure', C0) == 1, len(diff))
    M.PLAYER_LOAD[0] = 96

print(f'test_arena_hr: {NCHK[0] - len(FAILS)}/{NCHK[0]} passed' + (f', {len(FAILS)} FAILED: {FAILS}' if FAILS else ''))
sys.exit(1 if FAILS else 0)
