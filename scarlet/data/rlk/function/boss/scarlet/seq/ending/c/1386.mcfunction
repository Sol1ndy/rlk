# ending: the camera at #sq 1386 (@s = the body).
scoreboard players set #mbCamId mb 2
execute as @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] run function rlk:mboss/cam/home
