# A13 pattern tick 106.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b99] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4813f,0.7753f,-0.0327f],left_rotation:[-0.5579f,-0.6605f,0.3815f,0.3269f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_92]
execute at @s rotated as @s rotated ~ 0 positioned ^-0.623 ^0.752 ^-0.114 run function rlk:boss/scarlet/core/sw/rib
