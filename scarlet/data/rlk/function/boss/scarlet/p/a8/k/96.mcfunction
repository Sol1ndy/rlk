# A8 pattern tick 96.
function rlk:boss/scarlet/g/cut/aim {s:108}
execute at @e[tag=rlk_body,limit=1] rotated as @a[tag=player,limit=1] rotated ~75 0 positioned ^ ^ ^4.4 positioned ~ 201 ~ run function rlk:boss/scarlet/g/bolt
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b75] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4271f,1.3332f,0.2412f],left_rotation:[-0.6739f,-0.5299f,0.1009f,0.5049f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_86,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_86,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_92] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_94] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
