# A8 pattern tick 147.
function rlk:boss/scarlet/g/st/side
function rlk:boss/scarlet/rig/play/g_drop
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.95 ~ run function rlk:boss/scarlet/fx/p/ghost_flash
execute at @s run function rlk:boss/scarlet/fx/snd/g_flash
function rlk:boss/scarlet/g/cut/make {s:163,t:16,dmg:37,kb:0,n:1}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b125] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5097f,0.7216f,0.0479f],left_rotation:[-0.4584f,-0.6986f,0.4047f,0.3715f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_137,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_137,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_140,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_140,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_142,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_142,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_143,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_143,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_145] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
function rlk:boss/scarlet/rig/look/form/fade1
