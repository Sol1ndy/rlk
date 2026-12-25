# The set at tick 1725 (@s = the body).
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/bright
execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {brightness:{sky:9,block:0}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.61566f,0.78801f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run tp @s 884.124 201.794 19.740 -10.29 20.67
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_193,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.85717f,0.51504f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_193,limit=1] run tp @s 884.040 201.059 19.474 -10.29 20.67
