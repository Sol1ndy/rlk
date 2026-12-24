# The set at tick 1253 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_187,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,text_opacity:-106b,transformation:{left_rotation:[0f,0f,0.10453f,0.99452f],scale:[112.5f,75f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.17365f,0.98481f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run tp @s 883.684 202.388 20.397 -7.73 55.55
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.51504f,0.85717f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run tp @s 883.679 201.960 19.769 -7.73 55.55
