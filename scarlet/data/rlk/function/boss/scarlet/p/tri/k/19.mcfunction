# TRI pattern tick 19
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.076f,1.301f,0.8756f],left_rotation:[-0.1424f,-0.0956f,0.1054f,0.9795f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_12]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_13]
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_tri","rlk_hr_trr","rlk_hr_tro","rlk_hr_trl","rlk_hr_trlf","rlk_hr_tr_tri_21","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.2413f,1.0601f,0.0983f],left_rotation:[-0.1155f,-0.223f,-0.3797f,0.8903f],scale:[0f,0.5f,2.3548f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_0","minecraft:custom_model_data":{colors:[16762098]}}}}
scoreboard players set #sw_o hr 1
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_trir0r12] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p2"}}
