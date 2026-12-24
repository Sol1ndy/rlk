# Q pattern tick 34
execute unless score #q_hit hr matches 1 run scoreboard players set #done hr 1
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6063f,1.5441f,0.2574f],left_rotation:[-0.4937f,-0.5021f,-0.0679f,0.7068f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_28]
