# The set at tick 1721 (@s = the body).
posteffect remove @a[tag=player] rlk:lens_wide
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_full
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,text_opacity:-106b,transformation:{left_rotation:[0f,0f,0.10453f,0.99452f],scale:[112.5f,75f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.17365f,0.98481f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run tp @s 883.636 202.116 20.033 -7.78 26.74
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_193,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.51504f,0.85717f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_193,limit=1] run tp @s 883.669 201.440 19.685 -7.78 26.74
