# A13 pattern tick 222.
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.95 ~ run function rlk:boss/scarlet/fx/p/ghost_burst
function rlk:boss/scarlet/rig/state/hidden
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_218] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_219] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
