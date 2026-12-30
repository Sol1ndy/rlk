# 바퀴도 빈틈도 아닌 틱(@s = 몸): 순간이동, 다시 세우기, 고리가 열리는 클립, 바퀴
execute if score #bk rdm matches 1.. run return run function rlk:boss/raiden/ai3/blink
execute if score #ckN rdm matches 1 run return run function rlk:boss/raiden/clock/new
execute if score #stg rdm matches 1.. run scoreboard players remove #stg rdm 1
execute if score #stg rdm matches 1.. run return run function rlk:boss/raiden/p3/opn/on
function rlk:boss/raiden/clock/round
