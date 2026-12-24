# The set at tick 1371 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.22f,0.22f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run tp @s 882.282 202.070 19.658 15.47 2.81
