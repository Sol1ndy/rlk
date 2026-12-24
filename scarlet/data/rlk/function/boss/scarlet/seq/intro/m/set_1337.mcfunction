# The set at tick 1337 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_198,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.06932f,0.99759f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_198,limit=1] run tp @s 881.949 202.634 19.873 13.12 13.59
