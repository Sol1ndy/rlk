# The set at tick 1256 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/bright
execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {brightness:{sky:9,block:0}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_188,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.99863f,-0.05234f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_188,limit=1] run tp @s 880.593 201.881 20.366 -11.25 42.19
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_190,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.9703f,-0.24192f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_190,limit=1] run tp @s 882.129 201.354 19.574 -11.25 42.19
