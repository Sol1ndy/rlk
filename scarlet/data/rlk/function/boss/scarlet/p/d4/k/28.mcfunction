# D4 pattern tick 28
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4361f,0.9396f,0.3786f],left_rotation:[-0.5232f,-0.1946f,0.8204f,-0.1241f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_22]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_24] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
