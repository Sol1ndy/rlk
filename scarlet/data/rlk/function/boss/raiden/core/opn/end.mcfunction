# 빈틈이 끝났다(@s = 몸). 클립의 나머지(#stg)는 쉬면서 마저 본다. 발목 쓸기의 빈틈에서는 물러나지 않는다
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 8
execute if score #last rdm matches 9 run return 0
execute if score #last rdm matches 62 run return 0
function rlk:boss/raiden/ai/leave
