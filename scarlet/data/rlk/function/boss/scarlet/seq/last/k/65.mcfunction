# last: the timeline at #sq 65 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.24 ^1.21 ^0.3 run playsound minecraft:item.trident.throw hostile @a[tag=player] ~ ~ ~ 0.3 1.5 0.1
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.8864f,1.6690f,-0.6247f],left_rotation:[-0.10216f,0.03388f,0.99395f,-0.02167f]}}
