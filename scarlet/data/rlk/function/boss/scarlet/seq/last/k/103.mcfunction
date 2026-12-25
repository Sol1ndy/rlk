# last: the timeline at #sq 103 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_half
posteffect remove @a[tag=player,limit=1] rlk:air_red
posteffect remove @a[tag=player,limit=1] rlk:last_ink
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:air_red
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.07 ^0 ^3.7 run function rlk:mboss/mv/glide {t:1}
function rlk:view/moon/set {x:837.47d,y:213.25d,z:14.26d,s:2.528}
execute positioned 837.47 213.25 14.26 rotated -115.81 0.00 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 837.47 213.25 14.26 rotated -115.81 0.00 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.1 ^0.05 ^1.7 rotated ~ 0 run function rlk:boss/scarlet/fx/p/dust_ring {r:16}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.17 ^1.05 ^1.92 run playsound minecraft:entity.breeze.wind_burst hostile @a[tag=player] ~ ~ ~ 1 0.6 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.17 ^1.05 ^1.92 run playsound minecraft:entity.lightning_bolt.thunder hostile @a[tag=player] ~ ~ ~ 0.25 0.7 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.05 ^1.5 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_gust
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^7.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.6 ^1 ^1.5 run playsound minecraft:block.azalea_leaves.break hostile @a[tag=player] ~ ~ ~ 0.9 0.8 0.3
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-2.0561f,1.0856f,-0.1138f],left_rotation:[0.68154f,-0.28781f,-0.51137f,-0.43723f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:0,transformation:{translation:[-2.0561f,1.0856f,-0.1138f],left_rotation:[-0.68154f,0.28781f,0.51137f,0.43723f]}}
