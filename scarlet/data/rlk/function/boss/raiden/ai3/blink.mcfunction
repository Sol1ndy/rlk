# 순간이동하는 틱(@s = 몸): 번개가 꽂히는 틱에 기다리던 것을 시작한다
execute if score #bk rdm matches 3 run return run function rlk:boss/raiden/ai3/land
execute if score #stg rdm matches 1.. run scoreboard players remove #stg rdm 1
execute if score #stg rdm matches 1.. run function rlk:boss/raiden/p3/opn/on
