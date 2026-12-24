# A10 pattern tick 23
function rlk:boss/scarlet/core/cam_clear
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_y2"}}
