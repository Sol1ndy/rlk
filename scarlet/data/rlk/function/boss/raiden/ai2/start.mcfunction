# 고른 패턴(#nx)을 시작한다(@s = 몸, #pt 0): 같은 틱의 rig2/tick 이 클립의 0틱을 보인다
execute if score #fs rdm matches 1 run scoreboard players add #fo rdm 1
execute if score #fs rdm matches 2 run scoreboard players remove #fo rdm 1
scoreboard players set #fs rdm 0
scoreboard players operation #pat rdm = #nx rdm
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
function rlk:boss/raiden/core/ev0
execute if score #pat rdm matches 11 run return run function rlk:boss/raiden/core/start/drum1
execute if score #pat rdm matches 12 run return run function rlk:boss/raiden/core/start/drum2
execute if score #pat rdm matches 13 run return run function rlk:boss/raiden/core/start/drum3
execute if score #pat rdm matches 14 run return run function rlk:boss/raiden/core/start/drum4
execute if score #pat rdm matches 15 run return run function rlk:boss/raiden/core/start/drum5
execute if score #pat rdm matches 16 run return run function rlk:boss/raiden/core/start/cuts
execute if score #pat rdm matches 17 run return run function rlk:boss/raiden/core/start/blinks
execute if score #pat rdm matches 18 run return run function rlk:boss/raiden/core/start/spears
execute if score #pat rdm matches 20 run return run function rlk:boss/raiden/core/start/clap
execute if score #pat rdm matches 21 run return run function rlk:boss/raiden/core/start/rings
scoreboard players set #pat rdm 0
