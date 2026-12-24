# cs1: the timeline at #sq 276 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_full
posteffect remove @a[tag=player,limit=1] rlk:cs1_close
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:cs1_close
function rlk:view/moon/set {x:916.0d,y:225.7d,z:-21.9d,s:1.4}
execute positioned 916.00 225.70 -21.90 rotated 99.10 8.60 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 916.00 225.70 -21.90 rotated 99.10 8.60 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^9 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
