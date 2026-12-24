# Q pattern tick 75
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b50] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4228f,2.2533f,0.0567f],left_rotation:[-0.4952f,0.5131f,0.3824f,0.5877f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_69]
