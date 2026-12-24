# ending: the camera at #sq 24 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] ^-1.25 ^1.234 ^0.688 facing ^0.836 ^1.127 ^2.684
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:mboss/cam/fix
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] {teleport_duration:2}
