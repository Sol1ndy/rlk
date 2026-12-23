# RINGS pattern tick 37
function rlk:mboss/mv/turn {max:10}
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute if score #ph hr matches 1 run function rlk:boss/scarlet/fx/follow_on
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^0.08 ^3.005 ^0.242 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute if score #ph hr matches 1 run function rlk:boss/scarlet/fx/follow_off
execute if score #ph hr matches 1 at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute if score #ph hr matches 7 run function rlk:boss/scarlet/fx/follow_on
execute if score #ph hr matches 7 at @s rotated as @s rotated ~ 0 positioned ^0.08 ^3.005 ^0.242 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute if score #ph hr matches 7 run function rlk:boss/scarlet/fx/follow_off
execute if score #ph hr matches 7 at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8596f,0.9532f,-0.0248f],left_rotation:[-0.6094f,0.5542f,-0.3821f,0.4189f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_29]
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_30] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_30] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_31] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_32] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_33] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_34] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_35] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_36] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_37,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0578f,0.9028f,0.3359f],left_rotation:[0.0453f,0.8062f,0.0767f,0.5849f],scale:[0.365f,0.34f,2.5392f],right_rotation:[0f,-0.0191f,0f,0.9998f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_rings0_39","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.2176f,0.987f,0.2117f],left_rotation:[0.0251f,0.7876f,0.0086f,0.6156f],scale:[0f,0.34f,2.2617f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_rings0_39","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.1106f,0.9869f,0.2385f],left_rotation:[0.0303f,0.7874f,0.0126f,0.6155f],scale:[0f,0.34f,2.3722f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_rings0_39","rlk_hr_tr_i2"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.0371f,0.9862f,0.2569f],left_rotation:[0.0359f,0.7872f,0.017f,0.6154f],scale:[0f,0.34f,2.4479f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
scoreboard players set #sw_o hr 1
