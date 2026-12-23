# MX pattern tick 20
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_mxb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6629f,0.8513f,0.2817f],left_rotation:[-0.4014f,-0.7427f,0.1195f,0.5225f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_12]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_13] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v6"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_15] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_15] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_16] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_17] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_17] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_18] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_18] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_19] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_20,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0132f,0.6984f,0.6337f],left_rotation:[0.2867f,-0.7584f,-0.2624f,0.5232f],scale:[1.0737f,0.34f,2.2753f],right_rotation:[0f,0.0166f,0f,0.9999f]}}
