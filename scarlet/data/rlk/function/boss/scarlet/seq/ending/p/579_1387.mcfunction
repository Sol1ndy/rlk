# ending: 배우 다시 세우기 at #sq 579..1387 (@s = the body).
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"ending"}
execute as @e[type=minecraft:item_display,tag=rlk_cine_weapon] run data merge entity @s {view_range:0f}
