# 기다리던 패턴(#nx)이 있으면 시작하고, 없으면 내려앉는다(@s = 몸). 시계에서는 소용돌이들이 열리거나 다음 바퀴다. 바닥에 닿았으면 기다리던 것은 버린다
execute if score #due rdm matches 0 if score #nx rdm matches 1.. run return run function rlk:boss/raiden/ai3/start
execute if score #ph rdm matches 7 run return run function rlk:boss/raiden/clock/land
scoreboard players set #stg rdm 14
scoreboard players set #ok rdm 67
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig3/play/p3_arrive
function rlk:boss/raiden/rig3/volt/v_b/low
