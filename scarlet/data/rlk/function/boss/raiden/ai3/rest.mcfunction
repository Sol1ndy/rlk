# 패턴도 빈틈도 아닌 틱(@s = 몸): 순간이동 중이면 그 일을, 아니면 클립의 나머지(#stg)를 마저 보고, 걷고, 쉼이 끝나면 다음 패턴으로 간다. 바닥에 닿았으면 클립이나 쉼 가운데 먼저 끝나는 때에 바로 이어 간다
execute if score #bk rdm matches 1.. run return run function rlk:boss/raiden/ai3/blink
execute if score #rec rdm matches 1.. run scoreboard players remove #rec rdm 1
execute if score #stg rdm matches 1.. run scoreboard players remove #stg rdm 1
execute if score #due rdm matches 1.. if score #stg rdm matches ..0 run return run function rlk:boss/raiden/ai3/due
execute if score #due rdm matches 1.. if score #rec rdm matches ..0 run return run function rlk:boss/raiden/ai3/due
execute if score #lock rdm matches 1 run return run function rlk:boss/raiden/ai3/still
execute if score #rec rdm matches ..0 run return run function rlk:boss/raiden/ai3/go
execute if score #stg rdm matches 1.. run return run function rlk:boss/raiden/ai3/tail
function rlk:boss/raiden/ai3/walk
