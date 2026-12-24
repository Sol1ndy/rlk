# ending: the timeline at #sq 94 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_half
posteffect remove @a[tag=player,limit=1] rlk:talk_wide
posteffect remove @a[tag=player,limit=1] rlk:clash_b
posteffect remove @a[tag=player,limit=1] rlk:clash_star
posteffect add @a[tag=player,limit=1] rlk:lens_wide
posteffect add @a[tag=player,limit=1] rlk:talk_wide
posteffect add @a[tag=player,limit=1] rlk:clash_star
function rlk:field/reeds/grow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.6 run function rlk:field/reeds/mow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^-1.5 run function rlk:field/reeds/mow
