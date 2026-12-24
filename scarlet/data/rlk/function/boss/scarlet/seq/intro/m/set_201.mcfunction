# The set at tick 201 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,0.26037f,0.96551f],scale:[0.181f,0.1986f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run tp @s 884.537 201.919 4.576 -112.66 -2.19
