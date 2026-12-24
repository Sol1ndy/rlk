# ending: the timeline at #sq 306 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:clash_c
posteffect remove @a[tag=player,limit=1] rlk:clash_lock
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/ending/m/high
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/seq/ending/m/fall
function rlk:view/moon/home
function rlk:boss/scarlet/fx/snd/leap
posteffect remove @a[tag=player,limit=1] rlk:air_moon
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:talk_wide
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:clash_a
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^6.8 ^3.5 run function rlk:boss/scarlet/fx/p/clash_spark
