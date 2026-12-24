# A8 pattern tick 66.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b18] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.04f,1.3121f,-0.3222f],left_rotation:[-0.6481f,0.2132f,0.6558f,-0.3231f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_62,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_62,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_63,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_63,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_64,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_64,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_65,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_65,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_66,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4192f,1.3554f,0.1709f],left_rotation:[0.2204f,-0.5906f,-0.0116f,0.7762f],scale:[0.284f,0.5f,2.2661f],right_rotation:[0f,-0.0287f,0f,0.9996f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_66,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4307f,1.3757f,0.0322f],left_rotation:[0.2425f,-0.6047f,-0.0639f,0.7559f],scale:[0.2738f,0.5f,2.1915f],right_rotation:[0f,-0.0231f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_66,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4411f,1.3893f,-0.1122f],left_rotation:[0.2586f,-0.6156f,-0.1167f,0.7352f],scale:[0.2606f,0.5f,2.1372f],right_rotation:[0f,-0.0163f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_66,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4498f,1.3979f,-0.2635f],left_rotation:[0.2693f,-0.6225f,-0.17f,0.7149f],scale:[0.2449f,0.5f,2.1078f],right_rotation:[0f,-0.0084f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a8","rlk_hr_trr","rlk_hr_tro","rlk_hr_trl","rlk_hr_trlq","rlk_hr_tr_a8_68","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.46f,1.9307f,-0.6153f],left_rotation:[-0.3036f,-0.6386f,0.3036f,0.6386f],scale:[0f,0.5f,2.1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tipq_0","minecraft:custom_model_data":{colors:[16762098]}}}}
scoreboard players set #sw_o hr 1
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8r1r58]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8r1r60] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8r1r62] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p1"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a8r1r64] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
function rlk:boss/scarlet/rig/look/form/ghost
