# Q pattern tick 29
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5429f,1.535f,0.2686f],left_rotation:[-0.4828f,-0.5073f,-0.0799f,0.7094f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_23]
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
