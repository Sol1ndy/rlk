# 패턴 없이 순간이동하는 틱(@s = 몸): 번개가 꽂히는 틱에 기다리던 패턴을 시작하거나 내려앉는 클립을 튼다
execute if score #bk rdm matches 3 run return run function rlk:boss/raiden/ai/land
execute if score #stg rdm matches 1.. run scoreboard players remove #stg rdm 1
execute if score #stg rdm matches 1.. run function rlk:boss/raiden/core/opn/on
