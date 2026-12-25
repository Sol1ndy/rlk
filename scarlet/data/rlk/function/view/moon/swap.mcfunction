# 떠 있는 달과 view/moon/ready 로 세워 둔 달이 자리를 바꾼다. 실행자 없음, 컷의 틱에 부른다. 보이는 거리(view_range)는 클라이언트가 그림마다 읽으므로 카메라가
# 바뀌는 바로 그 그림에서 바뀐다. 꼬리표도 바꾼다: rlk_fc_moon · rlk_fc_halo 는 늘 떠 있는 쪽이다(view/moon/set · home 은 그쪽만 옮긴다).
execute unless entity @e[type=minecraft:text_display,tag=rlk_fc_moon2] run return fail
execute as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run data modify entity @s view_range set value 3f
execute as @e[type=minecraft:text_display,tag=rlk_fc_moon] run data modify entity @s view_range set value 0f
tag @e[type=minecraft:text_display,tag=rlk_fc_moon] add rlk_fc_sw
tag @e[type=minecraft:text_display,tag=rlk_fc_moon2] add rlk_fc_moon
tag @e[type=minecraft:text_display,tag=rlk_fc_moon2] remove rlk_fc_moon2
tag @e[type=minecraft:text_display,tag=rlk_fc_moon,tag=rlk_fc_sw] add rlk_fc_moon2
tag @e[type=minecraft:text_display,tag=rlk_fc_moon2] remove rlk_fc_moon
tag @e[type=minecraft:text_display,tag=rlk_fc_moon2] remove rlk_fc_sw
execute as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run data modify entity @s view_range set value 3f
execute as @e[type=minecraft:text_display,tag=rlk_fc_halo] run data modify entity @s view_range set value 0f
tag @e[type=minecraft:text_display,tag=rlk_fc_halo] add rlk_fc_sw
tag @e[type=minecraft:text_display,tag=rlk_fc_halo2] add rlk_fc_halo
tag @e[type=minecraft:text_display,tag=rlk_fc_halo2] remove rlk_fc_halo2
tag @e[type=minecraft:text_display,tag=rlk_fc_halo,tag=rlk_fc_sw] add rlk_fc_halo2
tag @e[type=minecraft:text_display,tag=rlk_fc_halo2] remove rlk_fc_halo
tag @e[type=minecraft:text_display,tag=rlk_fc_halo2] remove rlk_fc_sw
