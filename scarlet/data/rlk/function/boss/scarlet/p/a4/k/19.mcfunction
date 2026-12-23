# A4 pattern tick 19
function rlk:mboss/grp_new
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 0
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:26,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a4
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0513f,0.874f,0.7025f],left_rotation:[0.225f,0f,0f,0.9744f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_12]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_13] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trsu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trsu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1715f,1.236f,0.1977f],left_rotation:[-0.2021f,0.2505f,0.6256f,0.7107f],scale:[0.5655f,0.34f,2.1388f],right_rotation:[0f,-0.0228f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1353f,1.1743f,0.0854f],left_rotation:[-0.119f,0.1641f,0.6439f,0.7378f],scale:[0.5832f,0.34f,2.2027f],right_rotation:[0f,-0.0128f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1076f,1.161f,0.0301f],left_rotation:[-0.0343f,0.075f,0.6519f,0.7538f],scale:[0.5912f,0.34f,2.2314f],right_rotation:[0f,-0.0028f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0822f,1.1643f,0.0484f],left_rotation:[0.0508f,-0.0155f,0.6496f,0.7584f],scale:[0.589f,0.34f,2.2234f],right_rotation:[0f,0.0073f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0591f,1.1478f,0.1394f],left_rotation:[0.135f,-0.1057f,0.637f,0.7516f],scale:[0.5766f,0.34f,2.1791f],right_rotation:[0f,0.0174f,0f,0.9998f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.051 ^0.802 ^0.851 run function rlk:boss/scarlet/core/sw/rib
