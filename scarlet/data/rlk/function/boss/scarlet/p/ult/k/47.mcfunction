# ULT pattern tick 47
scoreboard players set #gau hr 0
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4643f,0.7126f,0.1151f],left_rotation:[-0.6814f,0.5964f,0.189f,-0.3799f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_42]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_43] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_44] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_45] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2321f,0.7998f,0.3035f],left_rotation:[0.0104f,-0.793f,0.1329f,0.5945f],scale:[0.3701f,0.34f,1.8607f],right_rotation:[0f,0.0023f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2504f,0.7666f,0.3009f],left_rotation:[0.0075f,-0.844f,0.1445f,0.5164f],scale:[0.3675f,0.34f,1.8474f],right_rotation:[0f,0.005f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2868f,0.761f,0.2785f],left_rotation:[0.0049f,-0.8875f,0.1554f,0.4338f],scale:[0.3631f,0.34f,1.8252f],right_rotation:[0f,0.0076f,0f,1f]}}
