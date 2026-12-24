# KCUT pattern tick 21
function rlk:mboss/grp_new
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 201 ~ run function rlk:mboss/hz/line with storage rlk:hr core.dash
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/kcut
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 201.75 ~ run function rlk:boss/scarlet/fx/p/cut_dash_k with storage rlk:hr core.dash
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated ~0 0 positioned ^ ^ ^-6 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:120,w:16,tell:1,dmg:61}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/kcut
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated ~55 0 positioned ^ ^ ^-6 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:120,w:16,tell:1,dmg:61}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/kcut
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated ~-55 0 positioned ^ ^ ^-6 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:120,w:16,tell:1,dmg:61}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/kcut
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.1584f,0.5596f,0.5291f],left_rotation:[-0.4156f,0.3954f,0.5721f,-0.5862f],scale:[0.44f,0.44f,2.4386f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_18] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_18,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_18,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_19] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_19,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_19,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_20,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_20,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.108f,0.5804f,0.3882f],left_rotation:[0.0492f,0.0826f,-0.022f,0.9951f],scale:[0.4672f,0.5f,2.6366f],right_rotation:[0f,-0.0027f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1061f,0.5782f,0.3678f],left_rotation:[0.0473f,0.001f,-0.0206f,0.9987f],scale:[0.4689f,0.5f,2.6467f],right_rotation:[0f,-0.0015f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1068f,0.5791f,0.3592f],left_rotation:[0.0451f,-0.0806f,-0.0192f,0.9955f],scale:[0.4697f,0.5f,2.6511f],right_rotation:[0f,-0.0003f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1061f,0.5794f,0.3622f],left_rotation:[0.0427f,-0.1617f,-0.0176f,0.9858f],scale:[0.4695f,0.5f,2.6496f],right_rotation:[0f,0.001f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1002f,0.5793f,0.3757f],left_rotation:[0.04f,-0.2418f,-0.0159f,0.9694f],scale:[0.4682f,0.5f,2.6424f],right_rotation:[0f,0.0022f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0862f,0.5789f,0.3975f],left_rotation:[0.0372f,-0.3201f,-0.0141f,0.9465f],scale:[0.4659f,0.5f,2.6295f],right_rotation:[0f,0.0034f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i6] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0617f,0.5785f,0.4246f],left_rotation:[0.0342f,-0.3964f,-0.0121f,0.9174f],scale:[0.4626f,0.5f,2.6114f],right_rotation:[0f,0.0045f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i7] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0257f,0.5783f,0.4534f],left_rotation:[0.031f,-0.47f,-0.0099f,0.8821f],scale:[0.4586f,0.5f,2.5884f],right_rotation:[0f,0.0055f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i8] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0219f,0.5784f,0.4801f],left_rotation:[0.0277f,-0.5404f,-0.0077f,0.8409f],scale:[0.4537f,0.5f,2.5613f],right_rotation:[0f,0.0064f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_kcut","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfuh","rlk_hr_tr_kcut_23","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.1242f,0.7096f,0.4295f],left_rotation:[-0.1891f,-0.7987f,-0.1014f,0.5622f],scale:[0f,0.5f,2.6005f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_y0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_kcut","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfu","rlk_hr_tr_kcut_23","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0963f,0.6482f,0.4608f],left_rotation:[-0.3624f,-0.7364f,0.0265f,0.5706f],scale:[0f,0.5f,2.6561f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_kcut","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsr","rlk_hr_trkfr","rlk_hr_tr_kcut_23","rlk_hr_tr_i2"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0968f,0.6569f,0.4649f],left_rotation:[-0.5144f,-0.6396f,0.1504f,0.5511f],scale:[0f,0.5f,2.6515f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y0"}}}
scoreboard players set #sw_o hr 1
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
execute at @s rotated as @s rotated ~ 0 positioned ^-0.313 ^0.554 ^0.585 run function rlk:boss/scarlet/core/sw/rib
