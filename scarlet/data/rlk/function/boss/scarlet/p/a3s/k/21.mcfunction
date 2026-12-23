# A3S pattern tick 21
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.9159f,1.4294f,-0.4324f],left_rotation:[-0.8624f,-0.0652f,-0.3799f,0.3282f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_13]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_14]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_15]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_18]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_21,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.6682f,1.211f,-0.1663f],left_rotation:[0.1765f,0.8382f,0.3917f,0.336f],scale:[0.5816f,0.34f,1.9762f],right_rotation:[0f,-0.0157f,0f,0.9999f]}}
