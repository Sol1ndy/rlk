# D4 pattern tick 44
execute at @s run function rlk:boss/scarlet/fx/snd/a3_h4
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.1883f,0.806f,0.7468f],left_rotation:[0.1744f,0.0733f,-0.1291f,0.9734f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_41,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_41,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_42,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_42,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_42,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_44,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0074f,1.0694f,0.1677f],left_rotation:[0.0612f,0.0274f,0.7409f,0.6683f],scale:[0.3466f,0.5f,2.5299f],right_rotation:[0f,-0.0451f,0f,0.999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_44,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0624f,1.0495f,0.1446f],left_rotation:[0.094f,-0.0213f,0.7245f,0.6825f],scale:[0.3391f,0.5f,2.3716f],right_rotation:[0f,-0.0324f,0f,0.9995f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_44,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1079f,1.0391f,0.1431f],left_rotation:[0.1341f,-0.0758f,0.732f,0.6637f],scale:[0.3448f,0.5f,2.2709f],right_rotation:[0f,-0.0117f,0f,0.9999f]}}
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:41,c:1}
execute unless score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:41,c:3}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
