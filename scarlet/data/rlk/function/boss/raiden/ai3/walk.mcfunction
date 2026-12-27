# 쉬는 동안의 걸음(@s = 몸): 5칸보다 멀면 다가서고, 2.2칸보다 가까우면 물러서고, 그 사이에서는 플레이어의 둘레를 천천히 돈다. 멀리 옮기는 것은 순간이동의 일이다
function rlk:mboss/mv/turn {max:18}
execute if score #mv rdm matches 0..2 at @s positioned ~ 201 ~ if entity @e[tag=rlk_body,distance=2.2..5,limit=1] run return run function rlk:boss/raiden/ai3/round
function rlk:boss/raiden/core/dist
execute if score #d rdm matches 500.. unless score #mv rdm matches 3 run function rlk:boss/raiden/ai3/m/3
execute if score #d rdm matches ..219 unless score #mv rdm matches 4 run function rlk:boss/raiden/ai3/m/4
execute if score #mv rdm matches 3 if score #d rdm matches ..320 run function rlk:boss/raiden/ai3/side
execute if score #mv rdm matches 4 if score #d rdm matches 280.. run function rlk:boss/raiden/ai3/side
execute if score #mv rdm matches -1 run function rlk:boss/raiden/ai3/side
execute if score #mv rdm matches 0..2 run return run function rlk:boss/raiden/ai3/round
execute if score #mv rdm matches 3 run return run function rlk:boss/raiden/ai3/f/3
function rlk:boss/raiden/ai3/f/4
