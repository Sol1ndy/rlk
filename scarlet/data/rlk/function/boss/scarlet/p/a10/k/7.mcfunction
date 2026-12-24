# A10 pattern tick 7
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4055f,1.7365f,0.2124f],left_rotation:[-0.8014f,0.1322f,-0.1924f,0.5508f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_5] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.48 ^1.874 ^0.16 run function rlk:boss/scarlet/core/sw/rib
