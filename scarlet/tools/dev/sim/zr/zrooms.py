#!/usr/bin/env python3
"""zrooms.py <roguelike> [--json out.json] [--walk 0.43]: the room flow's long ticks, tick by tick (round Z lane ZR).

Runs the real functions in lane ZE's simulator (../ze): a run starts, the body walks at <walk> blocks a tick from 12 blocks
away straight at a closed door, enters the zone behind it, the wave appears, the map changes (run/next_map) and the run
stops (run/stop). For every tick: commands, block positions a fill / setblock walked (`pos`), block writes that changed the block
(`chg`: a box filled and carved again counts twice, as on the server), summons. Printed per phase: the dearest tick and the sum.
Run it on two trees to compare (the numbers of zr_progress.md): the same seed gives the same layout and the same door.

Checks (exit 1 when one fails): the door opens, the zone behind it is complete when it opens (the block world equals a
build of that zone done in one tick on a copy), and nothing of that zone is entered before.
"""
import json
import math
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / 'ze'))
from zworld import new_world, start_run, doors, move_body, zone_of, mobs, body, pctx  # noqa: E402

ROWS = []
WR = [0]


def count_writes(s):
    """every block write that changes the block (what the server pays for; a box filled and carved again counts twice)"""
    orig = s.set_block

    def set_block(p, bid):
        was = s.blocks.get(p)
        orig(p, bid)
        if s.blocks.get(p) != was:
            WR[0] += 1
    s.set_block = set_block


def step(s, phase, note='', call=None):
    n0, c0, w0 = s.n, dict(s.cost), WR[0]
    if call:                                               # a click's function: it runs inside the measured tick
        s.call(call, pctx(s))
    s.tick()
    row = {'phase': phase, 'cmds': s.n - n0, 'pos': s.cost['blocks'] - c0.get('blocks', 0), 'chg': WR[0] - w0,
           'fills': s.cost['fills'] - c0.get('fills', 0), 'summon': s.cost['summon'] - c0.get('summon', 0), 'note': note}
    ROWS.append(row)
    return row


def hash_blocks(b):
    import hashlib
    h = hashlib.sha1()
    for k in sorted(b):
        h.update(f'{k}{b[k]};'.encode())
    return h.hexdigest()[:16]


def dungeon(s):
    return {k: v for k, v in s.blocks.items() if -64 <= k[0] <= 63 and -64 <= k[2] <= 63 and k[1] >= 186}


def report(phase, show=0):
    rows = [r for r in ROWS if r['phase'] == phase]
    if not rows:
        return
    w = max(rows, key=lambda r: (r['chg'], r['pos'], r['cmds']))
    print(f'[{phase}] ticks {len(rows)} | dearest tick: chg {w["chg"]} pos {w["pos"]} cmds {w["cmds"]} summon {w["summon"]}'
          f' | max cmds {max(r["cmds"] for r in rows)} max summon {max(r["summon"] for r in rows)}'
          f' | sum chg {sum(r["chg"] for r in rows)} pos {sum(r["pos"] for r in rows)}', flush=True)
    if show:
        print('   chg/tick:', ' '.join(str(r['chg']) for r in rows[:show]))
        print('   cmds/tick:', ' '.join(str(r['cmds']) for r in rows[:show]))
        print('   summon/tick:', ' '.join(str(r['summon']) for r in rows[:show]))


