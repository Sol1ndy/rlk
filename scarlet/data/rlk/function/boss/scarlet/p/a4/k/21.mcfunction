# A4 pattern tick 21
function rlk:boss/scarlet/core/cam_clear
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0307f,0.5603f,0.6612f],left_rotation:[0.1301f,-0.0392f,0.0391f,0.99f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_12]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_13]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_14]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p2"}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.02 ^0.517 ^0.82 run function rlk:boss/scarlet/core/sw/rib
