#!/usr/bin/env python3
"""zcbench.py <server dir> <java> <server.jar> [seconds per test]: lane ZC's copy of ze/bench/zbench.py with its own tests - the
floating displays of the kits: 87 / 25 displays teleported every tick against one carrier they ride, turning riding displays, and
what displays riding the avatar add to an NBT access of the avatar (round Z lane ZC). No player is needed: a tiny datapack `zb` runs K copies of one command every tick among 400 entities
(the mix of a room fight: displays, markers, interactions, husks, a mannequin) and `/tick query` gives the time per tick; the
cost of one command = (ms per tick - ms per tick of the empty test) / K.

The server dir is the bench's own (a copy of the loadcheck server's eula.txt / server.properties with a flat world,
pause-when-empty off, another port); it takes the loadcheck lock while it runs so that no other real-server job measures at
the same time. Player-side costs (`data get entity <player>`, `if items`, packets to a client) cannot be measured this way.
"""
import os
import re
import subprocess
import sys
import time
from pathlib import Path

SRV, JAVA, JAR = Path(sys.argv[1]), sys.argv[2], sys.argv[3]
SECS = float(sys.argv[4]) if len(sys.argv) > 4 else 9
FN = SRV / 'world/datapacks/zb/data/zb/function'
TESTS = []          # (name, as-tag, K, [lines])


def test(name, as_tag, k, lines):
    body = []
    while len(body) < k:
        body += lines
    TESTS.append((name, as_tag, len(body), body))


test('empty', 'zb_k', 1, ['scoreboard players add #x zb 1'])
test('tp 87 free block displays (one command, moves)', 'zb_k', 40, ['tp @e[type=minecraft:block_display,tag=zb_f] 20.0 -50.0 20.0 10 0',
                                                                 'tp @e[type=minecraft:block_display,tag=zb_f] 20.5 -50.0 20.0 20 0'])
test('tp 25 free block displays (one command, moves)', 'zb_k', 100, ['tp @e[type=minecraft:block_display,tag=zb_f25] 24.0 -50.0 20.0 10 0',
                                                                  'tp @e[type=minecraft:block_display,tag=zb_f25] 24.5 -50.0 20.0 20 0'])
test('tp the carrier of 87 riding block displays (moves)', 'zb_c', 400, ['tp @s 30.0 -50.0 30.0', 'tp @s 30.5 -50.0 30.0'])
test('tp the carrier of 25 riding block displays (moves)', 'zb_c25', 1000, ['tp @s 34.0 -50.0 30.0', 'tp @s 34.5 -50.0 30.0'])
test('rotate 87 riding block displays (one command)', 'zb_k', 40, ['execute as @e[type=minecraft:block_display,tag=zb_r] run rotate @s 10 0',
                                                                'execute as @e[type=minecraft:block_display,tag=zb_r] run rotate @s 20 0'])
test('tp 3 free block displays x3 selectors (old icon follow)', 'zb_k', 999, ['tp @e[tag=zb_i0] 20.0 -48.0 20.0 10 0', 'tp @e[tag=zb_i1] 20.0 -48.3 20.0 10 0',
                                                                            'tp @e[tag=zb_i2] 20.0 -48.6 20.0 10 0'])
test('rotate 6 riding block displays (new icon follow)', 'zb_k', 1000, ['execute as @e[type=minecraft:block_display,tag=zb_ri] run rotate @s 10 0',
                                                                     'execute as @e[type=minecraft:block_display,tag=zb_ri] run rotate @s 20 0'])
test('data get mannequin Rotation[0], no riders', 'zb_m', 1000, ['data get entity @s Rotation[0] 100'])
test('data get mannequin Rotation[0], 11 item displays riding', 'zb_m11', 1000, ['data get entity @s Rotation[0] 100'])
test('data get mannequin Rotation[0], 11 + 6 block displays riding', 'zb_m17', 1000, ['data get entity @s Rotation[0] 100'])
test('store result mannequin Motion[0], 11 riding', 'zb_m11', 500, ['execute store result entity @s Motion[0] double 0.000001 run scoreboard players get #one zb'])
test('store result mannequin Motion[0], 11 + 6 riding', 'zb_m17', 500, ['execute store result entity @s Motion[0] double 0.000001 run scoreboard players get #one zb'])


