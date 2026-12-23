# A13 pattern tick 240.
execute at @e[tag=rlk_body,limit=1] rotated as @a[tag=player,limit=1] rotated ~150 0 positioned ^ ^ ^5.8 positioned ~ 201 ~ run function rlk:boss/scarlet/g/bolt
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b225] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.06f,1.4215f,0.5954f],left_rotation:[-0.2756f,0f,0f,-0.9613f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_238] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_238] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0242f,1.675f,0.3739f],left_rotation:[-0.0202f,0.1177f,0.6484f,0.7519f],scale:[0.4595f,0.34f,1.9726f],right_rotation:[0f,-0.0172f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0257f,1.6652f,0.2744f],left_rotation:[0.047f,0.0331f,0.6488f,0.7588f],scale:[0.4711f,0.34f,2.0213f],right_rotation:[0f,-0.0114f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0342f,1.6707f,0.2141f],left_rotation:[0.114f,-0.0519f,0.6416f,0.7567f],scale:[0.4782f,0.34f,2.0508f],right_rotation:[0f,-0.0054f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0466f,1.6742f,0.1961f],left_rotation:[0.1798f,-0.1362f,0.6271f,0.7456f],scale:[0.4803f,0.34f,2.0596f],right_rotation:[0f,0.0006f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.06 ^1.334 ^0.735 run function rlk:boss/scarlet/core/sw/rib
