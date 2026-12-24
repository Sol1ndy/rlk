# D4 pattern tick 23
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0434f,0.9587f,0.4603f],left_rotation:[-0.2442f,-0.2743f,0.9291f,0.0444f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_15]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_16,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_16,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
