# A4 pattern tick 19
function rlk:mboss/grp_new
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:26,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a4
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0513f,0.874f,0.7025f],left_rotation:[0.225f,0f,0f,0.9744f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_12] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadt_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_13,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_13,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_14,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_14,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.4299f,1.2005f,0.1892f],left_rotation:[-0.1082f,0.3637f,0.5937f,0.7096f],scale:[0.4511f,0.5f,2.6677f],right_rotation:[0f,-0.0152f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.4751f,1.1413f,0.0996f],left_rotation:[-0.0544f,0.3088f,0.6128f,0.7254f],scale:[0.4618f,0.5f,2.7177f],right_rotation:[0f,-0.0123f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.4903f,1.1148f,0.0344f],left_rotation:[-0.0055f,0.2503f,0.6207f,0.743f],scale:[0.4684f,0.5f,2.7179f],right_rotation:[0f,-0.0171f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.3931f,1.1181f,0.0066f],left_rotation:[0.0325f,0.1761f,0.6209f,0.7632f],scale:[0.4681f,0.5f,2.6145f],right_rotation:[0f,-0.0236f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2293f,1.1363f,0.0202f],left_rotation:[0.0674f,0.0856f,0.6169f,0.7795f],scale:[0.4597f,0.5f,2.4522f],right_rotation:[0f,-0.0226f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0641f,1.1496f,0.0719f],left_rotation:[0.1054f,-0.0132f,0.6126f,0.7832f],scale:[0.4432f,0.5f,2.2988f],right_rotation:[0f,-0.013f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i6] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0367f,1.1395f,0.155f],left_rotation:[0.1495f,-0.1066f,0.6187f,0.7638f],scale:[0.4192f,0.5f,2.1917f],right_rotation:[0f,0.0044f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.051 ^0.802 ^0.851 run function rlk:boss/scarlet/core/sw/rib
