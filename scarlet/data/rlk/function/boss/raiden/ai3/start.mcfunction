# 고른 패턴(#nx)을 시작한다(@s = 몸, #pt 0): 같은 틱의 rig3/tick 이 클립의 0틱을 보인다
execute if score #fs rdm matches 1 run scoreboard players add #sq rdm 1
scoreboard players set #fs rdm 0
scoreboard players operation #pat rdm = #nx rdm
scoreboard players operation #last rdm = #nx rdm
scoreboard players set #nx rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #opn rdm 0
scoreboard players set #pt rdm 0
scoreboard players set #n rdm 0
scoreboard players set #pf rdm 0
scoreboard players set #nt rdm 0
scoreboard players set #left rdm 0
scoreboard players set #mv rdm -1
scoreboard players set #res rdm -1
function rlk:boss/raiden/p3/volts_off
function rlk:boss/raiden/core/ev0
execute if score #pat rdm matches 31 run return run function rlk:boss/raiden/core/start/p3_pass
execute if score #pat rdm matches 32 run return run function rlk:boss/raiden/core/start/p3_pass7
execute if score #pat rdm matches 33 run return run function rlk:boss/raiden/core/start/p3_empty
execute if score #pat rdm matches 34 run return run function rlk:boss/raiden/core/start/p3_throw
execute if score #pat rdm matches 35 run return run function rlk:boss/raiden/core/start/p3_rift
execute if score #pat rdm matches 36 run return run function rlk:boss/raiden/core/start/p3_hide_a
execute if score #pat rdm matches 41 run return run function rlk:boss/raiden/core/start/p3_hide_b
execute if score #pat rdm matches 42 run return run function rlk:boss/raiden/core/start/p3_hide_c
execute if score #pat rdm matches 43 run return run function rlk:boss/raiden/core/start/p3_hide2_a
execute if score #pat rdm matches 46 run return run function rlk:boss/raiden/core/start/p3_hide2_b
execute if score #pat rdm matches 47 run return run function rlk:boss/raiden/core/start/p3_hide2_c
execute if score #pat rdm matches 37 run return run function rlk:boss/raiden/core/start/p3_catch
execute if score #pat rdm matches 38 run return run function rlk:boss/raiden/core/start/p3_caught
execute if score #pat rdm matches 48 run return run function rlk:boss/raiden/core/start/p3_gate_a
execute if score #pat rdm matches 49 run return run function rlk:boss/raiden/core/start/p3_gate_b
execute if score #pat rdm matches 56 run return run function rlk:boss/raiden/core/start/p3_round
execute if score #pat rdm matches 44 run return run function rlk:boss/raiden/core/start/p3_seal
execute if score #pat rdm matches 45 run return run function rlk:boss/raiden/core/start/p3_star
execute if score #pat rdm matches 51 run return run function rlk:boss/raiden/core/start/p3_lap1
execute if score #pat rdm matches 52 run return run function rlk:boss/raiden/core/start/p3_lap2
execute if score #pat rdm matches 53 run return run function rlk:boss/raiden/core/start/p3_lap3
scoreboard players set #pat rdm 0
