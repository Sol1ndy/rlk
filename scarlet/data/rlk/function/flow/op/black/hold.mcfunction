# 덮여 있는 동안 (@s = 플레이어; flow/op/black/tick): 움직이지 않고 체력 줄도 쉰다
scoreboard players set @s hudHold 2
function rlk:char/motion/control/lock
scoreboard players add #opC fl 1
execute if score #opP fl matches 2.. if score #opC fl matches 40.. run function rlk:flow/op/black/veil
