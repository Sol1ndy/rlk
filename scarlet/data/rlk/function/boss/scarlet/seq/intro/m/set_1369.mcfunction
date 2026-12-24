# The set at tick 1369 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.38f,0.38f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run tp @s 882.281 202.072 19.659 15.47 3.75
