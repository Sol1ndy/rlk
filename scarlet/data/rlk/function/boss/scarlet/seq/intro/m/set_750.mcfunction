# The set at tick 750 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g750]
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s750] run data merge entity @s {view_range:3f}
