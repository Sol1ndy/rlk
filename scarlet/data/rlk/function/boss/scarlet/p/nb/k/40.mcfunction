# NB pattern tick 40
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s rotated ~0 0 positioned ~ ~0.6 ~ run function rlk:boss/scarlet/fx/p/qi_beam {len:160}
execute at @s run function rlk:boss/scarlet/fx/snd/g_sweep
execute at @s positioned ~ 201 ~ run function rlk:mboss/mv/glide {t:6}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0835f,0.9986f,0.6898f],left_rotation:[-0.279f,0f,-0.0001f,-0.9603f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0367f,1.3426f,0.1693f],left_rotation:[0.0628f,-0.0591f,0.6843f,0.724f],scale:[0.6252f,0.34f,2.227f],right_rotation:[0f,-0.0118f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_40,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0713f,1.3562f,0.1268f],left_rotation:[0.1576f,-0.149f,0.6708f,0.7093f],scale:[0.6317f,0.34f,2.2486f],right_rotation:[0f,-0.0001f,0f,1f]}}
