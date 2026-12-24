# Q pattern tick 99
execute if score #q_hit hr matches 1 run function rlk:boss/scarlet/rig/look/form/fade2
execute if score #q_hit hr matches 1 at @s positioned ~ 201 ~ run function rlk:mboss/mv/glide {t:6}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v5"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v5"}}
