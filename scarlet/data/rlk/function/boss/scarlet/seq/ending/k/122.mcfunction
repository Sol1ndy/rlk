# ending: the timeline at #sq 122 (@s = the body).
function rlk:boss/scarlet/seq/ending/m/charge
function rlk:boss/scarlet/fx/snd/leap
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.05 ^23 run function rlk:boss/scarlet/fx/p/dust_ring {r:6}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^23 run function rlk:boss/scarlet/fx/snd/grass_step
