# 도는 패턴의 한 틱(@s = 몸): #pt = 이 틱에 보일 클립의 틱. 사라지는 박자가 멎어 있는 틱에는 그대로 선다(lib.stand)
execute if score #wt rdm matches 1..5 run return 0
scoreboard players add #pt rdm 1
execute if score #pat rdm matches 30..39 run return run function rlk:boss/raiden/p3/pat/3
execute if score #pat rdm matches 40..49 run return run function rlk:boss/raiden/p3/pat/4
execute if score #pat rdm matches 50..59 run return run function rlk:boss/raiden/p3/pat/5
function rlk:boss/raiden/core/pat/off
