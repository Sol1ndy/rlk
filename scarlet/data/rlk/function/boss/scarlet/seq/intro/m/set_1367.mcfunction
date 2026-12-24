# The set at tick 1367 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.4067f,0.4067f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_211,limit=1] run tp @s 882.274 202.124 19.693 15.47 4.22
