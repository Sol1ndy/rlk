# HCUT pattern tick 28
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4051f,0.7172f,0.2324f],left_rotation:[-0.6533f,0.6485f,0.2706f,-0.282f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_26,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_26,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_28,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2059f,0.6813f,0.4122f],left_rotation:[0.0946f,-0.8547f,-0.0274f,0.5097f],scale:[0.3604f,0.5f,2.1526f],right_rotation:[0f,-0.0804f,0f,0.9968f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_28,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2311f,0.7096f,0.3988f],left_rotation:[0.0974f,-0.8962f,-0.0308f,0.4316f],scale:[0.3256f,0.5f,1.8939f],right_rotation:[0f,-0.0328f,0f,0.9995f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutr0r24] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutw0w] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_wave_y1"}}
