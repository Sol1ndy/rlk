# A8 pattern tick 94.
function rlk:boss/scarlet/g/cut/aim {s:108}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b75] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3391f,1.4227f,0.2776f],left_rotation:[-0.6181f,-0.493f,0.0708f,0.6082f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_86]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_87] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_88] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_91]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_92] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_93] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_93] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_94,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0642f,1.2526f,0.3248f],left_rotation:[-0.5369f,0.4989f,0.676f,0.0769f],scale:[0.8656f,0.34f,1.8632f],right_rotation:[0f,-0.0102f,0f,0.9999f]}}