def write_pack():
    pk = SRV / 'world/datapacks/zb'
    (pk / 'data/minecraft/tags/function').mkdir(parents=True, exist_ok=True)
    (FN / 't').mkdir(parents=True, exist_ok=True)
    (pk / 'pack.mcmeta').write_text('{"pack":{"description":"zb","min_format":[121,0],"max_format":[121,0],"pack_format":121}}')
    (pk / 'data/minecraft/tags/function/tick.json').write_text('{"values":["zb:tick"]}')
    (pk / 'data/minecraft/tags/function/load.json').write_text('{"values":["zb:load"]}')
    (FN / 'load.mcfunction').write_text('scoreboard objectives add zb dummy\nscoreboard players set #one zb 1\nscoreboard players set #w zb 50\n'
                                        'gamerule max_command_sequence_length 10000000\nforceload add 0 0 63 63\n')
    (FN / 'tick.mcfunction').write_text('execute if data storage zb:run name run function zb:go with storage zb:run\n')
    (FN / 'go.mcfunction').write_text('$execute as @e[tag=$(as),limit=1] at @s run function zb:t/$(name)\n')
    (FN / 'one.mcfunction').write_text('scoreboard players add #x zb 1\n')
    (FN / 'm.mcfunction').write_text('$scoreboard players set #m zb $(a)\n')
    s = ['kill @e[tag=zb]']
    for i in range(150):
        s.append(f'summon minecraft:item_display {4 + i % 12}.5 -59 {4 + i // 12}.5 {{Tags:["zb","rlk_cmlink"{",\"zb_d\"" if i == 0 else ""}],item:{{id:"minecraft:stick",count:1}}}}')
    for i in range(100):
        s.append(f'summon minecraft:text_display {4 + i % 12}.5 -58 {4 + i // 12}.5 {{Tags:["zb","rlk_hb_num"{",\"zb_t\"" if i == 0 else ""}],text:{{text:"100/100",color:"white"}}}}')
    for i in range(80):
        s.append(f'summon minecraft:block_display {4 + i % 12}.5 -57 {4 + i // 12}.5 {{Tags:["zb","rlk_hb_fg"{",\"zb_b\"" if i == 0 else ""}],block_state:{{Name:"minecraft:red_concrete"}}}}')
    for i in range(39):
        s.append(f'summon minecraft:marker {4 + i % 12}.5 -59 {4 + i // 12}.5 {{Tags:["zb","rlk_room"{",\"zb_k\"" if i == 0 else ""}],data:{{a:1,fn:"x"}}}}')
    s.append('summon minecraft:marker 60.5 -59 60.5 {Tags:["zb","zb_far"]}')
    for i in range(16):
        s.append(f'summon minecraft:interaction {4 + i}.5 -59 20.5 {{Tags:["zb","rlk_mshield"{",\"zb_i\"" if i == 0 else ""}],width:1.2f,height:2.2f,response:false}}')
    for i in range(13):
        s.append(f'summon minecraft:husk {4 + i}.5 -59 22.5 {{Tags:["zb","rlk_mob"{",\"zb_h\"" if i == 0 else ""}],NoAI:1b,PersistenceRequired:1b,Silent:1b,'
                 f'Passengers:[{{id:"minecraft:text_display",Tags:["zb","zb_p"]}},{{id:"minecraft:block_display",Tags:["zb"]}}]}}')
    s.append('summon minecraft:mannequin 8.5 -59 24.5 {Tags:["zb","zb_m"],NoGravity:1b,immovable:1b}')
    for i in range(87):
        s.append('summon minecraft:block_display 20.0 -50.0 20.0 {Tags:["zb","zb_f"],teleport_duration:2,block_state:{Name:"minecraft:red_concrete"}}')
    for i in range(25):
        s.append('summon minecraft:block_display 24.0 -50.0 20.0 {Tags:["zb","zb_f25"],teleport_duration:2,block_state:{Name:"minecraft:red_concrete"}}')
    for i in range(6):
        s.append('summon minecraft:block_display 20.0 -48.0 20.0 {Tags:["zb","zb_i%d"],teleport_duration:2,block_state:{Name:"minecraft:red_concrete"}}' % (i % 3))
    s.append('summon minecraft:item_display 30.0 -50.0 30.0 {Tags:["zb","zb_c"],teleport_duration:2,Passengers:[' + ','.join(['{id:"minecraft:block_display",Tags:["zb","zb_r"],teleport_duration:10,block_state:{Name:"minecraft:red_concrete"}}'] * 87) + ']}')
    s.append('summon minecraft:item_display 34.0 -50.0 30.0 {Tags:["zb","zb_c25"],teleport_duration:2,Passengers:[' + ','.join(['{id:"minecraft:block_display",Tags:["zb","zb_r25"],teleport_duration:10,block_state:{Name:"minecraft:red_concrete"}}'] * 25) + ']}')
    s.append('summon minecraft:mannequin 12.5 -59 24.5 {Tags:["zb","zb_m11"],NoGravity:1b,immovable:1b,Passengers:[' + ','.join(['{id:"minecraft:item_display",Tags:["zb","zb_rig"],item:{id:"minecraft:stick",count:1}}'] * 11) + ']}')
    s.append('summon minecraft:mannequin 16.5 -59 24.5 {Tags:["zb","zb_m17"],NoGravity:1b,immovable:1b,Passengers:[' + ','.join(['{id:"minecraft:item_display",Tags:["zb","zb_rig"],item:{id:"minecraft:stick",count:1}}'] * 11 + ['{id:"minecraft:block_display",Tags:["zb","zb_ri"],teleport_duration:10,block_state:{Name:"minecraft:red_concrete"}}'] * 6) + ']}')
    s.append('effect give @e[tag=zb_h] minecraft:night_vision infinite 0 true')
    (FN / 'setup.mcfunction').write_text('\n'.join(s) + '\n')
    for i, (name, as_tag, k, body) in enumerate(TESTS):
        (FN / 't' / f't{i}.mcfunction').write_text('\n'.join(body) + '\n')


