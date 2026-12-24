# A8 pattern tick 47.
function rlk:boss/scarlet/g/cut/aim {s:64}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b18] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6556f,1.5991f,-0.0599f],left_rotation:[-0.7861f,0.0571f,-0.2913f,0.5422f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_33]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_43,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_43,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_44,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_44,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_45,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_45,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_45,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_46,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_46,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_47,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0877f,0.7652f,0.1981f],left_rotation:[-0.4484f,0.5827f,0.2268f,0.6387f],scale:[0.3312f,0.5f,2.6993f],right_rotation:[0f,0.0188f,0f,0.9998f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_47,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1589f,0.9109f,0.1611f],left_rotation:[-0.3444f,0.6903f,0.3204f,0.5498f],scale:[0.3006f,0.5f,2.48f],right_rotation:[0f,0.0035f,0f,1f]}}
function rlk:boss/scarlet/rig/look/form/ghost
