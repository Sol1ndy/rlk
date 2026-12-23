# A13 pattern tick 49.
function rlk:boss/scarlet/g/cut/aim {s:66}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b15] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7672f,1.3158f,-0.2125f],left_rotation:[-0.6639f,0.5096f,0.0045f,0.5473f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_43]
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_44] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_44] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_45] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_45] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_46] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_46] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_47] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_47] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_48] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_48] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_49,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4247f,1.1257f,0.0539f],left_rotation:[-0.6218f,0.5008f,0.0505f,0.6f],scale:[0.3102f,0.34f,2.1009f],right_rotation:[0f,0.0149f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_49,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.476f,1.003f,0.0146f],left_rotation:[-0.5558f,0.6069f,0.109f,0.5575f],scale:[0.2944f,0.34f,2.1006f],right_rotation:[0f,0.0117f,0f,0.9999f]}}
