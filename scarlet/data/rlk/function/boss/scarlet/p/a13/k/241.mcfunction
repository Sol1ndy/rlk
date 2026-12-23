# A13 pattern tick 241.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b225] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0612f,1.4113f,0.5721f],left_rotation:[-0.4305f,0f,0f,-0.9026f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_238] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0523f,1.4585f,0.5361f],left_rotation:[0.2223f,-0.2228f,0.6719f,0.6704f],scale:[0.3f,0.34f,1.661f],right_rotation:[0f,-0.0021f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0509f,1.4656f,0.5281f],left_rotation:[0.2778f,0.2772f,-0.6497f,0.6511f],scale:[0.301f,0.34f,1.6663f],right_rotation:[0f,0.0015f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.061 ^1.283 ^0.676 run function rlk:boss/scarlet/core/sw/rib
