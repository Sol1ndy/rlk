# last: the timeline at #sq 122 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.79 ^1.51 ^4.35 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_hold
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.28 ^1.03 ^3.4 run playsound minecraft:block.bamboo_wood.place hostile @a[tag=player] ~ ~ ~ 1.2 1 0.4
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.28 ^1.03 ^3.4 run playsound minecraft:item.armor.equip_leather hostile @a[tag=player] ~ ~ ~ 0.8 1.1 0.27
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[1.9857f,1.4600f,-0.3958f],left_rotation:[-0.10542f,-0.02920f,0.99329f,0.03745f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[1.9857f,1.4600f,-0.3958f],left_rotation:[0.10542f,0.02920f,-0.99329f,-0.03745f]}}
