# TRI pattern tick 62
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6359f,0.8443f,0.3463f],left_rotation:[-0.3557f,-0.6485f,-0.0308f,-0.6724f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_58]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_59]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_60]
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
