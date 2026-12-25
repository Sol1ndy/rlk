# ending: the camera at #sq 676 (@s = the body).
execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~18 0 run tp @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] ^-0.891 ^1.4 ^1.409 facing ^-0.22 ^1.5 ^0
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:mboss/cam/fix
