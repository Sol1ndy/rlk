# NB pattern tick 39
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 0
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s rotated ~0 0 positioned ^ ^ ^-8 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:160,w:30,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/nb
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0185f,1.3075f,0.8354f],left_rotation:[0.0262f,0f,0f,0.9997f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_31]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trsu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0474f,1.2767f,0.1445f],left_rotation:[-0.256f,0.2471f,0.649f,0.6725f],scale:[0.5221f,0.34f,2.1481f],right_rotation:[0f,-0.0016f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0283f,1.2858f,0.1573f],left_rotation:[-0.1783f,0.1719f,0.6727f,0.6972f],scale:[0.5201f,0.34f,2.1404f],right_rotation:[0f,0.0059f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0092f,1.3128f,0.2222f],left_rotation:[-0.0983f,0.0946f,0.6877f,0.7131f],scale:[0.5115f,0.34f,2.1061f],right_rotation:[0f,0.0134f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0099f,1.3334f,0.3418f],left_rotation:[-0.017f,0.0161f,0.6936f,0.72f],scale:[0.4965f,0.34f,2.0467f],right_rotation:[0f,0.0207f,0f,0.9998f]}}
