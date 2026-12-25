# The set at tick 150 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g150]
posteffect remove @a[tag=player] rlk:lens_full
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_half
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s150] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_63,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02468f,0.9997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_64,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.0011f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_65,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02618f,0.99966f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_66,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.03474f,0.9994f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_67,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02139f,0.99977f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_68,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.00546f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_69,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02887f,0.99958f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_70,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.03406f,0.99942f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_71,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01777f,0.99984f]}}
