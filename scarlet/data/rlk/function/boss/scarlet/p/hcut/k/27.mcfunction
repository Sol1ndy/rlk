# HCUT pattern tick 27
kill @e[type=minecraft:marker,tag=rlk_hr_a9s]
function rlk:boss/scarlet/core/cam_clear
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4214f,0.655f,0.3055f],left_rotation:[-0.6093f,0.5896f,0.3589f,-0.3903f],scale:[0.44f,0.44f,2.0445f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_26,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_26,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0762f,0.6021f,0.4214f],left_rotation:[0.0573f,-0.6161f,-0.0049f,0.7856f],scale:[0.6057f,0.5f,3.6242f],right_rotation:[0f,-0.0002f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0939f,0.622f,0.4252f],left_rotation:[0.0562f,-0.6711f,-0.0039f,0.7392f],scale:[0.5893f,0.5f,3.5355f],right_rotation:[0f,-0.0242f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1248f,0.6416f,0.4264f],left_rotation:[0.0555f,-0.722f,-0.0034f,0.6897f],scale:[0.5426f,0.5f,3.2891f],right_rotation:[0f,-0.0532f,0f,0.9986f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1675f,0.6609f,0.4211f],left_rotation:[0.0557f,-0.7702f,-0.0035f,0.6354f],scale:[0.4746f,0.5f,2.9134f],right_rotation:[0f,-0.0743f,0f,0.9972f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2197f,0.6804f,0.4061f],left_rotation:[0.057f,-0.8154f,-0.0042f,0.576f],scale:[0.4019f,0.5f,2.4853f],right_rotation:[0f,-0.0846f,0f,0.9964f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
execute at @s rotated as @s rotated ~ 0 positioned ^-0.569 ^0.646 ^0.233 run function rlk:boss/scarlet/core/sw/rib
