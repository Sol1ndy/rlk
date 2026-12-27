# 할 일 하나(@s = 몸): 욕심의 대답, 붙잡은 칼, 넉다운, 패턴, 빈틈, 판과 판의 사이, 쉼
execute if score #tu rdm matches 2 run return run function rlk:boss/raiden/ai3/turn
execute if score #cgt rdm matches 1 run return run function rlk:boss/raiden/p3/caught
execute if score #kd rdm matches 1.. run return run function rlk:boss/raiden/core/kd/tick
execute if score #pat rdm matches 1.. run return run function rlk:boss/raiden/p3/pat
execute if score #opn rdm matches 1.. run return run function rlk:boss/raiden/p3/opn/tick
execute if score #ph rdm matches 7.. run return run function rlk:boss/raiden/fade/state
function rlk:boss/raiden/ai3/rest
