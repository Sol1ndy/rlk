# 발을 떼는 틱(@s = 몸, #left = 이 틱까지 남은 틱): 아바타가 2.5칸보다 멀면 2.2칸까지 다가서고, 2칸보다 가까우면 물러선다
function rlk:boss/raiden/core/dist
execute if score #d rdm matches ..199 run return run function rlk:boss/raiden/core/go/back
execute if score #d rdm matches 251.. run function rlk:boss/raiden/core/go/in_go
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
