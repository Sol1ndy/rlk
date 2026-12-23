# A9 pattern tick 30
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8193f,0.7843f,-0.0821f],left_rotation:[-0.6328f,-0.6533f,-0.3155f,-0.2706f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_28] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_29] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_30,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.6373f,0.7781f,0.0815f],left_rotation:[0.1401f,0.8789f,0.0955f,0.4458f],scale:[0.4579f,0.34f,1.7782f],right_rotation:[0f,-0.0387f,0f,0.9992f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a9r0r26] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9w0w] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_wave_v1"}}
