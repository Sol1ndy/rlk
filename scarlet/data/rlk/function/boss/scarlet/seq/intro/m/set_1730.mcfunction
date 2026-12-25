# The set at tick 1730 (@s = the body).
posteffect remove @a[tag=player] rlk:lens_half
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_184,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{left_rotation:[0f,0f,-0.29237f,0.9563f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_185,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{left_rotation:[0f,0f,-0.29237f,0.9563f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_186,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{left_rotation:[0f,0f,-0.29237f,0.9563f]}}
