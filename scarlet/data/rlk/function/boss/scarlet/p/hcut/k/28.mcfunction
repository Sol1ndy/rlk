# HCUT pattern tick 28
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4051f,0.7172f,0.2324f],left_rotation:[-0.6533f,0.6485f,0.2706f,-0.282f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_26] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_28,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2081f,0.6969f,0.4147f],left_rotation:[0.0994f,-0.8627f,-0.0318f,0.4949f],scale:[0.3181f,0.34f,1.8409f],right_rotation:[0f,0.0031f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_28,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2335f,0.7253f,0.401f],left_rotation:[0.0986f,-0.8995f,-0.0321f,0.4245f],scale:[0.3157f,0.34f,1.8268f],right_rotation:[0f,0.005f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutr0r24] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutw0w] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_wave_y1"}}
