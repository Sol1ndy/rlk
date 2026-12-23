# RINGS pattern tick 60
execute if score #ph hr matches 7 if score #ultq hr matches 1 run scoreboard players set #done hr 1
execute if score #ph hr matches 7 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_52]
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_53] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_54] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_55] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_56] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
