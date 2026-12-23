# A13 pattern tick 2.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5271f,0.9169f,0.1792f],left_rotation:[-0.2492f,0.0843f,-0.0221f,-0.9645f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_1] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_2,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5203f,0.8846f,0.1809f],left_rotation:[0.2403f,-0.1669f,-0.0634f,0.9541f],scale:[0.5413f,0.34f,1.6788f],right_rotation:[0f,0.0731f,0f,0.9973f]}}
