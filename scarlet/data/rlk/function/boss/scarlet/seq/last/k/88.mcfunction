# last: the timeline at #sq 88 (@s = the body).
kill @e[type=minecraft:item_display,tag=rlk_hr_lt_free]
function rlk:mboss/music/set {ph:0}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.37 ^1.1 ^0.85 run playsound minecraft:block.iron_trapdoor.close hostile @a[tag=player] ~ ~ ~ 1 1.4 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.37 ^1.1 ^0.85 run playsound minecraft:block.bamboo_wood_trapdoor.close hostile @a[tag=player] ~ ~ ~ 1 1.1 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.37 ^1.1 ^0.85 run playsound minecraft:block.beacon.deactivate hostile @a[tag=player] ~ ~ ~ 0.35 1.8 0.12
