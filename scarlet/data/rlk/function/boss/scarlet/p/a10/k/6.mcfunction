# A10 pattern tick 6
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3508f,1.6995f,0.2125f],left_rotation:[-0.8014f,0.1322f,-0.1924f,0.5508f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_5] remove rlk_hr_trr
execute at @s rotated as @s rotated ~ 0 positioned ^0.426 ^1.837 ^0.16 run function rlk:boss/scarlet/core/sw/rib
