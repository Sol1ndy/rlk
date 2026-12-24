# The set at tick 1365 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.01745f,0.99985f],scale:[0.37f,0.37f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run tp @s 882.261 202.237 19.769 15.47 4.22
