# cs1: the timeline at #sq 28 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_near
posteffect remove @a[tag=player,limit=1] rlk:cs1_close
posteffect remove @a[tag=player,limit=1] rlk:cs1_clash
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:cs1_close
posteffect add @a[tag=player,limit=1] rlk:cs1_clash
playsound minecraft:entity.breeze.wind_burst hostile @a[tag=player] ~ ~ ~ 0.6 0.8 0.2
