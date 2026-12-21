# FN-cam, the hand-back (round Y): the bodies at their own size again (before mboss/cam/back turns the player to her
# eyes), the shield shell made anew by its owner (view/shield_fx: killed here), the other veiled displays back in view.
execute as @e[type=minecraft:husk,tag=rlk_mb_body] run attribute @s minecraft:scale modifier remove rlk:mb_cam
execute as @e[type=minecraft:mannequin,tag=rlk_av] run attribute @s minecraft:scale modifier remove rlk:mb_cam
kill @e[tag=rlk_shfx,tag=rlk_mb_veil]
execute as @e[tag=rlk_mb_veil] run data merge entity @s {view_range:1f}
tag @e[tag=rlk_mb_veil] remove rlk_mb_veil
