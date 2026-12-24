# last: the camera at #sq 50 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] ^0 ^9 ^9.25 facing ^0 ^0 ^9.35
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:mboss/cam/fix
function rlk:mboss/cam/spawn
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] {teleport_duration:0}
