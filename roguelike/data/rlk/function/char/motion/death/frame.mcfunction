# @s = player: the frame dmT on the rig that plays.
execute if score @s dmKind matches 1 run return run function rlk:char/motion/death/f/1
execute if score @s dmKind matches 2 run return run function rlk:char/motion/death/f/2
execute if score @s dmKind matches 3 run return run function rlk:char/motion/death/f/3
execute if score @s dmKind matches 4 run return run function rlk:char/motion/death/f/4
execute if score @s dmKind matches 5 run return run function rlk:char/motion/death/f/5
execute if score @s dmKind matches 9 run function rlk:char/motion/death/f/9
