# The set at tick 1224 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_167,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0.98481f,0.17365f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_167,limit=1] run tp @s 881.666 202.595 12.993 5.62 5.62
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_168,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0.70711f,0.70711f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_168,limit=1] run tp @s 882.489 203.112 13.126 5.62 5.62
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_169,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0.99619f,-0.08716f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_169,limit=1] run tp @s 883.502 202.957 13.210 5.62 5.62
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_170,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0.5f,0.86603f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_170,limit=1] run tp @s 884.427 202.440 13.250 5.62 5.62
