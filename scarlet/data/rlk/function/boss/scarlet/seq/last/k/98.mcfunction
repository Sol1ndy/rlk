# last: the timeline at #sq 98 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.61 ^1.27 ^1.1 run playsound minecraft:block.bell.use hostile @a[tag=player] ~ ~ ~ 0.6 0.5 0.2
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^-1.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.9 ^0 ^5.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.9 ^0 ^3.5 run function rlk:field/reeds/mow
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-2.0407f,1.1642f,-1.1454f],left_rotation:[0.59846f,-0.41362f,-0.53122f,-0.43424f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-2.0407f,1.1642f,-1.1454f],left_rotation:[-0.59846f,0.41362f,0.53122f,0.43424f]}}
