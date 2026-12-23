# A9 pattern tick 9
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3715f,0.7389f,0.0036f],left_rotation:[-0.6093f,-0.6382f,0.3589f,0.3044f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_6]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_7] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
