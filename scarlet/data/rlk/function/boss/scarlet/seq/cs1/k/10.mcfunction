# cs1: the timeline at #sq 10 (@s = the body).
function rlk:boss/scarlet/fx/hud/ovl {g:"gold",in:0,hold:1,out:2}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.45 ^0.95 run function rlk:boss/scarlet/fx/p/clash_gold
function rlk:boss/scarlet/fx/snd/blade_lock
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.45 ^0.95 run function rlk:boss/scarlet/fx/p/clash_spark
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.45 ^0.95 run playsound minecraft:block.anvil.land hostile @a[tag=player] ~ ~ ~ 1.6 1.6 0.4
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.45 ^0.95 run playsound minecraft:entity.zombie.attack_iron_door hostile @a[tag=player] ~ ~ ~ 0.6 0.9 0.2
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.45 ^0.95 run playsound minecraft:item.trident.hit hostile @a[tag=player] ~ ~ ~ 0.8 1.2 0.27
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.45 ^0.95 run playsound minecraft:entity.ravager.step hostile @a[tag=player] ~ ~ ~ 0.7 0.7 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.45 ^0.95 run playsound minecraft:block.note_block.basedrum hostile @a[tag=player] ~ ~ ~ 1 0.6 0.33
