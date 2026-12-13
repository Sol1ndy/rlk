#!/usr/bin/env python3
"""zbench.py <server dir> <java> <server.jar> [seconds per test]: what one command of each dear kind costs on a real 26.3 server
(round Z lane ZE). No player is needed: a tiny datapack `zb` runs K copies of one command every tick among 400 entities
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


K = 2000
test('empty', 'zb_k', 1, ['scoreboard players add #x zb 1'])
test('scoreboard add', 'zb_k', 20000, ['scoreboard players add #x zb 1'])
test('execute if score .. run scoreboard', 'zb_k', 20000, ['execute if score #x zb matches 1.. run scoreboard players add #y zb 1'])
test('execute if score (fails)', 'zb_k', 20000, ['execute if score #x zb matches ..-5 run scoreboard players add #y zb 1'])
test('scoreboard operation on @s', 'zb_h', 20000, ['scoreboard players operation @s zb += #one zb'])
test('execute if entity @s[tag=] (fails)', 'zb_h', 20000, ['execute if entity @s[tag=zb_none] run scoreboard players add #y zb 1'])
test('function call (1 command inside)', 'zb_k', 10000, ['function zb:one'])
test('@e[tag=none,limit=1] over 400 entities', 'zb_k', 400, ['execute if entity @e[tag=zb_none,limit=1]'])
test('@e[type=marker,tag=none,limit=1]', 'zb_k', 400, ['execute if entity @e[type=minecraft:marker,tag=zb_none,limit=1]'])
test('@e[tag=none,distance=..6] (few entities near)', 'zb_far', 400, ['execute if entity @e[tag=zb_none,distance=..6]'])
test('@e[tag=none,distance=..24] (all 400 near)', 'zb_k', 400, ['execute if entity @e[tag=zb_none,distance=..24]'])
test('@e[tag=hit,limit=1] first entity matches', 'zb_k', 2000, ['execute if entity @e[tag=zb,limit=1]'])
test('rlk:tick line 51 selector (13 type tests, 3 tags)', 'zb_k', 200, [
    'execute as @e[type=!minecraft:player,type=!minecraft:item_display,type=!minecraft:block_display,type=!minecraft:text_display,'
    'type=!minecraft:interaction,type=!minecraft:marker,type=!minecraft:item,type=!minecraft:experience_orb,type=!minecraft:arrow,'
    'type=!minecraft:area_effect_cloud,type=!minecraft:item_frame,type=!minecraft:glow_item_frame,type=!minecraft:painting,'
    'tag=!rlk_mapv,tag=!zb,tag=!rlk_pet] run scoreboard players add #y zb 1'])
test('@a[tag=player] (no player online)', 'zb_k', 20000, ['execute if entity @a[tag=player,limit=1]'])
test('data get entity husk Health', 'zb_h', 1000, ['data get entity @s Health 100'])
test('data get entity mannequin Pos[0]', 'zb_m', 1000, ['data get entity @s Pos[0] 100'])
test('if data entity interaction attack', 'zb_i', 2000, ['execute if data entity @s attack run scoreboard players add #y zb 1'])
test('data get entity marker data.fn', 'zb_k', 2000, ['data get entity @s data.a'])
test('data get entity text_display', 'zb_t', 2000, ['data get entity @s background'])
test('data modify text_display text (same value)', 'zb_t', 1000, ['data modify entity @s text set value {text:"100/100",color:"white"}'])
test('data modify text_display text (changes)', 'zb_t', 1000, ['data modify entity @s text set value {text:"100/100",color:"white"}',
                                                             'data modify entity @s text set value {text:"99/100",color:"white"}'])
test('store result entity block_display scale', 'zb_b', 1000, ['execute store result entity @s transformation.scale[0] float 0.01 run scoreboard players get #w zb'])
test('data merge husk InvulnerableTime', 'zb_h', 500, ['data merge entity @s {InvulnerableTime:0s,HurtTime:0s}', 'data merge entity @s {InvulnerableTime:1s,HurtTime:0s}'])
test('data modify husk Health set 1024f (same)', 'zb_h', 1000, ['data modify entity @s Health set value 20f'])
test('tp item_display (moves)', 'zb_d', 5000, ['tp @s 8.0 -59.0 8.0', 'tp @s 8.5 -59.0 8.0'])
test('tp item_display ~ ~ ~ ~ ~ (same place)', 'zb_d', 5000, ['tp @s ~ ~ ~ ~ ~'])
test('macro call, same arguments', 'zb_k', 5000, ['function zb:m {a:1}'])
test('macro call, new arguments each time (2 commands)', 'zb_k', 1000, ['execute store result storage zb:cur a int 1 run scoreboard players add #c zb 1', 'function zb:m with storage zb:cur'])
test('store + function with storage, same value (2 commands)', 'zb_k', 2000, ['execute store result storage zb:cur a int 1 run scoreboard players get #one zb', 'function zb:m with storage zb:cur'])
test('on passengers if entity @s[tag=]', 'zb_h', 5000, ['execute on passengers if entity @s[tag=zb_p] run scoreboard players add #y zb 1'])
test('attribute base set (same value)', 'zb_h', 5000, ['attribute @s minecraft:follow_range base set 128'])
test('effect give infinite (already there)', 'zb_h', 5000, ['effect give @s minecraft:night_vision infinite 0 true'])
test('unless data entity active_effects[..] (husk)', 'zb_h', 1000, ['execute unless data entity @s active_effects[{id:"minecraft:night_vision",duration:-1}] run scoreboard players add #y zb 1'])
test('summon marker + kill', 'zb_k', 500, ['summon minecraft:marker 8 -59 8 {Tags:["zb_tmp"]}', 'kill @e[type=minecraft:marker,tag=zb_tmp,distance=..40]'])
test('summon text_display + kill', 'zb_k', 300, ['summon minecraft:text_display 8 -59 8 {Tags:["zb_tmp"],text:{text:"12"}}', 'kill @e[type=minecraft:text_display,tag=zb_tmp,distance=..40]'])
test('fill 20x10x20 (4000 blocks, changes every time)', 'zb_k', 2, ['fill 32 -50 32 51 -41 51 minecraft:smooth_sandstone', 'fill 32 -50 32 51 -41 51 minecraft:air'])
test('fill 18x1x18 light[level=15] then air', 'zb_k', 2, ['fill 33 -42 33 50 -42 50 minecraft:light[level=15]', 'fill 33 -42 33 50 -42 50 minecraft:air'])
test('particle (nobody online)', 'zb_k', 2000, ['particle minecraft:crit 8 -58 8 0.25 0.35 0.25 0.12 12'])
test('playsound (nobody online)', 'zb_k', 2000, ['playsound minecraft:entity.arrow.hit_player master @a 8 -58 8 1 1'])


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
