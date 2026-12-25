# ending: the camera at #sq 1368 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run tp @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] ^0.186 ^2.378 ^-0.98 facing ^-0.006 ^1.09 ^5.588
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] run function rlk:mboss/cam/fix
