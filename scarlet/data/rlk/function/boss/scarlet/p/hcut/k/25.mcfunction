# HCUT pattern tick 25
function rlk:mboss/grp_new
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 201 ~ run function rlk:mboss/hz/line with storage rlk:hr core.dash
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/hcut
scoreboard players operation #hzGrp mb = #mbGrp mb
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 3
scoreboard players set #hzKBDir mb 2
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 1
scoreboard players set #hzStr mb 1
execute at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:45,tell:1,dmg:54}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/hcut
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0079f,0.5199f,0.6106f],left_rotation:[-0.0739f,-0.0123f,0.7032f,-0.707f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_23] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_24] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0819f,0.6342f,0.1752f],left_rotation:[0.0721f,0.4515f,-0.0287f,0.8889f],scale:[0.4878f,0.34f,1.9878f],right_rotation:[0f,-0.0128f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0297f,0.6251f,0.1276f],left_rotation:[0.0699f,0.3465f,-0.0238f,0.9351f],scale:[0.4965f,0.34f,2.0226f],right_rotation:[0f,-0.0064f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0144f,0.6122f,0.1061f],left_rotation:[0.0677f,0.2369f,-0.0189f,0.969f],scale:[0.4996f,0.34f,2.0355f],right_rotation:[0f,0.0001f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0208f,0.5961f,0.1243f],left_rotation:[0.0653f,0.1241f,-0.0137f,0.99f],scale:[0.4971f,0.34f,2.0259f],right_rotation:[0f,0.0065f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcut_25,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0293f,0.5774f,0.1877f],left_rotation:[0.063f,0.0096f,-0.0083f,0.9979f],scale:[0.489f,0.34f,1.9942f],right_rotation:[0f,0.0129f,0f,0.9999f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_hcut","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_hcut_27","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0893f,0.5853f,0.4252f],left_rotation:[0.0647f,-0.5847f,-0.015f,0.8085f],scale:[0f,0.34f,1.8678f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_hcut","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_hcut_27","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.1103f,0.5853f,0.432f],left_rotation:[0.0593f,-0.5853f,-0.0075f,0.8086f],scale:[0f,0.34f,1.846f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_hcut","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_hcut_27","rlk_hr_tr_i2"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.1474f,0.584f,0.4439f],left_rotation:[0.0531f,-0.5859f,0.0011f,0.8087f],scale:[0f,0.34f,1.8073f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_y0"}}}
scoreboard players set #sw_o hr 1
execute at @s rotated as @s rotated ~ 0 positioned ^-0.022 ^0.5 ^0.774 run function rlk:boss/scarlet/core/sw/rib
