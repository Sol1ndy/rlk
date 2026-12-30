# 빈틈이 끝났다(@s = 몸). 클립의 나머지(#stg)는 쉬면서 마저 본다. 시계에서는 제자리로 돌아가 다음 바퀴다
scoreboard players set #opn rdm 0
execute if score #ph rdm matches 7 run return run function rlk:boss/raiden/clock/back
scoreboard players set #rec rdm 8
function rlk:boss/raiden/ai3/leave
