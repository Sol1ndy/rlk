# A9 pattern tick 29
kill @e[type=minecraft:marker,tag=rlk_hr_a9s]
function rlk:boss/scarlet/core/cam_clear
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7451f,0.7512f,0.0139f],left_rotation:[-0.6061f,-0.6061f,-0.3642f,-0.3642f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_28] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_29,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2288f,0.7309f,0.2305f],left_rotation:[0.0792f,0.7124f,0.0368f,0.6963f],scale:[0.4158f,0.34f,2.0339f],right_rotation:[0f,-0.0088f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_29,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.308f,0.745f,0.2235f],left_rotation:[0.0765f,0.7754f,0.0398f,0.6255f],scale:[0.4077f,0.34f,1.9948f],right_rotation:[0f,-0.0133f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_29,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4112f,0.7607f,0.1937f],left_rotation:[0.0735f,0.8314f,0.0424f,0.5492f],scale:[0.3967f,0.34f,1.9418f],right_rotation:[0f,-0.0175f,0f,0.9998f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.891 ^0.751 ^-0.064 run function rlk:boss/scarlet/core/sw/rib
