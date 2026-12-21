# @s = player (death/tick): no avatar (developer mode, the view torn down). A stand-in rig left behind goes (it is not
# tagged rlk_view); the pose comes back with the avatar, at the frame of that tick: the clip's clock runs on (the published
# ticks stay those of the call).
execute if score @s dmT matches ..25 run scoreboard players add @s dmT 1
execute if entity @e[type=minecraft:item_display,tag=rlk_prd,limit=1] run kill @e[type=minecraft:item_display,tag=rlk_prd]
