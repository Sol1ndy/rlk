# ending: the timeline at #sq 56 (@s = the body).
function rlk:boss/scarlet/fx/snd/blade_lock
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^2.2 run function rlk:boss/scarlet/fx/p/clash_gold
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^2.2 run playsound minecraft:block.anvil.land hostile @a[tag=player] ~ ~ ~ 1.6 1.6 0.4
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^2.2 run playsound minecraft:entity.zombie.attack_iron_door hostile @a[tag=player] ~ ~ ~ 0.6 0.9 0.2
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^2.2 run playsound minecraft:item.trident.hit hostile @a[tag=player] ~ ~ ~ 0.8 1.2 0.27
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^2.2 run playsound minecraft:entity.ravager.step hostile @a[tag=player] ~ ~ ~ 0.7 0.7 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^2.2 run playsound minecraft:block.note_block.basedrum hostile @a[tag=player] ~ ~ ~ 1 0.6 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.5 ^2.2 run function rlk:boss/scarlet/fx/p/clash_spark
