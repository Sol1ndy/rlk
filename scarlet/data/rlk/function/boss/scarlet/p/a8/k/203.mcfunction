# A8 pattern tick 203.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b203] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0532f,1.9374f,-0.3419f],left_rotation:[0f,-0.6892f,0.7246f,0f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.053 ^1.773 ^-0.334 run function rlk:boss/scarlet/core/sw/rib
