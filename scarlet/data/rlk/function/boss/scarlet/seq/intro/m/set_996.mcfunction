# The set at tick 996 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_140,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02618f,0.99966f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_141,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01261f,0.99992f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_142,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.01403f,0.9999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_143,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02613f,0.99966f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_144,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.01115f,0.99994f]}}
