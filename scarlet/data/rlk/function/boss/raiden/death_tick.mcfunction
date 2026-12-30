# 쓰러지는 틱(@s = 몸)
execute if score @s rdRigC matches 42..61 run return run function rlk:boss/raiden/out/fall
scoreboard players add #yt rdm 1
scoreboard players add #clk rdm 1
execute if score #kdm rdm matches 1.. run function rlk:boss/raiden/core/kd/path
execute if score #yt rdm matches 26 unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/play/down
execute if score #yt rdm matches 26 if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/play/p3_down
execute unless score @s rdRigC matches 62.. run function rlk:boss/raiden/rig/tick
execute if score @s rdRigC matches 62.. run function rlk:boss/raiden/rig3/tick
