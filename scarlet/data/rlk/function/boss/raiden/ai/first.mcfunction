# 처음 아홉의 차례. 시작할 때(ai/start) 하나 나아간다
scoreboard players set #fs rdm 1
execute if score #sq rdm matches 0 run scoreboard players set #nx rdm 1
execute if score #sq rdm matches 1 run scoreboard players set #nx rdm 7
execute if score #sq rdm matches 2 run scoreboard players set #nx rdm 2
execute if score #sq rdm matches 3 run scoreboard players set #nx rdm 5
execute if score #sq rdm matches 4 run function rlk:boss/raiden/ai/ankle
execute if score #sq rdm matches 5 run scoreboard players set #nx rdm 3
execute if score #sq rdm matches 6 run scoreboard players set #nx rdm 6
execute if score #sq rdm matches 7 run scoreboard players set #nx rdm 4
execute if score #sq rdm matches 8 run scoreboard players set #nx rdm 8
