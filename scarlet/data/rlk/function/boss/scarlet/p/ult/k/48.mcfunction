# ULT pattern tick 48
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4266f,0.7095f,0.105f],left_rotation:[-0.7003f,0.6297f,0.0977f,-0.3216f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_42]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_43,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_43,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_44,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_44,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_45,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_45,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_48,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.3453f,0.7316f,0.2301f],left_rotation:[-0.0234f,-0.9141f,0.1737f,0.3658f],scale:[0.2166f,0.5f,1.8249f],right_rotation:[0f,-0.0255f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_48,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.3358f,0.7338f,0.2431f],left_rotation:[-0.0283f,-0.9329f,0.1802f,0.3105f],scale:[0.2117f,0.5f,1.7794f],right_rotation:[0f,-0.0109f,0f,0.9999f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
