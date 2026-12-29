# 패턴을 놓는다(제 끝이든 끊김이든): 날의 번개가 꺼진다
scoreboard players set #pat rdm 0
scoreboard players set #pt rdm 0
scoreboard players set #left rdm 0
scoreboard players set #wt rdm 0
execute if score #ph rdm matches ..1 run function rlk:boss/raiden/rig/volt/off
execute if score #ph rdm matches 3..5 run function rlk:boss/raiden/p2/volts_off
execute if score #ph rdm matches 6..9 run function rlk:boss/raiden/p3/volts_off
