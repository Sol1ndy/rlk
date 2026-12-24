# cs1: the timeline at #sq 276 (@s = the body).
function rlk:view/moon/set {x:916.0d,y:225.7d,z:-21.9d,s:1.4}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^9 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
