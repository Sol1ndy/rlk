# The set at tick 404 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g404]
function rlk:view/moon/set {x:888.891d,y:218.001d,z:-31.949d,s:1.3333}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s404] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_87,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_88,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.0041f,0.99999f]}}
