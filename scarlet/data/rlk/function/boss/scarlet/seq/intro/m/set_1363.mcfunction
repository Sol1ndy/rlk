# The set at tick 1363 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.01745f,0.99985f],scale:[0.27f,0.27f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run tp @s 882.219 202.412 19.892 15 4.69
