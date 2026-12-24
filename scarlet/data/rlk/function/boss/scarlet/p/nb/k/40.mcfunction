# NB pattern tick 40
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s rotated ~0 0 positioned ~ 201.65 ~ run function rlk:boss/scarlet/fx/p/moon_strip
execute at @s run function rlk:boss/scarlet/fx/snd/g_sweep
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/moon_fall {c:3}
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.63 ~ run function rlk:boss/scarlet/fx/p/light {r:58,c:1}
execute at @s positioned ~ 201 ~ run function rlk:mboss/mv/glide {t:6}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0835f,0.9986f,0.6898f],left_rotation:[-0.279f,0f,-0.0001f,-0.9603f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_30,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_30,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0253f,1.3415f,0.1833f],left_rotation:[0.0487f,-0.0459f,0.6853f,0.7252f],scale:[0.4159f,0.5f,2.2281f],right_rotation:[0f,-0.0086f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.049f,1.3525f,0.1354f],left_rotation:[0.1112f,-0.1051f,0.679f,0.718f],scale:[0.4205f,0.5f,2.2523f],right_rotation:[0f,-0.0038f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0727f,1.3566f,0.1258f],left_rotation:[0.1729f,-0.1635f,0.6674f,0.7057f],scale:[0.4215f,0.5f,2.2574f],right_rotation:[0f,0.0011f,0f,1f]}}
execute if score #ph hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:36,c:1}
execute unless score #ph hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:36,c:3}
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
