# last: the timeline at #sq 108 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^22.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.6 ^1 ^8 run playsound minecraft:block.azalea_leaves.break hostile @a[tag=player] ~ ~ ~ 0.9 0.8 0.3
execute positioned ~ ~0.05 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/kick_dust {r:8}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-2.0398f,1.1037f,-0.1156f],left_rotation:[0.68154f,-0.28781f,-0.51137f,-0.43723f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-2.0398f,1.1037f,-0.1156f],left_rotation:[-0.68154f,0.28781f,0.51137f,0.43723f]}}
