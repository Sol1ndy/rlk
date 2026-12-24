# A9 pattern tick 18
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3974f,0.6813f,-0.0578f],left_rotation:[-0.6259f,-0.6458f,0.329f,0.2881f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/pink
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
