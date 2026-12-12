# @s = player, once per game tick while the stand-in rig plays (player/def/beat/post, after the avatar moved).
execute unless entity @e[tag=rlk_av,limit=1] run return run function rlk:char/motion/lite/stop
execute unless entity @e[tag=rlk_pl,limit=1] run return run function rlk:char/motion/lite/stop
execute if score @s dead matches 1 run return run function rlk:char/motion/lite/stop
execute if score @s pkMode matches 1.. run return run function rlk:char/motion/lite/stop
scoreboard players add @s plTick 1
execute if score @s plTick > @s plLen run return run function rlk:char/motion/lite/stop
function rlk:char/motion/lite/hide
execute rotated as @e[tag=rlk_pl_basis,limit=1] rotated ~ 0 as @e[type=minecraft:item_display,tag=rlk_pl] run rotate @s ~ 0
schedule function rlk:char/motion/ride/late 1t
execute if score @s plClip matches 1 run return run function rlk:char/motion/lite/p/pose
function rlk:char/motion/lite/d/pose
