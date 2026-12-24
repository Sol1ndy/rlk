# ending: the timeline at #sq 150 (@s = the body).
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/ending/m/again
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/seq/ending/m/close
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.05 ^20.6 run function rlk:boss/scarlet/fx/p/dust_ring {r:6}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^20.6 run function rlk:boss/scarlet/fx/snd/grass_step
