#!/usr/bin/env python3
"""ztrace.py <roguelike A> <roguelike B> [--scen lobby,room,elem,mboss,hr] [--scale 0.4] [--skip a,b,#x:tmp] [--jobs 2]:
the same scripted scenarios (zprofile.py's) on two trees, compared tick for tick (round Z lane ZE: a performance fix must
leave the trace as it was).

After every tick the whole observable state is hashed in parts: entities (type, tags, position, rotation, motion, NBT, team,
vehicle, attributes, effects, the player's inventory), scores, storage, the tick's presentation commands with their place
(particle, playsound, title, tellraw, bossbar ...), scheduled functions, blocks. Exit 0 = every tick of every scenario equal
(the command counts of both sides are printed: the saving). On the first different tick the differing entries are printed.

`--skip`: objectives (`hbW`), holder:objective pairs (`#hasSh:tmp`) or a storage (`storage:rlk:hb`) left out of the comparison - only for bookkeeping a fix
adds or a scratch register only the changed function reads; each use is listed in ze_progress.md with its reason.
Scratch storage `rlk:tmp` is compared like everything else.
"""
import hashlib
import json
import subprocess
import sys
import threading
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
PARTS = ('ents', 'scores', 'storage', 'out', 'sched', 'blocks')


def scen_list(names):
    import zprofile as zp
    out = []
    if 'lobby' in names:
        out.append(('lobby 루미네', lambda dp: zp.lobby(dp, 'lumine', '루미네')))
        out.append(('lobby 아를레키노', lambda dp: zp.lobby(dp, 'arlecchino', '아를레키노')))
    if 'room' in names:
        out.append(('run: room, door, wave, fights 3/8/15, kills', zp.run_scen))
    if 'elem' in names:
        out.append(('room fight with every element', zp.elem_scen))
    if 'hp' in names:
        out.append(('lobby, the camera player hurt / hungry / effects cleared', zp.hp_scen))
    if 'mboss' in names:
        out.append(('mid-boss 파수꾼', lambda dp: zp.boss_scen(dp, 'mid-boss fight (파수꾼)', 'rlk:mboss/test/start', {'id': 'guardian'},
                                                              ['rlk:mboss/main'])))
    if 'hr' in names:
        out.append(('홍련', lambda dp: zp.boss_scen(dp, '홍련 fight', 'rlk:boss/test/special', {'id': 'scarlet'}, ['rlk:mboss/main'])))
    return out


def skipper(skip):
    objs = {x for x in skip if ':' not in x or x.startswith('storage:')}
    pairs = {tuple(x.split(':', 1)) for x in skip if ':' in x and not x.startswith('storage:')}
    return objs, pairs


def digest(s, objs, pairs, full=False):
    st = s.state(skip_storage=tuple(x[8:] for x in objs if x.startswith('storage:')))
    sc = {k: v for k, v in st['scores'].items() if k[1] not in objs and (str(k[0]), k[1]) not in pairs}
    parts = {'ents': st['ents'], 'scores': sorted((str(k), v) for k, v in sc.items()), 'storage': st['storage'],
             'out': st['out'], 'sched': st['sched'], 'blocks': sorted(st['blocks'].items())}
    if full:
        return parts
    return [hashlib.md5(repr(parts[p]).encode()).hexdigest()[:12] for p in PARTS]


def run_tree(dp, names, scale, skip, stop_at=None):
    """-> {scenario: {'dig': [[6 hashes] per tick], 'cmds': n}}; with stop_at = (scenario, tick): that tick's full state."""
    import zsim
    import zprofile as zp
    zp.SCALE = scale
    objs, pairs = skipper(skip)
    res = {}
    for name, fn in scen_list(names):
        if stop_at and stop_at[0] != name:
            continue
        digs = []
        cmds = [0]
        grab = {}

        class Stop(Exception):
            pass

        def hook(s, digs=digs, cmds=cmds, grab=grab):
            s.trace_out = True
            if stop_at and len(digs) == stop_at[1]:
                grab['state'] = digest(s, objs, pairs, full=True)
                raise Stop()
            digs.append(digest(s, objs, pairs))
            cmds[0] = s.n
        zsim.TICK_HOOKS[:] = [hook]
        try:
            fn(dp)
        except Stop:
            return grab['state']
        zsim.TICK_HOOKS[:] = []
        res[name] = {'dig': digs, 'cmds': cmds[0]}
        zp.RES.clear()
    return res


