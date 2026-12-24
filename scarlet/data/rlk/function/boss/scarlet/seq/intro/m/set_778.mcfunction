# The set at tick 778 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_117,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{scale:[0.88f,0.88f,1f]}}
