# BLUE pattern tick 21
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 2
scoreboard players set #hzNoParry mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 201 ~ run function rlk:mboss/hz/line with storage rlk:hr core.dash
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/blue
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.05 ~ run function rlk:boss/scarlet/fx/p/blue_streak {n:1}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.1201f,1.002f,1.2339f],left_rotation:[0f,0f,-0.7071f,0.7071f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_19] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_b3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_b1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_21,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3254f,1.0505f,0.5195f],left_rotation:[0.0007f,-0.0128f,0.126f,0.9919f],scale:[0.5379f,0.5f,2.1435f],right_rotation:[0f,0.1041f,0f,0.9946f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.12 ^1.002 ^1.399 run function rlk:boss/scarlet/core/sw/rib
