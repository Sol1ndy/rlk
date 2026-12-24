# RINGS pattern tick 37
function rlk:mboss/mv/turn {max:10}
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute if score #ph hr matches 1 run function rlk:boss/scarlet/fx/follow_on
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^0.08 ^2.952 ^0.311 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute if score #ph hr matches 1 run function rlk:boss/scarlet/fx/follow_off
execute if score #ph hr matches 1 at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute if score #ph hr matches 7 run function rlk:boss/scarlet/fx/follow_on
execute if score #ph hr matches 7 at @s rotated as @s rotated ~ 0 positioned ^0.08 ^2.952 ^0.311 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute if score #ph hr matches 7 run function rlk:boss/scarlet/fx/follow_off
execute if score #ph hr matches 7 at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.858f,0.9029f,-0.0247f],left_rotation:[-0.612f,0.5511f,-0.3779f,0.423f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16762098]}}}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_29] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_30] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_30] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_31] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_31] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_32] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_32] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_33] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_33] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_34] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_34] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_35] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_35] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_36] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_36] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfuh","rlk_hr_tr_rings0_39","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.2103f,0.9846f,0.2121f],left_rotation:[0.0031f,0.788f,0f,0.6157f],scale:[0f,0.5f,2.2665f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfuh","rlk_hr_tr_rings0_39","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.0792f,0.9831f,0.2449f],left_rotation:[0.005f,0.788f,0.0014f,0.6157f],scale:[0f,0.5f,2.4018f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfu","rlk_hr_tr_rings0_39","rlk_hr_tr_i2"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0642f,0.9817f,0.2808f],left_rotation:[0.0071f,0.788f,0.003f,0.6157f],scale:[0f,0.5f,2.5497f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfu","rlk_hr_tr_rings0_39","rlk_hr_tr_i3"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.2044f,0.9803f,0.3158f],left_rotation:[0.0093f,0.788f,0.0048f,0.6156f],scale:[0f,0.5f,2.6942f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
scoreboard players set #sw_o hr 1
