# repel: the timeline at #sq 62 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.2 ^1 run playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 0.7 1.4 0.23
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_54]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_rc1_55]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rc2_61,tag=rlk_hr_trq,tag=rlk_hr_trsu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rc2_62,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.532f,1.1177f,-0.1413f],left_rotation:[-0.0001f,-0.7061f,-0.0098f,0.708f],scale:[0.2285f,0.34f,2.1012f],right_rotation:[0f,0.0169f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rc2_62,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.6012f,1.1153f,-0.0588f],left_rotation:[0.0006f,-0.681f,-0.0096f,0.7322f],scale:[0.2331f,0.34f,2.1009f],right_rotation:[0f,0.0148f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rc2_62,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.6675f,1.113f,0.0239f],left_rotation:[0.0013f,-0.655f,-0.0094f,0.7555f],scale:[0.2371f,0.34f,2.1007f],right_rotation:[0f,0.0126f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rc2_62,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.7309f,1.1106f,0.107f],left_rotation:[0.002f,-0.6283f,-0.0091f,0.7779f],scale:[0.2404f,0.34f,2.1004f],right_rotation:[0f,0.0103f,0f,0.9999f]}}
