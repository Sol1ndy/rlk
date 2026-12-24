# A4 pattern tick 20
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/dive_impact {r:26}
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ positioned ~ 201 ~ run function rlk:field/reeds/cut_2
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] run function rlk:boss/scarlet/fx/snd/a4_impact
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0414f,0.6081f,0.7015f],left_rotation:[0.147f,0f,0.0002f,0.9891f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16762098]}}}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_12] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_13] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_15] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_17] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_18] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a4_19,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:34,c:1}
execute unless score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:34,c:3}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
execute at @s rotated as @s rotated ~ 0 positioned ^0.041 ^0.56 ^0.859 run function rlk:boss/scarlet/core/sw/rib
