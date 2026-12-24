# NB pattern tick 46
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:10}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p6"}}
