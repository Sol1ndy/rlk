# 고른 패턴(#nx)을 시작한다(@s = 몸, #pt 0): 같은 틱의 rig/tick 이 클립의 0틱을 보인다
execute if score #nx rdm matches 104 run function rlk:boss/raiden/ai/wheel
execute if score #nx rdm matches 106 run function rlk:boss/raiden/ai/ankle
execute if score #fs rdm matches 1 run scoreboard players add #sq rdm 1
scoreboard players set #fs rdm 0
scoreboard players operation #pat rdm = #nx rdm
scoreboard players operation #last rdm = #nx rdm
scoreboard players set #nx rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #mv rdm -1
scoreboard players set #opn rdm 0
scoreboard players set #pt rdm 0
scoreboard players set #n rdm 0
scoreboard players set #pf rdm 0
scoreboard players set #nt rdm 0
scoreboard players set #bh rdm 0
scoreboard players set #bp rdm 0
scoreboard players set #gd rdm 0
scoreboard players set #left rdm 0
scoreboard players set #res rdm -1
function rlk:boss/raiden/core/ev0
execute if score #pat rdm matches 1 run return run function rlk:boss/raiden/core/start/step
execute if score #pat rdm matches 2 run return run function rlk:boss/raiden/core/start/back
execute if score #pat rdm matches 3 run return run function rlk:boss/raiden/core/start/long
execute if score #pat rdm matches 4 run return run function rlk:boss/raiden/core/start/wheel_a
execute if score #pat rdm matches 5 run return run function rlk:boss/raiden/core/start/fall
execute if score #pat rdm matches 6 run return run function rlk:boss/raiden/core/start/ankle1
execute if score #pat rdm matches 7 run return run function rlk:boss/raiden/core/start/drag
execute if score #pat rdm matches 8 run return run function rlk:boss/raiden/core/start/block
execute if score #pat rdm matches 42 run return run function rlk:boss/raiden/core/start/wheel_b
execute if score #pat rdm matches 43 run return run function rlk:boss/raiden/core/start/wheel_c
execute if score #pat rdm matches 62 run return run function rlk:boss/raiden/core/start/ankle2
scoreboard players set #pat rdm 0
