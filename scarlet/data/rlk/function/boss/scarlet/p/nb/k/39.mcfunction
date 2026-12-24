# NB pattern tick 39
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 0
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s rotated ~0 0 positioned ^ ^ ^-8 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:160,w:30,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/nb
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0185f,1.3075f,0.8354f],left_rotation:[0.0262f,0f,0f,0.9997f],scale:[0.44f,0.44f,2.4657f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_29,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_29,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_32,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_33]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0582f,1.2777f,0.1456f],left_rotation:[-0.251f,-0.2586f,-0.6688f,0.6502f],scale:[0.4319f,0.5f,2.7322f],right_rotation:[0f,-0.0682f,0f,0.9977f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0448f,1.2765f,0.1441f],left_rotation:[-0.2133f,0.2076f,0.6662f,0.6838f],scale:[0.4754f,0.5f,2.9521f],right_rotation:[0f,0.0276f,0f,0.9996f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0314f,1.2883f,0.1636f],left_rotation:[-0.1652f,0.161f,0.6792f,0.6967f],scale:[0.4858f,0.5f,3.0064f],right_rotation:[0f,0.0033f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.018f,1.3063f,0.2068f],left_rotation:[-0.1128f,0.1099f,0.6893f,0.7072f],scale:[0.482f,0.5f,2.9832f],right_rotation:[0f,0.0055f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0046f,1.3232f,0.2747f],left_rotation:[-0.0598f,0.0582f,0.6954f,0.7137f],scale:[0.4763f,0.5f,2.9484f],right_rotation:[0f,0.0077f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0088f,1.3321f,0.3657f],left_rotation:[-0.0065f,0.0063f,0.6977f,0.7164f],scale:[0.4689f,0.5f,2.903f],right_rotation:[0f,0.0098f,0f,1f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
