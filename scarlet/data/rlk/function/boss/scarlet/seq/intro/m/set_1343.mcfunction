# The set at tick 1343 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_198,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.10353f,0.99463f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_198,limit=1] run tp @s 881.908 202.836 19.996 14.06 9.84
