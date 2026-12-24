# A10 pattern tick 16
execute at @s rotated as @s rotated ~ 0 positioned ^0.502 ^1.56 ^0.296 run function rlk:boss/scarlet/fx/p/a10_star {n:2}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3082f,1.8865f,0.0244f],left_rotation:[-0.8162f,0.137f,-0.2161f,0.518f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
