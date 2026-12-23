# D4 pattern tick 33
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzSfx mb 0
scoreboard players set #hzQuiet mb 1
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:42,a:35,tell:1,dmg:31}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/d4
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4622f,1.5939f,0.4313f],left_rotation:[0f,-0.3746f,-0.9272f,0f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_31] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_32] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_33,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3782f,1.1728f,0.0411f],left_rotation:[-0.1641f,-0.0753f,0.5047f,0.8442f],scale:[0.593f,0.34f,2.2318f],right_rotation:[0f,0.0225f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_33,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4233f,1.125f,-0.0681f],left_rotation:[-0.2302f,0.0319f,0.4952f,0.8371f],scale:[0.61f,0.34f,2.291f],right_rotation:[0f,0.0114f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_33,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4523f,1.0942f,-0.0933f],left_rotation:[-0.2943f,0.1375f,0.4774f,0.8164f],scale:[0.6153f,0.34f,2.3079f],right_rotation:[0f,0.0004f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_d4","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trst","rlk_hr_tr_d4_35","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.4601f,1.7053f,0.3938f],left_rotation:[-0.5191f,0.3437f,0.3246f,0.7121f],scale:[0f,0.34f,1.4836f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_d4","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trst","rlk_hr_tr_d4_35","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.4608f,1.7224f,0.4028f],left_rotation:[-0.576f,0.2361f,0.1799f,0.7616f],scale:[0f,0.34f,1.4657f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p3"}}}
scoreboard players set #sw_o hr 1
