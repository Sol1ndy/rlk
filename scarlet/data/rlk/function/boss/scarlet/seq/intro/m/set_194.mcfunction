# The set at tick 194 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_71,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.04485f,0.99899f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_72,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.05234f,0.99863f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_73,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.07723f,0.99701f]}}
