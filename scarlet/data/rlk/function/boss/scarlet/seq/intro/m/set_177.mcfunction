# The set at tick 177 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,0.12591f,0.99204f],scale:[0.239f,0.2399f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run tp @s 884.600 202.192 4.004 -73.12 -1.41
