# A13 pattern tick 73.
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.95 ~ run function rlk:boss/scarlet/fx/p/ghost_burst
execute at @s rotated as @s rotated ~ 0 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:30,c:3}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b15]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_66,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_66,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_68] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_69] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tipq_2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_71] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tipq_1"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13r1r66]
function rlk:boss/scarlet/rig/look/form/fade3
