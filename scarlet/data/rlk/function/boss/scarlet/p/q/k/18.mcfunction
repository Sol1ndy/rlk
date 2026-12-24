# Q pattern tick 18
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.9 ~ run function rlk:boss/scarlet/fx/p/silk_dash {c:3}
execute at @s rotated as @s rotated ~ 0 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:16,c:3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5026f,1.07f,-0.0924f],left_rotation:[0.2966f,-0.9028f,0.1397f,-0.2784f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.599 ^1.056 ^-0.225 run function rlk:boss/scarlet/core/sw/rib
