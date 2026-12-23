# Q pattern tick 94
execute if score #q_hit hr matches 1 run scoreboard players set #hzEl mb 0
execute if score #q_hit hr matches 1 run scoreboard players set #hzKB mb 3
execute if score #q_hit hr matches 1 run scoreboard players set #hzKBDir mb 2
execute if score #q_hit hr matches 1 run scoreboard players set #hzSfx mb 0
execute if score #q_hit hr matches 1 run scoreboard players set #hzQuiet mb 1
execute if score #q_hit hr matches 1 run scoreboard players set #hzNoParry mb 1
execute if score #q_hit hr matches 1 run scoreboard players set #hzStr mb 2
execute if score #q_hit hr matches 1 at @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] rotated as @s positioned ~ 201 ~ run function rlk:mboss/hz/disc {r:24,tell:1,dmg:54}
execute if score #q_hit hr matches 1 as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/q
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.0094f,1.3033f,0.8845f],left_rotation:[-0.2756f,0f,0f,-0.9613f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_92] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v4"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_93,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_v1"}}
execute if score #q_hit hr matches 1 run item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_93,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_v1"}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1469f,1.579f,0.2638f],left_rotation:[-0.1053f,0.1775f,0.6104f,0.7648f],scale:[0.4936f,0.34f,2.1265f],right_rotation:[0f,-0.0056f,0f,1f]}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1096f,1.5801f,0.2519f],left_rotation:[-0.0321f,0.0999f,0.618f,0.7792f],scale:[0.4955f,0.34f,2.134f],right_rotation:[0f,0.0011f,0f,1f]}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0771f,1.5877f,0.2879f],left_rotation:[0.0415f,0.0213f,0.6179f,0.7848f],scale:[0.4915f,0.34f,2.1174f],right_rotation:[0f,0.0077f,0f,1f]}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0425f,1.5827f,0.3711f],left_rotation:[0.1147f,-0.0573f,0.6103f,0.7817f],scale:[0.4821f,0.34f,2.0775f],right_rotation:[0f,0.0143f,0f,0.9999f]}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_94,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0062f,1.5462f,0.4915f],left_rotation:[0.1869f,-0.135f,0.5953f,0.7697f],scale:[0.4675f,0.34f,2.0162f],right_rotation:[0f,0.0206f,0f,0.9998f]}}
