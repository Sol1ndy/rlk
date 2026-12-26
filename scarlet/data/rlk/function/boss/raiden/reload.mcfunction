# /reload 뒤(@s = 몸): 리그를 다시 세우고 하던 것을 처음부터
function rlk:boss/raiden/init
function rlk:boss/raiden/rig/init
function rlk:boss/raiden/rig/spawn
scoreboard players set #mbNpOwn mb 1
scoreboard players set #lock rdm 0
scoreboard players set #btOn tmp 1
execute if score #pat rdm matches 1.. run function rlk:boss/raiden/core/pat/cut
function rlk:boss/raiden/fx/clear
execute if score #ph rdm matches 2 run return run function rlk:boss/raiden/core/yield/show
execute if score #ph rdm matches 11 run return run function rlk:boss/raiden/rig/play/down
execute if score @s grgT matches 1.. run return 0
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
scoreboard players set #opn rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #rec rdm 24
scoreboard players set #stg rdm 0
scoreboard players set #mv rdm -1
