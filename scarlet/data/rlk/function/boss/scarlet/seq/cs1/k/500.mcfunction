# cs1: the timeline at #sq 500 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:cs1_close
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:cs1_under
function rlk:view/moon/home
function rlk:boss/scarlet/rig/look/props/none
