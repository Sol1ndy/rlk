# A1 pattern tick 16
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a1b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7462f,0.7595f,0.09f],left_rotation:[-0.5618f,-0.6257f,-0.4295f,-0.3294f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a1_11] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a1_11] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a1_12] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a1_13] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a1_14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a1_15] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a1_16,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1627f,0.6532f,0.3362f],left_rotation:[0.126f,0.7527f,0.1522f,0.6281f],scale:[0.4506f,0.34f,2.1453f],right_rotation:[0f,-0.0123f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a1_16,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2696f,0.6802f,0.3153f],left_rotation:[0.1184f,0.8099f,0.1658f,0.5501f],scale:[0.4389f,0.34f,2.0915f],right_rotation:[0f,-0.018f,0f,0.9998f]}}
