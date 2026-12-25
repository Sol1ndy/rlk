# intro: 배우 다시 세우기 at #sq 944..993 (@s = the body).
execute as @a[tag=player,limit=1] unless entity @s[tag=rlk_body] at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run function rlk:char/cine/spawn
function rlk:char/cine/play {clip:"cs0"}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {brightness:{sky:0,block:1}}
