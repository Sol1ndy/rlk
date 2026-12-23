# TRI pattern tick 13
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.2386f,1.1305f,1.1093f],left_rotation:[0f,0f,0f,1f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_11] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_11] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_12] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_12] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_13,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.337f,1.1268f,0.4913f],left_rotation:[-0.0063f,0.0056f,0.1098f,0.9939f],scale:[0.3187f,0.34f,2.1127f],right_rotation:[0f,0.0555f,0f,0.9985f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.239 ^1.131 ^1.274 run function rlk:boss/scarlet/core/sw/rib
