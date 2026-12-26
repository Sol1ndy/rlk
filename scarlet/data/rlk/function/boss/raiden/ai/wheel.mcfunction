# 물레: 처음은 쉬는 박이 있는 네 번, 둘째는 다섯 번, 그 뒤로는 셋 가운데 하나
scoreboard players add #wh rdm 1
execute if score #wh rdm matches 1 run return run scoreboard players set #nx rdm 4
execute if score #wh rdm matches 2 run return run scoreboard players set #nx rdm 42
execute store result score #t rdm run random value 0..2
execute if score #t rdm matches 0 run scoreboard players set #nx rdm 4
execute if score #t rdm matches 1 run scoreboard players set #nx rdm 42
execute if score #t rdm matches 2 run scoreboard players set #nx rdm 43
