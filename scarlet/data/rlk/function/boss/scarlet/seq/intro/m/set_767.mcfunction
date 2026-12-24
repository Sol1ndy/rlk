# The set at tick 767 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_118,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,text_opacity:-2b,transformation:{scale:[0.7f,0.7f,1f]}}
