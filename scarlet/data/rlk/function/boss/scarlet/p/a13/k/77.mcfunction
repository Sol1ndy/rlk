# A13 pattern tick 77.
function rlk:boss/scarlet/g/cut/aim {s:89}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b76] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7691f,1.3682f,-0.3332f],left_rotation:[-0.5446f,0.6992f,-0.0866f,0.4551f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_67,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_67,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_71]
function rlk:boss/scarlet/rig/look/form/ghost_far
