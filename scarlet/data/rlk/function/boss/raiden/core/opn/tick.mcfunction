# 빈틈의 한 틱(@s = 몸): 라이덴은 아무것도 하지 않는다. 끝나면 짧게 쉬거나 번개로 물러난다
function rlk:boss/raiden/core/opn/on
scoreboard players remove #opn rdm 1
scoreboard players remove #stg rdm 1
execute if score #opn rdm matches ..0 run function rlk:boss/raiden/core/opn/end
