# 아직 나갈 수 없는 요청: 남은 틱을 줄인다 (player/sk/in/try)
execute if score @s pmAirN matches 3.. if score #id sk matches 0 run return 0
scoreboard players remove #rqT sk 1
execute if score #rqT sk matches ..0 run scoreboard players set #rq sk 0
