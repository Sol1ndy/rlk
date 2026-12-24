# NB pattern tick 39
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 0
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s rotated ~0 0 positioned ^ ^ ^-8 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:160,w:30,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/nb
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/moon_rise {c:3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0185f,1.3075f,0.8354f],left_rotation:[0.0262f,0f,0f,0.9997f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_29,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_29,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_38,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0602f,1.2776f,0.1458f],left_rotation:[-0.2683f,0.259f,0.6443f,0.6677f],scale:[0.3481f,0.5f,2.1535f],right_rotation:[0f,-0.0018f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0468f,1.2764f,0.1442f],left_rotation:[-0.2177f,0.2101f,0.6619f,0.6858f],scale:[0.3483f,0.5f,2.1544f],right_rotation:[0f,0.0014f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0334f,1.2881f,0.1636f],left_rotation:[-0.1659f,0.16f,0.6757f,0.7003f],scale:[0.3464f,0.5f,2.1432f],right_rotation:[0f,0.0046f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.02f,1.3061f,0.2069f],left_rotation:[-0.1131f,0.109f,0.6856f,0.7108f],scale:[0.3426f,0.5f,2.12f],right_rotation:[0f,0.0078f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0066f,1.3231f,0.2747f],left_rotation:[-0.0597f,0.0575f,0.6916f,0.7175f],scale:[0.3369f,0.5f,2.0853f],right_rotation:[0f,0.0109f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_39,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0068f,1.3319f,0.3657f],left_rotation:[-0.006f,0.0056f,0.6937f,0.7202f],scale:[0.3295f,0.5f,2.04f],right_rotation:[0f,0.014f,0f,0.9999f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
