# NB pattern tick 33
function rlk:boss/scarlet/p/nb/lockp
execute at @s facing entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] feet run tp @s ~ ~ ~ ~ 0
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^-0.117 ^3.502 ^0.265 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0405f,1.6918f,0.4497f],left_rotation:[-0.5025f,-0.1339f,-0.1279f,0.8445f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16762098]}}}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_19]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_23,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_23,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_28] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_28,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_28,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_29] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_29,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_29,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_30] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_30,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_30,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_31] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_31,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_31,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_33,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.042f,1.3061f,0.2674f],left_rotation:[-0.473f,-0.2747f,0.0239f,0.8368f],scale:[0.6086f,0.5f,2.0483f],right_rotation:[0f,0.0172f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_33,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.01f,1.2251f,0.1973f],left_rotation:[-0.5107f,-0.0644f,0.1242f,0.8483f],scale:[0.6425f,0.5f,2.1242f],right_rotation:[0f,0.0066f,0f,1f]}}
