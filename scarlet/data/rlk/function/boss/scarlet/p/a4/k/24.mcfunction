# A4 pattern tick 24
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5055f,1.0213f,0.1752f],left_rotation:[-0.593f,-0.4822f,0.3851f,0.5171f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_22] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_23] remove rlk_hr_trr
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_24,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0963f,0.9169f,0.2477f],left_rotation:[-0.1021f,-0.7133f,-0.0788f,0.6889f],scale:[0.807f,0.5f,1.9144f],right_rotation:[0f,0.0639f,0f,0.998f]}}
