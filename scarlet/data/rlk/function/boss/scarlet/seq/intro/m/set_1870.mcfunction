# The set at tick 1870 (@s = the body).
posteffect remove @a[tag=player] rlk:lens_full
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_out
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1870] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_214,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.00033f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_215,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01389f,0.9999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_216,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02568f,0.99967f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_217,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02245f,0.99975f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_218,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.00964f,0.99995f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_219,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.00295f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_220,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.01816f,0.99984f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_221,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02219f,0.99975f]}}
