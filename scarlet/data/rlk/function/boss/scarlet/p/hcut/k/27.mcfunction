# HCUT pattern tick 27
kill @e[type=minecraft:marker,tag=rlk_hr_a9s]
function rlk:boss/scarlet/core/cam_clear
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4214f,0.655f,0.3055f],left_rotation:[-0.6093f,0.5896f,0.3589f,-0.3903f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_26] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.081f,0.6021f,0.423f],left_rotation:[0.0672f,-0.6359f,-0.0169f,0.7686f],scale:[0.5229f,0.34f,1.8679f],right_rotation:[0f,0.0034f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1252f,0.6335f,0.4272f],left_rotation:[0.0666f,-0.7304f,-0.0143f,0.6796f],scale:[0.5169f,0.34f,1.8463f],right_rotation:[0f,0.0092f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2021f,0.6645f,0.4134f],left_rotation:[0.0654f,-0.8125f,-0.0113f,0.5792f],scale:[0.506f,0.34f,1.808f],right_rotation:[0f,0.0147f,0f,0.9999f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.569 ^0.646 ^0.233 run function rlk:boss/scarlet/core/sw/rib
