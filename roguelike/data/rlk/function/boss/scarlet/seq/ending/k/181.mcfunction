# ending: the timeline at #sq 181 (@s = the body).
function rlk:boss/scarlet/seq/ending/m/run
function rlk:boss/scarlet/fx/snd/leap
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.1 ^11 run function rlk:boss/scarlet/fx/p/dust_ring {r:14}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.1 ^0 run function rlk:boss/scarlet/fx/p/dust_ring {r:12}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.2 ^5.5 run playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 0.9 0.8 0.3
