# KCUT pattern tick 21
function rlk:mboss/grp_new
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 201 ~ run function rlk:mboss/hz/line with storage rlk:hr core.dash
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/kcut
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated ~0 0 positioned ^ ^ ^-6 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:120,w:16,tell:1,dmg:61}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/kcut
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated ~55 0 positioned ^ ^ ^-6 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:120,w:16,tell:1,dmg:61}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/kcut
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated ~-55 0 positioned ^ ^ ^-6 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:120,w:16,tell:1,dmg:61}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/kcut
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.1584f,0.5596f,0.5291f],left_rotation:[-0.4156f,0.3954f,0.5721f,-0.5862f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_18] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_18] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_19] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1066f,0.5805f,0.3828f],left_rotation:[0.049f,0.0634f,-0.0203f,0.9966f],scale:[0.4788f,0.34f,1.7967f],right_rotation:[0f,-0.0056f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1064f,0.5775f,0.3607f],left_rotation:[0.0457f,-0.06f,-0.0186f,0.997f],scale:[0.4817f,0.34f,1.8075f],right_rotation:[0f,-0.0014f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1052f,0.5769f,0.3651f],left_rotation:[0.042f,-0.1825f,-0.0166f,0.9822f],scale:[0.4811f,0.34f,1.8053f],right_rotation:[0f,0.0029f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0909f,0.5755f,0.392f],left_rotation:[0.038f,-0.3023f,-0.0143f,0.9524f],scale:[0.477f,0.34f,1.7904f],right_rotation:[0f,0.0071f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0542f,0.5739f,0.4327f],left_rotation:[0.0335f,-0.4173f,-0.0116f,0.9081f],scale:[0.4697f,0.34f,1.7634f],right_rotation:[0f,0.0111f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcut_21,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0085f,0.5728f,0.475f],left_rotation:[0.0288f,-0.5259f,-0.0085f,0.85f],scale:[0.4596f,0.34f,1.7262f],right_rotation:[0f,0.0145f,0f,0.9999f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_kcut","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_kcut_23","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.1129f,0.6934f,0.4337f],left_rotation:[-0.2501f,-0.7817f,-0.0578f,0.5683f],scale:[0f,0.34f,1.7792f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y1"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_kcut","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsr","rlk_hr_tr_kcut_23","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0922f,0.6574f,0.4605f],left_rotation:[-0.4824f,-0.6641f,0.1231f,0.5578f],scale:[0f,0.34f,1.8171f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_y1"}}}
scoreboard players set #sw_o hr 1
execute at @s rotated as @s rotated ~ 0 positioned ^-0.313 ^0.554 ^0.585 run function rlk:boss/scarlet/core/sw/rib
