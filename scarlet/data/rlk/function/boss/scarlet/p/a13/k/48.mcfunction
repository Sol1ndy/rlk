# A13 pattern tick 48.
function rlk:boss/scarlet/g/cut/aim {s:66}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b15] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6556f,1.5991f,-0.0599f],left_rotation:[-0.7861f,0.0571f,-0.2913f,0.5422f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_43] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_43] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_44] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_45] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_46] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_47] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_48,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0741f,0.7581f,0.1923f],left_rotation:[-0.4067f,0.6368f,0.2795f,0.5924f],scale:[0.6103f,0.34f,2.6227f],right_rotation:[0f,-0.0067f,0f,1f]}}
