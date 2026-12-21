# @s = player (death/tick, until the end pose): the next frame. The first run comes at the end of the tick of death/on,
# which has posed frame 0 (dmT -1 -> 0: nothing to do).
scoreboard players add @s dmT 1
execute if score @s dmT matches ..0 run return 0
execute if score @s dmT matches 12 at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run function rlk:char/motion/death/thud
function rlk:char/motion/death/frame
