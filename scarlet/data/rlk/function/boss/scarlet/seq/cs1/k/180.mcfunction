# cs1: the timeline at #sq 180 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_near
posteffect remove @a[tag=player,limit=1] rlk:cs1_close
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:cs1_close
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^9 run tp @s ~ ~ ~
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.8 ^4.5 run function rlk:boss/scarlet/fx/p/petals_wind
