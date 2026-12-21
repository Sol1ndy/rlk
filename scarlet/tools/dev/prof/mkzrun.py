#!/usr/bin/env python3
"""mkzrun.py [--first 8] [--normal 6]: a scripted run for the profiling server (round Z lane ZR) — the room flow's long ticks.

Writes  tools/dev/prof/s_zrun.txt  (bot script) and a small second datapack  $RLK_DEV/mcprof/world/datapacks/zrf  that fixes
the layout the run rolls (room/pick/first and room/pick/normal always take the given index), so that two sessions on two
trees walk the same map. REMOVE THE zrf FOLDER AFTER THE SESSIONS (`mkzrun.py --clean`): it changes what every later
profiling session rolls.

The run: room/setup, run/start without the start-item pick, then per map: the body is put 9.5 blocks in front of the nearest
closed door and moved 0.43 blocks a tick up to 2 blocks from it (an out-of-combat sprint), the zone behind is entered (the
body is put on its marker), the waves are removed with `kill` every 30 ticks, a second door the same way; then the node map
is skipped (rlk:room next = [3], run/next_map), the same again on a normal map, a second map change, and run/stop.
Sections (`mark`): start, door1 entry1 wave1 kills1, door2 entry2 wave2 kills2, map1, door3 entry3 wave3 kills3, map2, door4,
end. Compare a section's max and its count of ticks over 50 ms between two sessions made one after the other.

    python3 tools/dev/prof/mkzrun.py
    RLK_DEV=... bash tools/dev/prof/srv.sh start $PWD
    python3 tools/dev/prof/bot.py 25565 Bot tools/dev/prof/s_zrun.txt st.json
    bash tools/dev/prof/srv.sh stop;  python3 tools/dev/prof/mkzrun.py --clean
"""
import os, sys, shutil

HERE = os.path.dirname(os.path.abspath(__file__))
PACK = os.environ['RLK_DEV'] + '/mcprof/world/datapacks/zrf'
BODY = '@e[tag=rlk_body,limit=1]'
DOOR = '@e[tag=zr_d,limit=1]'


def door(n, out):
    out += ['con tag @e remove zr_d', 'con tag @e remove zr_z',
            f'con execute at {BODY} run tag @e[tag=rlk_door,scores={{dst=1,dvis=1}},limit=1,sort=nearest] add zr_d',
            f'con execute as @e[tag=rlk_zone,scores={{zst=0}}] if score @s zid = {DOOR} da run tag @s add zr_z',
            f'con execute as @e[tag=rlk_zone,scores={{zst=0}}] if score @s zid = {DOOR} db run tag @s add zr_z',
            f'con execute at {DOOR} facing entity {BODY} feet rotated ~ 0 positioned ^ ^ ^12 positioned over motion_blocking_no_leaves run tp {BODY} ~ ~ ~',
            'wait 20', f'con say ZR door{n}', f'con data get entity @e[tag=zr_z,limit=1] data.fn', f'mark door{n}']
    d = 9.5
    while d > 2.0:
        d = max(2.0, d - 0.43)
        out.append(f'con execute at {DOOR} facing entity {BODY} feet rotated ~ 0 positioned ^ ^ ^{d:.2f} positioned over motion_blocking_no_leaves run tp {BODY} ~ ~ ~')
    out += ['wait 20', f'con scoreboard players get {DOOR} dst']


def enter(n, out):
    out += [f'mark entry{n}', f'con execute at @e[tag=zr_z,limit=1] run tp {BODY} ~ ~ ~', 'wait 18',
            f'mark wave{n}', 'wait 25', 'con execute if entity @e[tag=rlk_zmob]', f'mark kills{n}']
    for _ in range(4):
        out += ['con kill @e[tag=rlk_zmob]', 'wait 30']
    out += ['con scoreboard players get #combat room']


def main():
    a = sys.argv[1:]
    if '--clean' in a:
        shutil.rmtree(PACK, ignore_errors=True); print('removed', PACK); return
    first = int(a[a.index('--first') + 1]) if '--first' in a else 8
    normal = int(a[a.index('--normal') + 1]) if '--normal' in a else 6
    f = PACK + '/data/rlk/function/room/pick'
    os.makedirs(f, exist_ok=True)
    src = open(HERE + '/../../../pack.mcmeta').read()
    open(PACK + '/pack.mcmeta', 'w').write(src)
    for kind, i in (('first', first), ('normal', normal)):
        open(f'{f}/{kind}.mcfunction', 'w').write(f'data modify storage rlk:room a.i set value {i}\n'
                                                   f'function rlk:room/pick/copy_{kind} with storage rlk:room a\n')
    o = ['itype 70', 'wait 240', 'con data modify storage rlk:config start_picks set value 0', 'cmd function rlk:room/setup',
         'wait 200', 'use 2 1', 'wait 40', 'con data get storage rlk:room ready', 'con datapack list enabled', 'mark idle', 'wait 110',
         'con say ZR start', 'mark start', 'con execute as Bot at @s run function rlk:run/start', 'wait 60',
         'con data get storage rlk:room cur.zones[0].fn']
    door(1, o); enter(1, o); door(2, o); enter(2, o)
    for m in (1, 2):
        o += ['con data modify storage rlk:room next set value [3]', 'con scoreboard players set #mapType room 1',
              f'con say ZR map{m}', f'mark map{m}', 'con execute as Bot at @s run function rlk:run/next_map', 'wait 60',
              'con data get storage rlk:room cur.zones[0].fn']
        door(2 + m, o)
        if m == 1:
            enter(3, o)
    o += ['con say ZR end', 'mark end', 'con execute as Bot at @s run function rlk:run/stop', 'wait 60', 'mark tail', 'wait 20',
          'con say ZR done', 'quit']
    open(HERE + '/s_zrun.txt', 'w').write('\n'.join(o) + '\n')
    print('wrote', HERE + '/s_zrun.txt', len(o), 'lines; pack', PACK, f'(first {first}, normal {normal})')


if __name__ == '__main__':
    main()
