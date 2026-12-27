# 클립의 나머지를 보는 틱(@s = 몸). 내려앉거나 처음의 손들이 떨어지는 동안에는 눈이 플레이어를 떠나지 않는다
execute if score #ok rdm matches 63 run function rlk:mboss/mv/turn {max:18}
execute if score #ok rdm matches 64 run function rlk:mboss/mv/turn {max:6}
function rlk:boss/raiden/p3/opn/on
