# 쉬는 동안의 움직임(@s = 몸): 3.6 ~ 4.8칸을 지키고, 그 안에서는 플레이어의 둘레를 천천히 돈다
function rlk:mboss/mv/turn {max:12}
function rlk:boss/raiden/p2/glide/keep
function rlk:boss/raiden/ai2/lean
execute unless score #gv rdm matches 0 run return 0
execute if score #mv rdm matches -1 run return run function rlk:boss/raiden/ai2/side
function rlk:boss/raiden/ai2/round
