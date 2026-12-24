# D4 pattern tick 43
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:50,w:18,tell:1,dmg:31}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/d4
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.1343f,1.0568f,0.831f],left_rotation:[-0.0175f,0f,0f,0.9998f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_41,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_41,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_42,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_42,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_42,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.361f,1.2269f,0.4878f],left_rotation:[-0.4205f,-0.1454f,-0.7466f,0.4945f],scale:[0.5132f,0.5f,3.0306f],right_rotation:[0f,-0.0291f,0f,0.9996f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.4022f,1.2074f,0.4531f],left_rotation:[-0.0985f,0.369f,0.5159f,0.7668f],scale:[0.5267f,0.5f,3.1765f],right_rotation:[0f,0.0065f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.3812f,1.1855f,0.4381f],left_rotation:[-0.0589f,0.3135f,0.5371f,0.7809f],scale:[0.5165f,0.5f,3.1582f],right_rotation:[0f,-0.0182f,0f,0.9998f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.3051f,1.1602f,0.4461f],left_rotation:[-0.026f,0.2521f,0.5542f,0.7929f],scale:[0.4865f,0.5f,2.9865f],right_rotation:[0f,-0.0373f,0f,0.9993f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.194f,1.1326f,0.4758f],left_rotation:[0.001f,0.1841f,0.5617f,0.8066f],scale:[0.4462f,0.5f,2.7138f],right_rotation:[0f,-0.0506f,0f,0.9987f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0758f,1.1056f,0.5244f],left_rotation:[0.0262f,0.1094f,0.5614f,0.8199f],scale:[0.405f,0.5f,2.4005f],right_rotation:[0f,-0.0561f,0f,0.9984f]}}
