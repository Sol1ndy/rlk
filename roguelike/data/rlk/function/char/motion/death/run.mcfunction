# No executor: scheduled by death/on and by itself, once a tick while a pose is on (#on dmOn). The player may be offline
# (a relog in the middle): the pose is held again from the tick the player is back.
execute as @a[tag=player,limit=1] if score @s dmOn matches 1 run function rlk:char/motion/death/tick
execute as @a[tag=player,limit=1] unless score @s dmOn matches 1 run scoreboard players set #on dmOn 0
execute if score #on dmOn matches 1 run schedule function rlk:char/motion/death/run 1t
