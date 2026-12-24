# cs1: the timeline at #sq 84 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_wide
posteffect remove @a[tag=player,limit=1] rlk:cs1_close
posteffect add @a[tag=player,limit=1] rlk:lens_half
posteffect add @a[tag=player,limit=1] rlk:cs1_close
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^2.8 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
