# ending: the timeline at #sq 110 (@s = the body).
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/ending/m/ahead
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
