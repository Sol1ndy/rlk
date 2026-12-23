# A4 pattern tick 5
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5797f,1.9651f,-0.3203f],left_rotation:[-0.7757f,0.2298f,-0.1669f,0.5636f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_4] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_4] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_5,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2828f,1.4826f,-0.14f],left_rotation:[-0.3316f,0.5439f,0.3605f,0.6814f],scale:[0.7804f,0.34f,2.1389f],right_rotation:[0f,0.0073f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_5,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2787f,1.5019f,-0.1407f],left_rotation:[-0.3873f,0.6548f,0.2959f,0.5776f],scale:[0.7777f,0.34f,2.1321f],right_rotation:[0f,-0.0116f,0f,0.9999f]}}
