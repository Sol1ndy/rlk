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
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfbh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanb_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1756f,1.2517f,0.2143f],left_rotation:[-0.2107f,0.26f,0.6243f,0.7059f],scale:[0.4309f,0.5f,2.2848f],right_rotation:[0f,-0.0154f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1485f,1.1944f,0.1259f],left_rotation:[-0.1528f,0.1998f,0.6388f,0.727f],scale:[0.4407f,0.5f,2.336f],right_rotation:[0f,-0.0119f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1259f,1.1675f,0.061f],left_rotation:[-0.0945f,0.1387f,0.6483f,0.7427f],scale:[0.4448f,0.5f,2.3577f],right_rotation:[0f,-0.0124f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1075f,1.161f,0.0285f],left_rotation:[-0.0353f,0.0762f,0.6527f,0.753f],scale:[0.4422f,0.5f,2.3435f],right_rotation:[0f,-0.011f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0883f,1.1634f,0.0339f],left_rotation:[0.0246f,0.0127f,0.6519f,0.7578f],scale:[0.4345f,0.5f,2.3021f],right_rotation:[0f,-0.007f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0709f,1.1609f,0.0775f],left_rotation:[0.0846f,-0.0515f,0.646f,0.7569f],scale:[0.4237f,0.5f,2.2445f],right_rotation:[0f,-0.0003f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i6] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0538f,1.1408f,0.1556f],left_rotation:[0.1445f,-0.1156f,0.635f,0.7501f],scale:[0.4119f,0.5f,2.1826f],right_rotation:[0f,0.0094f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.051 ^0.802 ^0.851 run function rlk:boss/scarlet/core/sw/rib
