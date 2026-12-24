# 달 카드를 제자리로: 비석 사이의 하늘, 지름 18블록. 실행자 없음. mboss/cam/release(장면이 끝나 카메라를 놓을 때)가 부르고, 이미 제자리면 아무것도
# 바뀌지 않는다.
execute positioned 889.0 218.0 -34.0 if entity @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..0.01] run return 0
tp @e[type=minecraft:text_display,tag=rlk_fc_moon] 889.0 218.0 -34.0 0 0
tp @e[type=minecraft:text_display,tag=rlk_fc_halo] 889.0 218.0 -34.2 0 0
execute as @e[type=minecraft:text_display,tag=rlk_fc_moon] run data merge entity @s {start_interpolation:0,interpolation_duration:0,teleport_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_fc_halo] run data merge entity @s {start_interpolation:0,interpolation_duration:0,teleport_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f]}}
