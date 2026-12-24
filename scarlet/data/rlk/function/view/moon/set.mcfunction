# 전장의 달 카드(rlk_fc_moon)와 달무리(rlk_fc_halo)를 장면에 맞춰 옮기고 키운다. {x, y, z, s}: 달의 한가운데 자리와 배율(1 = 지름 18블록).
# 실행자 없음. 컷이 바뀌는 틱에만 부른다(보간 없이 한 번에 바뀐다). 카드는 늘 경기장 한가운데를 본다. 장면이 끝나 카메라를 놓으면
# mboss/cam/release 가 view/moon/home 을 불러 제자리로 돌린다.
$execute positioned $(x) $(y) $(z) facing 880.0 $(y) 8.0 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
$execute positioned $(x) $(y) $(z) facing 880.0 $(y) 8.0 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
$execute as @e[type=minecraft:text_display,tag=rlk_fc_moon] run data merge entity @s {start_interpolation:0,interpolation_duration:0,teleport_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[$(s)f,$(s)f,$(s)f]}}
$execute as @e[type=minecraft:text_display,tag=rlk_fc_halo] run data merge entity @s {start_interpolation:0,interpolation_duration:0,teleport_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[$(s)f,$(s)f,$(s)f]}}
