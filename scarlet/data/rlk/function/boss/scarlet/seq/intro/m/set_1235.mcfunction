# The set at tick 1235 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_185,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,text_opacity:-6b}
