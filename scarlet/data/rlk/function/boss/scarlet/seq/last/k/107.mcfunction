# last: the timeline at #sq 107 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.7 run function rlk:mboss/mv/glide {t:1}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^19.5 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.6 ^1 ^6.7 run playsound minecraft:block.azalea_leaves.break hostile @a[tag=player] ~ ~ ~ 0.9 0.8 0.3
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1.6 ^1.9 ^2.2 run function rlk:boss/scarlet/fx/p/petals_drift
