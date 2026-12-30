# 쓰러진다(@s = 몸): 넉다운처럼 뒤로 넘어진다. 갑주를 입고 있으면 내려앉고, 벗겨지던 중이면 다섯 손으로 넘어진다. 틀이 단 꼬리표(맞지 않는다)는 끊는 길에서 떨어지므로 다시 단다
execute if score #stOn st matches 1 run function rlk:story/stop
function rlk:boss/raiden/core/pat/cut
function rlk:boss/raiden/p2/still
function rlk:boss/raiden/ally/off
function rlk:boss/raiden/clock/off
function rlk:boss/raiden/ally/cam/off
tag @s add rlk_mb_inv
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #kd rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
scoreboard players set #mbFloor mb 0
execute if score #ph rdm matches 5 at @s run function rlk:boss/raiden/rig3/spawn
scoreboard players set #ph rdm 11
execute if score @s rdRigC matches 42..61 run return run function rlk:boss/raiden/out/down
scoreboard players set #yt rdm 0
function rlk:boss/raiden/core/kd/throw
