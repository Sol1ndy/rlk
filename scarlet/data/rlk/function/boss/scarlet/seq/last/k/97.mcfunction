# last: the timeline at #sq 97 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:last_ink
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.1 ^0 ^2.2 run function rlk:mboss/mv/glide {t:1}
scoreboard players set #sq_sig hr 5
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.09 ^1.75 ^1.05 rotated ~90 0 run function rlk:boss/scarlet/fx/p/last_cres
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.61 ^1.27 ^1.1 run playsound minecraft:item.mace.smash_ground_heavy hostile @a[tag=player] ~ ~ ~ 1 0.8 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.61 ^1.27 ^1.1 run playsound minecraft:entity.lightning_bolt.impact hostile @a[tag=player] ~ ~ ~ 0.7 0.8 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.61 ^1.27 ^1.1 run playsound minecraft:entity.player.attack.crit hostile @a[tag=player] ~ ~ ~ 1 0.7 0.33
