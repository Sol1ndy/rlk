# The set at tick 250 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g250]
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s250] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_77,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
