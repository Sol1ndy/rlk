# 소용돌이로 던진 칼: 오른쪽부터와 왼쪽부터 가운데 하나
execute store result score #t rdm run random value 1..2
execute if score #t rdm matches 1 run scoreboard players set #nx rdm 48
execute if score #t rdm matches 2 run scoreboard players set #nx rdm 49
