#!/usr/bin/env python3
"""mkbench.py — writes the unit-cost bench pack into $RLK_DEV/mcprof/world/datapacks/bench and the bot script s_bench.txt next
to this file. Each bench function is K copies of one command; bench:tick runs function i while '#b bench' = i. Remove the
bench folder (and /reload) before measuring the game itself."""
import os, json
S = os.environ['RLK_DEV']; B = S + '/mcprof/world/datapacks/bench'; HERE = os.path.dirname(os.path.abspath(__file__))
os.makedirs(B + '/data/bench/function', exist_ok=True); os.makedirs(B + '/data/minecraft/tags/function', exist_ok=True)
src = json.load(open(S + '/mcprof/world/datapacks/roguelike/pack.mcmeta'))
json.dump({'pack': {**{k: v for k, v in src['pack'].items() if k != 'description'}, 'description': 'bench'}}, open(B + '/pack.mcmeta', 'w'))
json.dump({'values': ['bench:tick']}, open(B + '/data/minecraft/tags/function/tick.json', 'w'))
K = 1000
T = [  # (name, executor prefix, command, copies)
 ('cheap_set', '', 'scoreboard players set #x tmp 1', K),
 ('if_score', '', 'execute if score #x tmp matches 1 run scoreboard players set #y tmp 1', K),
 ('player_nbt_read', 'execute as @a run ', 'execute store result score #x tmp run data get entity @s Health 100', 100),
 ('player_if_data', 'execute as @a run ', 'execute if data entity @s {OnGround:1b}', 100),
 ('avatar_nbt_read', 'execute as @e[tag=rlk_av,limit=1] run ', 'execute store result score #x tmp run data get entity @s Health 100', K),
 ('mob_nbt_read', 'execute as @e[tag=rlk_mob,limit=1] run ', 'execute store result score #x tmp run data get entity @s Health 100', K),
 ('marker_nbt_read', 'execute as @e[type=marker,limit=1] run ', 'execute store result score #x tmp run data get entity @s Pos[0] 100', K),
 ('interaction_if_data', 'execute as @e[type=interaction,limit=1] run ', 'execute if data entity @s interaction', K),
 ('idisp_store_scale', 'execute as @e[type=item_display,limit=1] run ', 'execute store result entity @s transformation.scale[0] float 0.01 run scoreboard players get #w tmp', K),
 ('tdisp_text_set', 'execute as @e[type=text_display,limit=1] run ', 'data modify entity @s text set value {text:"40/40",color:"white"}', K),
 ('idisp_merge_same', 'execute as @e[type=item_display,limit=1] run ', 'data merge entity @s {start_interpolation:0}', K),
 ('sel_tag_unbounded', '', 'execute if entity @e[tag=bench_none]', K),
 ('sel_tag_type', '', 'execute if entity @e[type=marker,tag=bench_none]', K),
 ('sel_tag_limit1_hit', '', 'execute if entity @e[tag=rlk_av,limit=1]', K),
 ('sel_tag_dist', 'execute as @a at @s run ', 'execute if entity @e[tag=bench_none,distance=..8]', K),
 ('sel_a_tag', '', 'execute if entity @a[tag=player]', K),
 ('as_at_s', 'execute as @a run ', 'execute at @s run scoreboard players set #x tmp 1', K),
 ('if_items_offhand', 'execute as @a run ', 'execute if items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}]', K),
 ('if_items_container', 'execute as @a run ', 'execute if items entity @s container.* *[minecraft:custom_data~{rlk_ui:{}}]', K),
 ('reset_star', '', 'scoreboard players reset * snd', 100),
 ('tp_display', 'execute as @e[type=item_display,limit=1] at @s run ', 'tp @s ~ ~ ~', K),
 ('call_empty', '', 'function bench:empty', K),
 ('call_macro_const', '', 'function bench:m {a:1}', K),
 ('predicate_input', 'execute as @a run ', 'execute if predicate rlk:in_f', K),
 ('attr_get', 'execute as @a run ', 'execute store result score #x tmp run attribute @s minecraft:max_health get 100', K),
 ('if_entity_s_tag', 'execute as @a run ', 'execute if entity @s[tag=player]', K),
 ('on_passengers', 'execute as @e[tag=rlk_av,limit=1] run ', 'execute on passengers run scoreboard players set #x tmp 1', K),
]
open(B + '/data/bench/function/empty.mcfunction', 'w').write('scoreboard players set #x tmp 1\n')
open(B + '/data/bench/function/m.mcfunction', 'w').write('$scoreboard players set #x tmp $(a)\n')
tick = []
for i, (n, pre, c, k) in enumerate(T, 1):
    open(B + f'/data/bench/function/b_{n}.mcfunction', 'w').write((c + '\n') * k)
    tick.append(f'execute if score #b bench matches {i} run {pre}function bench:b_{n}')
open(B + '/data/bench/function/tick.mcfunction', 'w').write('\n'.join(tick) + '\n')
json.dump([(n, k) for n, _, _, k in T], open(HERE + '/bench_names.json', 'w'))
L = ['wait 200', 'con scoreboard objectives add bench dummy', 'con scoreboard players set #b bench 0', 'wait 130', 'con say BENCH 0 base', 'con tick query', 'wait 3']
for i, (n, _, _, k) in enumerate(T, 1):
    L += [f'con scoreboard players set #b bench {i}', 'wait 130', f'con say BENCH {i} {n}', 'con tick query', 'wait 3']
L += ['con scoreboard players set #b bench 0', 'quit']
open(HERE + '/s_bench.txt', 'w').write('\n'.join(L) + '\n')
print(len(T), 'bench functions')
