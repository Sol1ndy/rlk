# intro: the camera at #sq 76 (@s = the body).
scoreboard players set #mbCamId mb 2
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run tp @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] ^-2.75 ^1 ^-0.75 facing ^0 ^1.08 ^-0.8
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] run function rlk:mboss/cam/fix
