# 쓰러지는 틱(@s = 몸)
execute if score @s rdRigC matches 40.. run return run function rlk:boss/raiden/out/fall
scoreboard players add #yt rdm 1
scoreboard players add #clk rdm 1
execute if score #kdm rdm matches 1.. run function rlk:boss/raiden/core/kd/path
execute if score #yt rdm matches 26 run function rlk:boss/raiden/rig/play/down
function rlk:boss/raiden/rig/tick
