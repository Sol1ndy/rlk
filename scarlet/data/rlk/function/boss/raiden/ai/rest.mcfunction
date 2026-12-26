# 패턴도 빈틈도 아닌 틱(@s = 몸): 클립의 나머지(#stg)를 마저 보고, 걷고, 쉼이 끝나면 다음 패턴으로 간다
execute if score #gq rdm matches 1 if score #rec rdm matches 5.. run scoreboard players set #rec rdm 4
execute if score #rec rdm matches 1.. run scoreboard players remove #rec rdm 1
execute if score #stg rdm matches 1.. run scoreboard players remove #stg rdm 1
execute if score #lock rdm matches 1 run return run function rlk:boss/raiden/ai/still
execute if score #mv rdm matches 5 run return run function rlk:boss/raiden/ai/hop
execute if score #rec rdm matches ..0 run return run function rlk:boss/raiden/ai/go
execute if score #stg rdm matches 1.. run return run function rlk:boss/raiden/core/opn/on
function rlk:boss/raiden/ai/walk
