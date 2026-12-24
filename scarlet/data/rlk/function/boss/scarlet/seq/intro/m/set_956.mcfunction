# The set at tick 956 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_137,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,-0.00864f,0.99996f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_138,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.01207f,0.99993f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_139,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,-0.00555f,0.99998f]}}
