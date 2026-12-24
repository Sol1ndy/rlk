# A3S pattern tick 24
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8671f,1.4031f,-0.6065f],left_rotation:[-0.8265f,0.2936f,-0.2046f,0.4346f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_16]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_18]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
