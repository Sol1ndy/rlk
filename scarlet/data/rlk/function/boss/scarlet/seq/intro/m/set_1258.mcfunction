# The set at tick 1258 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_188,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.9563f,-0.29237f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_188,limit=1] run tp @s 880.289 201.557 20.398 -14.06 30.94
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_190,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.88295f,-0.46947f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_190,limit=1] run tp @s 881.976 200.932 19.589 -14.06 30.94
