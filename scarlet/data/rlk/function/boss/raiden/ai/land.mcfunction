# 기다리던 패턴(#nx)이 있으면 시작하고, 없으면 내려앉는다(@s = 몸)
execute if score #nx rdm matches 1.. run return run function rlk:boss/raiden/ai/start
scoreboard players set #stg rdm 14
scoreboard players set #ok rdm 5
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig/play/arrive
function rlk:boss/raiden/rig/volt/low
