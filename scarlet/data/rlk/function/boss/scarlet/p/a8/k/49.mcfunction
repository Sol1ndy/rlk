# A8 pattern tick 49.
function rlk:boss/scarlet/g/cut/aim {s:64}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b18] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8455f,1.2753f,-0.2873f],left_rotation:[-0.4637f,0.7237f,0.1491f,0.4888f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_43] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_44] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_45] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_46] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_47] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_48] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_48] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tipq_1"}}
