# A4 pattern tick 22
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.1374f,0.7482f,0.5285f],left_rotation:[-0.1037f,-0.2574f,0.2394f,0.9304f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a4r0r16] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
