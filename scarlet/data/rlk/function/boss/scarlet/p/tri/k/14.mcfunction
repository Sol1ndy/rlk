# TRI pattern tick 14
execute at @s run function rlk:boss/scarlet/fx/snd/a2_hit
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.2236f,1.1192f,1.1243f],left_rotation:[0f,0f,0f,1f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_11] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_12] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_13] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p4"}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.224 ^1.119 ^1.289 run function rlk:boss/scarlet/core/sw/rib
