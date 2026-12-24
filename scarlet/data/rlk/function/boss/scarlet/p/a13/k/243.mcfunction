# A13 pattern tick 243.
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b225]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_239,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_240,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241,tag=rlk_hr_trkfb] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanb_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_241,tag=rlk_hr_trkfbh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhb_v3"}}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^1.1 ^0.25 run function rlk:boss/scarlet/core/sw/rib
