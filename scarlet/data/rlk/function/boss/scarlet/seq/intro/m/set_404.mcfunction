# The set at tick 404 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g404]
function rlk:view/moon/set {x:888.891d,y:218.001d,z:-31.949d,s:1.3333}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_92,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_93,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.0041f,0.99999f]}}
