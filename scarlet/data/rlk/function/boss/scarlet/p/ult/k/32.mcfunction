# ULT pattern tick 32
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7963f,1.1404f,-0.0777f],left_rotation:[-0.2294f,-0.799f,-0.2696f,-0.486f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_24]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_25,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_25,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_26]
