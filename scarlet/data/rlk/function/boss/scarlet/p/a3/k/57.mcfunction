# A3 pattern tick 57
execute at @s run function rlk:boss/scarlet/fx/snd/a3_h4
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.1906f,0.857f,0.8366f],left_rotation:[0.2196f,0.0442f,0.1681f,0.96f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_55,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_55,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_57,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3517f,1.0584f,0.4169f],left_rotation:[-0.0744f,-0.0651f,0.8548f,0.5095f],scale:[0.4607f,0.5f,2.5252f],right_rotation:[0f,-0.0682f,0f,0.9977f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_57,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2235f,1.0492f,0.4242f],left_rotation:[0.0223f,-0.0938f,0.8826f,0.4602f],scale:[0.4326f,0.5f,2.2319f],right_rotation:[0f,-0.0555f,0f,0.9985f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_57,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1429f,1.034f,0.4577f],left_rotation:[0.1263f,-0.1264f,0.8681f,0.463f],scale:[0.3836f,0.5f,2.0466f],right_rotation:[0f,-0.0179f,0f,0.9998f]}}
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:41,c:1}
execute unless score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:41,c:3}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
