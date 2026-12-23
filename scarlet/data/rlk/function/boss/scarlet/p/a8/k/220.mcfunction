# A8 pattern tick 220.
function rlk:boss/scarlet/shield/judge
function rlk:boss/scarlet/fx/hud/warn {on:0}
execute if score #gres hr matches 2 run function rlk:boss/scarlet/p/a8/fail
execute if score #gres hr matches 1 run scoreboard players set #done hr 1
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_216] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_217,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_217,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_218] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_219] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_219,tag=rlk_hr_trsb] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanb_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_219,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v3"}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.061 ^1.283 ^0.676 run function rlk:boss/scarlet/core/sw/rib
