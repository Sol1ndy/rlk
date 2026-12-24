# The set at tick 123 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,-0.0881f,0.99611f],scale:[0.0953f,0.1148f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run tp @s 885.704 203.137 2.227 21.09 12.66
