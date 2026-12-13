# @s = player (a mannequin character). A stand-in rig that is playing a beat clip is kept (it is this character's: plActive)
# and blended into frame 0; else a new one stands at frame 0.
execute unless score @s plActive matches 1 run kill @e[tag=rlk_pl]
scoreboard players set @s plActive 0
kill @e[tag=rlk_pl_basis]
execute if entity @e[type=minecraft:item_display,tag=rlk_pl,limit=1] run return run function rlk:char/motion/lite/k/in
function rlk:char/motion/death/lite_new
function rlk:char/motion/lite/k/0
