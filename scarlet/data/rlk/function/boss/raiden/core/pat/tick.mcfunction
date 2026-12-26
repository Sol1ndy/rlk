# 도는 패턴의 한 틱(@s = 몸): #pt = 이 틱에 보일 클립의 틱
scoreboard players add #pt rdm 1
execute if score #pat rdm matches 1 run return run function rlk:boss/raiden/p/tri/tick
execute if score #pat rdm matches 2 run return run function rlk:boss/raiden/p/duo/tick
execute if score #pat rdm matches 3 run return run function rlk:boss/raiden/p/stab/tick
execute if score #pat rdm matches 4 run return run function rlk:boss/raiden/p/flash/tick
execute if score #pat rdm matches 5 run return run function rlk:boss/raiden/p/pass/tick
execute if score #pat rdm matches 6 run return run function rlk:boss/raiden/p/drop/tick
execute if score #pat rdm matches 7 run return run function rlk:boss/raiden/p/cast/tick
execute if score #pat rdm matches 8 run return run function rlk:boss/raiden/p/wave/tick
execute if score #pat rdm matches 9 run return run function rlk:boss/raiden/p/ankle1/tick
execute if score #pat rdm matches 62 run return run function rlk:boss/raiden/p/ankle2/tick
execute if score #pat rdm matches 10 run return run function rlk:boss/raiden/p/turn/tick
function rlk:boss/raiden/core/pat/off
