# A8 pattern tick 75.
function rlk:boss/scarlet/g/cut/aim {s:88}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b75] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.459f,0.87f,-0.059f],left_rotation:[-0.5579f,-0.6605f,0.3815f,0.3269f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_65,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_65,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_69]
function rlk:boss/scarlet/rig/look/form/fade2
