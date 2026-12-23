# A3 pattern tick 56
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/line {len:50,w:18,tell:1,dmg:31}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a3
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0951f,1.0466f,0.84f],left_rotation:[-0.0175f,0f,0f,0.9998f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_55] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0479f,1.0533f,0.4174f],left_rotation:[-0.2903f,-0.283f,-0.6379f,0.6547f],scale:[0.4926f,0.34f,1.989f],right_rotation:[0f,0.01f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0617f,1.0228f,0.3821f],left_rotation:[-0.2077f,0.2131f,0.6837f,0.6664f],scale:[0.4984f,0.34f,2.0119f],right_rotation:[0f,-0.0036f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0755f,1.0213f,0.3794f],left_rotation:[-0.1296f,0.133f,0.7037f,0.6858f],scale:[0.4988f,0.34f,2.0134f],right_rotation:[0f,0.0028f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0892f,1.0319f,0.4186f],left_rotation:[-0.0498f,0.0512f,0.7144f,0.6961f],scale:[0.4937f,0.34f,1.9935f],right_rotation:[0f,0.0091f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a3","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_a3_58","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.0496f,1.2276f,0.0312f],left_rotation:[0.1996f,0.1015f,-0.0959f,0.9699f],scale:[0f,0.34f,2.4978f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a3","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_a3_58","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.0493f,1.2288f,0.0337f],left_rotation:[0.2056f,0.0889f,-0.0354f,0.9739f],scale:[0f,0.34f,2.4965f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}}
scoreboard players set #sw_o hr 1
