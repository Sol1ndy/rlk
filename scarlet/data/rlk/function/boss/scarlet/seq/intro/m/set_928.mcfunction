# The set at tick 928 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_137,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,-0.00864f,0.99996f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_138,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.00191f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_139,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.01089f,0.99994f]}}
