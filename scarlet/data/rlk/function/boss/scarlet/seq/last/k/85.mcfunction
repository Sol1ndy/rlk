# last: the timeline at #sq 85 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_half
posteffect remove @a[tag=player,limit=1] rlk:air_red
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:air_red
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.12 ^0 ^2.4 run function rlk:mboss/mv/glide {t:1}
execute as @e[type=minecraft:item_display,tag=rlk_hr_lt_free] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.00000f,0.00000f,0.00000f,1.00000f],scale:[0.24f,0.24f,0.36f],right_rotation:[0f,0f,0f,1f]}}
