# intro: the timeline at #sq 1406 (@s = the body).
execute as @e[type=minecraft:text_display,tag=rlk_fc_moon] run data modify entity @s text.color set value "#fbfcff"
execute as @e[type=minecraft:text_display,tag=rlk_fc_halo] run data modify entity @s text.color set value "#fbfcff"
playsound minecraft:entity.phantom.swoop hostile @a[tag=player] ~ ~ ~ 0.6 0.8 0.2
