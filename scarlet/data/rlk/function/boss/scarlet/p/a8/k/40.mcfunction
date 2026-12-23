# A8 pattern tick 40.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b18] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4917f,0.759f,-0.0838f],left_rotation:[-0.4647f,-0.7044f,0.3974f,0.3604f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_32]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_33] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_34] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_35] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_36] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_37]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_38] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a8","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_a8_42","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.083f,0.89f,0.202f],left_rotation:[0.2703f,-0.8003f,-0.0397f,0.5337f],scale:[0f,0.34f,2.2751f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}}
scoreboard players set #sw_o hr 1
