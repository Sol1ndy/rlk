# NB pattern tick 8
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:15}
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/moon_silk {c:1}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5338f,1.5347f,0.2504f],left_rotation:[-0.4818f,-0.5077f,-0.0811f,0.7096f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
