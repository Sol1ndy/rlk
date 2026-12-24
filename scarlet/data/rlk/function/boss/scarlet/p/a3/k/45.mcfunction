# A3 pattern tick 45
execute at @s run function rlk:boss/scarlet/fx/snd/a3_h3
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3985f,1.6542f,0.3826f],left_rotation:[0f,-0.6088f,-0.7934f,0f],scale:[0.44f,0.44f,1.8691f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_41] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trkqu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_43,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_43,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3272f,1.1369f,0.2271f],left_rotation:[-0.2824f,0.2714f,0.6376f,0.6634f],scale:[0.4803f,0.5f,3.0613f],right_rotation:[0f,0.0004f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3427f,1.141f,0.2304f],left_rotation:[-0.3278f,0.3148f,0.6171f,0.6424f],scale:[0.473f,0.5f,3.0175f],right_rotation:[0f,0.0143f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3582f,1.1629f,0.2437f],left_rotation:[-0.3694f,0.3534f,0.5946f,0.6206f],scale:[0.4389f,0.5f,2.8343f],right_rotation:[0f,0.0528f,0f,0.9986f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3738f,1.2045f,0.2613f],left_rotation:[-0.4125f,0.3922f,0.5672f,0.5953f],scale:[0.3848f,0.5f,2.5083f],right_rotation:[0f,0.0696f,0f,0.9976f]}}
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:37,c:1}
execute unless score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:37,c:3}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
