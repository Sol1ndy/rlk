# ending: the timeline at #sq 1120 (@s = the body).
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {teleport_duration:1}
function rlk:boss/scarlet/seq/ending/m/turn_back
