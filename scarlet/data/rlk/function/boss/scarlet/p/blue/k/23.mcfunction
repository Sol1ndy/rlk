# BLUE pattern tick 23
kill @e[type=minecraft:marker,tag=rlk_hr_a9s]
function rlk:boss/scarlet/core/cam_clear
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_b5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_b3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_21] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_21] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_b3"}}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^1.1 ^0.25 run function rlk:boss/scarlet/core/sw/rib
