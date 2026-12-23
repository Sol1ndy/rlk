# A3 pattern tick 44
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:40,a:50,tell:1,dmg:31}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/a3
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3284f,1.4654f,0.5926f],left_rotation:[0f,-0.3584f,-0.9336f,0f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_41] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trf] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trq] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_43] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2409f,1.255f,0.3928f],left_rotation:[-0.1085f,-0.0774f,0.5086f,0.8506f],scale:[0.554f,0.34f,1.9399f],right_rotation:[0f,0.0193f,0f,0.9998f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2771f,1.2259f,0.3132f],left_rotation:[-0.1829f,0.0395f,0.5322f,0.8257f],scale:[0.5661f,0.34f,1.9782f],right_rotation:[0f,0.0111f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3129f,1.2031f,0.2947f],left_rotation:[-0.2565f,0.1536f,0.5443f,0.7838f],scale:[0.5691f,0.34f,1.9844f],right_rotation:[0f,0.0028f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a3","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trst","rlk_hr_tr_a3_46","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.3866f,1.2908f,0.2864f],left_rotation:[-0.4103f,0.4497f,0.5861f,0.5347f],scale:[0f,0.34f,1.976f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}}
scoreboard players set #sw_o hr 1
