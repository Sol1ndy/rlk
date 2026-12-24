# The set at tick 219 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,0.82551f,0.56439f],scale:[0.1093f,0.229f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run tp @s 884.834 201.587 4.847 -123 1.03
