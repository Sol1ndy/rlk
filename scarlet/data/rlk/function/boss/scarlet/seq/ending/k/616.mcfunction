# ending: the timeline at #sq 616 (@s = the body).
function rlk:mboss/music/set {ph:3}
posteffect remove @a[tag=player,limit=1] rlk:talk_soft4
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:talk_soft1
