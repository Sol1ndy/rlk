# The set at tick 1247 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_187,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:5,text_opacity:-16b,transformation:{left_rotation:[0f,0f,0.05234f,0.99863f],scale:[82.5f,55f,1f]}}
