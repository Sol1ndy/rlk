# 추가타를 낸다 (@s = 플레이어; settings/room/sk/run): 진짜 추가타의 길 그대로(player/sk/in/chain). 지금 나갈 수 없으면 다음 틱에 다시
scoreboard players set #rq sk 0
function rlk:player/sk/in/chain
execute unless score #st sk matches 1 run return 0
scoreboard players set #wkF tmp 0
scoreboard players set #wkC tmp 4
