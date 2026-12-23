# KCUT pattern tick 30
function rlk:boss/scarlet/ai/tail
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_22]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_23]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_24] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y5"}}
