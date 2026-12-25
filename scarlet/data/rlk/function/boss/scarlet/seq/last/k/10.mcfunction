# last: the timeline at #sq 10 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_half
posteffect remove @a[tag=player,limit=1] rlk:air_red
posteffect remove @a[tag=player,limit=1] rlk:last_back
posteffect add @a[tag=player,limit=1] rlk:lens_full
posteffect add @a[tag=player,limit=1] rlk:air_red
posteffect add @a[tag=player,limit=1] rlk:last_back
kill @e[type=minecraft:item_display,tag=rlk_hr_sh_k]
