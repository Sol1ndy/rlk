# A8 pattern tick 221.
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b203]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_216] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_217,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_217,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_218] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_219,tag=rlk_hr_trsb] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanb_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_219,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v4"}}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^1.1 ^0.25 run function rlk:boss/scarlet/core/sw/rib
