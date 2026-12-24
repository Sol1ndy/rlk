# D4 pattern tick 23
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0434f,0.9587f,0.4603f],left_rotation:[-0.2442f,-0.2743f,0.9291f,0.0444f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_15]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_16,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_16,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_21] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_22] remove rlk_hr_trr
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_23,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2247f,1.2144f,0.0473f],left_rotation:[0.2652f,-0.2015f,-0.0096f,0.9429f],scale:[0.5333f,0.5f,2.1099f],right_rotation:[0f,0.0176f,0f,0.9998f]}}
