# NB pattern tick 36
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0622f,1.7656f,0.3695f],left_rotation:[-0.515f,-0.009f,-0.015f,0.857f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_28]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_29] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_30] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_31] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trsu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_33]
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_nb","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trst","rlk_hr_tr_nb_38","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.0702f,1.1838f,0.0604f],left_rotation:[-0.3601f,-0.3682f,-0.6128f,0.5994f],scale:[0f,0.34f,2.2588f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}}
scoreboard players set #sw_o hr 1
