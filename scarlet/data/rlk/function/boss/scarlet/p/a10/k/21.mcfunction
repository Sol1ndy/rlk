# A10 pattern tick 21
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:15}
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:35,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a10
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.052f,0.9153f,0.7643f],left_rotation:[0.2419f,0f,0f,0.9703f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_19] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_19,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_19,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_y2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_y1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1544f,1.1825f,0.5006f],left_rotation:[-0.1543f,0.189f,0.6509f,0.7189f],scale:[0.4585f,0.5f,2.8046f],right_rotation:[0f,-0.0084f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1365f,1.1535f,0.4323f],left_rotation:[-0.103f,0.1361f,0.6602f,0.7315f],scale:[0.4646f,0.5f,2.842f],right_rotation:[0f,-0.0065f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1203f,1.1398f,0.3781f],left_rotation:[-0.0511f,0.0824f,0.6657f,0.7399f],scale:[0.4693f,0.5f,2.8702f],right_rotation:[0f,-0.0046f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1017f,1.1371f,0.342f],left_rotation:[-0.0023f,0.0318f,0.6671f,0.7443f],scale:[0.4609f,0.5f,2.8289f],right_rotation:[0f,-0.0281f,0f,0.9996f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0844f,1.1391f,0.3265f],left_rotation:[0.0453f,-0.0174f,0.6644f,0.7458f],scale:[0.4248f,0.5f,2.6447f],right_rotation:[0f,-0.0617f,0f,0.9981f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0678f,1.1396f,0.3319f],left_rotation:[0.0966f,-0.0703f,0.6575f,0.7439f],scale:[0.3772f,0.5f,2.3557f],right_rotation:[0f,-0.067f,0f,0.9978f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i6] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0514f,1.1324f,0.3569f],left_rotation:[0.1529f,-0.1286f,0.6459f,0.7368f],scale:[0.3448f,0.5f,2.1162f],right_rotation:[0f,-0.0301f,0f,0.9995f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
execute at @s rotated as @s rotated ~ 0 positioned ^0.052 ^0.838 ^0.91 run function rlk:boss/scarlet/core/sw/rib
