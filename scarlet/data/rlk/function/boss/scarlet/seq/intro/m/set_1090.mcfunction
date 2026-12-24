# The set at tick 1090 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_151,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,-0.00436f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_152,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,-0.00055f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_153,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00423f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_154,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00161f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_155,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,-0.00382f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_156,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,-0.00256f,1f]}}
