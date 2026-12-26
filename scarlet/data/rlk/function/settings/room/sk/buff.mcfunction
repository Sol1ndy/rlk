# 버프가 도는 모습 (settings/room/sk/hand): 다 되면 쉰다
execute if score #od sk matches 1.. run return 0
scoreboard players set #wkS tmp 3
scoreboard players set #wkT tmp 0
