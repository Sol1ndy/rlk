# BLUE pattern tick 11
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.652f,1.2873f,-0.5928f],left_rotation:[-0.183f,0.0739f,-0.683f,0.7032f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_9] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_10] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_10] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
