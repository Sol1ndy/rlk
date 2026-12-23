# A10 pattern tick 21
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:15}
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:35,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a10
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.052f,0.9153f,0.7643f],left_rotation:[0.2419f,0f,0f,0.9703f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_19] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_y3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1523f,1.1741f,0.4873f],left_rotation:[-0.1474f,0.1796f,0.6472f,0.7261f],scale:[0.4524f,0.34f,1.9737f],right_rotation:[0f,-0.0166f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1274f,1.1429f,0.3987f],left_rotation:[-0.0739f,0.1049f,0.6585f,0.7415f],scale:[0.4634f,0.34f,2.0206f],right_rotation:[0f,-0.011f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1017f,1.1367f,0.3429f],left_rotation:[0.0003f,0.0288f,0.6622f,0.7488f],scale:[0.4701f,0.34f,2.0488f],right_rotation:[0f,-0.0053f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0785f,1.1397f,0.327f],left_rotation:[0.0744f,-0.0476f,0.6581f,0.7477f],scale:[0.4721f,0.34f,2.0571f],right_rotation:[0f,0.0005f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0563f,1.1348f,0.3513f],left_rotation:[0.1478f,-0.1235f,0.6464f,0.7383f],scale:[0.4693f,0.34f,2.0452f],right_rotation:[0f,0.0063f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.052 ^0.838 ^0.91 run function rlk:boss/scarlet/core/sw/rib
