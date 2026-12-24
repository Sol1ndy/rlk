# Q pattern tick 50
execute if score #q_hit hr matches 1 run function rlk:boss/scarlet/rig/state/normal
execute if score #q_hit hr matches 1 run function rlk:boss/scarlet/rig/m/forearm_r/grip
execute if score #q_hit hr matches 1 run scoreboard players set @s hrRigT 28
execute if score #q_hit hr matches 1 run function rlk:boss/scarlet/rig/look/form/ghost
execute if score #q_hit hr matches 1 at @s rotated as @s rotated ~ 0 positioned ~ ~0.9 ~ run function rlk:boss/scarlet/fx/p/grains
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b50] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0063f,1.7585f,0.3077f],left_rotation:[-0.6326f,-0.0135f,0.0119f,-0.7742f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_43,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_43,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
