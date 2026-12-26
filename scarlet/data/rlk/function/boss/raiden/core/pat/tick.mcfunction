# 도는 패턴의 한 틱(@s = 몸): #pt = 이 틱에 보일 클립의 틱
scoreboard players add #pt rdm 1
execute if score #pat rdm matches 1 run return run function rlk:boss/raiden/p/step/tick
execute if score #pat rdm matches 2 run return run function rlk:boss/raiden/p/back/tick
execute if score #pat rdm matches 3 run return run function rlk:boss/raiden/p/long/tick
execute if score #pat rdm matches 4 run return run function rlk:boss/raiden/p/wheel_a/tick
execute if score #pat rdm matches 5 run return run function rlk:boss/raiden/p/fall/tick
execute if score #pat rdm matches 6 run return run function rlk:boss/raiden/p/ankle1/tick
execute if score #pat rdm matches 7 run return run function rlk:boss/raiden/p/drag/tick
execute if score #pat rdm matches 8 run return run function rlk:boss/raiden/p/block/tick
execute if score #pat rdm matches 42 run return run function rlk:boss/raiden/p/wheel_b/tick
execute if score #pat rdm matches 43 run return run function rlk:boss/raiden/p/wheel_c/tick
execute if score #pat rdm matches 62 run return run function rlk:boss/raiden/p/ankle2/tick
function rlk:boss/raiden/core/pat/off
