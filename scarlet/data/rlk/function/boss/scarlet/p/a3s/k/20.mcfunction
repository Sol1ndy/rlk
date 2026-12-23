# A3S pattern tick 20
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.9666f,1.3834f,-0.2968f],left_rotation:[-0.8129f,-0.2239f,-0.5227f,0.1257f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_12]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_13,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_13,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_15] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_17]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_18] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_19] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_20,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.472f,1.1651f,0.0238f],left_rotation:[0.1561f,0.803f,0.3055f,0.4873f],scale:[0.8318f,0.34f,2.1587f],right_rotation:[0f,-0.0204f,0f,0.9998f]}}
