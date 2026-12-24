# The cards of the scene go, the figures have their own light again (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in]
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/bright
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {brightness:{sky:15,block:13}}
