# The set at tick 1727 (@s = the body).
posteffect remove @a[tag=player] rlk:lens_full
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_half
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,text_opacity:26b,transformation:{left_rotation:[0f,0f,0.12187f,0.99255f],scale:[127.5f,85f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.70711f,0.70711f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_191,limit=1] run tp @s 884.245 201.711 19.670 -10.88 19.23
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_193,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.91355f,0.40674f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_193,limit=1] run tp @s 884.133 200.963 19.426 -10.88 19.23
