#!/usr/bin/env python3
"""mkzbench.py <roguelike> [--old <git ref>] [zone ...]: the zone-build bench (round Z lane ZR).

Writes the pack $RLK_DEV/mcprof/world/datapacks/zrb and the bot script s_zbench.txt next to this file. For every zone
(default: a 4-cell and a 1-cell one of theme 7) it measures, each REPS times with an erase between:

  o_<i>     the build as it was at <git ref> (default origin/wip/z: one function, one tick)
  w_<i>     today's build, every slice in one tick (what room/zone_build does when nothing was built ahead)
  s_<i>     today's build, one slice a tick (what room/zb_tick does ahead of the door)
  e_<i>     the erase of room/erase_cell on the zone's cells
and the parts of one cell on an erased area: the old wall box (4 000 blocks), its carve back to air, the walls alone,
the light layer, a fill that changes nothing, and the box with `strict`.

Read the result with:  python3 bot.py 25565 Bot s_zbench.txt /tmp/zb.json | grep STAT   (the STAT line's max / top = the
build tick; for s_<i> the top four are the dearest slices). Remove the zrb folder afterwards.
"""
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
S = os.environ['RLK_DEV']
B = S + '/mcprof/world/datapacks/zrb'
REPS = 4
ROOT = os.path.abspath(sys.argv[1])
args = sys.argv[2:]
ref = 'origin/wip/z'
if '--old' in args:
    ref = args[args.index('--old') + 1]
    del args[args.index('--old'):args.index('--old') + 2]
zones = args or ['normal0_4_7', 'levelup7_7_1']
LZ = 'data/rlk/function/room/lz'
os.makedirs(B + '/data/zrb/function', exist_ok=True)
os.makedirs(B + '/data/minecraft/tags/function', exist_ok=True)
src = json.load(open(ROOT + '/pack.mcmeta'))
json.dump({'pack': {**{k: v for k, v in src['pack'].items() if k != 'description'}, 'description': 'zrb'}}, open(B + '/pack.mcmeta', 'w'))
json.dump({'values': ['zrb:tick']}, open(B + '/data/minecraft/tags/function/tick.json', 'w'))


def W(name, lines):
    open(B + f'/data/zrb/function/{name}.mcfunction', 'w').write('\n'.join(lines) + '\n')


tick, script = [], ['wait 200', 'con forceload add -64 -64 63 63', 'con scoreboard objectives add zrb dummy', 'wait 300']
FILL = re.compile(r'fill (-?\d+) (-?\d+) (-?\d+) (-?\d+) (-?\d+) (-?\d+) ')
for i, z in enumerate(zones):
    old = subprocess.run(['git', '-C', ROOT, 'show', f'{ref}:roguelike/{LZ}/{z}.mcfunction'], capture_output=True, text=True, check=True).stdout
    new = open(f'{ROOT}/{LZ}/{z}.mcfunction').read()
    n = int(new.rstrip().rsplit('\n', 1)[1].split()[1])
    cells = set()
    for m in FILL.finditer(old):
        v = list(map(int, m.groups()))
        if v[1] == v[4] == 200 and v[3] - v[0] == 19 and v[5] - v[2] == 19:
            cells.add((v[0], v[2]))
    W(f'o_{i}', old.splitlines())
    W(f'n_{i}', new.splitlines())
    W(f'w_{i}', [x for k in range(1, n + 1) for x in (f'scoreboard players set #zs room {k}', f'function zrb:n_{i}')])
    W(f's_{i}', ['scoreboard players add #k zrb 1', 'scoreboard players operation #zs room = #k zrb', f'function zrb:n_{i}',
                 f'execute if score #k zrb matches {n}.. run scoreboard players set #run zrb 0'])
    W(f'e_{i}', [x for (x, zz) in sorted(cells) for x in (
        f'fill {x} 186 {zz} {x + 19} 198 {zz + 19} minecraft:air strict', f'fill {x} 199 {zz} {x + 19} 199 {zz + 19} minecraft:black_stained_glass strict',
        f'fill {x} 200 {zz} {x + 19} 210 {zz + 19} minecraft:air strict', f'fill {x} 211 {zz} {x + 19} 230 {zz + 19} minecraft:air strict')])
    tick.append(f'execute if score #run zrb matches {i + 1} run function zrb:s_{i}')
    script += [f'con function zrb:e_{i}', 'wait 40']
    for r in range(REPS):
        for op in ('o', 'w'):
            script += [f'mark {op}_{i}', f'con function zrb:{op}_{i}', 'wait 30', f'mark e_{i}', f'con function zrb:e_{i}', 'wait 30']
        script += [f'mark s_{i}', 'con scoreboard players set #k zrb 0', f'con scoreboard players set #run zrb {i + 1}', 'wait 40',
                   f'mark e_{i}', f'con function zrb:e_{i}', 'wait 30']
    print(z, 'cells', len(cells), 'slices', n)
# the parts of one cell (x 0..19, z -60..-41)
P = {'box': ['fill 0 201 -60 19 210 -41 minecraft:stone'],
     'carve': ['fill 1 201 -59 18 210 -42 minecraft:air'],
     'clear': ['fill 0 200 -60 19 210 -41 minecraft:air strict'],
     'walls': ['fill 0 201 -60 0 210 -41 minecraft:stone', 'fill 19 201 -60 19 210 -41 minecraft:stone',
               'fill 1 201 -60 18 210 -60 minecraft:stone', 'fill 1 201 -41 18 210 -41 minecraft:stone'],
     'light': ['fill 1 209 -59 18 209 -42 minecraft:light[level=15]'],
     'noop': ['fill 0 201 -60 19 210 -41 minecraft:air'] * 4,
     'boxs': ['fill 0 201 -60 19 210 -41 minecraft:stone strict']}
for k, v in P.items():
    W('p_' + k, v)
script += ['con function zrb:p_clear', 'wait 30']
for r in range(REPS):
    for seq in (('box', 'carve'), ('walls', 'light'), ('noop',), ('boxs',)):
        for k in seq:
            script += [f'mark p_{k}', f'con function zrb:p_{k}', 'wait 30']
        script += ['mark p_clear', 'con function zrb:p_clear', 'wait 30']
script += ['mark end', 'quit']
W('tick', tick)
open(HERE + '/s_zbench.txt', 'w').write('\n'.join(script) + '\n')
print(len(script), 'script lines ->', HERE + '/s_zbench.txt')
