# The set at tick 472 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_94,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.06279f,0.99803f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_95,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.03813f,0.99927f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_96,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.0961f,0.99537f]}}
