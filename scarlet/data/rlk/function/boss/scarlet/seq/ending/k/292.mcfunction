# ending: the timeline at #sq 292 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:air_sky2
posteffect remove @a[tag=player,limit=1] rlk:tilt_r
posteffect remove @a[tag=player,limit=1] rlk:clash_air4
posteffect add @a[tag=player,limit=1] rlk:air_moon
function rlk:view/moon/set {x:875.79d,y:221.67d,z:-8.47d,s:0.296}
execute positioned 875.79 221.67 -8.47 rotated 12.00 -1.64 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 875.79 221.67 -8.47 rotated 12.00 -1.64 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
