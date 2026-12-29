# 도는 패턴의 한 틱(@s = 몸): #pt = 이 틱에 보일 클립의 틱
execute if score #wt rdm matches 1..5 run return run function rlk:boss/raiden/p2/stand
scoreboard players add #pt rdm 1
execute if score #pat rdm matches 11 run return run function rlk:boss/raiden/p/drum1/tick
execute if score #pat rdm matches 12 run return run function rlk:boss/raiden/p/drum2/tick
execute if score #pat rdm matches 13 run return run function rlk:boss/raiden/p/drum3/tick
execute if score #pat rdm matches 14 run return run function rlk:boss/raiden/p/drum4/tick
execute if score #pat rdm matches 15 run return run function rlk:boss/raiden/p/drum5/tick
execute if score #pat rdm matches 16 run return run function rlk:boss/raiden/p/cuts/tick
execute if score #pat rdm matches 17 run return run function rlk:boss/raiden/p/blinks/tick
execute if score #pat rdm matches 18 run return run function rlk:boss/raiden/p/spears/tick
execute if score #pat rdm matches 20 run return run function rlk:boss/raiden/p/clap/tick
execute if score #pat rdm matches 21 run return run function rlk:boss/raiden/p/rings/tick
function rlk:boss/raiden/core/pat/off
