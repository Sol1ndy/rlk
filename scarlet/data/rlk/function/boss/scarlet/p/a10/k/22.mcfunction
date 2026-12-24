# A10 pattern tick 22
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/burst_radial {r:35}
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201.62 ~ positioned ~ 201 ~ run function rlk:field/reeds/cut_2
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:20}
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] run function rlk:boss/scarlet/fx/snd/a10_impact
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0413f,0.6112f,0.7198f],left_rotation:[0.1481f,0.0001f,0.0006f,0.989f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_19,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_19,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_y3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_20,tag=rlk_hr_trkfth] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanht_y2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_21,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_y1"}}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:36,c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
execute at @s rotated as @s rotated ~ 0 positioned ^0.041 ^0.563 ^0.878 run function rlk:boss/scarlet/core/sw/rib
