# last: the timeline at #sq 68 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.23 ^1.23 ^0.23 run playsound minecraft:block.bamboo_wood.place hostile @a[tag=player] ~ ~ ~ 1.2 0.8 0.4
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.23 ^1.23 ^0.23 run playsound minecraft:item.armor.equip_leather hostile @a[tag=player] ~ ~ ~ 0.8 1 0.27
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-2.1227f,1.0521f,-0.6435f],left_rotation:[-0.04686f,-0.99266f,-0.03517f,-0.10583f]}}
