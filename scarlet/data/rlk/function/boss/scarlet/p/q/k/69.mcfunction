# Q pattern tick 69
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6017f,1.8667f,0.2538f],left_rotation:[-0.4581f,0.4538f,0.1723f,0.7446f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_56]
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_63]
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_65] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_67] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tipq_1"}}
execute if score #q_hit hr matches 1 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_68] remove rlk_hr_trr
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_69,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0684f,1.014f,0.0924f],left_rotation:[0.0542f,0.619f,0.6534f,0.4325f],scale:[1.0051f,0.5f,2.4808f],right_rotation:[0f,-0.0579f,0f,0.9983f]}}
