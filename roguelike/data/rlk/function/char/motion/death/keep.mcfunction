# @s = player (death/on while a pose is on): the driver lives.
scoreboard players set #on dmOn 1
schedule function rlk:char/motion/death/run 1t
