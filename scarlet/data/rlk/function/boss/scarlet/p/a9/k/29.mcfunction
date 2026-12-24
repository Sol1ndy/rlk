# A9 pattern tick 29
kill @e[type=minecraft:marker,tag=rlk_hr_a9s]
function rlk:boss/scarlet/core/cam_clear
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7451f,0.7512f,0.0139f],left_rotation:[-0.6061f,-0.6061f,-0.3642f,-0.3642f],scale:[0.44f,0.44f,1.8529f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_28,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_28,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_29,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2208f,0.7355f,0.2303f],left_rotation:[0.0739f,0.6982f,0.0299f,0.7114f],scale:[0.5239f,0.5f,3.4461f],right_rotation:[0f,0.0389f,0f,0.9992f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_29,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2748f,0.7464f,0.2283f],left_rotation:[0.0724f,0.7446f,0.033f,0.6628f],scale:[0.4718f,0.5f,3.1266f],right_rotation:[0f,0.0556f,0f,0.9985f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_29,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3441f,0.7579f,0.2154f],left_rotation:[0.0712f,0.7883f,0.0362f,0.6101f],scale:[0.4122f,0.5f,2.746f],right_rotation:[0f,0.0651f,0f,0.9979f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_29,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.425f,0.7707f,0.188f],left_rotation:[0.0704f,0.8294f,0.0395f,0.5528f],scale:[0.3553f,0.5f,2.3637f],right_rotation:[0f,0.0633f,0f,0.998f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.891 ^0.751 ^-0.064 run function rlk:boss/scarlet/core/sw/rib
