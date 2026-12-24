# ending: the timeline at #sq 1212 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:talk_soft3
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:talk_soft5
