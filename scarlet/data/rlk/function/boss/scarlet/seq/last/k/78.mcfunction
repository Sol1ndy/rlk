# last: the timeline at #sq 78 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.14 ^0 ^3.1 run function rlk:mboss/mv/glide {t:1}
execute positioned ~ ~1.1 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/blue_streak {n:1}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.94 ^1 ^1.88 run playsound minecraft:item.spear.lunge_3 hostile @a[tag=player] ~ ~ ~ 1 0.9 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.94 ^1 ^1.88 run playsound minecraft:entity.breeze.wind_burst hostile @a[tag=player] ~ ~ ~ 0.8 1.1 0.27
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.8096f,1.0000f,-0.3846f],left_rotation:[0.54953f,-0.44500f,-0.44500f,-0.54953f]}}
