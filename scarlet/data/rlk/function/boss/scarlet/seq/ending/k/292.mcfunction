# ending: the timeline at #sq 292 (@s = the body).
execute unless score #sq_cx hr matches 1 run function rlk:view/moon/set {x:875.29d,y:221.67d,z:-8.97d,s:0.296}
execute positioned 875.29 221.67 -8.97 rotated 12.00 -1.64 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 875.29 221.67 -8.97 rotated 12.00 -1.64 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
posteffect remove @a[tag=player,limit=1] rlk:tilt_r
posteffect remove @a[tag=player,limit=1] rlk:air_sky2
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:air_moon
posteffect remove @a[tag=player,limit=1] rlk:clash_air4
