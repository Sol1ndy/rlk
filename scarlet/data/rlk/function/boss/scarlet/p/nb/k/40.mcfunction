# NB pattern tick 40
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s rotated ~0 0 positioned ~ ~0.6 ~ run function rlk:boss/scarlet/fx/p/qi_beam {len:160}
execute at @s run function rlk:boss/scarlet/fx/snd/g_sweep
execute at @s positioned ~ 201 ~ run function rlk:mboss/mv/glide {t:6}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0835f,0.9986f,0.6898f],left_rotation:[-0.279f,0f,-0.0001f,-0.9603f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_30,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_30,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0273f,1.3416f,0.1833f],left_rotation:[0.0475f,-0.0454f,0.691f,0.7199f],scale:[0.5723f,0.5f,3.0701f],right_rotation:[0f,-0.0142f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.051f,1.3526f,0.1355f],left_rotation:[0.0966f,-0.0913f,0.6851f,0.7162f],scale:[0.5154f,0.5f,2.8865f],right_rotation:[0f,-0.0965f,0f,0.9953f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0707f,1.3565f,0.1258f],left_rotation:[0.1515f,0.1607f,-0.7072f,0.6716f],scale:[0.4459f,0.5f,2.4591f],right_rotation:[0f,0.0786f,0f,0.9969f]}}
execute if score #ph hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:36,c:1}
execute unless score #ph hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:36,c:3}
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
