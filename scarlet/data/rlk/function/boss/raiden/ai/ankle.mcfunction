# 발목 베기: 처음은 한 번, 그 뒤로는 두 번
scoreboard players add #an rdm 1
execute if score #an rdm matches 1 run return run scoreboard players set #nx rdm 6
scoreboard players set #nx rdm 62
