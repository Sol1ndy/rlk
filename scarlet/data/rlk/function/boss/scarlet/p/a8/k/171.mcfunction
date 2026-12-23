# A8 pattern tick 171.
function rlk:boss/scarlet/g/st/side
function rlk:boss/scarlet/g/cut/aim {s:181}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b154] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.435f,1.0308f,0.2015f],left_rotation:[-0.5862f,-0.0739f,0.3954f,0.7032f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_163]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_164] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_165]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_168]
