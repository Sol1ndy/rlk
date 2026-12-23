# A2 pattern tick 14
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a2b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.9476f,0.7995f,0.2376f],left_rotation:[-0.6154f,-0.4305f,-0.3482f,-0.561f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a2_9]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a2_10] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a2_11] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a2_12] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a2_13] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a2_14,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2335f,1.0992f,0.3254f],left_rotation:[0.1832f,0.6514f,-0.1048f,0.7288f],scale:[0.3625f,0.34f,2.307f],right_rotation:[0f,-0.0085f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a2_14,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3233f,1.0774f,0.3271f],left_rotation:[0.1786f,0.7061f,-0.1088f,0.6765f],scale:[0.3551f,0.34f,2.259f],right_rotation:[0f,-0.0123f,0f,0.9999f]}}
