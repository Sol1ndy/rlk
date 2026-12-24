# A13 pattern tick 241.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b225] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0612f,1.4113f,0.5721f],left_rotation:[-0.4305f,0f,0f,-0.9026f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_238,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_238,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_v2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0523f,1.4585f,0.5362f],left_rotation:[0.2101f,0.2097f,-0.6746f,0.6758f],scale:[0.3492f,0.5f,2.0091f],right_rotation:[0f,0.0904f,0f,0.9959f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0509f,1.4656f,0.5281f],left_rotation:[0.2706f,0.27f,-0.6527f,0.6541f],scale:[0.313f,0.5f,1.7553f],right_rotation:[0f,0.0527f,0f,0.9986f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.061 ^1.283 ^0.676 run function rlk:boss/scarlet/core/sw/rib
