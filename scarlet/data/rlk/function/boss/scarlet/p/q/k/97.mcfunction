# Q pattern tick 97
execute if score #q_hit hr matches 1 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22]
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_92] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v7"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_93,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v4"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_93,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v4"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v3"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_95] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadr_v5"}}
