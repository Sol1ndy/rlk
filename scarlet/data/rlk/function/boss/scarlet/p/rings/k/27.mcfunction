# RINGS pattern tick 27
function rlk:mboss/mv/turn {max:10}
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^-0.029 ^2.994 ^0.242 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5141f,1.0035f,0.1525f],left_rotation:[-0.6143f,-0.5483f,0.3741f,0.4266f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16762098]}}}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_21] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_21] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_22] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_22] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_23] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_23] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_24] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_24] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_25] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_26] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_26] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfuh","rlk_hr_tr_rings0_29","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.1835f,1.0033f,0.2841f],left_rotation:[0.0965f,-0.7821f,-0.0684f,0.6119f],scale:[0f,0.5f,1.8662f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfuh","rlk_hr_tr_rings0_29","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0296f,1.0031f,0.3221f],left_rotation:[0.0985f,-0.7818f,-0.07f,0.6117f],scale:[0f,0.5f,2.0246f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfu","rlk_hr_tr_rings0_29","rlk_hr_tr_i2"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.1359f,1.0031f,0.3629f],left_rotation:[0.1001f,-0.7816f,-0.0712f,0.6115f],scale:[0f,0.5f,2.1949f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfu","rlk_hr_tr_rings0_29","rlk_hr_tr_i3"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.2953f,1.0029f,0.4022f],left_rotation:[0.1014f,-0.7815f,-0.0722f,0.6114f],scale:[0f,0.5f,2.3589f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
scoreboard players set #sw_o hr 1
