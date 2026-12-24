# last: the timeline at #sq 109 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^25.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.6 ^1 ^9.3 run playsound minecraft:block.azalea_leaves.break hostile @a[tag=player] ~ ~ ~ 0.9 0.8 0.3
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-2.0071f,1.1300f,-0.1154f],left_rotation:[0.67791f,-0.29194f,-0.50401f,-0.44853f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-2.0071f,1.1300f,-0.1154f],left_rotation:[-0.67791f,0.29194f,0.50401f,0.44853f]}}
