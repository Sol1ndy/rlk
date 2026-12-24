# ULT pattern tick 47
posteffect remove @a[tag=player,scores={dead=0}] rlk:ult_b
posteffect add @a[tag=player,scores={dead=0}] rlk:ult_b
scoreboard players set #gau hr 0
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4643f,0.7126f,0.1151f],left_rotation:[-0.6814f,0.5964f,0.189f,-0.3799f],scale:[0.44f,0.44f,1.7036f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_42] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_42] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_43,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_43,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_44,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_44,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_45,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_45,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2309f,0.8055f,0.3028f],left_rotation:[0.0086f,-0.7828f,0.1322f,0.608f],scale:[0.3715f,0.5f,2.5026f],right_rotation:[0f,-0.0283f,0f,0.9996f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2382f,0.7613f,0.307f],left_rotation:[0.0059f,-0.8217f,0.1411f,0.5521f],scale:[0.348f,0.5f,2.3498f],right_rotation:[0f,-0.036f,0f,0.9994f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2613f,0.7579f,0.296f],left_rotation:[0.0037f,-0.8572f,0.1493f,0.4928f],scale:[0.3218f,0.5f,2.174f],right_rotation:[0f,-0.0384f,0f,0.9993f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_47,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2904f,0.7525f,0.2765f],left_rotation:[0.0021f,-0.889f,0.1571f,0.4301f],scale:[0.2969f,0.5f,2.0022f],right_rotation:[0f,-0.0335f,0f,0.9994f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
