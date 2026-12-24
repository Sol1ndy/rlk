# ending: the timeline at #sq 18 (@s = the body).
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_12,tag=rlk_hr_trkqu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_13,tag=rlk_hr_trkqu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_v5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_14,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_14,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_15,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_15,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_16,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_16,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_17,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ec1_17,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v1"}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.1 ^2.9 run function rlk:boss/scarlet/fx/p/dust_ring {r:10}
