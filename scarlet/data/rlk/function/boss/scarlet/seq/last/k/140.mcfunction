# last: the timeline at #sq 140 (@s = the body).
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {view_range:2f}
scoreboard players set #sq_keep hr 1
