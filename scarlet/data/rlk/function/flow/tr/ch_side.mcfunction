# 겹쳐 선 추격 허스크를 떼어 놓음 (@s = 멈춰 선 추격 허스크, at @s; 타격 중이 아닐 때): 다른 추격 허스크가 1.2칸 안이면 몸을 보며 옆으로 조금씩 비켜 선다.
# 번호 flSd(0 ~ 4: 공터에서 소환한 차례)마다 쪽 · 빠르기가 달라 같은 자리에서도 갈라진다(0 은 그대로). 옮겨 갈 쪽의 몸 옆(0.45칸, 앞뒤 0.3칸,
# 발 위 0.1 · 1.6)이 비어 있을 때만: 벽 · 바위에 끼지 않게. 발 위 0.1 을 보는 것은 흙길(15/16 칸) 위에서 발밑의 흙길 칸을 벽으로 보지 않게
execute if score @s flSd matches ..0 run return 0
tag @s add rlk_fl_me
execute store success score #flOv fl if entity @e[tag=rlk_fl_ch,tag=!rlk_fl_me,distance=..1.2,limit=1]
tag @s remove rlk_fl_me
execute if score #flOv fl matches 0 run return 0
execute if score @s flSd matches 1 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 if block ^0.45 ^0.1 ^0.3 #rlk:dash_pass if block ^0.45 ^0.1 ^-0.3 #rlk:dash_pass if block ^0.45 ^1.6 ^0.3 #rlk:dash_pass if block ^0.45 ^1.6 ^-0.3 #rlk:dash_pass run return run tp @s ^0.05 ^ ^
execute if score @s flSd matches 2 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 if block ^-0.45 ^0.1 ^0.3 #rlk:dash_pass if block ^-0.45 ^0.1 ^-0.3 #rlk:dash_pass if block ^-0.45 ^1.6 ^0.3 #rlk:dash_pass if block ^-0.45 ^1.6 ^-0.3 #rlk:dash_pass run return run tp @s ^-0.05 ^ ^
execute if score @s flSd matches 3 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 if block ^0.45 ^0.1 ^0.3 #rlk:dash_pass if block ^0.45 ^0.1 ^-0.3 #rlk:dash_pass if block ^0.45 ^1.6 ^0.3 #rlk:dash_pass if block ^0.45 ^1.6 ^-0.3 #rlk:dash_pass run return run tp @s ^0.1 ^ ^
execute if score @s flSd matches 4.. facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 if block ^-0.45 ^0.1 ^0.3 #rlk:dash_pass if block ^-0.45 ^0.1 ^-0.3 #rlk:dash_pass if block ^-0.45 ^1.6 ^0.3 #rlk:dash_pass if block ^-0.45 ^1.6 ^-0.3 #rlk:dash_pass run return run tp @s ^-0.1 ^ ^
