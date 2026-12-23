# A9 pattern tick 27
function rlk:mboss/grp_new
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 201 ~ run function rlk:mboss/hz/line with storage rlk:hr core.dash
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a9
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:40,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a9
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3225f,0.6617f,0.546f],left_rotation:[-0.1591f,-0.0862f,-0.689f,-0.7018f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_26] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1333f,0.7508f,0.3723f],left_rotation:[0.0565f,-0.3845f,0.001f,0.9214f],scale:[0.4964f,0.34f,1.8185f],right_rotation:[0f,0.0168f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1887f,0.7405f,0.3004f],left_rotation:[0.0556f,-0.2644f,-0.0038f,0.9628f],scale:[0.5089f,0.34f,1.8631f],right_rotation:[0f,0.0113f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2108f,0.7284f,0.2489f],left_rotation:[0.0544f,-0.1399f,-0.0083f,0.9886f],scale:[0.5165f,0.34f,1.8907f],right_rotation:[0f,0.0054f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2135f,0.7142f,0.2313f],left_rotation:[0.0529f,-0.013f,-0.0128f,0.9984f],scale:[0.5189f,0.34f,1.8994f],right_rotation:[0f,-0.0007f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_27,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2158f,0.702f,0.253f],left_rotation:[0.0512f,0.1141f,-0.0171f,0.992f],scale:[0.5159f,0.34f,1.8888f],right_rotation:[0f,-0.0069f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a9","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_a9_29","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.2215f,0.7236f,0.229f],left_rotation:[0.0795f,0.6774f,0.0342f,0.7305f],scale:[0f,0.34f,2.0336f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a9","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_a9_29","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.261f,0.7228f,0.232f],left_rotation:[0.0775f,0.6776f,0.0321f,0.7306f],scale:[0f,0.34f,1.9942f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a9","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_a9_29","rlk_hr_tr_i2"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.3145f,0.7211f,0.2359f],left_rotation:[0.0752f,0.6779f,0.0296f,0.7307f],scale:[0f,0.34f,1.9407f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}}
scoreboard players set #sw_o hr 1
execute at @s rotated as @s rotated ~ 0 positioned ^0.379 ^0.644 ^0.7 run function rlk:boss/scarlet/core/sw/rib
