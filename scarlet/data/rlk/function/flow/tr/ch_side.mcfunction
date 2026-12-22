# 겹쳐 선 추격 허스크를 떼어 놓음 (@s = 멈춰 선 추격 허스크, at @s; 타격 중이 아닐 때): 다른 추격 허스크가 1.2칸 안이면 몸을 보며 옆으로 조금씩 비켜 선다.
# 번호 flSd(0 ~ 4: 공터에서 소환한 차례)마다 쪽 · 빠르기가 달라 같은 자리에서도 갈라진다(0 은 그대로). 옆 칸이 비어 있을 때만
execute if score @s flSd matches ..0 run return 0
tag @s add rlk_fl_me
execute store success score #flOv fl if entity @e[tag=rlk_fl_ch,tag=!rlk_fl_me,distance=..1.2,limit=1]
tag @s remove rlk_fl_me
execute if score #flOv fl matches 0 run return 0
execute if score @s flSd matches 1 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^0.05 ^ ^ if block ~ ~ ~ #rlk:dash_pass if block ~ ~1 ~ #rlk:dash_pass run return run tp @s ~ ~ ~
execute if score @s flSd matches 2 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^-0.05 ^ ^ if block ~ ~ ~ #rlk:dash_pass if block ~ ~1 ~ #rlk:dash_pass run return run tp @s ~ ~ ~
execute if score @s flSd matches 3 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^0.1 ^ ^ if block ~ ~ ~ #rlk:dash_pass if block ~ ~1 ~ #rlk:dash_pass run return run tp @s ~ ~ ~
execute if score @s flSd matches 4.. facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^-0.1 ^ ^ if block ~ ~ ~ #rlk:dash_pass if block ~ ~1 ~ #rlk:dash_pass run return run tp @s ~ ~ ~
