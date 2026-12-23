# MX pattern tick 21
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^-0.514 ^2.824 ^0.241 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_mxb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6111f,0.8955f,0.2327f],left_rotation:[-0.4469f,-0.7311f,0.1282f,0.4994f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_13]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_15] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_16] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_17] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_18] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mx_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_mx","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_mx_23","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.2121f,0.8695f,0.3445f],left_rotation:[0.0202f,-0.8263f,-0.1392f,0.5454f],scale:[0f,0.34f,1.9188f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_mx","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_mx_23","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0738f,0.8361f,0.3983f],left_rotation:[-0.0484f,-0.8251f,-0.0934f,0.555f],scale:[0f,0.34f,2.0715f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}}
scoreboard players set #sw_o hr 1
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_mxr0r14] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_v2"}}
