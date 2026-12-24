# A8 pattern tick 204.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b203] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0407f,1.4923f,-0.4333f],left_rotation:[-0.0017f,-0.4781f,0.8783f,0.0041f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_194,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_194,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_198]
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_204,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0517f,1.5065f,-0.3203f],left_rotation:[0.4256f,-0.4436f,0.5668f,0.5485f],scale:[0.353f,0.5f,1.2871f],right_rotation:[0f,-0.0985f,0f,0.9951f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_204,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0411f,1.1299f,-0.1991f],left_rotation:[0.3488f,-0.3665f,0.6195f,0.6001f],scale:[0.298f,0.5f,1.0881f],right_rotation:[0f,-0.1004f,0f,0.9949f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.04 ^1.354 ^-0.344 run function rlk:boss/scarlet/core/sw/rib
