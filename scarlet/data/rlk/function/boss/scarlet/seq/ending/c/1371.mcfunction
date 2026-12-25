# ending: the camera at #sq 1371 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run tp @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] ^0.133 ^2.369 ^-1.797 facing ^-0.006 ^1.117 ^5.86
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:mboss/cam/fix
