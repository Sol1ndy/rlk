# last: the timeline at #sq 13 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_full
posteffect remove @a[tag=player,limit=1] rlk:air_red
posteffect remove @a[tag=player,limit=1] rlk:last_back
posteffect add @a[tag=player,limit=1] rlk:lens_wide
posteffect add @a[tag=player,limit=1] rlk:air_red
posteffect add @a[tag=player,limit=1] rlk:last_back
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_0,limit=1] 890.759 201.000 13.743 102.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.05 ^15.6 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_rise
