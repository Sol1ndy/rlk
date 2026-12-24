# The set at tick 170 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g170]
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_71,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.03167f,0.9995f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_72,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.04188f,0.99912f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_73,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.08393f,0.99647f]}}
