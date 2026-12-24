# The set at tick 1331 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_198,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.02999f,0.99955f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_198,limit=1] run tp @s 881.998 202.409 19.722 12.66 18.28
