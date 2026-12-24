# last: the timeline at #sq 105 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.03 ^0 ^4.45 run function rlk:mboss/mv/glide {t:1}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.05 ^5.1 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_gust
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^13.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.6 ^1 ^4.1 run playsound minecraft:block.azalea_leaves.break hostile @a[tag=player] ~ ~ ~ 0.9 0.8 0.3