def main():
    write_pack()
    os.chdir(SRV)
    log = SRV / 'zbench.log'
    fifo = SRV / 'in.fifo'
    if fifo.exists():
        fifo.unlink()
    os.mkfifo(fifo)
    log.write_text('')
    hold = subprocess.Popen(['bash', '-c', f'exec sleep 100000 > {fifo}'])
    srv = subprocess.Popen(f'exec {JAVA} -Xmx3G -jar {JAR} --nogui < {fifo} > {log} 2>&1', shell=True)

    def send(cmd):
        with open(fifo, 'w') as f:
            f.write(cmd + '\n')

    def wait_for(pat, t=240):
        t0 = time.time()
        while time.time() - t0 < t:
            txt = log.read_text(errors='replace')
            m = re.findall(pat, txt)
            if m:
                return m
            if srv.poll() is not None:
                raise SystemExit('server died: ' + txt[-800:])
            time.sleep(1)
        raise SystemExit('timeout waiting for ' + pat)
    try:
        wait_for(r'Done \([0-9.]+s\)')
        txt = log.read_text(errors='replace')
        if 'Failed to load function' in txt:
            print(re.findall(r'Failed to load function.*\n.*', txt)[:5])
        time.sleep(3)
        send('function zb:setup')
        time.sleep(3)
        send('execute if entity @e[tag=zb]')
        rows = []
        for i, (name, as_tag, k, body) in enumerate(TESTS):
            send(f'data modify storage zb:run {{}} merge value {{name:"t{i}",as:"{as_tag}"}}')
            time.sleep(SECS)
            n0 = len(re.findall(r'Average time per tick', log.read_text(errors='replace')))
            send('tick query')
            t0 = time.time()
            while time.time() - t0 < 60:
                txt = log.read_text(errors='replace')
                if len(re.findall(r'Percentiles: P50', txt)) > n0:
                    break
                time.sleep(0.5)
            avg = float(re.findall(r'Average time per tick: ([0-9.]+)\s*ms', txt)[-1])
            p50 = float(re.findall(r'P50: ([0-9.]+)\s*ms', txt)[-1])
            rows.append((name, k, avg, p50))
            print(f'{name:58s} K={k:6d}  avg {avg:8.2f} ms  p50 {p50:8.2f} ms', flush=True)
        send('data remove storage zb:run name')
        base = rows[0][3]
        print('\n| command | copies a tick | ms a tick (median) | µs each |\n|---|---|---|---|')
        for name, k, avg, p50 in rows[1:]:
            print(f'| {name} | {k} | {p50:.2f} | {max(0.0, p50 - base) / k * 1000:.2f} |')
        print(f'(empty tick: {base:.2f} ms median, {rows[0][2]:.2f} avg; entities: see the log line of `execute if entity @e[tag=zb]`)')
        m = re.findall(r'Test passed, count: (\d+)', log.read_text(errors='replace'))
        print('entities', m)
    finally:
        try:
            send('stop')
        except Exception:
            pass
        try:
            srv.wait(60)
        except Exception:
            srv.terminate()
            try:
                srv.wait(30)
            except Exception:
                srv.kill()
        hold.kill()


if __name__ == '__main__':
    main()
