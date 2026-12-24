# ending: the timeline at #sq 420 (@s = the body).
function rlk:boss/scarlet/fx/hud/line {id:17}
posteffect remove @a[tag=player,limit=1] rlk:talk_soft1
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:talk_soft2
