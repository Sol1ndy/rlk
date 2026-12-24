# The set at tick 100 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_64,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02468f,0.9997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_65,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.03447f,0.99941f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_66,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01585f,0.99987f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_67,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.01585f,0.99987f]}}
