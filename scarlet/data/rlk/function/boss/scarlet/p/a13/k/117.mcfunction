# A13 pattern tick 117.
function rlk:boss/scarlet/g/st/side
function rlk:boss/scarlet/g/cut/aim {s:127}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b99] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.1683f,1.5368f,0.3235f],left_rotation:[-0.4859f,-0.4503f,-0.0968f,0.7428f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_109,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_109,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_110,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_110,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_112,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_112,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_115] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_116] remove rlk_hr_trr
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_117,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1711f,1.2588f,0.1556f],left_rotation:[-0.2117f,0.5203f,0.8206f,0.1052f],scale:[0.6495f,0.5f,1.9854f],right_rotation:[0f,0.0023f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_117,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1366f,1.154f,0.2242f],left_rotation:[0.2786f,-0.568f,-0.7738f,0.0331f],scale:[0.6761f,0.5f,2.0601f],right_rotation:[0f,-0.0087f,0f,1f]}}
