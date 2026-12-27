# /reload 뒤(@s = 몸): 리그를 다시 세우고 하던 것을 처음부터
function rlk:boss/raiden/init
function rlk:boss/raiden/rig/init
execute if score #ph rdm matches 3..5 run return run function rlk:boss/raiden/p2/reload
execute if score #ph rdm matches 6..9 run return run function rlk:boss/raiden/p3/reload
# 갑주를 입었거나 다섯 손인 채 쓰러지는 중이면 부품은 그대로 이어 간다
execute if score #ph rdm matches 11 if score @s rdRigC matches 40..57 run return run function rlk:boss/raiden/rig2/init
execute if score #ph rdm matches 11 if score @s rdRigC matches 58.. run return run function rlk:boss/raiden/rig3/init
function rlk:boss/raiden/rig/spawn
scoreboard players set #mbNpOwn mb 1
scoreboard players set #lock rdm 0
function rlk:boss/raiden/core/pat/cut
execute if score #ph rdm matches 11 run return run function rlk:boss/raiden/rig/play/down
execute if score @s grgT matches 1.. run return 0
execute if score #kd rdm matches 1.. run function rlk:boss/raiden/core/kd/end
scoreboard players set #opn rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #rec rdm 8
scoreboard players set #stg rdm 0
scoreboard players set #mv rdm -1
