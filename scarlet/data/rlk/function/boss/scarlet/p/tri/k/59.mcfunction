# TRI pattern tick 59
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:50,a:80,tell:1,dmg:42}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/tri
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.2491f,1.024f,0.8032f],left_rotation:[-0.0038f,-0.0078f,0.4384f,0.8988f],scale:[0.44f,0.44f,3.1817f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_58,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_58,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_59,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2108f,1.0952f,0.563f],left_rotation:[-0.101f,-0.4274f,-0.3153f,0.8412f],scale:[0.5451f,0.5f,3.0316f],right_rotation:[0f,-0.0553f,0f,0.9985f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_59,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2442f,1.0704f,0.5258f],left_rotation:[-0.0838f,-0.358f,-0.3076f,0.8776f],scale:[0.6023f,0.5f,3.3178f],right_rotation:[0f,-0.0321f,0f,0.9995f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_59,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2626f,1.0539f,0.4949f],left_rotation:[-0.0664f,-0.2873f,-0.2979f,0.9079f],scale:[0.6306f,0.5f,3.4571f],right_rotation:[0f,-0.0041f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_59,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2681f,1.0434f,0.4758f],left_rotation:[-0.0472f,-0.2101f,-0.2866f,0.9335f],scale:[0.6362f,0.5f,3.4877f],right_rotation:[0f,0.0011f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_59,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2646f,1.0358f,0.4725f],left_rotation:[-0.0274f,-0.1299f,-0.2734f,0.9527f],scale:[0.6364f,0.5f,3.4886f],right_rotation:[0f,-0.0003f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_59,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2569f,1.0281f,0.4871f],left_rotation:[-0.0078f,-0.0486f,-0.2583f,0.9648f],scale:[0.6349f,0.5f,3.4802f],right_rotation:[0f,-0.0018f,0f,1f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
