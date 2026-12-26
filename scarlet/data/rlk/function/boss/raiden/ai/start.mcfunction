# 고른 패턴(#nx)을 시작한다(@s = 몸, #pt 0): 같은 틱의 rig/tick 이 클립의 0틱을 보인다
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
function rlk:boss/raiden/rig/volt/off
function rlk:boss/raiden/core/ev0
execute if score #pat rdm matches 1 run return run function rlk:boss/raiden/core/start/tri
execute if score #pat rdm matches 2 run return run function rlk:boss/raiden/core/start/duo
execute if score #pat rdm matches 3 run return run function rlk:boss/raiden/core/start/stab
execute if score #pat rdm matches 4 run return run function rlk:boss/raiden/core/start/flash
execute if score #pat rdm matches 5 run return run function rlk:boss/raiden/core/start/pass
execute if score #pat rdm matches 6 run return run function rlk:boss/raiden/core/start/drop
execute if score #pat rdm matches 7 run return run function rlk:boss/raiden/core/start/cast
execute if score #pat rdm matches 8 run return run function rlk:boss/raiden/core/start/wave
execute if score #pat rdm matches 9 run return run function rlk:boss/raiden/core/start/ankle1
execute if score #pat rdm matches 62 run return run function rlk:boss/raiden/core/start/ankle2
execute if score #pat rdm matches 10 run return run function rlk:boss/raiden/core/start/turn
scoreboard players set #pat rdm 0
