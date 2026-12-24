# The set at tick 1264 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1264]
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_192,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.23345f,0.97237f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_192,limit=1] run tp @s 879.928 201.384 20.163 -18.28 5.62
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_193,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.23345f,0.97237f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_193,limit=1] run tp @s 880.949 201.503 19.838 -18.28 5.62
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_194,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.23345f,0.97237f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_194,limit=1] run tp @s 881.991 201.463 19.490 -18.28 5.62
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_195,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.23345f,0.97237f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_195,limit=1] run tp @s 882.752 201.324 19.224 -18.28 5.62
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_196,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.23345f,0.97237f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_196,limit=1] run tp @s 880.487 201.622 20.003 -18.28 5.62
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_197,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.23345f,0.97237f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_197,limit=1] run tp @s 882.425 201.582 19.359 -18.28 5.62