def diff_states(a, b, limit=14):
    for p in PARTS:
        if a[p] == b[p]:
            continue
        print(f'  part `{p}` differs:')
        if isinstance(a[p], str):
            i = next((k for k in range(min(len(a[p]), len(b[p]))) if a[p][k] != b[p][k]), 0)
            print('    A ..' + a[p][max(0, i - 120):i + 160])
            print('    B ..' + b[p][max(0, i - 120):i + 160])
            continue
        sa, sb = [repr(x) for x in a[p]], [repr(x) for x in b[p]]
        if p in ('ents', 'out') and len(sa) == len(sb):
            n = 0
            for k, (x, y) in enumerate(zip(sa, sb)):
                if x != y and n < limit:
                    i = next((j for j in range(min(len(x), len(y))) if x[j] != y[j]), 0)
                    print(f'    #{k} A {x[:90]} .. {x[max(0, i - 60):i + 120]}')
                    print(f'    #{k} B {y[:90]} .. {y[max(0, i - 60):i + 120]}')
                    n += 1
            continue
        only_a = [x for x in sa if x not in set(sb)]
        only_b = [x for x in sb if x not in set(sa)]
        if not only_a and not only_b:
            print('    same entries in another order')
        for x in only_a[:limit]:
            print('    only A: ' + x[:260])
        for x in only_b[:limit]:
            print('    only B: ' + x[:260])
        print(f'    ({len(only_a)} only in A, {len(only_b)} only in B)')


def main():
    a = sys.argv[1:]
    if a and a[0] == '--child':
        dp, names, scale, skip, out = a[1], a[2].split(','), float(a[3]), [x for x in a[4].split(',') if x], a[5]
        json.dump(run_tree(dp, names, scale, skip), open(out, 'w'))
        return 0
    A, B = a[0], a[1]
    names, scale, skip, jobs = ['lobby', 'room', 'elem', 'mboss'], 0.4, [], 2
    a = a[2:]
    while a:
        if a[0] == '--scen':
            names = a[1].split(',')
        elif a[0] == '--scale':
            scale = float(a[1])
        elif a[0] == '--skip':
            skip = [x for x in a[1].split(',') if x]
        elif a[0] == '--jobs':
            jobs = int(a[1])
        a = a[2:]
    import tempfile
    tmp = Path(tempfile.mkdtemp(prefix='ztrace'))
    procs = []
    for side, dp in (('A', A), ('B', B)):
        for nm in names:
            out = tmp / f'{side}_{nm}.json'
            procs.append((side, nm, out, [sys.executable, str(Path(__file__).resolve()), '--child', dp, nm, str(scale), ','.join(skip),
                                           str(out)]))
    running = []
    todo = list(procs)
    fails = 0
    while todo or running:
        while todo and len(running) < jobs * 2:
            side, nm, out, cmd = todo.pop(0)
            running.append((side, nm, subprocess.Popen(cmd, stdout=subprocess.DEVNULL)))
        side, nm, p = running.pop(0)
        if p.wait() != 0:
            print(f'child {side} {nm} failed')
            fails += 1
    if fails:
        return 2
    bad = 0
    for nm in names:
        ra = json.load(open(tmp / f'A_{nm}.json'))
        rb = json.load(open(tmp / f'B_{nm}.json'))
        for sc in ra:
            da, db = ra[sc]['dig'], rb[sc]['dig']
            first = next((k for k in range(min(len(da), len(db))) if da[k] != db[k]), None)
            if first is None and len(da) != len(db):
                first = min(len(da), len(db))
            ca, cb = ra[sc]['cmds'], rb[sc]['cmds']
            if first is None:
                print(f'ok   {sc}: {len(da)} ticks equal; commands {ca} -> {cb} ({(cb - ca) * 100.0 / max(1, ca):+.1f} %)')
                continue
            bad += 1
            which = [PARTS[i] for i in range(len(PARTS)) if first < len(da) and first < len(db) and da[first][i] != db[first][i]]
            print(f'DIFF {sc}: first different tick {first} of {len(da)} / {len(db)} ({", ".join(which) or "length"})')
            if first < len(da) and first < len(db):
                sa = run_tree(A, [nm], scale, skip, stop_at=(sc, first))
                sb = run_tree(B, [nm], scale, skip, stop_at=(sc, first))
                diff_states(sa, sb)
    print('TRACE', 'EQUAL' if not bad else f'DIFFERENT in {bad} scenario(s)')
    return 1 if bad else 0


if __name__ == '__main__':
    box = []
    t = threading.Thread(target=lambda: box.append(main()))
    t.start()
    t.join()
    sys.exit(box[0] if box else 3)
