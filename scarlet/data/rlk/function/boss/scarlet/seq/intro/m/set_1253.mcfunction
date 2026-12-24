# The set at tick 1253 (@s = the body).
posteffect remove @a[tag=player] rlk:lens_wide
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_full
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_182,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,text_opacity:-106b,transformation:{left_rotation:[0f,0f,0.10453f,0.99452f],scale:[112.5f,75f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_184,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.17365f,0.98481f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_184,limit=1] run tp @s 883.684 202.388 20.397 -7.73 55.55
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_186,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.51504f,0.85717f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_186,limit=1] run tp @s 883.679 201.960 19.769 -7.73 55.55
