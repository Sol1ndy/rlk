# The set at tick 76 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g76]
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s76] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_61,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02468f,0.9997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_62,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.00546f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_63,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.0311f,0.99952f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_64,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.0311f,0.99952f]}}
