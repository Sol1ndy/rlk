# 흘려내기의 시작, 넉다운, 패턴, 빈틈, 쉼 가운데 하나(@s = 몸)
execute if score #tu rdm matches 1 run return run function rlk:boss/raiden/ai/turn
execute if score #kd rdm matches 1.. run return run function rlk:boss/raiden/core/kd/tick
execute if score #pat rdm matches 1.. run return run function rlk:boss/raiden/core/pat/tick
execute if score #opn rdm matches 1.. run return run function rlk:boss/raiden/core/opn/tick
function rlk:boss/raiden/ai/rest
