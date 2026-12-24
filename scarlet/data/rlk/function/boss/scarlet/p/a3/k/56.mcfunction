# A3 pattern tick 56
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:50,w:18,tell:1,dmg:31}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a3
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0951f,1.0466f,0.84f],left_rotation:[-0.0175f,0f,0f,0.9998f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_55,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_55,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3833f,1.0929f,0.4251f],left_rotation:[-0.1651f,-0.3819f,-0.6649f,0.6203f],scale:[0.4379f,0.5f,2.6521f],right_rotation:[0f,-0.0551f,0f,0.9985f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5267f,1.0771f,0.3956f],left_rotation:[-0.1074f,-0.3437f,-0.6534f,0.6658f],scale:[0.4745f,0.5f,2.9615f],right_rotation:[0f,-0.0426f,0f,0.9991f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.6295f,1.0731f,0.3775f],left_rotation:[-0.304f,0.0546f,0.6973f,0.6469f],scale:[0.4993f,0.5f,3.1776f],right_rotation:[0f,0.0213f,0f,0.9998f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.6559f,1.0738f,0.3749f],left_rotation:[-0.259f,0.0106f,0.7205f,0.6432f],scale:[0.5016f,0.5f,3.2262f],right_rotation:[0f,-0.0072f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5941f,1.0729f,0.391f],left_rotation:[-0.2053f,-0.024f,0.7422f,0.6375f],scale:[0.4792f,0.5f,3.0872f],right_rotation:[0f,-0.0322f,0f,0.9995f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.48f,1.0686f,0.4278f],left_rotation:[-0.1429f,-0.0519f,0.7681f,0.622f],scale:[0.4418f,0.5f,2.8132f],right_rotation:[0f,-0.049f,0f,0.9988f]}}
