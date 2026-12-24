# The set at tick 484 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_94,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.05973f,0.99821f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_95,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.04422f,0.99902f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_96,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.1029f,0.99469f]}}
