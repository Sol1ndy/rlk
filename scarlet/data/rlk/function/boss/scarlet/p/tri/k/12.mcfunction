# TRI pattern tick 12
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:60,w:16,tell:2,dmg:31}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/tri
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:12}
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/dash_petals {len:60}
function rlk:boss/scarlet/p/tri/lunge
execute at @s run function rlk:boss/scarlet/fx/snd/lunge
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:60}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4617f,1.1405f,0.8744f],left_rotation:[-0.0174f,0.0262f,0.0005f,0.9995f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_11] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_12,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5127f,1.0324f,0.3613f],left_rotation:[-0.0394f,0.0089f,-0.0443f,0.9982f],scale:[0.3682f,0.34f,1.9238f],right_rotation:[0f,0.199f,0f,0.98f]}}
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
execute at @s rotated as @s rotated ~ 0 positioned ^0.599 ^0.945 ^0.417 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_hr_tr","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_tri","rlk_hr_trt"]}
tag @e[type=minecraft:item_display,tag=rlk_hr_trg] remove rlk_hr_trg
execute at @s rotated as @s rotated ~ 0 positioned ^0.599 ^0.945 ^0.417 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_tri","rlk_hr_tri","rlk_hr_trg","rlk_hr_tr_trir0r12"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.46f,0.46f,0f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p0"}}}
