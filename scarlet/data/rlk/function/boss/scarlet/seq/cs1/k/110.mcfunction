# cs1: the timeline at #sq 110 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_half
posteffect remove @a[tag=player,limit=1] rlk:cs1_close
posteffect add @a[tag=player,limit=1] rlk:lens_near
posteffect add @a[tag=player,limit=1] rlk:cs1_close
function rlk:boss/scarlet/fx/hud/line {id:13}
