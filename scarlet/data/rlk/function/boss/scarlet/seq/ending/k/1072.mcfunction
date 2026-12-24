# ending: the timeline at #sq 1072 (@s = the body).
kill @e[type=minecraft:block_display,tag=rlk_hr_clod]
function rlk:mboss/mv/stop
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^0 ^0 ^9 run tp @s ~ ~ ~
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:view/moon/home
function rlk:boss/scarlet/seq/ending/m/turn_back
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:talk_soft3
