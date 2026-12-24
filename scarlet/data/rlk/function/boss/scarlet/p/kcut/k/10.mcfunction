# KCUT pattern tick 10
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3304f,0.8484f,-0.1093f],left_rotation:[-0.7046f,0.4792f,-0.06f,0.5199f],scale:[0.44f,0.44f,0.6313f],right_rotation:[0f,0f,0f,1f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/pink
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
