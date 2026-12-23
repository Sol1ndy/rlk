# RINGS pattern tick 57
execute if score #ph hr matches 7 as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1b48] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8596f,0.9532f,-0.0248f],left_rotation:[-0.6094f,0.5542f,-0.3821f,0.4189f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
execute if score #ph hr matches 7 run kill @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_49]
execute if score #ph hr matches 7 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_50] remove rlk_hr_trr
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_50] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
execute if score #ph hr matches 7 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_51] remove rlk_hr_trr
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_51] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
execute if score #ph hr matches 7 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_52] remove rlk_hr_trr
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_52] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
execute if score #ph hr matches 7 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_53] remove rlk_hr_trr
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_53] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
execute if score #ph hr matches 7 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_54] remove rlk_hr_trr
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_54] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
execute if score #ph hr matches 7 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_55] remove rlk_hr_trr
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_55] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
execute if score #ph hr matches 7 run tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_56] remove rlk_hr_trr
execute if score #ph hr matches 7 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings1_56] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
