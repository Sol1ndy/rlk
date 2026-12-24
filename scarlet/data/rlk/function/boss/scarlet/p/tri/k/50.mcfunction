# TRI pattern tick 50
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3907f,1.099f,0.4483f],left_rotation:[0.1491f,-0.7937f,-0.0014f,0.5898f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_45] remove rlk_hr_trr
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_45]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_46]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_47]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_48]
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_tri","rlk_hr_trr","rlk_hr_tro","rlk_hr_trl","rlk_hr_trlf","rlk_hr_tr_tri_52","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.223f,1.1707f,0.4575f],left_rotation:[-0.5898f,-0.5795f,0.2282f,0.5142f],scale:[0f,0.5f,1.7662f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_0","minecraft:custom_model_data":{colors:[16762098]}}}}
scoreboard players set #sw_o hr 1
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
