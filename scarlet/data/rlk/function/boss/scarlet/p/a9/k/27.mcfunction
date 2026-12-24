# A9 pattern tick 27
function rlk:mboss/grp_new
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 201 ~ run function rlk:mboss/hz/line with storage rlk:hr core.dash
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a9
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:40,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a9
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3225f,0.6617f,0.546f],left_rotation:[-0.1591f,-0.0862f,-0.689f,-0.7018f],scale:[0.44f,0.44f,3.2523f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1174f,0.7561f,0.3848f],left_rotation:[0.0524f,-0.4027f,0.0112f,0.9138f],scale:[0.5893f,0.5f,3.4632f],right_rotation:[0f,0.0055f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1612f,0.7493f,0.338f],left_rotation:[0.0529f,-0.3296f,0.0076f,0.9426f],scale:[0.5948f,0.5f,3.4951f],right_rotation:[0f,0.0045f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1902f,0.7419f,0.2952f],left_rotation:[0.0532f,-0.2544f,0.0041f,0.9656f],scale:[0.5991f,0.5f,3.5208f],right_rotation:[0f,0.0034f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2062f,0.7337f,0.2608f],left_rotation:[0.0532f,-0.1777f,0.0007f,0.9826f],scale:[0.6024f,0.5f,3.5397f],right_rotation:[0f,0.0023f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2127f,0.7247f,0.2383f],left_rotation:[0.053f,-0.0999f,-0.0028f,0.9936f],scale:[0.6043f,0.5f,3.5513f],right_rotation:[0f,0.0011f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2137f,0.715f,0.2302f],left_rotation:[0.0526f,-0.0214f,-0.0062f,0.9984f],scale:[0.605f,0.5f,3.5553f],right_rotation:[0f,-0.0001f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i6] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.214f,0.7084f,0.2378f],left_rotation:[0.052f,0.0572f,-0.0096f,0.997f],scale:[0.6043f,0.5f,3.5516f],right_rotation:[0f,-0.0013f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i7] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2184f,0.701f,0.2602f],left_rotation:[0.0512f,0.1355f,-0.0129f,0.9894f],scale:[0.6024f,0.5f,3.5403f],right_rotation:[0f,-0.0025f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a9","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfuh","rlk_hr_tr_a9_29","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.3484f,0.7207f,0.2385f],left_rotation:[0.0741f,0.678f,0.0284f,0.7307f],scale:[0f,0.5f,3.4359f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a9","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfuh","rlk_hr_tr_a9_29","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.6752f,0.6998f,0.2616f],left_rotation:[0.0734f,0.6781f,0.0277f,0.7308f],scale:[0f,0.5f,3.1077f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a9","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfu","rlk_hr_tr_a9_29","rlk_hr_tr_i2"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[1.058f,0.6749f,0.2886f],left_rotation:[0.0729f,0.6782f,0.0271f,0.7308f],scale:[0f,0.5f,2.7232f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a9","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfu","rlk_hr_tr_a9_29","rlk_hr_tr_i3"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[1.4345f,0.6505f,0.3152f],left_rotation:[0.0726f,0.6782f,0.0268f,0.7308f],scale:[0f,0.5f,2.3452f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v0"}}}
scoreboard players set #sw_o hr 1
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
execute at @s rotated as @s rotated ~ 0 positioned ^0.379 ^0.644 ^0.7 run function rlk:boss/scarlet/core/sw/rib
