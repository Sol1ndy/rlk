# NB pattern tick 42
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_28]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p2"}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
