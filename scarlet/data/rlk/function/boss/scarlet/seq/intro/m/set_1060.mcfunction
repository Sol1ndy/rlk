# The set at tick 1060 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1060]
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1060] run data merge entity @s {view_range:3f}
