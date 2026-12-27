# 처음 다섯의 차례. 시작할 때(ai3/start) 하나 나아간다
scoreboard players set #fs rdm 1
execute if score #sq rdm matches 0 run function rlk:boss/raiden/ai3/pass
execute if score #sq rdm matches 1 run scoreboard players set #nx rdm 33
execute if score #sq rdm matches 2 run scoreboard players set #nx rdm 34
execute if score #sq rdm matches 3 run scoreboard players set #nx rdm 35
execute if score #sq rdm matches 4 run function rlk:boss/raiden/ai3/hide
