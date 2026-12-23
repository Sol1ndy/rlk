# D4 pattern tick 21
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.2292f,0.9551f,0.4014f],left_rotation:[0.0843f,-0.2367f,0.9162f,0.3123f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_13]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_15] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_21,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2269f,1.1341f,0.0686f],left_rotation:[0.2484f,0.0772f,0.0227f,0.9653f],scale:[0.6899f,0.34f,1.9379f],right_rotation:[0f,0.0094f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_d4","rlk_hr_trr","rlk_hr_tro","rlk_hr_trl","rlk_hr_trlf","rlk_hr_tr_d4_23","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.2325f,1.2065f,0.0237f],left_rotation:[0.2609f,-0.1419f,0.0064f,0.9549f],scale:[0f,0.34f,2.1087f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_0","minecraft:custom_model_data":{colors:[16771496]}}}}
scoreboard players set #sw_o hr 1
