# NB pattern tick 45
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_31]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_trkfb] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanb_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
