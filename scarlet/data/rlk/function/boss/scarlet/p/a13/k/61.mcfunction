# A13 pattern tick 61.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b15] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8555f,1.4309f,-0.2276f],left_rotation:[-0.463f,0.7282f,0.1645f,0.4778f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_47]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_48]
execute at @s rotated as @s rotated ~ 0 positioned ^0.945 ^1.543 ^-0.308 run function rlk:boss/scarlet/core/sw/rib
