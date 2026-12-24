# Q pattern tick 47
execute if score #q_hit hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 202 ~ run function rlk:boss/scarlet/fx/p/cross_beam {c:2}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_42,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_42,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_43,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_43,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
