# TRI pattern tick 40
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6872f,1.088f,0.1354f],left_rotation:[-0.0705f,-0.8059f,-0.0512f,-0.5855f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_35] remove rlk_hr_trr
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_35]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_36]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_38]
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
