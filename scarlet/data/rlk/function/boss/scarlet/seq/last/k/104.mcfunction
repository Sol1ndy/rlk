# last: the timeline at #sq 104 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.05 ^0 ^4.15 run function rlk:mboss/mv/glide {t:1}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.05 ^3.3 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_gust
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^10.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.6 ^1 ^2.8 run playsound minecraft:block.azalea_leaves.break hostile @a[tag=player] ~ ~ ~ 0.9 0.8 0.3
execute positioned ~ ~0.05 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/kick_dust {r:8}
