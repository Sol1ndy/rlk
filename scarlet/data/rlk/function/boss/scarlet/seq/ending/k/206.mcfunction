# ending: the timeline at #sq 206 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:clash_lock
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/ending/m/air
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
execute unless score #sq_cx hr matches 1 run function rlk:view/moon/set {x:889.00d,y:218.00d,z:-34.00d,s:0.011}
function rlk:boss/scarlet/fx/snd/thrown
posteffect remove @a[tag=player,limit=1] rlk:talk_wide
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:air_sky
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:clash
