# The set at tick 785 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_117,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,text_opacity:26b,transformation:{scale:[0.2f,0.2f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_118,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,text_opacity:26b,transformation:{scale:[0.1f,0.1f,1f]}}