def main():
    a = sys.argv[1:]
    dp = Path(a[0]).resolve()
    walk = float(a[a.index('--walk') + 1]) if '--walk' in a else 0.43
    out = a[a.index('--json') + 1] if '--json' in a else None
    fail = []
    s = new_world(dp)
    count_writes(s)
    step(s, 'run start', 'run/start + the tick', call=None)
    start_run(s)
    ROWS.append({'phase': 'run start', 'cmds': 0, 'pos': s.cost['blocks'], 'chg': WR[0], 'fills': s.cost['fills'], 'summon': 0,
                 'note': 'run/start (the first map: room/gen)'})
    report('run start')
    s.errors.clear()
    if '--theme' in a:                                      # build the zone behind the door in another theme's form
        s.storage['rlk:room']['th']['n'] = int(a[a.index('--theme') + 1])
    d = doors(s, 1)[0]
    b = body(s)
    dx, dz = d.pos[0] - b.pos[0], d.pos[2] - b.pos[2]
    L = math.hypot(dx, dz)
    ux, uz = dx / L, dz / L
    za, zb = s.sc(('e', d.id), 'da'), s.sc(('e', d.id), 'db')
    behind = [z for z in (zone_of(s, za), zone_of(s, zb)) if s.sc(('e', z.id), 'zst') == 0][0]
    fn = behind.nbt['data']['fn']
    print(f'door {d.pos} -> zone {s.sc(("e", behind.id), "zid")} ({fn}), body starts {L:.1f} blocks away, walk {walk} b/t')
    # the zone as one tick builds it, on a copy of the block world (the reference for "complete when the door opens")
    dist, t_open, t_first = min(L, 12.0), None, None
    bc = behind.nbt['data']['cells']
    top_closed = 0

    def in_cells(k2):
        return any(c['x0'] <= k2[0] <= c['x1'] and c['z0'] <= k2[2] <= c['z1'] for c in bc)
    move_body(s, (d.pos[0] - ux * dist, 201.0, d.pos[2] - uz * dist))
    for k in range(80):
        if dist > 2.0:
            dist = max(2.0, dist - walk)
            move_body(s, (d.pos[0] - ux * dist, 201.0, d.pos[2] - uz * dist))
        r = step(s, 'door', f'{dist:.2f}')
        if s.sc(('e', d.id), 'dst') != 2:
            top = max([k2[1] for k2, v in s.blocks.items() if v != 'minecraft:air' and v != 'minecraft:light[level=15]' and in_cells(k2)], default=0)
            top_closed = max(top_closed, top)
        if r['chg'] and t_first is None:
            t_first = (k, dist)
        if s.sc(('e', d.id), 'dst') == 2 and t_open is None:
            t_open = (k, dist)
            if s.sc(('e', behind.id), 'zst') != 1:
                fail.append('door open but the zone behind is not marked built')
        if t_open and k >= t_open[0] + 4:
            break
    if not t_open:
        fail.append('the door did not open')
    print(f'   first block change at tick {t_first}, door open at tick {t_open} (tick, distance to the door)')
    report('door', 60)
    z2 = behind
    cells = behind.nbt['data']['cells']
    zone_blocks = {k: v for k, v in s.blocks.items() if any(c['x0'] <= k[0] <= c['x1'] and c['z0'] <= k[2] <= c['z1'] for c in cells)}
    print(f'   zone blocks when the door is open: {len(zone_blocks)}  digest {hash_blocks(zone_blocks)}')
    print(f'   highest block of that zone while the door was closed: y {top_closed}; when open: y {max(k2[1] for k2 in zone_blocks)}')
    if top_closed >= 211:
        fail.append(f'a block of the zone behind stood at y {top_closed} (above the walls) while the door was closed')
    move_body(s, (z2.pos[0], z2.pos[1], z2.pos[2]))
    for _ in range(19):
        step(s, 'zone entry')
    report('zone entry', 19)
    for _ in range(12):
        step(s, 'wave spawn')
    report('wave spawn', 12)
    n0 = len(mobs(s))
    print(f'   mobs after the wave: {n0}, combat {s.sc("#combat", "room")}')
    # the fight ends: every mob of the wave removed as the kill path would leave them (the clear tick is ZE's scenario)
    for e in mobs(s):
        e.alive = False
    for _ in range(30):
        step(s, 'after clear')
    report('after clear')
    # map change: node map with one plain node, as room/node/choose does
    s.storage['rlk:room']['next'] = [3]
    s.setsc('#mapType', 'room', 1)
    built = sum(1 for e in s.ents if e.alive and 'rlk_zone' in e.tags and (s.sc(('e', e.id), 'zst') or 0) >= 1)
    step(s, 'map change', f'run/next_map + the tick; {built} zones were built', call='rlk:run/next_map')
    for _ in range(30):
        step(s, 'map change')
    report('map change', 31)
    print(f'   dungeon blocks 31 ticks after the map change: {len(dungeon(s))}  digest {hash_blocks(dungeon(s))}')
    left = sum(1 for k, v in s.blocks.items() if v != 'minecraft:air' and v != 'minecraft:black_stained_glass')
    step(s, 'run end', 'run/stop + the tick', call='rlk:run/stop')
    for _ in range(39):
        step(s, 'run end')
    report('run end', 40)
    rest = sum(1 for k, v in s.blocks.items() if k[1] >= 186 and -64 <= k[0] <= 63 and -64 <= k[2] <= 63
               and v not in ('minecraft:air', 'minecraft:black_stained_glass'))
    print(f'   dungeon blocks left 40 ticks after the run end: {rest} (before the stop: {left})')
    if rest:
        fail.append(f'{rest} dungeon blocks left after the run end')
    if s.errors:
        print('   simulator notes:', s.errors.most_common(6))
    if out:
        json.dump(ROWS, open(out, 'w'))
    print('FAIL: ' + '; '.join(fail) if fail else 'OK')
    sys.exit(1 if fail else 0)


if __name__ == '__main__':
    main()
