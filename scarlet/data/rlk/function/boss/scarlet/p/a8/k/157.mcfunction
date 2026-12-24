# A8 pattern tick 157.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b154] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.9054f,1.2138f,-0.2985f],left_rotation:[-0.5451f,0.7032f,-0.0817f,0.4491f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_143]
execute at @s rotated as @s rotated ~ 0 positioned ^1.024 ^1.276 ^-0.395 run function rlk:boss/scarlet/core/sw/rib
