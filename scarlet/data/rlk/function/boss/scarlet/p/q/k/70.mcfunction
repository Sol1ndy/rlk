# Q pattern tick 70
execute if score #q_hit hr matches 1 run function rlk:boss/scarlet/rig/look/form/ghost
execute if score #q_hit hr matches 1 at @s rotated as @s rotated ~ 0 positioned ~ ~0.9 ~ run function rlk:boss/scarlet/fx/p/grains
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b50] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.521f,2.112f,0.1078f],left_rotation:[-0.4893f,0.4918f,0.2958f,0.6567f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_57]
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_58]
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_64]
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_66] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_68] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute if score #q_hit hr matches 1 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_69] remove rlk_hr_trr
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_70,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.337f,1.4936f,0.1532f],left_rotation:[-0.0612f,0.6567f,0.6221f,0.422f],scale:[0.3098f,0.5f,2.1014f],right_rotation:[0f,-0.0187f,0f,0.9998f]}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_70,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1377f,1.134f,0.0822f],left_rotation:[-0.0766f,0.6796f,0.6329f,0.363f],scale:[0.3251f,0.5f,2.6028f],right_rotation:[0f,-0.0194f,0f,0.9998f]}}
