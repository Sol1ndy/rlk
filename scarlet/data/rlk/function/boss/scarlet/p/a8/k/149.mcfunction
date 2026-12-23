# A8 pattern tick 149.
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/ghost_burst
function rlk:boss/scarlet/g/cut/aim {s:163}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b125]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_141]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_142] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_143] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
