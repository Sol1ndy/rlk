# The set at tick 1254 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_188,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.98163f,0.19081f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_188,limit=1] run tp @s 880.905 202.132 20.430 -8.44 52.03
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_190,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,1f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_190,limit=1] run tp @s 882.296 201.706 19.671 -8.44 52.03
