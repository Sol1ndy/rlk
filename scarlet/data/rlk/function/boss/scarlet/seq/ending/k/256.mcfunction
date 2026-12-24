# ending: the timeline at #sq 256 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:tilt_r
posteffect remove @a[tag=player,limit=1] rlk:air_sky
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:air_sky2
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:tilt_l
posteffect remove @a[tag=player,limit=1] rlk:clash_air2
