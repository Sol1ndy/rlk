# repel: the timeline at #sq 68 (@s = the body).
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc2_61,tag=rlk_hr_trkqu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_b7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc2_62,tag=rlk_hr_trkqu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_b6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc2_63,tag=rlk_hr_trkqu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_b5"}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.8 run function rlk:boss/scarlet/fx/snd/step_light
