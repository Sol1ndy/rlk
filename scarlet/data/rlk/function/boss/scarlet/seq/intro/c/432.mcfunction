# intro: the camera at #sq 432 (@s = the body).
execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] rotated ~ 0 run tp @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] ^0.675 ^0.589 ^0.696 facing ^0.248 ^0.546 ^0.085
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] run function rlk:mboss/cam/fix
data merge entity @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] {teleport_duration:2}
