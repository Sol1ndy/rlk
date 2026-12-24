# A10 pattern tick 15
execute at @s rotated as @s rotated ~ 0 positioned ^0.536 ^1.549 ^0.339 run function rlk:boss/scarlet/fx/p/a10_star {n:1}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3321f,1.8768f,0.0607f],left_rotation:[-0.8133f,0.1368f,-0.2126f,0.5241f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a10r0r2]
