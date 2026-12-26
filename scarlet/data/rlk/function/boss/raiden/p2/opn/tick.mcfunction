# 빈틈의 한 틱(@s = 몸): 그녀는 아무것도 하지 않는다
function rlk:boss/raiden/p2/opn/on
scoreboard players remove #opn rdm 1
scoreboard players remove #stg rdm 1
execute if score #opn rdm matches ..0 run scoreboard players set #rec rdm 8
