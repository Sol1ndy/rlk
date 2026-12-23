# A13 pattern tick 74.
function rlk:boss/scarlet/g/spot/d1
function rlk:mboss/mv/stop
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_gsp,limit=1] run tp @s ~ ~ ~
kill @e[type=minecraft:marker,tag=rlk_hr_gsp]
function rlk:mboss/mv/face
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_66]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_67]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_68] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p7"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_71]
