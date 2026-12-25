# ending: the timeline at #sq 908 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_near
posteffect remove @a[tag=player,limit=1] rlk:talk_soft4
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:talk_wide
function rlk:mboss/mv/stop
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^-2.2 ^0 ^3 run tp @s ~ ~ ~
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/seq/ending/m/on
