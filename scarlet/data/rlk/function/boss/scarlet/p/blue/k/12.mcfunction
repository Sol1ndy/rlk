# BLUE pattern tick 12
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6406f,1.2813f,-0.6114f],left_rotation:[-0.1784f,0.073f,-0.6842f,0.7033f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_9]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_10] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
