# 발목 쓸기: 싸움에서 처음은 한 번, 그 뒤로는 둘 가운데 하나
execute if score #an rdm matches 0 run return run scoreboard players set #nx rdm 9
execute store result score #t rdm run random value 0..1
scoreboard players set #nx rdm 9
execute if score #t rdm matches 1 run scoreboard players set #nx rdm 62
