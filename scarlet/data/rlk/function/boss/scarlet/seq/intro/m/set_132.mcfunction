# The set at tick 132 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,-0.24434f,0.96969f],scale:[0.0559f,0.1366f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run tp @s 885.538 202.980 2.355 14.53 12.66
