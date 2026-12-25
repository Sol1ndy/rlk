# intro: the timeline at #sq 1424 (@s = the body).
execute as @e[type=minecraft:text_display,tag=rlk_fc_moon] run data modify entity @s text.color set value "#fbe6ff"
execute as @e[type=minecraft:text_display,tag=rlk_fc_halo] run data modify entity @s text.color set value "#fbe6ff"
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^0 run function rlk:boss/scarlet/fx/snd/grass_step
