# 기다리던 패턴(#nx)이 있으면 시작하고, 없으면 내려앉는다(@s = 몸). 사라지는 박자로 들어가는 길이면 그 첫 동작이다. 바닥에 닿았으면 기다리던 것은 버린다
execute if score #due rdm matches 0 if score #nx rdm matches 1.. run return run function rlk:boss/raiden/ai3/start
execute if score #ph rdm matches 7 run return run function rlk:boss/raiden/fade/in
scoreboard players set #stg rdm 14
scoreboard players set #ok rdm 63
scoreboard players set #ot rdm 0
scoreboard players set #mv rdm -1
function rlk:boss/raiden/rig3/play/p3_arrive
function rlk:boss/raiden/rig3/volt/v_b/low
