# The set at tick 1267 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_182,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.0349f,0.99939f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_183,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.0349f,0.99939f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_184,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.0349f,0.99939f]}}
