# 시험의 멈춤(@s = 몸): 서서 플레이어를 본다
execute if score #stg rdm matches 1.. run return run function rlk:boss/raiden/core/opn/on
function rlk:mboss/mv/turn {max:13}
execute unless score #mv rdm matches 0 run function rlk:boss/raiden/ai/m/0
