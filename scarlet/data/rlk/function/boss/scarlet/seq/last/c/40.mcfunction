# last: the camera at #sq 40 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] ^0 ^7.283 ^10.473 facing ^0 ^0 ^10.573
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:mboss/cam/fix
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] {teleport_duration:2}
