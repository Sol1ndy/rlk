# ending: 배우 다시 세우기 at #sq 1216..1387 (@s = the body).
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"ending"}
