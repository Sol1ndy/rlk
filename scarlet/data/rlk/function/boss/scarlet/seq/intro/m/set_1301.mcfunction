# The set at tick 1301 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_198,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_198,limit=1] run tp @s 882.011 202.349 19.693 11.25 19.69
