# A8 pattern tick 71.
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.95 ~ run function rlk:boss/scarlet/fx/p/ghost_burst
execute at @s rotated as @s rotated ~ 0 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:30,c:3}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b18]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_64,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_64,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_66] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_67] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tipq_2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_69] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tipq_1"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8r1r64]
function rlk:boss/scarlet/rig/look/form/fade3
