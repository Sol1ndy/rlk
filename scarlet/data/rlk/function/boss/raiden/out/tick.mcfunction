# 갑주가 벗겨지는 한 틱(@s = 몸, p2/hook)
scoreboard players add #clk rdm 1
scoreboard players add #at rdm 1
execute if score #at rdm matches 126.. run return run function rlk:boss/raiden/out/bare
execute if score #at rdm matches 16 run function rlk:boss/raiden/out/ev/16
execute if score #at rdm matches 26 run function rlk:boss/raiden/out/ev/26
execute if score #at rdm matches 36 run function rlk:boss/raiden/out/ev/36
execute if score #at rdm matches 44 run function rlk:boss/raiden/out/ev/44
execute if score #at rdm matches 51 run function rlk:boss/raiden/out/ev/51
execute if score #at rdm matches 52 run function rlk:boss/raiden/out/ev/52
execute if score #at rdm matches 78 run function rlk:boss/raiden/out/ev/78
execute if score #at rdm matches 90 run function rlk:boss/raiden/out/ev/90
execute if score #at rdm matches 108 run function rlk:boss/raiden/out/ev/108
execute if score #at rdm matches 114 run function rlk:boss/raiden/out/ev/114
execute at @s positioned ~ 201 ~ if entity @e[tag=rlk_body,distance=..3.15,limit=1] run function rlk:boss/raiden/p2/sep/go
function rlk:boss/raiden/rig2/tick
