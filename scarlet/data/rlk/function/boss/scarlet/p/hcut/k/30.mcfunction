# HCUT pattern tick 30
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb19]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_26,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_26,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_27,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_28,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_28,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y3"}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
