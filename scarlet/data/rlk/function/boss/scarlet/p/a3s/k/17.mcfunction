# A3S pattern tick 17
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.867f,1.0302f,0.5131f],left_rotation:[-0.485f,-0.2743f,-0.5908f,-0.5835f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_11]
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_12] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_12] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_13] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_13,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_13,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_14] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_15] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_15] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_16] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_17,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0312f,1.2702f,0.165f],left_rotation:[0.223f,0.4299f,0.0843f,0.8708f],scale:[1.0733f,0.34f,2.4972f],right_rotation:[0f,0.0048f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a3s","rlk_hr_trr","rlk_hr_tro","rlk_hr_trl","rlk_hr_trlf","rlk_hr_tr_a3s_19","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.2468f,1.2217f,0.1879f],left_rotation:[0.2296f,0.6422f,0.2097f,0.7006f],scale:[0f,0.34f,2.3374f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_0","minecraft:custom_model_data":{colors:[16771496]}}}}
scoreboard players set #sw_o hr 1
