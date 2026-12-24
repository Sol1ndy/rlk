# repel: the timeline at #sq 49 (@s = the body).
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:clash_hilt
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^2.2 ^1.1 run function rlk:boss/scarlet/fx/p/clash_spark
scoreboard players set #sq_sig hr 1
function rlk:boss/scarlet/fx/snd/hat_clash
