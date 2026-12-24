# TRI pattern tick 32
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3898f,1.2629f,0.2043f],left_rotation:[-0.5665f,-0.5081f,-0.0021f,0.6488f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/deep
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/deep
