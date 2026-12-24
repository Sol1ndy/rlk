# A4 pattern tick 22
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.1374f,0.7482f,0.5285f],left_rotation:[-0.1037f,-0.2574f,0.2394f,0.9304f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_14]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfbh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanb_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p3"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_22,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0623f,0.6814f,0.2156f],left_rotation:[0.1131f,-0.0497f,-0.3415f,0.9317f],scale:[0.6505f,0.5f,2.0093f],right_rotation:[0f,-0.02f,0f,0.9998f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_22,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0931f,0.7037f,0.1467f],left_rotation:[0.0578f,-0.2016f,-0.2633f,0.9416f],scale:[0.662f,0.5f,2.0385f],right_rotation:[0f,-0.0078f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a4","rlk_hr_trr","rlk_hr_tro","rlk_hr_trl","rlk_hr_trlf","rlk_hr_tr_a4_24","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0476f,0.8945f,0.2364f],left_rotation:[-0.093f,-0.6186f,-0.0927f,0.7746f],scale:[0f,0.5f,1.9016f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_0","minecraft:custom_model_data":{colors:[16762098]}}}}
scoreboard players set #sw_o hr 1
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a4r0r16] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
