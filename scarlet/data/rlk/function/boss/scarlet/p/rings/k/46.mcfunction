# RINGS pattern tick 46
execute if score #ph hr matches 7 run function rlk:mboss/mv/turn {max:10}
execute if score #ph hr matches 7 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4813f,0.9913f,0.2048f],left_rotation:[-0.7457f,-0.2543f,0.5713f,0.2299f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_39] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_39] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_40] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_41] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_42] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_43] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_44] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_45] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_46,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0443f,1.0147f,0.2851f],left_rotation:[-0.0711f,-0.6121f,0.1361f,0.7757f],scale:[0.4475f,0.34f,1.9134f],right_rotation:[0f,0.01f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_46,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1165f,1.038f,0.2894f],left_rotation:[0.0607f,-0.6928f,-0.0065f,0.7185f],scale:[0.4402f,0.34f,1.8845f],right_rotation:[0f,0.0145f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_46,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2695f,1.0082f,0.2753f],left_rotation:[0.1875f,-0.7393f,-0.158f,0.6271f],scale:[0.4178f,0.34f,1.7831f],right_rotation:[0f,0.019f,0f,0.9998f]}}
