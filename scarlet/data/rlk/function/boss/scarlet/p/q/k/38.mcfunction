# Q pattern tick 38
execute if score #q_hit hr matches 1 run function rlk:boss/scarlet/rig/look/form/ghost
execute if score #q_hit hr matches 1 at @s rotated as @s rotated ~ 0 positioned ~ ~0.95 ~ run function rlk:boss/scarlet/fx/p/silk_ring
execute if score #q_hit hr matches 1 at @s run function rlk:boss/scarlet/fx/snd/g_tell
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6439f,1.562f,0.2544f],left_rotation:[-0.4996f,-0.5001f,-0.062f,0.7046f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
