# The set at tick 1255 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.40674f,0.91355f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run tp @s 883.902 202.233 20.102 -9.84 47.11
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.70711f,0.70711f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run tp @s 883.828 201.709 19.542 -9.84 47.11
