# 다음 화면의 달을 미리 세운다: 보이지 않게 기다리는 둘째 달(rlk_fc_moon2)과 달무리(rlk_fc_halo2)를 옮기고 키운다. {x, y, z, s}: view/moon/set 과 같다.
# 실행자 없음. 컷이 바뀌기 두 틱 전에 부르고 컷의 틱에 view/moon/swap 앞에서 한 번 더 부른다: 클라이언트는 새 크기를 제 다음 틱에야 그리므로
# 컷의 틱에 처음 키우면 새 화면의 첫 순간에, 한 틱 먼저 키우면 앞 화면의 끝에 다른 크기의 달이 번쩍인다.
$execute positioned $(x) $(y) $(z) facing 880.0 $(y) 8.0 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
$execute positioned $(x) $(y) $(z) facing 880.0 $(y) 8.0 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
$execute as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run data merge entity @s {start_interpolation:0,interpolation_duration:0,teleport_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[$(s)f,$(s)f,$(s)f]}}
$execute as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run data merge entity @s {start_interpolation:0,interpolation_duration:0,teleport_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[$(s)f,$(s)f,$(s)f]}}
