# cs1: the timeline at #sq 648 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^0 run playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 1 0.5 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^0 run playsound minecraft:item.trident.riptide_3 hostile @a[tag=player] ~ ~ ~ 0.6 1.6 0.2
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^0 run function rlk:boss/scarlet/fx/snd/iai_slash
