# Q pattern tick 32
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_19]
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5831f,1.5399f,0.2609f],left_rotation:[-0.49f,-0.5038f,-0.0719f,0.7077f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_26]
