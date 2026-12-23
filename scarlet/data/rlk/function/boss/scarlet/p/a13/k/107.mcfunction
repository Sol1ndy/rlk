# A13 pattern tick 107.
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run tp @s ~ ~ ~ ~ 0
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b99] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5045f,0.753f,0.0501f],left_rotation:[-0.5579f,-0.6605f,0.3815f,0.3269f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a13","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_a13_109","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.0427f,0.8797f,0.2351f],left_rotation:[0.2615f,-0.8241f,-0.0733f,0.4971f],scale:[0f,0.34f,2.1121f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}}
scoreboard players set #sw_o hr 1
execute at @s rotated as @s rotated ~ 0 positioned ^-0.646 ^0.73 ^-0.032 run function rlk:boss/scarlet/core/sw/rib
