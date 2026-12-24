# The set at tick 1259 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_187,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,text_opacity:26b,transformation:{left_rotation:[0f,0f,0.12187f,0.99255f],scale:[127.5f,85f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.70711f,0.70711f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run tp @s 884.186 201.889 19.627 -14.06 30.94
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.91355f,0.40674f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run tp @s 884.025 201.210 19.247 -14.06 30.94
